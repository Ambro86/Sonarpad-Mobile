import 'collection_storage.dart';
import 'dart:convert';
import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'cloud_sync_api.dart';
import 'cloud_sync_state.dart';
import 'cloud_sync_deletions.dart';
import 'cloud_sync_collections.dart';
import '../utils/app_logger.dart';

class CloudSyncService {
  static const _key = 'sonarpad_cloud_sync_v1';
  static const _tokenKey = 'sonarpad_cloud_sync_token';
  static bool _busy = false;
  static final changes = ValueNotifier<int>(0);
  static bool automaticPending = false;
  static bool automaticFailed = false;
  static bool get busy => _busy;
  String _stage = 'idle';
  bool _checking = false;
  bool _started = false;
  int _failures = 0;
  DateTime? _nextAttempt;
  final DateTime Function() clock;
  final CloudSyncApi api;
  final CloudSyncCollections collections;
  final FlutterSecureStorage credentials;

  CloudSyncService({
    CloudSyncApi? api,
    CloudSyncCollections? collections,
    FlutterSecureStorage? credentials,
    DateTime Function()? clock,
  }) : api = api ?? CloudSyncApi(),
       collections = collections ?? CloudSyncCollections(),
       credentials = credentials ?? const FlutterSecureStorage(),
       clock = clock ?? DateTime.now;

  void wake() => _started = false;

  /// Called only while the app is active. Uses the same journal, credentials,
  /// merge and lock as manual sync. Errors are logged, never shown as dialogs.
  Future<void> automaticTick() async {
    if (_checking || _busy) return;
    // Also back off if reading local storage failed; foreground events cannot
    // turn a persistent failure into a stream of retries/log entries.
    if (_failures != 0 &&
        _nextAttempt != null &&
        clock().isBefore(_nextAttempt!)) {
      return;
    }
    _checking = true;
    try {
      final meta = await metadata();
      if (meta['group_id'] == null) {
        _started = false;
        _nextAttempt = null;
        _failures = 0;
        automaticPending = automaticFailed = false;
        return;
      }
      if (meta['sync_preferences'] == false &&
          meta['sync_collections'] == false) {
        return;
      }
      final local = _localSnapshot(_selected(await collections.read(), meta));
      final baseline = _selected(
        collections.project(parseCloudState(meta['baseline'] ?? {})),
        meta,
      );
      final dirty = meta['pending'] != null || !sameCloudState(local, baseline);
      if (automaticPending != dirty) {
        automaticPending = dirty;
        changes.value++;
      }
      final now = clock();
      if (_nextAttempt != null && now.isBefore(_nextAttempt!)) return;
      final last = DateTime.tryParse(meta['last_sync'] as String? ?? '');
      if (_started &&
          !dirty &&
          last != null &&
          now.difference(last).inSeconds < 180) {
        return;
      }
      if (_busy) return;
      _started = true;
      _nextAttempt = now.add(const Duration(seconds: 30));
      await synchronize();
      _failures = 0;
      automaticFailed = false;
    } catch (error) {
      // Manual sync may have acquired the lock while collections were read.
      if (error is CloudSyncApiException && error.code == 'busy') return;
      automaticFailed = true;
      _failures = min(_failures + 1, 5);
      _nextAttempt = clock().add(
        Duration(seconds: min(30 << (_failures - 1), 300)),
      );
      await AppLogger.log(
        '[CloudSync] automatic_retry type=${error.runtimeType} delay_seconds=${min(30 << (_failures - 1), 300)}',
      );
    } finally {
      _checking = false;
      changes.value++;
    }
  }

  Future<Map<String, dynamic>> metadata() async {
    final prefs = await SharedPreferences.getInstance();
    return Map<String, dynamic>.from(
      jsonDecode(prefs.getString(_key) ?? '{}') as Map,
    );
  }

  Future<void> _save(Map<String, dynamic> value) async {
    final previous = _stage;
    _stage = 'save_metadata';
    final prefs = await SharedPreferences.getInstance();
    if (!await prefs.setString(_key, jsonEncode(value))) {
      throw const CloudSyncApiException('storage_error');
    }
    _stage = previous;
  }

