import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'package:sonarpad_mobile_starter/main.dart';
import 'package:sonarpad_mobile_starter/media_build.dart';
import 'package:sonarpad_mobile_starter/models/document_item.dart';
import 'package:sonarpad_mobile_starter/screens/documents_screen.dart';
import 'package:sonarpad_mobile_starter/services/document_library_service.dart';
import 'package:sonarpad_mobile_starter/services/home_customization_service.dart';
import 'package:sonarpad_mobile_starter/services/recording_feature_access.dart';
import 'package:sonarpad_mobile_starter/utils/home_item_catalog.dart';
import 'package:sonarpad_mobile_starter/widgets/universal_accessible_view.dart';

void main() {
  final ios = TargetPlatformVariant({TargetPlatform.iOS});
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
      expect(
        ids.intersection(HomeItemIds.mediaOrder.toSet()).isNotEmpty,
        mediaEnabled,
      );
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
    for (final route in [
      '/podcasts',
      '/podcast-recorder',
      '/sonartube',
      '/sonarmusic',
      '/dailyemotion',
      '/radio',
      '/radio/recordings',
      '/tv',
      '/tv/recordings',
      '/raiplay',
      '/raiplaysound',
      '/la7play',
      '/audiodescriptions',
      '/sonarpad_audiodescriptions',
      '/cinema',
      '/media_cutter',
      '/convert_media',
      '/media_join',
      '/create_ai_audiodescription',
      '/edit_audio_description_project',
      '/internet_archive',
      '/librivox',
    ]) {
      expect(routes.containsKey(route), mediaEnabled, reason: route);
    }
  }, variant: ios);

  testWidgets(
    'Saved audio catalogs survive edition changes without exposing players',
    (tester) async {
      configureAccessibleRendererRuntime(useFlutterOnIos: true);
      addTearDown(
        () => configureAccessibleRendererRuntime(useFlutterOnIos: false),
      );
      final documents = [
        for (final ext in ['librivox', 'archiveaudio'])
          DocumentItem(
            id: ext,
            name: ext,
            path: 'saved:$ext',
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
      await tester.pumpAndSettle();
      final rows = tester
          .widget<UniversalAccessibleList>(find.byType(UniversalAccessibleList))
          .sections
          .expand((section) => section.rows);
      for (final doc in documents) {
        expect(rows.any((r) => r.title == doc.name), mediaEnabled);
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
          mediaEnabled ? findsOneWidget : findsNothing,
        );
      }
      final library = DocumentLibraryService();
      await library.load();
      expect(library.documents.map((doc) => doc.id), [
        'librivox',
        'archiveaudio',
      ]);
    },
    variant: ios,
  );
}
