import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'package:sonarpad_mobile_starter/media_build.dart';
import 'package:sonarpad_mobile_starter/screens/raiplaysound_screen.dart';
import 'package:sonarpad_mobile_starter/services/podcast_service.dart';
import 'package:sonarpad_mobile_starter/services/raiplay_sound_service.dart';

Map<String, dynamic> _pagePayload(int itemCount) => {
  'title': 'Programma RaiPlay Sound',
  'block': {
    'cards': List.generate(itemCount, (index) {
      final day = index + 1;
      return {
        'title': 'Episodio $day',
        'path_id': '/episodi/$day.json',
        'create_date': '${day.toString().padLeft(2, '0')}-07-2026',
        'downloadable_audio': {'url': '/audio/$day.mp3'},
      };
    }),
  },
};

class _TestSound extends RaiPlaySoundService {
  _TestSound()
      : super(client: MockClient(
          (_) async => http.Response(jsonEncode(_pagePayload(2)), 200),
        ));

  @override
  bool isSecretCodeValid(String secretKey) => secretKey == 'test-access';
}

void main() {
  const url = 'https://www.raiplaysound.it/programmi/test.json';
  const settings = {'sonarpad_app_language': 'it', 'tvSecretCode': 'test-access'};

  test('RaiPlay Sound podcast subscriptions respect streaming access', () async {
    SharedPreferences.setMockInitialValues(settings);
    final service = PodcastService(raiPlaySound: _TestSound());
    if (!italianStreamingEnabled) {
      await expectLater(service.addSubscription(url), throwsFormatException);
      return;
    }
    final sub = await service.addSubscription(url);
    await service.addSubscription(url);
    expect((await service.loadVisibleSubscriptions()).single.feedUrl, url);
    final episodes = await service.fetchEpisodes(sub);
    expect(episodes, hasLength(2));
    expect(episodes.first.audioUrl, contains('/audio/'));
    await service.markEpisodeAsPlayed(url, episodes.first);
    expect(await service.exportSubscriptionsToOpml(), contains(url));
    if (mediaEnabled) return;

    await expectLater(service.downloadEpisode(episodes.first), throwsUnsupportedError);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('sonarpad_app_language', 'en');
    expect(await service.loadVisibleSubscriptions(), isEmpty);
    await prefs.setString('sonarpad_app_language', 'it');
    await prefs.remove('tvSecretCode');
    await expectLater(service.addSubscription(url), throwsFormatException);
    expect(await service.loadVisibleSubscriptions(), isEmpty);
    expect(await service.fetchEpisodes(sub), isEmpty);
    expect(await service.getPlayedEpisodes(url), isEmpty);
    expect(await service.exportSubscriptionsToOpml(), isNot(contains(url)));
    await service.clearSubscriptions();
    await prefs.setString('tvSecretCode', 'test-access');
    expect(await service.loadVisibleSubscriptions(), hasLength(1));
    expect(await service.getPlayedEpisodes(url), hasLength(1));
  });

  testWidgets('RaiPlay Sound adds a programme independently of downloads', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues(settings);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: RaiPlaySoundScreen(url: url, service: _TestSound()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.download), mediaEnabled ? findsWidgets : findsNothing);
    final buttons = find.byIcon(Icons.podcasts);
    if (!italianStreamingEnabled) {
      expect(buttons, findsNothing);
      return;
    }
    await tester.tap(buttons.first);
    await tester.pumpAndSettle();
    expect((await PodcastService().loadSubscriptions()).single.feedUrl, url);
    await tester.pump(const Duration(seconds: 2));
  });

  test('parses RaiPlay Sound day-month-year episode dates', () async {
    final service = RaiPlaySoundService(
      client: MockClient(
        (_) async => http.Response(jsonEncode(_pagePayload(2)), 200),
      ),
    );

    final page = await service.loadPage('https://example.test/page.json');

    expect(page.items, hasLength(2));
    expect(page.items.first.publishedAt, DateTime(2026, 7, 1));
    expect(page.items.last.publishedAt, DateTime(2026, 7, 2));
  });

  testWidgets('selecting a date opens only the RaiPlay Sound items for that date', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final service = RaiPlaySoundService(
      client: MockClient(
        (_) async => http.Response(jsonEncode(_pagePayload(30)), 200),
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: RaiPlaySoundScreen(
          url: 'https://example.test/page.json',
          service: service,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Seleziona data'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('30 luglio 2026'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('30 luglio 2026'));
    await tester.pumpAndSettle();

    expect(find.text('Indietro'), findsOneWidget);
    expect(find.textContaining('Episodio 30'), findsOneWidget);
    expect(find.textContaining('Episodio 29'), findsNothing);
  });
}
