import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
// ignore: depend_on_referenced_packages
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'package:sonarpad_mobile_starter/models/document_item.dart';
import 'package:sonarpad_mobile_starter/screens/documents_screen.dart';
import 'package:sonarpad_mobile_starter/services/document_library_service.dart';
import 'package:sonarpad_mobile_starter/services/docx_export_service.dart';
import 'package:sonarpad_mobile_starter/services/pdf_export_service.dart';
import 'package:sonarpad_mobile_starter/widgets/universal_accessible_view.dart';

class _Paths extends PathProviderPlatform {
  _Paths(this.directory);
  final Directory directory;
  @override
  Future<String?> getApplicationDocumentsPath() async => directory.path;
  @override
  Future<String?> getTemporaryPath() async => directory.path;
}

void main() {
  testWidgets('share original sends the library file intact for each format', (
    tester,
  ) async {
    final library = DocumentLibraryService();
    final work = Directory.systemTemp.createTempSync('share-original-');
    final previous = PathProviderPlatform.instance;
    PathProviderPlatform.instance = _Paths(work);
    SharedPreferences.setMockInitialValues({});
    addTearDown(() async {
      PathProviderPlatform.instance = previous;
      await work.delete(recursive: true);
    });
    String? sharedPath;
    const channel = MethodChannel('dev.fluttercommunity.plus/share');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      sharedPath = (call.arguments['paths'] as List).single as String;
      return 'test';
    });

    final originals = <DocumentItem, List<int>>{};
    await tester.runAsync(() async {
      final folder = await library.createFolder('Originals');
      final archive = Archive()
        ..addFile(ArchiveFile.string('chapter.txt', 'Chapter'));
      final epub = Archive()
        ..addFile(ArchiveFile.string('mimetype', 'application/epub+zip'));
      final samples = {
        'pdf': await PdfExportService().buildPdf('Example'),
        'txt': utf8.encode('Example'),
        'docx': DocxExportService().buildDocx('Example'),
        'zip': ZipEncoder().encode(archive)!,
        'epub': ZipEncoder().encode(epub)!,
      };
      for (final entry in samples.entries) {
        final file = await File(
          '${work.path}/sample.${entry.key}',
        ).writeAsBytes(entry.value);
        final doc = await library.importFile(file, parentId: folder.id);
        await library.add(doc);
        originals[doc] = entry.value;
      }
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: DocumentsScreen(folderId: folder.id),
        ),
      );
    });
    for (var i = 0; i < 100; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump();
      if (tester
          .widgetList<UniversalAccessibleList>(
            find.byType(UniversalAccessibleList),
          )
          .any(
            (list) => list.sections
                .expand((s) => s.rows)
                .any((r) => r.id == originals.keys.last.id),
          ))
        break;
    }
    final list = tester.widget<UniversalAccessibleList>(
      find.byType(UniversalAccessibleList),
    );
    for (final entry in originals.entries) {
      final row = list.sections
          .expand((s) => s.rows)
          .singleWhere((r) => r.id == entry.key.id);
      expect(
        row.actions.singleWhere((a) => a.id == 'share').label,
        'Condividi file originale',
      );
      await tester.runAsync(() async {
        sharedPath = null;
        await list.onEvent!(
          AccessibleListEvent(
            type: 'customAction',
            id: row.id,
            action: 'share',
          ),
        );
        expect(sharedPath, await library.resolveFilePath(entry.key));
        expect(await File(sharedPath!).readAsBytes(), entry.value);
      });
    }
  });
}
