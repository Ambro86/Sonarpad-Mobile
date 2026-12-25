import '../media_build.dart';
import '../services/accessible_reading_tts.dart';
import '../tts/libra_text.dart';
import '../tts/libra_reading.dart';
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http;

import '../l10n/app_localizations.dart';
import '../models/news_article.dart';
import '../models/document_item.dart';
import '../models/podcast.dart';
import '../models/media_playback_speed.dart';
import '../services/app_settings_service.dart';
import '../services/audio_player_service.dart';
import '../services/news_service.dart';
import '../services/news_translation_service.dart';
import '../services/tgcom_video_service.dart';
import '../services/sonartube_service.dart';
import '../services/recording_feature_access.dart';
import '../services/document_library_service.dart';
import '../services/html_reader_service.dart';
import '../services/voice_dictionary_service.dart';
import '../tts/edge_tts_bridge.dart';
import '../tts/edge_tts_retry.dart';
import '../utils/app_logger.dart';
import '../utils/media_open_guard.dart';
import '../utils/status_message.dart';
import '../widgets/universal_accessible_view.dart';
import 'document_reader_screen.dart';
import 'podcast_episode_player_screen.dart';

class NewsWebViewScreen extends StatefulWidget {
  const NewsWebViewScreen({
    super.key,
    required this.article,
    required this.language,
    this.readSourceName,
    this.translateOnOpen = false,
  });

  final NewsArticle article;
  final NewsLanguage language;
  final String? readSourceName;
  final bool translateOnOpen;

  @override
  State<NewsWebViewScreen> createState() => _NewsWebViewScreenState();
}

class _NewsWebViewScreenState extends State<NewsWebViewScreen> {
  late final WebViewController _controller;
  final _audio = AudioPlayerService();
  final _settings = AppSettingsService();
  final _newsService = NewsService();
  final _tts = EdgeTtsBridge();
  late final _flutterTts = AccessibleReadingTts(audio: _audio);
  final _voiceDictionary = VoiceDictionaryService();
  late final _sonarTubeService = SonarTubeService();
  final _mediaOpenGuard = MediaOpenGuard();
  late final _tgcomVideoService = TgcomVideoService();
  TgcomVideo? _tgcomVideo;
  bool _onlineMediaUnlocked = false;

  Future<void> _loadOnlineMediaAccess() async {
    final unlocked = await RecordingFeatureAccess.isUnlocked();
    if (mounted && unlocked) setState(() => _onlineMediaUnlocked = true);
  }

  List<NewsArticleMediaLink> get _articleMediaLinks => [
    if (widget.article.allowInternalMediaLinks) ...widget.article.mediaLinks.where(
      (link) => mediaEnabled
          ? link.kind != NewsArticleMediaKind.youtube ||
              RecordingFeatureAccess.canAccessOnlineMedia(_onlineMediaUnlocked)
          : link.kind == NewsArticleMediaKind.pdf ||
              (videoStreamingEnabled &&
                  (link.kind == NewsArticleMediaKind.audio ||
                      link.kind == NewsArticleMediaKind.directVideo ||
                      link.kind == NewsArticleMediaKind.youtube)),
    ),
    if (videoStreamingEnabled && _tgcomVideo != null) NewsArticleMediaLink(
      kind: NewsArticleMediaKind.video, url: widget.article.link,
      label: AppLocalizations.of(context).sharedVideoOpen,
    ),
  ];

  bool _loading = true;
  String? _originalReaderTitle;
  String? _originalReaderText;
  NewsTranslation? _translation;
  bool _autoTranslationStarted = false;
  NewsTranslationService? _translationJob;
  double _translationProgress = 0;
  String? get _readerTitle => _translation?.title ?? _originalReaderTitle;
  set _readerTitle(String? value) => _originalReaderTitle = value;
  String? get _readerText => _translation?.text ?? _originalReaderText;
  set _readerText(String? value) => _originalReaderText = value;
  // Lunghezza del miglior testo già disponibile; la WebView può ancora
  // migliorarlo se resta sotto _httpShortThreshold.
  int _readerBestTextLength = 0;
  bool _readerPreparing = true;
  bool _speaking = false;
  bool _ttsPaused = false;
  int _readingToken = 0;
  StreamController<File>? _edgeFileController;
  String? _status;
  String? _resolvedArticleUrlForReader;
  String? _lastFinalReaderFetchUrl;
  String? _allowedMainArticleUrl;
  Future<void>? _initialReaderLoad;
  Future<void>? _finalReaderLoad;
  Future<NewsArticleContent?>? _tinyfishFallbackFuture;
  int _webViewPageGeneration = 0;
  final Map<String, int> _cookieConsentAttempts = {};
  bool _cookieConsentRunning = false;
  int? _activeVisibleExtractionGeneration;
  bool _pureWebViewRevealInProgress = false;
  // Quando tutti i reader testuali sono insufficienti, la WebView ripulita
  // deve avere priorità anche se in _readerText era rimasto un riassunto RSS.
  bool _pureWebViewMode = false;
  // Repubblica: se la pagina espone chiaramente un articolo riservato,
  // evitiamo di mostrare come fallback una WebView ferma sul paywall.
  bool _paywallDetected = false;

  // Soglia minima per accettare il testo HTTP come reader mode
  static const _httpMinLength = 150;
  // Soglia sotto la quale il WebView puo ancora sostituire il testo HTTP
  static const _httpShortThreshold = 600;
  static const _ignoredArticleQueryKeys = {
    'utm_source',
    'utm_medium',
    'utm_campaign',
    'utm_term',
    'utm_content',
    'fbclid',
    'gclid',
    'refresh_ce',
    'refresh_ce-cp',
    'output',
  };

  static const _ttsCommands = MethodChannel('sonarpad/tts_commands');
  static const _ttsEvents = EventChannel('sonarpad/tts_events');
  StreamSubscription? _ttsEventsSub;

  Future<void> _togglePlayPause() async {
    if (!_speaking) return;
    if (_ttsPaused) {
      if (mounted) setState(() => _ttsPaused = false);
      unawaited(_flutterTts.speak('').catchError((_) => null));
      await _audio.play();
    } else {
      if (mounted) setState(() => _ttsPaused = true);
      await _flutterTts.pause();
      await _audio.pause();
    }
  }

  void _cancelTranslation() {
    _translationJob?.close();
    setState(() => _translationJob = null);
    unawaited(AppLogger.log('News translation: cancelled'));
  }

  bool get _canTranslateArticle =>
      !_readerPreparing && !_pureWebViewMode && !_paywallDetected &&
      _originalReaderText?.isNotEmpty == true &&
      NewsTranslationService.normalizeLanguage(widget.language.code) !=
          Localizations.localeOf(context).languageCode;

