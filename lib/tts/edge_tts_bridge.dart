import 'gemini_tts_bridge.dart';
import 'libra_model.dart';
import 'libra_pcm_playback.dart';
import 'libra_native.dart' show LibraWorker;
import 'libra_metal_reading.dart';
import 'edge_tts_retry.dart';
import 'libra_tts_bridge.dart';
import 'edge_tts_text.dart';
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';
import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/app_logger.dart';
import 'edge_tts_protocol.dart';
import 'edge_tts_gec_v2.dart';

class EdgeTtsBridge {
  final _gemini = <GeminiTtsBridge>{};
  final _libra = <LibraTtsBridge>{};
  HttpClient? _activeClient;
  WebSocket? _activeSocket;
  bool _cancelled = false;

  void cancelGeminiSpeech() {
    for (final bridge in _gemini) { bridge.cancel(); }
    for (final bridge in _libra) { bridge.cancel(); }
  }

  void cancel() {
    _cancelled = true;
    cancelGeminiSpeech();
    _activeClient?.close(force: true);
    unawaited(_activeSocket?.close());
  }

  void _checkCancelled() {
    if (_cancelled) throw StateError('AUDIO_DESCRIPTION_CANCELLED');
  }

  static const String _trustedClientToken = EdgeTtsProtocol.clientToken;

  bool get isAvailable => true;
  String? get lastLibraryPath => "Puro Dart (Nessuna libreria C)";

  /// Keep a bounded window of complete sentences, delivering in reading order
  /// even when the next, shorter sentence finishes first.
  Stream<File> libraReadingFiles(Iterable<String> text, String voice, {
    required bool Function() active,
    bool bufferForPlayback = false,
    LibraPcmPlayback? progressive,
    void Function(int)? onFirstPcm,
    void Function(int)? onStartupWait,
    String? language,
    double? speed,
    double? pitch,
  }) async* {
    final metal = await LibraMetalReading.callbacks();
    final phrases = text.where(EdgeTtsRetry.isTextUsable).iterator;
    final pending = <Future<File>>[];
    final jobs = <LibraTtsBridge>{};
    final limit = LibraWorker.readAheadLimit;
    final startup = Stopwatch()..start();
    final firstLengths = <int>[];
    var first = true;
    var submitted = 0, consumed = 0;
    var exhausted = false;
    var stopped = false;
    // Leave room for short sentences that finish before a preceding long one.
    // Backpressure still bounds both outstanding work and temporary files.
    var window = math.min(2, limit);
    void fill() {
      while (!stopped && active() && !exhausted &&
          jobs.length < limit && pending.length < window) {
        if (!phrases.moveNext()) {
          exhausted = true;
          break;
        }
        if (firstLengths.length < 2) firstLengths.add(phrases.current.length);
        final bridge = LibraTtsBridge();
        jobs.add(bridge);
        _libra.add(bridge);
        final index = submitted++;
        progressive?.add(index);
        final ready = bridge.speakToFile(
          phrases.current, voice, readingAhead: limit > 1, metal: metal,
          onFirstPcm: index == 0 ? onFirstPcm : null,
          onBlock: progressive == null ? null : (pcm, stamp) {
            progressive.block(index, pcm, stamp);
            if (index == 0 && window < limit * 2 && !stopped) {
              window = limit * 2;
              fill();
            }
          },
          language: language, speed: speed, pitch: pitch,
        ).then((file) {
          progressive?.completed(index, file);
          jobs.remove(bridge);
          _libra.remove(bridge);
          fill();
          return file;
        }, onError: (Object error, StackTrace stack) {
          jobs.remove(bridge);
          _libra.remove(bridge);
          stopped = true;
          progressive?.failed(error, stack);
          Error.throwWithStackTrace(error, stack);
        });
        // A later sentence can fail before the reader reaches it.
        ready.ignore();
        pending.add(ready);
      }
    }
    try {
      fill();
      await AppLogger.log('[Libra] live readAhead=$limit initial=${pending.length}');
      while (pending.isNotEmpty && active()) {
        if (progressive != null) {
          if (first) {
            await progressive.waitForStart(active);
            onStartupWait?.call(progressive.startupHoldMs);
          }
          yield* progressive.pieces(consumed++, active);
          if (!active()) break;
          await pending.removeAt(0);
          first = false;
          window = limit * 2;
          fill();
          continue;
        }
        final file = await pending.first;
        if (!active()) break;
        pending.removeAt(0);
        window = limit * 2;
        fill();
        if (first && bufferForPlayback && pending.isNotEmpty && firstLengths.length == 2) {
          // A short headline can finish playing before a longer next sentence is
          // ready. Use the actual first render and WAV duration to estimate the
          // lead needed, capped so a slow phone can still start a long article.
          final firstMs = startup.elapsedMilliseconds;
          final audioMs = (await file.length() - 44) ~/ 48;
          final leadMs = (firstMs * (firstLengths[1] / firstLengths[0] - 1) - audioMs)
              .round().clamp(0, 6000);
          if (firstMs > audioMs && leadMs > 0) {
            final wait = Stopwatch()..start();
            await Future.any<void>([
              pending.first.then<void>((_) {}, onError: (Object _, StackTrace _) {}),
              Future<void>.delayed(Duration(milliseconds: leadMs)),
            ]);
            onStartupWait?.call(wait.elapsedMilliseconds);
            await AppLogger.log('[Libra] initial bufferMs=${wait.elapsedMilliseconds} firstAudioMs=$audioMs');
          }
        }
        first = false;
        if (!active()) {
          if (await file.exists()) await file.delete();
          break;
        }
        yield file;
      }
    } finally {
      stopped = true;
      for (final bridge in jobs) { bridge.cancel(); }
      for (final ready in pending) {
        await ready.then<void>((file) async { if (await file.exists()) await file.delete(); },
            onError: (Object _, StackTrace _) {});
      }
    }
  }

