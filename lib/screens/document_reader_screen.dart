import '../tts/libra_text.dart';
import '../tts/libra_reading.dart';
import 'libra_download_dialog.dart';
import 'gemini_tts_key_navigation.dart';
import '../services/accessible_reading_tts.dart';
import 'dart:async';
import 'dart:convert';
import 'dart:developer' as dev;
import 'dart:io';

import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:scroll_to_index/scroll_to_index.dart';
import '../l10n/app_localizations.dart';
import '../models/document_item.dart';
import '../services/app_settings_service.dart';
import '../services/app_cache_service.dart';
import '../services/audio_player_service.dart';
import '../services/document_library_service.dart';
import '../services/document_text_extractor.dart';
import '../services/pdf_password_service.dart';
import '../services/voice_dictionary_service.dart';
import '../tts/edge_tts_bridge.dart';
import '../tts/edge_tts_retry.dart';
import '../utils/app_logger.dart';
import '../utils/document_unicode_normalizer.dart';
import '../utils/epub_index_remapper.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../utils/status_message.dart';
import '../widgets/universal_accessible_view.dart';
import '../widgets/document_password_dialog.dart';

/// Schermata di lettura/ascolto di un documento della libreria.
///
/// - Estrae il testo (PDF, DOCX, EPUB, TXT, MD, HTML) via [DocumentTextExtractor].
/// - Divide il testo negli stessi blocchi del TTS e li mostra singolarmente.
/// - Il blocco in riproduzione viene evidenziato e la vista scorre automaticamente.
/// - Supporta flick/scroll iOS con [BouncingScrollPhysics].
class DocumentReaderScreen extends StatefulWidget {
  final DocumentItem document;
  final int? initialParagraphIndex;

  const DocumentReaderScreen({super.key, required this.document, this.initialParagraphIndex});

  @override
  State<DocumentReaderScreen> createState() => _DocumentReaderScreenState();
}

class _DocumentReaderScreenState extends State<DocumentReaderScreen> {
  final _tts = EdgeTtsBridge();
  final _audio = AudioPlayerService();
  final _settings = AppSettingsService();
  final _extractor = DocumentTextExtractor();
  final _voiceDictionary = VoiceDictionaryService();
  final _scrollController = AutoScrollController();
  final AccessibleListController _accessibleDocumentListController =
      AccessibleListController(debugName: 'document');

  // Testo e chunks
  bool _loadingText = true;
  String _documentText = '';
  String? _loadError;
  // Session only: never persisted with the document or included in diagnostics.
  String? _pdfPassword;
  String? _pdfSourcePath;
  bool _savingUnlockedPdf = false;
  List<String> _chunks = [];
  // Identita' accessibili stabili per la durata della schermata. Gli indici
  // possono cambiare dopo split/eliminazioni; VoiceOver invece deve poter
  // seguire lo stesso paragrafo anche quando si sposta nella lista.
  List<String> _chunkAccessibilityIds = <String>[];
  int _nextChunkAccessibilityId = 0;
  List<DocumentTableOfContentsEntry> _documentIndex = [];
  String? _epubIndexSourcePath;
  bool _usingEditedText = false;
  bool _epubIncludeFootnotesInText = false;
  bool _documentIndexLoading = false;
  final ValueNotifier<bool> _documentIndexLoadingNotifier =
      ValueNotifier<bool>(false);
  final ValueNotifier<double> _documentIndexProgressNotifier =
      ValueNotifier<double>(0);

  // TTS state
  bool _speaking = false;
  int _readingToken = 0;
  int _documentSeekToken = 0;
  String? _ttsStatus;
  Timer? _readingSleepTimer;
  int _documentReadingSleepTimerMinutes =
      AppSettingsService.defaultDocumentReadingSleepTimerMinutes;
  int _playingChunkIndex = -1;
  int _focusedChunkIndex = -1;
  final ValueNotifier<int> _documentPositionRevision = ValueNotifier<int>(0);
  int _initialBookmarkFocusIndex = -1;
  String? _lastLoggedInitialFocusId;
  StreamController<File>? _edgeFileController;
  // (chunkKeys rimosso, usiamo scroll_to_index)
  late int _bookmarkIndex;
  late bool _hasBookmark;
  List<int> _bookmarkIndexes = const <int>[];
  bool _multipleDocumentBookmarksEnabled = false;
  int _documentSliderStepPercent =
      AppSettingsService.defaultDocumentSliderStepPercent;
  double _ttsSpeed = 1.0;
  List<int> _remainingWordsFromChunk = const <int>[];

  bool _paragraphSelectionMode = false;
  final Set<int> _selectedParagraphIndexes = <int>{};
  Timer? _paragraphSelectionAnnouncementTimer;

  bool _ttsPaused = false;
  String? _activeTtsEngine;
  StreamSubscription<bool>? _playingSub;

  static const int _maxChunkChars = 650;

  void _docLog(String message) {
    unawaited(AppLogger.log('DOC_READER $message'));
  }
  static const int _epubIndexCacheVersion = 3;
  static const int _canonicalEpubIndexCacheVersion = 1;

  late DocumentItem _currentDoc;

  static const _ttsCommands = MethodChannel('sonarpad/tts_commands');
  static const _ttsEvents = EventChannel('sonarpad/tts_events');
  StreamSubscription? _ttsEventsSub;

  @override
  void initState() {
    super.initState();
    _currentDoc = widget.document;
    _bookmarkIndex = _currentDoc.bookmarkIndex;
    _hasBookmark = _currentDoc.bookmarkIndex > 0;
    _bookmarkIndexes = _normalizeBookmarkIndexes(_currentDoc.bookmarkIndexes);
    _docLog('init id=${_currentDoc.id} name=${_currentDoc.displayName} widgetBookmark=${_currentDoc.bookmarkIndex} widgetBookmarks=${_currentDoc.bookmarkIndexes} temporary=${_currentDoc.isTemporary}');
    _playingSub = _audio.playingStream.listen((playing) {
      if (_speaking && _activeTtsEngine != 'system' && mounted) {
        setState(() => _ttsPaused = !playing);
      }
    });
    _flutterTts.setPauseHandler(() {
      if (!mounted || !_speaking) return;
      if (Platform.isIOS && _activeTtsEngine == 'system') {
        unawaited(_pauseReading());
        return;
      }
      setState(() => _ttsPaused = true);
      unawaited(_saveAutomaticBookmarkFromPlayback());
    });
    _flutterTts.setContinueHandler(() {
      if (!mounted || !_speaking) return;
      if (_activeTtsEngine == 'system') {
        unawaited(_resumeReading());
      } else {
        setState(() => _ttsPaused = false);
      }
    });

    _ttsEventsSub = _ttsEvents.receiveBroadcastStream().listen((event) {
      if (event == 'toggle' && mounted) {
        _togglePlayPause();
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_extractText());
    });
  }

