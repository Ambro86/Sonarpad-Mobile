import 'audiobook_voice.dart';
import '../tts/libra_model.dart';
import '../tts/gemini_tts_bridge.dart';
import 'dart:async';
import 'dart:io';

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


  Future<File> export({
    required String text,
    required String title,
    required String outputDirectory,
    required AudiobookExportFormat format,
    AudiobookVoice? selection,
    String fileNameSuffix = 'audiobook',
    AudiobookExportProgressCallback? onProgress,
  }) async {
    final cleanTitle = _safeBaseName(title);
    final extension = format.extension;
    final safeSuffix = _safeBaseName(fileNameSuffix);
    final output = File(p.join(outputDirectory, '${cleanTitle}_$safeSuffix.$extension'));

    await AppLogger.log(
      'Audiobook export: start title="$cleanTitle" format=${format.name} '
      'textLength=${text.length} output="${output.path}"',
    );

    final selected = selection ?? await AudiobookVoice.load(_settings);
    final engine = selected.engine;
    final normalizedText = engine == 'edge'
        ? EdgeTtsText.audiobook(_normalizeText(text)) : _normalizeText(text);
    if (normalizedText.trim().isEmpty) {
      await AppLogger.log('Audiobook export: abort, no exportable text');
      throw Exception('Nessun testo esportabile per l\'audiolibro.');
    }

    final chunks = _edgeTts.splitTextForStreaming(
      normalizedText,
      maxChunkChars: _maxChunkChars,
    );
    if (chunks.isEmpty) {
      await AppLogger.log('Audiobook export: abort, split produced zero chunks');
      throw Exception('Nessun blocco audio generabile.');
    }

    final speed = await _settings.loadTtsSpeed();
    final pitch = selected.pitch;
    final dictionaryEntries = await _voiceDictionary.loadEntries();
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

    final voiceSignature = _voiceSignature(
      selected: selected,
      speed: speed,
      pitch: pitch,
      dictionaryEntries: dictionaryEntries,
    );
    final jobDir = await _createPersistentJobDirectory(
      cleanTitle: cleanTitle,
      format: format,
      engine: engine,
      voiceSignature: voiceSignature,
      text: normalizedText,
      chunks: chunks.length,
    );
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
      await _mergeAudioFiles(
        volume: selected.volume,
        inputFiles: generatedFiles,
        output: output,
        title: cleanTitle,
        format: format,
        onProgress: onProgress,
      );

      await _notifyProgress(
        onProgress,
        AudiobookExportProgress(
          stage: AudiobookExportProgressStage.finalizing,
          current: chunks.length,
          total: chunks.length,
          value: 1,
        ),
      );

      final exists = await output.exists();
      final size = exists ? await output.length() : 0;
      await AppLogger.log(
        'Audiobook export: completed output="${output.path}" exists=$exists bytes=$size',
      );
      if (!exists || size < 1024) {
        throw Exception('File audiolibro non creato o troppo piccolo: $size byte');
      }
      await _deleteJobDirectory(jobDir);
      return output;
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
      final target = File(p.join(tempDir.path, 'chunk_${i.toString().padLeft(5, '0')}.${(GeminiTtsBridge.voices.contains(voice) || LibraModel.isVoice(voice)) ? 'wav' : 'mp3'}'));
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
            await file.copy(target.path);
          } finally {
            if (LibraModel.isVoice(voice) && await file.exists()) await file.delete();
          }
          final size = await target.length();
          if (size < 512) {
            throw Exception('File Edge troppo piccolo: $size byte');
          }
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
    final tempExtension = Platform.isIOS ? 'caf' : 'wav';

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
      final path = p.join(
        tempDir.path,
        'system_chunk_${i.toString().padLeft(5, '0')}.$tempExtension',
      );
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
          if (await file.exists()) await file.delete();
          await _synthesizeSystemChunkToFile(textToSpeak, file);

          final exists = await file.exists();
          final size = exists ? await file.length() : 0;
          await AppLogger.log(
            'Audiobook export system: chunk ${i + 1}/${chunks.length} exists=$exists bytes=$size',
          );
          if (!exists || size < 512) {
            throw Exception(
              'La voce di sistema non ha generato un file audio valido per il blocco ${i + 1}: $size byte',
            );
          }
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
        current: inputFiles.length,
        total: inputFiles.length,
        value: null,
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

    final jobId = _jobId(
      cleanTitle: cleanTitle,
      format: format,
      engine: engine,
      voiceSignature: voiceSignature,
      text: text,
      chunks: chunks,
    );
    final dir = Directory(p.join(root.path, jobId));
    final existed = await dir.exists();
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