  Future<File> speakToFile({
    required String text,
    String voice = 'it-IT-IsabellaNeural',
    double? speed,
    double? pitch,
    String? geminiLanguage,
    String? libraLanguage,
  }) async {
    _checkCancelled();
    if (LibraModel.isVoice(voice)) {
      final bridge = LibraTtsBridge();
      _libra.add(bridge);
      try {
        return await bridge.speakToFile(text, voice, speed: speed, pitch: pitch, language: libraLanguage);
      } finally {
        _libra.remove(bridge);
      }
    }
    if (GeminiTtsBridge.voices.contains(voice)) {
      final gemini = GeminiTtsBridge();
      _gemini.add(gemini);
      try {
        return await gemini.speakToFile(text: text, voice: voice, speed: speed, pitch: pitch, language: geminiLanguage);
      } finally {
        _gemini.remove(gemini);
      }
    }
    final dir = await getTemporaryDirectory();
    final outPath = p.join(
      dir.path,
      'sonarpad_edge_tts_${DateTime.now().millisecondsSinceEpoch}_${const Uuid().v4()}.mp3',
    );

    // Inizia log (simile al comportamento precedente in Rust per la pagina di log)
    final logFile = File('$outPath.log.txt');
    await logFile.writeAsString('start voice=$voice text_len=${text.length}\n');

    // Recupera impostazioni velocità e tono. Quando il chiamante passa
    // valori espliciti, per esempio dal pulsante "Test voce" delle
    // impostazioni, usiamo quelli subito senza aspettare il salvataggio.
    final prefs = await SharedPreferences.getInstance();
    final effectiveSpeed =
        (speed ?? prefs.getDouble('sonarpad_tts_speed') ?? 1.0)
            .clamp(0.5, 2.0)
            .toDouble();
    final effectivePitch =
        (pitch ?? prefs.getDouble('sonarpad_tts_pitch') ?? 1.0)
            .clamp(0.5, 2.0)
            .toDouble();

    await logFile.writeAsString(
      'params speed=$effectiveSpeed pitch=$effectivePitch\n',
      mode: FileMode.append,
    );

    final ratePercent = ((effectiveSpeed - 1.0) * 100).round();
    final rateStr = ratePercent >= 0 ? '+$ratePercent%' : '$ratePercent%';

    final pitchPercent = ((effectivePitch - 1.0) * 100).round();
    final pitchStr = pitchPercent >= 0 ? '+$pitchPercent%' : '$pitchPercent%';

    try {
      final audioData = await _downloadAudio(
        text,
        voice,
        rateStr,
        pitchStr,
        logFile,
      );
      _checkCancelled();
      if (audioData.isEmpty) {
        throw Exception("Edge TTS ha restituito audio vuoto");
      }
      final file = File(outPath);
      await file.writeAsBytes(audioData);

      final size = await file.length();
      if (size < 1000) {
        throw Exception('File audio troppo piccolo o vuoto: $size byte');
      }
      return file;
    } catch (e) {
      _checkCancelled();
      final safe = _safeError(e);
      await logFile.writeAsString(
        'Errore Edge TTS: $safe\n',
        mode: FileMode.append,
      );
      throw Exception('Edge TTS error: $safe');
    }
  }

