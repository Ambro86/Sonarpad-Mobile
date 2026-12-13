import 'audiobook_voice.dart';
import '../tts/libra_model.dart';
import '../tts/gemini_tts_bridge.dart';
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new/return_code.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';
import 'protected_wakelock.dart';

import '../tts/edge_tts_bridge.dart';
import '../tts/edge_tts_text.dart';
import '../utils/app_logger.dart';
import 'app_cache_service.dart';
import 'app_settings_service.dart';
import 'voice_dictionary_service.dart';

typedef AudiobookExportProgressCallback = FutureOr<void> Function(
  AudiobookExportProgress progress,
);

class AudiobookExportProgress {
  const AudiobookExportProgress({
    required this.stage,
    required this.current,
    required this.total,
    this.value,
  });

  final AudiobookExportProgressStage stage;
  final int current;
  final int total;
  final double? value;
}

enum AudiobookExportProgressStage {
  preparing,
  generating,
  converting,
  finalizing,
}

class AudiobookTooShort implements Exception {
  const AudiobookTooShort(this.maxParts);
  final int maxParts;
}

class AudiobookResume {
  const AudiobookResume._(this._key, this.selection, this._speed,
      this._dictionary, this._suffix, this._announcements, this.completed, this.total);

  final String _key, _suffix;
  final AudiobookVoice selection;
  final double _speed;
  final List<VoiceDictionaryEntry> _dictionary;
  final List<String> _announcements;
  final int completed, total;

  int get percent => completed * 100 ~/ total;
}

/// Esporta un documento usando la voce scelta per l'audiolibro.
///
/// - Edge TTS: genera direttamente MP3 per ogni blocco e poi unisce/ricodifica.
/// - TTS di sistema: prova a usare synthesizeToFile di flutter_tts; i file
///   temporanei vengono poi convertiti in MP3/M4B con FFmpeg.
///
/// Tutti i passaggi sono scritti nel log impostazioni tramite [AppLogger].
class AudiobookExportService {
  AudiobookExportService({
    AppSettingsService? settings,
    EdgeTtsBridge? edgeTts,
    FlutterTts? flutterTts,
    VoiceDictionaryService? voiceDictionary,
  })  : _settings = settings ?? AppSettingsService(),
        _edgeTts = edgeTts ?? EdgeTtsBridge(),
        _flutterTts = flutterTts ?? FlutterTts(),
        _voiceDictionary = voiceDictionary ?? VoiceDictionaryService();

  final AppSettingsService _settings;
  final EdgeTtsBridge _edgeTts;
  final FlutterTts _flutterTts;
  final VoiceDictionaryService _voiceDictionary;

  static const int _maxChunkChars = 650;
  static const int _bitrateKbps = 64;
  static const int _edgeChunkMaxAttempts = 10;
  static const int _systemChunkMaxAttempts = 5;

  /// Balance the text using existing speech boundaries. Only short
  /// documents need extra breaks inside a speech block.
  static List<List<String>> groupChunks(List<String> chunks, int parts) {
    if (parts <= 1) return [chunks];
    final blocks = List.of(chunks);
    while (blocks.length < parts) {
      var index = -1;
      var cut = 0;
      for (var i = 0; i < blocks.length; i++) {
        final text = blocks[i];
        if (index >= 0 && text.length <= blocks[index].length) continue;
        final middle = text.length / 2;
        var distance = middle;
        for (final match in RegExp(r'\s+|[。！？、，]').allMatches(text)) {
          final delta = (match.end - middle).abs();
          if (delta < distance) {
            index = i;
            cut = match.end;
            distance = delta;
          }
        }
      }
      if (index < 0) throw AudiobookTooShort(blocks.length);
      final text = blocks[index];
      blocks[index] = text.substring(0, cut).trimRight();
      blocks.insert(index + 1, text.substring(cut).trimLeft());
    }

    var remaining = blocks.fold<int>(0, (sum, block) => sum + block.length);
    final groups = <List<String>>[];
    var start = 0;
    for (var left = parts; left > 1; left--) {
      final target = remaining / left;
      var end = start + 1;
      var size = blocks[start].length;
      while (end <= blocks.length - left &&
          (size + blocks[end].length - target).abs() <= (size - target).abs()) {
        size += blocks[end++].length;
      }
      groups.add(blocks.sublist(start, end));
      start = end;
      remaining -= size;
    }
    groups.add(blocks.sublist(start));
    return groups;
  }

