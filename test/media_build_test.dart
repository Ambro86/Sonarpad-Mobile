import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sonarpad_mobile_starter/services/sonarpad_audiodescriptions_service.dart';

// ignore: depend_on_referenced_packages
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'document_zip_import_test.dart' show ZipPaths;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'package:sonarpad_mobile_starter/main.dart';
import 'package:sonarpad_mobile_starter/widgets/online_media_access.dart';
import 'package:sonarpad_mobile_starter/services/changelog_service.dart';
import 'package:sonarpad_mobile_starter/models/podcast.dart';
import 'package:sonarpad_mobile_starter/models/media_playback_speed.dart';
import 'package:sonarpad_mobile_starter/services/podcast_service.dart';
import 'package:sonarpad_mobile_starter/screens/podcast_screen.dart';
import 'package:sonarpad_mobile_starter/screens/radio_screen.dart';
import 'package:sonarpad_mobile_starter/screens/radio_search_results_screen.dart';
import 'package:sonarpad_mobile_starter/services/radio_service.dart';
import 'package:sonarpad_mobile_starter/services/global_recording_service.dart';
import 'package:sonarpad_mobile_starter/screens/podcast_bookmarks_screen.dart';
import 'package:sonarpad_mobile_starter/screens/podcast_episode_player_screen.dart';
import 'package:sonarpad_mobile_starter/media_build.dart';
import 'package:sonarpad_mobile_starter/models/document_item.dart';
import 'package:sonarpad_mobile_starter/screens/documents_screen.dart';
import 'package:sonarpad_mobile_starter/services/document_library_service.dart';
import 'package:sonarpad_mobile_starter/services/home_customization_service.dart';
import 'package:sonarpad_mobile_starter/services/recording_feature_access.dart';
import 'package:sonarpad_mobile_starter/utils/home_item_catalog.dart';
import 'package:sonarpad_mobile_starter/widgets/universal_accessible_view.dart';

Future<void> prepareLocalFiles(WidgetTester tester) async {
  final original = PathProviderPlatform.instance;
  final root = await tester.runAsync(
    () => Directory.systemTemp.createTemp('local-media-'),
  );
  PathProviderPlatform.instance = ZipPaths(root!.path);
  addTearDown(() async {
    PathProviderPlatform.instance = original;
    await root.delete(recursive: true);
  });
  await tester.runAsync(() async {
    for (final name in ['song.mp3', 'sample.mp3', 'sample.mp4']) {
      await File('${root.path}/$name').create();
    }
  });
}

Future<void> loadRows(WidgetTester tester) async {
  for (var i = 0; i < 100; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await tester.pump(const Duration(milliseconds: 50));
    final views = tester.widgetList<UniversalAccessibleList>(
      find.byType(UniversalAccessibleList),
    );
    if (views.any(
      (view) => view.sections
          .expand((section) => section.rows)
          .every((row) => row.id != 'documents_status'),
    )) {
      return;
    }
  }
  fail('Library did not load');
}