  Future<List<File>> speakToChunkFiles({
    required String text,
    String voice = 'it-IT-IsabellaNeural',
    int maxChunkChars = 650,
    void Function(int index, int total, File file)? onChunkReady,
  }) async {
    final chunks = splitTextForStreaming(text, maxChunkChars: maxChunkChars);
    final files = <File>[];
    for (var i = 0; i < chunks.length; i++) {
      final file = await speakToFile(text: chunks[i], voice: voice);
      files.add(file);
      onChunkReady?.call(i, chunks.length, file);
    }
    return files;
  }

  List<String> splitTextForStreaming(String text, {int maxChunkChars = 650}) {
    final chunks = <String>[];

    // Normalizziamo \r\n in \n per evitare problemi su Windows
    final normalizedText = text.replaceAll('\r\n', '\n');

    // Dividiamo il testo in paragrafi veri e propri (doppi a capo).
    // Questo garantisce che titoli o paragrafi distinti non vengano mai fusi.
    final paragraphs = normalizedText.split(RegExp(r'\n{2,}'));

    for (final p in paragraphs) {
      // Normalizziamo tutti gli spazi (inclusi singoli \n) all'interno del paragrafo
      final cleaned = p
          .replaceAll(RegExp(r'\s+'), ' ')
          .replaceAll('...', '…')
          .trim();

      if (cleaned.isEmpty) continue;

      final sentenceMatches = RegExp(
        r'[^.!?。！？]+[.!?。！？]?',
      ).allMatches(cleaned);
      final sentences = sentenceMatches
          .map((m) => m.group(0)?.trim() ?? '')
          .where((s) => s.isNotEmpty)
          .toList();

      final buffer = StringBuffer();

      void flush() {
        final value = buffer.toString().trim();
        if (value.isNotEmpty) chunks.add(value);
        buffer.clear();
      }

      for (final sentence in sentences) {
        if (sentence.length > maxChunkChars) {
          flush();
          var start = 0;
          while (start < sentence.length) {
            var end = start + maxChunkChars;
            if (end >= sentence.length) {
              chunks.add(sentence.substring(start).trim());
              break;
            }
            final cut = sentence.lastIndexOf(' ', end);
            if (cut > start + 80) end = cut;
            chunks.add(sentence.substring(start, end).trim());
            start = end;
          }
        } else {
          if (buffer.length + sentence.length > maxChunkChars) {
            flush();
          }
          buffer.write(sentence);
          buffer.write(' ');
        }
      }

      // Forza il flush alla fine del paragrafo: i titoli restano separati!
      flush();
    }

    return chunks;
  }

