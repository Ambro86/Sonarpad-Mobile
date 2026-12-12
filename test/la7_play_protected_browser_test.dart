import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sonarpad_mobile_starter/screens/la7_play_screen.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart' show WebViewWidget;
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';
import 'package:sonarpad_mobile_starter/widgets/universal_accessible_view.dart';
import 'travel_browser_test.dart' show BrowserDelegate;
import 'travel_screen_test.dart' show app;

class _Delegate extends BrowserDelegate {
  _Delegate(super.params);
  late PageEventCallback finished;
  late HttpResponseErrorCallback httpError;

  @override
  Future<void> setOnHttpError(HttpResponseErrorCallback callback) async =>
      httpError = callback;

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
  testWidgets('only confirmation opens and starts the selected LA7 episode', (
    tester,
  ) async {
    final platform = _Platform();
    WebViewPlatform.instance = platform;
    final page = Uri.parse('https://www.la7play.it/programma/puntate/episodio');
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
    controller.delegate.httpError(
      HttpResponseError(
        response: WebResourceResponse(uri: page, statusCode: 503),
      ),
    );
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
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  for (final result in ['opened', 'unavailable', 'exception', 'invalid']) {
    testWidgets('iOS opens protected episodes directly in Safari ($result)', (
      tester,
    ) async {
      final platform = _Platform();
      WebViewPlatform.instance = platform;
      final page = Uri.parse(
        result == 'invalid'
            ? 'https://www.la7play.it.example.org/puntate/episodio'
            : 'https://www.la7play.it/p2-lombra-sulle-stragi/puntate/st-1-episodio-2-401319',
      );
      final launches = <(Uri, LaunchMode)>[];
      await tester.pumpWidget(
        app(
          Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => openProtectedLa7Episode(
                  context,
                  page,
                  opener: (url, mode) async {
                    launches.add((url, mode));
                    if (result == 'exception') throw StateError('Safari');
                    return result == 'opened';
                  },
                ),
                child: const Text('Puntata'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Puntata'));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsNothing);
      expect(find.byType(WebViewWidget), findsNothing);
      expect(platform.controller, isNull);
      if (result == 'invalid') {
        expect(launches, isEmpty);
      } else {
        expect(launches, [(page, LaunchMode.inAppBrowserView)]);
      }
      expect(
        find.byType(SnackBar),
        result == 'opened' ? findsNothing : findsOneWidget,
      );
      expect(find.text('Puntata'), findsOneWidget);
    }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
  }
}
