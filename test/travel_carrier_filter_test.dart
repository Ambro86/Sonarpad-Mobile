import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:sonarpad_mobile_starter/screens/travel_screen.dart';
import 'package:sonarpad_mobile_starter/services/travel_service.dart';

import 'travel_screen_test.dart' as helpers;

class _Service extends helpers.FakeTravel {
  _Service(this.carriers);
  final List<String> carriers;
  final pages = <int>[];
  final legs = <String?>[];
  Completer<void>? wait;

  @override
  Future<Map<String, dynamic>> results({int page = 1, String? outbound}) async {
    pages.add(page);
    legs.add(outbound);
    if (page > 1) await wait?.future;
    return {
      'status': 'complete',
      'count': carriers.length,
      'has_next': page * 10 < carriers.length,
      'items': [
        for (var i = (page - 1) * 10; i < carriers.length && i < page * 10; i++)
          {
            'choice_id': 'id-$i',
            'carrierCode': carriers[i],
            'departureTime': '2026-12-23T${i.isEven ? '08' : '19'}:30:00+01:00',
          },
      ],
    };
  }
}

Future<void> _tap(WidgetTester tester, String id) async {
  final row = helpers.row(tester, id);
  expect(row.enabled, isTrue);
  row.onActivate!();
  await tester.pumpAndSettle();
}

List<String> _journeys(WidgetTester tester) => helpers
    .rows(tester)
    .where((row) => row.id.startsWith('journey-'))
    .map((row) => row.id)
    .toList();

