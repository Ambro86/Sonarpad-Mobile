import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new/ffmpeg_session.dart';
import 'package:ffmpeg_kit_flutter_new/return_code.dart';

import '../utils/app_logger.dart';
import 'media_join_service.dart';

enum ConvertVideoQuality {
  original(0, 0, 4),
  fullHd(1920, 1080, 6),
  hd(1280, 720, 8),
  sd(854, 480, 11),
  compact(640, 360, 15);

  const ConvertVideoQuality(this.longEdge, this.shortEdge, this.quantizer);
  final int longEdge;
  final int shortEdge;
  final int quantizer;

  String label(String originalLabel) => switch (this) {
    original => originalLabel,
    fullHd => '1080p (Full HD)',
    hd => '720p (HD)',
    _ => '${shortEdge}p',
  };

  List<String> videoArguments({required bool copy, required bool stillImage}) {
    if (copy) return ['-c:v', 'copy'];
    return [
      if (this != original) ...[
        '-vf',
        "scale=w='min(iw,if(gte(iw,ih),$longEdge,$shortEdge))':"
            "h='min(ih,if(gte(iw,ih),$shortEdge,$longEdge))':"
            'force_original_aspect_ratio=decrease:force_divisible_by=2',
      ],
      if (stillImage) ...[
        '-c:v',
        'libx264',
        '-tune',
        'stillimage',
        if (this != original) ...['-crf', '${20 + quantizer}'],
      ] else ...[
        '-c:v',
        'mpeg4',
        '-q:v',
        '$quantizer',
      ],
    ];
  }
}

Future<FFmpegSession> convertMediaWithVideoQuality({
  required String input,
  required String output,
  required bool copyVideo,
  required List<String> Function(bool copy) arguments,
}) async {
  final session = await FFmpegKit.executeWithArguments(arguments(copyVideo));
  if (!copyVideo) return session;
  final code = await session.getReturnCode();
  if (ReturnCode.isCancel(code)) return session;
  if (ReturnCode.isSuccess(code)) {
    try {
      final probe = MediaJoinService().probe;
      final source = await probe(input);
      final result = await probe(output);
      if (result.hasVideo &&
          source.hasAudio == result.hasAudio &&
          (source.duration - result.duration).inMilliseconds.abs() <= 150) {
        return session;
      }
    } catch (error) {
      await AppLogger.log(
        'Convert media: unable to validate video copy: $error',
      );
    }
  }
  await AppLogger.log('Convert media: retrying video conversion with encoding');
  return FFmpegKit.executeWithArguments(arguments(false));
}
