import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'package:sonarpad_mobile_starter/screens/italiaonline_screen.dart';
import 'package:sonarpad_mobile_starter/screens/route_screen.dart';
import 'package:sonarpad_mobile_starter/widgets/universal_accessible_view.dart';
import 'package:sonarpad_mobile_starter/services/italiaonline_service.dart';
import 'package:sonarpad_mobile_starter/services/route_service.dart';
import 'package:sonarpad_mobile_starter/utils/route_country_options.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

const countries = {
  'mx': 'MEX',
  'ar': 'ARG',
  'bo': 'BOL',
  'cl': 'CHL',
  'co': 'COL',
  'cr': 'CRI',
  'cu': 'CUB',
  'ec': 'ECU',
  'sv': 'SLV',
  'gt': 'GTM',
  'ht': 'HTI',
  'hn': 'HND',
  'ni': 'NIC',
  'pa': 'PAN',
  'py': 'PRY',
  'pe': 'PER',
  'pr': 'PRI',
  'do': 'DOM',
  'uy': 'URY',
  've': 'VEN',
};

void main() {
  testWidgets('Spanish places and routes remember México by code', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    UniversalAccessibleList model() => tester.widget<UniversalAccessibleList>(
      find.byType(UniversalAccessibleList).first,
    );
    AccessibleListRow country() => model().sections
        .expand((s) => s.rows)
        .singleWhere((r) => r.id == 'country');
    for (final home in const [ItaliaOnlineScreen(), RouteScreen()]) {
      for (final locale in const [Locale('es'), Locale('it')]) {
        await tester.pumpWidget(
          MaterialApp(
            key: UniqueKey(),
            locale: locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: home,
          ),
        );
        await tester.pumpAndSettle();
        if (locale.languageCode == 'es') {
          expect(
            country().options.singleWhere((o) => o.value == 'mx').label,
            'México',
          );
          await model().onEvent!(
            const AccessibleListEvent(
              type: 'picker',
              id: 'country',
              value: 'mx',
            ),
          );
          await tester.pumpAndSettle();
          expect(country().valueLabel, 'México');
        } else {
          expect(country().valueLabel, 'Messico');
        }
        expect(country().value, 'mx');
      }
    }
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  test('localized place and route choices have no duplicate or raw codes', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final options = routeCountryOptions(lookupAppLocalizations(locale));
      final labels = {for (final o in options) o.value: o.label};
      expect(labels, hasLength(options.length));
      for (final code in countries.keys) {
        expect(labels[code], isNotEmpty, reason: '$locale $code');
        expect(
          labels[code]!.toLowerCase(),
          isNot(code),
          reason: '$locale $code',
        );
      }
      const mexico = {
        'it': 'Messico',
        'cs': 'Mexiko',
        'de': 'Mexiko',
        'en': 'Mexico',
        'es': 'México',
        'fr': 'Mexique',
        'nl': 'Mexico',
        'pl': 'Meksyk',
        'pt': 'México',
        'ro': 'Mexic',
        'tr': 'Meksika',
        'uk': 'Мексика',
        'zh': '墨西哥',
      };
      expect(labels['mx'], mexico[locale.languageCode]);
    }
  });

  test('every new country has a usable local departure zone', () {
    tz_data.initializeTimeZones();
    for (final code in countries.keys) {
      final zone = defaultRouteTimeZone(code);
      expect(zone, startsWith('America/'));
      expect(tz.getLocation(zone).name, zone);
    }
    expect(defaultRouteTimeZone('MX'), 'America/Mexico_City');
  });

  test(
    'places and both address providers receive the selected country',
    () async {
      for (final entry in countries.entries) {
        final requests = <http.Request>[];
        final client = MockClient((req) async {
          requests.add(req);
          if (req.url.path.endsWith('luoghi.php')) {
            return http.Response('{"ok":true,"data":{"risultati":[]}}', 200);
          }
          if (req.method == 'POST') return http.Response('', 503);
          return http.Response('{"ok":true,"results":[]}', 200);
        });
        await ItaliaOnlineService(
          client: client,
          clientToken: 'test',
        ).searchActivities(
          SearchQuery(
            kind: DirectoryKind.pagineGialle,
            what: 'museo',
            country: entry.key,
            language: 'es',
          ),
        );
        await RouteService(
          client: client,
        ).geocode(query: 'museo', language: 'es', countryCode: entry.key);
        expect(requests.map((r) => r.url.path), [
          '/api/luoghi.php',
          '/api/percorsi.php',
          '/api/ors_geocode.php',
        ]);
        for (final req in requests.take(2)) {
          expect(jsonDecode(req.body)['paese'], entry.key);
          expect(jsonDecode(req.body)['lingua'], 'es');
        }
        expect(
          requests.last.url.queryParameters['boundary.country'],
          entry.value,
        );
      }
    },
  );
}