  // Try the current service first, then the previous service if needed.
  // The caller's existing retry loop controls further attempts and Stop:
  // the bridge must never spin forever after its reading session has ended.
  Future<List<int>> _downloadAudio(
    String text,
    String voice,
    String rateStr,
    String pitchStr,
    File logFile,
  ) async {
    Object? lastError;
    for (final endpoint in EdgeTtsEndpoint.values) {
      _checkCancelled();
      try {
        return await _downloadEndpointAudio(
          text,
          voice,
          rateStr,
          pitchStr,
          logFile,
          endpoint,
        );
      } catch (error) {
        _checkCancelled();
        lastError = error;
        if (error.toString().contains('429')) {
          // Preserve caller-level rate-limit cooldown; do not immediately
          // switch endpoints and multiply requests when Microsoft sends 429.
          rethrow;
        }
        final label = EdgeTtsProtocol.label(endpoint);
        await _logEdge(
          logFile,
          'Edge TTS: endpoint=$label failed: ${_safeError(error)}',
        );
        if (!_isTemporaryError(error)) rethrow;
      }
    }
    throw lastError ?? StateError('Edge TTS: no endpoint available');
  }

  Future<List<int>> _downloadEndpointAudio(
    String text,
    String voice,
    String rateStr,
    String pitchStr,
    File logFile,
    EdgeTtsEndpoint endpoint,
  ) async {
    final requestId = const Uuid().v4().replaceAll('-', '');
    final url = EdgeTtsProtocol.url(
      endpoint: endpoint,
      connectionId: requestId,
      signature: endpoint == EdgeTtsEndpoint.modernV2
          ? EdgeTtsGecV2.generate(clientToken: _trustedClientToken)
          : _generateSecMsGec(),
    );
    final label = EdgeTtsProtocol.label(endpoint);
    WebSocket? ws;
    HttpClient? client;
    try {
      _checkCancelled();
      client = HttpClient()..userAgent = EdgeTtsProtocol.userAgent(endpoint);
      _activeClient = client;
      // Never log the URL or query parameters: they contain authentication.
      await _logEdge(logFile, 'Edge TTS: connecting endpoint=$label');
      ws = await WebSocket.connect(
        url.toString(),
        customClient: client,
        headers: {
          'Pragma': 'no-cache',
          'Cache-Control': 'no-cache',
          'Origin': 'chrome-extension://jdiccldimpdaibmpdkjnbmckianbfold',
          'Accept-Language': 'it-IT,it;q=0.9,en-US;q=0.8,en;q=0.7',
          'Cookie': 'muid=${_generateMuid()};',
        },
      ).timeout(const Duration(seconds: 20));
      _activeSocket = ws;
      _checkCancelled();
      await _logEdge(
        logFile,
        'Edge TTS: WebSocket connected (HTTP 101), endpoint=$label',
      );

      final dateString = _getDateString();
      final configMsg =
          'X-Timestamp:$dateString\r\nContent-Type:application/json; charset=utf-8\r\nPath:speech.config\r\n\r\n'
          '{"context":{"synthesis":{"audio":{"metadataoptions":{"sentenceBoundaryEnabled":"false","wordBoundaryEnabled":"false"},"outputFormat":"audio-24khz-48kbitrate-mono-mp3"}}}}';
      ws.add(configMsg);
      final ssml = _mkssml(text, voice, rateStr, pitchStr);
      ws.add(
        'X-RequestId:$requestId\r\nContent-Type:application/ssml+xml\r\n'
        'X-Timestamp:${dateString}Z\r\nPath:ssml\r\n\r\n$ssml',
      );

      final turn = EdgeTtsTurn();
      final completed = Completer<void>();
      final subscription = ws.listen(
        (dynamic data) {
          if (data is String) {
            turn.acceptText(data);
            if (turn.ended && !completed.isCompleted) completed.complete();
          } else if (data is List<int>) {
            turn.acceptBinary(data);
          }
        },
        onError: (Object error, StackTrace stack) {
          if (!completed.isCompleted) completed.completeError(error, stack);
        },
        onDone: () {
          if (!completed.isCompleted) {
            completed.completeError(
              StateError('Edge connection closed without turn.end'),
            );
          }
        },
        cancelOnError: true,
      );

      try {
        await completed.future.timeout(const Duration(seconds: 60));
        _checkCancelled();
        final audio = turn.completedAudio();
        await _logEdge(
          logFile,
          'Edge TTS: SYNTHESIS SUCCEEDED, endpoint=$label '
          'audio_bytes=${audio.length} path=mobile',
        );
        return audio;
      } finally {
        await subscription.cancel();
      }
    } finally {
      if (ws != null) {
        try {
          await ws.close().timeout(const Duration(seconds: 2));
        } catch (_) {}
      }
      if (identical(_activeSocket, ws)) _activeSocket = null;
      client?.close(force: true);
      if (identical(_activeClient, client)) _activeClient = null;
    }
  }

