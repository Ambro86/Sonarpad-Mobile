import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'package:sonarpad_mobile_starter/screens/libra_cpu_result_dialog.dart';
import 'package:sonarpad_mobile_starter/services/app_settings_service.dart';

void main() {
  testWidgets('choose a timed reading setting and keep it when cancelling', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'sonarpad_libra_threads': 4});
    final settings = AppSettingsService();
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () async {
                final current = await settings.loadLibraThreads();
                if (!context.mounted) return;
                final chosen = await showLibraCpuResults(context, {
                  4: 10000,
                  6: 3125,
                }, current);
                if (chosen != null) await settings.saveLibraThreads(chosen);
              },
              child: const Text('Test'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Test'));
    await tester.pumpAndSettle();
    expect(find.text('4 thread, tempo medio 10,00 secondi'), findsOneWidget);
    final option = find.textContaining('6 thread, tempo medio 3,');
    await tester.tap(option);
    await tester.pumpAndSettle();
    await (await SharedPreferences.getInstance()).reload();
    expect(await AppSettingsService().loadLibraThreads(), 6);
    await tester.tap(find.text('Test'));
    await tester.pumpAndSettle();
    final selected = tester
        .widgetList<Semantics>(
          find.ancestor(of: option, matching: find.byType(Semantics)),
        )
        .any((node) => node.properties.selected == true);
    expect(selected, isTrue);
    await tester.tap(find.text('Annulla'));
    await tester.pumpAndSettle();
    expect(await settings.loadLibraThreads(), 6);
  });
}