  // The source text is only hashed. Each document and format has its own job.
  String _resumeKey(String documentId, AudiobookExportFormat format,
      String title, String text) {
    final source = jsonEncode([documentId, format.extension, title]);
    return 'book_v1_${sha256.convert(utf8.encode('$source\n$text'))}';
  }

  Future<AudiobookResume?> findResume({
    required String documentId,
    required AudiobookExportFormat format,
    required String title,
    required String text,
  }) async {
    final root = await AppCacheService.directory(
      AppCacheService.audiobookExportsFolder, create: false,
    );
    if (!await root.exists()) return null;
    final key = _resumeKey(documentId, format, title, text);
    final dir = Directory(p.join(root.path, key));
    final metadata = File(p.join(dir.path, AppCacheService.audiobookResumeFile));
    if (!await metadata.exists()) return null;
    try {
      if (DateTime.now().difference((await dir.stat()).modified).inDays >= 3) {
        return null;
      }
      final data = jsonDecode(await metadata.readAsString());
      final voice = AudiobookVoice.fromJson(data['voice']);
      final total = data['total'] as int;
      if (voice == null || total <= 0) return null;
      final announcements = List<String>.from(data['announcements'] as List);
      final announces = voice.parts > 0 &&
          voice.announcement != AudiobookPartAnnouncement.none;
      if (announcements.length != (announces ? voice.parts : 0)) return null;
      var completed = 0;
      final chunkPattern = RegExp(r'^(?:system_)?chunk_(\d+)\.');
      await for (final entity in dir.list(followLinks: false)) {
        if (entity is! File) continue;
        final name = p.basename(entity.path);
        final match = chunkPattern.firstMatch(name);
        if (match == null) continue;
        final i = int.parse(match[1]!);
        if (i < total && name == _chunkName(voice, i) &&
            await _validAudioSize(entity) != null) {
          completed++;
        }
      }
      if (completed == 0) return null;
      return AudiobookResume._(
        key, voice, (data['speed'] as num).toDouble(),
        (data['dictionary'] as List).map((item) =>
            VoiceDictionaryEntry.fromJson(item as Map<String, dynamic>)).toList(),
        data['suffix'] as String, announcements, completed, total,
      );
    } catch (error) {
      await AppLogger.log('Audiobook export: unreadable resume data (${error.runtimeType})');
      return null;
    }
  }

  String _chunkName(AudiobookVoice selected, int index) {
    final number = index.toString().padLeft(5, '0');
    if (selected.engine == 'system') {
      return 'system_chunk_$number.${Platform.isIOS ? 'caf' : 'wav'}';
    }
    final wav = GeminiTtsBridge.voices.contains(selected.voice) ||
        LibraModel.isVoice(selected.voice);
    return 'chunk_$number.${wav ? 'wav' : 'mp3'}';
  }

