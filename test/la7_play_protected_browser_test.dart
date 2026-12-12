import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sonarpad_mobile_starter/screens/la7_play_screen.dart';
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';
import 'package:sonarpad_mobile_starter/widgets/universal_accessible_view.dart';
import 'travel_browser_test.dart' show BrowserDelegate;
import 'travel_screen_test.dart' show app;

class _Delegate extends BrowserDelegate {
  _Delegate(super.params);
  late PageEventCallback finished;

  @override
  Future<void> setOnPageFinished(PageEventCallback callback) async =>
      finished = callback;
}

class _Controller extends PlatformWebViewController {
  _Controller(super.params) : super.implementation();
  final loads = <Uri>[], scripts = <String>[];
  late _Delegate delegate;

  @override
  Future<void> loadRequest(LoadRequestParams params) async =>
      loads.add(params.uri);
  @override
  Future<void> runJavaScript(String script) async => scripts.add(script);
  @override
  Future<void> setPlatformNavigationDelegate(
    PlatformNavigationDelegate handler,
  ) async => delegate = handler as _Delegate;
  @override
  Future<void> setJavaScriptMode(JavaScriptMode mode) async {}
  @override
  Future<void> setOnPlatformPermissionRequest(
    void Function(PlatformWebViewPermissionRequest) callback,
  ) async {}
}

class _Browser extends PlatformWebViewWidget {
  _Browser(super.params) : super.implementation();
  @override
  Widget build(BuildContext context) => const SizedBox();
}

class _Platform extends WebViewPlatform {
  _Controller? controller;
  @override
  PlatformWebViewController createPlatformWebViewController(
    PlatformWebViewControllerCreationParams params,
  ) => controller = _Controller(params);
  @override
  PlatformNavigationDelegate createPlatformNavigationDelegate(
    PlatformNavigationDelegateCreationParams params,
  ) => _Delegate(params);
  @override
  PlatformWebViewWidget createPlatformWebViewWidget(
    PlatformWebViewWidgetCreationParams params,
  ) => _Browser(params);
}

void main() {
  testWidgets(
    'only confirmation opens and starts the selected LA7 episode',
    (tester) async {
      final platform = _Platform();
      WebViewPlatform.instance = platform;
      final page = Uri.parse(
        'https://www.la7play.it/programma/puntate/episodio',
      );
      await tester.pumpWidget(
        app(
          Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => openProtectedLa7Episode(context, page),
                child: const Text('Puntata'),
              ),
            ),
          ),
        ),
      );
      Future<void> tap(String text) async {
        await tester.tap(find.text(text));
        await tester.pumpAndSettle();
      }

      await tap('Puntata');
      expect(find.textContaining('Continua senza accettare'), findsOneWidget);
      await tap('No');
      expect(platform.controller, isNull);
      await tap('Puntata');
      await tap('Si');
      final controller = platform.controller!;
      expect(controller.loads, [page]);
      controller.delegate.finished('https://www.la7.it/session-handoff.html');
      controller.delegate.finished('https://www.la7play.it/un-altra-puntata');
      expect(controller.scripts, isEmpty);
      controller.delegate.finished(page.toString());
      controller.delegate.finished(page.toString());
      expect(controller.scripts.length, 2);
      expect(controller.scripts.first, contains('#btn_donotaccept'));
      await tester.tap(find.byType(SonarpadBackButton));
      await tester.pumpAndSettle();
      expect(find.text('Puntata'), findsOneWidget);
    },
    variant: TargetPlatformVariant({
      TargetPlatform.android,
      TargetPlatform.iOS,
    }),
  );
}
