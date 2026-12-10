import 'dart:io';
import 'dart:math' as math;

import 'package:archive/archive_io.dart'
    show ZipDecoder, InputFileStream, ArchiveFile;
import 'package:crypto/crypto.dart';

import '../services/app_cache_service.dart';
import '../utils/app_logger.dart';
import 'libra_native.dart';

class LibraModel {
  static Future<bool> Function()? requestInstallation;
  static Future<bool>? _removal;
  static const voices = [
    'Nina',
    'Sofia',
    'Aliya',
    'Omar',
    'Jon',
    'Bob',
    'Maya',
    'Sam',
  ];
  static const languages = [
    'it',
    'en',
    'fr',
    'de',
    'es',
    'pt',
    'ru',
    'ja',
    'ko',
    'zh',
    'hi',
    'pa',
    'ar',
    'id',
    'bn',
    'ur',
  ];
  static const bytes = 284876302;
  static const digest =
      'aad12f3ef3d7f8b365c67af9d06f89ca4256a40c8b3b70ae9af35b6bc17d8284';
  static const url =
      'https://github.com/Ambro86/Sonarpad-Tools/releases/download/0.7/Libra-TTS-Mobile-Compact-4a7835ad-v3.zip';
  static const _files = {
    'config.json': 5117,
    'tokenizer.json': 11424108,
    'LICENSE': 11357,
    'SOURCE.txt': 167,
    'talker.onnx': 461203,
    'talker.weights': 172670976,
    'predictor.onnx': 137173,
    'predictor.weights': 18788352,
    'slices.bin': 55050240,
    'decoder.onnx': 757585,
    'decoder.weights': 111237632,
  };
  static Future<Directory> directory() async => Directory(
    '${(await AppCacheService.directory("libra")).path}/compact-4a7835ad-v3',
  );
  static Future<List<Directory>> _legacyDirectories() async {
    final root = await AppCacheService.directory('libra');
    return [
      Directory('${root.path}/fast-4a7835ad-v2'),
      Directory('${root.path}/fp32-4a7835ad-v1'),
    ];
  }

  static Future<bool> hasLegacyModel() async {
    for (final old in await _legacyDirectories()) {
      if (await old.exists()) return true;
    }
    return false;
  }

  static Future<void> _removeLegacy() async {
    for (final old in await _legacyDirectories()) {
      if (await old.exists()) await old.delete(recursive: true);
    }
  }

  static Future<bool> ready() async {
    await _removal;
    final dir = await directory();
    final marker = File('${dir.path}/complete');
    if (!await marker.exists() || await marker.readAsString() != digest) return false;
    for (final entry in _files.entries) {
      if ((await File('${dir.path}/${entry.key}').stat()).size != entry.value) {
        return false;
      }
    }
    return true;
  }

  static Future<bool> remove() =>
      _removal ??= _remove().whenComplete(() => _removal = null);

  static Future<bool> _remove() async {
    final dir = await directory();
    if (LibraInstall._active != null || !LibraWorker.releaseIfIdle()) {
      return false;
    }
    // Invalidate the installation before yielding. A speech request may have
    // passed ready() but not yet handed its text to the worker.
    final marker = File('${dir.path}/complete');
    if (marker.existsSync()) marker.deleteSync();
    if (await dir.exists()) await dir.delete(recursive: true);
    await _removeLegacy();
    await AppLogger.log('[Libra] model removed');
    return true;
  }

  static bool isVoice(String id) =>
      id.startsWith('libra:') && voices.contains(id.substring(6));
}

class LibraInstall {
  static Future<void>? _active;
  final _client = HttpClient()..connectionTimeout = const Duration(seconds: 30);
  bool _cancelled = false;
  void cancel() {
    _cancelled = true;
    _client.close(force: true);
  }

  void _check() {
    if (_cancelled) throw StateError('cancelled');
  }

  Future<void> run(void Function(double) progress) async {
    await LibraModel._removal;
    return _active ??= _install(progress).whenComplete(() {
      _active = null;
    });
  }

