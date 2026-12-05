import 'dart:io';
import 'dart:ffi' show Abi;
import 'dart:math' as math;

import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new/return_code.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../services/app_settings_service.dart';
import '../utils/app_logger.dart';
import 'libra_model.dart';
import 'libra_native.dart';

class LibraTtsBridge {
  String? _output;
  bool _cancelled = false;
  String _stage = 'model-check';
  void cancel() {
    _cancelled = true;
    final path = _output;
    if (path != null) File('$path.cancel').createSync();
  }

  Future<File> speakToFile(
    String text,
    String voice, {
    double? speed,
    double? pitch,
    String? language,
    bool readingAhead = false,
    bool audiobook = false,
    void Function(int)? onFirstPcm,
    LibraPcmListener? onBlock,
  }) async {
    final id = const Uuid().v4();
    final watch = Stopwatch()..start();
    await AppLogger.log(
      '[Libra] request=$id start abi=${Abi.current()} '
      'voice=$voice chars=${text.length}',
    );
    try {
      final file = await _generate(
        id,
        text,
        voice,
        speed,
        pitch,
        language,
        readingAhead,
        audiobook,
        onFirstPcm,
        onBlock,
      );
      await AppLogger.log(
        '[Libra] request=$id ready elapsedMs=${watch.elapsedMilliseconds} '
        'bytes=${(await file.stat()).size}',
      );
      return file;
    } catch (error) {
      final cancelled =
          _cancelled ||
          error.toString().contains('AUDIO_DESCRIPTION_CANCELLED');
      await AppLogger.log(
        '[Libra] request=$id ${cancelled ? 'cancelled' : 'failed'} '
        'stage=$_stage elapsedMs=${watch.elapsedMilliseconds}'
        '${cancelled ? '' : ' error=$error'}',
      );
      rethrow;
    }
  }

  Future<File> _generate(
    String id,
    String text,
    String voice,
    double? speed,
    double? pitch,
    String? language,
    bool readingAhead,
    bool audiobook,
    void Function(int)? onFirstPcm,
    LibraPcmListener? onBlock,
  ) async {
    if (!await LibraModel.ready()) {
      if (_cancelled ||
          !(await LibraModel.requestInstallation?.call() ?? false)) {
        throw StateError('AUDIO_DESCRIPTION_CANCELLED');
      }
    }
    final prefs = await SharedPreferences.getInstance();
    final selected = language ?? await AppSettingsService().loadLibraLanguage();
    final tempo = (speed ?? prefs.getDouble('sonarpad_tts_speed') ?? 1).clamp(
      .5,
      2,
    );
    final tone = (pitch ?? prefs.getDouble('sonarpad_tts_pitch') ?? 1).clamp(
      .5,
      2,
    );
    final directory = await LibraModel.directory();
    final tmp = await getTemporaryDirectory();
    final path = '${tmp.path}/libra-$id.wav';
    final wav = File(path),
        adjusted = File('$path.adjusted.wav'),
        marker = File('$path.cancel');
    File? result;
    _output = path;
    try {
      if (_cancelled) throw StateError('AUDIO_DESCRIPTION_CANCELLED');
      _stage = 'synthesis';
      final threads = readingAhead
          ? 1
          : math.min(4, Platform.numberOfProcessors);
      await AppLogger.log(
        '[Libra] request=$id synthesis language=$selected speed=$tempo pitch=$tone threads=$threads',
      );
      await LibraWorker.synthesize(
        directory.path,
        text,
        voice.substring(6),
        selected,
        path,
        threads: threads,
        ahead: readingAhead,
        audiobook: audiobook,
        onFirstPcm: onFirstPcm,
        onBlock: tempo == 1 && tone == 1 ? onBlock : null,
      );
      if (_cancelled) throw StateError('AUDIO_DESCRIPTION_CANCELLED');
      if (tempo == 1 && tone == 1) return result = wav;
      _stage = 'audio-adjustment';
      // Two tempo stages keep each filter within the supported, high-quality range.
      final step = math.sqrt(tempo / tone);
      final session = await FFmpegKit.executeWithArguments([
        '-y',
        '-i',
        path,
        '-af',
        'asetrate=24000*$tone,aresample=24000,atempo=$step,atempo=$step',
        '-c:a',
        'pcm_s16le',
        adjusted.path,
      ]);
      if (_cancelled) throw StateError('AUDIO_DESCRIPTION_CANCELLED');
      if (!ReturnCode.isSuccess(await session.getReturnCode())) {
        throw StateError('Libra audio adjustment failed');
      }
      return result = adjusted;
    } finally {
      _output = null;
      for (final f in [wav, adjusted, marker]) {
        if (f.path != result?.path && await f.exists()) await f.delete();
      }
    }
  }
}
