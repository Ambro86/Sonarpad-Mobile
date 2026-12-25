import 'dart:io';
import 'package:sonarpad_mobile_starter/media_build.dart';
// ignore: depend_on_referenced_packages
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'document_zip_import_test.dart' show ZipPaths;
import 'package:sonarpad_mobile_starter/services/app_settings_service.dart';
import 'package:sonarpad_mobile_starter/models/document_item.dart';
import 'package:sonarpad_mobile_starter/services/document_library_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'package:sonarpad_mobile_starter/screens/podcast_bookmarks_screen.dart';
import 'package:sonarpad_mobile_starter/services/podcast_bookmarks_service.dart';
import 'package:sonarpad_mobile_starter/widgets/universal_accessible_view.dart';

void expectOnlyDeletionDialogActions(WidgetTester tester) {
  final dialog = find.byType(AlertDialog);
  expect(
    find.descendant(of: dialog, matching: find.byType(TextButton)),
    findsNWidgets(2),
  );
  expect(
    find.descendant(of: dialog, matching: find.text('Annulla')),
    findsOneWidget,
  );
  expect(
    find.descendant(of: dialog, matching: find.text('Elimina')),
    findsOneWidget,
  );
  expect(find.bySemanticsLabel('Ignora'), findsNothing);
  expect(find.bySemanticsLabel('Conferma'), findsNothing);
  expect(find.bySemanticsLabel('Dismiss'), findsNothing);
  expect(
    tester
        .widgetList<ModalBarrier>(find.byType(ModalBarrier))
        .every((barrier) => !barrier.dismissible),
    isTrue,
  );
}

