import '../tts/libra_text.dart';
import '../tts/libra_reading.dart';
import 'libra_download_dialog.dart';
import '../services/accessible_reading_tts.dart';
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';
import '../models/news_article.dart';
import '../services/accessibility_feedback_service.dart';
import '../widgets/universal_accessible_view.dart';
import '../services/app_settings_service.dart';
import '../services/audio_player_service.dart';
import '../services/news_service.dart';
import '../services/voice_dictionary_service.dart';
import '../tts/edge_tts_bridge.dart';
import '../tts/edge_tts_retry.dart';
import 'news_webview_screen.dart';
import '../utils/status_message.dart';

class NewsDetailScreen extends StatefulWidget {
  final NewsArticle article;
  final NewsLanguage language;
  const NewsDetailScreen(
      {super.key, required this.article, required this.language});

  @override
  State<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends State<NewsDetailScreen> {
  final _tts = EdgeTtsBridge();
  late final _flutterTts = AccessibleReadingTts(audio: _audio);
  final _audio = AudioPlayerService();
  final _settings = AppSettingsService();
  final _voiceDictionary = VoiceDictionaryService();
  bool _speaking = false;
  bool _ttsPaused = false;
  int _readingToken = 0;
  StreamController<File>? _edgeFileController;

  static const _ttsCommands = MethodChannel('sonarpad/tts_commands');
  static const _ttsEvents = EventChannel('sonarpad/tts_events');
  StreamSubscription? _ttsEventsSub;
  String? _status;
  int _readyChunks = 0;
  int _totalChunks = 0;

  Future<String> _voice() async {
    final configured = await _settings.loadTtsVoice(
      fallbackLanguageCode:
          widget.language == NewsLanguage.turkish ? 'tr-TR' : null,
    );
    if (configured.trim().isNotEmpty) return configured;
    return switch (widget.language) {
      NewsLanguage.italian => 'it-IT-IsabellaNeural',
      NewsLanguage.romanian => 'ro-RO-AlinaNeural',
      NewsLanguage.dutch => 'nl-NL-ColetteNeural',
      NewsLanguage.turkish => 'tr-TR-EmelNeural',
      _ => 'en-US-JennyNeural',
    };
  }

  Future<void> _stopReading() async {
    _tts.cancelGeminiSpeech();
    if (!_speaking) return;
    _readingToken += 1;
    final edgeController = _edgeFileController;
    _edgeFileController = null;
    setState(() {
      _speaking = false;
      _ttsPaused = false;
      _status = null;
      _readyChunks = 0;
      _totalChunks = 0;
    });
    final stopAudio = _audio.stop();
    final stopTts = _flutterTts.stop();
    if (edgeController != null && !edgeController.isClosed) {
      await edgeController.close();
    }
    await stopAudio;
    await stopTts;
  }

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

  @override
  void initState() {
    super.initState();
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

  @override
  void dispose() {
    _tts.cancelGeminiSpeech();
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

  Future<void> _readWithEdgeTtsStreaming() async {
    final l10n = AppLocalizations.of(context);
    await _audio.stop();
    await _flutterTts.stop();
    final readingToken = ++_readingToken;

    setState(() {
      _speaking = true;
      _ttsPaused = false;
      _readyChunks = 0;
      _totalChunks = 0;
      _status = null;
    });

    try {
      final text = _articleTextForSpeech(widget.article);
      final voice = await _voice();
      final engine = await _settings.loadTtsEngine();
      final dictionaryEntries = await _voiceDictionary.loadEntries();
      if (!mounted) return;
      if (engine == 'libra' && !await ensureLibraVoices(context)) return;
      final chunks = engine == 'libra' ? libraReadingUtterances(text, 14).toList() : _tts.splitTextForStreaming(text, maxChunkChars: 650);
      _totalChunks = chunks.length;
      debugPrint(
        'Sonarpad TTS: read requested article="${widget.article.title}" '
        'voice=$voice textLength=${text.length} chunks=${chunks.length}',
      );
      if (chunks.isEmpty) throw Exception(l10n.noTextToRead);

      if (engine == 'system') {
        if (Platform.isIOS) {
          try {
            await _ttsCommands.invokeMethod(
                'setupMagicTap', widget.article.title);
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
          _readyChunks = i + 1;
          final textToSpeak =
              _voiceDictionary.applyToText(chunks[i], dictionaryEntries);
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
          onStarted: (index) => _readyChunks = index + 1,
        );
      } else {
        final controller = StreamController<File>();
        _edgeFileController = controller;
        Object? generationError;
        const initialBufferChunks = 2;

        final generation = Future<void>(() async {
          for (var i = 0; i < chunks.length; i++) {
            if (!mounted || !_speaking || readingToken != _readingToken) break;
            final textToSpeak =
                _voiceDictionary.applyToText(chunks[i], dictionaryEntries);
            if (!EdgeTtsRetry.isTextUsable(textToSpeak)) {
              continue;
            }
            final file = await EdgeTtsRetry.run(
              retryUntilCancelled: true,
              generate: () =>
                  _tts.speakToFile(text: textToSpeak, voice: voice),
              isActive: () => mounted &&
                  _speaking &&
                  readingToken == _readingToken &&
                  !controller.isClosed,
              onRetry: (retry, delay, error) => debugPrint(
                'Sonarpad TTS: errore Edge temporaneo chunk '
                '${i + 1}/${chunks.length}, tentativo $retry/illimitati '
                'tra ${delay.inMilliseconds}ms: '
                '$error',
              ),
            );
            if (file == null) break;
            final size = await file.length();
            debugPrint(
              'Sonarpad TTS: chunk ${i + 1}/${chunks.length} ready '
              'path=${file.path} size=$size',
            );
            if (!controller.isClosed &&
                mounted &&
                _speaking &&
                readingToken == _readingToken) {
              controller.add(file);
            }
            _readyChunks = i + 1;
          }
          if (!controller.isClosed) await controller.close();
        }).catchError((e) async {
          generationError = e;
          if (!controller.isClosed) await controller.close();
        });

        await _audio.playFileStreamSequentially(
          controller.stream,
          sessionType: AudioSessionType.playback,
          title: widget.article.title,
          initialBufferCount: initialBufferChunks,
          isPaused: () => _ttsPaused,
          onChunkStarted: (index, file) {
            debugPrint(
              'Sonarpad TTS: playing chunk ${index + 1}/$_totalChunks '
              'path=${file.path}',
            );
          },
        );
        if (!controller.isClosed) await controller.close();
        await generation;
        if (_edgeFileController == controller) {
          _edgeFileController = null;
        }
        if (readingToken != _readingToken) return;
        if (generationError != null) throw Exception(generationError);

        if (!mounted) return;
        debugPrint(
          'Sonarpad TTS: reading finished ready=$_readyChunks total=$_totalChunks '
          'library=${_tts.lastLibraryPath}',
        );
      }
    } catch (e) {
      debugPrint('Sonarpad TTS: reading error=$e');
      if (!mounted) return;
      if (readingToken != _readingToken) return;
      setState(() => _status = l10n.edgeTtsError(l10n.technicalErrorGeneric));
            showStatusMessage(context, l10n.edgeTtsError(l10n.technicalErrorGeneric));
    } finally {
      if (mounted && readingToken == _readingToken) {
        setState(() => _speaking = false);
      }
    }
  }

  @override
  // dispose() è stato spostato sopra

  @override
  Widget build(BuildContext context) {
    final article = widget.article;
    final l10n = AppLocalizations.of(context);
    final summary = _dropLeadingDuplicateTitle(article.title, article.summary);
    return Scaffold(
      appBar: SonarpadAppBar(title: Text(l10n.article)),
      body: useSharedAccessibleViewModel
          ? UniversalAccessibleList(
              sections: [
                AccessibleListSection(
                  rows: [
                    AccessibleListRow(id: 'title', title: article.title, kind: 'text'),
                    AccessibleListRow(id: 'source', title: l10n.source(article.source), kind: 'text'),
                    AccessibleListRow(id: 'preview', title: l10n.articlePreview, subtitle: summary, kind: 'text'),
                    AccessibleListRow(id: 'status', title: _status ?? l10n.readyStatus, kind: 'text'),
                    AccessibleListRow(
                      id: 'read',
                      title: _speaking ? l10n.readingInProgress : l10n.readWithEdgeTts,
                      kind: 'button',
                      enabled: !_speaking,
                    ),
                    AccessibleListRow(
                      id: 'stop',
                      title: l10n.stopReading,
                      kind: 'button',
                      enabled: _speaking,
                    ),
                    AccessibleListRow(id: 'full', title: l10n.readFullArticle, kind: 'button'),
                    AccessibleListRow(id: 'original', title: l10n.openOriginalArticle, kind: 'button'),
                  ],
                ),
              ],
              onEvent: (event) async {
                if (event.type != 'activate') return;
                switch (event.id) {
                  case 'read':
                    await _readWithEdgeTtsStreaming();
                    break;
                  case 'stop':
                    await _stopReading();
                    break;
                  case 'full':
                    if (!context.mounted) return;
                    await AccessibilityFeedbackService.push(
                      context,
                      builder: (_) => NewsWebViewScreen(article: article, language: widget.language),
                      routeName: 'news-webview',
                    );
                    break;
                  case 'original':
                    await launchUrl(Uri.parse(article.link), mode: LaunchMode.externalApplication);
                    break;
                }
              },
            )
          : ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(article.title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text(l10n.source(article.source)),
          const SizedBox(height: 16),
          Text(l10n.articlePreview,
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(summary, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 24),
          Semantics(
            liveRegion: false,
            child: Text(_status ?? l10n.readyStatus),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _speaking ? null : _readWithEdgeTtsStreaming,
            icon: const Icon(Icons.volume_up),
            label:
                Text(_speaking ? l10n.readingInProgress : l10n.readWithEdgeTts),
          ),
          OutlinedButton.icon(
            onPressed: _speaking ? _stopReading : null,
            icon: const Icon(Icons.stop),
            label: Text(l10n.stopReading),
          ),
          OutlinedButton.icon(
            onPressed: () => AccessibilityFeedbackService.push(
              context,
              builder: (_) => NewsWebViewScreen(
                  article: article, language: widget.language),
              routeName: 'news-webview',
            ),
            icon: const Icon(Icons.article),
            label: Text(l10n.readFullArticle),
          ),
          OutlinedButton.icon(
            onPressed: () => launchUrl(Uri.parse(article.link),
                mode: LaunchMode.externalApplication),
            icon: const Icon(Icons.open_in_browser),
            label: Text(l10n.openOriginalArticle),
          ),
        ],
      ),
    );
  }
}

String _articleTextForSpeech(NewsArticle article) {
  final title = article.title.trim();
  final summary = _dropLeadingDuplicateTitle(title, article.summary);
  return [title, summary]
      .where((part) => part.trim().isNotEmpty)
      .join('. ')
      .trim();
}

String _dropLeadingDuplicateTitle(String title, String text) {
  final trimmed = text.trim();
  if (title.trim().isEmpty || trimmed.isEmpty) return trimmed;
  final paragraphs = trimmed
      .replaceAll('\r', '\n')
      .split('\n')
      .map((p) => p.trim())
      .where((p) => p.isNotEmpty)
      .toList();
  if (paragraphs.isEmpty || !_sameNewsText(title, paragraphs.first)) {
    return trimmed;
  }
  return paragraphs.skip(1).join('\n\n').trim();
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
