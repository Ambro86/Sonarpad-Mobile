import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:sonarpad_mobile_starter/services/dailyemotion.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:sonarpad_mobile_starter/screens/dailyemotion_screen.dart';
import 'package:sonarpad_mobile_starter/screens/podcast_episode_player_screen.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'package:sonarpad_mobile_starter/widgets/universal_accessible_view.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('DailyEmotion search, favorites and player', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const DailyEmotionScreen(),
      ),
    );
    Future<void> until(bool Function() check) async {
      final deadline = DateTime.now().add(const Duration(seconds: 45));
      while (!check() && DateTime.now().isBefore(deadline)) {
        await tester.pump(const Duration(milliseconds: 200));
      }
      expect(check(), isTrue);
    }

    List<AccessibleListRow> rows() => tester
        .widgetList<UniversalAccessibleList>(
          find.byType(UniversalAccessibleList),
        )
        .last
        .sections
        .expand((s) => s.rows)
        .toList();
    await tester.enterText(find.byType(TextField), 'musica italiana');
    await tester.tap(find.widgetWithText(FilledButton, 'Cerca'));
    await until(() => rows().any((r) => r.id.startsWith('video_')));
    final video = rows().firstWhere((r) => r.id.startsWith('video_'));
    if (video.actions.first.label.contains('Rimuovi')) {
      await video.onCustomAction!('favorite');
      await tester.pump();
    }
    await rows().firstWhere((r) => r.id == video.id).onCustomAction!(
      'favorite',
    );
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Preferiti'));
    await until(() => rows().any((r) => r.id == video.id));
    await tester.tap(find.text(video.title).first);
    await until(
      () => find.byType(PodcastEpisodePlayerScreen).evaluate().isNotEmpty,
    );
    expect(
      tester
          .widget<PodcastEpisodePlayerScreen>(
            find.byType(PodcastEpisodePlayerScreen),
          )
          .episode
          .id,
      startsWith('dailyemotion:'),
    );
  });

  for (final id in ['x9n9s0w', 'xb490vi']) {
    testWidgets('Public HLS with extra tracks plays from DailyEmotion $id', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('it'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: const DailyEmotionScreen(),
        ),
      );
      await tester.tap(find.text('Apri URL'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(TextField),
        ),
        'https://www.dailymotion.com/video/$id',
      );
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(FilledButton),
        ),
      );
      final deadline = DateTime.now().add(const Duration(seconds: 60));
      bool playing() => tester
          .widgetList<UniversalAccessibleList>(
            find.byType(UniversalAccessibleList),
          )
          .expand((w) => w.sections)
          .expand((s) => s.rows)
          .any((r) => r.id == 'accessible_position' && r.sliderValue >= 1);
      while (!playing() && DateTime.now().isBefore(deadline)) {
        await tester.pump(const Duration(milliseconds: 200));
      }
      expect(
        playing(),
        isTrue,
        reason: 'Player position should advance for $id',
      );
    }, skip: !const bool.fromEnvironment('DAILYEMOTION_LIVE_TEST'));
  }

  testWidgets(
    'Twenty public videos advance on the mobile video backend',
    (tester) async {
      const ids = [
        'x56m92',
        'x5j23on',
        'x28gzq7',
        'x5i16gb',
        'x99si8c',
        'x93g81o',
        'x51xwf',
        'x6eh5n1',
        'x55nrl',
        'x6gjnr5',
        'x694cnu',
        'x60m2x7',
        'x6d6xfy',
        'x2wmc9j',
        'x8bhc2o',
        'x89hmwj',
        'x892uf6',
        'x6uqbmw',
        'xn5mg',
        'x8abcde',
      ];
      final failed = <String>[];
      for (final id in ids) {
        VideoPlayerController? player;
        try {
          final url = await resolveVideo(
            Uri.https('www.dailymotion.com', '/video/$id'),
          );
          player = VideoPlayerController.networkUrl(url);
          await player.initialize().timeout(const Duration(seconds: 25));
          await player.setVolume(0);
          await player.play();
          final deadline = DateTime.now().add(const Duration(seconds: 12));
          while ((await player.position ?? Duration.zero).inMilliseconds <
              500) {
            if (DateTime.now().isAfter(deadline)) throw StateError('position');
            await Future<void>.delayed(const Duration(milliseconds: 200));
          }
          debugPrint('DailyEmotion playback OK $id');
        } catch (e) {
          failed.add(id);
          debugPrint('DailyEmotion playback failed $id ${e.runtimeType}');
        } finally {
          await player?.dispose();
        }
      }
      expect(failed, isEmpty);
    },
    skip: !const bool.fromEnvironment('DAILYEMOTION_LIVE_TEST'),
    timeout: const Timeout(Duration(minutes: 20)),
  );
}
