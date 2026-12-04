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

@Native<
  Pointer<Void> Function(Pointer<Void>, Pointer<Utf8>, Int32, Pointer<Utf8>)
>(symbol: 'libra_open')
external Pointer<Void> _open(
  Pointer<Void> api,
  Pointer<Utf8> dir,
  int threads,
  Pointer<Utf8> error,
);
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
  Pointer<Utf8> error,
);

class _Session {
  _Session(String directory)
    : config = jsonDecode(File('$directory/config.json').readAsStringSync()),
      tokenizer = LibraTokenizer(
        jsonDecode(File('$directory/tokenizer.json').readAsStringSync()),
      ) {
    handle = using((arena) {
      final error = arena<Uint8>(1024).cast<Utf8>();
      final result = _open(
        OrtEnv.instance.ortApiPtr.cast(),
        directory.toNativeUtf8(allocator: arena),
        math.min(4, Platform.numberOfProcessors),
        error,
      );
      if (result == nullptr) throw StateError(error.toDartString());
      return result;
    });
  }
  late final Pointer<Void> handle;
  final LibraTokenizer tokenizer;
  final Map<String, dynamic> config;

  void write(String text, String voice, String lang, String path) {
    final language = config['languages'][lang] ?? config['languages']['en'];
    final speaker = (config['voices'] as List).firstWhere(
      (v) => v['display'] == voice,
    );
    final file = File(path).openSync(mode: FileMode.write);
    try {
      file.writeFromSync(Uint8List(44));
      final cps = (language['chars_per_second'] as num).toDouble();
      var samples = 0, index = 0;
      for (final part in libraUtterances(text, cps)) {
        final ids = tokenizer.encode(part);
        if (ids.isEmpty) continue;
        using((arena) {
          final input = arena<Int64>(ids.length);
          input.asTypedList(ids.length).setAll(0, ids);
          final out = arena<Pointer<Int16>>();
          final error = arena<Uint8>(1024).cast<Utf8>();
          final cap = math.min(
            1200,
            (part.runes.length / cps * 12.5 * 2.5).floor() + 75,
          );
          final count = _render(
            handle,
            input,
            ids.length,
            speaker['id'],
            language['id'],
            cap,
            (index * 7919) & 0x7fffffff,
            '$path.cancel'.toNativeUtf8(allocator: arena),
            out,
            error,
          );
          if (count < 1) throw StateError(error.toDartString());
          if (index++ > 0) {
            file.writeFromSync(Uint8List(7200 * 2));
            samples += 7200;
          }
          file.writeFromSync(out.value.cast<Uint8>().asTypedList(count * 2));
          samples += count;
        });
      }
      if (samples == 0) throw StateError('Libra: empty text');
      final header = ByteData(44);
      void tag(int pos, String s) =>
          header.buffer.asUint8List().setAll(pos, ascii.encode(s));
      tag(0, 'RIFF');
      header.setUint32(4, 36 + samples * 2, Endian.little);
      tag(8, 'WAVEfmt ');
      header.setUint32(16, 16, Endian.little);
      header.setUint16(20, 1, Endian.little);
      header.setUint16(22, 1, Endian.little);
      header.setUint32(24, 24000, Endian.little);
      header.setUint32(28, 48000, Endian.little);
      header.setUint16(32, 2, Endian.little);
      header.setUint16(34, 16, Endian.little);
      tag(36, 'data');
      header.setUint32(40, samples * 2, Endian.little);
      file.setPositionSync(0);
      file.writeFromSync(header.buffer.asUint8List());
    } finally {
      file.closeSync();
    }
  }
}

void _serve(SendPort replies) {
  final requests = ReceivePort();
  replies.send(requests.sendPort);
  _Session? session;
  requests.listen((request) {
    if (request == null) {
      if (session != null) _close(session!.handle);
      requests.close();
      return;
    }
    final (id, dir, text, voice, lang, path) =
        request as (int, String, String, String, String, String);
    var stage = 'model-open';
    try {
      if (File('$path.cancel').existsSync()) {
        throw StateError('AUDIO_DESCRIPTION_CANCELLED');
      }
      if (session == null) {
        replies.send('opening ONNX sessions');
        session = _Session(dir);
        replies.send('ONNX sessions ready');
      }
      stage = 'render';
      session!.write(text, voice, lang, path);
      replies.send((id, null));
    } catch (e) {
      replies.send((id, '$stage: $e'));
    }
  });
}

/// All reading surfaces share one serial inference worker and one set of weights.
class LibraWorker {
  static LibraWorker? _current;
  final _ready = Completer<SendPort>();
  final _jobs = <int, Completer<void>>{};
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
      if (identical(_current, this)) _current = null;
      _idle?.cancel();
      receive.close();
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
      if (msg case (int id, final String? error)) {
        final job = _jobs.remove(id)!;
        if (error == null) {
          job.complete();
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

  static Future<void> synthesize(
    String directory,
    String text,
    String voice,
    String language,
    String path,
  ) async {
    if (!File('$directory/complete').existsSync()) {
      throw StateError('AUDIO_DESCRIPTION_CANCELLED');
    }
    final worker = _current ??= LibraWorker._();
    worker._idle?.cancel();
    final port = await worker._ready.future;
    final id = worker._next++;
    final job = worker._jobs[id] = Completer<void>();
    port.send((id, directory, text, voice, language, path));
    await job.future;
  }
}
