import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'package:sonarpad_mobile_starter/screens/recent_radios_screen.dart';
import 'package:sonarpad_mobile_starter/widgets/universal_accessible_view.dart';
import 'package:sonarpad_mobile_starter/models/radio_station.dart';
import 'package:sonarpad_mobile_starter/screens/radio_screen.dart';
import 'package:sonarpad_mobile_starter/widgets/radio_recording_schedule_action.dart';
import 'package:sonarpad_mobile_starter/widgets/tv_recording_schedule_action.dart';

const station = RadioStation(
  name: 'Radio test',
  streamUrl: 'https://example.org/radio',
  languageCode: 'en',
);

Widget app(String locale, Widget child) => MaterialApp(
  locale: Locale(locale),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: child),
);

void main() {
  test(
    'radio scheduling preserves station identity and records only audio',
    () {
      final target = radioRecordingTargetForStation(station);
      expect(target.id, 'radio:${station.streamUrl}');
      expect(target.streamUrl, station.streamUrl);
      expect(target.stationName, station.name);
      expect(target.includeVideo, isFalse);
      expect(target.tvChannel, isNull);
    },
  );

  for (final language in ['it', 'en']) {
    for (final unlocked in [true, false]) {
      testWidgets('recent radio actions for $language, unlocked=$unlocked', (
        tester,
      ) async {
        SharedPreferences.setMockInitialValues({
          'sonarpad_radio_recent': [jsonEncode(station.toJson())],
        });
        await tester.pumpWidget(
          app(language, RecentRadiosScreen(recordingFeatureUnlocked: unlocked)),
        );
        await tester.pumpAndSettle();
        final list = tester.widget<UniversalAccessibleList>(
          find.byType(UniversalAccessibleList),
        );
        final row = list.sections.single.rows.single;
        final count = language == 'it' && unlocked ? 1 : 0;
        expect(
          row.actions.where((a) => a.id == 'schedule_recording'),
          hasLength(count),
        );
        expect(
          row.visualActions.where((a) => a.id == 'schedule_recording'),
          hasLength(count),
        );
      }, variant: TargetPlatformVariant.only(TargetPlatform.android));

      testWidgets('radio scheduling action for $language, unlocked=$unlocked', (
        tester,
      ) async {
        await tester.pumpWidget(
          app(
            language,
            RadioTile(
              station: station,
              isFavorite: false,
              isPlaying: false,
              onPlay: () {},
              onToggleFavorite: () {},
              recordingFeatureUnlocked: unlocked,
            ),
          ),
        );
        await tester.pumpAndSettle();
        final tile = find.byType(RadioTile);
        final title = AppLocalizations.of(
          tester.element(tile),
        ).radioScheduleDialogTitle;
        final allowed = language == 'it' && unlocked;
        expect(find.byTooltip(title), allowed ? findsOneWidget : findsNothing);
        expect(find.bySemanticsLabel(title), findsNothing);
        final node = tester.getSemantics(
          find.byKey(
            const ValueKey('radio_tile_semantics_https://example.org/radio'),
          ),
        );
        final actions = node.getSemanticsData().customSemanticsActionIds ?? [];
        final labels = actions.map(
          (id) => CustomSemanticsAction.getAction(id)?.label,
        );
        expect(
          labels.where((label) => label == title),
          hasLength(allowed ? 1 : 0),
        );
      });
    }
  }

  testWidgets('radio target uses TV day selection and time fields', (
    tester,
  ) async {
    await tester.pumpWidget(
      app(
        'it',
        Builder(
          builder: (context) => TextButton(
            onPressed: () => showRecordingScheduleDialog(
              context,
              radioRecordingTargetForStation(station),
            ),
            child: const Text('Radio'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Radio'));
    await tester.pumpAndSettle();
    expect(find.text('Programma registrazione'), findsOneWidget);
    expect(find.byIcon(Icons.schedule), findsNWidgets(2));
    await tester.tap(find.byIcon(Icons.calendar_today));
    await tester.pumpAndSettle();
    expect(find.byType(RadioListTile<DateTime>), findsNWidgets(6));
    await tester.tap(find.text('Dopodomani'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Dopodomani'), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
}
