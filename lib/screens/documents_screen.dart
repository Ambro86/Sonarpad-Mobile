import '../media_build.dart';
import '../widgets/favorite_reorder.dart';
import '../widgets/document_password_dialog.dart';
import '../services/text_document_export_service.dart';
import 'dart:async';
import 'dart:developer' as dev;
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show mergeSort;
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../l10n/app_localizations.dart';
import '../models/document_item.dart';
import '../models/podcast.dart';
import '../services/cloud_file_picker_service.dart';
import '../services/app_settings_service.dart';
import '../services/audio_description_project_library.dart';
import '../services/audiobook_export_service.dart';
import 'audiobook_voice_dialog.dart';
import '../services/document_library_service.dart';
import '../services/rar_document_archive.dart';
import '../services/document_folder_export_service.dart';
import '../services/document_text_extractor.dart';
import '../services/docx_export_service.dart';
import '../services/epub_export_service.dart';
import '../services/internet_archive_service.dart';
import '../services/photo_library_import_service.dart';
import '../services/librivox_service.dart';
import '../services/pdf_export_service.dart';
import '../utils/app_logger.dart';
import 'package:sonarpad_mobile_starter/utils/accessibility_list_behavior.dart';
import '../utils/document_unicode_normalizer.dart';
import '../widgets/document_selection_dialog.dart';
import '../widgets/universal_accessible_view.dart';
import 'document_editor_screen.dart';
import 'audio_description_project_editor_screen.dart';
import 'document_reader_screen.dart';
import 'document_split_screen.dart';
import '../services/media_join_service.dart';
import 'document_rename_screen.dart';
import 'document_translation_screen.dart';
import 'dropbox_browser_screen.dart';
import 'gutenberg_screen.dart';
import 'internet_archive_screen.dart';
import 'librivox_screen.dart';
import 'poetrydb_screen.dart';
import 'podcast_episode_player_screen.dart';
import '../utils/status_message.dart';

String _splitLabel(DocumentItem doc, AppLocalizations l) =>
    localMediaDocumentExtensions.contains(doc.extension.toLowerCase()) ? l.splitMediaFile : l.splitDocument;

/// Schermata libreria documenti.
/// Permette di aggiungere file dal dispositivo (PDF, DOCX, EPUB, TXT, ecc.)
/// e di sfogliarli / leggerli con TTS.
class DocumentsScreen extends StatefulWidget {
  final String? folderId;
  final String? searchQuery;
  final DocumentItem? initialArchive;
  const DocumentsScreen({super.key, this.folderId, this.searchQuery, this.initialArchive});

  @override
  State<DocumentsScreen> createState() => _DocumentsScreenState();
}

class _DocumentsScreenState extends State<DocumentsScreen> {
  final _service = DocumentLibraryService();
  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();
  final GlobalKey _searchSemanticsFocusKey = GlobalKey(
    debugLabel: 'library_search_semantics_target',
  );
  int _searchTextRevision = 0;
  bool get _isSearchResults => widget.searchQuery != null;
  final _accessibleListController =
      AccessibleListController(debugName: 'documents');
  final _photoImport = const PhotoLibraryImportService();
  bool _loading = true;
  final _zipMedia = <String, bool>{};
  Map<String, ({String mediaId, Duration position})> _folderBookmarks = {};
  late final StreamSubscription<String> _folderRemoval;
  bool _openingFolderPlayer = false;

  bool _canPlayFolder(DocumentItem doc) {
    if (!localMediaEnabled) return false;
    if (doc.isFolder) return _service.folderMedia(doc.id).isNotEmpty;
    if (doc.extension.toLowerCase() != 'zip') return false;
    if (_service.documents.any((item) => item.parentId == doc.id && item.isFolder)) {
      return _service.folderMedia(doc.id).isNotEmpty;
    }
    if (!_zipMedia.containsKey(doc.id)) {
      _zipMedia[doc.id] = false;
      unawaited(_checkZipMedia(doc));
    }
    return _zipMedia[doc.id]!;
  }

  Future<void> _checkZipMedia(DocumentItem doc) async {
    try {
      final contains = await _service.zipContainsMedia(doc);
      if (mounted && contains) setState(() => _zipMedia[doc.id] = true);
    } catch (error) {
      await AppLogger.log('Documents: ZIP media listing failed: ${error.runtimeType}');
    }
  }

  bool _canResumeFolder(DocumentItem doc) {
    if (!localMediaEnabled) return false;
    final bookmark = _folderBookmarks[doc.id];
    return bookmark != null && _service.folderMedia(doc.id)
        .any((file) => 'document_media:${file.id}' == bookmark.mediaId);
  }

  Future<void> _playFolder(DocumentItem doc, {bool resume = false}) async {
    if (!localMediaEnabled || _openingFolderPlayer) return;
    _openingFolderPlayer = true;
    try {
      if (!doc.isFolder && !await _authorizeDocumentOpen(doc)) return;
      final root = doc.isFolder ? doc : await _service.openZip(doc);
      final files = _service.folderMedia(root.id);
      final tracks = <PodcastEpisode>[];
      for (final file in files) {
        if (file.isPasswordProtected && !await _authorizeDocumentOpen(file)) return;
        final path = await _service.resolveFilePath(file);
        tracks.add(PodcastEpisode(id: 'document_media:${file.id}', title: file.displayName,
            description: file.displayName, audioUrl: Uri.file(path).toString()));
      }
      final bookmark = resume ? (await AppSettingsService().folderBookmarks())[doc.id] : null;
      final index = tracks.indexWhere((track) => track.id == bookmark?.mediaId);
      if (!mounted || tracks.isEmpty) return;
      await Navigator.of(context).push(MaterialPageRoute<void>(
        settings: const RouteSettings(name: '/documents/media_player'),
        builder: (_) => PodcastEpisodePlayerScreen(episode: tracks[index < 0 ? 0 : index],
            localDocument: true, folderTracks: tracks, folderId: doc.id,
            previousEpisodeLabel: AppLocalizations.of(context).goToPreviousFile,
            nextEpisodeLabel: AppLocalizations.of(context).goToNextFile,
            folderIndex: index < 0 ? 0 : index,
            initialPlaybackPosition: index < 0 ? Duration.zero : bookmark!.position),
      ));
      if (mounted) await _load();
    } catch (error) {
      if (mounted) _showSnack(AppLocalizations.of(context).technicalErrorGeneric);
      await AppLogger.log('Documents: folder playback failed: ${error.runtimeType}');
    } finally {
      _openingFolderPlayer = false;
    }
  }
  String? _errorMessage;

  List<DocumentItem> get _displayedDocs =>
      _folderDocuments.where((d) => !_isSearchResults ||
          d.displayName.toLowerCase().contains(widget.searchQuery!.trim().toLowerCase())).toList();

  List<DocumentItem> get _folderDocuments =>
      _service.documents.where((d) => d.parentId == widget.folderId &&
          (audioCatalogsEnabled || !_isRemoteAudioDocument(d)) &&
          (localMediaEnabled || !_isLocalMediaDocument(d))).toList();