void main() {
  test('online bookmark visibility follows the corresponding section', () {
    bool visible(String id, {bool play = false, bool sound = false, bool ad = false}) =>
        canShowOnlineBookmark(id, raiPlay: play, raiSound: sound, sonarpadDescriptions: ad);
    for (final id in ['sonartube:1', 'sonarmusic:1']) {
      expect(visible(id), sonarStreamingEnabled);
    }
    for (final id in ['archive:a', 'librivox:b']) {
      expect(visible(id), audioCatalogsEnabled);
    }
    for (final id in ['dailyemotion:a', 'cinema_trailer:1', 'news-audio:1', 'news-video:1']) {
      expect(visible(id), videoStreamingEnabled);
    }
    for (final id in ['raiplay:1', 'la7play:1']) {
      expect(visible(id, sound: true), isFalse);
      expect(visible(id, play: true), italianStreamingEnabled);
    }
    for (final id in ['raiplaysound:1', 'https://example.org/rai.mp3']) {
      expect(visible(id, play: true), isFalse);
      expect(visible(id, sound: true), italianStreamingEnabled);
    }
    expect(visible('movie.mp4', ad: true), italianStreamingEnabled);
    expect(visible('films/movie.mp4'), isFalse);
    expect(visible('films/movie.mp4', ad: true), italianStreamingEnabled);
    expect(visible('media:file:///missing.mp4', ad: true), isFalse);
  });

  test(
    'media bookmark titles persist, old positions remain visible, removal cleans metadata',
    () async {
      SharedPreferences.setMockInitialValues({'bookmark_old': 42});
      final settings = AppSettingsService();
      await settings.saveMediaBookmark('new', 120, title: 'Film');
      await settings.saveMediaBookmark('new', 121);
      final rows = await settings.mediaBookmarks();
      expect(rows.singleWhere((r) => r.id == 'new').title, 'Film');
      expect(rows.singleWhere((r) => r.id == 'new').seconds, 121);
      expect(rows.singleWhere((r) => r.id == 'old').seconds, 42);
      await settings.removeMediaBookmark('new');
      expect((await settings.mediaBookmarks()).single.id, 'old');
      expect(
        (await SharedPreferences.getInstance()).containsKey(
          'media_bookmark_title_new',
        ),
        false,
      );
      await settings.saveMediaBookmark('old', 0);
      expect(await settings.mediaBookmarks(), isEmpty);
    },
  );
  testWidgets('manage folder and ZIP bookmarks independently of individual files', (tester) async {
    final root = await tester.runAsync(() => Directory.systemTemp.createTemp('manager-folders-'));
    final provider = PathProviderPlatform.instance;
    PathProviderPlatform.instance = ZipPaths(root!.path);
    addTearDown(() async {
      PathProviderPlatform.instance = provider;
      await root.delete(recursive: true);
    });
    await tester.runAsync(() async {
      await File('${root.path}/Libro B.zip').create();
      await File('${root.path}/parte.mp3').create();
    });
    Future<void> waitForRows(bool Function(List<AccessibleListRow>) ready) async {
      for (var i = 0; i < 100; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 10)));
        await tester.pump(const Duration(milliseconds: 50));
        final views = tester.widgetList<UniversalAccessibleList>(find.byType(UniversalAccessibleList));
        if (views.any((view) => ready(view.sections.single.rows))) return;
      }
      fail('Bookmark list did not reload');
    }
    final library = [
      DocumentItem(id: 'folder', name: 'Libro A', path: '', extension: 'folder',
          isFolder: true, addedAt: DateTime(2026)),
      DocumentItem(id: 'zip', name: 'Libro B.zip', path: 'Libro B.zip', extension: 'zip',
          addedAt: DateTime(2026)),
      DocumentItem(id: 'part', name: 'Parte 3.mp3', path: 'parte.mp3', extension: 'mp3',
          addedAt: DateTime(2026)),
    ];
    SharedPreferences.setMockInitialValues({
      'document_library_v1': DocumentItem.listToJsonString(library),
      'document_folder_bookmark_folder': ['document_media:part', '61123'],
      'document_folder_bookmark_zip': ['document_media:part', '72000'],
      'bookmark_document_media:part': 5,
    });
    final settings = AppSettingsService();
    await settings.setAutoBookmarkEnabled(false);
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('it'), localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const PodcastBookmarksScreen(includeDocuments: true),
    ));
    await waitForRows((rows) => rows.any((r) => r.id == 'folder:folder'));
    AccessibleListRow row(String id) => tester.widget<UniversalAccessibleList>(find.byType(UniversalAccessibleList))
        .sections.single.rows.singleWhere((r) => r.id == id);
    expect(row('folder:folder').title, 'Cartella · Libro A');
    expect(row('folder:zip').title, 'ZIP · Libro B');
    expect(row('folder:folder').subtitle, 'Parte 3 · 0:01:01');
    expect(row('folder:folder').visualActions.single.id, 'remove');
    for (final confirm in [false, true]) {
      final remove = row('folder:folder').onCustomAction!('remove');
      await tester.pumpAndSettle();
      await tester.tap(find.text(confirm ? 'Elimina' : 'Annulla'));
      await tester.pumpAndSettle();
      if (confirm) await waitForRows((rows) => !rows.any((r) => r.id == 'folder:folder'));
      await remove;
      final stored = await settings.folderBookmarks(includeDisabled: true);
      expect(stored.containsKey('folder'), !confirm);
      expect(stored['zip']!.position.inSeconds, 72);
      expect(await settings.getMediaBookmark('document_media:part'), 5);
    }
    final clear = row('delete_all_bookmarks').onActivate!();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Elimina'));
    await tester.pumpAndSettle();
    await waitForRows((rows) => rows.any((r) => r.id == 'empty'));
    await clear;
    expect(await settings.folderBookmarks(includeDisabled: true), isEmpty);
    expect(row('empty').title, isNotEmpty);
  });

  testWidgets('Clearing document bookmarks preserves hidden media', (tester) async {
    final doc = DocumentItem(
      id: 'text', name: 'Libro', path: 'https://example.org/book', extension: 'librivox',
      addedAt: DateTime(2026), bookmarkIndex: 2,
    );
    SharedPreferences.setMockInitialValues({
      'document_library_v1': DocumentItem.listToJsonString([doc]),
      'bookmark_sonartube:old-video': 456,
      'document_folder_bookmark_folder': ['document_media:part', '61123'],
    });
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('it'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const PodcastBookmarksScreen(includeDocuments: true, documentsOnly: true),
    ));
    await tester.pumpAndSettle();
    final rows = tester.widget<UniversalAccessibleList>(
      find.byType(UniversalAccessibleList),
    ).sections.single.rows;
    if (!mediaEnabled) {
      expect(rows.single.id, 'empty');
      final library = DocumentLibraryService();
      await library.load();
      expect(library.documents.single.bookmarkIndex, 2);
      return;
    }
    expect(rows.map((row) => row.id), ['delete_all_bookmarks', 'document:text:2']);
    final clear = rows.first.onActivate!();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Elimina'));
    await tester.pumpAndSettle();
    await clear;
    final settings = AppSettingsService();
    expect(await settings.getMediaBookmark('sonartube:old-video'), 456);
    expect(await settings.folderBookmarks(includeDisabled: true), contains('folder'));
    final library = DocumentLibraryService();
    await library.load();
    expect(library.documents.single.bookmarkIndex, 0);
  });

  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets(
      'all bookmarks removes only the chosen document position $platform',
      (tester) async {
        debugDefaultTargetPlatformOverride = platform;
        final semantics = tester.ensureSemantics();
        configureAccessibleRendererRuntime(useFlutterOnIos: true);
        final document = DocumentItem(
          id: 'book',
          name: 'Libro',
          path: 'https://example.org/book',
          extension: 'librivox',
          addedAt: DateTime(2026),
          bookmarkIndex: 2,
          bookmarkIndexes: [0, 2, 3],
        );
        SharedPreferences.setMockInitialValues({
          'document_library_v1': DocumentItem.listToJsonString([document]),
          'bookmark_media:file:///missing/movie.mp4': 123,
          'bookmark_sonartube:old-video': 456,
          if (!mediaEnabled) 'bookmark_raiplay:private': 78,
          if (!mediaEnabled) 'bookmark_raiplaysound:private': 123,
          'bookmark_document_media:book': 89,
          'bookmark_zero': 0,
          'bookmark_invalid': 'invalid',
        });
        addTearDown(() {
          debugDefaultTargetPlatformOverride = null;
          configureAccessibleRendererRuntime(useFlutterOnIos: false);
        });
        final library = DocumentLibraryService();
        const url = 'https://example.org/episode.mp3';
        final podcasts = PodcastBookmarksService();
        await podcasts.register(url, 'Podcast', 'legacy');
        await podcasts.save(url, 90);
        await tester.pumpWidget(
          MaterialApp(
            locale: const Locale('it'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const PodcastBookmarksScreen(includeDocuments: true),
          ),
        );

        await tester.pumpAndSettle();
        List<AccessibleListRow> rows() => tester
            .widget<UniversalAccessibleList>(
              find.byType(UniversalAccessibleList),
            )
            .sections
            .single
            .rows
            .where((row) => row.id != 'delete_all_bookmarks')
            .toList();
        expect(find.text('Gestisci tutti i segnalibri'), findsOneWidget);
        if (!mediaEnabled) {
          expect(rows().map((row) => row.id), [
            if (!podcastsAndCreationEnabled) 'empty',
            if (podcastsAndCreationEnabled) url,
            if (sonarStreamingEnabled) 'media:sonartube:old-video',
          ]);
          if (podcastsAndCreationEnabled) {
            final clear = tester.widget<UniversalAccessibleList>(
              find.byType(UniversalAccessibleList),
            ).sections.single.rows.first.onActivate!();
            await tester.pumpAndSettle();
            await tester.tap(find.text('Elimina'));
            await tester.pumpAndSettle();
            await clear;
            expect(await podcasts.position(url), 0);
          }
          await library.load();
          expect(library.documents.single.bookmarkIndex, 2);
          final settings = AppSettingsService();
          expect(await settings.getMediaBookmark('sonartube:old-video'),
              sonarStreamingEnabled ? isNull : 456);
          expect(await settings.getMediaBookmark('raiplay:private'), 78);
          expect(await settings.getMediaBookmark('raiplaysound:private'), 123);
          semantics.dispose();
          debugDefaultTargetPlatformOverride = null;
          return;
        }
        expect(
          rows(),
          hasLength(7),
        ); // three media + podcast + three document positions
        expect(
          rows().singleWhere((r) => r.id == 'media:document_media:book').title,
          'Libro',
        );
        expect(
          rows()
              .singleWhere(
                (r) => r.id == 'media:media:file:///missing/movie.mp4',
              )
              .subtitle,
          '0:02:03',
        );
        final row = rows().singleWhere(
          (r) => r.id == 'document:${document.id}:2',
        );
        expect(row.onActivate, isNotNull);
        expect(row.actions.single.id, 'remove');
        expect(row.visualActions.single.id, 'remove');
        final removal = row.onCustomAction!('remove');
        await tester.pumpAndSettle();
        expectOnlyDeletionDialogActions(tester);
        await tester.tap(find.text('Elimina'));
        await tester.pumpAndSettle();
        await removal;
        await library.load();
        expect(library.documents.single.bookmarkIndex, 0);
        expect(library.documents.single.bookmarkIndexes, [0, 3]);
        expect(await podcasts.position(url), 90);
        expect(rows(), hasLength(6));
        final media = rows().singleWhere(
          (r) => r.id == 'media:sonartube:old-video',
        );
        expect(media.actions.single.id, 'remove');
        expect(media.visualActions.single.id, 'remove');
        final removeMedia = media.onCustomAction!('remove');
        await tester.pumpAndSettle();
        expectOnlyDeletionDialogActions(tester);
        await tester.tap(find.text('Elimina'));
        await tester.pumpAndSettle();
        await removeMedia;
        final settings = AppSettingsService();
        expect(await settings.getMediaBookmark('sonartube:old-video'), isNull);
        expect(
          await settings.getMediaBookmark('media:file:///missing/movie.mp4'),
          123,
        );
        expect(await podcasts.position(url), 90);
        expect(rows(), hasLength(5));
        AccessibleListRow clearButton() => tester
            .widget<UniversalAccessibleList>(
              find.byType(UniversalAccessibleList),
            )
            .sections
            .single
            .rows
            .first;
        expect(clearButton().id, 'delete_all_bookmarks');
        final cancelAll = clearButton().onActivate!();
        await tester.pumpAndSettle();
        expectOnlyDeletionDialogActions(tester);
        await tester.tap(find.text('Annulla'));
        await tester.pumpAndSettle();
        await cancelAll;
        expect(rows(), hasLength(5));
        expect(await podcasts.position(url), 90);
        final clearAll = clearButton().onActivate!();
        await tester.pumpAndSettle();
        expectOnlyDeletionDialogActions(tester);
        await tester.tap(find.text('Elimina'));
        await tester.pumpAndSettle();
        await clearAll;
        expect(rows().single.id, 'empty');
        expect(await settings.mediaBookmarks(), isEmpty);
        await library.load();
        expect(library.documents.single.id, document.id);
        expect(library.documents.single.bookmarkIndex, 0);
        expect(library.documents.single.bookmarkIndexes, isEmpty);
        expect(await podcasts.position(url), 0);
        expect(
          (await podcasts.read()).single['data']['updated_at'],
          greaterThan(0),
        );
        await tester.pumpWidget(const SizedBox());
        semantics.dispose();
        debugDefaultTargetPlatformOverride = null;
        configureAccessibleRendererRuntime(useFlutterOnIos: false);
      },
    );
    testWidgets(
      'bookmark manager has independent entries and confirmed removal $platform',
      (tester) async {
        debugDefaultTargetPlatformOverride = platform;
        final semantics = tester.ensureSemantics();
        configureAccessibleRendererRuntime(useFlutterOnIos: true);
        addTearDown(() {
          debugDefaultTargetPlatformOverride = null;
          configureAccessibleRendererRuntime(useFlutterOnIos: false);
        });
        SharedPreferences.setMockInitialValues({});
        final service = PodcastBookmarksService();
        const first = 'https://example.org/a.mp3';
        const second = 'https://example.org/b.mp3';
        await service.register(first, 'Episodio uno', 'a');
        await service.save(first, 123);
        await service.register(second, 'Episodio due', 'b');
        await service.save(second, 456);
        await tester.pumpWidget(
          MaterialApp(
            locale: const Locale('it'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const PodcastBookmarksScreen(),
          ),
        );
        await tester.pumpAndSettle();
        List<AccessibleListRow> rows() => tester
            .widget<UniversalAccessibleList>(
              find.byType(UniversalAccessibleList),
            )
            .sections
            .single
            .rows
            .where((row) => row.id != 'delete_all_bookmarks')
            .toList();
        if (!podcastsAndCreationEnabled) {
          expect(rows().single.id, 'empty');
          expect(await service.position(first), 123);
          expect(await service.position(second), 456);
          semantics.dispose();
          debugDefaultTargetPlatformOverride = null;
          return;
        }
        final firstRow = rows().singleWhere((r) => r.id == first);
        expect(firstRow.subtitle, '0:02:03');
        expect(firstRow.onActivate, isNotNull);
        expect(firstRow.actions.single.id, 'remove');
        expect(firstRow.visualActions.single.id, 'remove');
        final cancel = firstRow.onCustomAction!('remove');
        await tester.pumpAndSettle();
        expectOnlyDeletionDialogActions(tester);
        await tester.tap(find.text('Annulla'));
        await tester.pumpAndSettle();
        await cancel;
        expect(await service.position(first), 123);
        final remove = firstRow.onCustomAction!('remove');
        await tester.pumpAndSettle();
        expectOnlyDeletionDialogActions(tester);
        await tester.tap(find.text('Elimina'));
        await tester.pumpAndSettle();
        await remove;
        expect(rows().single.id, second);
        expect(await service.position(first), 0);
        expect(await service.position(second), 456);
        await tester.pumpWidget(const SizedBox());
        semantics.dispose();
        debugDefaultTargetPlatformOverride = null;
        configureAccessibleRendererRuntime(useFlutterOnIos: false);
      },
    );
  }
}
