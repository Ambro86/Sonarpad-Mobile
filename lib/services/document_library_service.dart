import 'dart:convert';
import 'dart:developer' as dev;
import 'dart:io';
import 'dart:isolate';
import 'dart:math';

import 'package:archive/archive_io.dart';
import 'package:crypto/crypto.dart';
import 'package:collection/collection.dart' show compareNatural;
import 'package:flutter/widgets.dart' show StringCharacters;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/document_item.dart';
import '../utils/app_logger.dart';
import '../utils/document_unicode_normalizer.dart';
import 'rar_document_archive.dart';
import 'document_media_split_service.dart';
import 'media_join_service.dart';

const Set<String> audioDocumentExtensions = {
  'mp3',
  'm4a',
  'm4b',
  'aac',
  'wav',
  'ogg',
  'flac',
};

// Keep this aligned with the video formats accepted by Media Cutter. Files
// saved in Sonarpad Documents must remain media items instead of being opened
// by the text document reader.
const Set<String> videoDocumentExtensions = {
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
};

const Set<String> localMediaDocumentExtensions = {
  ...audioDocumentExtensions,
  ...videoDocumentExtensions,
};

class DocumentRenameConflictException implements Exception {
  const DocumentRenameConflictException();
}

/// Gestisce la persistenza della libreria documenti tramite SharedPreferences.
class DocumentLibraryService {
  static const _key = 'document_library_v1';
  static const _placementsPrefsKey = 'document_library_placement_v1';
  static const documentsFolderName = 'Documenti';

  List<DocumentItem> _documents = [];
  Map<String, String?> _placements = <String, String?>{};

  List<DocumentItem> get documents => List.unmodifiable(_documents);

  static String _passwordDigest(String password, String salt) =>
      sha256.convert(utf8.encode('$salt:$password')).toString();

  static String _generatePasswordSalt() {
    final random = Random.secure();
    final bytes = List<int>.generate(24, (_) => random.nextInt(256));
    return base64UrlEncode(bytes);
  }

  bool verifyDocumentPassword(DocumentItem doc, String password) {
    final salt = doc.passwordSalt;
    final expectedHash = doc.passwordHash;
    if (salt == null ||
        salt.isEmpty ||
        expectedHash == null ||
        expectedHash.isEmpty) {
      return true;
    }
    final actualHash = _passwordDigest(password, salt);
    return _constantTimeEquals(actualHash, expectedHash);
  }

  bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }

  Future<void> protectDocumentWithPassword(String id, String password) async {
    if (password.trim().isEmpty) {
      throw ArgumentError.value(password, 'password', 'password_empty');
    }
    await load();
    final index = _documents.indexWhere((doc) => doc.id == id);
    if (index == -1) return;
    final salt = _generatePasswordSalt();
    _documents[index] = _documents[index].copyWith(
      passwordSalt: salt,
      passwordHash: _passwordDigest(password, salt),
    );
    await _save();
  }

  Future<bool> removeDocumentPasswordProtection(
    String id,
    String password,
  ) async {
    await load();
    final index = _documents.indexWhere((doc) => doc.id == id);
    if (index == -1) return false;
    final doc = _documents[index];
    if (!verifyDocumentPassword(doc, password)) return false;
    _documents[index] = doc.copyWith(clearPasswordProtection: true);
    await _save();
    return true;
  }

  Future<Directory> documentsFolder() async {
    final appDir = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(appDir.path, documentsFolderName));
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  Future<DocumentItem> importFile(File source,
      {String? originalName, String? parentId}) async {
    final sourceName = originalName?.trim().isNotEmpty == true
        ? originalName!.trim()
        : p.basename(source.path);
    final documentName = _legacyDisplayName(sourceName);
    final ext = p.extension(documentName).replaceFirst('.', '').toLowerCase();
    final dir = await documentsFolder();
    final fileName = await _uniqueFileName(dir, documentName);
    final relativePath = p.join(documentsFolderName, fileName);
    final target = File(p.join(dir.path, fileName));
    await source.copy(target.path);

    return DocumentItem(
      id: '${DateTime.now().microsecondsSinceEpoch}_$fileName',
      name: fileName,
      path: relativePath,
      extension: ext,
      addedAt: DateTime.now(),
      parentId: parentId,
    );
  }

  Future<DocumentItem> createFolder(String name, {String? parentId}) async {
    final doc = DocumentItem(
      id: 'folder_${DateTime.now().microsecondsSinceEpoch}',
      name: name,
      path: '',
      extension: 'folder',
      addedAt: DateTime.now(),
      isFolder: true,
      parentId: parentId,
    );
    await add(doc);
    return doc;
  }

  List<DocumentItem> folderMedia(String folderId) {
    final children = <String?, List<DocumentItem>>{};
    for (final doc in _documents) {
      (children[doc.parentId] ??= []).add(doc);
    }
    final visited = <String>{};
    final result = <DocumentItem>[];
    void collect(String id) {
      if (!visited.add(id)) return;
      final entries = children[id] ?? [];
      entries.sort((a, b) {
        final cmp = compareNatural(a.name.toLowerCase(), b.name.toLowerCase());
        return cmp != 0 ? cmp : a.id.compareTo(b.id);
      });
      for (final item in entries) {
        if (item.isFolder) {
          collect(item.id);
        } else if (localMediaDocumentExtensions.contains(item.extension.toLowerCase())) {
          result.add(item);
        }
      }
    }
    collect(folderId);
    return result;
  }

  static List<String> _archiveParts(ArchiveFile file) {
    final path = file.name.replaceAll('\\', '/');
    final parts = path.split('/').where((part) => part.isNotEmpty && part != '.').toList();
    if (path.startsWith('/') || RegExp(r'^[A-Za-z]:').hasMatch(path) ||
        parts.contains('..') || parts.any((part) => part.contains('\x00'))) {
      throw const FormatException('Invalid ZIP path');
    }
    if (parts.isEmpty || parts.any((part) => part.startsWith('.') || part == '__MACOSX')) return [];
    if ((file.mode & 0xf000) == 0xa000) return [];
    return parts;
  }

  Future<bool> zipContainsMedia(DocumentItem doc) async {
    final path = await resolveFilePath(doc);
    return Isolate.run(() => _zipFileContainsMedia(path));
  }

  static Future<bool> _zipFileContainsMedia(String path) async {
    final input = InputFileStream(path);
    try {
      return ZipDecoder().decodeBuffer(input).any((entry) {
        final parts = _archiveParts(entry);
        return entry.isFile && parts.isNotEmpty &&
            localMediaDocumentExtensions.contains(p.extension(parts.last).toLowerCase().replaceFirst('.', ''));
      });
    } finally {
      await input.close();
    }
  }

  /// Saved archives retain their original ZIP and reuse an extracted library
  /// subtree on subsequent opens, rather than opening binary data as text.
  Future<DocumentItem> openZip(DocumentItem document) async {
    await load();
    for (final folder in _documents) {
      if (folder.isFolder && folder.parentId == document.id) return folder;
    }
    return importZip(File(await resolveFilePath(document)),
      folderName: document.displayName, parentId: document.id);
  }

  Future<DocumentItem> openRar(DocumentItem document, {String? password}) async {
    await load();
    for (final folder in _documents) {
      if (folder.isFolder && folder.parentId == document.id) return folder;
    }
    return importRar(File(await resolveFilePath(document)),
      folderName: document.displayName, parentId: document.id, password: password);
  }

  Future<DocumentItem> importRar(File rarFile,
      {String? folderName, String? parentId, String? password}) async {
    final archive = await RarDocumentArchive.list(rarFile.path, password: password);
    return _importArchive(archive,
      folderName ?? p.basenameWithoutExtension(rarFile.path), parentId: parentId,
      readContent: (entry) => RarDocumentArchive.read(rarFile.path, entry, password: password));
  }

  Future<DocumentItem> importZip(File zipFile,
      {String? folderName, String? parentId}) async {
    final bytes = await zipFile.readAsBytes();
    final archive = ZipDecoder().decodeBytes(bytes, verify: true);
    final name = folderName ?? p.basenameWithoutExtension(zipFile.path);
    return _importArchive(archive, name, parentId: parentId);
  }

  Future<DocumentItem> _importArchive(Archive archive, String name,
      {String? parentId, Future<List<int>> Function(ArchiveFile)? readContent}) async {
    final entries = <({ArchiveFile file, List<String> parts})>[];
    for (final file in archive) {
      final parts = _archiveParts(file);
      if (parts.isEmpty) continue;
      entries.add((file: file, parts: parts));
    }
    // Our folder exports already include their root directory.
    final stripRoot = entries.isNotEmpty && entries.every((entry) =>
      entry.parts.first == name && (!entry.file.isFile || entry.parts.length > 1));
    final now = DateTime.now();
    final prefix = 'zip_${now.microsecondsSinceEpoch}_${Random.secure().nextInt(1 << 30)}';
    final root = DocumentItem(id: prefix, name: name, path: '', extension: 'folder',
      addedAt: now, isFolder: true, parentId: parentId);
    final pending = <DocumentItem>[root];
    final folders = <String, DocumentItem>{'': root};
    final copiedFiles = <String>[];
    final work = await (await getTemporaryDirectory()).createTemp('zip-import-');
    try {
      for (final entry in entries) {
        final parts = stripRoot ? entry.parts.sublist(1) : entry.parts;
        if (parts.isEmpty) continue;
        var parent = root;
        final folderCount = entry.file.isFile ? parts.length - 1 : parts.length;
        for (var i = 0; i < folderCount; i++) {
          final key = parts.take(i + 1).join('/');
          var folder = folders[key];
          if (folder == null) {
            folder = DocumentItem(id: '${prefix}_${folders.length}', name: parts[i],
              path: '', extension: 'folder', addedAt: now, isFolder: true, parentId: parent.id);
            folders[key] = folder;
            pending.add(folder);
          }
          parent = folder;
        }
        if (!entry.file.isFile) continue;
        // Never extract an archive-supplied path onto the filesystem.
        final temp = File(p.join(work.path, 'entry'));
        await temp.writeAsBytes(readContent == null
          ? entry.file.content as List<int> : await readContent(entry.file));
        final document = await importFile(temp, originalName: parts.last, parentId: parent.id);
        copiedFiles.add(await resolveFilePath(document));
        // Preserve the archive's user-facing name even if storage needs a suffix.
        pending.add(document.copyWith(name: parts.last));
      }
      await load();
      await _persistPlacementsFor(pending);
      _documents = [...pending, ..._documents];
      await _save();
      return root;
    } catch (_) {
      for (final path in copiedFiles) {
        final file = File(path);
        if (await file.exists()) await file.delete();
      }
      rethrow;
    } finally {
      await work.delete(recursive: true);
    }
  }

  Future<DocumentItem> createTextDocument({
    required String name,
    required String content,
    bool isTemporary = false,
    String? parentId,
  }) async {
    final dir = await documentsFolder();
    final fileName = await _uniqueFileName(dir, name);
    final relativePath = p.join(documentsFolderName, fileName);
    final file = File(p.join(dir.path, fileName));
    await file.writeAsString(normalizeDocumentUnicode(content));

    return DocumentItem(
      id: '${DateTime.now().microsecondsSinceEpoch}_$fileName',
      name: fileName,
      path: relativePath,
      extension: p.extension(fileName).replaceFirst('.', '').toLowerCase(),
      addedAt: DateTime.now(),
      isTemporary: isTemporary,
      parentId: parentId,
    );
  }

  Future<int> saveSplitDocument(
    DocumentItem source,
    String text, {
    required bool byParts,
    required int value,
  }) async {
    final characters = text.characters;
    final length = characters.length;
    if (value < 1 || length == 0 || (byParts && value > length)) {
      throw ArgumentError.value(value);
    }
    final count = byParts ? value : 1 + (length - 1) ~/ value;
    final iterator = characters.iterator;
    final pending = <DocumentItem>[];
    try {
      var remaining = length;
      for (var i = 0; i < count; i++) {
        final size = byParts
            ? length ~/ count + (i < length % count ? 1 : 0)
            : min(value, remaining);
        iterator.moveNext(size);
        final number = (i + 1).toString().padLeft(count.toString().length, '0');
        final part = await createTextDocument(
          name: '${p.basename(source.displayName)} - $number.txt',
          content: iterator.current,
          parentId: source.parentId,
        );
        pending.add(part.copyWith(passwordHash: source.passwordHash,
            passwordSalt: source.passwordSalt));
        remaining -= size;
      }
      await _addSplitParts(pending);
      return count;
    } catch (_) {
      await _removeSplitFiles(pending);
      rethrow;
    }
  }

  Future<int> saveSplitMedia(DocumentItem source, MediaJoinItemInfo info, int count,
      {DocumentMediaSplitService? splitter}) async {
    final work = await (await getTemporaryDirectory()).createTemp('media-split-');
    try {
      final extension = source.extension.toLowerCase();
      final files = await (splitter ?? DocumentMediaSplitService()).split(info, count, work, extension);
      return await saveMediaParts(source, files, nameForIndex: (i) {
        final number = (i + 1).toString().padLeft(count.toString().length, '0');
        return '${p.basename(source.displayName)} - $number.$extension';
      });
    } finally {
      await work.delete(recursive: true);
    }
  }

  Future<int> saveMediaParts(DocumentItem source, List<File> files,
      {String Function(int)? nameForIndex}) async {
    final pending = <DocumentItem>[];
    try {
      for (var i = 0; i < files.length; i++) {
        final doc = await importFile(files[i], parentId: source.parentId,
            originalName: nameForIndex?.call(i));
        pending.add(doc.copyWith(passwordSalt: source.passwordSalt, passwordHash: source.passwordHash));
      }
      await _addSplitParts(pending);
      return pending.length;
    } catch (_) {
      await _removeSplitFiles(pending);
      rethrow;
    }
  }

  Future<void> _addSplitParts(List<DocumentItem> pending) async {
    await load();
    await _persistPlacementsFor(pending);
    _documents = [...pending, ..._documents];
    await _save();
  }

  Future<void> _removeSplitFiles(List<DocumentItem> pending) async {
    for (final part in pending) {
      final file = File(await resolveFilePath(part));
      if (await file.exists()) await file.delete();
    }
  }

  Future<int> recoverVisibleDocuments(List<String> allowedExtensions) async {
    final appDir = await getApplicationDocumentsDirectory();
    final docsDir = await documentsFolder();
    final allowed = allowedExtensions.map((e) => e.toLowerCase()).toSet();

    final existingPathKeys = <String>{};
    final existingPlacementKeys = <String>{};
    for (final doc in _documents) {
      if (doc.path.trim().isNotEmpty) {
        existingPathKeys.add(_documentKey(doc.path));
      }
      existingPathKeys.add(_documentKey(doc.name));
      existingPlacementKeys.add(
        _placementKey(doc.parentId, doc.displayName, isFolder: doc.isFolder),
      );
    }

    final recovered = <DocumentItem>[];

    DocumentItem? existingFolderFor({
      required String name,
      required String relativePath,
      required String? parentId,
    }) {
      final pathKey = _documentKey(relativePath);
      final placementKey = _placementKey(parentId, name, isFolder: true);
      for (final doc in [...recovered, ..._documents]) {
        if (!doc.isFolder) continue;
        if (doc.path.trim().isNotEmpty && _documentKey(doc.path) == pathKey) {
          return doc;
        }
        if (_placementKey(doc.parentId, doc.displayName, isFolder: true) ==
            placementKey) {
          return doc;
        }
      }
      return null;
    }

    Future<void> recoverFile(File entity, {String? parentId}) async {
      final basename = p.basename(entity.path);
      if (_shouldSkipRecoveryFile(basename)) return;
      final ext = p.extension(basename).replaceFirst('.', '').toLowerCase();
      if (!allowed.contains(ext)) return;

      final relativePath = p.relative(entity.path, from: appDir.path);
      final displayName = _legacyDisplayName(basename);
      final pathKey = _documentKey(relativePath);
      final placementKey =
          _placementKey(parentId, displayName, isFolder: false);
      if (existingPathKeys.contains(pathKey) ||
          existingPlacementKeys.contains(placementKey)) {
        return;
      }

      recovered.add(
        DocumentItem(
          id: '${DateTime.now().microsecondsSinceEpoch}_${recovered.length}_$displayName',
          name: displayName,
          path: relativePath,
          extension: ext,
          addedAt: DateTime.now(),
          parentId: parentId,
        ),
      );
      existingPathKeys.add(pathKey);
      existingPathKeys.add(_documentKey(displayName));
      existingPlacementKeys.add(placementKey);
      await AppLogger.log(
        'DocumentLibraryService: recuperato file condiviso '
        'name="$displayName" path="$relativePath" parentId="$parentId"',
      );
    }

    Future<bool> recoverImportedDirectory(
      Directory dir, {
      String? parentId,
    }) async {
      final basename = p.basename(dir.path);
      if (_shouldSkipRecoveryDirectory(basename)) return false;

      final relativePath = p.relative(dir.path, from: appDir.path);
      final existingFolder = existingFolderFor(
        name: basename,
        relativePath: relativePath,
        parentId: parentId,
      );
      DocumentItem? folder = existingFolder;
      final childrenToAdd = <DocumentItem>[];
      final beforeCount = recovered.length;
      var hasSupportedContent = false;

      if (folder == null) {
        folder = DocumentItem(
          id: 'folder_${DateTime.now().microsecondsSinceEpoch}_${recovered.length}',
          name: basename,
          path: relativePath,
          extension: 'folder',
          addedAt: DateTime.now(),
          isFolder: true,
          parentId: parentId,
        );
        childrenToAdd.add(folder);
      }

      await for (final entity in dir.list(recursive: false, followLinks: false)) {
        if (entity is Directory) {
          final childHasContent = await recoverImportedDirectory(
            entity,
            parentId: folder.id,
          );
          hasSupportedContent = hasSupportedContent || childHasContent;
        } else if (entity is File) {
          final childName = p.basename(entity.path);
          final ext = p.extension(childName).replaceFirst('.', '').toLowerCase();
          if (!_shouldSkipRecoveryFile(childName) && allowed.contains(ext)) {
            await recoverFile(entity, parentId: folder.id);
            hasSupportedContent = true;
          }
        }
      }

      if (childrenToAdd.isNotEmpty && hasSupportedContent) {
        recovered.insertAll(beforeCount, childrenToAdd);
        existingPathKeys.add(_documentKey(relativePath));
        existingPlacementKeys.add(
          _placementKey(parentId, basename, isFolder: true),
        );
        await AppLogger.log(
          'DocumentLibraryService: recuperata cartella condivisa '
          'name="$basename" path="$relativePath" parentId="$parentId"',
        );
      }
      return hasSupportedContent;
    }

    // Recupero dei file già presenti nella cartella interna di Sonarpad.
    if (await docsDir.exists()) {
      await for (final entity in docsDir.list(recursive: false, followLinks: false)) {
        if (entity is File) {
          await recoverFile(entity);
        }
      }
    }

    // Recupero dei file e delle cartelle copiati nella root tramite iTunes /
    // Apple Devices File Sharing. Qui serve la scansione delle directory, perché
    // iTunes può copiare una cartella intera mantenendo la struttura.
    if (await appDir.exists()) {
      await for (final entity in appDir.list(recursive: false, followLinks: false)) {
        final basename = p.basename(entity.path);
        if (_shouldSkipRecoveryDirectory(basename)) continue;
        if (entity is File) {
          await recoverFile(entity);
        } else if (entity is Directory && basename != documentsFolderName) {
          await recoverImportedDirectory(entity);
        }
      }
    }

    if (recovered.isEmpty) return 0;
    _documents = [...recovered, ..._documents];
    await _persistPlacementsFor(recovered);
    await _save();
    return recovered.length;
  }

  Future<int> recoverFromDirectory(
    Directory sourceDir,
    List<String> allowedExtensions,
  ) async {
    await AppLogger.log('Avviato recupero da directory: ${sourceDir.path}');
    if (!await sourceDir.exists()) {
      await AppLogger.log(
          "La directory ${sourceDir.path} non esiste o l'app non ha i permessi (Scoped Storage su Android).");
      throw FileSystemException(
          'Cartella inaccessibile per via delle protezioni di sistema (Android Scoped Storage). Prova ad importare i file singolarmente.',
          sourceDir.path);
    }

    final allowed = allowedExtensions.map((e) => e.toLowerCase()).toSet();
    final existingKeys = <String>{};
    for (final doc in _documents) {
      existingKeys.add(_documentKey(doc.path));
      existingKeys.add(_documentKey(doc.name));
      existingKeys.add(_documentKey(doc.displayName));
    }

    final recovered = <DocumentItem>[];
    try {
      await for (final entity in sourceDir.list(
        recursive: true,
        followLinks: false,
      )) {
        if (entity is! File) continue;
        await AppLogger.log('Trovato elemento: ${entity.path}');

        final basename = p.basename(entity.path);
        if (_shouldSkipRecoveryFile(basename)) {
          await AppLogger.log('Scartato (skip rule): $basename');
          continue;
        }

        final ext = p.extension(basename).replaceFirst('.', '').toLowerCase();
        if (!allowed.contains(ext)) {
          await AppLogger.log(
              'Scartato (estensione non supportata $ext): $basename');
          continue;
        }

        final displayName = _legacyDisplayName(basename);
        final key = _documentKey(displayName);
        if (existingKeys.contains(key)) {
          await AppLogger.log('Scartato (già presente): $displayName');
          continue;
        }

        try {
          final doc = await importFile(entity, originalName: displayName);
          recovered.add(doc);
          existingKeys.add(_documentKey(doc.path));
          existingKeys.add(_documentKey(doc.name));
          existingKeys.add(_documentKey(doc.displayName));
          await AppLogger.log('Importato con successo: $displayName');
        } catch (e) {
          await AppLogger.log('Errore importazione $basename: $e');
        }
      }
    } catch (e) {
      await AppLogger.log('Errore durante la scansione della cartella: $e');
      throw FileSystemException(
          'Errore di lettura della cartella (potenziali limiti permessi): $e',
          sourceDir.path);
    }

    await AppLogger.log(
        'Recuperati ${recovered.length} documenti da ${sourceDir.path}.');
    if (recovered.isEmpty) return 0;
    _documents = [...recovered, ..._documents];
    await _persistPlacementsFor(recovered);
    await _save();
    return recovered.length;
  }

  /// Carica i documenti salvati. Deve essere chiamato prima di ogni accesso.
  ///
  /// La posizione nelle cartelle è persistita separatamente dai metadati del
  /// documento. In questo modo una schermata rimasta con una copia vecchia
  /// della libreria non può riportare accidentalmente un file nella root
  /// salvando, ad esempio, un segnalibro o un altro metadato.
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null || raw.isEmpty) {
      _documents = [];
      _placements = _readPlacements(prefs);
      return;
    }
    try {
      _documents = DocumentItem.listFromJsonString(raw);
    } catch (e) {
      dev.log('DocumentLibraryService: errore decodifica libreria: $e');
      _documents = [];
    }

    _placements = _readPlacements(prefs);
    var placementChanged = false;
    for (final doc in _documents) {
      if (!_placements.containsKey(doc.id)) {
        _placements[doc.id] = doc.parentId;
        placementChanged = true;
      }
    }
    if (placementChanged || !prefs.containsKey(_placementsPrefsKey)) {
      await _savePlacements(prefs, _placements);
    }

    _documents = _documents
        .map((doc) => _withPersistedPlacement(doc))
        .toList(growable: false);
    await _removeMissingLocalDocuments();
  }

  /// Aggiunge un documento e salva la libreria aggiornata.
  Future<void> add(DocumentItem doc) async {
    // Rileggiamo prima lo stato persistito: DocumentsScreen può esistere in più
    // istanze (root + cartella) e una copia vecchia non deve cancellare elementi
    // aggiunti da un'altra schermata.
    await load();
    await _persistPlacement(doc.id, doc.parentId);
    _documents = [doc, ..._documents.where((item) => item.id != doc.id)];
    await _save();
  }

  /// Risolve il percorso del documento in un file path assoluto valido.
  /// Serve per prevenire errori su iOS quando l'app viene aggiornata
  /// (la directory dei documenti cambia UUID ad ogni aggiornamento).
  Future<String> resolveFilePath(DocumentItem doc) async {
    final appDir = await getApplicationDocumentsDirectory();

    // Se il path salvato è assoluto (documenti salvati prima di questo fix)
    if (p.isAbsolute(doc.path)) {
      final f = File(doc.path);
      if (await f.exists()) return doc.path;

      // Fallback 1: cerchiamo usando il basename nella nuova appDir
      final fallback1 = File(p.join(appDir.path, p.basename(doc.path)));
      if (await fallback1.exists()) return fallback1.path;

      // Fallback 2: cerchiamo usando l'ID
      final fallback2 = File(p.join(appDir.path, doc.id));
      if (await fallback2.exists()) return fallback2.path;

      final fallback3 =
          File(p.join(appDir.path, documentsFolderName, doc.name));
      if (await fallback3.exists()) return fallback3.path;
    }

    // Comportamento corretto: doc.path contiene solo l'ID o il filename relativo
    final resolved = File(p.join(appDir.path, doc.path));
    if (await resolved.exists()) return resolved.path;

    final fallback = File(p.join(appDir.path, documentsFolderName, doc.name));
    if (await fallback.exists()) return fallback.path;

    return resolved.path;
  }

  /// Risolve il percorso del file modificato, se presente.
  Future<String?> resolveEditedFilePath(DocumentItem doc) async {
    if (doc.editedTextPath == null) return null;
    final appDir = await getApplicationDocumentsDirectory();

    if (p.isAbsolute(doc.editedTextPath!)) {
      final f = File(doc.editedTextPath!);
      if (await f.exists()) return doc.editedTextPath;

      final fallback =
          File(p.join(appDir.path, p.basename(doc.editedTextPath!)));
      if (await fallback.exists()) return fallback.path;

      final docsFallback = File(
        p.join(
            appDir.path, documentsFolderName, p.basename(doc.editedTextPath!)),
      );
      if (await docsFallback.exists()) return docsFallback.path;
    }

    return p.join(appDir.path, doc.editedTextPath!);
  }

  Future<DocumentItem?> renameDocument(
    DocumentItem doc,
    String requestedName,
  ) async {
    await load();
    final index = _documents.indexWhere((item) => item.id == doc.id);
    if (index == -1) return null;

    final current = _documents[index];
    if (current.isFolder) return null;

    var newDisplayName = requestedName
        .trim()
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
    if (newDisplayName.isEmpty) return null;

    if (_isRemoteLibraryDocument(current)) {
      if (newDisplayName == current.displayName) return null;
      final renamed = current.copyWith(name: newDisplayName);
      _documents[index] = renamed;
      await _save();
      return renamed;
    }

    final currentExtension = p.extension(current.name);
    final extension = currentExtension.isNotEmpty
        ? currentExtension
        : (current.extension.isEmpty ? '' : '.${current.extension}');
    if (extension.isNotEmpty &&
        newDisplayName.toLowerCase().endsWith(extension.toLowerCase())) {
      newDisplayName = newDisplayName
          .substring(0, newDisplayName.length - extension.length)
          .trim();
      if (newDisplayName.isEmpty) return null;
    }
    if (newDisplayName == current.displayName) return null;

    final sourcePath = await resolveFilePath(current);
    final source = File(sourcePath);
    if (!await source.exists()) {
      throw FileSystemException('Document file not found.', sourcePath);
    }

    final target = File(p.join(source.parent.path, '$newDisplayName$extension'));
    if (p.normalize(target.path) == p.normalize(source.path)) return null;
    if (await target.exists()) {
      throw const DocumentRenameConflictException();
    }

    final renamedFile = await source.rename(target.path);
    final appDir = await getApplicationDocumentsDirectory();
    final normalizedAppDir = p.normalize(appDir.path);
    final normalizedTarget = p.normalize(renamedFile.path);
    final newPath = p.isWithin(normalizedAppDir, normalizedTarget)
        ? p.relative(normalizedTarget, from: normalizedAppDir)
        : normalizedTarget;

    final renamed = current.copyWith(
      name: p.basename(renamedFile.path),
      path: newPath,
    );
    _documents[index] = renamed;
    await _save();
    return renamed;
  }

  bool _isRemoteLibraryDocument(DocumentItem doc) =>
      doc.extension == 'librivox' || doc.extension == 'archiveaudio';

  /// Aggiorna un documento esistente (es. per salvare il segnalibro).
  ///
  /// L'aggiornamento dei metadati non modifica mai la cartella: per spostare un
  /// elemento usare [moveToFolder]. Questo evita che un DocumentItem vecchio,
  /// tenuto in memoria da un'altra route, possa azzerare il parentId.
  Future<void> update(DocumentItem doc) async {
    await load();
    final index = _documents.indexWhere((d) => d.id == doc.id);
    if (index != -1) {
      final current = _documents[index];
      final updated = _withPersistedPlacement(doc).copyWith(
        passwordSalt: current.passwordSalt,
        passwordHash: current.passwordHash,
        clearPasswordProtection: !current.isPasswordProtected,
      );
      _documents[index] = updated;
      await _save();
    }
  }

  /// Sposta esplicitamente un documento o una cartella.
  Future<void> moveToFolder(String id, String? parentId) async {
    await load();
    final index = _documents.indexWhere((d) => d.id == id);
    if (index == -1) return;

    await _persistPlacement(id, parentId);
    _documents[index] = _documents[index].copyWith(
      parentId: parentId,
      clearParentId: parentId == null,
    );
    await _save();
  }

  /// Rimuove un documento tramite [id] e salva la libreria aggiornata.
  Future<void> remove(String id) async {
    await load();
    final toRemove = <String>{id};
    var added = true;
    while (added) {
      added = false;
      for (final d in _documents) {
        if (d.parentId != null &&
            toRemove.contains(d.parentId) &&
            !toRemove.contains(d.id)) {
          toRemove.add(d.id);
          added = true;
        }
      }
    }

    for (final docId in toRemove) {
      try {
        final doc = _documents.firstWhere((d) => d.id == docId);
        if (!doc.isFolder &&
            doc.extension != 'librivox' &&
            doc.extension != 'archiveaudio') {
          final resolvedPath = await resolveFilePath(doc);
          final file = File(resolvedPath);
          if (await file.exists()) await file.delete();

          final editedPath = await resolveEditedFilePath(doc);
          if (editedPath != null) {
            final editedFile = File(editedPath);
            if (await editedFile.exists()) await editedFile.delete();
          }
        }
      } catch (_) {}
    }

    _documents = _documents.where((d) => !toRemove.contains(d.id)).toList();
    await _removePersistedPlacements(toRemove);
    await _save();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    _placements = _readPlacements(prefs);
    _documents = _documents
        .map((doc) => _withPersistedPlacement(doc))
        .toList(growable: false);
    final raw = DocumentItem.listToJsonString(_documents);
    final ok = await prefs.setString(_key, raw);
    if (!ok) {
      dev.log('DocumentLibraryService: impossibile salvare la libreria.');
    }
  }

  Future<void> _removeMissingLocalDocuments() async {
    final kept = <DocumentItem>[];
    var changed = false;
    final legacyTechnicalFolderIds = _documents
        .where(_isLegacyTechnicalDirectory)
        .map((doc) => doc.id)
        .toSet();

    for (final doc in _documents) {
      if (_isLegacyTechnicalDirectory(doc) ||
          (doc.parentId != null &&
              legacyTechnicalFolderIds.contains(doc.parentId))) {
        changed = true;
        await AppLogger.log(
          'DocumentLibraryService: rimosso elemento tecnico legacy '
          'name="${doc.name}" path="${doc.path}"',
        );
        continue;
      }
      if (doc.isFolder ||
          doc.extension == 'librivox' ||
          doc.extension == 'archiveaudio') {
        kept.add(doc);
        continue;
      }

      final resolvedPath = await resolveFilePath(doc);
      final fileExists = await File(resolvedPath).exists();
      if (fileExists) {
        kept.add(doc);
        continue;
      }

      final editedPath = await resolveEditedFilePath(doc);
      final editedExists =
          editedPath != null && await File(editedPath).exists();
      if (editedExists) {
        kept.add(doc);
        continue;
      }

      changed = true;
      await AppLogger.log(
        'DocumentLibraryService: rimosso documento orfano '
        'name="${doc.name}" path="${doc.path}"',
      );
    }

    if (changed) {
      final keptIds = kept.map((doc) => doc.id).toSet();
      final removedIds = _documents
          .where((doc) => !keptIds.contains(doc.id))
          .map((doc) => doc.id)
          .toSet();
      _documents = kept;
      if (removedIds.isNotEmpty) {
        await _removePersistedPlacements(removedIds);
      }
      await _save();
    }
  }

  /// Sovrascrive l'ordine della libreria senza poter cancellare elementi
  /// aggiunti nel frattempo da un'altra istanza della schermata Documenti.
  Future<void> saveAll(List<DocumentItem> docs) async {
    final requestedOrder = docs.map((doc) => doc.id).toList(growable: false);
    await load();

    final latestById = <String, DocumentItem>{
      for (final doc in _documents) doc.id: doc,
    };
    final reordered = <DocumentItem>[];
    final seen = <String>{};

    for (final id in requestedOrder) {
      final doc = latestById[id];
      if (doc != null && seen.add(id)) {
        reordered.add(doc);
      }
    }
    for (final doc in _documents) {
      if (seen.add(doc.id)) {
        reordered.add(doc);
      }
    }

    _documents = reordered;
    await _save();
  }

  Map<String, String?> _readPlacements(SharedPreferences prefs) {
    final raw = prefs.getString(_placementsPrefsKey);
    if (raw == null || raw.isEmpty) return <String, String?>{};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return <String, String?>{};
      final result = <String, String?>{};
      for (final entry in decoded.entries) {
        final key = entry.key.toString();
        final value = entry.value;
        if (value == null || value is String) {
          result[key] = value as String?;
        }
      }
      return result;
    } catch (e) {
      dev.log('DocumentLibraryService: errore decodifica posizioni: $e');
      return <String, String?>{};
    }
  }

  DocumentItem _withPersistedPlacement(DocumentItem doc) {
    if (!_placements.containsKey(doc.id)) return doc;
    final parentId = _placements[doc.id];
    return doc.copyWith(
      parentId: parentId,
      clearParentId: parentId == null,
    );
  }

  Future<void> _savePlacements(
    SharedPreferences prefs,
    Map<String, String?> placements,
  ) async {
    final ok = await prefs.setString(_placementsPrefsKey, jsonEncode(placements));
    if (!ok) {
      dev.log(
        'DocumentLibraryService: impossibile salvare le posizioni cartelle.',
      );
    }
  }

  Future<void> _persistPlacement(String id, String? parentId) async {
    final prefs = await SharedPreferences.getInstance();
    final latest = _readPlacements(prefs);
    latest[id] = parentId;
    await _savePlacements(prefs, latest);
    _placements = latest;
  }

  Future<void> _persistPlacementsFor(Iterable<DocumentItem> docs) async {
    final prefs = await SharedPreferences.getInstance();
    final latest = _readPlacements(prefs);
    var changed = false;
    for (final doc in docs) {
      if (!latest.containsKey(doc.id) || latest[doc.id] != doc.parentId) {
        latest[doc.id] = doc.parentId;
        changed = true;
      }
    }
    if (changed) {
      await _savePlacements(prefs, latest);
    }
    _placements = latest;
  }

  Future<void> _removePersistedPlacements(Set<String> ids) async {
    if (ids.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    final latest = _readPlacements(prefs);
    var changed = false;
    for (final id in ids) {
      final existed = latest.containsKey(id);
      latest.remove(id);
      changed = existed || changed;
    }
    if (changed) {
      await _savePlacements(prefs, latest);
    }
    _placements = latest;
  }

  Future<String> saveEditedText(DocumentItem doc, String text) async {
    final dir = await documentsFolder();
    final editedFileName = await _uniqueFileName(
      dir,
      '${doc.displayName}_modificato.txt',
    );
    final relativePath = p.join(documentsFolderName, editedFileName);
    final file = File(p.join(dir.path, editedFileName));
    await file.writeAsString(normalizeDocumentUnicode(text));
    return relativePath;
  }

  Future<String> _uniqueFileName(Directory dir, String requestedName) async {
    final cleanName = _cleanFileName(requestedName);
    final ext = p.extension(cleanName);
    final stem = p.basenameWithoutExtension(cleanName);
    var candidate = cleanName;
    var index = 2;
    while (await File(p.join(dir.path, candidate)).exists()) {
      candidate = '$stem ($index)$ext';
      index++;
    }
    return candidate;
  }

  String _cleanFileName(String value) {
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
    return cleaned.isEmpty ? 'Documento.txt' : cleaned;
  }

  bool _shouldSkipRecoveryFile(String basename) {
    final lower = basename.toLowerCase();
    return lower == 'sonarpad_database.json' ||
        lower == 'app_debug_log.txt' ||
        lower == 'debug_parser_html.txt' ||
        lower == 'debug_parser_text.txt' ||
        lower.endsWith('_export.txt') ||
        lower.endsWith('_export.md') ||
        lower.endsWith('_export.html') ||
        lower.endsWith('_export.pdf') ||
        lower.endsWith('_export.docx') ||
        lower.endsWith('_export.epub') ||
        lower.endsWith('_audiobook.mp3') ||
        lower.endsWith('_audiobook.m4b') ||
        lower.startsWith('.');
  }

  bool _shouldSkipRecoveryDirectory(String basename) {
    final lower = basename.toLowerCase();
    return lower.isEmpty ||
        lower.startsWith('.') ||
        lower == '__macosx' ||
        lower == 'aifa_cache' ||
        lower == 'parafarmaci_cache';
  }

  bool _isLegacyTechnicalDirectory(DocumentItem doc) {
    if (!doc.isFolder || doc.path.trim().isEmpty) return false;
    final normalized = doc.path.replaceAll('\\', '/').toLowerCase();
    return normalized == 'aifa_cache' || normalized == 'parafarmaci_cache';
  }

  String _placementKey(String? parentId, String name, {required bool isFolder}) {
    final parent = parentId ?? 'root';
    final kind = isFolder ? 'folder' : 'file';
    return '$kind|$parent|${_documentKey(name)}';
  }

  String _legacyDisplayName(String basename) {
    final separator = _legacyNameSeparatorIndex(basename);
    if (separator <= 0 || separator == basename.length - 1) return basename;
    final prefix = basename.substring(0, separator);
    if (prefix.length < 12 || prefix.length > 20) return basename;
    if (prefix.codeUnits.every((c) => c >= 48 && c <= 57)) {
      return basename.substring(separator + 1);
    }
    return basename;
  }

  int _legacyNameSeparatorIndex(String basename) {
    final underscore = basename.indexOf('_');
    final dash = basename.indexOf('-');
    if (underscore < 0) return dash;
    if (dash < 0) return underscore;
    return underscore < dash ? underscore : dash;
  }

  String _documentKey(String value) => value.trim().toLowerCase();
}
