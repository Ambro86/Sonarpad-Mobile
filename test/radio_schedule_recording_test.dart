import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'package:sonarpad_mobile_starter/screens/favorite_radios_screen.dart';
import 'package:sonarpad_mobile_starter/screens/recent_radios_screen.dart';
import 'package:sonarpad_mobile_starter/widgets/universal_accessible_view.dart';
import 'package:sonarpad_mobile_starter/models/radio_station.dart';
import 'package:sonarpad_mobile_starter/screens/radio_screen.dart';
import 'package:sonarpad_mobile_starter/media_build.dart';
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
      for (final (name, screen) in [
        ('recent', RecentRadiosScreen(recordingFeatureUnlocked: unlocked)),
        ('favorites', FavoriteRadiosScreen(recordingFeatureUnlocked: unlocked)),
      ]) {
        testWidgets(
          '$name radio actions for $language, unlocked=$unlocked',
          (tester) async {
            SharedPreferences.setMockInitialValues({
              'sonarpad_radio_recent': [jsonEncode(station.toJson())],
              'sonarpad_radio_favorites': [jsonEncode(station.toJson())],
            });
            await tester.pumpWidget(app(language, screen));
            await tester.pumpAndSettle();
            final count = mediaEnabled && language == 'it' && unlocked ? 1 : 0;
            final l10n = AppLocalizations.of(
              tester.element(find.byType(screen.runtimeType)),
            );
            final commands = {
              'play_record': l10n.playAndRecord,
              'schedule_recording': l10n.radioScheduleDialogTitle,
            };
            if (useSharedAccessibleViewModel) {
              final list = tester.widget<UniversalAccessibleList>(
                find.byType(UniversalAccessibleList),
              );
              final row = list.sections
                  .expand((s) => s.rows)
                  .singleWhere((r) => r.id == station.streamUrl);
              for (final entry in commands.entries) {
                final labels = List.filled(count, entry.value);
                expect(
                  row.actions
                      .where((a) => a.id == entry.key)
                      .map((a) => a.label),
                  labels,
                );
                expect(
                  row.visualActions
                      .where((a) => a.id == entry.key)
                      .map((a) => a.label),
                  labels,
                );
              }
            } else {
              final node = tester.getSemantics(
                find.byKey(
                  const ValueKey(
                    'radio_tile_semantics_https://example.org/radio',
                  ),
                ),
              );
              final ids =
                  node.getSemanticsData().customSemanticsActionIds ?? [];
              final labels = ids.map(
                (id) => CustomSemanticsAction.getAction(id)?.label,
              );
              for (final title in commands.values) {
                expect(find.byTooltip(title), findsNWidgets(count));
                expect(find.bySemanticsLabel(title), findsNothing);
                expect(
                  labels.where((label) => label == title),
                  hasLength(count),
                );
              }
            }
          },
          variant: const TargetPlatformVariant({
            TargetPlatform.android,
            TargetPlatform.windows,
          }),
        );
      }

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
        final allowed = mediaEnabled && language == 'it' && unlocked;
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