  Future<List<File>> export({
    required String documentId,
    AudiobookResume? resume,
    required String text,
    required String title,
    required String outputDirectory,
    required AudiobookExportFormat format,
    required String Function(String label, int number) announcePart,
    AudiobookVoice? selection,
    String fileNameSuffix = 'audiobook',
    AudiobookExportProgressCallback? onProgress,
  }) async {
    final cleanTitle = _safeBaseName(title);
    final extension = format.extension;
    final key = _resumeKey(documentId, format, title, text);
    if (resume != null && resume._key != key) {
      throw ArgumentError('audiobook_resume_document_mismatch');
    }
    final safeSuffix = _safeBaseName(resume?._suffix ?? fileNameSuffix);
    final selected = resume?.selection ?? selection ?? await AudiobookVoice.load(_settings);
    final fileBase = selected.parts == 0
        ? '${cleanTitle}_$safeSuffix'
        : '$cleanTitle - $safeSuffix';
    final outputs = <File>[];

    await AppLogger.log(
      'Audiobook export: start title="$cleanTitle" format=${format.name} '
      'textLength=${text.length} outputDirectory="$outputDirectory"',
    );

    final engine = selected.engine;
    final normalizedText = engine == 'edge'
        ? EdgeTtsText.audiobook(_normalizeText(text)) : _normalizeText(text);
    if (normalizedText.trim().isEmpty) {
      await AppLogger.log('Audiobook export: abort, no exportable text');
      throw Exception('Nessun testo esportabile per l\'audiolibro.');
    }

    final speechBlocks = _edgeTts.splitTextForStreaming(
      normalizedText,
      maxChunkChars: _maxChunkChars,
    );
    if (speechBlocks.isEmpty) {
      await AppLogger.log('Audiobook export: abort, split produced zero chunks');
      throw Exception('Nessun blocco audio generabile.');
    }

    final groups = groupChunks(speechBlocks, selected.parts);
    final announcements = <String>[];
    if (resume != null) {
      announcements.addAll(resume._announcements);
    } else if (selected.parts > 0 &&
        selected.announcement != AudiobookPartAnnouncement.none) {
      String spoken(String value) => value
          .replaceAll(RegExp(r'[_\s-]+'), ' ')
          .replaceFirst(RegExp(r'[.,;:!? ]+$'), '')
          .trim();
      final book = spoken(cleanTitle);
      final file = spoken(fileBase);
      for (var i = 0; i < groups.length; i++) {
        final number = i + 1;
        // The localized part number replaces the numeric filename suffix.
        final label = switch (selected.announcement) {
          AudiobookPartAnnouncement.none => '',
          AudiobookPartAnnouncement.title => book.isEmpty ? file : book,
          AudiobookPartAnnouncement.titlePartNumber =>
            announcePart(book.isEmpty ? file : book, number),
          AudiobookPartAnnouncement.fileName => spoken('$fileBase - $number'),
          AudiobookPartAnnouncement.fileNamePartNumber =>
            announcePart(file.isEmpty ? book : file, number),
        };
        if (label.isNotEmpty) announcements.add('$label.');
      }
    }
    for (var i = 0; i < announcements.length; i++) {
      groups[i] = [announcements[i], ...groups[i]];
    }
    final chunks = groups.length == 1 ? groups.single : groups.expand((group) => group).toList();
    if (resume != null && resume.total != chunks.length) {
      throw StateError('audiobook_resume_chunk_mismatch');
    }
    final speed = resume?._speed ?? await _settings.loadTtsSpeed();
    final pitch = selected.pitch;
    final dictionaryEntries = resume?._dictionary ?? await _voiceDictionary.loadEntries();
    await AppLogger.log(
      'Audiobook export: settings engine=$engine speed=$speed pitch=$pitch '
      'chunks=${chunks.length} maxChunkChars=$_maxChunkChars',
    );
    await _notifyProgress(
      onProgress,
      AudiobookExportProgress(
        stage: AudiobookExportProgressStage.preparing,
        current: 0,
        total: chunks.length,
        value: 0,
      ),
    );

    var voiceSignature = _voiceSignature(
      selected: selected,
      speed: speed,
      pitch: pitch,
      dictionaryEntries: dictionaryEntries,
    );
    if (selected.parts > 1) voiceSignature += '|parts=${selected.parts}';
    if (announcements.isNotEmpty) {
      voiceSignature += '|announcement=${_stableHash(announcements.join('\n'))}';
    }
    final jobDir = await _createPersistentJobDirectory(
      key: key,
      resume: resume != null,
      cleanTitle: cleanTitle,
      format: format,
      engine: engine,
      voiceSignature: voiceSignature,
      text: normalizedText,
      chunks: chunks.length,
    );
    final metadata = File(p.join(jobDir.path, AppCacheService.audiobookResumeFile));
    if (resume == null || !await metadata.exists()) {
      await metadata.writeAsString(jsonEncode({
        'voice': selected.toJson(),
        'speed': speed,
        'dictionary': dictionaryEntries.map((entry) => entry.toJson()).toList(),
        'suffix': safeSuffix,
        'announcements': announcements,
        'total': chunks.length,
      }), flush: true);
    } else {
      await metadata.setLastModified(DateTime.now());
    }
    final generatedFiles = <File>[];
    var wakelockEnabled = false;
    try {
      await _enableExportWakelock();
      wakelockEnabled = true;
      if (engine == 'system') {
        generatedFiles.addAll(
          await _generateSystemChunks(
            selected: selected,
            chunks: chunks,
            dictionaryEntries: dictionaryEntries,
            tempDir: jobDir,
            speed: speed,
            onProgress: onProgress,
          ),
        );
      } else {
        generatedFiles.addAll(
          await _generateEdgeChunks(
            selected: selected,
            speed: speed,
            chunks: chunks,
            dictionaryEntries: dictionaryEntries,
            tempDir: jobDir,
            onProgress: onProgress,
          ),
        );
      }

      await AppLogger.log(
        'Audiobook export: generatedFiles=${generatedFiles.length}, merge start',
      );
      var start = 0;
      for (var i = 0; i < groups.length; i++) {
        final number = selected.parts == 0 ? '' : ' - ${i + 1}';
        final output = File(p.join(outputDirectory, '$fileBase$number.$extension'));
        final end = start + groups[i].length;
        await _mergeAudioFiles(
          volume: selected.volume,
          inputFiles: groups.length == 1 ? generatedFiles : generatedFiles.sublist(start, end),
          output: output,
          title: '$cleanTitle$number',
          format: format,
          part: i + 1,
          parts: groups.length,
          onProgress: onProgress,
        );
        final size = await output.exists() ? await output.length() : 0;
        if (size < 1024) {
          throw Exception('File audiolibro non creato o troppo piccolo: $size byte');
        }
        await AppLogger.log('Audiobook export: completed output="${output.path}" bytes=$size');
        outputs.add(output);
        start = end;
      }

      await _notifyProgress(
        onProgress,
        AudiobookExportProgress(
          stage: AudiobookExportProgressStage.finalizing,
          current: chunks.length,
          total: chunks.length,
          value: 1,
        ),
      );

      await _deleteJobDirectory(jobDir);
      return outputs;
    } catch (error, stack) {
      await AppLogger.log('Audiobook export: ERROR $error');
      await AppLogger.log('Audiobook export: stack ${_compact(stack.toString())}');
      await AppLogger.log(
        'Audiobook export: job kept for resume at "${jobDir.path}"',
      );
      rethrow;
    } finally {
      if (wakelockEnabled) {
        await _disableExportWakelock();
      }
    }
  }