void main() {
  test('Streaming edition accepts streams without exposing download URLs', () async {
    final service = SonarpadAudiodescriptionsService(
      client: MockClient((_) async => http.Response(
          '{"ok":true,"items":['
          '{"title":"A","stream_url":"https://example.org/a","download_url":"file"},'
          '{"title":"B","stream_url":"https://example.org/b"},'
          '{"title":"C","download_url":"file"}]}',
          200)),
    );
    final items = await service.fetchRecent('test');
    expect(items.map((item) => item.title), mediaEnabled ? ['A'] : ['A', 'B']);
    expect(items.first.streamUrl, 'https://example.org/a');
    expect(items.first.downloadUrl, mediaEnabled ? 'file' : '');
  });

  final ios = TargetPlatformVariant({TargetPlatform.iOS});

  testWidgets(
    'Signed iOS shows one cumulative release above the shared store history',
    (tester) async {
      final entries = (await tester.runAsync(ChangelogService().loadEntries))!;
      final signedIos =
          !mediaEnabled && defaultTargetPlatform == TargetPlatform.iOS;
      final asset = signedIos ? 'assets/changelog_ios.json' : 'assets/changelog.json';
      final data = jsonDecode(File(asset).readAsStringSync());
      final releases = signedIos ? data['releases'] : data;
      expect(entries.first.version, releases.first['version']);
      expect(entries.map((e) => e.version).toSet(), hasLength(entries.length));
      if (signedIos) {
        final index = entries.indexWhere((entry) => entry.version == '0.5.13');
        expect(index, greaterThanOrEqualTo(0));
        expect(entries[index + 1].version, '0.5.5');
        final current = entries[index];
        expect(current.changesByLanguage.keys, unorderedEquals(const [
          'it', 'en', 'fr', 'es', 'pt', 'pt_BR', 'pl', 'cs', 'de', 'zh_CN',
          'uk', 'ro', 'tr', 'nl',
        ]));
        for (final language in current.changesByLanguage.keys) {
          final changes = current.changesFor(language);
          expect(changes, hasLength(current.changesByLanguage['it']!.length));
          expect(changes, everyElement(isNotEmpty));
          expect(changes.join(' '), allOf(contains('Shazam'), contains('DailyEmotion'),
              contains('MP3'), contains('M4B'), contains('SonarMusic')));
        }
        expect(current.italianExtraChanges, isEmpty);
      } else {
        final current = entries.singleWhere((entry) => entry.version == '0.5.6');
        expect(current.changesByLanguage['it'], hasLength(15));
        expect(current.italianExtraChanges, isNotEmpty);
      }
    },
    variant: TargetPlatformVariant({
      TargetPlatform.iOS,
      TargetPlatform.android,
    }),
  );

  test(
    'Signed podcasts play audio without saving episodes or opening live sources',
    () async {
      const remote = PodcastEpisode(
        title: 'one',
        description: '',
        audioUrl: 'https://example.org/one.mp3',
      );
      bool allowed(PodcastEpisode episode) => PodcastEpisodePlayerScreen(
        episode: episode,
        speedCategory: MediaPlaybackSpeedCategory.podcasts,
      ).supportsBuild;
      expect(allowed(remote), podcastsAndCreationEnabled);
      expect(
        allowed(
          const PodcastEpisode(
            title: 'live',
            description: '',
            audioUrl: 'https://example.org/live',
            isLive: true,
          ),
        ),
        mediaEnabled,
      );
      expect(
        allowed(
          const PodcastEpisode(
            title: 'rai',
            description: '',
            audioUrl: 'https://www.raiplaysound.it/episode',
          ),
        ),
        mediaEnabled,
      );
      if (!mediaEnabled) {
        SharedPreferences.setMockInitialValues({'sonarpad_app_language': 'it'});
        final service = PodcastService();
        await expectLater(
          service.downloadEpisode(remote),
          throwsUnsupportedError,
        );
        await expectLater(
          service.addSubscription('https://www.raiplaysound.it/programmi/test'),
          throwsFormatException,
        );
      }
    },
  );

  test('Catalog playback accepts only the matching remote audio sources', () {
    bool allowed(String id, MediaPlaybackSpeedCategory category, {bool live = false}) =>
        PodcastEpisodePlayerScreen(
          episode: PodcastEpisode(id: id, title: 'Book', description: '',
              audioUrl: 'https://archive.org/download/example/track.mp3', isLive: live),
          speedCategory: category,
        ).supportsBuild;
    const book = MediaPlaybackSpeedCategory.audiobooks;
    const media = MediaPlaybackSpeedCategory.media;
    expect(allowed('librivox:1:2', book), audioCatalogsEnabled);
    expect(allowed('archive:123:track', media), audioCatalogsEnabled);
    expect(allowed('archive:123:track', book), mediaEnabled);
    expect(allowed('archive:123:track', media, live: true), mediaEnabled);
    expect(allowed('sonartube:test', media), mediaEnabled);
  });

  test('Italian streams are isolated from personal files and ordinary podcasts', () {
    bool playable(String url, {bool italian = true}) => PodcastEpisodePlayerScreen(
      episode: PodcastEpisode(title: 'Programma', description: '', audioUrl: url),
      italianStream: italian, isVideoSupported: true,
    ).supportsBuild;
    expect(playable('https://example.org/live.m3u8'), italianStreamingEnabled);
    expect(playable('https://example.org/live.m3u8', italian: false), mediaEnabled);
    expect(playable('file:///test.mp4'), mediaEnabled);
  });

  test('Personal player checks every file, including folder tracks', () {
    const file = PodcastEpisode(
      title: 'one',
      description: '',
      audioUrl: 'file:///one.mp3',
    );
    const remote = PodcastEpisode(
      title: 'two',
      description: '',
      audioUrl: 'https://example.org/two.mp3',
    );
    const mixed = PodcastEpisode(
      title: 'video',
      description: '',
      audioUrl: 'file:///one.mp4',
      videoUrl: 'https://example.org/video.mp4',
    );
    expect(
      const PodcastEpisodePlayerScreen(
        episode: file,
        localDocument: true,
      ).supportsBuild,
      localMediaEnabled,
    );
    for (final track in [remote, mixed]) {
      expect(
        PodcastEpisodePlayerScreen(
          episode: track,
          localDocument: true,
        ).supportsBuild,
        mediaEnabled,
      );
      expect(
        PodcastEpisodePlayerScreen(
          episode: file,
          localDocument: true,
          folderTracks: [file, track],
        ).supportsBuild,
        mediaEnabled,
      );
    }
  });

  testWidgets(
    'Bookmark manager lists existing local files and enabled online sources',
    (tester) async {
      await prepareLocalFiles(tester);
      configureAccessibleRendererRuntime(useFlutterOnIos: true);
      addTearDown(
        () => configureAccessibleRendererRuntime(useFlutterOnIos: false),
      );
      SharedPreferences.setMockInitialValues({
        'document_library_v1': DocumentItem.listToJsonString([
          DocumentItem(
            id: 'song',
            name: 'song.mp3',
            path: 'song.mp3',
            extension: 'mp3',
            addedAt: DateTime(2026),
          ),
        ]),
        'bookmark_document_media:song': 42,
        'bookmark_document_media:missing': 5,
        'bookmark_sonartube:remote': 20,
      });
      await tester.pumpWidget(
        const MaterialApp(
          locale: Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: PodcastBookmarksScreen(
            includeDocuments: true,
            documentsOnly: mediaEnabled || !localMediaEnabled,
          ),
        ),
      );
      await loadRows(tester);
      final ids = tester
          .widget<UniversalAccessibleList>(find.byType(UniversalAccessibleList))
          .sections
          .expand((s) => s.rows)
          .map((r) => r.id);
      expect(
        ids.contains('media:document_media:song'),
        localMediaEnabled && !mediaEnabled,
      );
      expect(ids.contains('media:document_media:missing'), isFalse);
      expect(ids.contains('media:sonartube:remote'), sonarStreamingEnabled && !mediaEnabled);
    },
    variant: ios,
  );
  testWidgets('Media availability is fixed at build time even with access', (
    tester,
  ) async {
    for (final italian in [true, false]) {
      final ids = availableHomeItemIds(
        isItalian: italian,
        isTvCodeValid: true,
        isRaiPlayValid: true,
        isRaiPlaySoundCodeValid: true,
      );
      expect(
        ids,
        containsAll([
          HomeItemIds.documents,
          HomeItemIds.travel,
          HomeItemIds.news,
        ]),
      );
      final media = ids.intersection(HomeItemIds.mediaOrder.toSet());
      const tools = {
        HomeItemIds.convertMedia,
        HomeItemIds.mediaCutter,
        HomeItemIds.mediaJoin,
      };
      expect(media.containsAll(tools), localMediaEnabled);
      if (!mediaEnabled) {
        final expected = <String>{
          if (localMediaEnabled) ...tools,
          if (radioEnabled) HomeItemIds.radio,
          if (sonarStreamingEnabled) ...[HomeItemIds.sonarTube, HomeItemIds.sonarMusic],
          if (videoStreamingEnabled) ...[HomeItemIds.dailyEmotion, HomeItemIds.cinema],
          if (podcastsAndCreationEnabled) ...[
            HomeItemIds.podcasts,
            HomeItemIds.podcastRecorder,
            HomeItemIds.createAiAudioDescription,
          ],
        };
        expect(media, {
          ...expected,
          if (italianStreamingEnabled && italian) ...[
            HomeItemIds.tv, HomeItemIds.raiPlay, HomeItemIds.raiPlaySound,
            HomeItemIds.la7Play, HomeItemIds.audioDescriptions, HomeItemIds.sonarpadAudioDescriptions,
          ],
        });
        final locked = availableHomeItemIds(
          isItalian: italian,
          isTvCodeValid: false,
          isRaiPlayValid: false,
          isRaiPlaySoundCodeValid: false,
        );
        expect(locked.intersection(HomeItemIds.mediaOrder.toSet()), expected);
      }
      expect(RecordingFeatureAccess.canAccessOnlineMedia(true), mediaEnabled);
      expect(
        RecordingFeatureAccess.canAccessRecordings('it', true),
        mediaEnabled,
      );
    }
    SharedPreferences.setMockInitialValues({'sonarpad_app_language': 'it'});
    await tester.pumpWidget(const SonarpadApp());
    await tester.pumpAndSettle();
    final routes = tester.widget<MaterialApp>(find.byType(MaterialApp)).routes!;
    expect(routes.containsKey('/documents'), isTrue);
    for (final route in ['/media_cutter', '/convert_media', '/media_join']) {
      expect(routes.containsKey(route), localMediaEnabled, reason: route);
    }
    for (final route in [
      '/podcasts',
      '/podcast-recorder',
      '/create_ai_audiodescription',
      '/edit_audio_description_project',
    ]) {
      expect(
        routes.containsKey(route),
        podcastsAndCreationEnabled,
        reason: route,
      );
    }
    for (final route in ['/internet_archive', '/librivox']) {
      expect(routes.containsKey(route), audioCatalogsEnabled, reason: route);
    }
    for (final route in ['/tv', '/raiplay', '/raiplaysound', '/la7play',
        '/audiodescriptions', '/sonarpad_audiodescriptions', '/sonartube', '/sonarmusic']) {
      final enabled = route == '/sonartube' || route == '/sonarmusic'
          ? sonarStreamingEnabled : italianStreamingEnabled;
      expect(routes.containsKey(route), enabled, reason: route);
      if (enabled && !mediaEnabled && route != '/sonartube' && route != '/sonarmusic') {
        final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
        nav.pushNamed(route);
        await tester.pumpAndSettle();
        final guard = tester.widget<OnlineMediaAccess>(find.byType(OnlineMediaAccess));
        expect(guard.validateCode!(''), isFalse);
        expect(find.byType(guard.child.runtimeType, skipOffstage: false), findsNothing);
        nav.pop();
        await tester.pumpAndSettle();
      }
    }
    expect(routes.containsKey('/radio'), radioEnabled);
    if (!mediaEnabled && radioEnabled) {
      expect(routes['/radio']!(tester.element(find.byType(MaterialApp))), isA<RadioScreen>());
      final results = RadioSearchResultsScreen(
        languageCode: 'it',
        genre: RadioService.genres.first,
        recordingFeatureUnlocked: true,
      );
      expect(results.recordingFeatureUnlocked, isFalse);
      const target = GlobalRecordingTarget(id: 'radio:test', stationName: 'Test',
          streamUrl: 'https://example.org/live', includeVideo: false);
      final recorder = GlobalRecordingService.instance;
      await expectLater(recorder.startNow(target), throwsUnsupportedError);
      final start = DateTime.now().add(const Duration(minutes: 5));
      await expectLater(recorder.schedule(target: target, start: start,
          end: start.add(const Duration(minutes: 5))), throwsUnsupportedError);
    }
    if (!mediaEnabled && podcastsAndCreationEnabled) {
      expect(
        routes['/podcasts']!(tester.element(find.byType(MaterialApp))),
        isA<PodcastScreen>(),
      );
    }
    for (final route in ['/dailyemotion', '/cinema']) {
      expect(routes.containsKey(route), videoStreamingEnabled, reason: route);
    }
    for (final route in ['/radio/recordings', '/tv/recordings']) {
      expect(routes.containsKey(route), mediaEnabled, reason: route);
    }
  }, variant: ios);

  testWidgets(
    'Saved audio catalogs survive edition changes and follow catalog availability',
    (tester) async {
      await prepareLocalFiles(tester);
      configureAccessibleRendererRuntime(useFlutterOnIos: true);
      addTearDown(
        () => configureAccessibleRendererRuntime(useFlutterOnIos: false),
      );
      final documents = [
        for (final ext in ['librivox', 'archiveaudio', 'mp3', 'mp4'])
          DocumentItem(
            id: ext,
            name: ext,
            path: localMediaDocumentExtensions.contains(ext)
                ? 'sample.$ext'
                : 'saved:$ext',
            extension: ext,
            addedAt: DateTime(2026),
          ),
      ];
      SharedPreferences.setMockInitialValues({
        'document_library_v1': DocumentItem.listToJsonString(documents),
      });
      await tester.pumpWidget(
        const MaterialApp(
          locale: Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: DocumentsScreen(),
        ),
      );
      await loadRows(tester);
      final rows = tester
          .widget<UniversalAccessibleList>(find.byType(UniversalAccessibleList))
          .sections
          .expand((section) => section.rows);
      for (final doc in documents) {
        final local = localMediaDocumentExtensions.contains(doc.extension);
        expect(
          rows.any((r) => r.title == doc.name),
          local ? localMediaEnabled : audioCatalogsEnabled,
          reason: doc.name,
        );
      }
      final menu = tester.widget<PopupMenuButton<String>>(
        find.byType(PopupMenuButton<String>),
      );
      menu.onSelected!('external_sources');
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('external_source_gutenberg')),
        findsOneWidget,
      );
      for (final source in ['internet_archive', 'librivox']) {
        expect(
          find.byKey(ValueKey('external_source_$source')),
          audioCatalogsEnabled ? findsOneWidget : findsNothing,
        );
      }
      final library = DocumentLibraryService();
      await tester.runAsync(library.load);
      expect(library.documents.map((doc) => doc.id), [
        'librivox',
        'archiveaudio',
        'mp3',
        'mp4',
      ]);
    },
    variant: ios,
  );
}
