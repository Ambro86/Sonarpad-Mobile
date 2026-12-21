import '../media_build.dart';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import '../l10n/app_localizations.dart';
import '../models/document_item.dart';
import '../services/dropbox_service.dart';
import '../services/document_library_service.dart';
import '../widgets/universal_accessible_view.dart';

const Set<String> _dropboxImportExtensions = {
  'pdf',
  'epub',
  'txt',
  'rtf',
  'docx',
  'doc',
  if (localMediaEnabled) ...{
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
  },
};

class DropboxBrowserScreen extends StatefulWidget {
  final DocumentLibraryService documentService;
  final Future<void> Function(DocumentItem) onOpenDocument;

  const DropboxBrowserScreen({
    super.key,
    required this.documentService,
    required this.onOpenDocument,
  });

  @override
  State<DropboxBrowserScreen> createState() => _DropboxBrowserScreenState();
}

class _DropboxBrowserScreenState extends State<DropboxBrowserScreen> {
  final DropboxService _dropbox = DropboxService();
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  final GlobalKey _searchSemanticsFocusKey = GlobalKey(
    debugLabel: 'dropbox_search_semantics_target',
  );
  bool _loading = true;
  String? _error;
  String _currentPath = "";
  String? _failedFolder;
  String _searchQuery = "";
  List<Map<String, dynamic>> _entries = [];
  bool _isAuthenticating = false;

  List<Map<String, dynamic>> get _visibleEntries {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return _entries;
    return _entries
        .where((entry) {
          final name = entry['name'];
          return name is String && name.toLowerCase().contains(query);
        })
        .toList(growable: false);
  }

