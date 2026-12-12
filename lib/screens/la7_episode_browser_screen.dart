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
  // Only accept known events and numeric media state, never raw page data.
  static final _diagnostic = RegExp(
    r'^(script|decline|manual|autoplay|progress|timeout|slow|no-player|no-video|'
    r'loadstart|loadedmetadata|canplay|playing|pause|waiting|stalled|encrypted|'
    r'waitingforkey|error|ended|player-error|recovered|storage-error)'
    r'( ready=[0-4] network=[0-3] paused=[01] time=\d{1,7} error=[0-4])?$',
  );
  final _elapsed = Stopwatch()..start();
  int _diagnostics = 0;
  final _resourceErrors = <String>{};
  WebViewController? _controller;
  bool _failed = false;
  bool _retrying = false;

  void _log(String event) {
    AppLogger.log(
      'LA7 Play: webview +${_elapsed.elapsedMilliseconds}ms $event',
    );
  }

  String _pageKind(Uri? uri) {
    if (!isLa7Page(uri)) return 'other';
    if (uri!.host == widget.page.host && uri.path == widget.page.path) {
      return 'episode';
    }
    return uri.path.endsWith('/session-handoff.html') ? 'handoff' : 'la7';
  }

  void _resourceError(String event) {
    if (_resourceErrors.length < 20 && _resourceErrors.add(event)) _log(event);
  }

  @override
  void dispose() {
    _log('close retry=$_retrying failed=$_failed events=$_diagnostics');
    super.dispose();
  }

  void _retryInSafari(String reason) {
    if (!mounted || _retrying || ModalRoute.of(context)?.isCurrent != true) {
      return;
    }
    _retrying = true;
    _log('nuovo tentativo in Safari interno ($reason)');
    Navigator.of(context).pop(true);
  }

  @override
  void initState() {
    super.initState();
    _open();
  }

  Future<void> _open() async {
    try {
      _log(
        'open platform=${WebViewPlatform.instance.runtimeType} host=${widget.page.host}',
      );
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
            _log('protectedMediaId granted');
            request.grant();
          } else {
            _log('permission denied');
            request.deny();
          }
        },
      );
      await controller.setJavaScriptMode(JavaScriptMode.unrestricted);
      if (isIosPlatform) {
        await controller.addJavaScriptChannel(
          'SonarpadLa7Playback',
          onMessageReceived: (message) {
            if (!mounted || _retrying) return;
            const errors = {'player', 'media-2', 'media-3', 'media-4'};
            if (errors.contains(message.message)) {
              _retryInSafari(message.message);
            } else if (_diagnostics < 80 &&
                message.message.length <= 96 &&
                _diagnostic.hasMatch(message.message)) {
              _diagnostics++;
              _log('player ${message.message}');
            }
          },
        );
      }
      final platform = controller.platform;
      if (platform is AndroidWebViewController) {
        await platform.setMediaPlaybackRequiresUserGesture(false);
      }
      final script = la7EpisodeScript(widget.page);
      await controller.setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) {
            if (!request.isMainFrame) return NavigationDecision.navigate;
            final uri = Uri.tryParse(request.url);
            _log('navigation=${_pageKind(uri)} allowed=${isLa7Page(uri)}');
            return isLa7Page(uri)
                ? NavigationDecision.navigate
                : NavigationDecision.prevent;
          },
          onPageFinished: (url) async {
            if (!mounted || _retrying) return;
            final kind = _pageKind(Uri.tryParse(url));
            _log('page finished=$kind');
            if (kind != 'episode') return;
            try {
              await controller.runJavaScript(script);
              _log('script injected');
            } catch (error) {
              _log('script failed (${error.runtimeType})');
            }
          },
          onHttpError: (error) {
            final uri = error.request?.uri ?? error.response?.uri;
            _resourceError(
              'http=${error.response?.statusCode} target=${_pageKind(uri)}',
            );
          },
          onWebResourceError: (error) {
            _resourceError(
              'resource error=${error.errorCode} type=${error.errorType?.name} '
              'main=${error.isForMainFrame}',
            );
            if (mounted && error.isForMainFrame == true) {
              if (isIosPlatform && error.errorCode == -999) return;
              setState(() => _failed = true);
            }
          },
          onPageStarted: (url) {
            _log('page started=${_pageKind(Uri.tryParse(url))}');
            if (mounted && _failed) setState(() => _failed = false);
          },
        ),
      );
      if (!mounted) return;
      setState(() => _controller = controller);
      await controller.loadRequest(widget.page);
    } catch (error) {
      if (mounted) setState(() => _failed = true);
      _log('apertura del browser interno fallita (${error.runtimeType})');
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: SonarpadAppBar(
      title: Text(AppLocalizations.of(context).homeLa7Play),
      actions: [
        if (isIosPlatform)
          IconButton(
            tooltip: '${AppLocalizations.of(context).retry} (Safari)',
            onPressed: () => _retryInSafari('manual'),
            icon: const Icon(Icons.open_in_browser),
          ),
      ],
    ),
    body: _failed
        ? Center(
            child: Text(AppLocalizations.of(context).technicalErrorGeneric),
          )
        : _controller == null
        ? const Center(child: CircularProgressIndicator())
        : SafeArea(child: WebViewWidget(controller: _controller!)),
  );
}