  Future<List<File>> _generateEdgeChunks({
    required AudiobookVoice selected,
    required double speed,
    required List<String> chunks,
    required List<VoiceDictionaryEntry> dictionaryEntries,
    required Directory tempDir,
    AudiobookExportProgressCallback? onProgress,
  }) async {
    final voice = selected.voice;
    await AppLogger.log('Audiobook export Edge: voice=$voice');
    final files = <File>[];
    var completed = 0;

    Future<File> generateChunk(int i) async {
      await _notifyProgress(
        onProgress,
        AudiobookExportProgress(
          stage: AudiobookExportProgressStage.generating,
          current: completed,
          total: chunks.length,
          value: chunks.isEmpty ? null : (completed / chunks.length) * 0.85,
        ),
      );
      final textToSpeak = _voiceDictionary.applyToText(chunks[i], dictionaryEntries);
      final target = File(p.join(tempDir.path, _chunkName(selected, i)));
      final existingSize = await _validAudioSize(target);
      if (existingSize != null) {
        await AppLogger.log(
          'Audiobook export Edge: resume chunk ${i + 1}/${chunks.length} already exists file="${target.path}" bytes=$existingSize',
        );
        completed++;
        await _notifyProgress(
          onProgress,
          AudiobookExportProgress(
            stage: AudiobookExportProgressStage.generating,
            current: completed,
            total: chunks.length,
            value: (completed / chunks.length) * 0.85,
          ),
        );
        return target;
      }

      await AppLogger.log(
        'Audiobook export Edge: chunk ${i + 1}/${chunks.length} textLength=${textToSpeak.length}',
      );
      await _retryChunk(
        label: 'Edge chunk ${i + 1}/${chunks.length}',
        maxAttempts: LibraModel.isVoice(voice) ? 1 : _edgeChunkMaxAttempts,
        retryEmptyMediaForever: GeminiTtsBridge.voices.contains(voice),
        action: () async {
          if (await target.exists()) {
            await target.delete();
          }
          final file = await _edgeTts.speakToFile(
            text: (GeminiTtsBridge.voices.contains(voice) || LibraModel.isVoice(voice)) ? textToSpeak : EdgeTtsText.audiobook(textToSpeak),
            voice: voice,
            pitch: selected.pitch,
            speed: speed,
            geminiLanguage: selected.language,
            libraLanguage: selected.language,
            audiobook: selected.engine == 'libra',
          );
          try {
            final pending = await file.copy('${target.path}.partial');
            final size = await pending.length();
            if (size < 512) {
              throw Exception('File Edge troppo piccolo: $size byte');
            }
            await pending.rename(target.path);
          } finally {
            if (LibraModel.isVoice(voice) && await file.exists()) await file.delete();
          }
          final size = await target.length();
          await AppLogger.log(
            'Audiobook export Edge: chunk ${i + 1}/${chunks.length} file="${target.path}" bytes=$size',
          );
        },
      );
      completed++;
      await _notifyProgress(
        onProgress,
        AudiobookExportProgress(
          stage: AudiobookExportProgressStage.generating,
          current: completed,
          total: chunks.length,
          value: (completed / chunks.length) * 0.85,
        ),
      );
      return target;
    }

    final parallelism = GeminiTtsBridge.voices.contains(voice) ? GeminiTtsBridge.maxParallelRequests : 1;
    for (var start = 0; start < chunks.length; start += parallelism) {
      final end = (start + parallelism).clamp(0, chunks.length);
      files.addAll(await Future.wait([
        for (var i = start; i < end; i++) generateChunk(i),
      ]));
    }

    return files;
  }