  void _scheduleTranslationOnOpen() {
    if (!widget.translateOnOpen || _autoTranslationStarted ||
        !_canTranslateArticle) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _autoTranslationStarted || !_canTranslateArticle ||
          _translationJob != null || _translation != null) {
        return;
      }
      unawaited(_translateArticle());
    });
  }

  Future<void> _translateArticle() async {
    _autoTranslationStarted = true;
    if (_translationJob != null) return;
    if (_translation != null) {
      if (_speaking) await _stopReading();
      if (mounted) setState(() => _translation = null);
      return;
    }
    final text = _originalReaderText;
    if (text == null || text.trim().isEmpty) return;
    final title = _originalReaderTitle ?? widget.article.title;
    final target = Localizations.localeOf(context).toLanguageTag();
    final job = NewsTranslationService();
    setState(() {
      _translationJob = job;
      _translationProgress = 0;
    });
    final timer = Stopwatch()..start();
    unawaited(
      AppLogger.log(
        'News translation: start target=$target '
        'chars=${text.length} blocks=${NewsTranslationService.splitSentences(text).length}',
      ),
    );
    try {
      if (_speaking) await _stopReading();
      if (!mounted || _translationJob != job) return;
      final result = await job.translateArticle(
        title: title,
        text: text,
        targetLanguage: target,
        onProgress: (completed, total) {
          if (mounted && _translationJob == job) {
            setState(() => _translationProgress = completed / total);
          }
        },
      );
      if (!mounted || _translationJob != job) return;
      setState(() {
        _translation = result;
        _translationJob = null;
        _status = null;
      });
      final l10n = AppLocalizations.of(context);
      showStatusMessage(
        context,
        result.isPartial
            ? l10n.newsTranslationPartial
            : l10n.newsTranslationCompleted,
      );
      unawaited(
        AppLogger.log(
          'News translation: complete target=$target partial=${result.isPartial} '
          'chars=${result.text.length} elapsedMs=${timer.elapsedMilliseconds}',
        ),
      );
    } catch (error) {
      if (!mounted || _translationJob != job) return;
      setState(() => _translationJob = null);
      unawaited(
        AppLogger.log(
          'News translation: failed type=${error.runtimeType} '
          'elapsedMs=${timer.elapsedMilliseconds}',
        ),
      );
      showStatusMessage(
        context,
        AppLocalizations.of(context).newsTranslationFailed,
      );
    } finally {
      job.close();
    }
  }

  Future<void> _saveArticle() async {
    if (_readerText == null) return;
    try {
      final safeName = widget.article.title.replaceAll(
        RegExp(r'[<>:"/\\|?*]'),
        '_',
      );
      final titleSafe = '$safeName.txt';
      final service = DocumentLibraryService();
      await service.load();
      final content = '${_readerTitle ?? widget.article.title}\n\n$_readerText';
      final doc = await service.createTextDocument(
        name: titleSafe,
        content: content,
      );
      await service.add(doc);

      if (mounted) {
        await showDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            title: Text(AppLocalizations.of(context).articleSavedSuccess),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(AppLocalizations.of(context).ok),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      debugPrint('Error saving article: $e');
    }
  }

  Future<String> _shareableArticleUrl() async {
    // The current WebView can have navigated to a recommendation. Resolve the
    // selected Google article, never attach its title to that unrelated page.
    if (_isGoogleNewsUrl(widget.article.link)) {
      return _newsService.resolveArticleUrlForSharing(widget.article.link);
    }
    final candidates = <String?>[
      _resolvedArticleUrlForReader,
      _allowedMainArticleUrl,
      await _controller.currentUrl(),
    ];

    for (final candidate in candidates) {
      final value = candidate?.trim() ?? '';
      if (_isHttpArticleUrl(value) &&
          !_isGoogleNewsUrl(value) &&
          !_isGoogleConsentUrl(value)) {
        return value;
      }
    }

    final resolved = await _newsService.resolveArticleUrlForSharing(
      widget.article.link,
    );
    if (_isHttpArticleUrl(resolved) && !_isGoogleConsentUrl(resolved)) {
      return resolved;
    }
    return widget.article.link.trim();
  }

  Future<void> _shareArticle() async {
    try {
      final url = await _shareableArticleUrl();
      unawaited(
        AppLogger.log(
          'News share: title="${widget.article.title}" '
          'originalUrl=${widget.article.link} sharedUrl=$url',
        ),
      );
      await SharePlus.instance.share(
        ShareParams(
          text: '${widget.article.title}\n$url',
          subject: widget.article.title,
        ),
      );
    } catch (e) {
      debugPrint('Error sharing article: $e');
    }
  }

  Future<void> _shareArticleAsTxt() async {
    final readerText = _readerText?.trim();
    if (readerText == null || readerText.isEmpty) return;

    try {
      final url = await _shareableArticleUrl();
      final safeName =
          widget.article.title.replaceAll(RegExp(r'[<>:"/\\|?*]'), '_').trim();
      final baseName = safeName.isEmpty
          ? 'article'
          : safeName.substring(
              0,
              safeName.length > 120 ? 120 : safeName.length,
            );
      final fileName = '$baseName.txt';
      final tempDir = await getTemporaryDirectory();
      final file = File(
        '${tempDir.path}${Platform.pathSeparator}'
        'news_${DateTime.now().microsecondsSinceEpoch}_$fileName',
      );

      final buffer = StringBuffer()
        ..writeln(_readerTitle ?? widget.article.title)
        ..writeln();
      final source = widget.article.source.trim();
      if (source.isNotEmpty) {
        buffer
          ..writeln(source)
          ..writeln();
      }
      buffer
        ..writeln(readerText)
        ..writeln()
        ..writeln(url);

      await file.writeAsString(buffer.toString(), flush: true);
      unawaited(
        AppLogger.log(
          'News TXT share: title="${widget.article.title}" '
          'file=${file.path} sharedUrl=$url',
        ),
      );
      await SharePlus.instance.share(
        ShareParams(files: [XFile(file.path)], subject: widget.article.title),
      );
    } catch (e) {
      debugPrint('Error sharing article as TXT: $e');
    }
  }

  @override
  void initState() {
    super.initState();
    if (RecordingFeatureAccess.requiresOnlineMediaCode &&
        widget.article.allowInternalMediaLinks &&
        widget.article.mediaLinks.any((e) => e.kind == NewsArticleMediaKind.youtube)) {
      unawaited(_loadOnlineMediaAccess());
    }
    unawaited(
      AppLogger.log(
        'News: apertura articolo title="${widget.article.title}" '
        'url=${widget.article.link}',
      ),
    );
    unawaited(
      _newsService.addReadArticle(
        widget.language,
        widget.readSourceName ?? widget.article.source,
        widget.article,
      ),
    );
    if (_isHttpArticleUrl(widget.article.link) &&
        !_isGoogleNewsUrl(widget.article.link) &&
        !_isGoogleConsentUrl(widget.article.link)) {
      _allowedMainArticleUrl = widget.article.link;
    }
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (url) {
            _webViewPageGeneration += 1;
            unawaited(
              AppLogger.log('News WebView: caricamento avviato url=$url'),
            );
            if (mounted) {
              setState(() {
                _loading = true;
              });
            }
          },
          onPageFinished: (url) {
            final generation = _webViewPageGeneration;
            unawaited(
              AppLogger.log('News WebView: caricamento completato url=$url'),
            );
            if (mounted) setState(() => _loading = false);
            unawaited(_acceptCookieConsentIfPresent());
            final finalReaderLoad = _loadReaderArticleFromFinalUrl(url);
            _finalReaderLoad = finalReaderLoad;
            unawaited(
              finalReaderLoad.whenComplete(() {
                if (identical(_finalReaderLoad, finalReaderLoad)) {
                  _finalReaderLoad = null;
                }
              }),
            );
            unawaited(_neutralizeEmbeddedSiteMedia(url));
            unawaited(
              _loadVisibleReaderArticleFromWebView(
                pageUrl: url,
                generation: generation,
              ),
            );
          },
          onNavigationRequest: (NavigationRequest request) {
            if (_isRepubblicaPaywallNavigation(request.url)) {
              _markRepubblicaPaywallDetected(
                _allowedMainArticleUrl ?? widget.article.link,
                source: 'navigation',
              );
              unawaited(
                AppLogger.log(
                  'News WebView: navigazione paywall Repubblica bloccata '
                  'url=${request.url}',
                ),
              );
              return NavigationDecision.prevent;
            }
            if (_shouldBlockEmbeddedMediaNavigation(request.url)) {
              unawaited(
                AppLogger.log(
                  'News WebView: navigazione bloccata per contenuto media '
                  'url=${request.url}',
                ),
              );
              return NavigationDecision.prevent;
            }
            if (request.isMainFrame &&
                _shouldBlockUnexpectedArticleNavigation(request.url)) {
              unawaited(
                AppLogger.log(
                  'News WebView: navigazione articolo inattesa bloccata '
                  'url=${request.url} allowed=$_allowedMainArticleUrl',
                ),
              );
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
          onWebResourceError: (error) {
            unawaited(
              AppLogger.log(
                'News WebView: errore caricamento '
                'code=${error.errorCode} description="${error.description}"',
              ),
            );
            if (mounted) {
              setState(() {
                _loading = false;
              });
            }
          },
        ),
      );
    unawaited(_openSelectedArticle());

    _ttsEventsSub = _ttsEvents.receiveBroadcastStream().listen((event) {
      if (event == 'toggle' && mounted) {
        _togglePlayPause();
      }
    });
    _flutterTts.setPauseHandler(() {
      if (mounted && _speaking) setState(() => _ttsPaused = true);
    });
    _flutterTts.setContinueHandler(() {
      if (mounted && _speaking) setState(() => _ttsPaused = false);
    });
  }

  Future<void> _acceptCookieConsentIfPresent() async {
    if (!mounted || _cookieConsentRunning) return;
    _cookieConsentRunning = true;
    String key;
    try {
      final current = await _controller.currentUrl();
      if (!mounted || current == null) {
        _cookieConsentRunning = false;
        return;
      }
      final uri = Uri.parse(current);
      key = uri.replace(query: '', fragment: '').toString();
    } catch (_) {
      _cookieConsentRunning = false;
      return;
    }
    final used = _cookieConsentAttempts[key] ?? 0;
    if (used >= 2) {
      _cookieConsentRunning = false;
      return;
    }
    // Reserve attempts before awaiting JavaScript: page callbacks may overlap.
    _cookieConsentAttempts[key] = 2;
    Future<bool> run() async {
      final result = await _controller.runJavaScriptReturningResult(r'''
        (function () {
          var acceptTexts = [
            'accetta tutto',
            'accetta',
            'accetto',
            'acconsento',
            'consenti tutto',
            'consenti',
            'accept all',
            'accept',
            'agree',
            'i agree',
            'allow all',
            'allow',
            'accepter',
            "j'accepte",
            'tout accepter',
            'accepter tout',
            'autoriser',
            'autoriser tout',
            'aceptar',
            'aceptar todo',
            'acepto',
            'estoy de acuerdo',
            'permitir',
            'permitir todo'
          ];
          var rejectTexts = [
            'rifiuta',
            'gestisci',
            'opzioni',
            'reject',
            'decline',
            'manage',
            'preferences',
            'options',
            'refuser',
            'refuser tout',
            'gérer',
            'préférences',
            'parametres',
            'paramètres',
            'rechazar',
            'rechazar todo',
            'gestionar',
            'opciones'
          ];

          function normalizedText(element) {
            return ((element.innerText || element.textContent || element.value || element.getAttribute('aria-label') || '')
              .toLowerCase()
              .replace(/\s+/g, ' ')
              .trim());
          }

          function isVisible(element) {
            var style = window.getComputedStyle(element);
            var rect = element.getBoundingClientRect();
            return style.display !== 'none' &&
              style.visibility !== 'hidden' &&
              rect.width > 0 &&
              rect.height > 0;
          }

          function shouldClick(text) {
            if (!text) return false;
            for (var i = 0; i < rejectTexts.length; i++) {
              if (text.indexOf(rejectTexts[i]) !== -1) return false;
            }
            for (var j = 0; j < acceptTexts.length; j++) {
              if (text === acceptTexts[j]) return true;
            }
            return false;
          }

          var selectors = [
            'button',
            'input[type="button"]',
            'input[type="submit"]',
            '[role="button"]'
          ];
          var elements = document.querySelectorAll(selectors.join(','));
          for (var k = 0; k < elements.length; k++) {
            var element = elements[k];
            if (!isVisible(element)) continue;
            var text = normalizedText(element);
            if (!shouldClick(text)) continue;
            element.click();
            return true;
          }
          return false;
        })();
      ''');
      return result == true || result.toString() == 'true';
    }

    try {
      final firstClicked = await run();
      unawaited(
        AppLogger.log(
          'News cookie: primo tentativo consenso clicked=$firstClicked',
        ),
      );
      if (firstClicked) return;
      final generation = _webViewPageGeneration;
      await Future.delayed(const Duration(milliseconds: 900));
      if (!mounted || generation != _webViewPageGeneration) return;
      final secondClicked = await run();
      unawaited(
        AppLogger.log(
          'News cookie: secondo tentativo consenso clicked=$secondClicked',
        ),
      );
    } catch (e) {
      unawaited(AppLogger.log('News cookie: gestione consenso fallita: $e'));
    } finally {
      _cookieConsentRunning = false;
    }
  }

  Future<void> _neutralizeEmbeddedSiteMedia(String pageUrl) async {
    // Protezione mirata per la WebView dei siti di notizie: il lettore di
    // Sonarpad resta quello dell'app, mentre player audio/video del sito
    // vengono fermati o nascosti per non interferire con VoiceOver e iOS.
    for (final delay in const [0, 800, 2000, 4000]) {
      if (delay > 0) {
        await Future.delayed(Duration(milliseconds: delay));
        if (!mounted) return;
      }
      try {
        final encodedPageUrl = jsonEncode(pageUrl);
        await _controller.runJavaScript('''
          (function () {
            var pageUrl = $encodedPageUrl.toLowerCase();
            var isTorinoCronaca = pageUrl.indexOf('torinocronaca.it') !== -1;
            var removed = 0;

            function textOf(el) {
              return String(
                (el.innerText || el.textContent || el.value ||
                 el.getAttribute('aria-label') || el.getAttribute('title') || '')
              ).toLowerCase().replace(/\\s+/g, ' ').trim();
            }

            function attrText(el) {
              var values = [
                el.id || '',
                el.className || '',
                el.getAttribute('href') || '',
                el.getAttribute('src') || '',
                el.getAttribute('data-src') || '',
                el.getAttribute('data-url') || '',
                el.getAttribute('aria-label') || '',
                el.getAttribute('title') || ''
              ];
              return values.join(' ').toLowerCase();
            }

            function hide(el) {
              if (!el || !el.parentNode) return;
              try {
                if (typeof el.pause === 'function') el.pause();
                if (el.removeAttribute) {
                  el.removeAttribute('src');
                  el.removeAttribute('autoplay');
                  el.removeAttribute('controls');
                }
                if (typeof el.load === 'function') el.load();
              } catch (e) {}
              try {
                el.setAttribute('aria-hidden', 'true');
                el.style.display = 'none';
                el.remove();
                removed += 1;
              } catch (e) {}
            }

            var media = document.querySelectorAll('audio, video, source, track');
            for (var i = 0; i < media.length; i++) hide(media[i]);

            var embedded = document.querySelectorAll('iframe, embed, object');
            for (var j = 0; j < embedded.length; j++) {
              var blob = attrText(embedded[j]);
              if (blob.indexOf('player') !== -1 ||
                  blob.indexOf('audio') !== -1 ||
                  blob.indexOf('video') !== -1 ||
                  blob.indexOf('youtube') !== -1 ||
                  blob.indexOf('dailymotion') !== -1 ||
                  blob.indexOf('jwplayer') !== -1 ||
                  blob.indexOf('soundcloud') !== -1 ||
                  blob.indexOf('spotify') !== -1) {
                hide(embedded[j]);
              }
            }

            // Torino Cronaca inserisce un proprio pulsante "Ascolta l'articolo"
            // che apre un player del sito/iOS. Lo togliamo solo lì, senza toccare
            // i pulsanti Flutter di Sonarpad.
            if (isTorinoCronaca) {
              var candidates = document.querySelectorAll(
                'button, a, [role="button"], div, section, aside'
              );
              for (var k = 0; k < candidates.length; k++) {
                var el = candidates[k];
                var text = textOf(el);
                var attrs = attrText(el);
                var looksLikeListen =
                  text.indexOf('ascolta') !== -1 ||
                  text.indexOf('leggi articolo') !== -1 ||
                  text.indexOf("leggi l'articolo") !== -1 ||
                  attrs.indexOf('ascolta') !== -1 ||
                  attrs.indexOf('listen') !== -1 ||
                  attrs.indexOf('audio') !== -1 ||
                  attrs.indexOf('player') !== -1 ||
                  attrs.indexOf('podcast') !== -1;
                if (looksLikeListen) hide(el);
              }
            }

            return removed;
          })();
        ''');
      } catch (e) {
        unawaited(
          AppLogger.log('News WebView: rimozione contenuti media fallita: $e'),
        );
      }
    }
  }

  Future<void> _openArticleMediaLink(NewsArticleMediaLink link) async {
    if (!_isKnownArticleMediaLink(link.url)) {
      await AppLogger.log(
        'News media link: ignored untrusted link url=${link.url} '
        'allowed=${widget.article.allowInternalMediaLinks}',
      );
      return;
    }
    final key = 'news:${link.kind.name}:${link.url}';
    if (!_mediaOpenGuard.tryAcquire(key)) {
      await AppLogger.log(
        'MEDIA_OPEN_GUARD duplicate ignored source=news-article '
        'active=${_mediaOpenGuard.activeKey} requested=$key',
      );
      return;
    }

    try {
      await AppLogger.log(
        'News media link: open kind=${link.kind.name} label="${link.label}" '
        'url=${link.url}',
      );
      switch (link.kind) {
        case NewsArticleMediaKind.video:
          if (videoStreamingEnabled) await _openTgcomVideo();
          break;
        case NewsArticleMediaKind.directVideo:
        case NewsArticleMediaKind.audio:
          if (videoStreamingEnabled) await _openArticleStream(link);
          break;
        case NewsArticleMediaKind.pdf:
          await _openArticlePdf(link);
          break;
        case NewsArticleMediaKind.youtube:
          if (videoStreamingEnabled) await _openArticleYouTube(link);
          break;
      }
    } catch (e) {
      await AppLogger.log(
        'News media link: open failed kind=${link.kind.name} '
        'url=${link.url} error=$e',
      );
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        showStatusMessage(context, l10n.error(l10n.technicalErrorGeneric));
      }
    } finally {
      _mediaOpenGuard.release(key);
    }
  }

  Future<void> _openTgcomVideo() async {
    final video = _tgcomVideo;
    if (video == null) return;
    if (mediaEnabled && RecordingFeatureAccess.requiresOnlineMediaCode) {
      final unlocked = await RecordingFeatureAccess.isUnlocked();
      if (!mounted) return;
      if (!unlocked) {
        showStatusMessage(context, AppLocalizations.of(context).videoTypeUnavailable);
        return;
      }
    }
    await _stopReading();
    final episode = await _tgcomVideoService.resolve(video);
    if (!mounted) return;
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: '/news/media/video'),
        builder: (_) => PodcastEpisodePlayerScreen(
          episode: episode,
          isVideoSupported: true,
          startWithVideoThenRestorePreference: true,
          refreshEpisode: () => _tgcomVideoService.resolve(video),
        ),
      ),
    );
  }

  Future<void> _openArticleStream(NewsArticleMediaLink link) async {
    if (!mounted) return;
    final video = link.kind == NewsArticleMediaKind.directVideo;
    final episode = PodcastEpisode(
      id: video ? 'news-video:${link.url.hashCode}' : 'news-audio:${link.url.hashCode}',
      title: link.label,
      description: widget.article.title,
      audioUrl: link.url,
      videoUrl: video ? link.url : null,
    );
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        settings: video
            ? const RouteSettings(name: '/news/media/direct-video')
            : const RouteSettings(name: '/news/media/audio'),
        builder: (_) => PodcastEpisodePlayerScreen(
          episode: episode,
          isVideoSupported: video,
          startWithVideoThenRestorePreference: video,
        ),
      ),
    );
  }

  Future<void> _openArticlePdf(NewsArticleMediaLink link) async {
    final response = await http.get(
      Uri.parse(link.url),
      headers: const {
        'User-Agent': 'SonarpadMobile/0.4',
        'Accept': 'application/pdf,*/*;q=0.8',
      },
    ).timeout(const Duration(seconds: 30));
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw HttpException('PDF HTTP ${response.statusCode}');
    }
    if (response.bodyBytes.isEmpty) {
      throw const FormatException('PDF vuoto');
    }

    final uri = Uri.parse(link.url);
    var fileName = uri.pathSegments.isEmpty ? '' : uri.pathSegments.last;
    fileName = Uri.decodeComponent(
      fileName,
    ).replaceAll(RegExp(r'[<>:"/\\|?*]'), '_').trim();
    if (fileName.isEmpty) fileName = 'documento.pdf';
    if (!fileName.toLowerCase().endsWith('.pdf')) fileName = '$fileName.pdf';
    final tempDir = await getTemporaryDirectory();
    final file = File(
      '${tempDir.path}${Platform.pathSeparator}'
      'news_${DateTime.now().microsecondsSinceEpoch}_$fileName',
    );
    await file.writeAsBytes(response.bodyBytes, flush: true);

    final document = DocumentItem(
      id: 'news_pdf_${DateTime.now().microsecondsSinceEpoch}',
      name: fileName,
      path: file.path,
      extension: 'pdf',
      addedAt: DateTime.now(),
      isTemporary: true,
    );
    if (!mounted) return;
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: '/news/media/pdf'),
        builder: (_) => DocumentReaderScreen(document: document),
      ),
    );
  }

  Future<void> _openArticleYouTube(NewsArticleMediaLink link) async {
    Future<PodcastEpisode> resolveEpisode() async {
      final media = await _sonarTubeService.resolveUrl(
        link.url,
        fallbackTitle: link.label,
        fallbackChannel: widget.article.source,
      );
      return PodcastEpisode(
        id: 'sonartube:${_youtubeVideoId(link.url) ?? link.url.hashCode}',
        title: media.title,
        description: media.channel ?? widget.article.source,
        audioUrl: media.audioUrl,
        videoUrl: media.videoUrl,
        isLive: media.isLive,
      );
    }

    final episode = await resolveEpisode();
    if (!mounted) return;
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: '/news/media/sonartube'),
        builder: (_) => PodcastEpisodePlayerScreen(
          speedCategory: MediaPlaybackSpeedCategory.sonartube,
          episode: episode,
          isVideoSupported: true,
          startWithVideoThenRestorePreference: true,
          refreshEpisode: resolveEpisode,
        ),
      ),
    );
  }

  String? _youtubeVideoId(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null) return null;
    final host = uri.host.toLowerCase();
    String? candidate;
    if (host == 'youtu.be') {
      if (uri.pathSegments.isNotEmpty) candidate = uri.pathSegments.first;
    } else {
      candidate = uri.queryParameters['v'];
      if ((candidate == null || candidate.isEmpty) &&
          uri.pathSegments.length >= 2 &&
          const {'shorts', 'embed', 'live'}.contains(uri.pathSegments.first)) {
        candidate = uri.pathSegments[1];
      }
    }
    if (candidate != null &&
        RegExp(r'^[A-Za-z0-9_-]{11}$').hasMatch(candidate)) {
      return candidate;
    }
    return null;
  }

  NewsArticleMediaLink? _knownArticleMediaLink(String url) {
    for (final link in _articleMediaLinks) {
      if (_sameNormalizedUrl(link.url, url)) return link;
    }
    return null;
  }

  bool _isKnownArticleMediaLink(String url) =>
      _knownArticleMediaLink(url) != null;

  bool _shouldBlockEmbeddedMediaNavigation(String requestUrl) {
    final url = requestUrl.toLowerCase();
    if (url.contains('multiplayer.it')) return false;
    final mediaFragments = [
      'player',
      '/audio',
      'audio=',
      'listen',
      'ascolta',
      'podcast',
      'jwplayer',
      'soundcloud',
      'spotify',
      'youtube.com/embed',
      'dailymotion.com/embed',
      'mediaset.it/player',
    ];
    if (mediaFragments.any(url.contains)) return true;
    return RegExp(r'\.(mp3|m4a|aac|wav|ogg|m3u8|mpd)(\?|$)').hasMatch(url);
  }

  @override
  void dispose() {
    _tts.cancelGeminiSpeech();
    _translationJob?.close();
    if (videoStreamingEnabled) _tgcomVideoService.dispose();
    _readingToken += 1;
    final edgeController = _edgeFileController;
    _edgeFileController = null;
    if (edgeController != null && !edgeController.isClosed) {
      unawaited(edgeController.close());
    }
    if (Platform.isIOS) {
      _ttsCommands.invokeMethod('clearMagicTap').catchError((_) {});
    }
    _ttsEventsSub?.cancel();
    _audio.dispose();
    _flutterTts.stop();
    super.dispose();
  }

  Future<String> _voice() async {
    final configured = await _settings.loadTtsVoice(
      fallbackLanguageCode:
          widget.language == NewsLanguage.turkish ? 'tr-TR' : null,
    );
    if (configured.trim().isNotEmpty) return configured;
    if (widget.language == NewsLanguage.turkish) return 'tr-TR-EmelNeural';
    if (widget.language == NewsLanguage.dutch) return 'nl-NL-ColetteNeural';
    return 'it-IT-IsabellaNeural';
  }

  bool _isRepubblicaUrl(String url) {
    final uri = Uri.tryParse(url.trim());
    if (uri == null) return false;
    final host = uri.host.toLowerCase();
    return host == 'repubblica.it' || host.endsWith('.repubblica.it');
  }

  bool _isShortRepubblicaReaderText(String pageUrl, String text) =>
      _isRepubblicaUrl(pageUrl) &&
      text.trim().length >= _httpMinLength &&
      text.trim().length < _httpShortThreshold;

  bool _isRepubblicaPaywallNavigation(String url) {
    final uri = Uri.tryParse(url.trim());
    if (uri == null) return false;
    final host = uri.host.toLowerCase();
    return host == 'shop.repubblica.it' &&
        uri.path.toLowerCase().contains('repubblica_paywall');
  }

  void _markRepubblicaPaywallDetected(String pageUrl, {String? source}) {
    if (!mounted || _paywallDetected) return;
    setState(() {
      _paywallDetected = true;
      _pureWebViewMode = false;
      _readerTitle = null;
      _readerText = null;
      _readerBestTextLength = 0;
      _readerPreparing = false;
    });
    unawaited(
      AppLogger.log(
        'News reader UI: paywall Repubblica rilevato'
        '${source == null ? '' : ' source=$source'}; '
        'mostro avviso invece della WebView url=$pageUrl',
      ),
    );
  }

  bool _isGoogleNewsUrl(String url) {
    final uri = Uri.tryParse(url.trim());
    if (uri == null) return false;
    return uri.host.toLowerCase() == 'news.google.com';
  }

  bool _isGoogleConsentUrl(String url) {
    final uri = Uri.tryParse(url.trim());
    if (uri == null) return false;
    final host = uri.host.toLowerCase();
    return host == 'consent.google.com' || host.endsWith('.consent.google.com');
  }

  bool _isHttpArticleUrl(String url) {
    final uri = Uri.tryParse(url.trim());
    if (uri == null) return false;
    final scheme = uri.scheme.toLowerCase();
    return (scheme == 'http' || scheme == 'https') && uri.host.isNotEmpty;
  }

  bool _isSameArticleNavigation(String a, String b) {
    final au = Uri.tryParse(a.trim());
    final bu = Uri.tryParse(b.trim());
    if (au == null || bu == null) return _sameNormalizedUrl(a, b);
    if (au.host.toLowerCase() != bu.host.toLowerCase()) return false;
    final aPath = _normalizedArticlePath(au);
    final bPath = _normalizedArticlePath(bu);
    if (aPath != bPath) return false;
    final aQuery = _meaningfulArticleQuery(au);
    final bQuery = _meaningfulArticleQuery(bu);
    return aQuery == bQuery || aQuery.isEmpty || bQuery.isEmpty;
  }

  String _normalizedArticlePath(Uri uri) {
    var path = uri.path.trim();
    if (path.length > 1 && path.endsWith('/')) {
      path = path.substring(0, path.length - 1);
    }
    return path;
  }

  String _meaningfulArticleQuery(Uri uri) {
    final entries = uri.queryParameters.entries
        .where((entry) => !_ignoredArticleQueryKeys.contains(entry.key))
        .toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    return entries.map((entry) => '${entry.key}=${entry.value}').join('&');
  }

  Future<void> _openSelectedArticle() async {
    var url = widget.article.link;
    if (_isGoogleNewsUrl(url)) {
      url = await _newsService.resolveArticleUrlForSharing(url).timeout(
            const Duration(seconds: 12),
            onTimeout: () => widget.article.link,
          );
    }
    if (!mounted) return;
    if (_isHttpArticleUrl(url) &&
        !_isGoogleNewsUrl(url) &&
        !_isGoogleConsentUrl(url)) {
      _allowedMainArticleUrl = url;
      _resolvedArticleUrlForReader = url;
    }
    _initialReaderLoad = _loadReaderArticle();
    unawaited(_initialReaderLoad);
    await _controller.loadRequest(Uri.parse(url));
  }

  bool _shouldBlockUnexpectedArticleNavigation(String url) {
    if (!_isHttpArticleUrl(url) ||
        _isGoogleNewsUrl(url) ||
        _isGoogleConsentUrl(url)) {
      return false;
    }
    final allowed = _allowedMainArticleUrl;
    if (allowed == null || allowed.isEmpty) return false;
    return !_isSameArticleNavigation(url, allowed);
  }

  bool _sameNormalizedUrl(String a, String b) {
    final au = Uri.tryParse(a.trim());
    final bu = Uri.tryParse(b.trim());
    if (au == null || bu == null) return a.trim() == b.trim();
    return au.removeFragment().toString() == bu.removeFragment().toString();
  }

  NewsArticle _articleForReaderUrl(String url) {
    return NewsArticle(
      id: widget.article.id,
      title: widget.article.title,
      link: url,
      summary: widget.article.summary,
      source: widget.article.source,
      publishedAt: widget.article.publishedAt,
      mediaLinks: widget.article.mediaLinks,
      allowInternalMediaLinks: widget.article.allowInternalMediaLinks,
    );
  }

  Future<NewsArticleContent> _fetchReaderContent({String? url}) {
    final article = url == null ? widget.article : _articleForReaderUrl(url);
    return _newsService.fetchArticleContent(article, language: widget.language);
  }

  Future<void> _loadReaderArticleFromFinalUrl(String url) async {
    if (_tgcomVideo != null) return;
    final finalUrl = url.trim();
    if (!_isHttpArticleUrl(finalUrl) ||
        _isGoogleNewsUrl(finalUrl) ||
        _isGoogleConsentUrl(finalUrl)) {
      return;
    }
    if (_sameNormalizedUrl(finalUrl, widget.article.link)) return;
    if (_lastFinalReaderFetchUrl != null &&
        _sameNormalizedUrl(_lastFinalReaderFetchUrl!, finalUrl)) {
      return;
    }
    final allowed = _allowedMainArticleUrl;
    if (allowed != null &&
        allowed.isNotEmpty &&
        !_isSameArticleNavigation(finalUrl, allowed)) {
      unawaited(
        AppLogger.log(
          'News reader final URL HTTP: skip url inatteso '
          'url=$finalUrl allowed=$allowed',
        ),
      );
      return;
    }
    if (allowed == null || allowed.isEmpty) {
      _allowedMainArticleUrl = finalUrl;
    }

    final currentLen = _readerText?.trim().length ?? 0;
    if (currentLen >= _httpShortThreshold &&
        !_isOnlyArticleTitle(_readerText ?? '')) {
      return;
    }

    if (_isGoogleNewsUrl(widget.article.link)) {
      final initialLoad = _initialReaderLoad;
      if (initialLoad != null) {
        try {
          await initialLoad.timeout(const Duration(seconds: 1));
        } on TimeoutException {
          unawaited(
            AppLogger.log(
              'News reader final URL HTTP: il reader iniziale Google News è '
              'ancora in corso; avvio comunque il reader dell URL finale '
              'url=$finalUrl',
            ),
          );
        }
        if (!mounted) return;
        if (_lastFinalReaderFetchUrl != null &&
            _sameNormalizedUrl(_lastFinalReaderFetchUrl!, finalUrl)) {
          unawaited(
            AppLogger.log(
              'News reader final URL HTTP: skip fetch gia avviato '
              'url=$finalUrl',
            ),
          );
          return;
        }
        final loadedLen = _readerText?.trim().length ?? 0;
        if (loadedLen >= _httpShortThreshold &&
            !_isOnlyArticleTitle(_readerText ?? '')) {
          unawaited(
            AppLogger.log(
              'News reader final URL HTTP: skip, reader iniziale gia buono '
              'length=$loadedLen url=$finalUrl',
            ),
          );
          return;
        }
      }
    }

    _lastFinalReaderFetchUrl = finalUrl;
    _resolvedArticleUrlForReader = finalUrl;
    unawaited(
      AppLogger.log(
        'News reader final URL HTTP: estrazione avviata url=$finalUrl',
      ),
    );
    if (mounted && _readerText == null) {
      setState(() => _readerPreparing = true);
    }

    try {
      final content = await _fetchReaderContent(url: finalUrl);
      if (!mounted) return;
      final text = _cleanVisibleText(content.text);
      final existingLen = _readerText?.trim().length ?? 0;
      final onlyRssSummary = _isOnlyRssSummary(text);
      unawaited(
        AppLogger.log(
          'News reader final URL HTTP: estrazione completata '
          'length=${text.length} existingLength=$existingLen '
          'onlyRssSummary=$onlyRssSummary url=$finalUrl',
        ),
      );
      final shortRepubblica = _isShortRepubblicaReaderText(finalUrl, text);
      if (text.length >= _httpMinLength &&
          text.length > existingLen &&
          !_isOnlyArticleTitle(text) &&
          !onlyRssSummary &&
          !shortRepubblica) {
        setState(() {
          _pureWebViewMode = false;
          _readerTitle = widget.article.title;
          _readerText = text;
          _readerBestTextLength = text.length;
          _readerPreparing = false;
        });
        unawaited(
          AppLogger.log(
            'News reader final URL HTTP: testo accettato length=${text.length}',
          ),
        );
        return;
      }
      if (shortRepubblica) {
        unawaited(
          AppLogger.log(
            'News reader final URL HTTP: testo Repubblica breve tenuto '
            'provvisorio length=${text.length}; attendo controllo paywall WebView',
          ),
        );
      }
    } catch (e) {
      unawaited(
        AppLogger.log(
          'News reader final URL HTTP: estrazione fallita url=$finalUrl: $e',
        ),
      );
    }

    // Se anche il reader dell'URL finale non basta, la WebView resta
    // nascosta: saranno l'estrazione visibile e poi Tinyfish a decidere se
    // mostrare un reader pulito o, come ultima possibilità, la pagina ripulita.
  }

  Future<void> _loadReaderArticle() async {
    unawaited(AppLogger.log('News reader HTTP: estrazione avviata'));
    if (videoStreamingEnabled && TgcomVideoService.supports(widget.article.link)) {
      try {
        final video = await _tgcomVideoService.fetch(widget.article.link);
        if (!mounted) return;
        if (video != null) {
          final description = video.description.isNotEmpty ? video.description : widget.article.summary;
          setState(() {
            _tgcomVideo = video;
            _readerTitle = widget.article.title;
            _readerText = description.isNotEmpty ? description : widget.article.title;
            _readerBestTextLength = _readerText!.length;
            _readerPreparing = false;
            _pureWebViewMode = false;
          });
          AppLogger.log('News TGcom video: reader ready id=${video.guid} descriptionLength=${description.length}');
          return;
        }
      } catch (error) {
        AppLogger.log('News TGcom video: metadata failed error=${error.runtimeType}; continuing article reader');
      }
    }
    try {
      final content = await _fetchReaderContent(
        url: _resolvedArticleUrlForReader,
      );
      if (!mounted) return;
      final text = content.text.trim();
      unawaited(
        AppLogger.log(
          'News reader HTTP: estrazione completata length=${text.length}',
        ),
      );
      final onlyTitle = _isOnlyArticleTitle(text);
      final onlyRssSummary = _isOnlyRssSummary(text);
      if (text.length < _httpMinLength || onlyTitle || onlyRssSummary) {
        unawaited(
          AppLogger.log(
            'News reader HTTP: testo insufficiente, resta WebView '
            'length=${text.length} onlyTitle=$onlyTitle '
            'onlyRssSummary=$onlyRssSummary',
          ),
        );
        unawaited(
          AppLogger.log(
            'News reader UI: reader HTTP insufficiente; attendo WebView e, solo '
            'se necessario, reader server length=${text.length}',
          ),
        );
      } else {
        unawaited(
          AppLogger.log(
            'News reader UI: reader testuale disponibile, WebView non necessaria '
            'length=${text.length}',
          ),
        );
      }
      final readerUrl = _resolvedArticleUrlForReader ?? widget.article.link;
      final shortRepubblica = _isShortRepubblicaReaderText(readerUrl, text);
      if (text.length >= _httpMinLength &&
          !onlyTitle &&
          !onlyRssSummary &&
          !shortRepubblica) {
        setState(() {
          _pureWebViewMode = false;
          _readerTitle = widget.article.title;
          _readerText = text;
          _readerBestTextLength = text.length;
          _readerPreparing = false;
        });
      } else if (shortRepubblica) {
        unawaited(
          AppLogger.log(
            'News reader HTTP: testo Repubblica breve tenuto provvisorio '
            'length=${text.length}; attendo controllo paywall WebView',
          ),
        );
      }
    } catch (e) {
      debugPrint('Sonarpad reader: rhttp reader failed: $e');
      unawaited(AppLogger.log('News reader HTTP: estrazione fallita: $e'));
      unawaited(
        AppLogger.log(
          'News reader UI: WebView mantenuta perché il recupero testuale è fallito',
        ),
      );
      // Non mostriamo ancora la WebView grezza: può contenere per un
      // istante banner cookie e altri elementi che VoiceOver annuncerebbe.
      // Il tentativo WebView/Tinyfish terminerà la preparazione.
      if (!mounted) return;
    }
  }

  Future<void> _loadVisibleReaderArticleFromWebView({
    required String pageUrl,
    required int generation,
  }) async {
    if (!_isHttpArticleUrl(pageUrl) ||
        _isGoogleNewsUrl(pageUrl) ||
        _isGoogleConsentUrl(pageUrl)) {
      unawaited(
        AppLogger.log(
          'News reader WebView: pagina intermedia, attendo il redirect prima '
          'dell\'ultimo fallback url=$pageUrl generation=$generation',
        ),
      );
      await Future.delayed(const Duration(seconds: 7));
      if (!mounted || generation != _webViewPageGeneration) return;
      await _waitForPendingLocalReaders(generation);
      if (!mounted || generation != _webViewPageGeneration) return;
      if (_hasSufficientReaderTextForTinyfishSkip()) return;
      await _applyTinyfishFallbackAfterWebView(
        pageUrl: pageUrl,
        generation: generation,
      );
      return;
    }
    if (_activeVisibleExtractionGeneration == generation) return;
    _activeVisibleExtractionGeneration = generation;

    unawaited(
      AppLogger.log(
        'News reader WebView: controllo testo visibile avviato '
        'generation=$generation url=$pageUrl',
      ),
    );
    try {
      // Repubblica tende a restituire rapidamente estratti brevi o
      // incompleti. Due tentativi lasciano tempo al caricamento dinamico
      // senza ritardare inutilmente il fallback alla WebView ripulita.
      final maxVisibleExtractionAttempts = _isRepubblicaUrl(pageUrl) ? 2 : 4;
      for (int i = 0; i < maxVisibleExtractionAttempts; i++) {
        await Future.delayed(const Duration(milliseconds: 1500));
        if (!mounted || generation != _webViewPageGeneration) {
          unawaited(
            AppLogger.log(
              'News reader WebView: tentativi annullati perché la pagina è '
              'cambiata generation=$generation current=$_webViewPageGeneration',
            ),
          );
          return;
        }

        // Salta solo se il testo HTTP è già lungo; i testi brevi possono
        // essere migliorati dalla pagina visibile.
        if (_tgcomVideo != null) return;
        final httpLen = _readerBestTextLength;
        if (_readerText != null &&
            httpLen >= _httpShortThreshold &&
            !_isOnlyArticleTitle(_readerText!)) {
          unawaited(
            AppLogger.log(
              'News reader WebView: skip tentativo ${i + 1}, '
              'testo HTTP già buono length=$httpLen',
            ),
          );
          return;
        }

        try {
          unawaited(
            AppLogger.log(
              'News reader WebView: estrazione visibile tentativo ${i + 1}',
            ),
          );
          final text = await _extractVisibleArticleText();
          if (_tgcomVideo != null) return;
          if (!mounted || generation != _webViewPageGeneration) return;

          unawaited(
            AppLogger.log(
              'News reader WebView: tentativo ${i + 1} length=${text.length}',
            ),
          );
          // Sostituisce il testo HTTP se il WebView trova qualcosa di più
          // lungo e abbastanza consistente da rappresentare l'articolo.
          if (text.length >= 400 &&
              text.length > httpLen &&
              !_isOnlyArticleTitle(text)) {
            if (_isShortRepubblicaReaderText(pageUrl, text)) {
              final paywall = await _detectRepubblicaPaywall(pageUrl: pageUrl);
              if (!mounted || generation != _webViewPageGeneration) return;
              if (paywall) {
                _markRepubblicaPaywallDetected(
                  pageUrl,
                  source: 'visible_text_${i + 1}',
                );
                return;
              }
              if (i + 1 < maxVisibleExtractionAttempts) {
                unawaited(
                  AppLogger.log(
                    'News reader WebView: testo Repubblica breve ancora '
                    'provvisorio al tentativo ${i + 1}; riprovo il paywall '
                    'prima di mostrarlo',
                  ),
                );
                continue;
              }
            }
            setState(() {
              _pureWebViewMode = false;
              _readerTitle = widget.article.title;
              _readerText = text;
              _readerBestTextLength = text.length;
              _readerPreparing = false;
            });
            unawaited(
              AppLogger.log(
                'News reader WebView: testo accettato tentativo ${i + 1} '
                'length=${text.length} (sostituisce HTTP len=$httpLen); '
                'reader server non usato',
              ),
            );
            return;
          }
        } catch (e) {
          debugPrint('Sonarpad reader: visible WebView extraction failed: $e');
          unawaited(
            AppLogger.log(
              'News reader WebView: estrazione fallita tentativo ${i + 1}: $e',
            ),
          );
        }
      }

      if (!mounted || generation != _webViewPageGeneration) return;
      await _waitForPendingLocalReaders(generation);
      if (!mounted || generation != _webViewPageGeneration) return;
      if (_hasSufficientReaderTextForTinyfishSkip()) {
        unawaited(
          AppLogger.log(
            'News reader WebView: nessun miglioramento necessario, il testo '
            'locale è già sufficiente; reader server non usato '
            'length=${_readerText?.trim().length ?? 0}',
          ),
        );
        if (_readerPreparing) setState(() => _readerPreparing = false);
        return;
      }

      await _applyTinyfishFallbackAfterWebView(
        pageUrl: pageUrl,
        generation: generation,
      );
    } finally {
      if (_activeVisibleExtractionGeneration == generation) {
        _activeVisibleExtractionGeneration = null;
      }
    }
  }

  Future<void> _waitForPendingLocalReaders(int generation) async {
    final pending = <Future<void>>[];
    final initial = _initialReaderLoad;
    final finalLoad = _finalReaderLoad;
    if (initial != null) pending.add(initial);
    if (finalLoad != null && !identical(finalLoad, initial)) {
      pending.add(finalLoad);
    }
    if (pending.isEmpty) return;

    unawaited(
      AppLogger.log(
        'News reader WebView: attendo il completamento dei reader locali prima '
        'di reader server generation=$generation pending=${pending.length}',
      ),
    );
    try {
      await Future.wait(pending).timeout(const Duration(seconds: 3));
    } on TimeoutException {
      unawaited(
        AppLogger.log(
          'News reader WebView: timeout dei reader locali, reader server può essere '
          'usato come ultimo fallback generation=$generation',
        ),
      );
    } catch (e) {
      unawaited(
        AppLogger.log(
          'News reader WebView: reader locale concluso con errore prima di '
          'reader server generation=$generation error=$e',
        ),
      );
    }
  }

  bool _hasSufficientReaderTextForTinyfishSkip() {
    if (_tgcomVideo != null) return true;
    final text = _readerText?.trim() ?? '';
    if (text.length < _httpMinLength) return false;
    if (_isOnlyArticleTitle(text)) return false;
    if (_isOnlyRssSummary(text)) return false;
    if (text.length < 1200 && _looksLikeTruncatedReaderText(text)) {
      return false;
    }
    return true;
  }

  bool _isOnlyArticleTitle(String text) =>
      NewsService.isArticleTextOnlyTitle(text, widget.article.title);

  bool _isOnlyRssSummary(String text) {
    final summary = widget.article.summary.trim();
    if (text.trim().isEmpty || summary.isEmpty) return false;
    String normalize(String value) => HtmlReaderService.cleanText(
          value,
        ).replaceAll(RegExp(r'\s+'), ' ').trim();
    return normalize(text) == normalize(summary);
  }

  bool _looksLikeTruncatedReaderText(String text) {
    final trimmed = text.trimRight();
    if (trimmed.endsWith('...') || trimmed.endsWith('…')) return true;
    if (trimmed.isEmpty) return false;
    const sentenceEnd = '.!?»”")\']';
    return !sentenceEnd.contains(trimmed[trimmed.length - 1]);
  }

  Future<NewsArticleContent?> _requestTinyfishFallback({String? pageUrl}) {
    final preferredUrl = _resolvedArticleUrlForReader ??
        (_isHttpArticleUrl(pageUrl ?? '') &&
                !_isGoogleNewsUrl(pageUrl ?? '') &&
                !_isGoogleConsentUrl(pageUrl ?? '')
            ? pageUrl
            : null);
    return _tinyfishFallbackFuture ??=
        _newsService.fetchArticleContentTinyfishFallback(
      widget.article,
      preferredUrl: preferredUrl,
    );
  }

  Future<void> _applyTinyfishFallbackAfterWebView({
    required String pageUrl,
    required int generation,
  }) async {
    unawaited(
      AppLogger.log(
        'News reader WebView: nessun testo valido disponibile, '
        'provo reader server come ultimo fallback url=$pageUrl',
      ),
    );
    final content = await _requestTinyfishFallback(pageUrl: pageUrl);
    if (!mounted || generation != _webViewPageGeneration) return;

    final text = content?.text.trim() ?? '';
    final existingLength = _readerText?.trim().length ?? 0;
    if (text.length >= _httpMinLength &&
        text.length > existingLength &&
        !_isOnlyArticleTitle(text)) {
      if (_isShortRepubblicaReaderText(pageUrl, text) &&
          await _detectRepubblicaPaywall(pageUrl: pageUrl)) {
        if (!mounted || generation != _webViewPageGeneration) return;
        _markRepubblicaPaywallDetected(pageUrl, source: 'tinyfish_fallback');
        return;
      }
      if (!mounted || generation != _webViewPageGeneration) return;
      setState(() {
        _pureWebViewMode = false;
        _readerTitle = widget.article.title;
        _readerText = text;
        _readerBestTextLength = text.length;
        _readerPreparing = false;
      });
      unawaited(
        AppLogger.log(
          'News reader UI: reader server ultimo fallback accettato '
          'length=${text.length} previousLength=$existingLength',
        ),
      );
      return;
    }

    unawaited(
      AppLogger.log(
        'News reader UI: reader server ultimo fallback non disponibile; '
        'verifico eventuale paywall prima della WebView ripulita '
        'length=${text.length} previousLength=$existingLength',
      ),
    );

    if (_isRepubblicaUrl(pageUrl) &&
        await _detectRepubblicaPaywall(pageUrl: pageUrl)) {
      if (!mounted || generation != _webViewPageGeneration) return;
      _markRepubblicaPaywallDetected(pageUrl, source: 'final_check');
      return;
    }

    await _revealCleanPureWebView(pageUrl: pageUrl, generation: generation);
  }

  Future<bool> _detectRepubblicaPaywall({required String pageUrl}) async {
    if (!_isRepubblicaUrl(pageUrl)) return false;
    try {
      final result = await _controller.runJavaScriptReturningResult(r'''
        (function () {
          function normalizedText(el) {
            return ((el && (el.innerText || el.textContent)) || '')
              .toLowerCase()
              .replace(/\s+/g, ' ')
              .trim();
          }
          function isVisible(el) {
            if (!el) return false;
            var style = window.getComputedStyle(el);
            if (!style || style.display === 'none' || style.visibility === 'hidden') return false;
            var rect = el.getBoundingClientRect();
            return rect.width > 0 && rect.height > 0;
          }

          var root = document.querySelector('article') ||
                     document.querySelector('main article') ||
                     document.querySelector('[role="main"] article') ||
                     document.querySelector('main') ||
                     document.querySelector('[role="main"]');
          var rootText = normalizedText(root);
          var bodyText = normalizedText(document.body);
          var articleText = rootText || bodyText;

          // Il semplice pulsante "Abbonati" nell'header non basta: cerchiamo
          // frasi che indicano esplicitamente che il corpo è riservato.
          var strongPhrase = /(?:articolo|contenuto)\s+(?:è\s+)?riservato|riservato\s+agli?\s+abbonati|solo\s+per\s+gli?\s+abbonati|abbonati\s+per\s+(?:leggere|continuare)|accedi\s+per\s+(?:leggere|continuare)|continua\s+a\s+leggere[^.]{0,80}abbon/.test(articleText);

          var paywallSelectors = [
            '[id*="paywall" i]', '[class*="paywall" i]',
            '[id*="subscription" i]', '[class*="subscription" i]',
            '[id*="subscribe" i]', '[class*="subscribe" i]'
          ];
          var visiblePaywall = false;
          paywallSelectors.some(function(selector) {
            try {
              return Array.from(document.querySelectorAll(selector)).some(function(el) {
                if (!isVisible(el)) return false;
                var t = normalizedText(el);
                if (!t) return false;
                if (/abbon|riservat|accedi|subscription|subscribe/.test(t)) {
                  visiblePaywall = true;
                  return true;
                }
                return false;
              });
            } catch (e) {
              return false;
            }
          });

          var paragraphChars = 0;
          if (root) {
            root.querySelectorAll('p').forEach(function(p) {
              var t = normalizedText(p);
              if (t.length >= 40) paragraphChars += t.length;
            });
          }
          var articleShort = paragraphChars < 900 && articleText.length < 1800;

          // Servono sempre due condizioni: articolo corto e un segnale forte
          // di paywall. In questo modo il normale link "Abbonati" del sito
          // non fa classificare come riservati gli articoli gratuiti.
          return articleShort && (strongPhrase || visiblePaywall);
        })()
      ''');
      final detected = result == true ||
          result.toString().replaceAll('"', '').toLowerCase() == 'true';
      unawaited(
        AppLogger.log(
          'News reader paywall: Repubblica detected=$detected url=$pageUrl',
        ),
      );
      return detected;
    } catch (e) {
      unawaited(
        AppLogger.log(
          'News reader paywall: controllo Repubblica fallito url=$pageUrl: $e',
        ),
      );
      return false;
    }
  }

  void _showOriginalPaywalledPage() {
    setState(() {
      _paywallDetected = false;
      _pureWebViewMode = true;
      _readerPreparing = false;
    });
    unawaited(
      AppLogger.log(
        'News reader paywall: apertura pagina originale richiesta dall utente',
      ),
    );
  }

  String _paywallMessage(BuildContext context) {
    return AppLocalizations.of(context).newsArticleSubscribersOnly;
  }

  Future<void> _revealCleanPureWebView({
    required String pageUrl,
    required int generation,
  }) async {
    if (_tgcomVideo != null || _pureWebViewRevealInProgress ||
        !mounted ||
        generation != _webViewPageGeneration) {
      return;
    }
    _pureWebViewRevealInProgress = true;
    try {
      await _acceptCookieConsentIfPresent();
      var hidden = 0;
      for (final delay in const <Duration>[
        Duration.zero,
        Duration(milliseconds: 450),
      ]) {
        if (delay > Duration.zero) await Future<void>.delayed(delay);
        if (!mounted || generation != _webViewPageGeneration) return;
        try {
          final result = await _controller.runJavaScriptReturningResult(r'''
            (function () {
              var hidden = 0;
              function textOf(el) {
                return ((el.innerText || el.textContent || el.getAttribute('aria-label') || '')
                  .toLowerCase().replace(/\s+/g, ' ').trim());
              }
              function removeOrHide(el) {
                if (!el) return;
                el.setAttribute('aria-hidden', 'true');
                el.style.setProperty('display', 'none', 'important');
                el.style.setProperty('visibility', 'hidden', 'important');
                hidden++;
              }
              var selectors = [
                '#onetrust-consent-sdk', '.onetrust-pc-dark-filter',
                '.qc-cmp2-container', '.qc-cmp-cleanslate',
                '[id*="cookie" i]', '[class*="cookie" i]',
                '[id*="consent" i]', '[class*="consent" i]',
                '[id*="privacy-manager" i]', '[class*="privacy-manager" i]'
              ];
              selectors.forEach(function(selector) {
                try {
                  document.querySelectorAll(selector).forEach(removeOrHide);
                } catch (e) {}
              });
              document.querySelectorAll('[role="dialog"], [aria-modal="true"]').forEach(function(el) {
                var t = textOf(el);
                if (/cookie|consenso|privacy|accetta|rifiuta|accept|reject|manage preferences|gestisci preferenze/.test(t)) {
                  removeOrHide(el);
                }
              });

              // Nel fallback WebView mostriamo la pagina vera, ma senza il
              // "chrome" del sito che VoiceOver leggerebbe come parte
              // dell'articolo. Non tocchiamo il corpo dell'articolo.
              var articleRoot = document.querySelector('article') ||
                                document.querySelector('main article') ||
                                document.querySelector('[role="main"] article') ||
                                document.querySelector('main') ||
                                document.querySelector('[role="main"]');

              document.querySelectorAll('nav, footer, aside').forEach(function(el) {
                if (!articleRoot || !articleRoot.contains(el)) removeOrHide(el);
              });
              document.querySelectorAll('header').forEach(function(el) {
                if (!articleRoot || !articleRoot.contains(el)) removeOrHide(el);
              });

              var chromeSelectors = [
                '[id*="paywall" i]', '[class*="paywall" i]',
                '[id*="subscription" i]', '[class*="subscription" i]',
                '[id*="subscribe" i]', '[class*="subscribe" i]',
                '[id*="newsletter" i]', '[class*="newsletter" i]',
                '[id*="social" i]', '[class*="social" i]',
                '[id*="share" i]', '[class*="share" i]',
                '[id*="login" i]', '[class*="login" i]',
                '[id*="register" i]', '[class*="register" i]'
              ];
              chromeSelectors.forEach(function(selector) {
                try {
                  document.querySelectorAll(selector).forEach(function(el) {
                    // Evita di eliminare per errore il contenitore principale
                    // dell'articolo se il sito usa classi molto generiche.
                    if (el !== articleRoot) removeOrHide(el);
                  });
                } catch (e) {}
              });

              var noisyControls = document.querySelectorAll(
                'a, button, [role="button"], form'
              );
              noisyControls.forEach(function(el) {
                var t = textOf(el);
                if (!t || t.length > 220) return;
                if (/^(abbonati|abbonamento|accedi|login|registrati|iscriviti|newsletter|condividi|share|seguici|sostieni|menu|leggi anche|scopri di pi[uù])\b/.test(t) ||
                    /\b(abbonati ora|abbonati per leggere|accedi per continuare|registrati per continuare|iscriviti alla newsletter)\b/.test(t)) {
                  removeOrHide(el);
                }
              });

              if (document.documentElement) {
                document.documentElement.style.setProperty('overflow', 'auto', 'important');
              }
              if (document.body) {
                document.body.style.setProperty('overflow', 'auto', 'important');
                document.body.style.setProperty('position', 'static', 'important');
              }
              return hidden;
            })()
          ''');
          hidden += int.tryParse(result.toString().replaceAll('"', '')) ?? 0;
        } catch (error) {
          unawaited(
            AppLogger.log(
              'News WebView: pulizia prima della visualizzazione fallita: $error',
            ),
          );
        }
      }
      if (!mounted || generation != _webViewPageGeneration) return;
      if (_tgcomVideo != null) return;
      final discardedReaderLength = _readerText?.trim().length ?? 0;
      setState(() {
        _pureWebViewMode = true;
        _readerTitle = null;
        _readerText = null;
        _readerBestTextLength = 0;
        _readerPreparing = false;
      });
      unawaited(
        AppLogger.log(
          'News WebView: pagina pura mostrata solo dopo pulizia '
          'hiddenElements=$hidden discardedReaderLength=$discardedReaderLength '
          'url=$pageUrl generation=$generation',
        ),
      );
    } finally {
      _pureWebViewRevealInProgress = false;
    }
  }

  Future<String> _extractVisibleArticleText() async {
    final result = await _controller.runJavaScriptReturningResult(r'''
        (function() {
          function asText(value) {
            if (!value) return '';
            if (typeof value === 'string') return value;
            if (Array.isArray(value)) return value.map(asText).join('\n\n');
            if (typeof value === 'object') return asText(value.text || value.value || value.name || '');
            return String(value);
          }
          function isArticleType(type) {
            if (!type) return true;
            if (Array.isArray(type)) return type.some(isArticleType);
            var t = String(type).toLowerCase();
            return t.indexOf('article') >= 0 ||
                   t.indexOf('newsarticle') >= 0 ||
                   t.indexOf('blogposting') >= 0 ||
                   t.indexOf('reportage') >= 0;
          }
          function walk(value, out) {
            if (!value) return;
            if (Array.isArray(value)) {
              value.forEach(function(item) { walk(item, out); });
              return;
            }
            if (typeof value === 'object') {
              out.push(value);
              if (value['@graph']) walk(value['@graph'], out);
              if (value.mainEntity) walk(value.mainEntity, out);
            }
          }
          var scripts = document.querySelectorAll('script[type*="ld+json"]');
          for (var s = 0; s < scripts.length; s++) {
            try {
              var raw = scripts[s].textContent || scripts[s].innerText || '';
              if (!raw.trim()) continue;
              var decoded = JSON.parse(raw);
              var nodes = [];
              walk(decoded, nodes);
              var best = '';
              for (var i = 0; i < nodes.length; i++) {
                var node = nodes[i];
                if (!isArticleType(node['@type'])) continue;
                var candidate = asText(node.articleBody || node.text || node.description || '').trim();
                if (candidate.length > best.length) best = candidate;
              }
              if (best.length >= 300) return best;
            } catch (e) {}
          }
          var el = document.querySelector('article') ||
                   document.querySelector('main') ||
                   document.querySelector('[role="main"]') ||
                   document.querySelector('[role="article"]') ||
                   document.body;
          return el ? el.innerText : '';
        })()
      ''');
    return _cleanVisibleText(_stringFromJavaScriptResult(result));
  }

  Future<String?> _extractReaderArticleText() async {
    final content = await _fetchReaderContent(
      url: _resolvedArticleUrlForReader,
    );
    final text = _cleanVisibleText(content.text);
    return text.length >= 400 ? text : null;
  }

  String _stringFromJavaScriptResult(Object? result) {
    if (result == null) return '';
    final value = result.toString().trim();
    if (value.length >= 2 && value.startsWith('"') && value.endsWith('"')) {
      try {
        final decoded = jsonDecode(value);
        return decoded is String ? decoded : value;
      } catch (e) {
        debugPrint('Sonarpad TTS: JavaScript text decode failed: $e');
      }
    }
    return value;
  }

  String _cleanVisibleText(String value) {
    final seen = <String>{};
    final cleanedValue = HtmlReaderService.cleanText(
      value,
    ).replaceAll('\u00a0', ' ').replaceAll('\r', '\n');
    final lines = cleanedValue
        .split('\n')
        .map((line) => line.replaceAll(RegExp(r'\s+'), ' ').trim())
        .where(_isReadableArticleLine)
        .where((line) => seen.add(line))
        .toList();
    return _trimArticleText(lines).join('\n\n').trim();
  }

  bool _isReadableArticleLine(String line) {
    final lower = line.toLowerCase();
    if (line.length < 18) return false;
    if (_looksLikeUrl(line)) return false;
    if (!_hasReadableWords(line)) return false;
    if (_isMostlySymbols(line)) return false;
    if (_isNavigationOrChrome(lower)) return false;
    return true;
  }

  bool _looksLikeUrl(String line) {
    final lower = line.toLowerCase();
    return lower.startsWith('http://') ||
        lower.startsWith('https://') ||
        lower.startsWith('www.') ||
        lower.contains('://') ||
        lower.contains('@') && !lower.contains(' ');
  }

  bool _hasReadableWords(String line) {
    final words = line
        .split(' ')
        .where(
          (word) =>
              word.replaceAll(RegExp(r'[^\p{L}]', unicode: true), '').length >=
              3,
        )
        .length;
    return words >= 4;
  }

  bool _isMostlySymbols(String line) {
    final letters = RegExp(
      r'\p{L}',
      unicode: true,
    ).allMatches(line).length.toDouble();
    if (letters == 0) return true;
    return letters / line.length < 0.45;
  }

  bool _isNavigationOrChrome(String lower) {
    const blockedFragments = [
      'accedi',
      'accesso',
      'account',
      'acquista',
      'advertising',
      'aggiorna le impostazioni',
      'abbonati',
      'abbonamento',
      'ascolta il podcast',
      'banner',
      'chiudi',
      'clicca qui',
      'condividi',
      'consenso',
      'cookie',
      'copyright',
      'download',
      'edizione',
      'gestisci preferenze',
      'home page',
      'informativa privacy',
      'iscriviti',
      'leggi anche',
      'login',
      'newsletter',
      'notifiche',
      'pubblicita',
      'pubblicità',
      'registrati',
      'riproduci',
      'scopri di piu',
      'scopri di più',
      'seguici',
      'share',
      'sitemap',
      'sostieni',
      'termini e condizioni',
      'tutti i diritti riservati',
    ];
    return blockedFragments.any(lower.contains);
  }

  List<String> _trimArticleText(List<String> lines) {
    final titleWords = _meaningfulTitleWords(widget.article.title);
    final firstArticleLine = lines.indexWhere(
      (line) => _lineLooksLikeArticleStart(line, titleWords),
    );
    final trimmedStart =
        firstArticleLine > 0 ? lines.sublist(firstArticleLine) : lines;
    final footerIndex = trimmedStart.indexWhere(
      (line) => _looksLikeArticleFooter(line.toLowerCase()),
    );
    return footerIndex > 0
        ? trimmedStart.sublist(0, footerIndex)
        : trimmedStart;
  }

  Set<String> _meaningfulTitleWords(String title) {
    return title
        .toLowerCase()
        .split(RegExp(r'[^a-zàèéìòù0-9]+'))
        .where((word) => word.length >= 4)
        .toSet();
  }

  bool _lineLooksLikeArticleStart(String line, Set<String> titleWords) {
    if (titleWords.isEmpty) return true;
    final words = line
        .toLowerCase()
        .split(RegExp(r'[^a-zàèéìòù0-9]+'))
        .where((word) => word.length >= 4)
        .toSet();
    return words.intersection(titleWords).length >= 2;
  }

  bool _looksLikeArticleFooter(String lower) {
    const footerFragments = [
      'altri articoli',
      'articoli correlati',
      'leggi i commenti',
      'potrebbe interessarti',
      'raccomandato da',
      'riproduzione riservata',
      'ti potrebbe interessare',
    ];
    return footerFragments.any(lower.contains);
  }

  Future<String> _textForReading(AppLocalizations l10n) async {
    final readerText = _readerText;
    if (readerText != null &&
        (_translation != null || readerText.length >= 200)) {
      unawaited(
        AppLogger.log(
          'News TTS: uso testo reader già pronto length=${readerText.length}',
        ),
      );
      return _visibleReaderTextForSpeech(readerText);
    }

    setState(() => _status = l10n.extractingReaderArticleText);
    try {
      final extractedReaderText = await _extractReaderArticleText();
      if (extractedReaderText != null) {
        unawaited(
          AppLogger.log(
            'News TTS: uso estrazione HTTP pulita '
            'length=${extractedReaderText.length}',
          ),
        );
        return extractedReaderText;
      }
      unawaited(AppLogger.log('News TTS: estrazione HTTP pulita non valida'));
    } catch (e) {
      debugPrint('Sonarpad TTS: rhttp reader extraction failed: $e');
      unawaited(AppLogger.log('News TTS: estrazione HTTP fallita: $e'));
    }

    setState(() => _status = l10n.extractingVisibleArticleText);
    try {
      final visibleText = await _extractVisibleArticleText();
      unawaited(
        AppLogger.log(
          'News TTS: estrazione visibile WebView length=${visibleText.length}',
        ),
      );
      if (visibleText.length >= 400) {
        unawaited(AppLogger.log('News TTS: uso testo visibile WebView'));
        return visibleText;
      }
    } catch (e) {
      unawaited(
        AppLogger.log('News TTS: estrazione visibile WebView fallita: $e'),
      );
    }

    setState(() => _status = l10n.loadingArticle);
    try {
      final content = await _requestTinyfishFallback(
        pageUrl: _resolvedArticleUrlForReader,
      );
      final text = content?.text.trim() ?? '';
      unawaited(
        AppLogger.log(
          'News TTS: reader server ultimo fallback length=${text.length}',
        ),
      );
      if (text.length >= 200) return text;
    } catch (e) {
      debugPrint('Sonarpad TTS: reader server fallback failed: $e');
      unawaited(
        AppLogger.log('News TTS: reader server ultimo fallback fallito: $e'),
      );
    }

    final fallback =
        '${widget.article.title}. ${widget.article.summary}'.trim();
    unawaited(
      AppLogger.log(
        'News TTS: uso fallback titolo/riassunto length=${fallback.length}',
      ),
    );
    if (fallback.isEmpty) throw Exception(l10n.noTextToRead);
    return fallback;
  }

  String _visibleReaderTextForSpeech(String readerText) {
    final title = (_readerTitle ?? widget.article.title).trim();
    final paragraphs = _dropLeadingDuplicateTitle(
      title,
      NewsArticleReaderView.readerParagraphs(readerText),
    );
    return [
      if (title.isNotEmpty) title,
      if (_translation?.isPartial == true)
        AppLocalizations.of(context).newsTranslationPartial,
      ..._dedupeConsecutiveParagraphs(paragraphs),
    ].join('\n\n').trim();
  }

  String _newsTtsDebugSnippet(String value, {int maxChars = 180}) {
    final compact = value
        .replaceAll('\r', ' ')
        .replaceAll('\n', ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    if (compact.length <= maxChars) return compact;
    return compact.substring(compact.length - maxChars);
  }

  Future<void> _logNewsTtsChunkPlan({
    required int readingToken,
    required String engine,
    required String voice,
    required String textForChunks,
    required List<String> chunks,
  }) async {
    if (engine == 'libra') {
      await AppLogger.log('[Libra] news reading voice=$voice chars=${textForChunks.length} '
          'utterances=${chunks.length}');
      return;
    }
    await AppLogger.log(
      'News Edge TTS debug [$readingToken]: piano lettura veloce '
      'engine=$engine voice=$voice title="${widget.article.title}" '
      'url=${widget.article.link} textLength=${textForChunks.length} '
      'textHash=${textForChunks.hashCode} chunks=${chunks.length} '
      'lastText="${_newsTtsDebugSnippet(textForChunks)}"',
    );
    for (var i = 0; i < chunks.length; i++) {
      final chunk = chunks[i];
      await AppLogger.log(
        'News Edge TTS debug [$readingToken]: chunk ${i + 1}/${chunks.length} '
        'len=${chunk.length} hash=${chunk.hashCode} '
        'tail="${_newsTtsDebugSnippet(chunk, maxChars: 140)}"',
      );
    }
  }

  Future<void> _readArticle() async {
    final l10n = AppLocalizations.of(context);
    await _audio.stop();
    await _flutterTts.stop();
    final readingToken = ++_readingToken;

    setState(() {
      _speaking = true;
      _ttsPaused = false;
      _status = null;
    });

    try {
      final text = await _textForReading(l10n);
      final voice = await _voice();
      final engine = await _settings.loadTtsEngine();
      final dictionaryEntries = await _voiceDictionary.loadEntries();
      final textForChunks = _sanitizeNewsTextForEdge(text);
      final chunks = engine == 'libra'
          ? libraReadingUtterances(textForChunks, 14).toList()
          : _tts.splitTextForStreaming(textForChunks, maxChunkChars: 650);
      await _logNewsTtsChunkPlan(
        readingToken: readingToken,
        engine: engine,
        voice: voice,
        textForChunks: textForChunks,
        chunks: chunks,
      );
      debugPrint(
        'Sonarpad TTS: web article read requested '
        'title="${widget.article.title}" voice=$voice '
        'textLength=${textForChunks.length} chunks=${chunks.length}',
      );
      if (chunks.isEmpty) throw Exception(l10n.noTextToRead);

      if (engine == 'system') {
        if (Platform.isIOS) {
          try {
            await _ttsCommands.invokeMethod(
              'setupMagicTap',
              widget.article.title,
            );
          } catch (e) {
            debugPrint('Errore setupMagicTap $e');
          }
        }
        await _flutterTts.awaitSpeakCompletion(true);
        if (Platform.isIOS) {
          await _flutterTts.setSharedInstance(true);
          await _flutterTts.autoStopSharedSession(false);
        }
        final speed = await _settings.loadTtsSpeed();
        final pitch = await _settings.loadTtsPitch();
        await _flutterTts.setSpeechRate(speed * 0.5);
        await _flutterTts.setPitch(pitch);

        final sysLang = await _settings.loadSystemTtsLanguage(
          fallbackLanguageCode:
              widget.language == NewsLanguage.turkish ? 'tr-TR' : null,
        );
        final sysVoice = await _settings.loadSystemTtsVoice();

        if (sysVoice != null) {
          await _flutterTts.setVoice({"name": sysVoice, "locale": sysLang});
        } else {
          await _flutterTts.setLanguage(sysLang);
        }

        for (var i = 0; i < chunks.length; i++) {
          if (!mounted || !_speaking || readingToken != _readingToken) break;
          while (_ttsPaused) {
            if (!mounted || !_speaking || readingToken != _readingToken) break;
            await Future.delayed(const Duration(milliseconds: 100));
          }
          if (!mounted || !_speaking || readingToken != _readingToken) break;
          final textToSpeak = _voiceDictionary.applyToText(
            chunks[i],
            dictionaryEntries,
          );
          await _flutterTts.speak(textToSpeak);
        }

        if (mounted) {
          _status = null;
        }
      } else if (engine == 'libra') {
        await playLibraReading(
          playlist: true,
          sentences: chunks.indexed.map((entry) =>
              (entry.$1, _voiceDictionary.applyToText(entry.$2, dictionaryEntries))),
          tts: _tts, audio: _audio, voice: voice, title: widget.article.title,
          active: () => mounted && _speaking && readingToken == _readingToken,
          paused: () => _ttsPaused,
          sessionType: AudioSessionType.speech,
        );
      } else {
        final controller = StreamController<File>();
        _edgeFileController = controller;
        var generationDone = false;
        Object? generationError;
        var generatedCount = 0;
        var queuedCount = 0;
        var playedCount = 0;
        final queuedFilePaths = <String>{};

        await AppLogger.log(
          'News Edge TTS debug [$readingToken]: avvio ramo Edge veloce, '
          'controller=${identityHashCode(controller)}',
        );

        final generation =
            Future<void>(() async {
              for (var i = 0; i < chunks.length; i++) {
                if (!mounted || !_speaking || readingToken != _readingToken) {
                  await AppLogger.log(
                    'News Edge TTS debug [$readingToken]: generazione interrotta '
                    'prima del chunk ${i + 1}; mounted=$mounted speaking=$_speaking '
                    'currentToken=$_readingToken',
                  );
                  break;
                }
                final textToSpeak = _voiceDictionary
                    .applyToText(chunks[i], dictionaryEntries)
                    .trim();
                if (!EdgeTtsRetry.isTextUsable(textToSpeak)) {
                  await AppLogger.log(
                    'News Edge TTS debug [$readingToken]: chunk ${i + 1}/${chunks.length} '
                    'saltato perché privo di testo pronunciabile dopo dizionario',
                  );
                  continue;
                }
                await AppLogger.log(
                  'News Edge TTS debug [$readingToken]: sintesi chunk ${i + 1}/${chunks.length} '
                  'len=${textToSpeak.length} hash=${textToSpeak.hashCode} '
                  'tail="${_newsTtsDebugSnippet(textToSpeak, maxChars: 140)}"',
                );
                final file = await EdgeTtsRetry.run(
                  retryUntilCancelled: true,
                  generate: () =>
                      _tts.speakToFile(text: textToSpeak, voice: voice),
                  isActive: () =>
                      mounted &&
                      _speaking &&
                      readingToken == _readingToken &&
                      !controller.isClosed,
                  onRetry: (retry, delay, error) => AppLogger.log(
                    'News Edge TTS debug [$readingToken]: errore temporaneo '
                    'chunk ${i + 1}/${chunks.length}, tentativo $retry/illimitati '
                    'tra ${delay.inMilliseconds}ms: '
                    '$error',
                  ),
                );
                if (file == null) break;
                generatedCount += 1;
                final size = await file.length();
                debugPrint(
                  'Sonarpad TTS: web chunk ${i + 1}/${chunks.length} ready '
                  'path=${file.path} size=$size',
                );
                await AppLogger.log(
                  'News Edge TTS debug [$readingToken]: file pronto '
                  'chunk=${i + 1}/${chunks.length} generated=$generatedCount '
                  'path=${file.path} size=$size',
                );
                if (!controller.isClosed &&
                    mounted &&
                    _speaking &&
                    readingToken == _readingToken) {
                  if (!queuedFilePaths.add(file.path)) {
                    await AppLogger.log(
                      'News Edge TTS debug [$readingToken]: DUPLICATO BLOCCATO '
                      'path già accodato ${file.path}',
                    );
                    continue;
                  }
                  queuedCount += 1;
                  controller.add(file);
                  await AppLogger.log(
                    'News Edge TTS debug [$readingToken]: file accodato allo stream '
                    'chunk=${i + 1}/${chunks.length} queued=$queuedCount '
                    'path=${file.path}',
                  );
                } else {
                  await AppLogger.log(
                    'News Edge TTS debug [$readingToken]: file NON accodato '
                    'controllerClosed=${controller.isClosed} mounted=$mounted '
                    'speaking=$_speaking currentToken=$_readingToken',
                  );
                }
              }
              generationDone = true;
              await AppLogger.log(
                'News Edge TTS debug [$readingToken]: generazione completata '
                'generated=$generatedCount queued=$queuedCount',
              );
              if (!controller.isClosed) await controller.close();
            }).catchError((e) async {
              generationError = e;
              generationDone = true;
              await AppLogger.log(
                'News Edge TTS debug [$readingToken]: ERRORE generazione $e',
              );
              if (!controller.isClosed) await controller.close();
            });

        await AppLogger.log(
          'News Edge TTS debug [$readingToken]: riproduzione veloce a chunk singoli, '
          'resetAfterCompletion=false',
        );
        await for (final file in controller.stream) {
          while (_ttsPaused) {
            if (!mounted || !_speaking || readingToken != _readingToken) break;
            await Future.delayed(const Duration(milliseconds: 100));
          }
          if (!mounted || !_speaking || readingToken != _readingToken) break;
          playedCount += 1;
          await AppLogger.log(
            'News Edge TTS debug [$readingToken]: riproduzione chunk START '
            'played=$playedCount queued=$queuedCount path=${file.path}',
          );
          await _audio.playFilesSequentially(
            [file],
            title: widget.article.title,
            resetAfterCompletion: false,
            onChunkStarted: (index, startedFile) {
              unawaited(
                AppLogger.log(
                  'News Edge TTS debug [$readingToken]: AudioPlayer onChunkStarted '
                  'index=${index + 1} path=${startedFile.path}',
                ),
              );
            },
          );
          await AppLogger.log(
            'News Edge TTS debug [$readingToken]: riproduzione chunk END '
            'played=$playedCount path=${file.path}',
          );
        }

        await generation;
        if (_edgeFileController == controller) {
          _edgeFileController = null;
        }
        if (readingToken != _readingToken) return;
        if (generationError != null) throw Exception(generationError);

        await AppLogger.log(
          'News Edge TTS debug [$readingToken]: lettura Edge conclusa '
          'generationDone=$generationDone generated=$generatedCount '
          'queued=$queuedCount played=$playedCount',
        );

        if (!mounted) return;
        if (!generationDone) {
          setState(() => _status = l10n.readingStopped);
        }
      }
    } catch (e) {
      debugPrint('Sonarpad TTS: web article reading error=$e');
      unawaited(
        AppLogger.log('News Edge TTS debug [$readingToken]: ERRORE lettura $e'),
      );
      if (!mounted) return;
      if (readingToken != _readingToken) return;
      setState(() => _status = l10n.edgeTtsError(l10n.technicalErrorGeneric));
      showStatusMessage(context, l10n.edgeTtsError(l10n.technicalErrorGeneric));
    } finally {
      unawaited(
        AppLogger.log(
          'News Edge TTS debug [$readingToken]: finally '
          'mounted=$mounted currentToken=$_readingToken speaking=$_speaking',
        ),
      );
      if (mounted && readingToken == _readingToken) {
        setState(() => _speaking = false);
      }
    }
  }

  Future<void> _stopReading() async {
    _tts.cancelGeminiSpeech();
    if (!_speaking) return;
    final previousToken = _readingToken;
    _readingToken += 1;
    unawaited(
      AppLogger.log(
        'News Edge TTS debug [$previousToken]: stop richiesto, '
        'nuovoToken=$_readingToken',
      ),
    );
    final edgeController = _edgeFileController;
    _edgeFileController = null;
    final stopAudio = _audio.stop();
    final stopTts = _flutterTts.stop();
    if (edgeController != null && !edgeController.isClosed) {
      await edgeController.close();
    }
    await stopAudio;
    await stopTts;
    if (!mounted) return;
    setState(() {
      _speaking = false;
      _status = AppLocalizations.of(context).readingStopped;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    _scheduleTranslationOnOpen();
    return Scaffold(
      appBar: SonarpadAppBar(
        title: Text(l10n.article),
        actions: [
          if (_translationJob == null) ...[
            IconButton(
              onPressed: _saveArticle,
              icon: const Icon(Icons.save),
              tooltip: l10n.saveArticle,
            ),
            IconButton(
              onPressed: _shareArticle,
              icon: const Icon(Icons.share),
              tooltip: l10n.shareArticle,
            ),
            IconButton(
              onPressed: _shareArticleAsTxt,
              icon: const Icon(Icons.description_outlined),
              tooltip: l10n.shareArticleAsTxt,
            ),
            IconButton(
              onPressed: _speaking ? null : _readArticle,
              icon: const Icon(Icons.volume_up),
              tooltip: l10n.readWithEdgeTts,
            ),
            if (_translation != null || _canTranslateArticle)
              IconButton(
                onPressed: _translateArticle,
                icon: const Icon(Icons.translate),
                tooltip: _translation != null
                    ? l10n.newsShowOriginal
                    : l10n.newsTranslateToInterface,
              ),
            IconButton(
              onPressed: _speaking ? _stopReading : null,
              icon: const Icon(Icons.stop),
              tooltip: l10n.stopReading,
            ),
          ],
          if (_loading && _translationJob == null)
            const Padding(
              padding: EdgeInsets.only(right: 16),
              child: Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            ),
        ],
      ),
      body: _buildBody(l10n),
      bottomNavigationBar: _status == null || _translationJob != null
          ? null
          : BottomAppBar(
              child: Semantics(
                liveRegion: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [Text(_status!)],
                ),
              ),
            ),
    );
  }

  Widget _buildBody(AppLocalizations l10n) {
    if (_translationJob != null) {
      return NewsTranslationProgressView(
        progress: _translationProgress,
        onCancel: _cancelTranslation,
      );
    }
    if (_translation == null && _paywallDetected && !_readerPreparing) {
      final summary = widget.article.summary.trim();
      return ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            widget.article.title,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          Text(_paywallMessage(context)),
          if (summary.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(summary),
          ],
          const SizedBox(height: 24),
          Align(
            alignment: Alignment.centerLeft,
            child: ElevatedButton.icon(
              onPressed: _showOriginalPaywalledPage,
              icon: const Icon(Icons.open_in_browser),
              label: Text(l10n.openOriginalArticle),
            ),
          ),
        ],
      );
    }

    if (_translation == null && _pureWebViewMode && !_readerPreparing) {
      return WebViewWidget(controller: _controller);
    }

    final readerText = _readerText;
    if (readerText != null && (readerText.isNotEmpty || _translation != null)) {
      return NewsArticleReaderView(
        key: ValueKey(_translation != null),
        title: _readerTitle ?? widget.article.title,
        text: readerText,
        mediaLinks: _articleMediaLinks,
        onOpenMediaLink: _openArticleMediaLink,
        notice: _translation?.isPartial == true ? l10n.newsTranslationPartial : null,
      );
    }

    if (_readerPreparing) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(semanticsLabel: l10n.loadingArticle),
            const SizedBox(height: 12),
            Text(l10n.loadingArticle),
          ],
        ),
      );
    }

    return WebViewWidget(controller: _controller);
  }
}

