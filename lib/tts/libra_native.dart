import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:isolate';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:ffi/ffi.dart';
import 'package:onnxruntime_plus/onnxruntime_plus.dart';

import '../utils/app_logger.dart';
import 'libra_text.dart';
import 'libra_pcm_playback.dart';

@Native<
  Pointer<Void> Function(Pointer<Void>, Pointer<Utf8>, Int32, Pointer<Utf8>)
>(symbol: 'libra_open')
external Pointer<Void> _open(
  Pointer<Void> api,
  Pointer<Utf8> dir,
  int threads,
  Pointer<Utf8> error,
);
@Native<
  Pointer<Void> Function(
    Pointer<Void>,
    Pointer<Utf8>,
    Int32,
    Pointer<Void>,
    Pointer<Void>,
    Pointer<Void>,
    Pointer<Utf8>,
  )
>(symbol: 'libra_open_metal')
external Pointer<Void> _openMetal(
  Pointer<Void> api,
  Pointer<Utf8> dir,
  int threads,
  Pointer<Void> create,
  Pointer<Void> run,
  Pointer<Void> release,
  Pointer<Utf8> error,
);
@Native<Int32 Function(Pointer<Void>)>(symbol: 'libra_metal_status')
external int _metalStatus(Pointer<Void> model);
@Native<Void Function(Pointer<Void>)>(symbol: 'libra_close')
external void _close(Pointer<Void> model);
@Native<
  Int32 Function(
    Pointer<Void>,
    Pointer<Int64>,
    Int32,
    Int32,
    Int32,
    Int32,
    Int32,
    Pointer<Utf8>,
    Pointer<Pointer<Int16>>,
    Pointer<Int64>,
    Pointer<NativeFunction<_PcmCallback>>,
    Pointer<Utf8>,
  )
>(symbol: 'libra_render')
external int _render(
  Pointer<Void> model,
  Pointer<Int64> tokens,
  int count,
  int voice,
  int language,
  int limit,
  int seed,
  Pointer<Utf8> cancel,
  Pointer<Pointer<Int16>> out,
  Pointer<Int64> firstPcmUs,
  Pointer<NativeFunction<_PcmCallback>> notify,
  Pointer<Utf8> error,
);

typedef _PcmCallback = Void Function(Pointer<Int16>, Int32, Int64);
typedef LibraPcmListener = void Function(Uint8List pcm, int firstPcmUs);

class _Session {
  _Session(String directory, this.threads, List<int>? metal, SendPort log)
    : requestedMetal = metal != null,
      config = jsonDecode(File('$directory/config.json').readAsStringSync()),
      tokenizer = LibraTokenizer(
        jsonDecode(File('$directory/tokenizer.json').readAsStringSync()),
      ) {
    handle = using((arena) {
      final error = arena<Uint8>(1024).cast<Utf8>();
      final api = OrtEnv.instance.ortApiPtr.cast<Void>();
      final dir = directory.toNativeUtf8(allocator: arena);
      if (metal != null) {
        final gpu = _openMetal(
          api,
          dir,
          threads,
          Pointer.fromAddress(metal[0]),
          Pointer.fromAddress(metal[1]),
          Pointer.fromAddress(metal[2]),
          error,
        );
        if (gpu != nullptr) return gpu;
        log.send(
          'Metal initialization failed, using CPU: ${error.toDartString()}',
        );
      }
      final result = _open(api, dir, threads, error);
      if (result == nullptr) throw StateError(error.toDartString());
      return result;
    });
  }
  late final Pointer<Void> handle;
  final int threads;
  final bool requestedMetal;
  int _lastStatus = 0;
  void logBackend(SendPort replies) {
    if (!requestedMetal) return;
    final status = _metalStatus(handle);
    if (status == _lastStatus) return;
    _lastStatus = status;
    replies.send(
      status == 1
          ? 'Predictor first feed-forward block executed on Metal FP32'
          : 'Metal command failed, Predictor continuing on CPU',
    );
  }

  final LibraTokenizer tokenizer;
  final Map<String, dynamic> config;