  Future<void> _configureSystem(AudiobookVoice selected, double speed) async {
    final pitch = selected.pitch;
    final language = selected.language;
    final voice = selected.voice;
    await AppLogger.log(
      'Audiobook export system: configure language=$language voice=$voice '
      'speed=$speed pitch=$pitch platform=${Platform.operatingSystem}',
    );

    await _flutterTts.awaitSpeakCompletion(true);
    await _flutterTts.setSpeechRate(speed * 0.5);
    await _flutterTts.setPitch(pitch);
    await _flutterTts.setVolume(1.0);
    if (voice.trim().isNotEmpty) {
      await _flutterTts.setVoice({'name': voice, 'locale': language});
    } else {
      await _flutterTts.setLanguage(language);
    }
  }

  /// Generate a short sample using the same parameters as exported chunks.
  Future<File> preview(AudiobookVoice selected, String text) async {
    final speed = await _settings.loadTtsSpeed();
    if (selected.engine != 'system') {
      return _edgeTts.speakToFile(
        text: text, voice: selected.voice, speed: speed, pitch: selected.pitch,
        geminiLanguage: selected.language, libraLanguage: selected.language,
      );
    }
    await _configureSystem(selected, speed);
    final directory = await getTemporaryDirectory();
    final file = File(p.join(directory.path,
        'sonarpad_voice_preview_${const Uuid().v4()}.${Platform.isIOS ? 'caf' : 'wav'}'));
    try {
      await _synthesizeSystemChunkToFile(text, file);
      return file;
    } catch (_) {
      if (await file.exists()) await file.delete();
      rethrow;
    }
  }

  Future<List<File>> _generateSystemChunks({
    required AudiobookVoice selected,
    required List<String> chunks,
    required List<VoiceDictionaryEntry> dictionaryEntries,
    required Directory tempDir,
    required double speed,
    AudiobookExportProgressCallback? onProgress,
  }) async {
    await _configureSystem(selected, speed);
    final files = <File>[];

    for (var i = 0; i < chunks.length; i++) {
      await _notifyProgress(
        onProgress,
        AudiobookExportProgress(
          stage: AudiobookExportProgressStage.generating,
          current: i,
          total: chunks.length,
          value: chunks.isEmpty ? null : (i / chunks.length) * 0.85,
        ),
      );
      final textToSpeak = _voiceDictionary.applyToText(chunks[i], dictionaryEntries);
      final path = p.join(tempDir.path, _chunkName(selected, i));
      final file = File(path);
      final existingSize = await _validAudioSize(file);
      if (existingSize != null) {
        await AppLogger.log(
          'Audiobook export system: resume chunk ${i + 1}/${chunks.length} already exists path="$path" bytes=$existingSize',
        );
        files.add(file);
        await _notifyProgress(
          onProgress,
          AudiobookExportProgress(
            stage: AudiobookExportProgressStage.generating,
            current: i + 1,
            total: chunks.length,
            value: ((i + 1) / chunks.length) * 0.85,
          ),
        );
        continue;
      }
      if (await file.exists()) await file.delete();

      await AppLogger.log(
        'Audiobook export system: synth chunk ${i + 1}/${chunks.length} '
        'textLength=${textToSpeak.length} path="$path"',
      );
      await _retryChunk(
        label: 'system chunk ${i + 1}/${chunks.length}',
        maxAttempts: _systemChunkMaxAttempts,
        action: () async {
          final pending = File(p.join(tempDir.path, 'partial_${p.basename(path)}'));
          if (await pending.exists()) await pending.delete();
          await _synthesizeSystemChunkToFile(textToSpeak, pending);

          final exists = await pending.exists();
          final size = exists ? await pending.length() : 0;
          await AppLogger.log(
            'Audiobook export system: chunk ${i + 1}/${chunks.length} exists=$exists bytes=$size',
          );
          if (!exists || size < 512) {
            throw Exception(
              'La voce di sistema non ha generato un file audio valido per il blocco ${i + 1}: $size byte',
            );
          }
          await pending.rename(path);
        },
      );
      files.add(file);
      await _notifyProgress(
        onProgress,
        AudiobookExportProgress(
          stage: AudiobookExportProgressStage.generating,
          current: i + 1,
          total: chunks.length,
          value: ((i + 1) / chunks.length) * 0.85,
        ),
      );
    }

    return files;
  }