class NewsTranslationProgressView extends StatelessWidget {
  const NewsTranslationProgressView({super.key, required this.progress, required this.onCancel});
  final double progress;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final percentage = '${(progress * 100).floor()}%';
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(l10n.newsTranslating),
          const SizedBox(height: 16),
          LinearProgressIndicator(value: progress, semanticsLabel: l10n.newsTranslating, semanticsValue: percentage),
          ExcludeSemantics(child: Text(percentage)),
          TextButton(onPressed: onCancel, child: Text(l10n.cancel)),
        ]),
      ),
    );
  }
}

class NewsArticleReaderView extends StatelessWidget {
  const NewsArticleReaderView({
    super.key,
    required this.title,
    required this.text,
    required this.mediaLinks,
    required this.onOpenMediaLink,
    this.notice,
  });

  final String title;
  final String text;
  final List<NewsArticleMediaLink> mediaLinks;
  final Future<void> Function(NewsArticleMediaLink link) onOpenMediaLink;
  final String? notice;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final mediaLabels = mediaLinks
        .map((link) => _normalizedLinkLabel(link.label))
        .where((label) => label.isNotEmpty)
        .toSet();
    final paragraphs = _dropLeadingDuplicateTitle(title, readerParagraphs(text))
        .where(
          (paragraph) => !mediaLabels.contains(_normalizedLinkLabel(paragraph)),
        )
        .toList(growable: false);