void main() {
  for (final (mode, first, second, last) in [
    ('train', 'Regionale', 'Italo', 'Frecciarossa'),
    ('bus', 'FlixBus', 'Itabus', 'Marino Autolinee'),
    ('flight', 'easyJet', 'Ryanair', 'Wizz Air Malta'),
  ]) {
    testWidgets('$mode filters all pages and combines with departure time', (
      tester,
    ) async {
      final service = _Service([...List.filled(10, first), second, last]);
      await tester.pumpWidget(
        helpers.app(
          TravelResultsScreen(
            service: service,
            query: TravelQuery(mode: mode),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(service.pages, [1]);
      final rows = helpers.rows(tester);
      expect(
        rows.indexWhere((r) => r.id == 'filter-carriers'),
        lessThan(rows.indexWhere((r) => r.id.startsWith('journey-'))),
      );
      await _tap(tester, 'filter-carriers');
      expect(
        helpers
            .rows(tester)
            .where((r) => r.kind == 'toggle')
            .map((r) => r.title),
        [first, second, last],
      );
      for (final carrier in [second, last]) {
        helpers.row(tester, 'carrier-$carrier').onValueChanged!(true);
        await tester.pump();
      }
      await _tap(tester, 'apply-carriers');
      expect(_journeys(tester), ['journey-id-10', 'journey-id-11']);
      expect(helpers.row(tester, 'page').title, contains('2 risultati'));
      helpers.row(tester, 'departure-time').onValueChanged!(1.0);
      await tester.pumpAndSettle();
      expect(_journeys(tester), ['journey-id-10']);
      await _tap(tester, 'filter-carriers');
      expect(helpers.row(tester, 'carrier-$second').toggleValue, isTrue);
      helpers.row(tester, 'carrier-$second').onValueChanged!(false);
      await tester.pump();
      tester.semantics.tap(find.semantics.byLabel('Indietro'));
      await tester.pumpAndSettle();
      expect(_journeys(tester), ['journey-id-10']);
      await _tap(tester, 'filter-carriers');
      await _tap(tester, 'all-carriers');
      expect(_journeys(tester), hasLength(6));
      await _tap(tester, 'show-all-day');
      expect(_journeys(tester), hasLength(10));
      await _tap(tester, 'next');
      expect(_journeys(tester), ['journey-id-10', 'journey-id-11']);
      expect(service.pages, [1, 2]);
      expect(service.searches, 0);
    });
  }

  testWidgets('filter from page two preserves the selected outbound', (
    tester,
  ) async {
    final service = _Service([...List.filled(10, 'Italo'), 'Regionale']);
    await tester.pumpWidget(
      helpers.app(
        TravelResultsScreen(
          service: service,
          query: TravelQuery(),
          outbound: const {'choice_id': 'out'},
        ),
      ),
    );
    await tester.pumpAndSettle();
    await _tap(tester, 'next');
    await _tap(tester, 'filter-carriers');
    helpers.row(tester, 'carrier-Italo').onValueChanged!(true);
    await tester.pump();
    await _tap(tester, 'apply-carriers');
    expect(_journeys(tester), hasLength(10));
    expect(service.legs, everyElement('out'));
    expect(service.pages, [1, 2, 1]);
  });

  testWidgets('first switches work while later pages are loading', (
    tester,
  ) async {
    final service = _Service([...List.filled(10, 'Italo'), 'Regionale'])
      ..wait = Completer<void>();
    await tester.pumpWidget(
      helpers.app(TravelResultsScreen(service: service, query: TravelQuery())),
    );
    await tester.pumpAndSettle();
    await _tap(tester, 'filter-carriers');
    expect(helpers.row(tester, 'apply-carriers').enabled, isFalse);
    helpers.row(tester, 'carrier-Italo').onValueChanged!(true);
    await tester.pump();
    service.wait!.complete();
    await tester.pumpAndSettle();
    expect(helpers.row(tester, 'carrier-Italo').toggleValue, isTrue);
    expect(helpers.row(tester, 'carrier-Regionale').toggleValue, isFalse);
    await _tap(tester, 'apply-carriers');
    expect(_journeys(tester), hasLength(10));
  });

  testWidgets('single page supports empty combinations and resetting', (
    tester,
  ) async {
    final service = _Service(['ITA', 'Luxair']);
    await tester.pumpWidget(
      helpers.app(
        TravelResultsScreen(
          service: service,
          query: TravelQuery(mode: 'flight'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await _tap(tester, 'filter-carriers');
    helpers.row(tester, 'carrier-Luxair').onValueChanged!(true);
    await tester.pump();
    await _tap(tester, 'apply-carriers');
    helpers.row(tester, 'departure-time').onValueChanged!(1.0);
    await tester.pumpAndSettle();
    expect(helpers.row(tester, 'empty').title, 'Nessun risultato');
    await _tap(tester, 'filter-carriers');
    await _tap(tester, 'all-carriers');
    expect(_journeys(tester), ['journey-id-0']);
    expect(service.pages, [1]);
  });

  testWidgets('Back stops collecting pages and leaves results unchanged', (
    tester,
  ) async {
    final service = _Service([...List.filled(20, 'Italo'), 'Regionale'])
      ..wait = Completer<void>();
    await tester.pumpWidget(
      helpers.app(TravelResultsScreen(service: service, query: TravelQuery())),
    );
    await tester.pumpAndSettle();
    await _tap(tester, 'filter-carriers');
    helpers.row(tester, 'carrier-Italo').onValueChanged!(true);
    await tester.pump();
    tester.semantics.tap(find.semantics.byLabel('Indietro'));
    await tester.pumpAndSettle();
    service.wait!.complete();
    await tester.pumpAndSettle();
    expect(service.pages, [1, 2]);
    expect(helpers.row(tester, 'filter-carriers').subtitle, isNull);
    expect(_journeys(tester), hasLength(10));
  });

  testWidgets('refresh retains filter and allows clearing a missing carrier', (
    tester,
  ) async {
    final service = _Service(['FlixBus', 'Itabus']);
    await tester.pumpWidget(
      helpers.app(
        TravelResultsScreen(
          service: service,
          query: TravelQuery(mode: 'bus'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await _tap(tester, 'filter-carriers');
    helpers.row(tester, 'carrier-Itabus').onValueChanged!(true);
    await tester.pump();
    await _tap(tester, 'apply-carriers');
    expect(_journeys(tester), ['journey-id-1']);
    service.carriers.removeLast();
    await _tap(tester, 'refresh');
    expect(helpers.row(tester, 'empty').title, 'Nessun risultato');
    await _tap(tester, 'filter-carriers');
    await _tap(tester, 'all-carriers');
    expect(_journeys(tester), ['journey-id-0']);
    expect(service.pages, [1, 1]);
  });
}
