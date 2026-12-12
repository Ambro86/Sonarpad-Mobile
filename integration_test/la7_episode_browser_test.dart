import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'package:sonarpad_mobile_starter/screens/la7_play_screen.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'package:sonarpad_mobile_starter/widgets/universal_accessible_view.dart'
    show isIosPlatform;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('LA7 episode opens in Safari on iOS or plays in the WebView', (
    tester,
  ) async {
    final page = Uri.parse(
      'https://www.la7play.it/p2-lombra-sulle-stragi/puntate/st-1-episodio-2-401319',
    );
    late Future<void> opening;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () {
                opening = openProtectedLa7Episode(context, page);
              },
              child: const Text('Puntata'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Puntata'));
    await tester.pumpAndSettle();
    if (isIosPlatform) {
      expect(find.byType(AlertDialog), findsNothing);
      expect(find.byType(WebViewWidget), findsNothing);
      // Safari exposes its initial load result, not the player state.
      await opening.timeout(const Duration(seconds: 45));
      await tester.pump();
      expect(find.byType(SnackBar), findsNothing);
      return;
    }
    await tester.tap(find.text('Si'));
    WebViewWidget? browser;
    for (var i = 0; i < 50 && browser == null; i++) {
      await tester.pump(const Duration(milliseconds: 100));
      browser = tester
          .widgetList<WebViewWidget>(find.byType(WebViewWidget))
          .firstOrNull;
    }
    expect(browser, isNotNull);
    final controller = browser!.platform.params.controller;
    final limit = DateTime.now().add(const Duration(seconds: 90));
    double? first;
    dynamic last;
    while (DateTime.now().isBefore(limit)) {
      await Future<void>.delayed(const Duration(seconds: 1));
      // Observe only. The production browser handles both the banner and Play.
      final raw = await controller.runJavaScriptReturningResult("""
        JSON.stringify((() => {
          const v = document.querySelector('main video');
          return [v?.currentTime, v?.duration, v?.paused, v?.muted, v?.volume, v?.error?.code,
            !!document.querySelector('#btn_donotaccept')?.offsetWidth,
            document.querySelector('main button[aria-label]')?.getAttribute('aria-label')];
        })())
      """);
      last = jsonDecode(raw.toString());
      if (last is String) last = jsonDecode(last);
      if (last[0] is num &&
          last[1] is num &&
          last[1] > 5000 &&
          last[1] < 6000 &&
          last[2] == false &&
          last[3] == false &&
          last[4] > 0 &&
          last[6] == false) {
        final time = (last[0] as num).toDouble();
        first ??= time;
        if (time - first >= 12) {
          debugPrint(
            'LA7 full episode played for ${time - first} seconds with audio enabled.',
          );
          await controller.runJavaScript(
            "document.querySelector('main video').pause()",
          );
          await Future<void>.delayed(const Duration(seconds: 2));
          expect(
            (await controller.runJavaScriptReturningResult(
              "document.querySelector('main video').paused",
            )).toString(),
            'true',
          );
          return;
        }
      } else {
        first = null;
      }
    }
    fail(
      'The official episode did not play continuously; last player state: $last',
    );
  }, timeout: const Timeout(Duration(minutes: 3)));
}