  _Speech prepare(String text, String voice, String lang) {
    final language = config['languages'][lang] ?? config['languages']['en'];
    final speaker = (config['voices'] as List).firstWhere(
      (v) => v['display'] == voice,
    );
    final cps = (language['chars_per_second'] as num).toDouble();
    final parts = <(List<int>, int)>[];
    for (final part in libraUtterances(text, cps)) {
      final tokens = tokenizer.encode(part);
      if (tokens.isNotEmpty) {
        parts.add((
          tokens,
          math.min(1200, (part.runes.length / cps * 12.5 * 2.5).floor() + 75),
        ));
      }
    }
    return (handle.address, speaker['id'] as int, language['id'] as int, parts);
  }
}

typedef _Speech = (int, int, int, List<(List<int>, int)>);

Future<(int, int)> _writeAhead(
  _Speech speech,
  String path,
  SendPort? progress,
  int id,
) => Isolate.run(() => _writeSpeech(speech, path, progress, id));

(int, int) _writeSpeech(
  _Speech speech,
  String path, [
  SendPort? progress,
  int id = 0,
]) {
  final (address, voice, language, parts) = speech;
  final file = File(path).openSync(mode: FileMode.write);
  final callback = progress == null
      ? null
      : NativeCallable<_PcmCallback>.isolateLocal((
          Pointer<Int16> data,
          int count,
          int firstPcmUs,
        ) {
          final bytes = TransferableTypedData.fromList([
            data.cast<Uint8>().asTypedList(count * 2),
          ]);
          progress.send((id, firstPcmUs, bytes));
        });
  try {
    file.writeFromSync(Uint8List(44));
    var samples = 0, index = 0, firstPcmUs = 0;
    for (final (ids, cap) in parts) {
      using((arena) {
        final input = arena<Int64>(ids.length);
        input.asTypedList(ids.length).setAll(0, ids);
        final out = arena<Pointer<Int16>>();
        final error = arena<Uint8>(1024).cast<Utf8>();
        final firstBlock = arena<Int64>();
        final count = _render(
          Pointer<Void>.fromAddress(address),
          input,
          ids.length,
          voice,
          language,
          cap,
          (index * 7919) & 0x7fffffff,
          '$path.cancel'.toNativeUtf8(allocator: arena),
          out,
          index == 0 ? firstBlock : nullptr,
          index == 0 && callback != null ? callback.nativeFunction : nullptr,
          error,
        );
        if (count < 1) throw StateError(error.toDartString());
        if (index == 0) firstPcmUs = firstBlock.value;
        try {
          if (index++ > 0) {
            file.writeFromSync(Uint8List(7200 * 2));
            samples += 7200;
          }
          file.writeFromSync(out.value.cast<Uint8>().asTypedList(count * 2));
          samples += count;
        } finally {
          malloc.free(out.value);
        }
      });
    }
    if (samples == 0) throw StateError('Libra: empty text');
    file.setPositionSync(0);
    file.writeFromSync(libraWavHeader(samples));
    return (samples, firstPcmUs);
  } finally {
    callback?.close();
    file.closeSync();
  }
}

void _serve(SendPort replies) async {
  final requests = ReceivePort();
  replies.send(requests.sendPort);
  _Session? session;
  final running = <Future<void>>{};
  await for (final request in requests) {
    if (request == null) break;
    final (id, dir, text, voice, lang, path, threads, ahead, partial, metal) =
        request
            as (
              int,
              String,
              String,
              String,
              String,
              String,
              int,
              bool,
              bool,
              List<int>?,
            );
    try {
      final reopen =
          session?.threads != threads ||
          session?.requestedMetal != (metal != null);
      if (reopen || !ahead) await Future.wait(running);
      if (running.length >= LibraWorker.readAheadLimit) {
        await Future.any(running);
      }
      if (File('$path.cancel').existsSync()) {
        throw StateError('AUDIO_DESCRIPTION_CANCELLED');
      }
      if (reopen) {
        if (session != null) _close(session.handle);
        session = null;
        replies.send('opening ONNX sessions threads=$threads');
        session = _Session(dir, threads, metal, replies);
      }
      final current = session!;
      final speech = current.prepare(text, voice, lang);
      if (ahead) {
        late final Future<void> job;
        job = _writeAhead(speech, path, partial ? replies : null, id)
            .then<void>(
              (samples) {
                current.logBackend(replies);
                replies.send((id, null, samples));
              },
              onError: (Object error) =>
                  replies.send((id, 'render: $error', null)),
            )
            .whenComplete(() => running.remove(job));
        running.add(job);
      } else {
        final result = _writeSpeech(speech, path);
        current.logBackend(replies);
        replies.send((id, null, result));
      }
    } catch (e) {
      replies.send((id, e.toString(), null));
    }
  }
  await Future.wait(running);
  if (session != null) _close(session.handle);
  requests.close();
}

