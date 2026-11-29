import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'package:sonarpad_mobile_starter/screens/audiodescription_recent_screen.dart';
import 'package:sonarpad_mobile_starter/screens/audiodescription_search_results_screen.dart';

void main() {
  testWidgets('Rai search exposes clear before submit while editing', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: AudiodescriptionRecentScreen(),
      ),
    );
    await tester.pumpAndSettle();

    final field = find.byType(TextField);
    final clear = find.byTooltip('Cancella ricerca');
    final submit = find.byTooltip('Cerca');
    expect(clear, findsNothing);
    expect(submit, findsOneWidget);
    await tester.enterText(field, 'film');
    await tester.pump();
    final nodes = tester.semantics.simulatedAccessibilityTraversal().toList();
    final fieldIndex = nodes.indexOf(tester.getSemantics(field));
    expect(fieldIndex, greaterThanOrEqualTo(0));
    expect(nodes[fieldIndex].label, contains('Cerca audiodescrizioni Rai'));
    expect(nodes[fieldIndex + 1], tester.getSemantics(clear));
    expect(nodes[fieldIndex + 2], tester.getSemantics(submit));

    await tester.tap(clear);
    await tester.pump();
    expect(tester.widget<TextField>(field).controller!.text, isEmpty);
    expect(clear, findsNothing);
    await tester.enterText(field, '  film  ');
    await tester.tap(submit);
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<AudiodescriptionSearchResultsScreen>(
            find.byType(AudiodescriptionSearchResultsScreen),
          )
          .query,
      'film',
    );
  });
}