  Future<void> _retryChunk({
    required String label,
    required int maxAttempts,
    bool retryEmptyMediaForever = false,
    required Future<void> Function() action,
  }) async {
    Object? lastError;
    StackTrace? lastStack;

    for (var attempt = 1; ; attempt++) {
      try {
        if (attempt > 1) {
          await AppLogger.log(
            'Audiobook export retry: $label attempt $attempt/$maxAttempts',
          );
        }
        await action();
        if (attempt > 1) {
          await AppLogger.log(
            'Audiobook export retry: $label succeeded on attempt $attempt/$maxAttempts',
          );
        }
        return;
      } catch (error, stack) {
        if (error is GeminiTtsException) rethrow;
        lastError = error;
        lastStack = stack;
        await AppLogger.log(
          'Audiobook export retry: $label failed attempt $attempt/$maxAttempts: $error',
        );
        final emptyMedia = error.toString().contains('File Edge troppo piccolo');
        if (attempt >= maxAttempts && !(retryEmptyMediaForever && emptyMedia)) break;
        await Future.delayed(_retryDelay(attempt));
      }
    }

    await AppLogger.log(
      'Audiobook export retry: $label giving up after $maxAttempts attempts',
    );
    Error.throwWithStackTrace(
        Exception('Errore durante $label dopo $maxAttempts tentativi. Ultimo errore: $lastError'),
        lastStack,
      );
  }

  Duration _retryDelay(int failedAttempt) {
    const delays = <int>[2, 4, 8, 15, 30, 45, 60, 60, 60];
    final index = (failedAttempt - 1).clamp(0, delays.length - 1).toInt();
    return Duration(seconds: delays[index]);
  }

  Future<void> _synthesizeSystemChunkToFile(String text, File output) async {
    final completer = Completer<void>();
    Object? ttsError;

    _flutterTts.setCompletionHandler(() {
      if (!completer.isCompleted) completer.complete();
    });
    _flutterTts.setErrorHandler((message) {
      ttsError = message;
      if (!completer.isCompleted) completer.complete();
    });

    try {
      final result = await _flutterTts.synthesizeToFile(text, output.path, true);
      await AppLogger.log(
        'Audiobook export system: synthesizeToFile returned ${result ?? "null"}',
      );

      if (ttsError != null) {
        throw Exception(ttsError);
      }

      // Alcune implementazioni completano la Future solo dopo la scrittura,
      // altre inviano anche il completion handler. Aspettiamo il file in modo
      // esplicito per coprire entrambi i casi.
      await _waitForFile(output, timeout: const Duration(seconds: 90));
      if (ttsError != null) {
        throw Exception(ttsError);
      }

      if (!completer.isCompleted) {
        // Non tutti i motori inviano completion per synthesizeToFile: se il file
        // esiste ed è non vuoto, consideriamo riuscita la sintesi.
        completer.complete();
      }
      await completer.future.timeout(const Duration(seconds: 5));
    } catch (error) {
      final message = ttsError ?? error;
      await AppLogger.log('Audiobook export system: synthesize failed $message');
      throw Exception(
        'Esportazione con voce di sistema non riuscita. Dettagli: $message',
      );
    }
  }

  Future<void> _waitForFile(File file, {required Duration timeout}) async {
    final deadline = DateTime.now().add(timeout);
    var lastSize = 0;
    var stableChecks = 0;

    while (DateTime.now().isBefore(deadline)) {
      if (await file.exists()) {
        final size = await file.length();
        if (size > 512 && size == lastSize) {
          stableChecks += 1;
          if (stableChecks >= 2) return;
        } else {
          stableChecks = 0;
        }
        lastSize = size;
      }
      await Future.delayed(const Duration(milliseconds: 250));
    }
    throw TimeoutException('Timeout durante la creazione del file TTS di sistema');
  }

