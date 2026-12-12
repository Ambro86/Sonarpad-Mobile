import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

import '../services/la7_episode_script.dart';
import '../l10n/app_localizations.dart';
import '../utils/app_logger.dart';
import '../widgets/universal_accessible_view.dart';

bool isLa7Page(Uri? uri) =>
    uri != null &&
    uri.scheme == 'https' &&
    uri.userInfo.isEmpty &&
    uri.port == 443 &&
    const {
      'la7.it',
      'www.la7.it',
      'la7play.it',
      'www.la7play.it',
    }.contains(uri.host);

class La7EpisodeBrowserScreen extends StatefulWidget {
  const La7EpisodeBrowserScreen({super.key, required this.page});

  final Uri page;

  @override
  State<La7EpisodeBrowserScreen> createState() =>
      _La7EpisodeBrowserScreenState();
}

class _La7EpisodeBrowserScreenState extends State<La7EpisodeBrowserScreen> {
  WebViewController? _controller;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _open();
  }

  Future<void> _open() async {
    try {
      final params = WebViewPlatform.instance is WebKitWebViewPlatform
          ? WebKitWebViewControllerCreationParams(
              allowsInlineMediaPlayback: true,
              mediaTypesRequiringUserAction: const {},
            )
          : const PlatformWebViewControllerCreationParams();
      final controller = WebViewController.fromPlatformCreationParams(
        params,
        onPermissionRequest: (request) {
          if (request.types.length == 1 &&
              request.types.contains(
                AndroidWebViewPermissionResourceType.protectedMediaId,
              )) {
            request.grant();
          } else {
            request.deny();
          }
        },
      );
      await controller.setJavaScriptMode(JavaScriptMode.unrestricted);
      final platform = controller.platform;
      if (platform is AndroidWebViewController) {
        await platform.setMediaPlaybackRequiresUserGesture(false);
      }
      final script = la7EpisodeScript(widget.page);
      await controller.setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) =>
              !request.isMainFrame || isLa7Page(Uri.tryParse(request.url))
              ? NavigationDecision.navigate
              : NavigationDecision.prevent,
          onPageFinished: (url) async {
            final uri = Uri.tryParse(url);
            if (!mounted ||
                !isLa7Page(uri) ||
                uri!.host != widget.page.host ||
                uri.path != widget.page.path) {
              return;
            }
            try {
              await controller.runJavaScript(script);
            } catch (error) {
              await AppLogger.log(
                'LA7 Play: avvio automatico non riuscito ($error)',
              );
            }
          },
          onWebResourceError: (error) {
            if (mounted && error.isForMainFrame == true) {
              setState(() => _failed = true);
            }
          },
          onPageStarted: (_) {
            if (mounted && _failed) setState(() => _failed = false);
          },
        ),
      );
      if (!mounted) return;
      setState(() => _controller = controller);
      await controller.loadRequest(widget.page);
    } catch (error) {
      if (mounted) setState(() => _failed = true);
      await AppLogger.log(
        'LA7 Play: apertura del browser interno fallita ($error)',
      );
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: SonarpadAppBar(title: Text(AppLocalizations.of(context).homeLa7Play)),
    body: _failed
        ? Center(child: Text(AppLocalizations.of(context).technicalErrorGeneric))
        : _controller == null
        ? const Center(child: CircularProgressIndicator())
        : SafeArea(child: WebViewWidget(controller: _controller!)),
  );
}
