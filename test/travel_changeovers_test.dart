import 'package:flutter_test/flutter_test.dart';
import 'package:sonarpad_mobile_starter/screens/travel_screen.dart';
import 'package:sonarpad_mobile_starter/services/travel_service.dart';

import 'travel_screen_test.dart' as helpers;

class _Service extends helpers.FakeTravel {
  _Service(this.items);
  final List<Map<String, dynamic>> items;

  @override
  Future<Map<String, dynamic>> results({int page = 1, String? outbound}) async {
    return {
      'status': 'complete',
      'count': items.length,
      'has_next': false,
      'items': [
        for (final (i, item) in items.indexed)
          {...item, 'choice_id': 'test-$i'},
      ],
    };
  }
}

void main() {
  testWidgets('results and review announce changes in travel order', (
    tester,
  ) async {
    final service = _Service([
      {
        'stops': '2',
        'changeovers': [
          {'arrival': 'Roma Termini', 'departure': 'Roma Termini'},
          {'arrival': 'Salerno', 'departure': 'Salerno'},
        ],
      },
    ]);
    await tester.pumpWidget(
      helpers.app(TravelResultsScreen(service: service, query: TravelQuery())),
    );
    await tester.pumpAndSettle();
    const text = 'Cambi: 2. Cambio 1 a Roma Termini. Cambio 2 a Salerno';
    final row = helpers.row(tester, 'journey-test-0');
    expect(row.title, endsWith(text));
    row.onActivate!();
    await tester.pumpAndSettle();
    helpers.row(tester, 'offer-fare-1').onActivate!();
    await tester.pumpAndSettle();
    expect(helpers.row(tester, 'summary-0').title, endsWith(text));
    expect(service.bookings, 0);
  });

  testWidgets(
    'return names airports and transfers between different stations',
    (tester) async {
      final service = _Service([
        {
          'stops': 2,
          'changeovers': [
            {
              'arrival': 'Roma Fiumicino',
              'departure': 'Roma Fiumicino',
              'airport': true,
            },
            {
              'arrival': 'Milano Linate',
              'departure': 'Milano Linate',
              'airport': true,
            },
          ],
        },
        {
          'stops': 1,
          'changeovers': [
            {'arrival': 'Roma Termini', 'departure': 'Roma Tiburtina'},
          ],
        },
      ]);
      await tester.pumpWidget(
        helpers.app(
          TravelResultsScreen(
            service: service,
            query: TravelQuery(mode: 'flight'),
            outbound: const {'choice_id': 'out'},
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        helpers.row(tester, 'journey-test-0').title,
        endsWith('Cambi: 2. Scalo 1, Roma Fiumicino. Scalo 2, Milano Linate'),
      );
      expect(
        helpers.row(tester, 'journey-test-1').title,
        endsWith(
          'Cambio 1. Arrivo a Roma Termini, ripartenza da Roma Tiburtina',
        ),
      );
    },
  );

  testWidgets('direct, legacy and incomplete data keep the original count', (
    tester,
  ) async {
    final service = _Service([
      {'stops': 0, 'changeovers': []},
      {'stops': '1'},
      {
        'stops': 2,
        'changeovers': [
          {'arrival': 'Roma', 'departure': 'Roma'},
        ],
      },
      {
        'stops': 3,
        'changeovers': [null, {}, {}],
      },
    ]);
    await tester.pumpWidget(
      helpers.app(TravelResultsScreen(service: service, query: TravelQuery())),
    );
    await tester.pumpAndSettle();
    for (var i = 0; i < 4; i++) {
      expect(
        helpers.row(tester, 'journey-test-$i').title,
        endsWith('Cambi: $i'),
      );
    }
  });
}