  Future<void> _mergeAudioFiles({
    required double volume,
    required List<File> inputFiles,
    required File output,
    required int part,
    required int parts,
    required String title,
    required AudiobookExportFormat format,
    AudiobookExportProgressCallback? onProgress,
  }) async {
    if (inputFiles.isEmpty) {
      throw Exception('Nessun file audio da unire.');
    }
    if (await output.exists()) await output.delete();

    final listFile = File(p.join(p.dirname(inputFiles.first.path), 'concat_list.txt'));
    await listFile.writeAsString(
      inputFiles.map((file) => "file '${_escapeConcatPath(file.path)}'").join('\n'),
      flush: true,
    );

    final args = [
      '-y',
      '-f',
      'concat',
      '-safe',
      '0',
      '-i',
      listFile.path,
      '-vn',
      if (volume != 1) ...['-af', 'volume=$volume'],
      '-metadata',
      'title=$title',
      if (format == AudiobookExportFormat.mp3) ...[
        '-c:a',
        'libmp3lame',
        '-b:a',
        '${_bitrateKbps}k',
      ] else ...[
        '-c:a',
        'aac',
        '-b:a',
        '${_bitrateKbps}k',
        '-movflags',
        '+faststart',
        '-f',
        'mp4',
      ],
      output.path,
    ];

    await _notifyProgress(
      onProgress,
      AudiobookExportProgress(
        stage: AudiobookExportProgressStage.converting,
        current: part,
        total: parts,
        value: parts == 1 ? null : 0.85 + 0.15 * (part - 1) / parts,
      ),
    );
    await AppLogger.log('Audiobook export ffmpeg: args=${args.map(_quoteLogArg).join(" ")}');
    final session = await FFmpegKit.executeWithArguments(args);
    final returnCode = await session.getReturnCode();
    final logs = await session.getAllLogsAsString() ?? '';
    if (!ReturnCode.isSuccess(returnCode)) {
      await AppLogger.log(
        'Audiobook export ffmpeg: failed returnCode=${returnCode?.getValue()} logs="${_compact(logs)}"',
      );
      throw Exception(
        logs.trim().isEmpty ? 'FFmpeg returnCode=${returnCode?.getValue()}' : logs,
      );
    }
    await AppLogger.log(
      'Audiobook export ffmpeg: success returnCode=${returnCode?.getValue()} logs="${_compact(logs)}"',
    );
  }

  Future<void> _notifyProgress(
    AudiobookExportProgressCallback? callback,
    AudiobookExportProgress progress,
  ) async {
    if (callback == null) return;
    await callback(progress);
  }

  Future<Directory> _createPersistentJobDirectory({
    required String key,
    required bool resume,
    required String cleanTitle,
    required AudiobookExportFormat format,
    required String engine,
    required String voiceSignature,
    required String text,
    required int chunks,
  }) async {
    final root = await AppCacheService.directory(
      AppCacheService.audiobookExportsFolder,
    );
    await _cleanupOldJobs(root);

    final dir = Directory(p.join(root.path, key));
    final existed = await dir.exists();
    // A restart is committed only after the new voice choice was confirmed.
    if (!resume && existed) await dir.delete(recursive: true);
    if (!resume && !existed) {
      // Older versions only saved chunks, indexed by the exact voice settings.
      final jobId = _jobId(
        cleanTitle: cleanTitle,
        format: format,
        engine: engine,
        voiceSignature: voiceSignature,
        text: text,
        chunks: chunks,
      );
      final legacy = Directory(p.join(root.path, jobId));
      if (await legacy.exists()) await legacy.rename(dir.path);
    }
    await dir.create(recursive: true);
    await AppLogger.log(
      'Audiobook export: persistent job dir="${dir.path}" existed=$existed',
    );
    return dir;
  }

  Future<void> _deleteJobDirectory(Directory dir) async {
    try {
      if (await dir.exists()) {
        await dir.delete(recursive: true);
      }
      await AppLogger.log('Audiobook export: job deleted "${dir.path}"');
    } catch (error) {
      await AppLogger.log('Audiobook export: job delete failed $error');
    }
  }