  Future<void> _search() async {
    final query = _searchController.text.trim();
    if (query.isEmpty) return;
    FocusManager.instance.primaryFocus?.unfocus();
    await Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => DocumentsScreen(folderId: widget.folderId, searchQuery: query),
    ));
    if (mounted) await _load();
  }

  List<AccessibleListRow> _searchRows(AppLocalizations l10n) => [
    AccessibleListRow(
      id: 'library_search_field', title: l10n.searchDocuments, kind: 'textField',
      value: _searchController.text, textInputAction: 'search',
      textRevision: _searchTextRevision,
      stabilizeNativeTextFieldFocusOnBegin: true,
      onValueChanged: (value) { _searchController.text = value?.toString() ?? ''; },
      onSubmitted: (_) => _search(),
      flutterChild: _buildSearchField(l10n),
    ),
    AccessibleListRow(
      id: 'library_search', title: l10n.search, kind: 'button',
      finishEditingOnActivate: true,
      onActivate: _search,
      flutterChild: FilledButton(onPressed: _search, child: Text(l10n.search)),
    ),
  ];

  Widget _buildSearchField(AppLocalizations l10n) => Semantics(
    container: true,
    explicitChildNodes: true,
    child: ValueListenableBuilder<TextEditingValue>(
      valueListenable: _searchController,
      builder: (context, value, _) => Row(
        children: [
          Expanded(
            child: Semantics(
              sortKey: const OrdinalSortKey(1),
              child: KeyedSubtree(
                key: _searchSemanticsFocusKey,
                child: TextField(
                  key: const ValueKey('library_search_field'),
                  controller: _searchController,
                  focusNode: _searchFocusNode,
                  decoration: InputDecoration(
                    labelText: l10n.searchDocuments,
                    prefixIcon: const Icon(Icons.search),
                  ),
                  textInputAction: TextInputAction.search,
                  onSubmitted: (_) => _search(),
                ),
              ),
            ),
          ),
          if (value.text.isNotEmpty) ...[
            const SizedBox(width: 8),
            Semantics(
              sortKey: const OrdinalSortKey(2),
              child: IconButton(
                tooltip: l10n.clearSearch,
                icon: const Icon(Icons.clear),
                onPressed: _clearSearch,
              ),
            ),
          ],
        ],
      ),
    ),
  );

  void _clearSearch() {
    final previousValue = _searchController.text;
    if (previousValue.isEmpty) return;
    setState(() {
      _searchController.clear();
      _searchTextRevision++;
    });
    announceClearedEditableText(context, previousValue);
    _searchFocusNode.requestFocus();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _searchSemanticsFocusKey.currentContext
          ?.findRenderObject()
          ?.sendSemanticsEvent(const FocusSemanticEvent());
    });
  }

  @override
  void dispose() {
    _folderRemoval.cancel();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }




  static const _allowedExtensions = [
    'pdf',
    'docx',
    'doc',
    'epub',
    'txt',
    'rtf',
    'odt',
    'md',
    'html',
    'htm',
    'json',
    'zip',
    'rar',
    if (localMediaEnabled) ...[
      'mp3',
      'm4a',
      'm4b',
      'aac',
      'wav',
      'ogg',
      'flac',
      'mp4',
      'avi',
      'mov',
      'mkv',
      'm4v',
      'webm',
      'mpg',
      'mpeg',
      'ts',
      'm2ts',
      'mts',
      'wmv',
      'asf',
      'flv',
      'vob',
      '3gp',
    ],
  ];

  @override
  void initState() {
    super.initState();
    _folderRemoval = AppSettingsService().folderBookmarkRemoved.listen((id) {
      if (mounted && _folderBookmarks.containsKey(id)) {
        setState(() => _folderBookmarks.remove(id));
      }
    });
    _load().then((_) {
      if (mounted && widget.initialArchive != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _openDocument(widget.initialArchive!);
        });
      }
    });
  }

  Future<void> _load() async {
    try {
      await _service.load();
      _folderBookmarks = await AppSettingsService().folderBookmarks();
      if (_service.documents.isEmpty) {
        await _service.recoverVisibleDocuments(_allowedExtensions);
      }
    } catch (e) {
      dev.log('DocumentsScreen: errore caricamento: $e');
      if (mounted) {
        setState(() =>
            _errorMessage = AppLocalizations.of(context).libraryLoadError(AppLocalizations.of(context).technicalErrorGeneric));
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }


  String _importFromPhotosLabel(AppLocalizations l10n) =>
      Platform.isAndroid ? l10n.importVideoFromGallery : l10n.audioDescriptionProjectImportFromPhotos;

  String _importFromFilesLabel(AppLocalizations l10n) => l10n.documentsImportFromFiles;

  Future<void> _addToLibrary() async {
    if (!localMediaEnabled || !_photoImport.isSupported) {
      await _pickFile();
      return;
    }
    final l10n = AppLocalizations.of(context);
    final source = await showDialog<String>(
      barrierDismissible: false,
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(l10n.addToLibrary),
        children: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(AppLocalizations.of(ctx).cancel)),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(ctx, 'files'),
            child: Text(_importFromFilesLabel(l10n)),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(ctx, 'photos'),
            child: Text(_importFromPhotosLabel(l10n)),
          ),
        ],
      ),
    );
    if (!mounted || source == null) return;
    if (localMediaEnabled && source == 'photos') {
      await _pickVideosFromPhotos();
    } else {
      await _pickFile();
    }
  }

  Future<void> _pickVideosFromPhotos() async {
    final l10n = AppLocalizations.of(context);
    try {
      final paths = await _photoImport.pickVideos();
      if (!mounted || paths.isEmpty) return;
      var imported = 0;
      for (final path in paths) {
        final file = File(path);
        if (!await file.exists()) continue;
        try {
          final doc = await _service.importFile(
            file,
            originalName: p.basename(path),
            parentId: widget.folderId,
          );
          await _service.add(doc);
          imported++;
          await AppLogger.log('Video importato da galleria: ${doc.displayName}');
        } catch (error) {
          await AppLogger.log('Errore importazione video da galleria path=$path error=$error');
        }
      }
      if (!mounted) return;
      setState(() {});
      if (imported > 0) {
        await _showImportCompleteDialog(l10n.documentsAdded);
      } else {
        _showSnack(l10n.documentAddError(l10n.technicalErrorGeneric));
      }
    } on PlatformException catch (error) {
      dev.log('DocumentsScreen: errore selettore galleria: $error');
      if (mounted) _showSnack(l10n.fileOpenError(l10n.technicalErrorGeneric));
    } catch (error) {
      dev.log('DocumentsScreen: errore importazione galleria: $error');
      if (mounted) _showSnack(l10n.documentAddError(l10n.technicalErrorGeneric));
    }
  }

  Future<void> _pickFile() async {
    final allowMultiple = await _askImportSelectionMode();
    if (allowMultiple == null || !mounted) return;

    FilePickerResult? result;
    try {
      result = await CloudFilePicker.pickFiles(context: context, 
        type: FileType.custom,
        allowedExtensions: _allowedExtensions,
        allowMultiple: allowMultiple,
      );
    } catch (e) {
      dev.log('DocumentsScreen: errore apertura file picker: $e');
      if (mounted) {
        _showSnack(AppLocalizations.of(context).fileOpenError(AppLocalizations.of(context).technicalErrorGeneric));
      }
      return;
    }

    if (result == null || result.files.isEmpty) {
      return;
    }

    var importedAny = false;
    for (final file in result.files) {
      final path = file.path;
      if (path == null) {
        if (mounted) {
          _showSnack(AppLocalizations.of(context).filePathUnavailable);
        }
        continue;
      }

      await AppLogger.log('Importazione singolo file: $path');
      final f = File(path);
      if (!await f.exists()) {
        await AppLogger.log('Il file non esiste o inaccessibile: $path');
        if (mounted) {
          _showSnack(
              AppLocalizations.of(context).fileInaccessible(p.basename(path)));
        }
        continue;
      }

      if (f.path.toLowerCase().endsWith('.rar')) {
        try {
          final folder = await _withRarPassword((password) => _service.importRar(f,
            parentId: widget.folderId, password: password,
            folderName: p.basenameWithoutExtension(file.name.isNotEmpty ? file.name : path)));
          importedAny = folder != null || importedAny;
        } catch (error) {
          await AppLogger.log('Documents: RAR import failed: ${error.runtimeType}');
          if (mounted) {
            _showSnack(AppLocalizations.of(context).fileOpenError(
              AppLocalizations.of(context).technicalErrorGeneric));
          }
        }
        continue;
      }
      if (f.path.toLowerCase().endsWith('.zip')) {
        try {
          await _service.importZip(f, parentId: widget.folderId,
            folderName: p.basenameWithoutExtension(file.name.isNotEmpty ? file.name : path));
          await AppLogger.log('Zip importato: ${p.basename(path)}');
          importedAny = true;
        } catch (e) {
          dev.log('DocumentsScreen: errore importazione zip: $e');
          await AppLogger.log('DocumentsScreen: errore importazione zip: $e');
          if (mounted) {
            _showSnack(AppLocalizations.of(context).importZipError(AppLocalizations.of(context).technicalErrorGeneric));
          }
        }
        continue;
      }

      try {
        final doc = await _service.importFile(
          f,
          originalName: file.name.isNotEmpty ? file.name : p.basename(path),
          parentId: widget.folderId,
        );
        await _service.add(doc);
        await AppLogger.log('File importato: ${doc.displayName}');
        importedAny = true;
      } catch (e) {
        dev.log('DocumentsScreen: errore aggiunta documento: $e');
        await AppLogger.log('DocumentsScreen: errore aggiunta documento: $e');
        if (mounted) {
          _showSnack(AppLocalizations.of(context).documentAddError(AppLocalizations.of(context).technicalErrorGeneric));
        }
        continue;
      }
    }

    if (mounted) {
      setState(() {});
      if (importedAny) {
        await _showImportCompleteDialog(
            AppLocalizations.of(context).documentsAdded);
      }
    }
  }

  Future<void> _importSharedDocuments() async {
    final l10n = AppLocalizations.of(context);
    try {
      final recovered =
          await _service.recoverVisibleDocuments(_allowedExtensions);
      if (!mounted) return;
      setState(() {});
      _showSnack(l10n.sharedDocumentsImportComplete(recovered));
    } catch (e) {
      dev.log('DocumentsScreen: errore importazione documenti condivisi: $e');
      if (mounted) {
        _showSnack(l10n.documentAddError(l10n.technicalErrorGeneric));
      }
    }
  }

  Future<bool?> _askImportSelectionMode() {
    final l10n = AppLocalizations.of(context);
    return showDialog<bool>(
      barrierDismissible: false,
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.addToLibrary),
        content: Text(l10n.documentImportSelectionMode),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(AppLocalizations.of(ctx).cancel)),
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.documentImportSingle),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.documentImportMultiple),
          ),
        ],
      ),
    );
  }

  List<DocumentItem> get _selectableDocuments => _displayedDocs
      .where((document) => !document.isFolder)
      .toList(growable: false);

  bool _canShareDocument(DocumentItem document) =>
      !document.isFolder && !_isRemoteAudioDocument(document);

  Future<void> _selectDocuments({String? initialDocumentId}) async {
    final documents = _selectableDocuments;
    if (documents.isEmpty || !mounted) return;
    final result = await showDocumentSelectionDialog(
      context,
      documents,
      initialSelectedIds: initialDocumentId == null
          ? const <String>{}
          : <String>{initialDocumentId},
      shareableDocumentIds: documents
          .where(_canShareDocument)
          .map((document) => document.id)
          .toSet(),
    );
    if (!mounted || result == null || result.documents.isEmpty) return;
    switch (result.action) {
      case DocumentSelectionAction.share:
        await _shareDocuments(result.documents);
        break;
      case DocumentSelectionAction.delete:
        await _removeDocuments(result.documents);
        break;
    }
  }

  Future<void> _shareDocuments(List<DocumentItem> documents) async {
    if (documents.isEmpty) return;
    final l10n = AppLocalizations.of(context);
    final files = <XFile>[];
    for (final document in documents) {
      if (!_canShareDocument(document)) return;
      if (!await _authorizeDocumentShare(document)) return;
      if (!mounted) return;
      try {
        final resolvedPath = await _service.resolveFilePath(document);
        final file = File(resolvedPath);
        if (!await file.exists()) {
          _showSnack(l10n.error(l10n.technicalErrorGeneric));
          return;
        }
        files.add(XFile(file.path));
      } catch (error) {
        dev.log('DocumentsScreen: errore condivisione multipla: $error');
        if (mounted) {
          _showSnack(l10n.error(l10n.technicalErrorGeneric));
        }
        return;
      }
    }
    if (files.isEmpty || !mounted) return;
    await SharePlus.instance.share(
      ShareParams(
        files: files,
        subject: documents.length == 1
            ? documents.single.displayName
            : l10n.documents,
      ),
    );
  }

  Future<void> _removeDocuments(List<DocumentItem> documents) async {
    if (documents.isEmpty) return;
    final l10n = AppLocalizations.of(context);
    var removedCount = 0;
    for (final document in documents) {
      if (document.isFolder) continue;
      try {
        if (!_isRemoteAudioDocument(document)) {
          final resolvedPath = await _service.resolveFilePath(document);
          final file = File(resolvedPath);
          if (await file.exists()) {
            await file.delete();
          }
        }
        await _service.remove(document.id);
        removedCount++;
      } catch (error) {
        dev.log(
          'DocumentsScreen: errore rimozione multipla id=${document.id}: $error',
        );
      }
    }
    if (!mounted) return;
    setState(() {});
    if (removedCount > 0) {
      _showSnack(l10n.documentsRemovedCount(removedCount));
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted) return;
      final remaining = _displayedDocs;
      if (remaining.isNotEmpty) {
        await _accessibleListController.focusToReturnAfterStructureChange(
          remaining.first.id,
          animated: false,
        );
      }
      return;
    }
    _showSnack(l10n.documentRemoveError(l10n.technicalErrorGeneric));
  }

  Future<void> _remove(String id) async {
    final l10n = AppLocalizations.of(context);
    bool isFolder = false;
    try {
      // Troviamo il documento per ottenerne il path e cancellarlo dal disco
      final doc = _service.documents.firstWhere((d) => d.id == id);
      isFolder = doc.isFolder;
      if (!_isRemoteAudioDocument(doc)) {
        final resolvedPath = await _service.resolveFilePath(doc);
        final file = File(resolvedPath);
        if (await file.exists()) {
          await file.delete();
        }
      }

      await _service.remove(id);
    } catch (e) {
      dev.log('DocumentsScreen: errore rimozione documento: $e');
      if (mounted) _showSnack(l10n.documentRemoveError(l10n.technicalErrorGeneric));
      return;
    }
    if (mounted) {
      setState(() {});
      _showSnack(isFolder ? l10n.folderRemoved : l10n.documentRemoved);
      // The native accessibility list receives the rebuilt model during this
      // frame. Wait until it is committed before asking VoiceOver to return to
      // the first remaining row; otherwise UIKit can still target a stale cell
      // and fall back to the last visible document.
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted) return;
      final remaining = _displayedDocs;
      if (remaining.isEmpty) return;
      final targetId = remaining.first.id;
      await AppLogger.log(
        'DocumentsScreen: focus after remove target=$targetId firstRemaining=true',
      );
      await _accessibleListController.focusToReturnAfterStructureChange(
        targetId,
        animated: false,
      );
    }
  }

  Future<void> _renameDocument(DocumentItem doc) async {
    if (doc.isFolder) return;
    final l10n = AppLocalizations.of(context);
    final requestedName = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/documents/rename'),
        builder: (_) => DocumentRenameScreen(initialName: doc.displayName),
      ),
    );
    if (!mounted || requestedName == null) return;

    try {
      final renamed = await _service.renameDocument(doc, requestedName);
      if (renamed != null && mounted) {
        setState(() {});
      }
    } on DocumentRenameConflictException {
      if (mounted) {
        showStatusMessage(context, l10n.documentNameAlreadyExists);
      }
    } catch (_) {
      if (mounted) {
        showStatusMessage(context, l10n.error(l10n.technicalErrorGeneric));
      }
    }
  }

  Future<void> _handleAction(_DocumentAction action, DocumentItem doc) async {
    final l10n = AppLocalizations.of(context);
    final displayed = _folderDocuments;
    final currentIndex = displayed.indexWhere((d) => d.id == doc.id);
    if (currentIndex == -1) return;

    final globalList = List<DocumentItem>.from(_service.documents);
    final globalCurrentIndex = globalList.indexWhere((d) => d.id == doc.id);

    if (action == _DocumentAction.sortAlphabetically ||
        action == _DocumentAction.sortByDateAdded) {
      final byDate = action == _DocumentAction.sortByDateAdded;
      var sorted = displayed;
      if (byDate) {
        mergeSort(sorted, compare: (a, b) => b.addedAt.compareTo(a.addedAt));
      } else {
        final result = await reorderFavorites(context, displayed, currentIndex,
            'sort_favorites', (item) => item.displayName);
        if (result == null) return;
        sorted = result;
      }
      final ids = displayed.map((item) => item.id).toSet();
      var next = 0;
      for (var i = 0; i < globalList.length; i++) {
        if (ids.contains(globalList[i].id)) globalList[i] = sorted[next++];
      }
      await _service.saveAll(globalList);
      if (mounted) {
        setState(() {});
        showStatusMessage(context, byDate
            ? l10n.documentsSortedByDateAdded
            : l10n.alphabeticalSortCompleted);
      }
    } else if (action == _DocumentAction.moveUp && currentIndex > 0) {
      final targetDoc = displayed[currentIndex - 1];
      final globalTargetIndex =
          globalList.indexWhere((d) => d.id == targetDoc.id);

      final temp = globalList[globalCurrentIndex];
      globalList[globalCurrentIndex] = globalList[globalTargetIndex];
      globalList[globalTargetIndex] = temp;

      await _service.saveAll(globalList);
      if (!mounted) return;
      setState(() {});
    } else if (action == _DocumentAction.moveDown &&
        currentIndex < displayed.length - 1) {
      final targetDoc = displayed[currentIndex + 1];
      final globalTargetIndex =
          globalList.indexWhere((d) => d.id == targetDoc.id);

      final temp = globalList[globalCurrentIndex];
      globalList[globalCurrentIndex] = globalList[globalTargetIndex];
      globalList[globalTargetIndex] = temp;

      await _service.saveAll(globalList);
      if (!mounted) return;
      setState(() {});
    } else if (action == _DocumentAction.moveToPosition) {
      final folders = _service.documents
          .where((d) => d.isFolder && d.id != doc.id)
          .toList();
      final result = await showDialog<dynamic>(
        context: context,
        barrierDismissible: false,
        builder: (_) => _DocumentPositionSliderDialog(
          currentIndex: currentIndex,
          documents: displayed,
          allFolders: folders,
          currentFolderId: widget.folderId,
        ),
      );

      if (result is int && result != currentIndex) {
        final itemToMove = globalList.removeAt(globalCurrentIndex);

        final visibleTargets = displayed.where((d) => d.id != doc.id).toList();
        if (result < visibleTargets.length) {
          final targetDoc = visibleTargets[result];
          final insertIdx = globalList.indexWhere((d) => d.id == targetDoc.id);
          globalList.insert(
              insertIdx != -1 ? insertIdx : globalList.length, itemToMove);
        } else {
          globalList.add(itemToMove);
        }

        await _service.saveAll(globalList);
        if (!mounted) return;
        setState(() {});
      } else if (result is String) {
        String? selectedFolderId;
        if (result == 'select_folder') {
          if (!mounted) return;
          selectedFolderId = await showDialog<String?>(
            context: context,
            barrierDismissible: false,
            builder: (ctx) => AlertDialog(
              title: Text(l10n.selectFolder),
              content: SizedBox(
                width: double.maxFinite,
                height: 360,
                child: useSharedAccessibleViewModel
                    ? UniversalAccessibleList(
                        sections: [AccessibleListSection(rows: [
                          for (final folder in folders)
                            AccessibleListRow(
                              id: folder.id,
                              title: folder.name,
                            ),
                        ])],
                        onEvent: (event) {
                          if (event.type == 'activate' && event.id != null) {
                            Navigator.pop(ctx, event.id);
                          }
                        },
                      )
                    : SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: folders
                              .map((f) => ListTile(
                                    key: ValueKey('move_folder_${f.id}'),
                                    leading: const Icon(Icons.folder, color: Colors.amber),
                                    title: Text(f.name),
                                    onTap: () => Navigator.pop(ctx, f.id),
                                  ))
                              .toList(),
                        ),
                      ),
              ),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: Text(l10n.cancel)),
              ],
            ),
          );
          if (selectedFolderId == null) return;
        } else {
          selectedFolderId = result;
        }

        final clearParent = selectedFolderId == 'root';
        final newParentId = clearParent ? null : selectedFolderId;
        if (doc.parentId != newParentId) {
          await _service.moveToFolder(doc.id, newParentId);
          if (!mounted) return;
          setState(() {});
          _showSnack(l10n.documentMoved);
        }
      }
    }
  }

  void _showSnack(String message) {
        showStatusMessage(context, message);
  }

  Future<void> _showImportCompleteDialog(String message) async {
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(AppLocalizations.of(context).ok),
          ),
        ],
      ),
    );
  }

  bool _canPasswordProtectDocument(DocumentItem doc) =>
      !doc.isFolder && !_isRemoteAudioDocument(doc);

  Future<void> _toggleDocumentPasswordProtection(DocumentItem doc) async {
    if (!_canPasswordProtectDocument(doc) || !mounted) return;
    final l10n = AppLocalizations.of(context);

    if (doc.isPasswordProtected) {
      final password = await showDialog<String>(
        context: context,
        barrierDismissible: false,
        builder: (_) => _DocumentPasswordDialog(
          title: l10n.removeDocumentPasswordProtection,
          prompt: l10n.enterCurrentDocumentPassword,
          passwordLabel: l10n.documentPassword,
          confirmPasswordLabel: l10n.confirmDocumentPassword,
          requiredMessage: l10n.documentPasswordRequired,
          mismatchMessage: l10n.documentPasswordsDoNotMatch,
          invalidMessage: l10n.incorrectDocumentPassword,
          validator: (value) => _service.verifyDocumentPassword(doc, value),
        ),
      );
      if (!mounted || password == null) return;
      final removed = await _service.removeDocumentPasswordProtection(
        doc.id,
        password,
      );
      if (!mounted) return;
      if (!removed) {
        _showSnack(l10n.incorrectDocumentPassword);
        return;
      }
      await _load();
      if (!mounted) return;
      setState(() {});
      _showSnack(l10n.documentPasswordProtectionRemoved);
      return;
    }

    final password = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _DocumentPasswordDialog(
        title: l10n.protectDocumentWithPassword,
        prompt: l10n.chooseDocumentPassword,
        passwordLabel: l10n.documentPassword,
        confirmPasswordLabel: l10n.confirmDocumentPassword,
        requiredMessage: l10n.documentPasswordRequired,
        mismatchMessage: l10n.documentPasswordsDoNotMatch,
        invalidMessage: l10n.incorrectDocumentPassword,
        requireConfirmation: true,
      ),
    );
    if (!mounted || password == null) return;
    await _service.protectDocumentWithPassword(doc.id, password);
    await _load();
    if (!mounted) return;
    setState(() {});
    _showSnack(l10n.documentPasswordProtectionEnabled);
  }

  Future<bool> _authorizeDocumentShare(DocumentItem doc) async {
    await _service.load();
    var current = doc;
    for (final candidate in _service.documents) {
      if (candidate.id == doc.id) {
        current = candidate;
        break;
      }
    }
    if (!current.isPasswordProtected) return true;
    if (!mounted) return false;
    final l10n = AppLocalizations.of(context);
    final password = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _DocumentPasswordDialog(
        title: l10n.documentPasswordRequiredTitle,
        prompt: l10n.enterDocumentPasswordToShare,
        passwordLabel: l10n.documentPassword,
        confirmPasswordLabel: l10n.confirmDocumentPassword,
        requiredMessage: l10n.documentPasswordRequired,
        mismatchMessage: l10n.documentPasswordsDoNotMatch,
        invalidMessage: l10n.incorrectDocumentPassword,
        validator: (value) =>
            _service.verifyDocumentPassword(current, value),
      ),
    );
    return password != null;
  }

  Future<bool> _authorizeDocumentOpen(DocumentItem doc) async {
    await _service.load();
    var current = doc;
    for (final candidate in _service.documents) {
      if (candidate.id == doc.id) {
        current = candidate;
        break;
      }
    }
    if (!current.isPasswordProtected) return true;
    if (!mounted) return false;
    final l10n = AppLocalizations.of(context);
    final password = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _DocumentPasswordDialog(
        title: l10n.documentPasswordRequiredTitle,
        prompt: l10n.enterDocumentPasswordToOpen,
        passwordLabel: l10n.documentPassword,
        confirmPasswordLabel: l10n.confirmDocumentPassword,
        requiredMessage: l10n.documentPasswordRequired,
        mismatchMessage: l10n.documentPasswordsDoNotMatch,
        invalidMessage: l10n.incorrectDocumentPassword,
        validator: (value) =>
            _service.verifyDocumentPassword(current, value),
      ),
    );
    return password != null;
  }

  Future<void> _shareDocument(DocumentItem doc) async {
    if (!_canShareDocument(doc)) return;
    if (!await _authorizeDocumentShare(doc)) return;
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    try {
      final resolvedPath = await _service.resolveFilePath(doc);
      final file = File(resolvedPath);
      if (!await file.exists()) {
        if (mounted) {
          _showSnack(l10n.error(l10n.technicalErrorGeneric));
        }
        return;
      }
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          subject: doc.displayName,
        ),
      );
    } catch (e) {
      dev.log('DocumentsScreen: errore condivisione media: $e');
      if (mounted) {
        _showSnack(l10n.error(l10n.technicalErrorGeneric));
      }
    }
  }

  bool _folderExportBusy = false;

  Future<void> _exportFolder(DocumentItem folder) async {
    if (_folderExportBusy) return;
    _folderExportBusy = true;
    Directory? work;
    BuildContext? progressContext;
    try {
      await _service.load();
      final entries = DocumentFolderExportService.plan(folder, _service.documents);
      for (final entry in entries) {
        if (entry.document.isPasswordProtected &&
            !await _authorizeDocumentShare(entry.document)) {
          return;
        }
      }
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      final progressReady = Completer<void>();
      unawaited(showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (ctx) {
          progressContext = ctx;
          if (!progressReady.isCompleted) progressReady.complete();
          return PopScope(
            canPop: false,
            child: AlertDialog(
              title: Text(l10n.exportFolderZip),
              content: Column(mainAxisSize: MainAxisSize.min, children: [
                CircularProgressIndicator(semanticsLabel: l10n.loading),
                const SizedBox(height: 16), Text(l10n.loading),
              ]),
            ),
          );
        },
      ));
      await progressReady.future;
      work = await (await getTemporaryDirectory()).createTemp('folder-export-');
      final output = p.join(work.path,
          '${DocumentFolderExportService.safeName(folder.name)}.zip');
      final sources = <({String name, String? source})>[];
      for (final entry in entries) {
        sources.add((name: entry.archivePath, source: entry.document.isFolder
            ? null : await _service.resolveFilePath(entry.document)));
      }
      await DocumentFolderExportService.writeZip(output, sources);
      if (progressContext case final ctx? when ctx.mounted) {
        Navigator.of(ctx).pop();
        progressContext = null;
      }
      if (!mounted) return;
      await _handleExportedFiles([File(output)], p.basename(output), folder);
    } catch (error) {
      await AppLogger.log('Folder ZIP export failed: $error');
      if (work != null && await work.exists()) await work.delete(recursive: true);
      if (progressContext case final ctx? when ctx.mounted) {
        Navigator.of(ctx).pop();
        progressContext = null;
      }
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        showStatusMessage(context, '${l10n.exportError}: ${l10n.technicalErrorGeneric}');
      }
    } finally {
      if (progressContext case final ctx? when ctx.mounted) Navigator.of(ctx).pop();
      // Keep successfully exported files available to the platform share sheet.
      _folderExportBusy = false;
    }
  }

  Future<void> _exportDocument(DocumentItem doc) async {
    if (doc.isFolder) {
      await _exportFolder(doc);
      return;
    }
    if (_isRemoteAudioDocument(doc)) {
      _showSnack(AppLocalizations.of(context).librivoxNotTextExportable);
      return;
    }
    String? format = await showDialog<String>(
      barrierDismissible: false,
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(AppLocalizations.of(context).exportDocument),
        content: Text(AppLocalizations.of(context).exportFormatPrompt),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(AppLocalizations.of(ctx).cancel)),
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'txt'),
            child: Text(AppLocalizations.of(context).textFormat),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'md'),
            child: Text(AppLocalizations.of(context).markdownFormat),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'html'),
            child: Text(AppLocalizations.of(context).htmlFormat),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'pdf'),
            child: Text(AppLocalizations.of(context).pdfFormat),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'docx'),
            child: Text(AppLocalizations.of(context).docxFormat),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'epub'),
            child: Text(AppLocalizations.of(context).epubFormat),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'audiobook_mp3'),
            child: Text(AppLocalizations.of(context).audiobookMp3Format),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'audiobook_m4b'),
            child: Text(AppLocalizations.of(context).audiobookM4bFormat),
          ),
        ],
      ),
    );

    if (format == null || !mounted) return;

    final l10n = AppLocalizations.of(context);
    try {
      await AppLogger.log('Inizio esportazione documento in formato $format');
      final text = await _exportTextForDocument(doc);
      await AppLogger.log(
          'Testo estratto correttamente (lunghezza: ${text.length})');

      final appDir = await getTemporaryDirectory();
      // Only names for this new export are localized. The source document's
      // saved name and identity stay intact.
      final baseName = _safeExportBaseName(doc.displayName, l10n);
      String? path;
      String? saveName;

      if (format == 'txt') {
        path = '${appDir.path}/${baseName}_export.txt';
        saveName = _exportLibraryFileName(baseName, 'txt', l10n);
        await AppLogger.log('Scrittura file txt in: $path');
        await File(path).writeAsString(normalizeDocumentUnicode(text));
        await AppLogger.log('File txt scritto');
      } else if (format == 'md' || format == 'html') {
        path = '${appDir.path}/${baseName}_export.$format';
        saveName = _exportLibraryFileName(baseName, format, l10n);
        await TextDocumentExportService().write(
          path: path,
          text: text,
          format: format == 'md' ? TextDocumentExportFormat.markdown : TextDocumentExportFormat.html,
          title: doc.displayName,
          language: l10n.localeName,
        );
      } else if (format == 'pdf') {
        await AppLogger.log('Inizio generazione PDF');
        path = await _generatePdf(baseName, text, appDir.path);
        saveName = _exportLibraryFileName(baseName, 'pdf', l10n);
        await AppLogger.log('PDF generato in: $path');
      } else if (format == 'docx') {
        await AppLogger.log('Inizio generazione DOCX Unicode');
        path = await _generateDocx(baseName, text, appDir.path);
        saveName = _exportLibraryFileName(baseName, 'docx', l10n);
        await AppLogger.log('DOCX generato in: $path');
      } else if (format == 'epub') {
        await AppLogger.log('Inizio generazione EPUB Unicode');
        path = await _generateEpub(baseName, text, appDir.path);
        saveName = _exportLibraryFileName(baseName, 'epub', l10n);
        await AppLogger.log('EPUB generato in: $path');
      } else if (format == 'audiobook_mp3' || format == 'audiobook_m4b') {
        final audioFormat = format == 'audiobook_mp3'
            ? AudiobookExportFormat.mp3
            : AudiobookExportFormat.m4b;
        final book = await _generateAudiobook(doc.id, baseName, text, appDir.path, audioFormat);
        if (book == null || !mounted) return;
        final name = book.numbered ? null
            : _exportLibraryFileName(baseName, audioFormat.extension, l10n, audiobook: true);
        await _handleExportedFiles(book.files, name, doc);
        return;
      }

      if (path != null && saveName != null && mounted) {
        await _handleExportedFiles([File(path)], saveName, doc);
      }
    } on AudiobookTooShort catch (error) {
      if (mounted) showStatusMessage(context, l10n.splitRange(error.maxParts));
    } catch (e) {
      dev.log('Errore durante l\'esportazione: $e');
      await AppLogger.log('Errore esportazione: $e');
      if (mounted) {
                showStatusMessage(context, '${AppLocalizations.of(context).exportError}: ${AppLocalizations.of(context).technicalErrorGeneric}');
      }
    }
  }

  Future<void> _handleExportedFiles(
    List<File> files,
    String? saveName,
    DocumentItem sourceDocument,
  ) async {
    final l10n = AppLocalizations.of(context);
    final action = await showDialog<_ExportAction>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.exportCompleteTitle),
        content: Text(files.length == 1
            ? l10n.exportCompleteMessage
            : '${l10n.audiobookPartCount(files.length)}. ${l10n.audiobookPartsReady}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, _ExportAction.saveInSonarpad),
            child: Text(l10n.saveInSonarpad),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, _ExportAction.share),
            child: Text(l10n.share),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, _ExportAction.close),
            child: Text(l10n.cancel),
          ),
        ],
      ),
    );

    if (!mounted || action == null || action == _ExportAction.close) {
      await AppLogger.log('Esportazione completata: nessuna azione successiva');
      return;
    }

    if (action == _ExportAction.share) {
      if (!await _authorizeDocumentShare(sourceDocument)) {
        await AppLogger.log(
          'Condivisione file esportato annullata: protezione password',
        );
        return;
      }
      await AppLogger.log('Avvio condivisione file esportati: ${files.length}');
      await SharePlus.instance.share(
        ShareParams(
          files: [for (final file in files) XFile(file.path)],
          text: files.length == 1 ? p.basename(files.single.path) : sourceDocument.displayName,
          sharePositionOrigin: () {
            final box = context.findRenderObject() as RenderBox?;
            return box == null ? null : box.localToGlobal(Offset.zero) & box.size;
          }(),
        ),
      );
      await AppLogger.log('Condivisione file esportato completata o chiusa');
      return;
    }

    if (saveName == null) {
      final count = await _service.saveMediaParts(sourceDocument, files);
      await _load();
      if (mounted) showStatusMessage(context, l10n.splitSaved(count));
      return;
    }
    final path = files.single.path;
    await AppLogger.log('Salvataggio file esportato in Sonarpad: $path');
    final doc = await _service.importFile(
      File(path),
      originalName: saveName,
      parentId: widget.folderId,
    );
    await _service.add(doc);
    await _load();
    if (!mounted) return;
    setState(() {});
        showStatusMessage(context, l10n.exportSavedInSonarpad);
    await AppLogger.log(
      'File esportato salvato nei Documenti: name=${doc.name} path=${doc.path}',
    );
  }

  Future<String> _exportTextForDocument(DocumentItem doc, {bool requestPdfPassword = false}) async {
    final l10n = AppLocalizations.of(context);
    await AppLogger.log('Cerco file modificato per ${doc.id}');
    final editedPath = await _service.resolveEditedFilePath(doc);
    if (editedPath != null && await File(editedPath).exists()) {
      await AppLogger.log('Trovato file modificato, lettura...');
      final text = normalizeDocumentUnicode(
        await File(editedPath).readAsString(),
      );
      if (text.trim().isNotEmpty) return text;
      throw Exception(l10n.modifiedDocumentNoExportableText);
    }

    await AppLogger.log('Cerco file originale per ${doc.id}');
    final resolvedPath = await _service.resolveFilePath(doc);
    await AppLogger.log(
        'Estrazione testo da file originale (estensione: ${doc.extension})');
    final includeFootnotes = doc.extension.toLowerCase() == 'epub' &&
        await AppSettingsService().includeEpubFootnotesInText();
    var result = await DocumentTextExtractor().extract(
      path: resolvedPath,
      extension: doc.extension,
      includeEpubFootnotesInText: includeFootnotes,
      footnoteLabel: l10n.documentFootnoteLabel,
    );
    String? password;
    while (requestPdfPassword && result.passwordRequired) {
      if (!mounted) throw StateError('Cancelled');
      password = await showDialog<String>(context: context, barrierDismissible: false, builder: (_) => DocumentPasswordDialog(
        title: l10n.documentPasswordRequiredTitle,
        prompt: l10n.enterDocumentPasswordToOpen,
        passwordLabel: l10n.documentPassword,
        confirmPasswordLabel: l10n.confirmDocumentPassword,
        requiredMessage: l10n.documentPasswordRequired,
        mismatchMessage: l10n.documentPasswordsDoNotMatch,
        invalidMessage: l10n.incorrectDocumentPassword,
        initialError: password == null ? null : l10n.incorrectDocumentPassword,
      ));
      if (password == null || !mounted) throw StateError('Cancelled');
      result = await DocumentTextExtractor().extract(
        path: resolvedPath, extension: doc.extension, pdfPassword: password,
      );
    }
    if (result.text.trim().isEmpty) {
      throw Exception(result.error == null ? l10n.noExportableTextFound : l10n.technicalErrorGeneric);
    }
    return result.text;
  }

  Future<String> _generateDocx(
      String baseName, String text, String outDir) async {
    final path = '$outDir/${baseName}_export.docx';
    final bytes = DocxExportService().buildDocx(text);
    await File(path).writeAsBytes(bytes, flush: true);
    return path;
  }

  Future<String> _generateEpub(
      String baseName, String text, String outDir) async {
    final path = '$outDir/${baseName}_export.epub';
    final bytes = EpubExportService().buildEpub(text, title: baseName);
    await File(path).writeAsBytes(bytes, flush: true);
    return path;
  }

  Future<({List<File> files, bool numbered})?> _generateAudiobook(
    String documentId,
    String baseName,
    String text,
    String outDir,
    AudiobookExportFormat format,
  ) async {
    final l10n = AppLocalizations.of(context);
    final service = AudiobookExportService();
    final previous = await service.findResume(
      documentId: documentId,
      title: baseName,
      text: text,
      format: format,
    );
    if (!mounted) return null;
    final choice = await chooseAudiobookExport(context, previous);
    if (choice == null || !mounted) return null;
    final selection = choice.selection;
    final progressNotifier = ValueNotifier<_AudiobookExportProgressUi>(
      _AudiobookExportProgressUi(
        message: l10n.audiobookExportPreparing,
        value: 0,
      ),
    );

    Future<void>? dialogFuture;
    if (mounted) {
      dialogFuture = showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => PopScope(
          canPop: false,
          child: AlertDialog(
            title: Text(AppLocalizations.of(ctx).audiobookExportProgressTitle),
            content: ValueListenableBuilder<_AudiobookExportProgressUi>(
              valueListenable: progressNotifier,
              builder: (context, progress, _) {
                final percent = progress.value == null
                    ? null
                    : (progress.value!.clamp(0.0, 1.0) * 100).round();
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      container: true,
                      child: Text(progress.message),
                    ),
                    const SizedBox(height: 16),
                    LinearProgressIndicator(value: progress.value),
                    if (percent != null) ...[
                      const SizedBox(height: 8),
                      Text('$percent%'),
                    ],
                  ],
                );
              },
            ),
          ),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 80));
    }
    try {
      final files = await service.export(
        documentId: documentId,
        resume: choice.resume,
        text: text,
        title: baseName,
        outputDirectory: outDir,
        format: format,
        selection: selection,
        fileNameSuffix: l10n.documentExportAudiobookSuffix,
        announcePart: l10n.audiobookAnnouncePart,
        onProgress: (progress) {
          // Skip updates for blocks already counted in the resume dialog.
          if (progress.stage == AudiobookExportProgressStage.generating &&
              progress.current < (choice.resume?.completed ?? 0)) {
            return;
          }
          progressNotifier.value = _AudiobookExportProgressUi(
            message: _audiobookExportProgressMessage(l10n, progress),
            value: progress.value,
          );
        },
      );
      return (files: files, numbered: selection.parts > 0);
    } finally {
      if (mounted && dialogFuture != null) {
        Navigator.of(context, rootNavigator: true).pop();
        await dialogFuture.catchError((_) {});
      }
      progressNotifier.dispose();
    }
  }

  String _audiobookExportProgressMessage(
    AppLocalizations l10n,
    AudiobookExportProgress progress,
  ) {
    switch (progress.stage) {
      case AudiobookExportProgressStage.preparing:
        return l10n.audiobookExportPreparing;
      case AudiobookExportProgressStage.generating:
        final total = progress.total <= 0 ? 1 : progress.total;
        final current = progress.current.clamp(0, total);
        return '${l10n.audiobookExportGeneratingAudio} $current/$total';
      case AudiobookExportProgressStage.converting:
        if (progress.total > 1) {
          return '${l10n.audiobookExportConvertingAudio} ${progress.current}/${progress.total}';
        }
        return l10n.audiobookExportConvertingAudio;
      case AudiobookExportProgressStage.finalizing:
        return l10n.audiobookExportFinalizing;
    }
  }

  String _safeExportBaseName(String value, AppLocalizations l10n) {
    final cleaned = value
        .replaceAll('/', ' ')
        .replaceAll('\\', ' ')
        .replaceAll(':', ' ')
        .replaceAll('*', ' ')
        .replaceAll('?', ' ')
        .replaceAll('"', ' ')
        .replaceAll('<', ' ')
        .replaceAll('>', ' ')
        .replaceAll('|', ' ')
        .split(' ')
        .where((part) => part.trim().isNotEmpty)
        .join(' ')
        .trim();
    return cleaned.isEmpty ? l10n.documentExportFallbackName : cleaned;
  }

  String _exportLibraryFileName(
    String baseName,
    String extension,
    AppLocalizations l10n, {
    bool audiobook = false,
  }) {
    if (audiobook) {
      return '$baseName - ${l10n.documentExportAudiobookSuffix}.$extension';
    }
    return '$baseName.$extension';
  }

  Future<String> _generatePdf(
      String baseName, String text, String outDir) async {
    final bytes = await PdfExportService().buildPdf(text);
    final path = '$outDir/${baseName}_export.pdf';
    await File(path).writeAsBytes(bytes);
    return path;
  }

  bool _canTranslateDocument(DocumentItem doc) => !doc.isFolder &&
      const {'txt', 'md', 'html', 'htm', 'rtf', 'pdf', 'epub', 'docx', 'doc'}
          .contains(doc.extension.toLowerCase());

  Future<void> _translateDocument(DocumentItem doc) async {
    if (!_canTranslateDocument(doc) || !await _authorizeDocumentOpen(doc) || !mounted) return;
    final translated = await Navigator.of(context).push<DocumentItem>(MaterialPageRoute(
      settings: const RouteSettings(name: '/documents/translate'),
      builder: (_) => DocumentTranslationScreen(
        document: doc, library: _service,
        loadText: () => _exportTextForDocument(doc, requestPdfPassword: true),
      ),
    ));
    if (!mounted) return;
    if (translated != null) {
      await _service.load();
      if (!mounted) return;
      setState(() {});
      await _openDocument(translated);
    }
  }

  bool _openingSplit = false;

  Future<void> _splitDocument(DocumentItem doc) async {
    if (_openingSplit) return;
    _openingSplit = true;
    try {
      if (!await _authorizeDocumentOpen(doc) || !mounted) return;
      final DocumentSplitScreen screen;
      if (localMediaEnabled && _isLocalMediaDocument(doc)) {
        final info = await MediaJoinService().probe(await _service.resolveFilePath(doc));
        screen = DocumentSplitScreen.media(document: doc, info: info);
      } else {
        final text = await _exportTextForDocument(doc, requestPdfPassword: true);
        screen = DocumentSplitScreen(document: doc, text: text);
      }
      if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
      final count = await Navigator.of(context).push<int>(MaterialPageRoute(
        builder: (_) => screen,
      ));
      if (count == null || !mounted) return;
      await _service.load();
      if (!mounted) return;
      setState(() {});
      _showSnack(AppLocalizations.of(context).splitSaved(count));
    } catch (error) {
      if (mounted && !(error is StateError && error.message == 'Cancelled')) {
        final l = AppLocalizations.of(context);
        _showSnack(_isLocalMediaDocument(doc) ? l.technicalErrorGeneric : l.noExportableTextFound);
      }
    } finally {
      _openingSplit = false;
    }
  }

  Future<DocumentItem?> _withRarPassword(
      Future<DocumentItem> Function(String?) operation) async {
    String? password;
    while (mounted) {
      try {
        return await operation(password);
      } catch (error) {
        if (!RarDocumentArchive.needsPassword(error)) rethrow;
        if (!mounted) return null;
        final l10n = AppLocalizations.of(context);
        password = await showDialog<String>(
          context: context, barrierDismissible: false,
          builder: (_) => DocumentPasswordDialog(
            title: l10n.documentPassword,
            prompt: l10n.enterCurrentDocumentPassword,
            passwordLabel: l10n.documentPassword,
            confirmPasswordLabel: l10n.confirmDocumentPassword,
            requiredMessage: l10n.documentPasswordRequired,
            mismatchMessage: l10n.documentPasswordsDoNotMatch,
            invalidMessage: l10n.incorrectDocumentPassword,
            initialError: password == null ? null : l10n.incorrectDocumentPassword,
          ),
        );
        if (password == null) return null;
      }
    }
    return null;
  }

  Future<void> _openDocument(DocumentItem doc) async {
    if (!audioCatalogsEnabled && _isRemoteAudioDocument(doc)) return;
    if (!localMediaEnabled && _isLocalMediaDocument(doc)) return;
    if (doc.isFolder) {
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => DocumentsScreen(folderId: doc.id),
        ),
      );
      if (mounted) {
        await _service.load();
        setState(() {});
      }
      return;
    }

    if (!await _authorizeDocumentOpen(doc)) return;
    if (!mounted) return;

    if (const ['zip', 'rar'].contains(doc.extension.toLowerCase())) {
      if (_loading) return;
      setState(() => _loading = true);
      DocumentItem? folder;
      try {
        folder = doc.extension.toLowerCase() == 'rar'
          ? await _withRarPassword((password) => _service.openRar(doc, password: password))
          : await _service.openZip(doc);
      } catch (error) {
        await AppLogger.log('Documents: archive opening failed: ${error.runtimeType}');
        if (mounted) {
          _showSnack(AppLocalizations.of(context).fileOpenError(
            AppLocalizations.of(context).technicalErrorGeneric));
        }
      } finally {
        if (mounted) setState(() => _loading = false);
      }
      if (mounted && folder != null) await _openDocument(folder);
      return;
    }

    if (podcastsAndCreationEnabled && doc.extension.toLowerCase() == 'json') {
      final path = await _service.resolveFilePath(doc);
      final isProject = await isAudioDescriptionProjectFile(path);
      if (!mounted) return;
      if (isProject) {
        await Navigator.of(context).push(
          MaterialPageRoute<void>(
            settings: const RouteSettings(name: '/edit_audio_description_project'),
            builder: (_) => AudioDescriptionProjectEditorScreen(
              initialProjectPath: path,
            ),
          ),
        );
        if (mounted) await _load();
        return;
      }
    }

    if (audioCatalogsEnabled && _isLibrivoxDocument(doc)) {
      try {
        final book = librivoxBookFromLibraryPath(doc.path);
        await Navigator.of(context).push(
          MaterialPageRoute<void>(
            settings: const RouteSettings(name: '/librivox/saved'),
            builder: (_) => LibrivoxSavedBookScreen(book: book),
          ),
        );
      } catch (e) {
        if (mounted) _showSnack(AppLocalizations.of(context).error(AppLocalizations.of(context).technicalErrorGeneric));
      }
      return;
    }

    if (audioCatalogsEnabled && _isInternetArchiveDocument(doc)) {
      try {
        final item = internetArchiveItemFromLibraryPath(doc.path);
        await Navigator.of(context).push(
          MaterialPageRoute<void>(
            settings: const RouteSettings(name: '/internet_archive/saved'),
            builder: (_) => InternetArchiveSavedItemScreen(item: item),
          ),
        );
      } catch (e) {
        if (mounted) _showSnack(AppLocalizations.of(context).error(AppLocalizations.of(context).technicalErrorGeneric));
      }
      return;
    }

    if (localMediaEnabled && _isLocalMediaDocument(doc)) {
      try {
        final resolvedPath = await _service.resolveFilePath(doc);
        final isVideo = _isLocalVideoDocument(doc);
        if (!mounted) return;
        final episode = PodcastEpisode(
          title: doc.displayName,
          description: doc.displayName,
          audioUrl: Uri.file(resolvedPath).toString(),
          id: 'document_media:${doc.id}',
        );
        await Navigator.of(context).push(
          MaterialPageRoute<void>(
            settings: const RouteSettings(name: '/documents/media_player'),
            builder: (_) => PodcastEpisodePlayerScreen(
              episode: episode,
              localDocument: true,
              isVideoSupported: isVideo,
              startWithVideo: isVideo,
            ),
          ),
        );
      } catch (e) {
        if (mounted) _showSnack(AppLocalizations.of(context).error(AppLocalizations.of(context).technicalErrorGeneric));
      }
      return;
    }

    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DocumentReaderScreen(document: doc),
        settings: const RouteSettings(name: '/documents/reader'),
      ),
    );
    if (mounted) {
      await _service.load();
      setState(() {});
    }
  }

  Future<void> _createDocument() async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => DocumentEditorScreen(service: _service),
      ),
    );
    if (result == true && mounted) {
      await _load();
      setState(() {});
    }
  }

  Future<void> _openExternalSources() async {
    final l10n = AppLocalizations.of(context);
    SimpleDialogOption sourceOption({
      required String value,
      required IconData icon,
      required String title,
    }) {
      return SimpleDialogOption(
        key: ValueKey('external_source_$value'),
        onPressed: () => Navigator.pop(context, value),
        child: Row(
          children: [
            Icon(icon),
            const SizedBox(width: 16),
            Expanded(child: Text(title)),
          ],
        ),
      );
    }

    final source = await showDialog<String>(
      barrierDismissible: false,
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(l10n.importExternalSourcesTitle),
        children: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(AppLocalizations.of(ctx).cancel)),
          if (Platform.isIOS)
            sourceOption(
              value: 'itunes',
              icon: Icons.apple,
              title: l10n.importDocumentsFromITunes,
            ),
          sourceOption(
            value: 'dropbox',
            icon: Icons.cloud_outlined,
            title: l10n.importFromDropbox,
          ),
          sourceOption(
            value: 'gutenberg',
            icon: Icons.public,
            title: l10n.importFromProjectGutenberg,
          ),
          if (audioCatalogsEnabled) ...[
            sourceOption(
              value: 'internet_archive',
              icon: Icons.archive_outlined,
              title: l10n.importFromInternetArchive,
            ),
            sourceOption(
              value: 'librivox',
              icon: Icons.headphones,
              title: l10n.importFromLibriVox,
            ),
          ],
          sourceOption(
            value: 'poetrydb',
            icon: Icons.format_quote,
            title: l10n.importFromPoetryDb,
          ),
        ],
      ),
    );

    if (!mounted || source == null) return;

    if (source == 'itunes') {
      await _importSharedDocuments();
      if (mounted) {
        await _load();
        setState(() {});
      }
    } else if (source == 'dropbox') {
      await Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (_) => DropboxBrowserScreen(
            documentService: _service,
            onOpenDocument: _openDocument,
          ),
        ),
      );
      if (mounted) {
        await _load();
        if (!mounted) return;
        setState(() {});
      }
    } else if (source == 'gutenberg') {
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          settings: const RouteSettings(name: '/gutenberg'),
          builder: (_) => GutenbergScreen(parentId: widget.folderId),
        ),
      );
      if (mounted) {
        await _load();
        setState(() {});
      }
    } else if (audioCatalogsEnabled && source == 'internet_archive') {
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          settings: const RouteSettings(name: '/internet_archive'),
          builder: (_) => InternetArchiveScreen(parentId: widget.folderId),
        ),
      );
      if (mounted) {
        await _load();
        setState(() {});
      }
    } else if (audioCatalogsEnabled && source == 'librivox') {
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          settings: const RouteSettings(name: '/librivox'),
          builder: (_) => LibrivoxScreen(parentId: widget.folderId),
        ),
      );
      if (mounted) {
        await _load();
        setState(() {});
      }
    } else if (source == 'poetrydb') {
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          settings: const RouteSettings(name: '/poetrydb'),
          builder: (_) => PoetryDbScreen(parentId: widget.folderId),
        ),
      );
      if (mounted) {
        await _load();
        setState(() {});
      }
    }
  }

  bool _isLibrivoxDocument(DocumentItem doc) => doc.extension == 'librivox';

  bool _isInternetArchiveDocument(DocumentItem doc) =>
      doc.extension == 'archiveaudio';

  bool _isRemoteAudioDocument(DocumentItem doc) =>
      _isLibrivoxDocument(doc) || _isInternetArchiveDocument(doc);

  bool _isLocalVideoDocument(DocumentItem doc) {
    final ext = doc.extension.toLowerCase();
    return videoDocumentExtensions.contains(ext);
  }

  bool _isLocalMediaDocument(DocumentItem doc) {
    final ext = doc.extension.toLowerCase();
    return localMediaDocumentExtensions.contains(ext);
  }


  Widget _buildSharedAccessibleDocumentsList(
    List<DocumentItem> docs,
    AppLocalizations l10n, {
    String? statusMessage,
  }) {
    String formattedDate(DateTime dt) =>
        '${dt.day.toString().padLeft(2, '0')}/'
        '${dt.month.toString().padLeft(2, '0')}/${dt.year}';

    final rows = <AccessibleListRow>[
      if (!_isSearchResults) ..._searchRows(l10n),
      if (statusMessage != null)
        AccessibleListRow(
          id: 'documents_status',
          kind: 'label',
          accessibilityButtonTrait: false,
          title: statusMessage,
          flutterChild: Text(statusMessage),
        )
      else if (docs.isEmpty) AccessibleListRow(
        id: 'documents_empty', kind: 'label',
        title: _isSearchResults ? l10n.noDocumentSearchResults(widget.searchQuery!) : l10n.noDocumentsInLibrary,
        flutterChild: _isSearchResults
            ? Text(l10n.noDocumentSearchResults(widget.searchQuery!)) : const _EmptyState(),
      ),
    ];
    final folderDocs = _folderDocuments;
    for (var index = 0; index < docs.length; index++) {
      final doc = docs[index];
      final folderIndex = folderDocs.indexWhere((item) => item.id == doc.id);
      final canPlay = _canPlayFolder(doc);
      final canResume = canPlay && _canResumeFolder(doc);
      final actions = <AccessibleCustomAction>[
        if (canResume) AccessibleCustomAction(id: 'resume_folder', label: l10n.resumeFolderPlayback),
        if (canPlay) AccessibleCustomAction(id: 'play_folder', label: l10n.playEntireFolder),
        if (folderDocs.length > 1) AccessibleCustomAction(id: 'sort_favorites', label: l10n.favoritesSortAlphabetically),
        if (folderDocs.length > 1) AccessibleCustomAction(id: 'sort_by_date_added', label: l10n.documentsSortByDateAdded),
        if (_canTranslateDocument(doc))
          AccessibleCustomAction(id: 'translate', label: l10n.translateDocument),
        if (_canTranslateDocument(doc) || _isLocalMediaDocument(doc))
          AccessibleCustomAction(id: 'split_document', label: _splitLabel(doc, l10n)),
        AccessibleCustomAction(
          id: 'remove',
          label: doc.isFolder ? l10n.removeFolder : l10n.removeDocument,
        ),
        if (!doc.isFolder)
          AccessibleCustomAction(id: 'rename', label: l10n.rename),
        if (_canPasswordProtectDocument(doc))
          AccessibleCustomAction(
            id: 'password_protection',
            label: doc.isPasswordProtected
                ? l10n.removeDocumentPasswordProtection
                : l10n.protectDocumentWithPassword,
          ),
        if (_canShareDocument(doc))
          AccessibleCustomAction(id: 'share', label: l10n.shareOriginalFile),
        if (!_isRemoteAudioDocument(doc) && !_isLocalMediaDocument(doc))
          AccessibleCustomAction(id: 'export', label: doc.isFolder ? l10n.exportFolderZip : l10n.exportDocument),
        if (folderIndex > 0)
          AccessibleCustomAction(id: 'move_up', label: l10n.moveUp),
        if (folderIndex < folderDocs.length - 1)
          AccessibleCustomAction(id: 'move_down', label: l10n.moveDown),
        AccessibleCustomAction(
          id: 'move_position',
          label: l10n.moveToPosition,
        ),
      ];
      rows.add(AccessibleListRow(
        id: doc.id,
        title: doc.displayName,
        subtitle: doc.isFolder
            ? l10n.documentAddedOn(formattedDate(doc.addedAt))
            : '${doc.extension.toUpperCase()} · ${l10n.documentAddedOn(formattedDate(doc.addedAt))}',
        accessibilityLabel:
            '${doc.isFolder ? '${l10n.folderTypeLabel} ' : ''}${doc.displayName}, '
            '${doc.isFolder ? '' : '${l10n.documentTypeDescription(doc.extension.toUpperCase())}, '}'
            '${l10n.documentAddedOn(formattedDate(doc.addedAt))}'
            '${doc.isPasswordProtected ? ', ${l10n.documentPasswordProtectedStatus}' : ''}',
        hint: doc.isFolder ? l10n.openFolderHint : l10n.openDocumentHint,
        kind: 'action',
        actions: actions,
        visualActions: [
          if (canResume) AccessibleVisualAction(id: 'resume_folder', label: l10n.resumeFolderPlayback, icon: 'play'),
          if (canPlay) AccessibleVisualAction(id: 'play_folder', label: l10n.playEntireFolder, icon: 'playlist_play'),
          if (folderDocs.length > 1) AccessibleVisualAction(id: 'sort_favorites', label: l10n.favoritesSortAlphabetically, icon: 'list'),
          if (folderDocs.length > 1) AccessibleVisualAction(id: 'sort_by_date_added', label: l10n.documentsSortByDateAdded, icon: 'calendar'),
          if (_canTranslateDocument(doc))
            AccessibleVisualAction(id: 'translate', label: l10n.translateDocument, icon: 'translate'),
          if (_canTranslateDocument(doc) || _isLocalMediaDocument(doc))
            AccessibleVisualAction(id: 'split_document', label: _splitLabel(doc, l10n), icon: 'split'),
          if (!doc.isFolder)
            AccessibleVisualAction(
              id: 'select',
              label: l10n.selectDocuments,
              icon: 'select',
            ),
          if (!doc.isFolder)
            AccessibleVisualAction(
              id: 'rename',
              label: l10n.rename,
              icon: 'edit',
            ),
          if (_canPasswordProtectDocument(doc))
            AccessibleVisualAction(
              id: 'password_protection',
              label: doc.isPasswordProtected
                  ? l10n.removeDocumentPasswordProtection
                  : l10n.protectDocumentWithPassword,
              icon: doc.isPasswordProtected ? 'lock_open' : 'lock',
            ),
        ],
      ));
    }

    return UniversalAccessibleList(
      key: ValueKey('shared-documents-${widget.folderId ?? 'root'}-${docs.length}'),
      controller: _accessibleListController,
      debugTag: 'documents',
      sections: [AccessibleListSection(rows: rows)],
      onEvent: (event) async {
        final id = event.id;
        if (id == null) return;
        final index = docs.indexWhere((doc) => doc.id == id);
        if (index < 0) return;
        final doc = docs[index];
        if (event.type == 'activate') {
          await _openDocument(doc);
        } else if (event.type == 'customAction') {
          switch (event.action) {
            case 'play_folder': await _playFolder(doc); break;
            case 'resume_folder': await _playFolder(doc, resume: true); break;
            case 'sort_favorites': await _handleAction(_DocumentAction.sortAlphabetically, doc); break;
            case 'sort_by_date_added': await _handleAction(_DocumentAction.sortByDateAdded, doc); break;
            case 'translate': await _translateDocument(doc); break;
            case 'split_document': await _splitDocument(doc); break;
            case 'select': await _selectDocuments(initialDocumentId: doc.id); break;
            case 'remove': await _remove(doc.id); break;
            case 'rename': await _renameDocument(doc); break;
            case 'password_protection': await _toggleDocumentPasswordProtection(doc); break;
            case 'share': await _shareDocument(doc); break;
            case 'export': await _exportDocument(doc); break;
            case 'move_up': await _handleAction(_DocumentAction.moveUp, doc); break;
            case 'move_down': await _handleAction(_DocumentAction.moveDown, doc); break;
            case 'move_position': await _handleAction(_DocumentAction.moveToPosition, doc); break;
          }
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final docs = _displayedDocs;
    final currentFolderName = widget.folderId != null
        ? (_service.documents
            .where((d) => d.id == widget.folderId)
            .firstOrNull?.name ?? l10n.documents)
        : l10n.documents;

    return Scaffold(
      appBar: SonarpadAppBar(
        title: Text(_isSearchResults ? l10n.searchResults : currentFolderName),
        showHomeButton: !_isSearchResults,
        actions: _isSearchResults ? [] : [
          IconButton(
            key: const ValueKey('documents_select_action'),
            icon: const Icon(Icons.playlist_add_check),
            tooltip: l10n.selectDocuments,
            onPressed: _selectableDocuments.isEmpty ? null : () => _selectDocuments(),
          ),
          IconButton(
            icon: const Icon(Icons.note_add),
            tooltip: l10n.writeNewDocument,
            onPressed: _createDocument,
          ),
          PopupMenuButton<String>(
            onSelected: (value) async {
              if (value == 'new_folder') {
                final ctrl = TextEditingController();
                final name = await showDialog<String>(
                  context: context,
                  barrierDismissible: false,
                  builder: (ctx) => AlertDialog(
                    title: Text(AppLocalizations.of(context).newFolder),
                    content: TextField(
                      controller: ctrl,
                      autofocus: true,
                      decoration: InputDecoration(
                        hintText: AppLocalizations.of(context).folderNameHint,
                      ),
                    ),
                    actions: [
                      TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: Text(AppLocalizations.of(context).cancel)),
                      TextButton(
                          onPressed: () => Navigator.pop(ctx, ctrl.text),
                          child: Text(AppLocalizations.of(context).create)),
                    ],
                  ),
                );
                if (name != null && name.trim().isNotEmpty) {
                  await _service.createFolder(name.trim(),
                      parentId: widget.folderId);
                  setState(() {});
                }
              } else if (value == 'external_sources') {
                await _openExternalSources();
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'new_folder',
                child: Text(AppLocalizations.of(context).createNewFolder),
              ),
              PopupMenuItem(
                value: 'external_sources',
                child:
                    Text(AppLocalizations.of(context).importExternalSources),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: Column(children: [
          if (!_isSearchResults && !useSharedAccessibleViewModel)
            Padding(padding: const EdgeInsets.all(16), child: Column(
              children: _searchRows(l10n).map((row) => row.flutterChild!).toList(),
            )),
          Expanded(child: useSharedAccessibleViewModel
            ? _buildSharedAccessibleDocumentsList(
                _loading || _errorMessage != null ? <DocumentItem>[] : docs,
                l10n,
                statusMessage: _loading ? l10n.loading : _errorMessage,
              )
            : _loading
                ? const Center(child: CircularProgressIndicator())
                : _errorMessage != null
                    ? _ErrorState(message: _errorMessage!)
                    : docs.isEmpty
                        ? (_isSearchResults ? Center(child: Text(l10n.noDocumentSearchResults(widget.searchQuery!))) : const _EmptyState())
                        : ListView.separated(
                        key: PageStorageKey<String>(
                          'documents_${widget.folderId ?? 'root'}',
                        ),
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                        scrollCacheExtent: accessibilityListCacheExtent(context),
                        itemCount: docs.length,
                        findItemIndexCallback: (key) {
                          if (key is! ValueKey<String>) return null;
                          const prefix = 'document_item_';
                          if (!key.value.startsWith(prefix)) return null;
                          final id = key.value.substring(prefix.length);
                          final itemIndex =
                              docs.indexWhere((doc) => doc.id == id);
                          return itemIndex < 0 ? null : itemIndex;
                        },
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final doc = docs[index];
                          final folderDocs = _folderDocuments;
                          final folderIndex = folderDocs.indexWhere((item) => item.id == doc.id);
                          final isFirst = folderIndex == 0;
                          final isLast = folderIndex == folderDocs.length - 1;

                          return _DocumentTile(
                            key: ValueKey<String>('document_item_${doc.id}'),
                            doc: doc,
                            isFirst: isFirst,
                            isLast: isLast,
                            onPlayFolder: _canPlayFolder(doc) ? () => _playFolder(doc) : null,
                            onResumeFolder: _canResumeFolder(doc) ? () => _playFolder(doc, resume: true) : null,
                            onOpen: () => _openDocument(doc),
                            onSelect: doc.isFolder
                                ? null
                                : () => _selectDocuments(
                                      initialDocumentId: doc.id,
                                    ),
                            onRemove: () => _remove(doc.id),
                            onRename: () => _renameDocument(doc),
                            onTranslate: _canTranslateDocument(doc) ? () => _translateDocument(doc) : null,
                            onSplit: _canTranslateDocument(doc) || _isLocalMediaDocument(doc) ? () => _splitDocument(doc) : null,
                            canPasswordProtect:
                                _canPasswordProtectDocument(doc),
                            onPasswordProtection: () =>
                                _toggleDocumentPasswordProtection(doc),
                            canShare: _canShareDocument(doc),
                            onShare: () => _shareDocument(doc),
                            onExport: () => _exportDocument(doc),
                            onAction: (action) => _handleAction(action, doc),
                          );
                        },
                      )),
        ]),
      ),
      floatingActionButton: _isSearchResults ? null : Semantics(
        button: true,
        label: l10n.addDocumentToLibraryHint,
        excludeSemantics: true,
        child: FloatingActionButton(
          onPressed: _addToLibrary,
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Tile documento
// ---------------------------------------------------------------------------

class _DocumentTile extends StatelessWidget {
  final DocumentItem doc;
  final bool isFirst;
  final bool isLast;
  final VoidCallback? onPlayFolder;
  final VoidCallback? onResumeFolder;
  final VoidCallback onOpen;
  final VoidCallback? onSelect;
  final VoidCallback onRemove;
  final VoidCallback onRename;
  final VoidCallback? onTranslate;
  final VoidCallback? onSplit;
  final bool canPasswordProtect;
  final VoidCallback onPasswordProtection;
  final bool canShare;
  final VoidCallback onShare;
  final VoidCallback onExport;
  final ValueChanged<_DocumentAction> onAction;

  const _DocumentTile({
    super.key,
    required this.doc,
    required this.isFirst,
    required this.isLast,
    this.onPlayFolder,
    this.onResumeFolder,
    required this.onOpen,
    required this.onSelect,
    required this.onRemove,
    required this.onRename,
    this.onTranslate,
    this.onSplit,
    required this.canPasswordProtect,
    required this.onPasswordProtection,
    required this.canShare,
    required this.onShare,
    required this.onExport,
    required this.onAction,
  });

  Color _badgeColor(String ext) {
    switch (ext) {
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
      case 'rtf':
      case 'odt':
        return Colors.orange.shade700;
      case 'folder':
        return Colors.amber.shade700;
      case 'librivox':
        return Colors.indigo.shade700;
      case 'archiveaudio':
        return Colors.deepPurple.shade700;
      case 'mp3':
      case 'm4a':
      case 'm4b':
      case 'aac':
      case 'wav':
      case 'ogg':
      case 'flac':
        return Colors.teal.shade700;
      case 'mp4':
      case 'avi':
      case 'mov':
      case 'mkv':
      case 'm4v':
      case 'webm':
      case 'mpg':
      case 'mpeg':
      case 'ts':
      case 'm2ts':
      case 'mts':
      case 'wmv':
      case 'asf':
      case 'flv':
      case 'vob':
      case '3gp':
        return Colors.deepOrange.shade700;
      default:
        return Colors.purple.shade700;
    }
  }

  String _formattedDate(DateTime dt) {
    return '${dt.day.toString().padLeft(2, '0')}/'
        '${dt.month.toString().padLeft(2, '0')}/'
        '${dt.year}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final badgeColor = _badgeColor(doc.extension);
    final displayName = doc.displayName;

    return Semantics(
      container: true,
      button: true,
      onTap: onOpen,
      customSemanticsActions: {
          if (!isFirst || !isLast)
            CustomSemanticsAction(label: l10n.favoritesSortAlphabetically): () => onAction(_DocumentAction.sortAlphabetically),
          if (!isFirst || !isLast)
            CustomSemanticsAction(label: l10n.documentsSortByDateAdded): () => onAction(_DocumentAction.sortByDateAdded),
          CustomSemanticsAction(label: l10n.translateDocument): ?onTranslate,
          CustomSemanticsAction(label: l10n.resumeFolderPlayback): ?onResumeFolder,
          CustomSemanticsAction(label: l10n.playEntireFolder): ?onPlayFolder,
          CustomSemanticsAction(label: _splitLabel(doc, l10n)): ?onSplit,
          CustomSemanticsAction(
              label: doc.isFolder
                  ? l10n.removeFolder
                  : l10n.removeDocument): onRemove,
          if (!doc.isFolder)
            CustomSemanticsAction(label: l10n.rename): onRename,
          if (canPasswordProtect)
            CustomSemanticsAction(
              label: doc.isPasswordProtected
                  ? l10n.removeDocumentPasswordProtection
                  : l10n.protectDocumentWithPassword,
            ): onPasswordProtection,
          if (canShare) CustomSemanticsAction(label: l10n.shareOriginalFile): onShare,
          if (doc.extension != 'librivox' &&
              doc.extension != 'archiveaudio' &&
              !localMediaDocumentExtensions
                  .contains(doc.extension.toLowerCase()))
            CustomSemanticsAction(label: doc.isFolder ? l10n.exportFolderZip : l10n.exportDocument): onExport,
          if (!isFirst)
            CustomSemanticsAction(label: l10n.moveUp): () =>
                onAction(_DocumentAction.moveUp),
          if (!isLast)
            CustomSemanticsAction(label: l10n.moveDown): () =>
                onAction(_DocumentAction.moveDown),
          CustomSemanticsAction(label: l10n.moveToPosition): () =>
              onAction(_DocumentAction.moveToPosition),
      },
      label:
          '${doc.isFolder ? '${l10n.folderTypeLabel} ' : ''}$displayName, ${doc.isFolder ? '' : '${l10n.documentTypeDescription(doc.extension.toUpperCase())}, '}${l10n.documentAddedOn(_formattedDate(doc.addedAt))}${doc.isPasswordProtected ? ', ${l10n.documentPasswordProtectedStatus}' : ''}',
      hint: doc.isFolder ? l10n.openFolderHint : l10n.openDocumentHint,
      child: ExcludeSemantics(
        child: Card(
          elevation: 2,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onOpen,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: [
                  // Badge estensione
                  ExcludeSemantics(
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: badgeColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      alignment: Alignment.center,
                      child: doc.isFolder
                          ? const Icon(Icons.folder,
                              color: Colors.white, size: 28)
                          : videoDocumentExtensions
                                  .contains(doc.extension.toLowerCase())
                              ? const Icon(Icons.videocam,
                                  color: Colors.white, size: 28)
                              : doc.extension == 'librivox' ||
                                      doc.extension == 'archiveaudio' ||
                                      audioDocumentExtensions
                                          .contains(doc.extension.toLowerCase())
                                  ? const Icon(Icons.headphones,
                                      color: Colors.white, size: 28)
                                  : Text(
                                      doc.extension.toUpperCase(),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Nome e data
                  Expanded(
                    child: ExcludeSemantics(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            displayName,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            l10n.documentAddedOn(_formattedDate(doc.addedAt)),
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (onResumeFolder != null)
                    IconButton(onPressed: onResumeFolder, icon: const Icon(Icons.play_circle),
                      tooltip: l10n.resumeFolderPlayback),
                  if (onPlayFolder != null)
                    IconButton(onPressed: onPlayFolder, icon: const Icon(Icons.playlist_play),
                      tooltip: l10n.playEntireFolder),
                  if (!doc.isFolder && onSelect != null)
                    ExcludeSemantics(
                      child: IconButton(
                        key: ValueKey('document_select_${doc.id}'),
                        icon: const Icon(Icons.playlist_add_check),
                        tooltip: l10n.selectDocuments,
                        onPressed: onSelect,
                      ),
                    ),
                  if (!doc.isFolder)
                    IconButton(
                      key: ValueKey('document_rename_${doc.id}'),
                      icon: const Icon(Icons.edit_outlined),
                      tooltip: l10n.rename,
                      onPressed: onRename,
                    ),
                  if (canPasswordProtect)
                    IconButton(
                      key: ValueKey('document_password_${doc.id}'),
                      icon: Icon(
                        doc.isPasswordProtected
                            ? Icons.lock_open_outlined
                            : Icons.lock_outline,
                      ),
                      tooltip: doc.isPasswordProtected
                          ? l10n.removeDocumentPasswordProtection
                          : l10n.protectDocumentWithPassword,
                      onPressed: onPasswordProtection,
                    ),
                  if (onTranslate != null)
                    ExcludeSemantics(child: IconButton(
                      icon: const Icon(Icons.translate), tooltip: l10n.translateDocument,
                      onPressed: onTranslate,
                    )),
                  if (onSplit != null)
                    ExcludeSemantics(child: IconButton(
                      icon: const Icon(Icons.call_split), tooltip: _splitLabel(doc, l10n),
                      onPressed: onSplit,
                    )),
                  if (!isFirst || !isLast)
                    IconButton(
                      tooltip: l10n.favoritesSortAlphabetically,
                      icon: const Icon(Icons.sort_by_alpha),
                      onPressed: () => onAction(_DocumentAction.sortAlphabetically),
                    ),
                  if (!isFirst || !isLast)
                    ExcludeSemantics(child: IconButton(
                      tooltip: l10n.documentsSortByDateAdded,
                      icon: const Icon(Icons.calendar_today),
                      onPressed: () => onAction(_DocumentAction.sortByDateAdded),
                    )),
                  // Pulsante rimuovi
                  ExcludeSemantics(
                    child: Semantics(
                      button: true,
                      label: l10n.removeItem(displayName),
                      child: IconButton(
                        icon: Icon(Icons.delete_outline,
                            color: Theme.of(context).colorScheme.error),
                        tooltip: doc.isFolder
                            ? l10n.removeFolder
                            : l10n.removeDocument,
                        onPressed: onRemove,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


typedef _DocumentPasswordDialog = DocumentPasswordDialog;

class _AudiobookExportProgressUi {
  const _AudiobookExportProgressUi({
    required this.message,
    required this.value,
  });

  final String message;
  final double? value;
}

enum _DocumentAction { moveUp, moveDown, moveToPosition, sortAlphabetically, sortByDateAdded }

enum _ExportAction { saveInSonarpad, share, close }

class _DocumentPositionSliderDialog extends StatefulWidget {
  final int currentIndex;
  final List<DocumentItem> documents;
  final List<DocumentItem> allFolders;
  final String? currentFolderId;

  const _DocumentPositionSliderDialog({
    required this.currentIndex,
    required this.documents,
    required this.allFolders,
    required this.currentFolderId,
  });

  @override
  State<_DocumentPositionSliderDialog> createState() =>
      _DocumentPositionSliderDialogState();
}

class _DocumentPositionSliderDialogState
    extends State<_DocumentPositionSliderDialog> {
  late double _value;

  @override
  void initState() {
    super.initState();
    _value = widget.currentIndex.toDouble();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final pos = _value.toInt();
    final targetDocuments = widget.documents
        .where((d) => d.id != widget.documents[widget.currentIndex].id)
        .toList();
    final maxPosition = targetDocuments.length;

    String positionLabel(int position) {
      if (position >= targetDocuments.length) {
        return l10n.positionLabelLast;
      }
      final targetName = targetDocuments[position].displayName;
      return l10n.positionLabel(position + 1, targetName);
    }

    void setPosition(int position) {
      setState(() {
        _value = position.clamp(0, maxPosition).toDouble();
      });
    }

    final label = positionLabel(pos);
    final increasedPosition = pos < maxPosition ? pos + 1 : maxPosition;
    final decreasedPosition = pos > 0 ? pos - 1 : 0;

    return AlertDialog(
      title: Text(AppLocalizations.of(context).moveDocument),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Semantics(
            slider: true,
            label: l10n.moveDocument,
            value: label,
            increasedValue: positionLabel(increasedPosition),
            decreasedValue: positionLabel(decreasedPosition),
            onIncrease: pos < maxPosition ? () => setPosition(pos + 1) : null,
            onDecrease: pos > 0 ? () => setPosition(pos - 1) : null,
            child: ExcludeSemantics(
              child: Slider(
                value: _value,
                min: 0,
                max: maxPosition.toDouble(),
                divisions: maxPosition > 0 ? maxPosition : null,
                label: (pos + 1).toString(),
                onChanged: (value) {
                  setState(() {
                    _value = value;
                  });
                },
              ),
            ),
          ),
        ],
      ),
      actions: [
        if (widget.currentFolderId != null)
          TextButton(
            onPressed: () => Navigator.pop(context, 'root'),
            child: Text(AppLocalizations.of(context).outOfFolder),
          ),
        if (widget.allFolders.isNotEmpty)
          TextButton(
            onPressed: () => Navigator.pop(context, 'select_folder'),
            child: Text(AppLocalizations.of(context).moveToAnotherFolder),
          ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(AppLocalizations.of(context).cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, pos),
          child: Text(AppLocalizations.of(context).ok),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Stato vuoto
// ---------------------------------------------------------------------------

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.folder_open,
            size: 72,
            color: Theme.of(context).colorScheme.outline,
          ),
          const SizedBox(height: 16),
          Text(
            AppLocalizations.of(context).noDocumentsInLibrary,
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Stato errore
// ---------------------------------------------------------------------------

class _ErrorState extends StatelessWidget {
  final String message;
  const _ErrorState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          message,
          style: TextStyle(color: Theme.of(context).colorScheme.error),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
