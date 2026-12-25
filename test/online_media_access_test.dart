import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'package:sonarpad_mobile_starter/main.dart';
import 'package:sonarpad_mobile_starter/media_build.dart';
import 'package:sonarpad_mobile_starter/screens/cinema_screen.dart';
import 'package:sonarpad_mobile_starter/screens/podcast_screen.dart';
import 'package:sonarpad_mobile_starter/screens/radio_recordings_screen.dart';
import 'package:sonarpad_mobile_starter/screens/radio_screen.dart';
import 'package:sonarpad_mobile_starter/screens/sonarmusic_screen.dart';
import 'package:sonarpad_mobile_starter/screens/sonartube_screen.dart';
import 'package:sonarpad_mobile_starter/services/home_customization_service.dart';
import 'package:sonarpad_mobile_starter/utils/home_item_catalog.dart';
import 'package:sonarpad_mobile_starter/widgets/online_media_access.dart';

void main() {
  testWidgets(
    'Online media access by platform, language and activation',
    (tester) async {
      final ios = defaultTargetPlatform == TargetPlatform.iOS;
      for (final italian in [true, false]) {
        for (final code in ['none', 'tv', 'rai', 'sound']) {
          final unlocked = code != 'none';
          final ids = availableHomeItemIds(
            isItalian: italian,
            isTvCodeValid: code == 'tv',
            isRaiPlayValid: code == 'rai',
            isRaiPlaySoundCodeValid: code == 'sound',
          );
          final online = mediaEnabled && (!ios || unlocked);
          final sonar = mediaEnabled ? online : sonarStreamingEnabled;
          expect(ids.contains(HomeItemIds.sonarTube), sonar);
          expect(ids.contains(HomeItemIds.sonarMusic), sonar);
          expect(ids.contains(HomeItemIds.cinema), mediaEnabled ? online : videoStreamingEnabled);
          expect(ids.contains(HomeItemIds.radio), mediaEnabled ? online : radioEnabled);
          expect(ids.contains(HomeItemIds.podcasts), mediaEnabled ? online : podcastsAndCreationEnabled);
          expect(ids.contains(HomeItemIds.dailyEmotion), mediaEnabled ? unlocked : videoStreamingEnabled);
          expect(
            ids,
            containsAll([
              if (podcastsAndCreationEnabled) HomeItemIds.podcastRecorder,
              HomeItemIds.documents,
            ]),
          );
        }
      }
    },
    variant: TargetPlatformVariant({
      TargetPlatform.android,
      TargetPlatform.iOS,
    }),
  );

  testWidgets('iOS blocks direct access to protected media routes', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'sonarpad_app_language': 'it'});
    await tester.pumpWidget(const SonarpadApp());
    await tester.pumpAndSettle();
    final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
    for (final entry in {
      '/cinema': CinemaScreen,
      '/podcasts': PodcastScreen,
      '/radio': RadioScreen,
      '/radio/recordings': RadioRecordingsScreen,
      '/sonartube': SonarTubeScreen,
      '/sonarmusic': SonarMusicScreen,
    }.entries) {
      final publicStream = sonarStreamingEnabled &&
          (entry.key == '/sonartube' || entry.key == '/sonarmusic');
      if (!mediaEnabled) {
        final routes = tester.widget<MaterialApp>(find.byType(MaterialApp)).routes!;
        final available = publicStream || (entry.key == '/cinema' && videoStreamingEnabled) ||
            (entry.key == '/radio' && radioEnabled) ||
            (entry.key == '/podcasts' && podcastsAndCreationEnabled);
        expect(routes.containsKey(entry.key), available, reason: entry.key);
        if (available) {
          expect(routes[entry.key]!(nav.context).runtimeType, entry.value);
        }
        continue;
      }
      nav.pushNamed(entry.key);
      await tester.pumpAndSettle();
      expect(find.byType(entry.value, skipOffstage: false), findsNothing);
      expect(find.byType(OnlineMediaAccess), findsOneWidget);
      nav.pop();
      await tester.pumpAndSettle();
    }
  }, variant: TargetPlatformVariant({TargetPlatform.iOS}));

  for (final code in ['', 'invalid-test-code']) {
    testWidgets(
      'Direct media route cannot mount on iOS with code "$code"',
      (tester) async {
        SharedPreferences.setMockInitialValues({'tvSecretCode': code});
        var built = false;
        await tester.pumpWidget(
          MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const Scaffold(body: Text('Home')),
            routes: {
              '/media': (_) => OnlineMediaAccess(
                child: Builder(
                  builder: (_) {
                    built = true;
                    return const Text('Player');
                  },
                ),
              ),
            },
          ),
        );
        final home = tester.element(find.text('Home'));
        final ios = Theme.of(home).platform == TargetPlatform.iOS;
        Navigator.of(home).pushNamed('/media');
        await tester.pumpAndSettle();
        expect(built, !ios);
        expect(find.text('Player'), ios ? findsNothing : findsOneWidget);
        if (ios) {
          expect(
            find.text(AppLocalizations.of(home).settingsSecretCode),
            findsOneWidget,
          );
        }
      },
      variant: TargetPlatformVariant({
        TargetPlatform.android,
        TargetPlatform.iOS,
      }),
    );
  }
}