  Future<void> _install(void Function(double) progress) async {
    final dest = await LibraModel.directory();
    if (await LibraModel.ready()) {
      _client.close();
      return;
    }
    // Only one installer runs. Remove partial staging directories left if
    // Android or iOS terminated the app during a previous installation.
    await for (final entry in dest.parent.list(followLinks: false)) {
      if (entry is Directory &&
          entry.uri.pathSegments
              .where((s) => s.isNotEmpty)
              .last
              .startsWith('libra-install-')) {
        await entry.delete(recursive: true);
      }
    }
    final work = await dest.parent.createTemp('libra-install-');
    var stage = 'download';
    var count = 0;
    try {
      await AppLogger.log(
        '[Libra] install download bytesExpected=${LibraModel.bytes}',
      );
      final archive = File('${work.path}/model.zip');
      final req = await _client.getUrl(Uri.parse(LibraModel.url));
      final response = await req.close();
      if (response.statusCode != 200) {
        throw HttpException('HTTP ${response.statusCode}');
      }
      final sink = archive.openWrite();
      try {
        await sink.addStream(
          response.timeout(const Duration(seconds: 45)).map((data) {
            _check();
            count += data.length;
            if (count > LibraModel.bytes) {
              throw const FormatException('Libra archive size');
            }
            progress(.65 * count / LibraModel.bytes);
            return data;
          }),
        );
      } finally {
        await sink.close();
      }
      if (count != LibraModel.bytes) {
        throw const FormatException('Incomplete Libra download');
      }
      stage = 'checksum';
      await AppLogger.log('[Libra] install checksum bytes=$count');
      var verified = 0;
      final hash = await sha256
          .bind(
            archive.openRead().map((data) {
              _check();
              verified += data.length;
              progress(.65 + .12 * verified / count);
              return data;
            }),
          )
          .first;
      if (hash.toString() != LibraModel.digest) {
        throw const FormatException('Libra archive checksum');
      }
      stage = 'extract';
      await AppLogger.log('[Libra] install extract');
      final extracted = Directory('${work.path}/model');
      await extracted.create();
      final input = InputFileStream(archive.path);
      try {
        final entries = ZipDecoder().decodeBuffer(input);
        final names = entries.map((e) => e.name).toSet();
        if (entries.length != LibraModel._files.length ||
            !names.containsAll(LibraModel._files.keys)) {
          throw const FormatException('Unexpected Libra archive contents');
        }
        final total = entries.fold<int>(0, (n, e) => n + e.size);
        var done = 0;
        for (final e in entries) {
          if (!e.isFile ||
              e.isSymbolicLink ||
              e.compressionType != ArchiveFile.DEFLATE ||
              e.size != LibraModel._files[e.name]) {
            throw const FormatException('Invalid Libra archive entry');
          }
          final raw = e.rawContent!;
          Stream<List<int>> compressed() async* {
            while (!raw.isEOS) {
              _check();
              yield raw
                  .readBytes(math.min(128 * 1024, raw.length))
                  .toUint8List();
            }
          }

          final file = File('${extracted.path}/${e.name}');
          await ZLibDecoder(raw: true)
              .bind(compressed())
              .map((chunk) {
                _check();
                done += chunk.length;
                progress(.77 + .23 * done / total);
                return chunk;
              })
              .pipe(file.openWrite());
          if (await file.length() != e.size) {
            throw const FormatException('Incomplete Libra model');
          }
        }
      } finally {
        input.closeSync();
      }
      _check();
      stage = 'activate';
      await File('${extracted.path}/complete').writeAsString(LibraModel.digest);
      if (await dest.exists()) await dest.delete(recursive: true);
      await extracted.rename(dest.path);
      try {
        await LibraModel._removeLegacy();
      } on FileSystemException catch (error) {
        await AppLogger.log('[Libra] old model cleanup: $error');
      }
      await AppLogger.log('[Libra] install complete');
    } catch (error) {
      await AppLogger.log(
        '[Libra] install ${_cancelled ? 'cancelled' : 'failed'} '
        'stage=$stage downloadedBytes=$count${_cancelled ? '' : ' error=$error'}',
      );
      rethrow;
    } finally {
      _client.close(force: true);
      if (await work.exists()) await work.delete(recursive: true);
    }
  }
}
