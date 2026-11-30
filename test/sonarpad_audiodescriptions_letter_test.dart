import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'package:sonarpad_mobile_starter/screens/sonarpad_audiodescriptions_screen.dart';
import 'package:sonarpad_mobile_starter/widgets/universal_accessible_view.dart';

void main() {
  testWidgets('choose an initial, see all pages, then return to the alphabet', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'tvSecretCode': 'test'});
    final offsets = <int>[];
    final client = MockClient((request) async {
      final body = jsonDecode(request.body) as Map;
      final recent = body['action'] == 'recent';
      final offset = body['offset'] as int;
      if (!recent) {
        expect(body['action'], 'title_prefix');
        expect(body['q'], 'P');
        offsets.add(offset);
      }
      return http.Response(
        jsonEncode({
          'ok': true,
          'total': recent ? 0 : 2,
          'items': [
            if (!recent)
              {
                'title': offset == 0 ? 'Prima' : 'Poi',
                'stream_url': 'https://example.test/stream',
                'download_url': 'https://example.test/download',
              },
          ],
        }),
        200,
      );
    });

    await http.runWithClient(() async {
      await tester.pumpWidget(
        const MaterialApp(
          locale: Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: SonarpadAudiodescriptionsScreen(),
        ),
      );
      await tester.pumpAndSettle();
      List<AccessibleListRow> rows() => tester
          .widget<UniversalAccessibleList>(find.byType(UniversalAccessibleList))
          .sections
          .expand((section) => section.rows)
          .toList();
      final home = rows();
      expect(
        home[home.indexWhere((r) => r.id == 'search') + 1].title,
        'Filtra per lettera',
      );
      home.firstWhere((r) => r.id == 'filter_by_letter').onActivate!();
      await tester.pumpAndSettle();
      expect(rows().map((r) => r.title).join(), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ');
      rows().firstWhere((r) => r.title == 'P').onActivate!();
      await tester.pumpAndSettle();
      expect(offsets, [0, 1]);
      expect(rows().map((r) => r.title), ['Prima', 'Poi']);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(rows().length, 26);
    }, () => client);
  });
}
