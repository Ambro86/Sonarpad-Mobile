import 'package:flutter/material.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'package:sonarpad_mobile_starter/media_build.dart';
import 'package:sonarpad_mobile_starter/screens/dailyemotion_screen.dart';
import 'package:sonarpad_mobile_starter/widgets/universal_accessible_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonarpad_mobile_starter/services/dailyemotion.dart';
import 'package:sonarpad_mobile_starter/services/dailyemotion_library.dart';

import 'package:sonarpad_mobile_starter/utils/home_item_catalog.dart';
import 'package:sonarpad_mobile_starter/services/home_customization_service.dart';

void main() {
  test('DailyEmotion access follows the build in every locale', () {
    for (final italian in [false, true]) {
      for (final unlocked in [false, true]) {
        final items = availableHomeItemIds(
          isItalian: italian,
          isTvCodeValid: unlocked,
          isRaiPlayValid: false,
          isRaiPlaySoundCodeValid: false,
        );
        expect(items.contains(HomeItemIds.dailyEmotion), mediaEnabled ? unlocked : videoStreamingEnabled);
      }
    }
  });

  testWidgets('Direct DailyEmotion route respects edition access without a code', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(body: Text('Home')),
      routes: {'/dailyemotion': (_) => const DailyEmotionScreen()},
    ));
    Navigator.of(tester.element(find.text('Home'))).pushNamed('/dailyemotion');
    await tester.pumpAndSettle();
    if (videoStreamingEnabled && !mediaEnabled) {
      expect(find.text('DailyEmotion'), findsWidgets);
      return;
    }
    expect(find.byType(DailyEmotionScreen), findsNothing);
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets(
    'channel favorite actions persist and refresh after leaving the channel',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final store = DailyEmotionLibrary();
      const a = (id: 'xa', title: 'Channel A'),
          b = (id: 'xb', title: 'Channel B');
      await store.favoriteChannel(a, true);
      await store.favoriteChannel(b, true);
      await store.favoriteChannel(a, true);
      await store.moveChannel(b.id, -1);
      expect(await store.loadChannels(), [b, a]);
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('it'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: const DailyEmotionScreen(
            collection: DailyCollection.favoriteChannels,
          ),
        ),
      );
      await tester.pumpAndSettle();
      AccessibleListRow row(String key) => tester
          .widget<UniversalAccessibleList>(
            find.byType(UniversalAccessibleList).last,
          )
          .sections
          .expand((s) => s.rows)
          .firstWhere((r) => r.id == key);
      final labels = row('channel_xa').actions.map((a) => a.label);
      expect(labels, contains('Rimuovi canale dai preferiti'));
      expect(
        row('channel_xa').visualActions.map((a) => a.label),
        contains('Rimuovi canale dai preferiti'),
      );
      row('channel_xa').onActivate!();
      await tester.pumpAndSettle();
      expect(row('channel_favorite').title, 'Rimuovi canale dai preferiti');
      row('channel_favorite').onActivate!();
      await tester.pumpAndSettle();
      expect(row('channel_favorite').title, 'Aggiungi canale ai preferiti');
      row('channel_favorite').onActivate!();
      await tester.pumpAndSettle();
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      await row('channel_xa').onCustomAction!('favorite');
      await tester.pumpAndSettle();
      expect(await DailyEmotionLibrary().loadChannels(), [b]);
      await tester.pump(const Duration(seconds: 3));
    },
  );

  test(
    'favorites survive reopening, reorder and remain distinct from recent videos',
    () async {
      SharedPreferences.setMockInitialValues({});
      final store = DailyEmotionLibrary();
      const a = DailyVideo('xa', 'A', '', 12),
          b = DailyVideo('xb', 'B', 'Channel', 23);
      await Future.wait([store.favorite(a, true), store.favorite(b, true)]);
      await store.move('xb', -1);
      await store.remember(a);
      await store.remember(b);
      await store.remember(a);
      final reopened = DailyEmotionLibrary();
      expect(
        (await reopened.load(DailyCollection.favorites)).map((v) => v.id),
        ['xb', 'xa'],
      );
      await reopened.favorite(b, false);
      expect(
        (await reopened.load(DailyCollection.favorites)).single.url,
        a.url,
      );
      expect((await reopened.load(DailyCollection.recent)).map((v) => v.id), [
        'xa',
        'xb',
      ]);
    },
  );

  test(
    'public and short video URLs share an ID and HLS preserves separate audio',
    () {
      expect(
        videoId(Uri.parse('https://dai.ly/xabc')),
        videoId(Uri.parse('https://www.dailymotion.com/video/xabc_title')),
      );
      final master = Uri.parse('https://example.test/stream/index.m3u8');
      expect(
        selectPlaylist(
          master,
          '#EXTM3U\n#EXT-X-MEDIA:TYPE=AUDIO,GROUP-ID="audio"\n#EXT-X-STREAM-INF:BANDWIDTH=200,AUDIO="audio"\nvideo.m3u8',
        ),
        master,
      );
      expect(
        selectPlaylist(
          master,
          '#EXTM3U\n#EXT-X-STREAM-INF:BANDWIDTH=200\nvideo.m3u8',
        ),
        master.resolve('video.m3u8'),
      );
    },
  );

  test('HLS recovery pairs the highest variant with its own default audio', () {
    final master = Uri.parse('https://example.test/stream/index.m3u8');
    const playlist =
        '#EXTM3U\n'
        '#EXT-X-MEDIA:TYPE=AUDIO,GROUP-ID="low",URI="low-audio.m3u8"\n'
        '#EXT-X-STREAM-INF:BANDWIDTH=200,AUDIO="high"\nhigh-video.m3u8\n'
        '#EXT-X-MEDIA:TYPE=AUDIO,GROUP-ID="high",DEFAULT=NO,URI="other.m3u8"\n'
        '#EXT-X-MEDIA:TYPE=AUDIO,GROUP-ID="high",DEFAULT=YES,URI="main.m3u8"\n'
        '#EXT-X-STREAM-INF:BANDWIDTH=100,AUDIO="low"\nlow-video.m3u8';
    expect(selectStreams(master, playlist), (video: master, audio: master));
    expect(selectStreams(master, playlist, separateTracks: true), (
      video: master.resolve('high-video.m3u8'),
      audio: master.resolve('main.m3u8'),
    ));
  });
  test('subtitle renditions do not replace muxed audio during HLS recovery', () {
    final master = Uri.parse('https://example.test/index.m3u8');
    const playlist =
        '#EXTM3U\n#EXT-X-MEDIA:TYPE=SUBTITLES,GROUP-ID="sub",URI="text.m3u8"\n'
        '#EXT-X-STREAM-INF:BANDWIDTH=100,SUBTITLES="sub"\nvideo.m3u8';
    final media = master.resolve('video.m3u8');
    expect(selectStreams(master, playlist, separateTracks: true), (
      video: media,
      audio: media,
    ));
  });
}