  Future<T> _exclusive<T>(String operation, Future<T> Function() action) async {
    if (_busy) throw const CloudSyncApiException('busy');
    _busy = true;
    _stage = operation;
    changes.value++;
    try {
      return await action();
    } catch (error) {
      final localFailure = const {
        'save_metadata',
        'write_local',
        'verify_write',
        'consume_deletions',
      }.contains(_stage);
      final code = error is CloudSyncApiException
          ? error.code
          : localFailure
          ? 'storage_error'
          : error is FormatException
          ? 'invalid_data'
          : 'unexpected_error';
      await AppLogger.log(
        '[CloudSync] operation_failed stage=$_stage code=$code type=${error.runtimeType}',
      );
      if (localFailure && error is! CloudSyncApiException) {
        throw CloudSyncApiException(code);
      }
      rethrow;
    } finally {
      _busy = false;
      changes.value++;
    }
  }

  Future<String> _token({bool create = false}) async {
    var value = await credentials.read(key: _tokenKey);
    if (value == null && create) {
      final random = Random.secure();
      value = List.generate(
        32,
        (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
      ).join();
      await credentials.write(key: _tokenKey, value: value);
    }
    if (value == null) throw const CloudSyncApiException('unauthorized');
    return value;
  }

  Future<void> connect({String? code}) => _exclusive('connect', () async {
    final meta = await metadata();
    if (meta['group_id'] != null) {
      await _sync(meta);
      return;
    }
    final token = await _token(create: true);
    final result = await api.request(
      code == null ? CloudSyncAction.create : CloudSyncAction.join,
      token,
      {
        'device_name': 'Sonarpad ${Platform.operatingSystem}',
        if (code != null) 'code': code.replaceAll(RegExp(r'\s'), ''),
      },
    );
    if (result['group_id'] is! String || result['sequence'] is! int) {
      throw const CloudSyncApiException('invalid_response');
    }
    meta.addAll({
      'group_id': result['group_id'],
      'device_id': result['device_id'],
      'sequence': result['sequence'],
      'baseline': <String, dynamic>{},
    });
    await _save(meta);
    await _sync(meta);
  });

  Future<void> synchronize() =>
      _exclusive('sync', () async => _sync(await metadata()));

  Future<void> setScope({required bool preferences, required bool enabled}) =>
      _exclusive('set_scope', () async {
        final meta = await metadata();
        if (meta['pending'] != null) {
          throw const CloudSyncApiException('pending_sync');
        }
        meta[preferences ? 'sync_preferences' : 'sync_collections'] = enabled;
        await _save(meta);
      });

  CloudState _selected(CloudState state, Map<String, dynamic> meta) => {
    for (final entry in state.entries)
      if (meta[entry.key == 'preferences'
              ? 'sync_preferences'
              : 'sync_collections'] !=
          false)
        entry.key: entry.value,
  };

  // Different local URLs may map to the same cloud ID. Preserve list order and
  // use the last edit, just as mergeCloudState does. Never relax server parsing.
  CloudState _localSnapshot(CloudState state) {
    for (final entry in state.entries) {
      final unique = <String, Map<String, dynamic>>{};
      for (final row in entry.value) {
        final id = row['id'];
        if (id is! String || row['data'] is! Map) {
          throw const FormatException('Invalid local cloud item');
        }
        final previous = unique[id];
        if (previous != null && entry.key == 'podcast_bookmarks') {
          final oldTime = previous['data']['updated_at'];
          final newTime = row['data']['updated_at'];
          if (oldTime is int && newTime is int && oldTime > newTime) continue;
        }
        unique[id] = row;
      }
      if (unique.length != entry.value.length) {
        state[entry.key] = unique.values.toList();
      }
    }
    return state;
  }

  Future<CloudState> _guardDeletions(
    Map<String, dynamic> meta,
    String direction,
    CloudState before,
    CloudState after,
  ) async {
    await logCloudReductions(before, after, direction);
    final removed = removedCloudItems(before, after);
    if (removed.isEmpty) return after;
    CloudState collectionsOnly(CloudState state) => {
      for (final entry in state.entries) entry.key: entry.value,
    };
    final review = <String, dynamic>{
      'direction': direction,
      'before': collectionsOnly(before),
      'after': collectionsOnly(after),
    };
    final recovery = List<dynamic>.from(meta['recovery'] as List? ?? []);
    if (recovery.isEmpty ||
        jsonEncode(recovery.last['state']) != jsonEncode(review['before'])) {
      recovery.add({
        'time': clock().toUtc().toIso8601String(),
        'state': review['before'],
      });
      if (recovery.length > 10) recovery.removeAt(0);
      meta['recovery'] = recovery;
    }
    final allowed = direction == 'local_during_sync'
        ? _explicitDeletions(
            (await CloudSyncDeletions.read()).where(
              (e) => e['group_id'] == meta['group_id'],
            ),
          )
        : direction == 'outgoing'
        ? ((meta['pending'] as Map?)?['explicit_deletions'])
        : ((meta['response'] as Map?)?['authorized_deletions']);
    if (allowed is Map &&
        removed.entries.every(
          (entry) => entry.value.every(
            (row) => (allowed[entry.key] as List? ?? []).contains(row['id']),
          ),
        )) {
      await _save(meta);
      return after;
    }
    // Cancel only removals without user intent; retain all other local edits.
    final safe = parseCloudState(after);
    final restoredCounts = <String, int>{};
    for (final entry in removed.entries) {
      final ids = allowed is Map ? allowed[entry.key] as List? ?? [] : [];
      final restored = entry.value
          .where((row) => !ids.contains(row['id']))
          .toList();
      if (restored.isEmpty) continue;
      safe[entry.key]!.addAll(restored);
      restoredCounts[entry.key] = restored.length;
    }
    meta['last_cancelled_deletions'] = review;
    meta.remove('deletion_review');
    await _save(meta);
    await logCloudReductions(safe, after, 'cancelled_$direction');
    await AppLogger.log(
      '[CloudSync] deletion_cancelled direction=$direction '
      'restored=${jsonEncode(restoredCounts)} sync_continues=true',
    );
    return safe;
  }

  Map<String, List<String>> _explicitDeletions(
    Iterable<Map<String, dynamic>> events,
  ) {
    final explicit = <String, List<String>>{};
    for (final e in events) {
      (explicit[e['collection'] as String] ??= []).add(e['id'] as String);
    }
    return explicit;
  }

  Future<void> _sync(Map<String, dynamic> meta) async {
    if (meta['group_id'] == null) {
      throw const CloudSyncApiException('unauthorized');
    }
    _stage = 'read_credentials';
    final token = await _token();
    if (meta['blocked_before_send'] == true && meta['response'] == null) {
      meta.remove('pending');
      meta.remove('blocked_before_send');
      meta.remove('pending_local_state');
    }
    _stage = 'validate_pending';
    final saved = meta['pending'];
    Map? pending;
    late CloudState before;
    late CloudState outgoing;
    if (saved != null) {
      try {
        if (saved is! Map) {
          throw const FormatException('Invalid pending request');
        }
        before = parseCloudState(saved['baseline']);
        outgoing = parseCloudState(saved['state']);
        pending = saved;
      } on FormatException {
        // Older versions journaled snapshots before validating them. Such a
        // request could not pass the pre-send check. Never discard a response.
        if (meta['response'] != null) rethrow;
        meta.remove('pending_local_state');
        await AppLogger.log(
          '[CloudSync] invalid_pending rebuilding_from_local',
        );
      }
    }
    if (pending == null) {
      _stage = 'read_local';
      final local = _localSnapshot(_selected(await collections.read(), meta));
      if (local.isEmpty) throw const CloudSyncApiException('empty_scope');
      _stage = 'read_deletions';
      final events = (await CloudSyncDeletions.read())
          .where((e) => e['group_id'] == meta['group_id'])
          .toList();
      _stage = 'prepare_request';
      before = _selected(parseCloudState(meta['baseline'] ?? {}), meta);
      outgoing = parseCloudState(local);
      pending = {
        'explicit_deletions': _explicitDeletions(events),
        'deletion_events': events,
        'schema_version': 1,
        'sequence': (meta['sequence'] as int? ?? 0) + 1,
        'baseline': before,
        'state': local,
      };
      meta['pending'] = pending;
    }
    _stage = 'prepare_request';
    // A repaired wire snapshot must not turn into a new local deletion during
    // the response merge. Keep the original snapshot in the local journal only.
    meta['pending_local_state'] ??= pending['state'];
    final sent = await _guardDeletions(meta, 'outgoing', before, outgoing);
    pending['state'] = sent;
    await _save(meta);
    if (meta['response'] == null &&
        removedCloudItems(before, sent).isNotEmpty) {
      _stage = 'confirm_deletions';
      final approval = await api.request(
        CloudSyncAction.confirmDeletions,
        token,
        Map<String, dynamic>.from(pending),
      );
      if (approval['confirmed'] != true) {
        throw const CloudSyncApiException('invalid_response');
      }
    }
    _stage = 'sync_response';
    final response = meta['response'] is Map
        ? Map<String, dynamic>.from(meta['response'] as Map)
        : await api.request(
            CloudSyncAction.sync,
            token,
            Map<String, dynamic>.from(pending),
          );
    _stage = 'validate_response';
    if (response['group_id'] != meta['group_id'] ||
        response['sequence'] != pending['sequence']) {
      throw const CloudSyncApiException('invalid_response');
    }
    final rawRemote = parseCloudState(response['state']);
    if (sent.keys.any((key) => !rawRemote.containsKey(key))) {
      throw const CloudSyncApiException('invalid_response');
    }
    final projected = collections.project(parseCloudState(response['state']));
    final remote = <String, List<Map<String, dynamic>>>{
      for (final key in sent.keys) key: projected[key] ?? [],
    };
    meta['response'] = response;
    await _save(meta);
    // Capture edits made during the request. Journal makes partial local writes
    // recoverable: on retry the same response and original snapshot are used.
    final pendingSnapshot = pending;
    await CollectionStorage.run(() async {
      _stage = 'merge_local';
      final allCurrent = await collections.read();
      final local = _localSnapshot({
        for (final key in sent.keys) key: allCurrent[key] ?? [],
      });
      final base = parseCloudState(meta['pending_local_state']);
      final current = await _guardDeletions(
        meta,
        'local_during_sync',
        base,
        local,
      );
      final merged = mergeCloudState(remote, base, current);
      // Include outgoing recoveries even when the local snapshot was empty.
      final expected = mergeCloudState(sent, base, current);
      final applied = await _guardDeletions(meta, 'incoming', expected, merged);
      _stage = 'write_local';
      await collections.write(applied);
      _stage = 'verify_write';
      final persistedAll = await collections.read();
      final persisted = <String, List<Map<String, dynamic>>>{
        for (final key in applied.keys) key: persistedAll[key] ?? [],
      };
      await logCloudReductions(current, persisted, 'write_verified');
      final missing = removedCloudItems(applied, persisted);
      if (missing.isNotEmpty) {
        for (final entry in missing.entries) {
          await AppLogger.log(
            '[CloudSync] verification_failed collection=${entry.key} missing=${entry.value.length}',
          );
        }
        throw const CloudSyncApiException('storage_error');
      }
      meta.addAll({
        'sequence': response['sequence'],
        'baseline': {...parseCloudState(meta['baseline'] ?? {}), ...remote},
        'last_sync': clock().toUtc().toIso8601String(),
      });
      _stage = 'consume_deletions';
      await CloudSyncDeletions.consume(
        pendingSnapshot['deletion_events'] as List? ?? [],
      );
      meta.remove('approved_outgoing');
      meta.remove('approved_incoming');
      meta.remove('deletion_review');
      meta.remove('blocked_before_send');
      meta.remove('pending_local_state');
      meta.remove('pending');
      meta.remove('response');
      await _save(meta);
      automaticPending = !sameCloudState(applied, remote);
      automaticFailed = false;
    });
  }

  Future<String> invitation() => _exclusive('invitation', () async {
    final result = await api.request(CloudSyncAction.code, await _token(), {});
    final code = result['code'];
    if (code is! String || !RegExp(r'^\d{8}$').hasMatch(code)) {
      throw const CloudSyncApiException('invalid_response');
    }
    return code;
  });

  Future<void> disconnect() => _exclusive('disconnect', () async {
    try {
      await api.request(CloudSyncAction.disconnect, await _token(), {});
    } on CloudSyncApiException catch (e) {
      if (e.code != 'unauthorized') rethrow;
    }
    // Keep all collections locally; only remove sync credentials/checkpoints.
    await credentials.delete(key: _tokenKey);
    await _save({});
    automaticPending = automaticFailed = false;
  });
}
