import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sonarpad_mobile_starter/screens/documents_screen.dart';
import 'package:sonarpad_mobile_starter/screens/document_reader_screen.dart';
import 'package:sonarpad_mobile_starter/widgets/universal_accessible_view.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'dart:io';
import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
// ignore: depend_on_referenced_packages
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:sonarpad_mobile_starter/services/document_library_service.dart';
import 'package:sonarpad_mobile_starter/services/document_folder_export_service.dart';
import 'package:sonarpad_mobile_starter/services/app_settings_service.dart';

class ZipPaths extends PathProviderPlatform {
  ZipPaths(this.root);
  final String root;
  @override
  Future<String?> getApplicationDocumentsPath() async => root;
  @override
  Future<String?> getTemporaryPath() async => root;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory work;
  late DocumentLibraryService service;
  late PathProviderPlatform original;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    work = await Directory.systemTemp.createTemp('sonarpad-zip-test-');
    original = PathProviderPlatform.instance;
    PathProviderPlatform.instance = ZipPaths(work.path);
    service = DocumentLibraryService();
  });
  tearDown(() async {
    PathProviderPlatform.instance = original;
    await work.delete(recursive: true);
  });
  Future<File> zip(List<ArchiveFile> files) async {
    final archive = Archive();
    for (final file in files) { archive.addFile(file); }
    return File('${work.path}/Books.zip').writeAsBytes(ZipEncoder().encode(archive)!);
  }

  test('saved ZIP and imported folder expose only ordered media, with stable IDs on reopen', () async {
    final bytes = await File('assets/audio/effect_sources/old_radio_static.mp3').readAsBytes();
    final archive = await zip([
      for (final n in [10, 2, 1]) ArchiveFile('Disc/Part $n.mp3', bytes.length, bytes),
      ArchiveFile('Disc/Notes.txt', 1, [65]),
    ]);
    final saved = await service.importFile(archive);
    await service.add(saved);
    expect(await service.zipContainsMedia(saved), isTrue);
    final folder = await service.openZip(saved);
    final files = service.folderMedia(folder.id);
    expect(files.map((f) => f.name), ['Part 1.mp3', 'Part 2.mp3', 'Part 10.mp3']);
    final reloaded = DocumentLibraryService();
    await reloaded.openZip(saved);
    expect(reloaded.folderMedia(saved.id).map((f) => f.id), files.map((f) => f.id));
    final other = await reloaded.createFolder('Other');
    final note = await File('${work.path}/readme.txt').writeAsString('Notes');
    await reloaded.add(await reloaded.importFile(note, parentId: other.id));
    expect(reloaded.folderMedia(other.id), isEmpty);
    for (final name in ['audio.mp3', 'audio2.mp3']) {
      final item = await reloaded.importFile(File('assets/audio/effect_sources/old_radio_static.mp3'), originalName: name, parentId: other.id);
      await reloaded.add(item);
    }
    expect(reloaded.folderMedia(other.id).map((f) => f.extension), ['mp3', 'mp3']);
  });

  test('exported folder opens with audio, video, Unicode and empty subfolders', () async {
    final media = await File('${work.path}/source').writeAsBytes([0, 255, 4]);
    final output = '${work.path}/Books.zip';
    await DocumentFolderExportService.writeZip(output, [
      (name: 'Books', source: null),
      (name: 'Books/Empty', source: null),
      (name: 'Books/Sub/Città.mp3', source: media.path),
      (name: 'Books/Film.mp4', source: media.path),
      (name: 'Books/project.json', source: media.path),
    ]);
    final saved = await service.importFile(File(output));
    await service.add(saved);
    final folder = await service.openZip(saved);
    expect(folder.parentId, saved.id);
    final children = service.documents.where((d) => d.parentId == folder.id).toList();
    expect(children.map((d) => d.name), containsAll(['Empty', 'Sub', 'Film.mp4', 'project.json']));
    expect(children.any((d) => d.name == 'Books'), isFalse);
    final audio = service.documents.singleWhere((d) => d.name == 'Città.mp3');
    final sub = children.singleWhere((d) => d.name == 'Sub');
    expect(audio.parentId, sub.id);
    expect(await File(await service.resolveFilePath(audio)).readAsBytes(), [0, 255, 4]);
    final count = service.documents.length;
    final reloaded = DocumentLibraryService();
    expect((await reloaded.openZip(saved)).id, folder.id);
    expect(reloaded.documents.length, count);
    expect(await File(await reloaded.resolveFilePath(saved)).exists(), isTrue);
    await reloaded.remove(saved.id);
    expect(reloaded.documents, isEmpty);
  });

  test('external archives preserve nested duplicate names and all media', () async {
    final archive = await zip([
      ArchiveFile('a/song.mp3', 1, [1]),
      ArchiveFile('b/song.mp3', 1, [2]),
      ArchiveFile('clip.mp4', 1, [3]),
      ArchiveFile('notes.txt', 1, [4]),
      ArchiveFile('empty/', 0, <int>[])..isFile = false,
    ]);
    final folder = await service.importZip(archive);
    final songs = service.documents.where((d) => d.name == 'song.mp3').toList();
    expect(songs, hasLength(2));
    expect(songs[0].parentId, isNot(songs[1].parentId));
    expect(await File(await service.resolveFilePath(songs[0])).readAsBytes(), [1]);
    expect(await File(await service.resolveFilePath(songs[1])).readAsBytes(), [2]);
    expect(service.documents.where((d) => d.parentId == folder.id).length, 5);
  });

  for (final path in ['../escape.txt', '/escape.txt', r'C:\escape.txt', r'a\..\escape.txt']) {
    test('reject unsafe archive path $path without creating a folder', () async {
      final archive = await zip([ArchiveFile(path, 1, [1])]);
      await expectLater(service.importZip(archive), throwsFormatException);
      await service.load();
      expect(service.documents, isEmpty);
    });
  }
  test('corrupt ZIP cannot create a phantom folder', () async {
    final file = await File('${work.path}/bad.zip').writeAsString('not a zip');
    await expectLater(service.importZip(file), throwsA(anything));
    expect(service.documents, isEmpty);
  });
  testWidgets('Documents offers folder playback and resume as row actions and visual buttons', (tester) async {
    late String folderId;
    late String zipId;
    late String emptyId;
    await tester.runAsync(() async {
      final archive = await zip([ArchiveFile('Part 1.mp3', 1, [0])]);
      final saved = await service.importFile(archive);
      await service.add(saved);
      zipId = saved.id;
      final folder = await service.importZip(archive);
      folderId = folder.id;
      final media = service.folderMedia(folder.id).single;
      await AppSettingsService().saveFolderPlayback(folder.id, 'document_media:${media.id}',
          media.name, const Duration(seconds: 3), finished: false);
      emptyId = (await service.createFolder('Empty')).id;
      await tester.pumpWidget(const MaterialApp(
        locale: Locale('en'), localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales, home: DocumentsScreen()));
    });
    for (var i = 0; i < 40; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 15)));
      await tester.pump();
      final lists = tester.widgetList<UniversalAccessibleList>(find.byType(UniversalAccessibleList));
      if (lists.any((v) => v.sections.expand((s) => s.rows).any((r) =>
          r.id == zipId && r.actions.any((a) => a.id == 'play_folder')))) {
        break;
      }
    }
    final rows = tester.widget<UniversalAccessibleList>(find.byType(UniversalAccessibleList))
        .sections.expand((section) => section.rows);
    for (final id in [folderId, zipId, emptyId]) {
      final row = rows.singleWhere((r) => r.id == id);
      for (final actions in [row.actions.map((a) => a.id), row.visualActions.map((a) => a.id)]) {
        expect(actions.contains('play_folder'), id != emptyId);
        expect(actions.contains('resume_folder'), id == folderId);
      }
    }
    expect(service.documents.where((doc) => doc.parentId == zipId), isEmpty);
    await AppSettingsService().removeFolderBookmark(folderId);
    await tester.pumpAndSettle();
    final updated = tester.widget<UniversalAccessibleList>(find.byType(UniversalAccessibleList))
        .sections.expand((section) => section.rows).singleWhere((row) => row.id == folderId);
    expect(updated.actions.map((a) => a.id), contains('play_folder'));
    expect(updated.actions.map((a) => a.id), isNot(contains('resume_folder')));
    expect(updated.visualActions.map((a) => a.id), isNot(contains('resume_folder')));
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('opening a saved ZIP navigates to Documents, never the reader', (tester) async {
    late String id;
    await tester.runAsync(() async {
      final archive = await zip([ArchiveFile('notes.txt', 4, [116, 101, 115, 116])]);
      final saved = await service.importFile(archive);
      await service.add(saved);
      id = saved.id;
      await tester.pumpWidget(const MaterialApp(
        locale: Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: DocumentsScreen(),
      ));
      await Future<void>.delayed(const Duration(milliseconds: 30));
    });
    await tester.pumpAndSettle();
    final list = tester.widget<UniversalAccessibleList>(find.byType(UniversalAccessibleList));
    unawaited(Future<void>.value(list.onEvent!(AccessibleListEvent(type: 'activate', id: id))));
    for (var i = 0; i < 50; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
      await tester.pump(const Duration(milliseconds: 30));
      // The accessible list stays mounted during loading: await ZIP contents.
      final folderOpened = tester.widgetList<DocumentsScreen>(
        find.byType(DocumentsScreen),
      ).any((screen) => screen.folderId != null);
      final notesLoaded = tester.widgetList<UniversalAccessibleList>(
        find.byType(UniversalAccessibleList),
      ).any((view) => view.sections
          .expand((section) => section.rows)
          .any((row) => row.title.contains('notes')));
      if (folderOpened && notesLoaded) break;
    }
    await tester.pumpAndSettle();
    expect(find.byType(DocumentReaderScreen), findsNothing);
    expect(tester.widget<DocumentsScreen>(find.byType(DocumentsScreen)).folderId, isNotNull);
    final contents = tester.widget<UniversalAccessibleList>(find.byType(UniversalAccessibleList));
    expect(contents.sections.expand((s) => s.rows).any((r) => r.title.contains('notes')), isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
  });

}
