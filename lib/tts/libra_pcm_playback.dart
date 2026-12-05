import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

Uint8List libraWavHeader(int samples) {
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
  return header.buffer.asUint8List();
}

class _SentencePcm {
  final bytes = BytesBuilder(copy: false);
  File? wav;
  int durationMs = 0;
}

/// Holds only the confirmed PCM prefix for pending sentences. The finished
/// WAV remains authoritative for trimming and multi-utterance boundaries.
class LibraPcmPlayback {
  final _watch = Stopwatch()..start();
  final _epochUs = DateTime.now().microsecondsSinceEpoch;
  final _pending = <int, _SentencePcm>{};
  Completer<void> _change = Completer<void>();
  Directory? _directory;
  int _fileId = 0, _bookedMs = 0;
  int? _firstPcmMs;
  int? _firstPlayableMs;
  int get startupHoldMs => math.max(
    0,
    _watch.elapsedMilliseconds -
        (_firstPlayableMs ?? _watch.elapsedMilliseconds),
  );
  Object? _error;
  StackTrace? _stack;
  int sentence = 0;

  void _wake() {
    _change.complete();
    _change = Completer<void>();
  }

  void add(int index) => _pending[index] = _SentencePcm();

  void block(int index, Uint8List pcm, int firstPcmUs) {
    final entry = _pending[index];
    if (entry == null || entry.wav != null) return;
    if (index == 0) _firstPcmMs ??= (firstPcmUs - _epochUs) ~/ 1000;
    if (index == 0 && pcm.isNotEmpty) {
      _firstPlayableMs ??= _watch.elapsedMilliseconds;
    }
    entry.bytes.add(pcm);
    _wake();
  }

  void completed(int index, File file) {
    final entry = _pending[index];
    if (entry == null) return;
    if (index == 0) _firstPlayableMs ??= _watch.elapsedMilliseconds;
    entry.wav = file;
    entry.durationMs = (file.lengthSync() - 44) ~/ 48;
    entry.bytes.clear();
    _wake();
  }

  void failed(Object error, StackTrace stack) {
    _error = error;
    _stack = stack;
    _wake();
  }

  void _checkError() {
    if (_error != null) Error.throwWithStackTrace(_error!, _stack!);
  }

  Future<void> waitForStart(bool Function() active) async {
    while (active()) {
      _checkError();
      var readyMs = 0;
      var complete = true;
      for (final entry in _pending.values) {
        if (entry.wav == null) {
          complete = false;
          readyMs += entry.bytes.length ~/ 48;
          break;
        }
        readyMs += entry.durationMs;
      }
      // Consuming a file opens the next slot. If the entire bounded window
      // is ready, no more synthesis events are guaranteed until playback starts.
      if (complete) return;
      final first = _firstPcmMs;
      if (first == null && _pending[0]?.wav != null) return;
      if (first != null && readyMs >= 1280) {
        final remaining =
            (first * 4.7).round().clamp(0, 12000) - _watch.elapsedMilliseconds;
        if (remaining <= 0) return;
        await _change.future.timeout(
          Duration(milliseconds: remaining),
          onTimeout: () {},
        );
      } else {
        await _change.future;
      }
    }
  }

  Future<File> _piece(Uint8List bytes) async {
    final dir = _directory ??= await Directory.systemTemp.createTemp(
      'libra-reading-',
    );
    final file = File('${dir.path}/${_fileId++}.wav');
    final out = await file.open(mode: FileMode.write);
    try {
      await out.writeFrom(libraWavHeader(bytes.length ~/ 2));
      await out.writeFrom(bytes);
    } finally {
      await out.close();
    }
    return file;
  }

  void _book(int bytes) {
    _bookedMs = math.max(_bookedMs, _watch.elapsedMilliseconds) + bytes ~/ 48;
  }

  Stream<File> pieces(int index, bool Function() active) async* {
    sentence = index;
    final entry = _pending[index]!;
    var sent = 0;
    while (active()) {
      _checkError();
      final wav = entry.wav;
      if (wav != null) {
        if (sent == 0) {
          _book(wav.lengthSync() - 44);
          yield wav;
        } else {
          final input = await wav.open();
          try {
            final remaining = await input.length() - 44 - sent;
            if (remaining < 0) {
              throw StateError('Libra PCM exceeds trimmed audio');
            }
            if (remaining > 0) {
              await input.setPosition(44 + sent);
              final bytes = await input.read(remaining);
              _book(bytes.length);
              yield await _piece(bytes);
            }
          } finally {
            await input.close();
            if (await wav.exists()) await wav.delete();
          }
        }
        break;
      }
      final reserve = _bookedMs - _watch.elapsedMilliseconds - 1000;
      if (reserve > 0) {
        await _change.future.timeout(
          Duration(milliseconds: reserve),
          onTimeout: () {},
        );
      } else if (entry.bytes.isNotEmpty) {
        final bytes = entry.bytes.takeBytes();
        sent += bytes.length;
        _book(bytes.length);
        yield await _piece(bytes);
      } else {
        await _change.future;
      }
    }
    _pending.remove(index);
  }

  Future<void> dispose() async {
    final directory = _directory;
    if (directory != null && await directory.exists()) {
      await directory.delete(recursive: true);
    }
  }
}