/// Reading jobs share one set of ONNX weights and have independent audio and KV caches.
class LibraWorker {
  static int get readAheadLimit => math.min(4, Platform.numberOfProcessors);
  static LibraWorker? _current;
  final _ready = Completer<SendPort>();
  final _jobs = <int, Completer<(int, int)>>{};
  final _progress = <int, LibraPcmListener>{};
  final _closed = Completer<void>();
  int _next = 0;
  Timer? _idle;
  LibraWorker._() {
    final receive = ReceivePort();
    void failed(Object error) {
      if (!_ready.isCompleted) _ready.completeError(error);
      for (final job in _jobs.values) {
        job.completeError(error);
      }
      _jobs.clear();
      _progress.clear();
      if (identical(_current, this)) _current = null;
      _idle?.cancel();
      receive.close();
      if (!_closed.isCompleted) _closed.complete();
    }

    receive.listen((msg) {
      if (msg is String) {
        unawaited(AppLogger.log('[Libra] $msg'));
        return;
      }
      if (msg is SendPort) {
        _ready.complete(msg);
        return;
      }
      if (msg case (int id, int firstPcmUs, TransferableTypedData payload)) {
        _progress[id]?.call(payload.materialize().asUint8List(), firstPcmUs);
        return;
      }
      if (msg case (int id, final String? error, final (int, int)? result)) {
        _progress.remove(id);
        final job = _jobs.remove(id)!;
        if (error == null) {
          job.complete(result!);
        } else {
          job.completeError(StateError(error));
        }
        if (_jobs.isEmpty) {
          _idle = Timer(const Duration(seconds: 45), _closeWhenIdle);
        }
        return;
      }
      failed(StateError('Libra worker closed: $msg'));
    });
    unawaited(
      Isolate.spawn(
        _serve,
        receive.sendPort,
        onExit: receive.sendPort,
        onError: receive.sendPort,
      ).then<void>((_) {}, onError: (Object e) => failed(e)),
    );
  }

  void _closeWhenIdle() {
    _idle?.cancel();
    if (identical(_current, this)) _current = null;
    _ready.future.then((port) => port.send(null));
  }

  static bool releaseIfIdle() {
    final worker = _current;
    if (worker == null) return true;
    if (!worker._ready.isCompleted || worker._jobs.isNotEmpty) return false;
    worker._closeWhenIdle();
    return true;
  }

  static Future<bool> unloadForReadingTest() async {
    final worker = _current;
    if (!releaseIfIdle()) return false;
    if (worker != null) await worker._closed.future;
    return true;
  }

  static Future<int?> synthesize(
    String directory,
    String text,
    String voice,
    String language,
    String path, {
    required int threads,
    bool ahead = false,
    List<int>? metal,
    void Function(int)? onFirstPcm,
    LibraPcmListener? onBlock,
  }) async {
    if (!File('$directory/complete').existsSync()) {
      throw StateError('AUDIO_DESCRIPTION_CANCELLED');
    }
    final worker = _current ??= LibraWorker._();
    worker._idle?.cancel();
    final id = worker._next++;
    if (onBlock != null) {
      // The shared worker can outlive a reader. Schedule any further sentences
      // in this request's zone, including its cancellation/error handlers.
      worker._progress[id] = Zone.current.bindBinaryCallback(onBlock);
    }
    final job = worker._jobs[id] = Completer<(int, int)>();
    worker._ready.future.then<void>(
      (port) {
        port.send((
          id,
          directory,
          text,
          voice,
          language,
          path,
          threads,
          ahead,
          onBlock != null,
          metal,
        ));
      },
      onError: (Object _, StackTrace _) {
        // The worker's startup error handler has already completed all jobs.
      },
    );
    final (samples, firstPcmUs) = await job.future;
    onFirstPcm?.call(firstPcmUs);
    return samples;
  }
}