  @override
  void dispose() {
    _tts.cancelGeminiSpeech();
    _pdfPassword = null;
    if (Platform.isIOS) {
      _ttsCommands.invokeMethod('clearMagicTap').catchError((_) {});
    }
    _ttsEventsSub?.cancel();
    _playingSub?.cancel();
    _paragraphSelectionAnnouncementTimer?.cancel();
    _cancelReadingSleepTimer();
    unawaited(_audio.stopAndDispose());
    _scrollController.dispose();
    _documentPositionRevision.dispose();
    _documentIndexLoadingNotifier.dispose();
    _documentIndexProgressNotifier.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // Estrazione testo
  // ---------------------------------------------------------------------------

  Future<void> _extractText() async {
    final l10n = AppLocalizations.of(context);
    final ext = _currentDoc.extension.toLowerCase();
    String? originalPath;
    var usesEditedText = false;
    var includeEpubFootnotes = false;
    final multipleDocumentBookmarks =
        await _settings.multipleDocumentBookmarksEnabled();
    final documentSliderStepPercent =
        await _settings.loadDocumentSliderStepPercent();
    final documentReadingSleepTimerMinutes =
        await _settings.loadDocumentReadingSleepTimerMinutes();
    final ttsSpeed = await _settings.loadTtsSpeed();

    // Do not trust the route argument to contain the latest bookmark state.
    // Some callers can keep an older DocumentItem instance alive. Reload the
    // persisted library copy before extracting text so resume always starts
    // from the authoritative bookmark saved on disk.
    if (!_currentDoc.isTemporary) {
      try {
        final persistedLibrary = DocumentLibraryService();
        await persistedLibrary.load();
        DocumentItem? persisted;
        for (final candidate in persistedLibrary.documents) {
          if (candidate.id == _currentDoc.id) {
            persisted = candidate;
            break;
          }
        }
        if (persisted != null) {
          _docLog('DOC_BOOKMARK persisted copy found id=${persisted.id} bookmark=${persisted.bookmarkIndex} bookmarks=${persisted.bookmarkIndexes} routeBookmark=${_currentDoc.bookmarkIndex}');
          _currentDoc = persisted;
          _bookmarkIndex = persisted.bookmarkIndex;
          _hasBookmark = persisted.bookmarkIndex > 0;
          _bookmarkIndexes =
              _normalizeBookmarkIndexes(persisted.bookmarkIndexes);
        } else {
          _docLog('DOC_BOOKMARK persisted copy NOT FOUND id=${_currentDoc.id}; using route bookmark=${_currentDoc.bookmarkIndex}');
        }
      } catch (error, stack) {
        _docLog('DOC_BOOKMARK persisted reload ERROR $error stack=$stack');
      }
    } else {
      _docLog('DOC_BOOKMARK temporary document; using route bookmark=${_currentDoc.bookmarkIndex}');
    }

    try {
      final documentLibrary = DocumentLibraryService();
      final editedPath =
          await documentLibrary.resolveEditedFilePath(_currentDoc);

      // Anche quando leggiamo la copia testuale modificata di un EPUB,
      // conserviamo il percorso dell'EPUB originale. L'indice (NCX/nav) vive
      // nell'archivio EPUB, mentre le destinazioni vengono rimappate sui chunk
      // correnti: in questo modo spezzare/modificare paragrafi non fa sparire
      // il pulsante Indice alla riapertura e non modifica mai il file originale.
      if (ext == 'epub') {
        originalPath = await documentLibrary.resolveFilePath(_currentDoc);
      }

      if (ext == 'epub') {
        includeEpubFootnotes = await _settings.includeEpubFootnotesInText();
      }

      if (editedPath != null && await File(editedPath).exists()) {
        usesEditedText = true;
        _documentText = normalizeDocumentUnicode(
          await File(editedPath).readAsString(),
        );
      } else {
        final path =
            originalPath ?? await documentLibrary.resolveFilePath(_currentDoc);
        originalPath = path;
        var result = await _extractor.extract(
          path: path,
          extension: ext,
          includeEpubFootnotesInText: includeEpubFootnotes,
          footnoteLabel: l10n.documentFootnoteLabel,
        );
        String? password;
        while (result.passwordRequired) {
          if (!mounted) return;
          _docLog('DOC_PDF password required retry=${password != null}');
          password = await showDialog<String>(
            context: context,
            barrierDismissible: false,
            builder: (_) => DocumentPasswordDialog(
              title: l10n.documentPasswordRequiredTitle,
              prompt: l10n.enterDocumentPasswordToOpen,
              passwordLabel: l10n.documentPassword,
              confirmPasswordLabel: l10n.confirmDocumentPassword,
              requiredMessage: l10n.documentPasswordRequired,
              mismatchMessage: l10n.documentPasswordsDoNotMatch,
              invalidMessage: l10n.incorrectDocumentPassword,
              initialError: password == null ? null : l10n.incorrectDocumentPassword,
            ),
          );
          if (!mounted) return;
          if (password == null) {
            _docLog('DOC_PDF password entry cancelled');
            Navigator.of(context).pop();
            return;
          }
          result = await _extractor.extract(
            path: path,
            extension: ext,
            pdfPassword: password,
          );
        }
        if (password != null) {
          _pdfPassword = password;
          _pdfSourcePath = path;
          _docLog('DOC_PDF authenticated textAvailable=${result.text.isNotEmpty}');
        }
        _documentText = normalizeDocumentUnicode(result.text);
        _loadError = result.error == null ? null : l10n.technicalErrorGeneric;
      }

      _usingEditedText = usesEditedText;
      _epubIncludeFootnotesInText = includeEpubFootnotes;

      if (_documentText.isNotEmpty) {
        _chunks = _splitDocumentTextForDisplay(
          _documentText,
          extension: ext,
          includeEpubFootnotesInText: includeEpubFootnotes,
          footnoteLabel: l10n.documentFootnoteLabel,
        );
        _resetChunkAccessibilityIdsForCurrentChunks();
        _multipleDocumentBookmarksEnabled = multipleDocumentBookmarks;
        _documentSliderStepPercent = documentSliderStepPercent;
        _documentReadingSleepTimerMinutes = documentReadingSleepTimerMinutes;
        _ttsSpeed = ttsSpeed;
        _rebuildRemainingReadingEstimateCache();
        _focusedChunkIndex = -1;
        _refreshBookmarkStateForCurrentMode();
        final requestedIndex = widget.initialParagraphIndex;
        if (requestedIndex != null && requestedIndex >= 0 && requestedIndex < _chunks.length) {
          _bookmarkIndex = requestedIndex;
        }
        _initialBookmarkFocusIndex =
            (_bookmarkIndex > 0 || requestedIndex == 0) && _bookmarkIndex < _chunks.length
                ? _bookmarkIndex
                : -1;
        _docLog('DOC_BOOKMARK extraction complete chunks=${_chunks.length} multiple=$_multipleDocumentBookmarksEnabled bookmarkIndex=$_bookmarkIndex bookmarkIndexes=$_bookmarkIndexes hasBookmark=$_hasBookmark initialFocusIndex=$_initialBookmarkFocusIndex');
        // Le chiavi vengono gestite da AutoScrollTag
      }

      if (ext == 'epub' && originalPath != null && _chunks.isNotEmpty) {
        final originalEpub = File(originalPath);
        if (await originalEpub.exists()) {
          // Non calcoliamo qui l'indice EPUB: su alcuni libri grandi l'analisi
          // NCX/nav/ancore interne rallenta l'apertura. Salviamo solo il path
          // dell'EPUB originale e carichiamo l'indice al tap. Se il testo e'
          // stato modificato, l'indice viene calcolato sui chunk ORIGINALI e
          // poi rimappato localmente sui chunk modificati tramite ancore
          // monotone, senza mai cercare globalmente il titolo della voce.
          _epubIndexSourcePath = originalPath;
          _docLog(
            'DOC_EPUB_INDEX source=original editedText=$usesEditedText available=true',
          );
        } else {
          _docLog(
            'DOC_EPUB_INDEX source=original editedText=$usesEditedText available=false',
          );
        }
      }
    } catch (e) {
      dev.log('DocumentReaderScreen: errore estrazione: $e');
      _loadError = l10n.fileOpenError(l10n.technicalErrorGeneric);
    } finally {
      if (mounted) {
        setState(() => _loadingText = false);
        _docLog('DOC_BOOKMARK loading=false build requested initialFocusIndex=$_initialBookmarkFocusIndex');
        if (_initialBookmarkFocusIndex >= 0) {
          _docLog('DOC_FOCUS initial focus delegated to UniversalAccessibleList id=${_chunkAccessibilityIdAt(_initialBookmarkFocusIndex)}');
        }
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            unawaited(_resolveDisabledMultipleBookmarksIfNeeded());
          }
        });
      }
    }
  }

  Future<void> _savePdfWithoutPassword() async {
    final password = _pdfPassword;
    final source = _pdfSourcePath;
    if (password == null || source == null || _savingUnlockedPdf) return;
    final l10n = AppLocalizations.of(context);
    final action = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.savePdfWithoutPassword),
        content: Text(l10n.pdfUnprotectedCopyDescription),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.saveInSonarpad)),
          TextButton(onPressed: () => Navigator.pop(ctx, true),
              child: Text(l10n.share)),
          TextButton(onPressed: () => Navigator.pop(ctx),
              child: Text(l10n.cancel)),
        ],
      ),
    );
    if (!mounted || action == null) return;
    setState(() => _savingUnlockedPdf = true);
    Directory? temporary;
    var shared = false;
    try {
      final bytes = await File(source).readAsBytes();
      final unlocked = await pdfWithoutPassword(bytes, password);
      if (!mounted) return;
      temporary = await (await getTemporaryDirectory()).createTemp('pdf-unlocked-');
      final name = '${p.basenameWithoutExtension(_currentDoc.name)}_unlocked.pdf';
      final file = File(p.join(temporary.path, name));
      await file.writeAsBytes(unlocked, flush: true);
      if (!mounted) return;
      if (action) {
        final box = context.findRenderObject() as RenderBox?;
        await SharePlus.instance.share(ShareParams(
          files: [XFile(file.path)],
          sharePositionOrigin: box == null ? null : box.localToGlobal(Offset.zero) & box.size,
        ));
        // The platform share provider may still be reading the temporary file.
        shared = true;
      } else {
        final library = DocumentLibraryService();
        final copy = await library.importFile(file,
            originalName: name, parentId: _currentDoc.parentId);
        await library.add(copy);
        if (mounted) showStatusMessage(context, l10n.exportSavedInSonarpad);
      }
      _docLog('DOC_PDF unprotected copy completed shared=$action');
    } catch (error) {
      _docLog('DOC_PDF unprotected copy failed type=${error.runtimeType}');
      if (mounted) showStatusMessage(context, l10n.exportError);
    } finally {
      if (temporary != null && !shared) {
        await temporary.delete(recursive: true);
      }
      if (mounted) setState(() => _savingUnlockedPdf = false);
    }
  }

  // ---------------------------------------------------------------------------
  // Scroll automatico al chunk corrente
  // ---------------------------------------------------------------------------

  void _scrollToChunk(int index) {
    if (index < 0 || index >= _chunks.length) {
      _docLog('DOC_SCROLL reject index=$index chunks=${_chunks.length}');
      return;
    }
    final paragraphId = _chunkAccessibilityIdAt(index);
    _docLog('DOC_SCROLL request index=$index id=$paragraphId shared=$useSharedAccessibleViewModel nativeAttached=${_accessibleDocumentListController.hasAttachedNativeRenderer} anyAttached=${_accessibleDocumentListController.hasAttachedRenderer}');
    if (useSharedAccessibleViewModel) {
      unawaited(
        _accessibleDocumentListController.scrollTo(
          paragraphId,
          animated: false,
        ),
      );
      return;
    }
    _scrollController.scrollToIndex(
      index,
      preferPosition: AutoScrollPosition.begin,
      duration: const Duration(milliseconds: 350),
    );
  }

  Future<void> _focusChunk(int index) async {
    if (index < 0 || index >= _chunks.length) {
      _docLog('DOC_FOCUS reject index=$index chunks=${_chunks.length}');
      return;
    }
    final paragraphId = _chunkAccessibilityIdAt(index);
    _docLog('DOC_FOCUS request index=$index id=$paragraphId shared=$useSharedAccessibleViewModel nativeAttached=${_accessibleDocumentListController.hasAttachedNativeRenderer} anyAttached=${_accessibleDocumentListController.hasAttachedRenderer}');
    if (!useSharedAccessibleViewModel) {
      _scrollToChunk(index);
      return;
    }

    // The controller is renderer-neutral: if the active renderer has not
    // attached yet, focusTo() queues the request and replays it as soon as
    // either UIKit or Flutter becomes available. Screens never need to know
    // which renderer is active.
    await _accessibleDocumentListController.focusTo(
      paragraphId,
      animated: false,
    );
    _docLog('DOC_FOCUS controller call returned index=$index nativeAttached=${_accessibleDocumentListController.hasAttachedNativeRenderer} anyAttached=${_accessibleDocumentListController.hasAttachedRenderer}');
  }

  String _newChunkAccessibilityId() =>
      'paragraph_${_nextChunkAccessibilityId++}';

  void _resetChunkAccessibilityIdsForCurrentChunks() {
    _nextChunkAccessibilityId = 0;
    _chunkAccessibilityIds = List<String>.generate(
      _chunks.length,
      (_) => _newChunkAccessibilityId(),
      growable: true,
    );
  }

  void _ensureChunkAccessibilityIds() {
    if (_chunkAccessibilityIds.length > _chunks.length) {
      _chunkAccessibilityIds = _chunkAccessibilityIds
          .take(_chunks.length)
          .toList(growable: true);
    }
    while (_chunkAccessibilityIds.length < _chunks.length) {
      _chunkAccessibilityIds.add(_newChunkAccessibilityId());
    }
  }

  String _chunkAccessibilityIdAt(int index) {
    _ensureChunkAccessibilityIds();
    return _chunkAccessibilityIds[index];
  }

  int _chunkIndexForAccessibilityId(String id) {
    _ensureChunkAccessibilityIds();
    return _chunkAccessibilityIds.indexOf(id);
  }

  List<String> _chunkAccessibilityIdsAfterSingleEdit({
    required List<String> oldIds,
    required int editedIndex,
    required int newLength,
    required bool paragraphDeleted,
  }) {
    if (newLength <= 0) return <String>[];
    if (oldIds.isEmpty) {
      return List<String>.generate(
        newLength,
        (_) => _newChunkAccessibilityId(),
        growable: true,
      );
    }

    final result = List<String?>.filled(newLength, null);

    // Tutto cio' che precede il paragrafo modificato conserva l'identita'.
    final prefixCount = editedIndex.clamp(0, newLength).toInt();
    for (var i = 0; i < prefixCount && i < oldIds.length; i++) {
      result[i] = oldIds[i];
    }

    if (!paragraphDeleted &&
        editedIndex >= 0 &&
        editedIndex < oldIds.length &&
        editedIndex < newLength) {
      // Se il paragrafo viene solo modificato/spezzato, il primo chunk
      // risultante resta lo stesso elemento accessibile.
      result[editedIndex] = oldIds[editedIndex];
    }

    // Conserva le identita' dei paragrafi successivi partendo dal fondo.
    // Questo evita che una cancellazione faccia ereditare al successivo l'ID
    // del paragrafo appena rimosso. Gli eventuali nuovi chunk restano nel
    // mezzo e ricevono ID nuovi.
    var oldIndex = oldIds.length - 1;
    var newIndex = newLength - 1;
    final oldStop = editedIndex + 1;
    while (oldIndex >= oldStop &&
        newIndex >= 0 &&
        (paragraphDeleted || newIndex > editedIndex)) {
      if (result[newIndex] == null) {
        result[newIndex] = oldIds[oldIndex];
      }
      oldIndex--;
      newIndex--;
    }

    for (var i = 0; i < result.length; i++) {
      result[i] ??= _newChunkAccessibilityId();
    }
    return result.map((id) => id!).toList(growable: true);
  }

  List<String> _splitTextForDocumentDisplay(String text) {
    final chunks = _tts.splitTextForStreaming(
      text,
      maxChunkChars: _maxChunkChars,
    );
    return _mergeOrphanPunctuationChunksForDisplay(chunks);
  }

  List<String> _mergeOrphanPunctuationParagraphsForDisplay(
    List<String> paragraphs,
  ) {
    return _mergeOrphanDisplayFragments(paragraphs);
  }

  List<String> _mergeOrphanPunctuationChunksForDisplay(List<String> chunks) {
    return _mergeOrphanDisplayFragments(chunks);
  }

  List<String> _mergeOrphanDisplayFragments(List<String> fragments) {
    if (fragments.isEmpty) return const <String>[];
    final result = <String>[];
    String? pendingNumberPrefix;

    for (final fragment in fragments) {
      var cleaned = fragment.trim();
      if (cleaned.isEmpty) continue;

      // Evita chunk/paragrafi autonomi composti solo da un numero elenco,
      // per esempio "1.", "2 -" o "12-". Questi frammenti causano
      // pause lunghe nella lettura: li agganciamo al testo successivo.
      if (_isOrphanNumberPrefixFragment(cleaned)) {
        pendingNumberPrefix = pendingNumberPrefix == null
            ? cleaned
            : _prependNumberPrefixFragmentForDisplay(
                pendingNumberPrefix,
                cleaned,
              );
        continue;
      }

      if (pendingNumberPrefix != null) {
        cleaned = _prependNumberPrefixFragmentForDisplay(
          pendingNumberPrefix,
          cleaned,
        );
        pendingNumberPrefix = null;
      }

      if (_isOrphanPunctuationFragment(cleaned) && result.isNotEmpty) {
        result[result.length - 1] = _appendPunctuationFragmentForDisplay(
          result.last,
          cleaned,
        );
      } else {
        result.add(cleaned);
      }
    }

    if (pendingNumberPrefix != null) {
      if (result.isNotEmpty) {
        result[result.length - 1] = _prependNumberPrefixFragmentForDisplay(
          result.last,
          pendingNumberPrefix,
        );
      } else {
        result.add(pendingNumberPrefix);
      }
    }

    return result;
  }

  bool _isOrphanNumberPrefixFragment(String value) {
    final compact = value.replaceAll(RegExp(r'\s+'), '');
    if (compact.isEmpty || compact.length > 8) return false;

    // Esempi protetti: "1.", "1 -", "12-", "3)".
    // Non tocca numeri dentro frasi o titoli con altro testo.
    return RegExp(r'^\d{1,4}[\.\)\-–—]$').hasMatch(compact);
  }

  bool _isOrphanPunctuationFragment(String value) {
    final compact = value.replaceAll(RegExp(r'\s+'), '');
    if (compact.isEmpty || compact.length > 12) return false;

    // Evita chunk/paragrafi autonomi composti solo da chiusure o punteggiatura,
    // per esempio ")." o "]". Non include separatori come *** o ---.
    return RegExp(r'''^[\)\]\}»”’"'.,;:!?…]+$''').hasMatch(compact);
  }

  String _prependNumberPrefixFragmentForDisplay(
    String prefix,
    String text,
  ) {
    final cleanedPrefix = prefix.trimRight();
    final cleanedText = text.trimLeft();
    if (cleanedPrefix.isEmpty) return cleanedText;
    if (cleanedText.isEmpty) return cleanedPrefix;
    return '$cleanedPrefix $cleanedText';
  }

  String _appendPunctuationFragmentForDisplay(
    String base,
    String fragment,
  ) {
    final cleanedBase = base.trimRight();
    final cleanedFragment = fragment.trimLeft();
    if (cleanedBase.isEmpty) return cleanedFragment;
    if (cleanedFragment.isEmpty) return cleanedBase;
    return '$cleanedBase$cleanedFragment';
  }

  List<String> _splitDocumentTextForDisplay(
    String text, {
    required String extension,
    required bool includeEpubFootnotesInText,
    required String footnoteLabel,
  }) {
    if (extension.toLowerCase() != 'epub' || !includeEpubFootnotesInText) {
      return _splitTextForDocumentDisplay(text);
    }

    return _splitEpubTextWithInlineFootnotesForDisplay(
      text,
      footnoteLabel: footnoteLabel,
    );
  }

  List<String> _splitEpubTextWithInlineFootnotesForDisplay(
    String text, {
    required String footnoteLabel,
  }) {
    final normalizedText = text.replaceAll('\r\n', '\n');
    final rawParagraphs = _mergeOrphanPunctuationParagraphsForDisplay(
      normalizedText
          .split(RegExp(r'\n{2,}'))
          .map(_cleanDocumentParagraphForDisplay)
          .where((paragraph) => paragraph.isNotEmpty)
          .toList(),
    );
    if (rawParagraphs.isEmpty) return const <String>[];

    final chunks = <String>[];
    var index = 0;
    while (index < rawParagraphs.length) {
      final paragraph = rawParagraphs[index];
      final paragraphNoteNumber =
          _epubFootnoteNumberFromParagraph(paragraph, footnoteLabel);

      // Se troviamo una nota orfana, la manteniamo dov'è: meglio non
      // rischiare di spostare una nota senza il suo paragrafo di riferimento.
      if (paragraphNoteNumber != null) {
        chunks.addAll(_splitTextForDocumentDisplay(paragraph));
        index++;
        continue;
      }

      final followingFootnotes = <String>[];
      var next = index + 1;
      while (next < rawParagraphs.length &&
          _epubFootnoteNumberFromParagraph(
                rawParagraphs[next],
                footnoteLabel,
              ) !=
              null) {
        followingFootnotes.add(rawParagraphs[next]);
        next++;
      }

      final paragraphChunks = _splitTextForDocumentDisplay(paragraph);
      if (paragraphChunks.isEmpty) {
        index = next;
        continue;
      }

      if (followingFootnotes.isEmpty) {
        chunks.addAll(paragraphChunks);
        index = next;
        continue;
      }

      chunks.addAll(_insertEpubFootnotesAfterReferenceChunks(
        paragraphChunks,
        followingFootnotes,
        footnoteLabel: footnoteLabel,
      ));
      index = next;
    }

    return chunks;
  }

  List<String> _insertEpubFootnotesAfterReferenceChunks(
    List<String> paragraphChunks,
    List<String> footnoteParagraphs, {
    required String footnoteLabel,
  }) {
    final footnotesByChunkIndex = <int, List<String>>{};
    var lastTargetIndex = 0;

    for (var noteOrder = 0; noteOrder < footnoteParagraphs.length; noteOrder++) {
      final footnote = footnoteParagraphs[noteOrder];
      final number = _epubFootnoteNumberFromParagraph(
            footnote,
            footnoteLabel,
          ) ??
          '';
      final targetIndex = _findChunkIndexForEpubFootnoteReference(
        paragraphChunks,
        number,
        startIndex: lastTargetIndex,
        fallbackOrder: noteOrder,
      );
      lastTargetIndex = targetIndex;
      footnotesByChunkIndex
          .putIfAbsent(targetIndex, () => <String>[])
          .add(footnote);
    }

    final result = <String>[];
    for (var i = 0; i < paragraphChunks.length; i++) {
      result.add(paragraphChunks[i]);
      final notes = footnotesByChunkIndex[i];
      if (notes == null) continue;
      for (final note in notes) {
        result.addAll(_splitTextForDocumentDisplay(note));
      }
    }
    return result;
  }

  int _findChunkIndexForEpubFootnoteReference(
    List<String> chunks,
    String number, {
    required int startIndex,
    required int fallbackOrder,
  }) {
    if (chunks.isEmpty) return 0;
    final safeStart = startIndex.clamp(0, chunks.length - 1).toInt();

    if (number.trim().isNotEmpty) {
      for (var i = safeStart; i < chunks.length; i++) {
        if (_chunkContainsEpubFootnoteReference(chunks[i], number)) return i;
      }
      for (var i = 0; i < safeStart; i++) {
        if (_chunkContainsEpubFootnoteReference(chunks[i], number)) return i;
      }
    }

    final fallback = safeStart + fallbackOrder;
    if (fallback >= chunks.length) return chunks.length - 1;
    return fallback;
  }

  bool _chunkContainsEpubFootnoteReference(String chunk, String number) {
    final trimmedNumber = number.trim();
    if (trimmedNumber.isEmpty) return false;
    if (_containsTokenWithDigitBoundaries(chunk, trimmedNumber)) return true;

    final superscript = _toSuperscriptDigits(trimmedNumber);
    if (superscript != trimmedNumber &&
        _containsTokenWithDigitBoundaries(chunk, superscript)) {
      return true;
    }
    return false;
  }

  bool _containsTokenWithDigitBoundaries(String text, String token) {
    if (token.isEmpty) return false;
    var start = 0;
    while (start < text.length) {
      final index = text.indexOf(token, start);
      if (index < 0) return false;
      final before = index == 0 ? null : text.codeUnitAt(index - 1);
      final afterIndex = index + token.length;
      final after = afterIndex >= text.length ? null : text.codeUnitAt(afterIndex);
      if (!_isAsciiDigit(before) && !_isAsciiDigit(after)) return true;
      start = index + token.length;
    }
    return false;
  }

  bool _isAsciiDigit(int? codeUnit) {
    if (codeUnit == null) return false;
    return codeUnit >= 48 && codeUnit <= 57;
  }

  String _toSuperscriptDigits(String value) {
    const superscriptDigits = {
      '0': '⁰',
      '1': '¹',
      '2': '²',
      '3': '³',
      '4': '⁴',
      '5': '⁵',
      '6': '⁶',
      '7': '⁷',
      '8': '⁸',
      '9': '⁹',
    };
    final buffer = StringBuffer();
    for (final unit in value.split('')) {
      buffer.write(superscriptDigits[unit] ?? unit);
    }
    return buffer.toString();
  }

  String _cleanDocumentParagraphForDisplay(String paragraph) {
    return paragraph
        .replaceAll(RegExp(r'\s+'), ' ')
        .replaceAll('...', '…')
        .trim();
  }

  String? _epubFootnoteNumberFromParagraph(
    String paragraph,
    String footnoteLabel,
  ) {
    final label = footnoteLabel.trim();
    if (label.isEmpty) return null;
    final cleaned = _cleanDocumentParagraphForDisplay(paragraph);
    final match = RegExp(
      '^${RegExp.escape(label)}(?:\\s+([^:：]+))?\\s*[:：]',
      caseSensitive: false,
    ).firstMatch(cleaned);
    if (match == null) return null;
    return (match.group(1) ?? '').trim();
  }

  List<int> _normalizeBookmarkIndexes(
    List<int> indexes, {
    int? fallbackIndex,
  }) {
    final normalized = <int>[];
    void addIndex(int value) {
      if (value < 0) return;
      if (_chunks.isNotEmpty && value >= _chunks.length) return;
      if (!normalized.contains(value)) normalized.add(value);
    }

    for (final index in indexes) {
      addIndex(index);
    }
    if (normalized.isEmpty && fallbackIndex != null) {
      addIndex(fallbackIndex);
    }
    return List<int>.unmodifiable(normalized);
  }

  int _validAutomaticBookmarkIndex(int index) {
    if (index < 0) return 0;
    if (_chunks.isNotEmpty && index >= _chunks.length) return 0;
    return index;
  }

  int _preferredMultipleBookmarkResumeIndex(
    List<int> manualBookmarks, {
    required int automaticIndex,
  }) {
    var preferredIndex = _validAutomaticBookmarkIndex(automaticIndex);
    for (final bookmarkIndex in manualBookmarks) {
      if (bookmarkIndex > preferredIndex) {
        preferredIndex = bookmarkIndex;
      }
    }
    return preferredIndex;
  }

  int _storedAutomaticBookmarkIndexForDocumentSave() {
    if (!_multipleDocumentBookmarksEnabled) return _bookmarkIndex;
    return _validAutomaticBookmarkIndex(_currentDoc.bookmarkIndex);
  }

  void _refreshBookmarkStateForCurrentMode() {
    final normalized = _normalizeBookmarkIndexes(_currentDoc.bookmarkIndexes);
    _bookmarkIndexes = normalized;

    if (_multipleDocumentBookmarksEnabled) {
      // Con i segnalibri multipli, bookmarkIndex resta salvato come punto
      // automatico di ripresa lettura. All'apertura, però, Sonarpad si
      // posiziona sul punto più avanzato tra ripresa automatica e segnalibri
      // manuali, senza aggiungere il punto automatico alla lista manuale.
      _bookmarkIndex = _preferredMultipleBookmarkResumeIndex(
        normalized,
        automaticIndex: _currentDoc.bookmarkIndex,
      );
      _hasBookmark = _bookmarkIndex > 0;
      return;
    }

    _bookmarkIndex = _currentDoc.bookmarkIndex;
    _hasBookmark = _currentDoc.bookmarkIndex > 0;
  }

  String get _goToBookmarkActionLabel =>
      AppLocalizations.of(context).documentGoToBookmarkAction;

  String get _bookmarkDialogTitle =>
      AppLocalizations.of(context).documentChooseBookmarkTitle;

  String get _deleteBookmarkActionLabel =>
      AppLocalizations.of(context).documentDeleteBookmarkAction;

  String get _keepBookmarkDialogTitle =>
      AppLocalizations.of(context).documentKeepBookmarkTitle;

  String get _keepBookmarkDialogMessage =>
      AppLocalizations.of(context).documentKeepBookmarkMessage;

  String _bookmarkChoiceLabel(int index, int order) {
    final paragraph = index + 1;
    final raw = (index >= 0 && index < _chunks.length) ? _chunks[index] : '';
    final preview = raw.replaceAll(RegExp(r'\s+'), ' ').trim();
    final shortPreview = preview.length > 80 ? '${preview.substring(0, 80)}…' : preview;
    final l10n = AppLocalizations.of(context);
    if (shortPreview.isEmpty) {
      return l10n.documentBookmarkChoiceLabel(order, paragraph);
    }
    return l10n.documentBookmarkChoiceLabelWithPreview(
      order,
      paragraph,
      shortPreview,
    );
  }

  Future<void> _openBookmarkPicker() async {
    var bookmarks = _normalizeBookmarkIndexes(_bookmarkIndexes);
    if (bookmarks.isEmpty || !mounted) return;

    final selected = await showDialog<int>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, dialogSetState) {
          return AlertDialog(
            title: Text(_bookmarkDialogTitle),
            content: SizedBox(
              width: double.maxFinite,
              height: 360,
              child: useSharedAccessibleViewModel
                  ? UniversalAccessibleList(
                      sections: [AccessibleListSection(rows: [
                        for (var index = 0; index < bookmarks.length; index++)
                          AccessibleListRow(
                            id: 'bookmark_${bookmarks[index]}',
                            title: _bookmarkChoiceLabel(bookmarks[index], index + 1),
                            actions: [AccessibleCustomAction(
                              id: 'delete',
                              label: _deleteBookmarkActionLabel,
                            )],
                          ),
                      ])],
                      onEvent: (event) async {
                        final raw = event.id?.replaceFirst('bookmark_', '');
                        final bookmarkIndex = int.tryParse(raw ?? '');
                        if (bookmarkIndex == null) return;
                        if (event.type == 'activate') {
                          Navigator.pop(dialogContext, bookmarkIndex);
                        } else if (event.type == 'customAction' && event.action == 'delete') {
                          await _deleteMultipleBookmark(bookmarkIndex);
                          bookmarks = _normalizeBookmarkIndexes(_bookmarkIndexes);
                          if (!dialogContext.mounted) return;
                          if (bookmarks.isEmpty) {
                            Navigator.pop(dialogContext);
                            return;
                          }
                          dialogSetState(() {});
                        }
                      },
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: bookmarks.length,
                      itemBuilder: (context, index) {
                        final bookmarkIndex = bookmarks[index];
                        return Semantics(
                          customSemanticsActions: {
                            CustomSemanticsAction(label: _deleteBookmarkActionLabel):
                                () async {
                              await _deleteMultipleBookmark(bookmarkIndex);
                              bookmarks = _normalizeBookmarkIndexes(_bookmarkIndexes);
                              if (!dialogContext.mounted) return;
                              if (bookmarks.isEmpty) {
                                Navigator.pop(dialogContext);
                                return;
                              }
                              dialogSetState(() {});
                            },
                          },
                          child: ListTile(
                            leading: const Icon(Icons.bookmark),
                            title: Text(_bookmarkChoiceLabel(bookmarkIndex, index + 1)),
                            onTap: () => Navigator.pop(dialogContext, bookmarkIndex),
                            trailing: ExcludeSemantics(
                              child: IconButton(
                                tooltip: _deleteBookmarkActionLabel,
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () async {
                                  await _deleteMultipleBookmark(bookmarkIndex);
                                  bookmarks = _normalizeBookmarkIndexes(_bookmarkIndexes);
                                  if (!dialogContext.mounted) return;
                                  if (bookmarks.isEmpty) {
                                    Navigator.pop(dialogContext);
                                    return;
                                  }
                                  dialogSetState(() {});
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: Text(AppLocalizations.of(context).cancel),
              ),
            ],
          );
        },
      ),
    );

    if (selected == null || !mounted) return;
    _openChunkAt(selected);
  }

  Future<void> _resolveDisabledMultipleBookmarksIfNeeded() async {
    if (_multipleDocumentBookmarksEnabled || _chunks.isEmpty) return;
    final existing = _normalizeBookmarkIndexes(_currentDoc.bookmarkIndexes);
    if (existing.isEmpty) return;

    if (existing.length == 1) {
      await _saveSingleBookmark(existing.single, showSnack: false, clearMultiple: true);
      return;
    }

    final selected = await showDialog<int>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: Text(_keepBookmarkDialogTitle),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(_keepBookmarkDialogMessage),
              const SizedBox(height: 12),
              SizedBox(
                height: 320,
                child: useSharedAccessibleViewModel
                    ? UniversalAccessibleList(
                        sections: [AccessibleListSection(rows: [
                          for (var index = 0; index < existing.length; index++)
                            AccessibleListRow(
                              id: 'bookmark_${existing[index]}',
                              title: _bookmarkChoiceLabel(existing[index], index + 1),
                            ),
                        ])],
                        onEvent: (event) {
                          if (event.type != 'activate') return;
                          final raw = event.id?.replaceFirst('bookmark_', '');
                          final bookmarkIndex = int.tryParse(raw ?? '');
                          if (bookmarkIndex != null) {
                            Navigator.pop(dialogContext, bookmarkIndex);
                          }
                        },
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        itemCount: existing.length,
                        itemBuilder: (context, index) {
                          final bookmarkIndex = existing[index];
                          return ListTile(
                            leading: const Icon(Icons.bookmark),
                            title: Text(_bookmarkChoiceLabel(bookmarkIndex, index + 1)),
                            onTap: () => Navigator.pop(dialogContext, bookmarkIndex),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );

    if (selected == null || !mounted) return;
    await _saveSingleBookmark(selected, showSnack: false, clearMultiple: true);
    if (!mounted) return;
    _openChunkAt(selected);
  }

  Future<void> _openDocumentSearch() async {
    if (_chunks.isEmpty) return;
    final selectedIndex = await Navigator.of(context).push<int>(
      MaterialPageRoute(
        settings: const RouteSettings(name: '/documents/search'),
        builder: (_) => _DocumentSearchScreen(chunks: _chunks),
      ),
    );
    if (selectedIndex == null || !mounted) return;
    _openChunkAt(selectedIndex);
  }


  Future<void> _openDocumentIndex() async {
    if (_chunks.isEmpty || _documentIndexLoading) return;

    if (_documentIndex.isEmpty) {
      final sourcePath = _epubIndexSourcePath;
      if (sourcePath == null) return;
      await _loadEpubIndex(sourcePath);
      if (!mounted || _documentIndex.isEmpty) return;
    }

    final selectedIndex = await Navigator.of(context).push<int>(
      MaterialPageRoute(
        settings: const RouteSettings(name: '/documents/index'),
        builder: (_) => _DocumentIndexScreen(entries: _documentIndex),
      ),
    );
    if (selectedIndex == null || !mounted) return;
    _openChunkAt(selectedIndex);
  }

  Future<void> _loadEpubIndex(String sourcePath) async {
    if (!_usingEditedText) {
      final cachedEntries = await _readCachedEpubIndex(sourcePath);
      if (!mounted) return;
      if (cachedEntries != null) {
        _documentIndex = cachedEntries;
        return;
      }
    }

    BuildContext? dialogContext;
    _setDocumentIndexProgress(0);
    _setDocumentIndexLoading(true);

    unawaited(
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (ctx) {
          dialogContext = ctx;
          return _DocumentIndexLoadingDialog(
            message: AppLocalizations.of(ctx).documentIndexLoadingMessage,
            progressListenable: _documentIndexProgressNotifier,
          );
        },
      ),
    );

    try {
      await WidgetsBinding.instance.endOfFrame;

      List<DocumentTableOfContentsEntry> entries;
      if (_usingEditedText) {
        entries = await _loadRemappedEditedEpubIndex(sourcePath);
      } else {
        // Il parsing EPUB e la ricerca delle voci nei chunks possono essere
        // costosi sui libri grandi: eseguiamoli in un isolate separato.
        entries = await _extractor.extractEpubTableOfContentsInBackground(
          path: sourcePath,
          chunks: _chunks,
          onProgress: _setDocumentIndexProgress,
        );
      }

      if (!mounted) return;
      _documentIndex = entries;
      if (entries.isEmpty) {
        showStatusMessage(
          context,
          AppLocalizations.of(context).documentIndexUnavailableMessage,
        );
      } else if (!_usingEditedText) {
        unawaited(_writeCachedEpubIndex(sourcePath, entries));
      }
    } catch (e, st) {
      dev.log(
        'DocumentReaderScreen: indice EPUB non disponibile',
        error: e,
        stackTrace: st,
      );
      if (mounted) {
        showStatusMessage(
          context,
          AppLocalizations.of(context).documentIndexUnavailableMessage,
        );
      }
    } finally {
      final activeDialogContext = dialogContext;
      if (activeDialogContext != null && activeDialogContext.mounted) {
        try {
          Navigator.of(activeDialogContext).pop();
        } catch (_) {}
      }
      if (mounted) {
        _setDocumentIndexLoading(false);
      }
    }
  }

  Future<List<DocumentTableOfContentsEntry>> _loadRemappedEditedEpubIndex(
    String sourcePath,
  ) async {
    final l10n = AppLocalizations.of(context);
    _setDocumentIndexProgress(0.05);

    // L'indice canonico va sempre calcolato sull'EPUB originale, non sulla
    // copia testuale modificata. Cosi' una voce come "GIORNATA PRIMA" non puo'
    // essere associata per errore a un secondo testo omonimo nel sommario.
    final originalExtraction = await _extractor.extract(
      path: sourcePath,
      extension: 'epub',
      includeEpubFootnotesInText: _epubIncludeFootnotesInText,
      footnoteLabel: l10n.documentFootnoteLabel,
    );
    final originalText = normalizeDocumentUnicode(originalExtraction.text);
    if (originalText.isEmpty) return const <DocumentTableOfContentsEntry>[];

    final originalChunks = _splitDocumentTextForDisplay(
      originalText,
      extension: 'epub',
      includeEpubFootnotesInText: _epubIncludeFootnotesInText,
      footnoteLabel: l10n.documentFootnoteLabel,
    );
    if (originalChunks.isEmpty) return const <DocumentTableOfContentsEntry>[];
    _setDocumentIndexProgress(0.15);

    var canonicalEntries = await _readCanonicalEpubIndex(
      sourcePath,
      originalText,
      originalChunks,
    );
    if (canonicalEntries == null) {
      canonicalEntries =
          await _extractor.extractEpubTableOfContentsInBackground(
        path: sourcePath,
        chunks: originalChunks,
        onProgress: (progress) {
          _setDocumentIndexProgress(0.15 + (progress * 0.75));
        },
      );
      if (canonicalEntries.isNotEmpty) {
        unawaited(
          _writeCanonicalEpubIndex(
            sourcePath,
            originalText,
            originalChunks,
            canonicalEntries,
          ),
        );
      }
    } else {
      _setDocumentIndexProgress(0.90);
    }

    if (canonicalEntries.isEmpty) {
      return const <DocumentTableOfContentsEntry>[];
    }

    final remap = remapEpubIndexToEditedChunks(
      originalEntries: canonicalEntries,
      originalChunks: originalChunks,
      editedChunks: _chunks,
    );
    _setDocumentIndexProgress(1.0);
    _docLog(
      'DOC_EPUB_INDEX_REMAP '
      'anchors=${remap.anchorCount} canonical=${canonicalEntries.length} '
      'mapped=${remap.entries.length} exact=${remap.exactCount} '
      'anchored=${remap.anchoredCount} skipped=${remap.skippedCount} '
      'originalChunks=${originalChunks.length} editedChunks=${_chunks.length}',
    );
    return remap.entries;
  }

  void _setDocumentIndexLoading(bool value) {
    _documentIndexLoading = value;
    if (_documentIndexLoadingNotifier.value != value) {
      _documentIndexLoadingNotifier.value = value;
    }
  }

  void _setDocumentIndexProgress(double value) {
    if (!mounted) return;
    final progress = value.clamp(0.0, 1.0).toDouble();
    if ((_documentIndexProgressNotifier.value - progress).abs() < 0.001) {
      return;
    }
    _documentIndexProgressNotifier.value = progress;
  }

  Future<List<DocumentTableOfContentsEntry>?> _readCachedEpubIndex(
    String sourcePath,
  ) async {
    try {
      final cacheFile = await _epubIndexCacheFile(sourcePath);
      if (!await cacheFile.exists()) return null;
      final decoded = jsonDecode(await cacheFile.readAsString());
      if (decoded is! Map<String, dynamic>) return null;
      if (decoded['cacheVersion'] != _epubIndexCacheVersion) return null;
      if (decoded['chunksLength'] != _chunks.length) return null;
      if (decoded['documentTextLength'] != _documentText.length) return null;
      if (decoded['documentTextFingerprint'] !=
          _stableCacheKey(_documentText)) {
        return null;
      }
      final rawEntries = decoded['entries'];
      if (rawEntries is! List) return null;

      final entries = <DocumentTableOfContentsEntry>[];
      for (final rawEntry in rawEntries) {
        if (rawEntry is! Map) continue;
        final title = rawEntry['title'];
        final chunkIndex = rawEntry['chunkIndex'];
        final level = rawEntry['level'];
        if (title is! String || chunkIndex is! num) continue;
        final normalizedIndex = chunkIndex.toInt();
        if (normalizedIndex < 0 || normalizedIndex >= _chunks.length) continue;
        entries.add(
          DocumentTableOfContentsEntry(
            title: title,
            chunkIndex: normalizedIndex,
            level: level is num ? level.toInt() : 0,
          ),
        );
      }
      return entries.isEmpty ? null : entries;
    } catch (e) {
      dev.log('DocumentReaderScreen: cache indice EPUB ignorata: $e');
      return null;
    }
  }

  Future<void> _writeCachedEpubIndex(
    String sourcePath,
    List<DocumentTableOfContentsEntry> entries,
  ) async {
    try {
      final cacheFile = await _epubIndexCacheFile(sourcePath);
      final payload = <String, dynamic>{
        'cacheVersion': _epubIndexCacheVersion,
        'chunksLength': _chunks.length,
        'documentTextLength': _documentText.length,
        'documentTextFingerprint': _stableCacheKey(_documentText),
        'entries': entries
            .map(
              (entry) => <String, dynamic>{
                'title': entry.title,
                'chunkIndex': entry.chunkIndex,
                'level': entry.level,
              },
            )
            .toList(),
      };
      await cacheFile.writeAsString(jsonEncode(payload), flush: true);
    } catch (e) {
      dev.log('DocumentReaderScreen: impossibile salvare cache indice EPUB: $e');
    }
  }

  Future<List<DocumentTableOfContentsEntry>?> _readCanonicalEpubIndex(
    String sourcePath,
    String originalText,
    List<String> originalChunks,
  ) async {
    try {
      final cacheFile = await _canonicalEpubIndexCacheFile(
        sourcePath,
        originalText,
        originalChunks,
      );
      if (!await cacheFile.exists()) return null;
      final decoded = jsonDecode(await cacheFile.readAsString());
      if (decoded is! Map<String, dynamic>) return null;
      if (decoded['cacheVersion'] != _canonicalEpubIndexCacheVersion) {
        return null;
      }
      if (decoded['chunksLength'] != originalChunks.length) return null;
      if (decoded['documentTextFingerprint'] != _stableCacheKey(originalText)) {
        return null;
      }
      final rawEntries = decoded['entries'];
      if (rawEntries is! List) return null;

      final entries = <DocumentTableOfContentsEntry>[];
      for (final rawEntry in rawEntries) {
        if (rawEntry is! Map) continue;
        final title = rawEntry['title'];
        final chunkIndex = rawEntry['chunkIndex'];
        final level = rawEntry['level'];
        if (title is! String || chunkIndex is! num) continue;
        final normalizedIndex = chunkIndex.toInt();
        if (normalizedIndex < 0 || normalizedIndex >= originalChunks.length) {
          continue;
        }
        entries.add(
          DocumentTableOfContentsEntry(
            title: title,
            chunkIndex: normalizedIndex,
            level: level is num ? level.toInt() : 0,
          ),
        );
      }
      return entries.isEmpty ? null : entries;
    } catch (e) {
      dev.log('DocumentReaderScreen: cache indice EPUB canonico ignorata: $e');
      return null;
    }
  }

  Future<void> _writeCanonicalEpubIndex(
    String sourcePath,
    String originalText,
    List<String> originalChunks,
    List<DocumentTableOfContentsEntry> entries,
  ) async {
    try {
      final cacheFile = await _canonicalEpubIndexCacheFile(
        sourcePath,
        originalText,
        originalChunks,
      );
      final payload = <String, dynamic>{
        'cacheVersion': _canonicalEpubIndexCacheVersion,
        'chunksLength': originalChunks.length,
        'documentTextFingerprint': _stableCacheKey(originalText),
        'entries': entries
            .map(
              (entry) => <String, dynamic>{
                'title': entry.title,
                'chunkIndex': entry.chunkIndex,
                'level': entry.level,
              },
            )
            .toList(),
      };
      await cacheFile.writeAsString(jsonEncode(payload), flush: true);
    } catch (e) {
      dev.log(
        'DocumentReaderScreen: impossibile salvare cache indice EPUB canonico: $e',
      );
    }
  }

  Future<File> _canonicalEpubIndexCacheFile(
    String sourcePath,
    String originalText,
    List<String> originalChunks,
  ) async {
    final sourceFile = File(sourcePath);
    final stat = await sourceFile.stat();
    final cacheKey = _stableCacheKey(
      [
        'canonical',
        sourceFile.absolute.path,
        stat.size.toString(),
        stat.modified.millisecondsSinceEpoch.toString(),
        originalText.length.toString(),
        _stableCacheKey(originalText),
        originalChunks.length.toString(),
        _maxChunkChars.toString(),
        _canonicalEpubIndexCacheVersion.toString(),
      ].join('|'),
    );
    final cacheDir = await AppCacheService.directory(
      AppCacheService.epubIndexFolder,
    );
    return File('${cacheDir.path}/canonical_$cacheKey.json');
  }

  Future<File> _epubIndexCacheFile(String sourcePath) async {
    final sourceFile = File(sourcePath);
    final stat = await sourceFile.stat();
    final cacheKey = _stableCacheKey(
      [
        sourceFile.absolute.path,
        stat.size.toString(),
        stat.modified.millisecondsSinceEpoch.toString(),
        _documentText.length.toString(),
        _stableCacheKey(_documentText),
        _chunks.length.toString(),
        _maxChunkChars.toString(),
        _epubIndexCacheVersion.toString(),
      ].join('|'),
    );
    final cacheDir = await AppCacheService.directory(
      AppCacheService.epubIndexFolder,
    );
    return File('${cacheDir.path}/$cacheKey.json');
  }

  String _stableCacheKey(String value) {
    const fnvPrime = 16777619;
    var hash = 2166136261;
    for (final unit in utf8.encode(value)) {
      hash ^= unit;
      hash = (hash * fnvPrime) & 0xFFFFFFFF;
    }
    return hash.toRadixString(16).padLeft(8, '0');
  }


  void _openChunkAt(int index) {
    if (index < 0 || index >= _chunks.length) return;
    setState(() {
      _focusedChunkIndex = index;
      _playingChunkIndex = index;
    });
    unawaited(_focusChunk(index));
  }

  // ---------------------------------------------------------------------------
  // TTS
  // ---------------------------------------------------------------------------

  Future<String> _voice() async {
    final configured = await _settings.loadTtsVoice();
    if (configured.trim().isNotEmpty) return configured;
    return 'it-IT-IsabellaNeural';
  }

  Future<void> _startReading({bool restartSleepTimer = true}) async {
    if (_chunks.isEmpty) {
            showStatusMessage(context, AppLocalizations.of(context).noTextToRead);
      return;
    }

    final readingToken = ++_readingToken;
    _speaking = true;
    _ttsPaused = false;
    _playingChunkIndex = -1;
    _ttsStatus = null;

    try {
      final engine = await _settings.loadTtsEngine();
      if (!mounted) return;
      if (engine == 'libra' && !await ensureLibraVoices(context)) {
        if (mounted && readingToken == _readingToken) setState(() => _speaking = false);
        return;
      }
      if (!mounted) return;
      if (engine == 'gemini' && !await ensureGeminiTtsKey(context)) return;
      if (!mounted || readingToken != _readingToken) return;
      final dictionaryEntries = await _voiceDictionary.loadEntries();
      _activeTtsEngine = engine;
      _startReadingSleepTimerIfNeeded(restart: restartSleepTimer);
      final startIndex = _activeDocumentPositionIndex;

      if (engine == 'system') {
        if (Platform.isIOS) {
          try {
            await _ttsCommands.invokeMethod('setupMagicTap', _currentDoc.name);
          } catch (e) {
            dev.log('DocumentReaderScreen: Errore setupMagicTap $e');
          }
          await _setMagicTapPlaying(true);
        }
        await _configureSystemTtsAudioSession();
        await _flutterTts.awaitSpeakCompletion(true);
        if (Platform.isIOS) {
          await _flutterTts.setSharedInstance(true);
          await _flutterTts.autoStopSharedSession(false);
        }
        final speed = await _settings.loadTtsSpeed();
        _ttsSpeed = speed;
        final pitch = await _settings.loadTtsPitch();
        await _flutterTts.setSpeechRate(speed * 0.5);
        await _flutterTts.setPitch(pitch);

        final sysLang = await _settings.loadSystemTtsLanguage();
        final sysVoice = await _settings.loadSystemTtsVoice();

        if (sysVoice != null) {
          await _flutterTts.setVoice({"name": sysVoice, "locale": sysLang});
        } else {
          await _flutterTts.setLanguage(sysLang);
        }

        for (var i = startIndex; i < _chunks.length; i++) {
          if (!mounted || !_speaking || readingToken != _readingToken) break;

          while (_ttsPaused) {
            await Future.delayed(const Duration(milliseconds: 100));
            if (!mounted || !_speaking || readingToken != _readingToken) break;
          }
          if (!mounted || !_speaking || readingToken != _readingToken) break;

          final textToSpeak =
              _voiceDictionary.applyToText(_chunks[i], dictionaryEntries);
          final speaking = _flutterTts.speak(textToSpeak);
          if (mounted) {
            setState(() {
              _focusedChunkIndex = i;
              _playingChunkIndex = i;
            });
            _scrollToChunk(i);
          }
          await speaking;
        }
        await _flutterTts.stop();
      } else if (engine == 'libra') {
        Iterable<(int, String)> sentences() sync* {
          for (var i = startIndex; i < _chunks.length; i++) {
            final text = _voiceDictionary.applyToText(_chunks[i], dictionaryEntries);
            for (final part in libraReadingUtterances(text, 14)) {
              yield (i, part);
            }
          }
        }
        await playLibraReading(
          playlist: true,
          sentences: sentences(), voice: await _voice(), tts: _tts, audio: _audio,
          title: _currentDoc.name,
          active: () => mounted && _speaking && readingToken == _readingToken,
          paused: () => _ttsPaused,
          onStarted: (index) {
            setState(() {
              _focusedChunkIndex = index;
              _playingChunkIndex = index;
            });
            _scrollToChunk(index);
          },
        );
      } else {
        final voice = await _voice();
        final controller = StreamController<File>();
        _edgeFileController = controller;
        Object? generationError;
        const initialBufferChunks = 2;
        final queuedChunkIndices = <int>[];

        final generation = Future<void>(() async {
          for (var i = startIndex; i < _chunks.length; i++) {
            if (!mounted || !_speaking || readingToken != _readingToken) {
              break; // Ferma la generazione se l'utente preme stop
            }
            final textToSpeak =
                _voiceDictionary.applyToText(_chunks[i], dictionaryEntries);
            if (!EdgeTtsRetry.isTextUsable(textToSpeak)) {
              continue;
            }
            // Un retry rigenera esclusivamente _chunks[i]: i file gia'
            // consegnati al controller non vengono mai reinseriti.
            final file = await EdgeTtsRetry.run(
              retryUntilCancelled: true,
              generate: () => _tts.speakToFile(
                text: textToSpeak,
                voice: voice,
              ),
              isActive: () => mounted &&
                  _speaking &&
                  readingToken == _readingToken &&
                  !controller.isClosed,
              onRetry: (retry, delay, error) => dev.log(
                'DocumentReaderScreen: Edge TTS chunk ${i + 1} retry '
                '$retry/illimitati tra ${delay.inMilliseconds}ms: $error',
              ),
            );
            if (file == null) break;
            if (!controller.isClosed &&
                mounted &&
                _speaking &&
                readingToken == _readingToken) {
              queuedChunkIndices.add(i);
              controller.add(file);
            }
          }
          if (!controller.isClosed) await controller.close();
        }).catchError((e) async {
          generationError = e;
          if (!controller.isClosed) await controller.close();
        });

        if (mounted && _speaking) {
          await _audio.playFileStreamSequentially(
            controller.stream,
            sessionType: AudioSessionType.playback,
            title: _currentDoc.name,
            initialBufferCount: initialBufferChunks,
            isPaused: () => _ttsPaused,
            onChunkStarted: (index, file) {
              final chunkIndex = queuedChunkIndices[index];
              if (mounted && readingToken == _readingToken) {
                setState(() {
                  _focusedChunkIndex = chunkIndex;
                  _playingChunkIndex = chunkIndex;
                });
                _scrollToChunk(chunkIndex);
              }
            },
          );
        }
        if (!controller.isClosed) await controller.close();
        await generation;
        if (_edgeFileController == controller) {
          _edgeFileController = null;
        }
        if (readingToken != _readingToken) return;
        if (generationError != null) throw Exception(generationError);
      }

      if (!mounted) return;
      if (readingToken != _readingToken) return;

      if (Platform.isIOS && engine == 'system') {
        try {
          await _ttsCommands.invokeMethod('clearMagicTap');
        } catch (_) {}
      }

      _cancelReadingSleepTimer();
      setState(() {
        _playingChunkIndex = -1;
        _speaking = false;
        _ttsPaused = false;
        _activeTtsEngine = null;
        _ttsStatus = null;
      });
    } catch (e) {
      dev.log('DocumentReaderScreen TTS error: $e');
      await AppLogger.log('Errore avvio TTS: $e');
      if (!mounted) return;
      if (readingToken != _readingToken) return;
      setState(() {
        _playingChunkIndex = -1;
        final l10n = AppLocalizations.of(context);
        _ttsStatus = '${l10n.ttsError}: ${l10n.technicalErrorGeneric}';
        _activeTtsEngine = null;
      });
            final l10n = AppLocalizations.of(context);
      showStatusMessage(context, '${l10n.ttsError}: ${l10n.technicalErrorGeneric}');
    } finally {
      if (mounted && readingToken == _readingToken) {
        setState(() => _speaking = false);
      }
    }
  }

  late final _flutterTts = AccessibleReadingTts(audio: _audio);

  Future<void> _configureSystemTtsAudioSession() async {
    if (!Platform.isIOS) return;

    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.speech());
    await _flutterTts.setIosAudioCategory(
      IosTextToSpeechAudioCategory.playback,
      [
        IosTextToSpeechAudioCategoryOptions.allowBluetooth,
        IosTextToSpeechAudioCategoryOptions.allowBluetoothA2DP,
        IosTextToSpeechAudioCategoryOptions.mixWithOthers,
      ],
      IosTextToSpeechAudioMode.defaultMode,
    );
    await session.setActive(true);
  }

  Future<void> _setMagicTapPlaying(bool playing) async {
    if (!Platform.isIOS) return;
    try {
      await _ttsCommands.invokeMethod('setMagicTapPlaying', playing);
    } catch (e) {
      dev.log('DocumentReaderScreen: errore setMagicTapPlaying $playing: $e');
    }
  }

  void _cancelReadingSleepTimer() {
    _readingSleepTimer?.cancel();
    _readingSleepTimer = null;
  }

  void _startReadingSleepTimerIfNeeded({required bool restart}) {
    if (!restart) return;
    _cancelReadingSleepTimer();
    final minutes = _documentReadingSleepTimerMinutes;
    if (minutes <= 0) return;
    _readingSleepTimer = Timer(Duration(minutes: minutes), () {
      _readingSleepTimer = null;
      unawaited(_stopReading(fromSleepTimer: true));
    });
  }

  int? _currentReadingBookmarkIndex() {
    final index = _playingChunkIndex >= 0
        ? _playingChunkIndex
        : _bookmarkIndex.clamp(0, _chunks.length - 1);
    if (index < 0 || index >= _chunks.length) return null;
    return index;
  }

  Future<void> _saveSleepTimerBookmarkFromPlayback() async {
    final index = _currentReadingBookmarkIndex();
    if (index == null) return;
    await _saveAutomaticBookmark(index);
  }

  Future<void> _stopReading({bool fromSleepTimer = false}) async {
    _tts.cancelGeminiSpeech();
    _readingToken += 1;
    if (!fromSleepTimer) {
      _cancelReadingSleepTimer();
    }
    final l10n = AppLocalizations.of(context);
    final edgeController = _edgeFileController;
    _edgeFileController = null;
    final stopAudio = _audio.stop();
    final stopTts = _flutterTts.stop();
    if (edgeController != null && !edgeController.isClosed) {
      await edgeController.close();
    }
    final statusMessage = fromSleepTimer
        ? l10n.documentReadingSleepTimerStopped
        : l10n.readingStopped;
    setState(() {
      _speaking = false;
      _ttsPaused = false;
      _ttsStatus = statusMessage;
    });
    await stopAudio;
    await stopTts;
    if (fromSleepTimer) {
      await _saveSleepTimerBookmarkFromPlayback();
    } else {
      await _saveAutomaticBookmarkFromPlayback();
    }
    if (Platform.isIOS && _activeTtsEngine == 'system') {
      try {
        await _ttsCommands.invokeMethod('clearMagicTap');
      } catch (_) {}
    }
    // Aggiorna subito la UI per un feedback immediato
    setState(() {
      _activeTtsEngine = null;
      _playingChunkIndex = -1;
    });
    if (fromSleepTimer && mounted) {
      showStatusMessage(context, statusMessage);
    }
  }

  Future<void> _saveAutomaticBookmarkFromPlayback() async {
    if (_playingChunkIndex < 0 || _playingChunkIndex >= _chunks.length) {
      return;
    }
    if (!await _settings.isAutoBookmarkEnabled()) {
      return;
    }
    await _saveAutomaticBookmark(_playingChunkIndex);
  }

  // ---------------------------------------------------------------------------
  // Selezione multipla dei paragrafi
  // ---------------------------------------------------------------------------

  void _announceParagraphSelection(String message) {
    _paragraphSelectionAnnouncementTimer?.cancel();
    _paragraphSelectionAnnouncementTimer = Timer(
      const Duration(milliseconds: 120),
      () {
        if (!mounted) return;
        announceStatusMessage(context, message);
      },
    );
  }

  void _startParagraphSelection(int index) {
    if (_speaking || index < 0 || index >= _chunks.length) return;
    final l10n = AppLocalizations.of(context);
    setState(() {
      _paragraphSelectionMode = true;
      _selectedParagraphIndexes
        ..clear()
        ..add(index);
    });
    showStatusMessage(
      context,
      l10n.documentParagraphSelectionStarted,
    );
  }

  void _toggleParagraphSelection(int index) {
    if (!_paragraphSelectionMode || index < 0 || index >= _chunks.length) {
      return;
    }
    final l10n = AppLocalizations.of(context);
    late final bool selected;
    setState(() {
      if (_selectedParagraphIndexes.contains(index)) {
        _selectedParagraphIndexes.remove(index);
        selected = false;
      } else {
        _selectedParagraphIndexes.add(index);
        selected = true;
      }
    });
    final count = _selectedParagraphIndexes.length;
    _announceParagraphSelection(
      selected
          ? l10n.documentParagraphSelectedAnnouncement(count)
          : l10n.documentParagraphDeselectedAnnouncement(count),
    );
  }

  void _exitParagraphSelection({bool announce = true}) {
    if (!_paragraphSelectionMode) return;
    _paragraphSelectionAnnouncementTimer?.cancel();
    setState(() {
      _paragraphSelectionMode = false;
      _selectedParagraphIndexes.clear();
    });
    if (announce) {
      showStatusMessage(
        context,
        AppLocalizations.of(context).documentParagraphSelectionExited,
      );
    }
  }

  int _remapIndexAfterParagraphDeletion(
    int oldIndex,
    List<int> deletedIndexes,
    int newLength,
  ) {
    if (newLength <= 0) return 0;
    final removedBefore =
        deletedIndexes.where((index) => index < oldIndex).length;
    final candidate = oldIndex - removedBefore;
    return candidate.clamp(0, newLength - 1).toInt();
  }

  List<int> _remapBookmarksAfterParagraphDeletion(
    List<int> deletedIndexes,
    int newLength,
  ) {
    if (newLength <= 0) return const <int>[];
    final deleted = deletedIndexes.toSet();
    final remapped = <int>{};
    for (final oldIndex in _bookmarkIndexes) {
      if (deleted.contains(oldIndex)) continue;
      remapped.add(
        _remapIndexAfterParagraphDeletion(
          oldIndex,
          deletedIndexes,
          newLength,
        ),
      );
    }
    final result = remapped.toList()..sort();
    return List<int>.unmodifiable(result);
  }

  Future<void> _deleteSelectedParagraphs() async {
    if (!_paragraphSelectionMode || _selectedParagraphIndexes.isEmpty) return;
    final l10n = AppLocalizations.of(context);
    final count = _selectedParagraphIndexes.length;
    final confirmed = await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder: (dialogContext) => AlertDialog(
            title: Text(l10n.documentDeleteSelectedParagraphs),
            content: Text(
              l10n.documentDeleteSelectedParagraphsConfirmation(count),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: Text(l10n.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: Text(l10n.deleteItem),
              ),
            ],
          ),
        ) ??
        false;
    if (!confirmed || !mounted) return;

    final deletedIndexes = _selectedParagraphIndexes.toList()..sort();
    final deletedSet = deletedIndexes.toSet();
    _ensureChunkAccessibilityIds();
    final oldAccessibilityIds =
        List<String>.from(_chunkAccessibilityIds, growable: false);
    final firstDeletedIndex = deletedIndexes.first;

    // Prefer the paragraph that was immediately after the deleted block. If
    // there is none, fall back to the nearest surviving paragraph before it.
    // The target is an ID, not an index, so removing rows cannot silently
    // redirect VoiceOver to a different paragraph.
    String? nextFocusId;
    for (var i = firstDeletedIndex + 1; i < oldAccessibilityIds.length; i++) {
      if (!deletedSet.contains(i)) {
        nextFocusId = oldAccessibilityIds[i];
        break;
      }
    }
    if (nextFocusId == null) {
      for (var i = firstDeletedIndex - 1; i >= 0; i--) {
        if (!deletedSet.contains(i)) {
          nextFocusId = oldAccessibilityIds[i];
          break;
        }
      }
    }

    final updatedChunks = <String>[
      for (var i = 0; i < _chunks.length; i++)
        if (!deletedSet.contains(i)) _chunks[i],
    ];
    final updatedAccessibilityIds = <String>[
      for (var i = 0; i < oldAccessibilityIds.length; i++)
        if (!deletedSet.contains(i)) oldAccessibilityIds[i],
    ];
    final newText = updatedChunks.join('\n\n');
    final newBookmarkIndexes = _remapBookmarksAfterParagraphDeletion(
      deletedIndexes,
      updatedChunks.length,
    );
    final oldAutomaticBookmark =
        _storedAutomaticBookmarkIndexForDocumentSave();
    final newAutomaticBookmark = _remapIndexAfterParagraphDeletion(
      oldAutomaticBookmark,
      deletedIndexes,
      updatedChunks.length,
    );
    final nextFocusIndex = nextFocusId == null
        ? -1
        : updatedAccessibilityIds.indexOf(nextFocusId);

    try {
      final library = DocumentLibraryService();
      final editedPath = await library.saveEditedText(_currentDoc, newText);
      final newDoc = DocumentItem(
        id: _currentDoc.id,
        name: _currentDoc.name,
        path: _currentDoc.path,
        extension: _currentDoc.extension,
        addedAt: _currentDoc.addedAt,
        bookmarkIndex: newAutomaticBookmark,
        bookmarkIndexes: newBookmarkIndexes,
        editedTextPath: editedPath,
        isTemporary: _currentDoc.isTemporary,
        isFolder: _currentDoc.isFolder,
        parentId: _currentDoc.parentId,
      );

      if (!_currentDoc.isTemporary) {
        await library.load();
        await library.update(newDoc);
      }
      if (!mounted) return;

      setState(() {
        _currentDoc = newDoc;
        _usingEditedText = true;
        _documentText = newText;
        _chunks = updatedChunks;
        _chunkAccessibilityIds = updatedAccessibilityIds;
        // Gli indici EPUB caricati contengono posizioni nei chunk: dopo una
        // modifica del testo vanno rimappati al prossimo tap su Indice.
        _documentIndex = const <DocumentTableOfContentsEntry>[];
        _bookmarkIndexes = newBookmarkIndexes;
        _bookmarkIndex = newAutomaticBookmark;
        _hasBookmark = updatedChunks.isNotEmpty && newAutomaticBookmark > 0;
        _focusedChunkIndex = nextFocusIndex;
        _playingChunkIndex = -1;
        _paragraphSelectionMode = false;
        _selectedParagraphIndexes.clear();
        _rebuildRemainingReadingEstimateCache();
      });

      if (nextFocusIndex >= 0 && nextFocusId != null) {
        await WidgetsBinding.instance.endOfFrame;
        if (!mounted) return;
        if (useSharedAccessibleViewModel) {
          await _accessibleDocumentListController
              .focusToReturnAfterStructureChange(
            nextFocusId,
            animated: false,
          );
          _docLog(
            'DOC_DELETE accessibility focus restored id=$nextFocusId '
            'index=$nextFocusIndex deleted=${deletedIndexes.length}',
          );
        } else {
          _scrollToChunk(nextFocusIndex);
        }
      }
      if (!mounted) return;
      showStatusMessage(
        context,
        l10n.documentSelectedParagraphsDeleted(count),
      );
    } catch (error) {
      dev.log(
        'DocumentReaderScreen: errore eliminazione paragrafi: $error',
      );
      if (!mounted) return;
      showStatusMessage(context, '${l10n.saveError}: ${l10n.technicalErrorGeneric}');
    }
  }

  // ---------------------------------------------------------------------------
  // Modifica paragrafo singolo
  // ---------------------------------------------------------------------------

  /// Apre un dialog per modificare solo il paragrafo [index].
  /// Dopo la conferma, aggiorna il chunk in memoria e salva immediatamente
  /// su file senza uscire dalla modalità di lettura.
  Future<void> _editParagraph(int index) async {
    if (index < 0 || index >= _chunks.length) return;

    // Editing is an explicit navigation action on this paragraph. Record it
    // here as well as in the accessibility-focus callback so a delayed or
    // missing VoiceOver focus notification can never leave the saved bookmark
    // armed as a future initial-focus target during the editor rebuild.
    _initialBookmarkFocusIndex = -1;
    _focusedChunkIndex = index;

    _ensureChunkAccessibilityIds();
    final originalAccessibilityIds =
        List<String>.from(_chunkAccessibilityIds, growable: false);
    final editedParagraphId = originalAccessibilityIds[index];
    final previousParagraphId =
        index > 0 ? originalAccessibilityIds[index - 1] : null;
    final nextParagraphId = index + 1 < originalAccessibilityIds.length
        ? originalAccessibilityIds[index + 1]
        : null;
    final originalParagraphLength = _chunks[index].length;
    final originalChunkCount = _chunks.length;
    final controller = TextEditingController(text: _chunks[index]);
    final edited = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context).editParagraph),
          content: SizedBox(
            width: double.maxFinite,
            child: Semantics(
              label: AppLocalizations.of(context).editParagraphTextField,
              child: TextField(
                controller: controller,
                autofocus: true,
                keyboardType: TextInputType.multiline,
                maxLines: 12,
                minLines: 6,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  hintText: AppLocalizations.of(context).editParagraphHint,
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(AppLocalizations.of(context).cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, controller.text),
              child: Text(AppLocalizations.of(context).applyAndSave),
            ),
          ],
        );
      },
    );
    controller.dispose();

    if (edited == null || !mounted) return;

    // L'utente vuole che un invio (\n) spezzi il paragrafo.
    // Convertiamo eventuali \n o \r\n in doppi a capo per farli riconoscere dal TTS.
    final normalized = edited.replaceAll('\r\n', '\n');
    final finalEdited = normalized.replaceAll(RegExp(r'\n+'), '\n\n');
    final updatedChunks = List<String>.from(_chunks)..[index] = finalEdited;

    // Ricostruisce il testo separando i vecchi chunk correttamente.
    final newText = updatedChunks.join('\n\n');
    final rebuiltChunks = _splitTextForDocumentDisplay(newText);
    final paragraphDeleted = finalEdited.trim().isEmpty;
    final rebuiltAccessibilityIds = _chunkAccessibilityIdsAfterSingleEdit(
      oldIds: originalAccessibilityIds,
      editedIndex: index,
      newLength: rebuiltChunks.length,
      paragraphDeleted: paragraphDeleted,
    );
    final preferredFocusId = paragraphDeleted
        ? (nextParagraphId ?? previousParagraphId)
        : editedParagraphId;

    // Salva su file
    try {
      final lib = DocumentLibraryService();
      final editedPath = await lib.saveEditedText(_currentDoc, newText);

      // 4. Aggiorna l'elemento DocumentItem
      final newDoc = DocumentItem(
        id: _currentDoc.id,
        name: _currentDoc.name,
        path: _currentDoc.path,
        extension: _currentDoc.extension,
        addedAt: _currentDoc.addedAt,
        bookmarkIndex: _storedAutomaticBookmarkIndexForDocumentSave(),
        bookmarkIndexes: _bookmarkIndexes,
        editedTextPath: editedPath,
        isTemporary: _currentDoc.isTemporary,
        isFolder: _currentDoc.isFolder,
        parentId: _currentDoc.parentId,
      );

      setState(() {
        _currentDoc = newDoc;
        _usingEditedText = true;
      });

      if (!_currentDoc.isTemporary) {
        await lib.load();
        await lib.update(newDoc);
      }
      dev.log(
          'DocumentReaderScreen: DocumentItem aggiornato con editedTextPath');

      if (!mounted) return;
      // Aggiorna stato: testo e chunk (la lettura riparte dall'inizio se necessario).
      // Manteniamo lo stesso id accessibile del paragrafo modificato: il focus
      // VoiceOver deve restare dov'è, ma UIKit deve ricevere il nuovo testo.
      var restoredFocusIndex = index;
      var paragraphStructureChanged = false;
      String? restoredFocusId;
      setState(() {
        _documentText = newText;
        _chunks = rebuiltChunks;
        _chunkAccessibilityIds = rebuiltAccessibilityIds;
        // Una voce dell'indice già caricata può puntare a un vecchio indice
        // numerico dopo split/merge dei chunk. Forziamo la rimappatura dalla
        // struttura dell'EPUB originale alla prossima apertura dell'Indice.
        _documentIndex = const <DocumentTableOfContentsEntry>[];
        paragraphStructureChanged = _chunks.length != originalChunkCount;
        if (_chunks.isNotEmpty) {
          final preferredIndex = preferredFocusId == null
              ? -1
              : _chunkAccessibilityIds.indexOf(preferredFocusId);
          restoredFocusIndex = preferredIndex >= 0
              ? preferredIndex
              : index.clamp(0, _chunks.length - 1).toInt();
          restoredFocusId = _chunkAccessibilityIds[restoredFocusIndex];
          _focusedChunkIndex = restoredFocusIndex;
        } else {
          restoredFocusIndex = -1;
          restoredFocusId = null;
          _focusedChunkIndex = -1;
        }
        // Never let a saved bookmark become an initial-focus candidate again
        // just because editing rebuilt the document accessibility model.
        _initialBookmarkFocusIndex = -1;
        // Chiavi gestite da AutoScrollTag
      });

      // UniversalAccessibleList invia il nuovo modello a UIKit durante il
      // rebuild. Aspettiamo che quel frame sia terminato e poi riconfiguriamo
      // esplicitamente la cella già focalizzata. Il bridge nativo aggiorna la
      // accessibilityLabel in-place e, se VoiceOver è ancora su quella cella,
      // pubblica layoutChanged sulla STESSA cella: nessun salto al segnalibro
      // e nessun flick avanti/indietro necessario per leggere il testo nuovo.
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted) return;
      if (restoredFocusIndex >= 0 && restoredFocusId != null) {
        final refreshedParagraphId = restoredFocusId!;
        _docLog(
          'DOC_EDIT refresh accessibility row id=$refreshedParagraphId '
          'oldChars=$originalParagraphLength newChars=${finalEdited.length} '
          'deleted=$paragraphDeleted '
          'nativeAttached=${_accessibleDocumentListController.hasAttachedNativeRenderer}',
        );
        await _accessibleDocumentListController.refreshAccessibilityRow(
          refreshedParagraphId,
        );
        if (!mounted) return;

        // Closing the paragraph editor is a focus-return transition, not a new
        // document entry. Explicitly restore the edited paragraph after the
        // rebuilt model has committed instead of relying on VoiceOver to keep
        // its old cell reference alive. This also recovers the rare state in
        // which VoiceOver lands at the first row and then treats it as the end
        // of the accessibility traversal until the document is reopened.
        if (paragraphStructureChanged) {
          await _accessibleDocumentListController
              .focusToReturnAfterStructureChange(
            refreshedParagraphId,
            animated: false,
          );
        } else {
          await _accessibleDocumentListController.focusToReturn(
            refreshedParagraphId,
            animated: false,
          );
        }
        _docLog(
          'DOC_EDIT accessibility focus restored id=$refreshedParagraphId '
          'structureChanged=$paragraphStructureChanged',
        );
      }

      if (!mounted) return;
      showStatusMessage(
        context,
        AppLocalizations.of(context).textEditedAndSaved,
      );
    } catch (e) {
      dev.log('DocumentReaderScreen: Errore fatale durante il salvataggio: $e');
      if (!mounted) return;
            final l10n = AppLocalizations.of(context);
      showStatusMessage(context, '${l10n.saveError}: ${l10n.technicalErrorGeneric}');
    }
  }

  Future<void> _copyTemporaryDocumentToClipboard() async {
    if (!_currentDoc.isTemporary || _documentText.isEmpty) return;
    final l10n = AppLocalizations.of(context);
    await Clipboard.setData(ClipboardData(text: _documentText));
    if (!mounted) return;
    showStatusMessage(context, l10n.textCopiedToClipboard);
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  Future<void> _togglePlayPause() async {
    if (_paragraphSelectionMode) return;
    if (!_speaking) {
      await _startReading();
    } else if (_ttsPaused) {
      await _resumeReading();
    } else {
      await _pauseReading();
    }
  }

  Future<void> _pauseReading() async {
    if (!_speaking || _ttsPaused) return;

    if (_activeTtsEngine == 'system') {
      if (mounted) {
        setState(() => _ttsPaused = true);
      }
      await _flutterTts.pause();
      await _setMagicTapPlaying(false);
      await _saveAutomaticBookmarkFromPlayback();
      return;
    }

    if (mounted) setState(() => _ttsPaused = true);
    await _audio.pause();
    await _saveAutomaticBookmarkFromPlayback();
  }

  Future<void> _resumeReading() async {
    if (!_speaking || !_ttsPaused) return;

    if (_activeTtsEngine == 'system') {
      if (mounted) setState(() => _ttsPaused = false);
      await _setMagicTapPlaying(true);
      unawaited(
        _flutterTts.speak('').catchError((Object error) {
          dev.log('DocumentReaderScreen system TTS resume error: $error');
          return null;
        }),
      );
      return;
    }

    if (mounted) setState(() => _ttsPaused = false);
    await _audio.resumeSequentialPlayback();
  }

  int get _activeDocumentPositionIndex {
    if (_chunks.isEmpty) return 0;
    if (_speaking &&
        _playingChunkIndex >= 0 &&
        _playingChunkIndex < _chunks.length) {
      return _playingChunkIndex;
    }
    if (_focusedChunkIndex >= 0 && _focusedChunkIndex < _chunks.length) {
      return _focusedChunkIndex;
    }
    if (_playingChunkIndex >= 0 && _playingChunkIndex < _chunks.length) {
      return _playingChunkIndex;
    }
    return _bookmarkIndex.clamp(0, _chunks.length - 1).toInt();
  }

  void _rebuildRemainingReadingEstimateCache() {
    if (_chunks.isEmpty) {
      _remainingWordsFromChunk = const <int>[];
      return;
    }

    final counts = List<int>.filled(_chunks.length, 0);
    var runningTotal = 0;
    for (var i = _chunks.length - 1; i >= 0; i--) {
      runningTotal += _estimatedWordCount(_chunks[i]);
      counts[i] = runningTotal;
    }
    _remainingWordsFromChunk = counts;
  }

  int _estimatedWordCount(String text) {
    final matches = RegExp(
      r"[\p{L}\p{N}]+(?:['’\-][\p{L}\p{N}]+)*",
      unicode: true,
    ).allMatches(text);
    return matches.length;
  }

  String? _documentRemainingReadingTimeLabel(AppLocalizations l10n) {
    if (_chunks.isEmpty || _remainingWordsFromChunk.isEmpty) return null;
    final index = _activeDocumentPositionIndex.clamp(0, _chunks.length - 1).toInt();
    if (index < 0 || index >= _remainingWordsFromChunk.length) return null;

    final remainingWords = _remainingWordsFromChunk[index];
    if (remainingWords <= 0) return null;

    // Stima volutamente semplice: circa 150 parole/minuto a velocità 1.0.
    // La velocità impostata dall'utente corregge la stima, ma resta una stima:
    // le voci reali possono variare per lingua, punteggiatura e lunghezza frasi.
    final speedFactor = _ttsSpeed.clamp(0.25, 3.0).toDouble();
    final wordsPerMinute = (150 * speedFactor).round().clamp(60, 450);
    final remainingMinutes = (remainingWords / wordsPerMinute).ceil();
    return _formatRemainingReadingTime(l10n, remainingMinutes);
  }

  String _formatRemainingReadingTime(AppLocalizations l10n, int minutes) {
    if (minutes <= 0) return l10n.documentRemainingLessThanOneMinute;
    if (minutes < 60) return l10n.documentRemainingMinutes(minutes);

    final hours = minutes ~/ 60;
    final restMinutes = minutes % 60;
    if (restMinutes == 0) return l10n.documentRemainingHours(hours);
    return l10n.documentRemainingHoursMinutes(hours, restMinutes);
  }

  int _indexForDocumentPercent(double percent) {
    if (_chunks.isEmpty) return 0;
    if (_chunks.length == 1) return 0;
    final roundedPercent = percent.round().clamp(0, 100);
    final maxIndex = _chunks.length - 1;
    return ((roundedPercent / 100) * maxIndex)
        .round()
        .clamp(0, maxIndex)
        .toInt();
  }

  double _percentForDocumentIndex(int index) {
    if (_chunks.isEmpty) return 0;
    if (_chunks.length == 1) return 100;
    final maxIndex = _chunks.length - 1;
    final clampedIndex = index.clamp(0, maxIndex).toInt();
    return ((clampedIndex / maxIndex) * 100).roundToDouble();
  }

  void _syncDocumentPositionFromAccessibilityFocus(int index) {
    _docLog('DOC_FOCUS accessibility focus event index=$index mounted=$mounted speaking=$_speaking paused=$_ttsPaused previous=$_focusedChunkIndex');
    if (!mounted || index < 0 || index >= _chunks.length) return;

    // The bookmark is only an entry point for a freshly opened document.
    // Once that paragraph has actually received accessibility focus, consume
    // the initial-focus request. Otherwise a later rebuild/re-attachment of
    // the shared renderer (for example after editing a paragraph and pressing
    // Apply) could incorrectly send UIKit back to the saved bookmark instead
    // of leaving VoiceOver at the user's current reading position. This is
    // renderer-neutral and also prevents the shared Flutter renderer from
    // reusing a stale initial focus on a later rebuild.
    if (_initialBookmarkFocusIndex >= 0) {
      _docLog(
        'DOC_FOCUS initial bookmark consumed initial=$_initialBookmarkFocusIndex current=$index',
      );
      _initialBookmarkFocusIndex = -1;
    }

    // Durante la lettura attiva lo slider deve seguire il TTS, non il focus VO.
    // Se la lettura è ferma o in pausa, invece il flick tra paragrafi aggiorna
    // la posizione corrente e quindi anche lo slider percentuale.
    if (_speaking && !_ttsPaused) return;
    if (_focusedChunkIndex == index) return;
    _focusedChunkIndex = index;
    // Updating the current VoiceOver paragraph must not rebuild and re-send
    // all document rows to the native table. Only the small position control
    // needs to refresh.
    _documentPositionRevision.value += 1;
  }

  void _seekDocumentToPercent(double percent) {
    if (_chunks.isEmpty) {
      _docLog('DOC_SCROLL slider seek ignored: no chunks percent=$percent');
      return;
    }
    final targetIndex = _indexForDocumentPercent(percent);
    final currentIndex = _activeDocumentPositionIndex;
    final positionChanged = targetIndex != currentIndex;
    final shouldRealignReading = _speaking && positionChanged;
    final shouldResumeReading = _speaking && !_ttsPaused;
    _docLog('DOC_SCROLL slider seek percent=$percent targetIndex=$targetIndex currentIndex=$currentIndex changed=$positionChanged speaking=$_speaking nativeAttached=${_accessibleDocumentListController.hasAttachedNativeRenderer}');
    if (!positionChanged && !_speaking) return;
    // Seeking changes the current reading/navigation position, not the saved
    // bookmark. Do not rebuild the whole document list while the position
    // slider owns VoiceOver focus: update only the position control and scroll
    // the native table without stealing accessibility focus from the slider.
    _focusedChunkIndex = targetIndex;
    if (_speaking) _playingChunkIndex = targetIndex;
    _documentPositionRevision.value += 1;
    _scrollToChunk(targetIndex);
    if (shouldRealignReading) {
      final seekToken = ++_documentSeekToken;
      unawaited(
        _realignReadingAfterDocumentSeek(
          targetIndex,
          seekToken,
          resumeReading: shouldResumeReading,
        ),
      );
    }
  }

  Future<void> _realignReadingAfterDocumentSeek(
    int targetIndex,
    int seekToken, {
    required bool resumeReading,
  }) async {
    if (targetIndex < 0 || targetIndex >= _chunks.length) return;

    final activeEngine = _activeTtsEngine;
    final edgeController = _edgeFileController;
    _edgeFileController = null;
    _readingToken += 1;

    try {
      await _audio.stop();
    } catch (e) {
      dev.log('DocumentReaderScreen: errore stop audio dopo slider: $e');
    }

    try {
      await _flutterTts.stop();
    } catch (e) {
      dev.log('DocumentReaderScreen: errore stop TTS dopo slider: $e');
    }

    if (edgeController != null && !edgeController.isClosed) {
      try {
        await edgeController.close();
      } catch (e) {
        dev.log('DocumentReaderScreen: errore chiusura stream Edge dopo slider: $e');
      }
    }

    if (Platform.isIOS && activeEngine == 'system') {
      try {
        await _ttsCommands.invokeMethod('clearMagicTap');
      } catch (_) {}
    }

    if (!mounted || seekToken != _documentSeekToken) return;

    setState(() {
      _focusedChunkIndex = targetIndex;
      _playingChunkIndex = targetIndex;
      _speaking = false;
      _ttsPaused = false;
      _ttsStatus = null;
      _activeTtsEngine = null;
    });

    if (resumeReading && mounted && seekToken == _documentSeekToken) {
      await _startReading(restartSleepTimer: false);
    }
  }

  void _seekDocumentByPercent(double delta) {
    final currentPercent = _documentProgressPercent.round();
    final targetPercent =
        (currentPercent + delta.round()).clamp(0, 100).toInt();
    if (targetPercent == currentPercent) return;
    _seekDocumentToPercent(targetPercent.toDouble());
  }

  double get _documentProgressPercent {
    if (_chunks.isEmpty) return 0;
    return _percentForDocumentIndex(_activeDocumentPositionIndex);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final doc = _currentDoc;
    final displayName = doc.displayName;
    final colorScheme = theme.colorScheme;

    return PopScope(
      canPop: !_paragraphSelectionMode,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop || !_paragraphSelectionMode) return;
        _exitParagraphSelection();
      },
      child: Scaffold(
        appBar: SonarpadAppBar(
          leading: _paragraphSelectionMode
              ? IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: l10n.documentExitParagraphSelection,
                  onPressed: () => _exitParagraphSelection(),
                )
              : null,
          title: Text(
            _paragraphSelectionMode
                ? l10n.documentParagraphSelectionCount(
                    _selectedParagraphIndexes.length,
                  )
                : displayName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          actions: [
            if (_paragraphSelectionMode)
              IconButton(
                icon: const Icon(Icons.delete),
                tooltip: l10n.documentDeleteSelectedParagraphs,
                onPressed: _selectedParagraphIndexes.isEmpty
                    ? null
                    : () => unawaited(_deleteSelectedParagraphs()),
              )
            else
              IconButton(
                icon: const Icon(Icons.search),
                tooltip: l10n.searchInDocument,
                onPressed: _chunks.isEmpty
                    ? null
                    : () => unawaited(_openDocumentSearch()),
              ),
          if (!_paragraphSelectionMode &&
              (_documentIndex.isNotEmpty ||
                  (_epubIndexSourcePath != null && _chunks.isNotEmpty)))
            ValueListenableBuilder<bool>(
              valueListenable: _documentIndexLoadingNotifier,
              builder: (context, loadingIndex, _) => IconButton(
                icon: loadingIndex
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.list_alt),
                tooltip: l10n.documentIndex,
                onPressed: loadingIndex
                    ? null
                    : () => unawaited(_openDocumentIndex()),
              ),
            ),
          if (!_paragraphSelectionMode && doc.isTemporary)
            IconButton(
              icon: const Icon(Icons.copy_all),
              tooltip: l10n.copyToClipboard,
              onPressed: _documentText.isEmpty
                  ? null
                  : () => unawaited(_copyTemporaryDocumentToClipboard()),
            ),
          if (!_paragraphSelectionMode && doc.isTemporary)
            IconButton(
              icon: const Icon(Icons.save),
              tooltip: l10n.saveInLibrary,
              onPressed: () async {
                final newDoc = DocumentItem(
                  id: doc.id,
                  name: doc.name,
                  path: doc.path,
                  extension: doc.extension,
                  addedAt: doc.addedAt,
                  bookmarkIndex: doc.bookmarkIndex,
                  bookmarkIndexes: doc.bookmarkIndexes,
                  editedTextPath: doc.editedTextPath,
                  isTemporary: false,
                  isFolder: doc.isFolder,
                  parentId: doc.parentId,
                );
                final lib = DocumentLibraryService();
                await lib.load();
                await lib.add(newDoc);
                setState(() {
                  _currentDoc = newDoc;
                });
                if (!context.mounted) return;
                                showStatusMessage(context, l10n.docSavedInLibrary);
              },
            ),
        ],
      ),
      body: SafeArea(
        child: _loadingText || _savingUnlockedPdf
            ? const Center(child: CircularProgressIndicator())
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (_pdfPassword != null && _pdfSourcePath != null)
                          OutlinedButton.icon(
                            key: const ValueKey('save_pdf_without_password'),
                            onPressed: _savePdfWithoutPassword,
                            icon: const Icon(Icons.save_alt),
                            label: Text(l10n.savePdfWithoutPassword),
                          ),
                        if (_ttsStatus != null) ...[
                          Text(_ttsStatus!),
                          const SizedBox(height: 12),
                        ],
                        FilledButton.icon(
                          onPressed:
                              _paragraphSelectionMode ? null : _togglePlayPause,
                          icon: Icon(!_speaking
                              ? Icons.volume_up
                              : (_ttsPaused ? Icons.play_arrow : Icons.pause)),
                          label: Text(!_speaking
                              ? l10n.startReading
                              : (_ttsPaused
                                  ? l10n.resumeReading
                                  : l10n.pauseReading)),
                        ),
                        const SizedBox(height: 8),
                        OutlinedButton.icon(
                          onPressed: _paragraphSelectionMode
                              ? null
                              : (_speaking ? () => _stopReading() : null),
                          icon: const Icon(Icons.stop),
                          label: Text(l10n.stopReading),
                        ),
                        if (_chunks.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          ValueListenableBuilder<int>(
                            valueListenable: _documentPositionRevision,
                            builder: (context, _, _) => _DocumentPositionSlider(
                              value: _documentProgressPercent,
                              label: l10n.documentPosition,
                              remainingTimeLabel:
                                  _documentRemainingReadingTimeLabel(l10n),
                              onChanged: _seekDocumentToPercent,
                              stepPercent: _documentSliderStepPercent,
                              onIncrease: () => _seekDocumentByPercent(
                                _documentSliderStepPercent.toDouble(),
                              ),
                              onDecrease: () => _seekDocumentByPercent(
                                -_documentSliderStepPercent.toDouble(),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  Expanded(
                    child: useSharedAccessibleViewModel
                        ? _buildSharedAccessibleDocumentText(l10n)
                        : Semantics(
                            label: l10n.documentTextLabel,
                            explicitChildNodes: true,
                            child: CustomScrollView(
                        controller: _scrollController,
                        scrollCacheExtent: const ScrollCacheExtent.pixels(
                            4000), // Precarica i blocchi successivi per VoiceOver
                        // BouncingScrollPhysics → flick naturale su iPhone
                        physics: const BouncingScrollPhysics(
                          parent: AlwaysScrollableScrollPhysics(),
                        ),
                        slivers: [
                          SliverPadding(
                            padding: const EdgeInsets.all(16),
                            sliver: SliverList(
                              delegate: SliverChildListDelegate([
                                // --- Intestazione ---
                                Row(
                                  children: [
                                    _ExtBadge(ext: doc.extension),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            displayName,
                                            style: theme.textTheme.titleMedium
                                                ?.copyWith(
                                                    fontWeight:
                                                        FontWeight.bold),
                                          ),
                                          Text(
                                            doc.extension.toUpperCase() +
                                                (doc.editedTextPath != null
                                                    ? ' (${l10n.modifiedInSonarpad})'
                                                    : ''),
                                            style: theme.textTheme.bodySmall
                                                ?.copyWith(
                                              color: doc.editedTextPath != null
                                                  ? Colors.orange.shade700
                                                  : null,
                                              fontWeight:
                                                  doc.editedTextPath != null
                                                      ? FontWeight.bold
                                                      : null,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                // Suggerimento modifica paragrafo (solo in lettura)
                                if (!_speaking && _chunks.isNotEmpty)
                                  Semantics(
                                    liveRegion: false,
                                    child: Text(
                                      _paragraphSelectionMode
                                          ? l10n.documentParagraphSelectionTapHint
                                          : l10n.documentReaderEditHint,
                                      style:
                                          theme.textTheme.bodySmall?.copyWith(
                                        color: colorScheme.outline,
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                  ),

                                const SizedBox(height: 24),
                                const Divider(),
                                const SizedBox(height: 8),

                                // --- Corpo documento ---
                                if (_loadError != null)
                                  Semantics(
                                    liveRegion: true,
                                    child: Text(
                                      _loadError!,
                                      style:
                                          theme.textTheme.bodyMedium?.copyWith(
                                        color: colorScheme.secondary,
                                      ),
                                    ),
                                  )
                                else if (_chunks.isNotEmpty)
                                  ..._buildChunkWidgets(
                                    theme,
                                    colorScheme,
                                    l10n,
                                  )
                                else if (_documentText.isEmpty &&
                                    _loadError == null)
                                  Text(
                                    l10n.noTextAvailableForDocument,
                                    style: theme.textTheme.bodyMedium,
                                  ),
                              ]),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
        ),
      ),
    );
  }


  Widget _buildSharedAccessibleDocumentText(AppLocalizations l10n) {
    final rows = <AccessibleListRow>[
      if (!_speaking && _chunks.isNotEmpty)
        AccessibleListRow(
          id: 'reader_instruction',
          title: _paragraphSelectionMode
              ? l10n.documentParagraphSelectionTapHint
              : l10n.documentReaderEditHint,
          kind: 'text',
        ),
    ];
    for (var i = 0; i < _chunks.length; i++) {
      final isSelected = _selectedParagraphIndexes.contains(i);
      final canInteract = !_speaking;
      final isBookmarked = _multipleDocumentBookmarksEnabled
          ? _bookmarkIndexes.contains(i)
          : (_hasBookmark && i == _bookmarkIndex);
      final actions = <AccessibleCustomAction>[];
      if (_paragraphSelectionMode) {
        if (_selectedParagraphIndexes.isNotEmpty) {
          actions.add(AccessibleCustomAction(
            id: 'delete_selected',
            label: l10n.documentDeleteSelectedParagraphs,
          ));
        }
        actions.add(AccessibleCustomAction(
          id: 'exit_selection',
          label: l10n.documentExitParagraphSelection,
        ));
      } else {
        if (canInteract) {
          actions.add(AccessibleCustomAction(
            id: 'start_selection',
            label: l10n.documentParagraphSelectionStartAction,
          ));
        }
        actions.add(AccessibleCustomAction(
          id: 'set_bookmark',
          label: _hasBookmark && !_multipleDocumentBookmarksEnabled
              ? l10n.documentReplaceBookmarkAction
              : l10n.documentSetBookmarkAction,
        ));
        if (_multipleDocumentBookmarksEnabled && _bookmarkIndexes.isNotEmpty) {
          actions.add(AccessibleCustomAction(
            id: 'go_bookmark',
            label: _goToBookmarkActionLabel,
          ));
        }
        if (canInteract) {
          actions.add(AccessibleCustomAction(
            id: 'document_start',
            label: l10n.goToDocumentStart,
          ));
          actions.add(AccessibleCustomAction(
            id: 'document_end',
            label: l10n.goToDocumentEnd,
          ));
        }
      }
      final paragraphId = _chunkAccessibilityIdAt(i);
      rows.add(AccessibleListRow(
        id: paragraphId,
        title: _chunks[i],
        subtitle: isBookmarked ? '🔖' : null,
        accessibilityLabel: _chunks[i],
        kind: canInteract ? 'action' : 'text',
        accessibilityButtonTrait: false,
        selected: isSelected,
        hint: _paragraphSelectionMode
            ? l10n.documentParagraphSelectionTapHint
            : null,
        actions: actions,
        onAccessibilityFocus: () =>
            _syncDocumentPositionFromAccessibilityFocus(i),
      ));
    }
    final initialFocusId = _initialBookmarkFocusIndex >= 0 &&
            _initialBookmarkFocusIndex < _chunks.length
        ? _chunkAccessibilityIdAt(_initialBookmarkFocusIndex)
        : null;
    if (_lastLoggedInitialFocusId != initialFocusId) {
      _lastLoggedInitialFocusId = initialFocusId;
      _docLog('DOC_FOCUS UniversalAccessibleList build initialFocusId=$initialFocusId rows=${rows.length} nativeAttached=${_accessibleDocumentListController.hasAttachedNativeRenderer}');
    }
    return UniversalAccessibleList(
      key: ValueKey('shared-document-${widget.document.id}'),
      controller: _accessibleDocumentListController,
      initialFocusId: initialFocusId,
      debugTag: 'document',
      showVerticalScrollIndicator: false,
      sections: [AccessibleListSection(rows: rows)],
      onEvent: (event) async {
        final id = event.id;
        if (id == null || !id.startsWith('paragraph_')) return;
        final index = _chunkIndexForAccessibilityId(id);
        if (index < 0 || index >= _chunks.length) return;
        if (event.type == 'activate') {
          _syncDocumentPositionFromAccessibilityFocus(index);
          if (_speaking) return;
          if (_paragraphSelectionMode) {
            _toggleParagraphSelection(index);
          } else {
            _editParagraph(index);
          }
        } else if (event.type == 'customAction') {
          switch (event.action) {
            case 'delete_selected': await _deleteSelectedParagraphs(); break;
            case 'exit_selection': _exitParagraphSelection(); break;
            case 'start_selection': _startParagraphSelection(index); break;
            case 'set_bookmark': await _setBookmark(index); break;
            case 'go_bookmark': await _openBookmarkPicker(); break;
            case 'document_start': _openChunkAt(0); break;
            case 'document_end': _openChunkAt(_chunks.length - 1); break;
          }
        }
      },
    );
  }

  /// Costruisce la lista di widget per i blocchi di testo.
  /// Il blocco in riproduzione viene evidenziato.
  List<Widget> _buildChunkWidgets(
    ThemeData theme,
    ColorScheme colorScheme,
    AppLocalizations l10n,
  ) {
    final widgets = <Widget>[];
    for (var i = 0; i < _chunks.length; i++) {
      final isPlaying = i == _playingChunkIndex;
      final isBookmarked = _multipleDocumentBookmarksEnabled
          ? _bookmarkIndexes.contains(i)
          : (_hasBookmark && i == _bookmarkIndex);

      // Durante la lettura TTS le azioni sul testo sono disabilitate.
      final canInteract = !_speaking;
      final isSelected = _selectedParagraphIndexes.contains(i);

      String hintText;
      if (_paragraphSelectionMode) {
        hintText = l10n.documentParagraphSelectionTapHint;
      } else {
        hintText = '';
        if (_multipleDocumentBookmarksEnabled) {
          hintText += l10n.documentBookmarkHintSet;
          if (_bookmarkIndexes.isNotEmpty) {
            hintText += ' $_goToBookmarkActionLabel.';
          }
        } else if (_hasBookmark) {
          hintText += l10n.documentBookmarkHintReplace;
        } else {
          hintText += l10n.documentBookmarkHintSet;
        }
      }

      final Map<CustomSemanticsAction, VoidCallback> actions = {};
      if (_paragraphSelectionMode) {
        if (_selectedParagraphIndexes.isNotEmpty) {
          actions[CustomSemanticsAction(
            label: l10n.documentDeleteSelectedParagraphs,
          )] = () => unawaited(_deleteSelectedParagraphs());
        }
        actions[CustomSemanticsAction(
          label: l10n.documentExitParagraphSelection,
        )] = () => _exitParagraphSelection();
      } else {
        if (canInteract) {
          actions[CustomSemanticsAction(
            label: l10n.documentParagraphSelectionStartAction,
          )] = () => _startParagraphSelection(i);
        }
        if (_multipleDocumentBookmarksEnabled) {
          actions[CustomSemanticsAction(
            label: l10n.documentSetBookmarkAction,
          )] = () => _setBookmark(i);
          if (_bookmarkIndexes.isNotEmpty) {
            actions[CustomSemanticsAction(
              label: _goToBookmarkActionLabel,
            )] = () => unawaited(_openBookmarkPicker());
          }
        } else if (_hasBookmark) {
          actions[CustomSemanticsAction(
            label: l10n.documentReplaceBookmarkAction,
          )] = () => _setBookmark(i);
        } else {
          actions[CustomSemanticsAction(
            label: l10n.documentSetBookmarkAction,
          )] = () => _setBookmark(i);
        }
      }
      if (canInteract && !_paragraphSelectionMode) {
        actions[CustomSemanticsAction(label: l10n.goToDocumentStart)] =
            () => _openChunkAt(0);
        actions[CustomSemanticsAction(label: l10n.goToDocumentEnd)] =
            () => _openChunkAt(_chunks.length - 1);
      }
      widgets.add(
        AutoScrollTag(
          key: ValueKey(_chunkAccessibilityIdAt(i)),
          controller: _scrollController,
          index: i,
          child: Semantics(
            key: ValueKey('document_chunk_semantics_${_chunkAccessibilityIdAt(i)}'),
            container: true,
            onDidGainAccessibilityFocus: () =>
                _syncDocumentPositionFromAccessibilityFocus(i),
            hint: hintText,
            selected: _paragraphSelectionMode ? isSelected : null,
            onTap: canInteract
                ? (_paragraphSelectionMode
                    ? () => _toggleParagraphSelection(i)
                    : () => _editParagraph(i))
                : null,
            customSemanticsActions: actions,
            child: GestureDetector(
              excludeFromSemantics: true,
              onTap: canInteract
                  ? (_paragraphSelectionMode
                      ? () => _toggleParagraphSelection(i)
                      : () => _editParagraph(i))
                  : null,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                margin: const EdgeInsets.only(bottom: 6),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected
                      ? colorScheme.secondaryContainer
                      : (isPlaying
                          ? colorScheme.primaryContainer
                          : Colors.transparent),
                  borderRadius: BorderRadius.circular(8),
                  border: isSelected
                      ? Border.all(
                          color: colorScheme.secondary,
                          width: 2,
                        )
                      : (isPlaying
                          ? Border.all(
                              color: colorScheme.primary.withAlpha(128),
                              width: 1.5,
                            )
                          : (isBookmarked
                              ? Border.all(
                                  color: Colors.red.withAlpha(128),
                                  width: 1.5,
                                )
                              : null)),
                ),
                child: Stack(
                  children: [
                    Text(
                      _chunks[i],
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight:
                            isPlaying ? FontWeight.w600 : FontWeight.normal,
                        color: isSelected
                            ? colorScheme.onSecondaryContainer
                            : (isPlaying
                                ? colorScheme.onPrimaryContainer
                                : null),
                      ),
                    ),
                    if (isBookmarked && !isPlaying)
                      const Positioned(
                        top: 0,
                        right: 0,
                        child:
                            Icon(Icons.bookmark, color: Colors.red, size: 16),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }
    return widgets;
  }

  Future<void> _setBookmark(int index) async {
    _docLog('DOC_BOOKMARK set requested index=$index currentBookmark=$_bookmarkIndex multiple=$_multipleDocumentBookmarksEnabled focused=$_focusedChunkIndex');
    if (_multipleDocumentBookmarksEnabled) {
      await _addMultipleBookmark(index, showSnack: false);
    } else {
      await _saveSingleBookmark(index, showSnack: false);
    }
    _docLog('DOC_BOOKMARK set completed index=$index storedCurrentBookmark=${_currentDoc.bookmarkIndex} bookmarks=${_currentDoc.bookmarkIndexes}');
    if (mounted) {
      showStatusMessage(
        context,
        AppLocalizations.of(context).bookmarkSet(index + 1),
      );
      // The paragraph list keeps the same row structure. The native renderer
      // updates the visible row in place, so VoiceOver can remain on the
      // paragraph that invoked the action without a synthetic focus jump.
    }
  }

  Future<void> _saveAutomaticBookmark(int index) async {
    await _saveSingleBookmark(
      index,
      showSnack: false,
      clearMultiple: false,
      preserveMultipleState: true,
    );
  }

  Future<void> _saveSingleBookmark(
    int index, {
    required bool showSnack,
    bool clearMultiple = false,
    bool preserveMultipleState = false,
  }) async {
    _docLog('DOC_BOOKMARK saveSingle start index=$index oldCurrent=${_currentDoc.bookmarkIndex} clearMultiple=$clearMultiple preserveMultiple=$preserveMultipleState temporary=${_currentDoc.isTemporary}');
    final nextBookmarkIndexes = clearMultiple
        ? const <int>[]
        : (preserveMultipleState
            ? _bookmarkIndexes
            : (_multipleDocumentBookmarksEnabled
                ? _bookmarkIndexes
                : const <int>[]));

    setState(() {
      _bookmarkIndex = index;
      _hasBookmark = true;
      _bookmarkIndexes = List<int>.unmodifiable(nextBookmarkIndexes);
    });

    final newDoc = DocumentItem(
      id: _currentDoc.id,
      name: _currentDoc.name,
      path: _currentDoc.path,
      extension: _currentDoc.extension,
      addedAt: _currentDoc.addedAt,
      bookmarkIndex: index,
      bookmarkIndexes: List<int>.unmodifiable(nextBookmarkIndexes),
      editedTextPath: _currentDoc.editedTextPath,
      isTemporary: _currentDoc.isTemporary,
      isFolder: _currentDoc.isFolder,
      parentId: _currentDoc.parentId,
    );

    setState(() {
      _currentDoc = newDoc;
    });

    if (!_currentDoc.isTemporary) {
      final lib = DocumentLibraryService();
      await lib.load();
      DocumentItem? before;
      for (final candidate in lib.documents) {
        if (candidate.id == newDoc.id) {
          before = candidate;
          break;
        }
      }
      _docLog('DOC_BOOKMARK persist before id=${newDoc.id} found=${before != null} bookmark=${before?.bookmarkIndex} bookmarks=${before?.bookmarkIndexes}');
      await lib.update(newDoc);
      await lib.load();
      DocumentItem? verified;
      for (final candidate in lib.documents) {
        if (candidate.id == newDoc.id) {
          verified = candidate;
          break;
        }
      }
      _docLog('DOC_BOOKMARK persist after id=${newDoc.id} found=${verified != null} bookmark=${verified?.bookmarkIndex} bookmarks=${verified?.bookmarkIndexes}');
    } else {
      _docLog('DOC_BOOKMARK persistence skipped for temporary document id=${newDoc.id}');
    }

    if (showSnack && mounted) {
      showStatusMessage(
        context,
        AppLocalizations.of(context).bookmarkSet(index + 1),
      );
    }
  }

  Future<void> _deleteMultipleBookmark(int index) async {
    final nextBookmarks = List<int>.from(_bookmarkIndexes)..remove(index);
    final normalized = _normalizeBookmarkIndexes(nextBookmarks);
    final automaticIndex =
        _validAutomaticBookmarkIndex(_currentDoc.bookmarkIndex);
    final preferredIndex = _preferredMultipleBookmarkResumeIndex(
      normalized,
      automaticIndex: automaticIndex,
    );

    setState(() {
      _bookmarkIndexes = normalized;
      _bookmarkIndex = preferredIndex;
      _hasBookmark = _bookmarkIndex > 0;
    });

    final newDoc = DocumentItem(
      id: _currentDoc.id,
      name: _currentDoc.name,
      path: _currentDoc.path,
      extension: _currentDoc.extension,
      addedAt: _currentDoc.addedAt,
      bookmarkIndex: automaticIndex,
      bookmarkIndexes: normalized,
      editedTextPath: _currentDoc.editedTextPath,
      isTemporary: _currentDoc.isTemporary,
      isFolder: _currentDoc.isFolder,
      parentId: _currentDoc.parentId,
    );

    setState(() {
      _currentDoc = newDoc;
    });

    if (!_currentDoc.isTemporary) {
      final lib = DocumentLibraryService();
      await lib.load();
      await lib.update(newDoc);
    }

    if (mounted) {
      showStatusMessage(context, _deleteBookmarkActionLabel);
    }
  }

  Future<void> _addMultipleBookmark(int index, {required bool showSnack}) async {
    final nextBookmarks = List<int>.from(_bookmarkIndexes);
    nextBookmarks.remove(index);
    nextBookmarks.add(index);
    final normalized = _normalizeBookmarkIndexes(nextBookmarks);
    final automaticIndex =
        _validAutomaticBookmarkIndex(_currentDoc.bookmarkIndex);
    final preferredIndex = _preferredMultipleBookmarkResumeIndex(
      normalized,
      automaticIndex: automaticIndex,
    );

    setState(() {
      _bookmarkIndex = preferredIndex;
      _hasBookmark = _bookmarkIndex > 0;
      _bookmarkIndexes = normalized;
    });

    final newDoc = DocumentItem(
      id: _currentDoc.id,
      name: _currentDoc.name,
      path: _currentDoc.path,
      extension: _currentDoc.extension,
      addedAt: _currentDoc.addedAt,
      bookmarkIndex: automaticIndex,
      bookmarkIndexes: normalized,
      editedTextPath: _currentDoc.editedTextPath,
      isTemporary: _currentDoc.isTemporary,
      isFolder: _currentDoc.isFolder,
      parentId: _currentDoc.parentId,
    );

    setState(() {
      _currentDoc = newDoc;
    });

    if (!_currentDoc.isTemporary) {
      final lib = DocumentLibraryService();
      await lib.load();
      await lib.update(newDoc);
    }

    if (showSnack && mounted) {
      showStatusMessage(
        context,
        AppLocalizations.of(context).bookmarkSet(index + 1),
      );
    }
  }
}

// ---------------------------------------------------------------------------
// Badge estensione
// ---------------------------------------------------------------------------

class _ExtBadge extends StatelessWidget {
  final String ext;
  const _ExtBadge({required this.ext});

  Color _color() {
    switch (ext.toLowerCase()) {
      case 'pdf':
        return Colors.red.shade700;
      case 'epub':
        return Colors.green.shade700;
      case 'docx':
      case 'doc':
        return Colors.blue.shade700;
      case 'txt':
      case 'md':
        return Colors.grey.shade600;
      default:
        return Colors.purple.shade700;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: _color(),
        borderRadius: BorderRadius.circular(10),
      ),
      alignment: Alignment.center,
      child: Text(
        ext.toUpperCase(),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}


class _DocumentIndexScreen extends StatelessWidget {
  const _DocumentIndexScreen({required this.entries});

  final List<DocumentTableOfContentsEntry> entries;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: SonarpadAppBar(title: Text(l10n.documentIndex)),
      body: useSharedAccessibleViewModel
          ? UniversalAccessibleList(
              sections: [
                AccessibleListSection(
                  rows: entries
                      .asMap()
                      .entries
                      .map((entry) => AccessibleListRow(
                            id: 'index_${entry.key}',
                            title: entry.value.title,
                            subtitle: entry.value.level > 0
                                ? 'Livello ${entry.value.level + 1}'
                                : null,
                          ))
                      .toList(growable: false),
                ),
              ],
              onEvent: (event) {
                if (event.type != 'activate' || event.id == null) return;
                final index = int.tryParse(event.id!.replaceFirst('index_', ''));
                if (index != null && index >= 0 && index < entries.length) {
                  Navigator.of(context).pop(entries[index].chunkIndex);
                }
              },
            )
          : ListView.separated(
        itemCount: entries.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final entry = entries[index];
          return ListTile(
            contentPadding: EdgeInsetsDirectional.only(
              start: 16.0 + entry.level * 20.0,
              end: 16,
            ),
            title: Text(entry.title),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).pop(entry.chunkIndex),
          );
        },
      ),
    );
  }
}


class _DocumentIndexLoadingDialog extends StatelessWidget {
  final String message;
  final ValueListenable<double> progressListenable;

  const _DocumentIndexLoadingDialog({
    required this.message,
    required this.progressListenable,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: ValueListenableBuilder<double>(
        valueListenable: progressListenable,
        builder: (context, progress, _) {
          final percent = (progress * 100).round().clamp(0, 100);
          return Semantics(
            liveRegion: true,
            container: true,
            label: message,
            value: '$percent%',
            child: ExcludeSemantics(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(message),
                  const SizedBox(height: 16),
                  LinearProgressIndicator(value: progress),
                  const SizedBox(height: 12),
                  Text(
                    '$percent%',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _DocumentSearchScreen extends StatefulWidget {
  const _DocumentSearchScreen({required this.chunks});

  final List<String> chunks;

  @override
  State<_DocumentSearchScreen> createState() => _DocumentSearchScreenState();
}

class _DocumentSearchScreenState extends State<_DocumentSearchScreen> {
  final _controller = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _search() async {
    final l10n = AppLocalizations.of(context);
    final query = _controller.text.trim();
    if (query.isEmpty) {
      setState(() => _error = l10n.documentSearchEmptyQuery);
      return;
    }

    final normalizedQuery = query.toLowerCase();
    final results = <_DocumentSearchResult>[];
    for (var i = 0; i < widget.chunks.length; i++) {
      final text = widget.chunks[i];
      final matchIndex = text.toLowerCase().indexOf(normalizedQuery);
      if (matchIndex < 0) continue;
      results.add(
        _DocumentSearchResult(
          chunkIndex: i,
          excerpt: _excerptForMatch(text, query),
        ),
      );
    }

    final selectedIndex = await Navigator.of(context).push<int>(
      MaterialPageRoute(
        settings: const RouteSettings(name: '/documents/search/results'),
        builder: (_) => _DocumentSearchResultsScreen(
          query: query,
          results: results,
        ),
      ),
    );
    if (selectedIndex == null || !mounted) return;
    Navigator.of(context).pop(selectedIndex);
  }

  String _excerptForMatch(String text, String query) {
    final collapsed = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (collapsed.length <= 180) return collapsed;

    final collapsedMatchIndex =
        collapsed.toLowerCase().indexOf(query.toLowerCase());
    final safeMatchIndex =
        (collapsedMatchIndex < 0 ? 0 : collapsedMatchIndex)
            .clamp(0, collapsed.length)
            .toInt();
    
    int start = (safeMatchIndex - 70).clamp(0, collapsed.length).toInt();
    final end =
        (safeMatchIndex + query.length + 90).clamp(0, collapsed.length).toInt();

    final initialWords = collapsed.split(' ').take(3).join(' ');
    String prefix = '';

    if (start > 0) {
      if (start <= initialWords.length + 15) {
        start = 0;
      } else {
        prefix = '$initialWords ... ';
      }
    }

    final suffix = end < collapsed.length ? ' ...' : '';
    return '$prefix${collapsed.substring(start, end).trimLeft()}$suffix';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: SonarpadAppBar(title: Text(l10n.searchInDocument)),
      body: useSharedAccessibleViewModel
          ? UniversalAccessibleList(
              sections: [
                AccessibleListSection(
                  rows: [
                    AccessibleListRow(
                      id: 'query',
                      title: l10n.documentSearchFieldLabel,
                      kind: 'textField',
                      value: _controller.text,
                      placeholder: l10n.documentSearchFieldHint,
                      subtitle: _error,
                      textInputAction: 'search',
                      onSubmitted: (_) => _search(),
                    ),
                    AccessibleListRow(
                      id: 'search',
                      title: l10n.search,
                      kind: 'button',
                    ),
                  ],
                ),
              ],
              onEvent: (event) async {
                if (event.id == 'query' && event.type == 'textChanged') {
                  _controller.text = event.value?.toString() ?? '';
                  if (_error != null) setState(() => _error = null);
                } else if (event.id == 'search' && event.type == 'activate') {
                  await _search();
                }
              },
            )
          : ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _controller,
            autofocus: true,
            decoration: InputDecoration(
              labelText: l10n.documentSearchFieldLabel,
              hintText: l10n.documentSearchFieldHint,
              errorText: _error,
              border: const OutlineInputBorder(),
            ),
            textInputAction: TextInputAction.search,
            onChanged: (_) {
              if (_error != null) setState(() => _error = null);
            },
            onSubmitted: (_) => _search(),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _search,
            icon: const Icon(Icons.search),
            label: Text(l10n.search),
          ),
        ],
      ),
    );
  }
}

class _DocumentSearchResultsScreen extends StatelessWidget {
  const _DocumentSearchResultsScreen({
    required this.query,
    required this.results,
  });

  final String query;
  final List<_DocumentSearchResult> results;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: SonarpadAppBar(title: Text(l10n.documentSearchResultsTitle)),
      body: results.isEmpty
          ? Center(child: Text(l10n.noDocumentSearchResults(query)))
          : useSharedAccessibleViewModel
              ? UniversalAccessibleList(
                  sections: [
                    AccessibleListSection(
                      rows: results
                          .asMap()
                          .entries
                          .map((entry) => AccessibleListRow(
                                id: 'result_${entry.key}',
                                title: l10n.documentSearchResultParagraph(
                                  entry.value.chunkIndex + 1,
                                ),
                                subtitle: entry.value.excerpt,
                              ))
                          .toList(growable: false),
                    ),
                  ],
                  onEvent: (event) {
                    if (event.type != 'activate' || event.id == null) return;
                    final index = int.tryParse(event.id!.replaceFirst('result_', ''));
                    if (index != null && index >= 0 && index < results.length) {
                      Navigator.of(context).pop(results[index].chunkIndex);
                    }
                  },
                )
              : ListView.separated(
              itemCount: results.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final result = results[index];
                return ListTile(
                  title: Text(l10n.documentSearchResultParagraph(
                    result.chunkIndex + 1,
                  )),
                  subtitle: Text(result.excerpt),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context).pop(result.chunkIndex),
                );
              },
            ),
    );
  }
}

class _DocumentSearchResult {
  const _DocumentSearchResult({
    required this.chunkIndex,
    required this.excerpt,
  });

  final int chunkIndex;
  final String excerpt;
}

class _DocumentPositionSlider extends StatelessWidget {
  const _DocumentPositionSlider({
    required this.value,
    required this.label,
    this.remainingTimeLabel,
    required this.onChanged,
    required this.stepPercent,
    required this.onIncrease,
    required this.onDecrease,
  });

  final double value;
  final String label;
  final String? remainingTimeLabel;
  final ValueChanged<double> onChanged;
  final int stepPercent;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;

  @override
  Widget build(BuildContext context) {
    final percent = value.round().clamp(0, 100);
    final step = stepPercent.clamp(1, 100);
    final increased = (percent + step).clamp(0, 100);
    final decreased = (percent - step).clamp(0, 100);

    final semanticValue = remainingTimeLabel == null
        ? '$percent%'
        : '$percent%, $remainingTimeLabel';

    return Semantics(
      slider: true,
      label: label,
      value: semanticValue,
      increasedValue: '$increased%',
      decreasedValue: '$decreased%',
      onIncrease: onIncrease,
      onDecrease: onDecrease,
      child: ExcludeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Slider(
              value: value.clamp(0.0, 100.0).toDouble(),
              min: 0,
              max: 100,
              divisions: 100,
              onChanged: onChanged,
            ),
            if (remainingTimeLabel != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(remainingTimeLabel!),
              ),
          ],
        ),
      ),
    );
  }
}