  @override
  void initState() {
    super.initState();
    _init();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _clearSearch() {
    final previousValue = _searchController.text;
    if (previousValue.isEmpty) return;
    _searchController.clear();
    if (_searchQuery.isNotEmpty) {
      setState(() => _searchQuery = "");
    }
    announceClearedEditableText(context, previousValue);
    _searchFocusNode.requestFocus();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _searchSemanticsFocusKey.currentContext
          ?.findRenderObject()
          ?.sendSemanticsEvent(const FocusSemanticEvent());
    });
  }

  Future<void> _init() async {
    await _dropbox.init();
    if (!mounted) return;
    if (_dropbox.isAuthenticated) {
      await _loadFolder("");
    } else {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  Future<void> _login() async {
    final l10n = AppLocalizations.of(context);
    setState(() {
      _isAuthenticating = true;
      _error = null;
    });

    final success = await _dropbox.authenticate();
    if (success && mounted) {
      await _loadFolder("");
    } else if (mounted) {
      setState(() {
        _isAuthenticating = false;
        _error = l10n.dropboxLoginFailed;
      });
    }
  }

  Future<void> _loadFolder(String path) async {
    final l10n = AppLocalizations.of(context);
    setState(() {
      _loading = true;
      _failedFolder = null;
      _error = null;
    });

    final transition = path != _currentPath
        ? Future<void>.delayed(const Duration(milliseconds: 700))
        : Future<void>.value();
    try {
      final entries = await _dropbox.listFolder(path);
      await transition;
      // Mostra cartelle, documenti e i formati video già supportati
      // dalla libreria Documenti.
      final filtered = entries.where((e) {
        if (e['.tag'] == 'folder') return true;
        final name = e['name'];
        if (name is! String) return false;
        final ext = p.extension(name).replaceFirst('.', '').toLowerCase();
        return _dropboxImportExtensions.contains(ext);
      }).toList();

      // Ordina cartelle prima, poi file alfabetico
      filtered.sort((a, b) {
        if (a['.tag'] == 'folder' && b['.tag'] != 'folder') return -1;
        if (a['.tag'] != 'folder' && b['.tag'] == 'folder') return 1;
        return (a['name'] as String).compareTo(b['name'] as String);
      });

      if (mounted) {
        _searchController.clear();
        setState(() {
          _currentPath = path;
          _searchQuery = "";
          _entries = filtered;
          _loading = false;
          _isAuthenticating = false;
        });
      }
    } on DropboxAuthRequiredException {
      await _dropbox.logout();
      if (mounted) {
        setState(() {
          _entries = [];
          _currentPath = "";
          _searchController.clear();
          _searchQuery = "";
          _error = l10n.dropboxLoginPrompt;
          _loading = false;
          _isAuthenticating = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _failedFolder = path;
          _error = l10n.dropboxLoadFolderError(l10n.technicalErrorGeneric);
          _loading = false;
          _isAuthenticating = false;
        });
      }
    }
  }

  Future<void> _goBack() async {
    if (_currentPath.isNotEmpty && !_loading) {
      final parent = p.posix.dirname(_currentPath);
      await _loadFolder(parent == '/' || parent == '.' ? '' : parent);
      return;
    }
    if (mounted) {
      await Navigator.of(context).maybePop();
    }
  }

  Future<void> _importFile(Map<String, dynamic> entry) async {
    final l10n = AppLocalizations.of(context);
    setState(() {
      _loading = true;
    });

    try {
      final path = entry['path_display'] as String;
      final name = entry['name'] as String;

      final bytes = await _dropbox.downloadFile(path);
      final tempDir = await getTemporaryDirectory();
      final tempFile = File(p.join(tempDir.path, name));
      await tempFile.writeAsBytes(bytes);

      final doc = await widget.documentService.importFile(
        tempFile,
        originalName: name,
      );
      await widget.documentService.add(doc);

      if (mounted) {
        setState(() => _loading = false);
        final open = await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder: (dialogContext) => AlertDialog(
            title: Text(l10n.fileImported),
            content: Text(l10n.openImportedDocument(name)),
            actions: [
              TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: Text(l10n.no)),
              FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: Text(l10n.yes)),
            ],
          ),
        );
        if (open == true && mounted) await widget.onOpenDocument(doc);
      }
    } on DropboxAuthRequiredException {
      await _dropbox.logout();
      if (mounted) {
        setState(() {
          _entries = [];
          _currentPath = "";
          _error = l10n.dropboxLoginPrompt;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = l10n.dropboxImportError(l10n.technicalErrorGeneric);
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SonarpadAppBar(
        leading: SonarpadBackButton(
          onPressed: () {
            _goBack();
          },
        ),
        title: Text(
          _currentPath.isEmpty ? 'Dropbox' : p.posix.basename(_currentPath),
        ),
        actions: [
          if (_dropbox.isAuthenticated)
            IconButton(
              icon: const Icon(Icons.logout),
              tooltip: AppLocalizations.of(context).logoutFromDropbox,
              onPressed: _loading || _isAuthenticating ? null : () async {
                await _dropbox.logout();
                if (!mounted) return;
                setState(() {
                  _entries = [];
                  _currentPath = "";
                  _searchController.clear();
                  _searchQuery = "";
                });
              },
            ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    final l10n = AppLocalizations.of(context);
    final visibleEntries = _visibleEntries;
    if (_loading || _isAuthenticating) {
      return Center(
        child: Semantics(liveRegion: true, label: l10n.loading, child: const ExcludeSemantics(child: CircularProgressIndicator())),
      );
    }

    if (!_dropbox.isAuthenticated) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.cloud, size: 80, color: Colors.blue),
            const SizedBox(height: 16),
            Text(l10n.dropboxLoginPrompt, textAlign: TextAlign.center),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(Icons.login),
              label: Text(l10n.loginToDropbox),
              onPressed: _login,
            ),
            if (_error != null) ...[
              const SizedBox(height: 16),
              Text(_error!, style: const TextStyle(color: Colors.red)),
            ],
          ],
        ),
      );
    }

    if (_error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _error!,
              style: const TextStyle(color: Colors.red),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => _loadFolder(_failedFolder ?? _currentPath),
              child: Text(l10n.retry),
            ),
          ],
        ),
      );
    }

    if (useSharedAccessibleViewModel) {
      final rows = <AccessibleListRow>[
        AccessibleListRow(id: 'folder_heading', kind: 'header', title: _currentPath.isEmpty ? 'Dropbox' : p.posix.basename(_currentPath)),
        AccessibleListRow(
          id: 'search',
          title: l10n.search,
          kind: 'textField',
          value: _searchController.text,
          clearAsSearch: true,
        ),
        if (visibleEntries.isEmpty)
          AccessibleListRow(
            id: 'empty',
            kind: 'text',
            title: _searchQuery.trim().isEmpty
                ? l10n.noSupportedFilesInFolder
                : l10n.noDocumentSearchResults(_searchQuery.trim()),
          )
        else
          for (var i = 0; i < visibleEntries.length; i++)
            AccessibleListRow(
              id: 'entry_$i',
              title: visibleEntries[i]['name'] as String,
              subtitle: visibleEntries[i]['.tag'] == 'folder'
                  ? l10n.folderTypeLabel
                  : l10n.fileTypeLabel,
            ),
      ];
      return UniversalAccessibleList(
        key: ValueKey(_currentPath),
        initialFocusId: 'folder_heading',
        sections: [AccessibleListSection(rows: rows)],
        onEvent: (event) async {
          if (event.id == 'search' && event.type == 'textChanged') {
            final value = event.value?.toString() ?? '';
            _searchController.text = value;
            setState(() => _searchQuery = value);
          } else if (event.type == 'activate' && event.id?.startsWith('entry_') == true) {
            final i = int.tryParse(event.id!.substring(6));
            if (i == null || i >= visibleEntries.length) return;
            final entry = visibleEntries[i];
            if (entry['.tag'] == 'folder') {
              await _loadFolder(entry['path_display'] as String);
            } else {
              await _importFile(entry);
            }
          }
        },
      );
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Semantics(
            container: true,
            explicitChildNodes: true,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Semantics(
                    sortKey: const OrdinalSortKey(1),
                    child: KeyedSubtree(
                      key: _searchSemanticsFocusKey,
                      child: TextField(
                        controller: _searchController,
                        focusNode: _searchFocusNode,
                        decoration: InputDecoration(
                          labelText: l10n.search,
                          prefixIcon: const Icon(Icons.search),
                          border: const OutlineInputBorder(),
                        ),
                        textInputAction: TextInputAction.search,
                        onChanged: (value) =>
                            setState(() => _searchQuery = value),
                      ),
                    ),
                  ),
                ),
                if (_searchQuery.isNotEmpty) ...[
                  const SizedBox(width: 8),
                  Semantics(
                    sortKey: const OrdinalSortKey(2),
                    child: IconButton(
                      onPressed: _clearSearch,
                      icon: const Icon(Icons.clear),
                      tooltip: l10n.clearSearch,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        Expanded(
          child: visibleEntries.isEmpty
              ? Center(
                  child: Text(
                    _searchQuery.trim().isEmpty
                        ? l10n.noSupportedFilesInFolder
                        : l10n.noDocumentSearchResults(_searchQuery.trim()),
                    textAlign: TextAlign.center,
                  ),
                )
              : ListView.builder(
                  itemCount: visibleEntries.length,
                  itemBuilder: (context, index) {
                    final entry = visibleEntries[index];
                    final isFolder = entry['.tag'] == 'folder';
                    final name = entry['name'] as String;

                    return ListTile(
                      leading: Icon(
                        isFolder ? Icons.folder : Icons.insert_drive_file,
                        size: 40,
                        color: isFolder ? Colors.amber : Colors.blue,
                      ),
                      title: Text(name),
                      onTap: () {
                        if (isFolder) {
                          _loadFolder(entry['path_display']);
                        } else {
                          _importFile(entry);
                        }
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }
}