  Future<void> _logEdge(File logFile, String message) async {
    // The app diagnostics include the selected endpoint, but never its key.
    await AppLogger.log(message);
    await logFile.writeAsString('$message\n', mode: FileMode.append);
  }

  String _safeError(Object error) {
    // Do not log an exception's full URL or any query-string credentials.
    final raw = error.toString();
    final scrubbed = raw.replaceAll(
      RegExp(r'(wss?://|https?://)\S+', caseSensitive: false),
      '[url omitted]',
    );
    return scrubbed.length > 240 ? scrubbed.substring(0, 240) : scrubbed;
  }

  bool _isTemporaryError(Object error) {
    if (error is TimeoutException ||
        error is SocketException ||
        error is HttpException ||
        error is WebSocketException ||
        error is HandshakeException) {
      return true;
    }
    final e = error.toString().toLowerCase();
    return const [
      '403',
      '429',
      '500',
      '502',
      '503',
      '504',
      'timeout',
      'connection',
      'socket',
      'network',
      'websocket',
      'reset',
      'broken pipe',
      'turn.end',
      'empty audio',
      'incomplete audio',
      'eof',
      'audio vuoto',
    ].any(e.contains);
  }

  String _generateSecMsGec() {
    const winEpoch = 11644473600;
    final ticks =
        (DateTime.now().toUtc().millisecondsSinceEpoch / 1000).truncate() +
        winEpoch;
    final roundedTicks = (ticks - (ticks % 300)) * 10000000;
    final strToHash = "$roundedTicks$_trustedClientToken";
    final bytes = utf8.encode(strToHash);
    final digest = sha256.convert(bytes);
    return digest.toString().toUpperCase();
  }

  String _generateMuid() {
    final random = math.Random.secure();
    final bytes = List<int>.generate(16, (i) => random.nextInt(256));
    return bytes
        .map((b) => b.toRadixString(16).padLeft(2, '0'))
        .join()
        .toUpperCase();
  }

  String _getDateString() {
    final now = DateTime.now().toUtc();
    final weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    final weekday = weekdays[now.weekday - 1];
    final month = months[now.month - 1];
    final day = now.day.toString().padLeft(2, '0');
    final year = now.year.toString();
    final hour = now.hour.toString().padLeft(2, '0');
    final minute = now.minute.toString().padLeft(2, '0');
    final second = now.second.toString().padLeft(2, '0');

    return "$weekday $month $day $year $hour:$minute:$second GMT+0000 (Coordinated Universal Time)";
  }

  String _mkssml(String text, String voice, String rateStr, String pitchStr) {
    final langParts = voice.split('-');
    final lang = langParts.length >= 2
        ? "${langParts[0]}-${langParts[1]}"
        : "it-IT";
    final sanitizedText = _escapeXml(_sanitizeText(text));
    return "<speak version='1.0' xmlns='http://www.w3.org/2001/10/synthesis' xml:lang='$lang'><voice name='$voice'><prosody pitch='$pitchStr' rate='$rateStr' volume='+0%'>$sanitizedText</prosody></voice></speak>";
  }

  String _sanitizeText(String text) {
    return EdgeTtsText.sanitize(text)
        .replaceAll(RegExp(r'[\x00-\x1F\x7F]'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  String _escapeXml(String text) {
    return text
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&apos;');
  }
}
