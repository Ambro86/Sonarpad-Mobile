import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:video_player/video_player.dart';
import 'package:just_audio/just_audio.dart';
import 'package:sonarpad_mobile_starter/services/sonartube_service.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  for (final id in ['kR2r-A9H3Kg', 'IEx8D1Wb__U']) {
    testWidgets(
      'Cinema trailer $id decodes both tracks',
      (tester) async {
        final item = SonarTubeItem(
          kind: SonarTubeItemKind.video,
          id: id,
          title: id,
          url: 'https://www.youtube.com/watch?v=$id',
        );
        final service = SonarTubeService()..setLocaleName('pl');
        for (final recovery in [false, true]) {
          final media = recovery
              ? await service.recoverPlaybackWithFormatFallback(item)
              : await service.resolveUrl(item.url, fallbackTitle: id);
          final separate =
              media.videoUrl != null && media.videoUrl != media.audioUrl;
          final controller = VideoPlayerController.networkUrl(
            Uri.parse(media.videoUrl ?? media.audioUrl),
            videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
          );
          final audio = separate ? AudioPlayer() : null;
          var played = false;
          try {
            await controller.initialize().timeout(const Duration(seconds: 20));
            if (audio != null) {
              await audio
                  .setUrl(media.audioUrl)
                  .timeout(const Duration(seconds: 20));
              unawaited(audio.play());
            }
            await controller.play();
            for (var i = 0; i < 30; i++) {
              await Future<void>.delayed(const Duration(milliseconds: 500));
              final position = await controller.position;
              if (controller.value.hasError) break;
              if (controller.value.size.width > 0 &&
                  (position?.inSeconds ?? 0) >= 3 &&
                  (audio == null || audio.position.inSeconds >= 3)) {
                debugPrint(
                  'Cinema $id recovery=$recovery separate=$separate playback reached 3 seconds',
                );
                played = true;
                break;
              }
            }
          } catch (error) {
            debugPrint(
              'Cinema $id recovery=$recovery host=${Uri.parse(media.audioUrl).host} error=${error.toString().replaceAll(RegExp(r"https?://[^\s]+"), "[URL]")}',
            );
          } finally {
            await controller.dispose();
            await audio?.dispose();
          }
          expect(
            played,
            isTrue,
            reason:
                'Trailer $id recovery=$recovery must play for three seconds',
          );
        }
      },
      skip: !const bool.fromEnvironment('RUN_LIVE_TRAILERS'),
      timeout: const Timeout(Duration(minutes: 3)),
    );
  }
}
