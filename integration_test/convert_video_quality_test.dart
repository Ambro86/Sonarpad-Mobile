import 'dart:io';
import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new/ffprobe_kit.dart';
import 'package:ffmpeg_kit_flutter_new/return_code.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:sonarpad_mobile_starter/services/convert_video_quality.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('MP4 quality presets keep audio and duration and reduce size', (
    tester,
  ) async {
    final dir = await Directory.systemTemp.createTemp('convert_quality');
    addTearDown(() => dir.delete(recursive: true));
    Future<void> run(List<String> args) async {
      final result = await FFmpegKit.executeWithArguments(['-y', ...args]);
      expect(
        ReturnCode.isSuccess(await result.getReturnCode()),
        isTrue,
        reason: await result.getAllLogsAsString(),
      );
    }

    final source = '${dir.path}/input.mp4';
    await run([
      '-f',
      'lavfi',
      '-i',
      'testsrc2=size=1920x1080:rate=15',
      '-f',
      'lavfi',
      '-i',
      'sine=frequency=440',
      '-t',
      '2',
      '-c:v',
      'mpeg4',
      '-q:v',
      '3',
      '-c:a',
      'aac',
      source,
    ]);
    var previousBytes = 1 << 40;
    for (final q in ConvertVideoQuality.values) {
      final out = File('${dir.path}/${q.name}.mp4');
      final result = await convertMediaWithVideoQuality(
        input: source,
        output: out.path,
        copyVideo: q == ConvertVideoQuality.original,
        arguments: (copy) => [
          '-y',
          '-i',
          source,
          ...q.videoArguments(copy: copy, stillImage: false),
          '-c:a',
          'aac',
          '-b:a',
          '96k',
          out.path,
        ],
      );
      expect(ReturnCode.isSuccess(await result.getReturnCode()), isTrue);
      final info = (await FFprobeKit.getMediaInformation(
        out.path,
      )).getMediaInformation()!;
      final streams = info.getStreams();
      final video = streams.singleWhere((s) => s.getType() == 'video');
      expect(
        video.getHeight(),
        q == ConvertVideoQuality.original ? 1080 : q.shortEdge,
      );
      expect(streams.where((s) => s.getType() == 'audio').length, 1);
      expect(double.parse(info.getDuration()!), closeTo(2, 0.12));
      final bytes = await out.length();
      debugPrint(
        '${q.name}: ${video.getWidth()}x${video.getHeight()}, $bytes bytes',
      );
      expect(bytes, lessThan(previousBytes));
      previousBytes = bytes;
    }
    final raw = '${dir.path}/raw.avi';
    final output = '${dir.path}/fallback.mp4';
    await run([
      '-f',
      'lavfi',
      '-i',
      'testsrc2=size=160x90:rate=15',
      '-t',
      '1',
      '-c:v',
      'rawvideo',
      raw,
    ]);
    final attempts = <bool>[];
    final result = await convertMediaWithVideoQuality(
      input: raw,
      output: output,
      copyVideo: true,
      arguments: (copy) {
        attempts.add(copy);
        return [
          '-y',
          '-i',
          raw,
          ...ConvertVideoQuality.original.videoArguments(
            copy: copy,
            stillImage: false,
          ),
          output,
        ];
      },
    );
    expect(attempts, [true, false]);
    expect(ReturnCode.isSuccess(await result.getReturnCode()), isTrue);
    final probe = await FFprobeKit.getMediaInformation(output);
    expect(probe.getMediaInformation()!.getStreams().first.getCodec(), 'mpeg4');
  }, timeout: const Timeout(Duration(minutes: 4)));
}
