import 'dart:io';
import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new/return_code.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:sonarpad_mobile_starter/services/media_join_service.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('copies five compatible MP4s and normalizes incompatible video', (
    tester,
  ) async {
    final root = await Directory.systemTemp.createTemp('join_test');
    addTearDown(() => root.delete(recursive: true));
    final service = MediaJoinService();
    Future<File> clip(String name, String size) async {
      final file = File("${root.path}/$name.mp4");
      final run = await FFmpegKit.executeWithArguments([
        '-y',
        '-f',
        'lavfi',
        '-i',
        'testsrc2=size=$size:rate=25',
        '-f',
        'lavfi',
        '-i',
        'sine=frequency=440:sample_rate=44100',
        '-t',
        '2',
        '-c:v',
        'mpeg4',
        '-q:v',
        '9',
        '-c:a',
        'aac',
        file.path,
      ]);
      expect(ReturnCode.isSuccess(await run.getReturnCode()), isTrue);
      return file;
    }

    final first = await clip("part '1", '160x120');
    final second = await clip('other', '320x240');
    final files = [
      first,
      for (var i = 2; i <= 5; i++) await first.copy('${root.path}/part $i.mp4'),
    ];
    for (final copy in [true, false]) {
      final sources = copy ? files : [first, second];
      final stages = <MediaJoinStage>{};
      final joined = await service.join(
        [for (final file in sources) await service.probe(file.path)],
        outputFormat: MediaJoinOutputFormat.mp4,
        cancellationToken: MediaJoinCancellationToken(),
        onProgress: (progress) => stages.add(progress.stage),
      );
      final output = File(joined.path);
      addTearDown(() => output.parent.delete(recursive: true));
      final info = await service.probe(joined.path);
      expect(info.hasVideo && info.hasAudio, isTrue);
      expect(info.duration.inMilliseconds, closeTo(sources.length * 2000, 150));
      expect(stages.contains(MediaJoinStage.normalizing), !copy);
      if (copy) {
        final bytes = await first.length() * 5;
        expect(await output.length(), closeTo(bytes, bytes * 0.05));
        debugPrint(
          'MP4 copy: $bytes source bytes -> ${await output.length()} output bytes',
        );
      }
    }
  }, timeout: const Timeout(Duration(minutes: 4)));
}