  Future<void> _cleanupOldJobs(Directory root) async {
    try {
      if (!await root.exists()) return;
      final now = DateTime.now();
      await for (final entity in root.list()) {
        if (entity is! Directory) continue;
        final stat = await entity.stat();
        if (now.difference(stat.modified).inDays >= 3) {
          await entity.delete(recursive: true);
          await AppLogger.log(
            'Audiobook export: removed old job dir "${entity.path}"',
          );
        }
      }
    } catch (error) {
      await AppLogger.log('Audiobook export: cleanup old jobs failed $error');
    }
  }

  Future<int?> _validAudioSize(File file) async {
    if (!await file.exists()) return null;
    final size = await file.length();
    return size >= 512 ? size : null;
  }

  Future<void> _enableExportWakelock() async {
    if (!(Platform.isIOS || Platform.isAndroid)) return;
    try {
      await WakelockPlus.enable();
      await AppLogger.log('Audiobook export: wakelock enabled');
    } catch (error) {
      await AppLogger.log('Audiobook export: wakelock enable failed $error');
    }
  }

  Future<void> _disableExportWakelock() async {
    if (!(Platform.isIOS || Platform.isAndroid)) return;
    try {
      await WakelockPlus.disable();
      await AppLogger.log('Audiobook export: wakelock disabled');
    } catch (error) {
      await AppLogger.log('Audiobook export: wakelock disable failed $error');
    }
  }

  String _voiceSignature({
    required AudiobookVoice selected,
    required double speed,
    required double pitch,
    required List<VoiceDictionaryEntry> dictionaryEntries,
  }) {
    final engine = selected.engine;
    final voice = selected.voice;
    final language = selected.language;
    var voicePart = '$engine|$voice';
    if (engine == 'system') voicePart = 'system|$language|${voice.isEmpty ? 'default' : voice}';
    if (engine == 'libra' || engine == 'gemini') voicePart += '|$language';
    voicePart += '|shared-chunks-v3';
    final dictionaryPart = dictionaryEntries
        .map((entry) => '${entry.original}\t${entry.replacement}\t${entry.matchCase}')
        .join('\n');
    return '$voicePart|speed=$speed|pitch=$pitch|dict=${_stableHash(dictionaryPart)}';
  }

  String _jobId({
    required String cleanTitle,
    required AudiobookExportFormat format,
    required String engine,
    required String voiceSignature,
    required String text,
    required int chunks,
  }) {
    final base = _safeBaseName(cleanTitle)
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
        .replaceAll(RegExp(r'_+'), '_')
        .replaceAll(RegExp(r'^_|_$'), '');
    final compactBase = base.isEmpty
        ? 'documento'
        : (base.length > 48 ? base.substring(0, 48) : base);
    return '${compactBase}_${format.extension}_${engine}_${_stableHash(voiceSignature)}_${chunks}_${_stableHash(text)}';
  }

  String _stableHash(String value) {
    var hash = 0x811c9dc5;
    for (final unit in value.codeUnits) {
      hash ^= unit;
      hash = (hash * 0x01000193) & 0xffffffff;
    }
    return hash.toRadixString(16).padLeft(8, '0');
  }

  String _normalizeText(String text) {
    return text
        .replaceAll('\r\n', '\n')
        .replaceAll('\u200B', '')
        .replaceAll('\uFEFF', '')
        .trim();
  }

  String _safeBaseName(String value) {
    final cleaned = value
        .replaceAll('/', ' ')
        .replaceAll('\\', ' ')
        .replaceAll(':', ' ')
        .replaceAll('*', ' ')
        .replaceAll('?', ' ')
        .replaceAll('"', ' ')
        .replaceAll('<', ' ')
        .replaceAll('>', ' ')
        .replaceAll('|', ' ')
        .split(' ')
        .where((part) => part.trim().isNotEmpty)
        .join(' ')
        .trim();
    return cleaned.isEmpty ? 'Documento' : cleaned;
  }

  String _escapeConcatPath(String path) => path.replaceAll("'", "'\\''");

  String _quoteLogArg(String value) {
    if (value.isEmpty) return '""';
    if (!value.contains(RegExp(r'\s'))) return value;
    return '"${value.replaceAll('"', '\\"')}"';
  }

  String _compact(String value) {
    final oneLine = value.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (oneLine.length <= 1500) return oneLine;
    return '${oneLine.substring(0, 1500)}...';
  }
}

enum AudiobookExportFormat {
  mp3('mp3'),
  m4b('m4b');

  const AudiobookExportFormat(this.extension);
  final String extension;
}