    if (useSharedAccessibleViewModel) {
      return UniversalAccessibleList(
        sections: [
          AccessibleListSection(
            header: title,
            rows: [
              if (notice != null)
                AccessibleListRow(id: 'translation_notice', title: notice!, kind: 'text'),
              for (var i = 0; i < paragraphs.length; i++)
                AccessibleListRow(
                  id: 'paragraph_$i',
                  title: paragraphs[i],
                  kind: 'text',
                ),
              for (var i = 0; i < mediaLinks.length; i++)
                AccessibleListRow(
                  id: 'media_$i',
                  title: mediaLinks[i].label,
                  kind: 'button',
                ),
            ],
          ),
        ],
        onEvent: (event) {
          if (event.type != 'activate' ||
              event.id?.startsWith('media_') != true) {
            return;
          }
          final index = int.tryParse(event.id!.substring(6));
          if (index == null || index < 0 || index >= mediaLinks.length) return;
          onOpenMediaLink(mediaLinks[index]);
        },
      );
    }

    return Semantics(
      label: l10n.articleTextSemantics,
      explicitChildNodes: true,
      child: CustomScrollView(
        scrollCacheExtent: const ScrollCacheExtent.pixels(4000),
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                if (notice != null) Text(notice!),
                SelectableText(title, style: theme.textTheme.headlineSmall),
                const SizedBox(height: 16),
                ...paragraphs.map(
                  (p) => Semantics(
                    container: true,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: SelectableText(
                        p,
                        style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
                      ),
                    ),
                  ),
                ),
                ...mediaLinks.map(
                  (link) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: OutlinedButton.icon(
                        onPressed: () => onOpenMediaLink(link),
                        icon: Icon(_mediaIcon(link.kind)),
                        label: Text(link.label),
                      ),
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  static String _normalizedLinkLabel(String value) => value
      .toLowerCase()
      .replaceAll(RegExp(r'\s+'), ' ')
      .replaceAll(RegExp(r'[.,;:!?]+\s*$'), '')
      .trim();

  static IconData _mediaIcon(NewsArticleMediaKind kind) => switch (kind) {
        NewsArticleMediaKind.audio => Icons.play_arrow,
        NewsArticleMediaKind.pdf => Icons.picture_as_pdf,
        NewsArticleMediaKind.youtube => Icons.smart_display,
        NewsArticleMediaKind.video || NewsArticleMediaKind.directVideo => Icons.smart_display,
      };

  static List<String> readerParagraphs(String value) {
    final sourceParagraphs = value
        .replaceAll('\r', '\n')
        .split(RegExp(r'\n{1,}'))
        .map((p) => p.trim())
        .where((p) => p.isNotEmpty);

    final result = <String>[];
    for (final paragraph in sourceParagraphs) {
      result.addAll(_splitLongParagraph(paragraph));
    }
    return result;
  }

  static List<String> _splitLongParagraph(String paragraph) {
    const maxLength = 650;
    if (paragraph.length <= maxLength) return [paragraph];

    final parts = <String>[];
    final sentences = paragraph
        .split(RegExp(r'(?<=[.!?])\s+'))
        .map((sentence) => sentence.trim())
        .where((sentence) => sentence.isNotEmpty);

    var current = '';
    for (final sentence in sentences) {
      if (current.isEmpty) {
        current = sentence;
      } else if (current.length + sentence.length + 1 <= maxLength) {
        current = '$current $sentence';
      } else {
        parts.add(current);
        current = sentence;
      }
    }

    if (current.isNotEmpty) parts.add(current);
    return parts;
  }
}

List<String> _dropLeadingDuplicateTitle(String title, List<String> paragraphs) {
  if (title.trim().isEmpty || paragraphs.isEmpty) return paragraphs;
  if (!_sameNewsText(title, paragraphs.first)) return paragraphs;
  return paragraphs.skip(1).toList();
}

String _sanitizeNewsTextForEdge(String text) {
  final cleanedText = HtmlReaderService.cleanText(text)
      .replaceAll('\u00a0', ' ')
      .replaceAll('\u200b', '')
      .replaceAll('\u200c', '')
      .replaceAll('\u200d', '')
      .replaceAll('\ufeff', '')
      .replaceAll('\u2028', '\n')
      .replaceAll('\u2029', '\n')
      .replaceAll('\r', '\n');
  final paragraphs = cleanedText
      .split('\n')
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty)
      .toList();
  return _ensureTerminalPunctuation(
    _dedupeConsecutiveParagraphs(paragraphs).join('\n\n').trim(),
  );
}

List<String> _dedupeConsecutiveParagraphs(List<String> paragraphs) {
  final result = <String>[];
  String? previous;
  for (final paragraph in paragraphs) {
    final normalized = _normalizeNewsText(paragraph);
    if (normalized.isEmpty || normalized == previous) continue;
    result.add(paragraph);
    previous = normalized;
  }
  return result;
}

String _ensureTerminalPunctuation(String text) {
  if (text.isEmpty) return text;
  const terminalPunctuation = '.!?';
  final last = text[text.length - 1];
  return terminalPunctuation.contains(last) ? text : '$text.';
}

bool _sameNewsText(String a, String b) =>
    _normalizeNewsText(a) == _normalizeNewsText(b);

String _normalizeNewsText(String value) {
  var normalized = value.toLowerCase().trim();
  const trailingPunctuation = '.,:;!?“”"‘’';
  while (normalized.isNotEmpty &&
      trailingPunctuation.contains(normalized[normalized.length - 1])) {
    normalized = normalized.substring(0, normalized.length - 1).trimRight();
  }
  final buffer = StringBuffer();
  var lastWasSpace = false;
  for (final rune in normalized.runes) {
    final char = String.fromCharCode(rune);
    final isSpace = char.trim().isEmpty;
    if (isSpace) {
      if (!lastWasSpace) buffer.write(' ');
    } else {
      buffer.write(char);
    }
    lastWasSpace = isSpace;
  }
  return buffer.toString().trim();
}
