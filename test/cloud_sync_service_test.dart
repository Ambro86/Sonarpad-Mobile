import 'dart:convert';
import 'dart:async';
import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonarpad_mobile_starter/services/cloud_sync_api.dart';
import 'package:sonarpad_mobile_starter/services/cloud_sync_collections.dart';
import 'package:sonarpad_mobile_starter/services/cloud_sync_service.dart';
import 'package:sonarpad_mobile_starter/services/cloud_sync_state.dart';
import 'package:sonarpad_mobile_starter/utils/app_logger.dart';

class _LogPaths extends PathProviderPlatform {
  _LogPaths(this.path);
  final String path;
  @override
  Future<String?> getApplicationSupportPath() async => path;
}

class MemoryCollections extends CloudSyncCollections {
  CloudState value = {
    'radio': [
      {
        'id': 'a',
        'data': {'name': 'A'},
      },
    ],
  };
  bool failWrite = false;
  bool dropLastRadio = false;
  @override
  Future<CloudState> read() async =>
      parseCloudState(jsonDecode(jsonEncode(value)));
  @override
  CloudState project(CloudState state) => state;
  @override
  Future<void> write(CloudState state) async {
    if (failWrite) throw StateError('disk');
    value = state;
    if (dropLastRadio) {
      value = {
        ...state,
        'radio': state['radio']!.sublist(0, state['radio']!.length - 1),
      };
    }
  }
}

// The real adapter can emit duplicate IDs before the wire format is checked.
class _RawLocalCollections extends MemoryCollections {
  @override
  Future<CloudState> read() async => value;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
  });

  test(
    'automatic sync batches edits, backs off, replays pending and pulls periodically',
    () async {
      var now = DateTime.utc(2026, 11, 4);
      var fail = false;
      final bodies = <String>[];
      final collections = MemoryCollections();
      final api = CloudSyncApi(
        logger: (_) async {},
        client: MockClient((r) async {
          if (r.url.queryParameters['action'] == 'create') {
            return http.Response('{"group_id":"g","sequence":0}', 200);
          }
          bodies.add(r.body);
          if (fail) {
            return http.Response('{"error":"service_unavailable"}', 503);
          }
          final body = jsonDecode(r.body) as Map;
          return http.Response(
            jsonEncode({
              'group_id': 'g',
              'sequence': body['sequence'],
              'state': body['state'],
            }),
            200,
          );
        }),
      );
      final service = CloudSyncService(
        api: api,
        collections: collections,
        clock: () => now,
      );
      await service.automaticTick();
      expect(bodies, isEmpty); // Never create/link an account automatically.
      await service.connect();
      await service
          .automaticTick(); // Opening an already linked app pulls once.
      expect(bodies.length, 2);
      collections.value['radio']!.add({
        'id': 'b',
        'data': {'name': 'B'},
      });
      now = now.add(const Duration(seconds: 10));
      await service.automaticTick();
      expect(bodies.length, 2);
      now = now.add(const Duration(seconds: 20));
      fail = true;
      await service.automaticTick(); // Does not throw or erase local edits.
      expect(bodies.length, 3);
      expect(CloudSyncService.automaticFailed, isTrue);
      now = now.add(const Duration(seconds: 30));
      await service.automaticTick();
      expect(bodies.length, 4);
      now = now.add(const Duration(seconds: 30));
      service.wake(); // Foregrounding must not defeat failure backoff.
      await service.automaticTick();
      expect(bodies.length, 4);
      collections.value['radio']!.add({
        'id': 'c',
        'data': {'name': 'C'},
      });
      fail = false;
      now = now.add(const Duration(seconds: 30));
      await service.automaticTick();
      expect(bodies[2], bodies[3]);
      expect(bodies[3], bodies[4]);
      expect(collections.value['radio']!.length, 3);
      expect(
        CloudSyncService.automaticPending,
        isTrue,
      ); // Edit during retry still needs uploading.
      now = now.add(const Duration(seconds: 30));
      await service.automaticTick();
      expect(CloudSyncService.automaticPending, isFalse);
      expect(CloudSyncService.automaticFailed, isFalse);
      final count = bodies.length;
      now = now.add(const Duration(seconds: 179));
      await service.automaticTick();
      expect(bodies.length, count);
      now = now.add(const Duration(seconds: 1));
      await service.automaticTick();
      expect(bodies.length, count + 1);
      api.close();
    },
  );

  test(
    'slow automatic request leaves event loop free and excludes concurrent sync',
    () async {
      SharedPreferences.setMockInitialValues({
        'sonarpad_cloud_sync_v1': jsonEncode({
          'group_id': 'g',
          'sequence': 0,
          'baseline': {},
        }),
      });
      FlutterSecureStorage.setMockInitialValues({
        'sonarpad_cloud_sync_token': 'a' * 64,
      });
      final response = Completer<http.Response>();
      final entered = Completer<void>();
      final api = CloudSyncApi(
        logger: (_) async {},
        client: MockClient((r) {
          entered.complete();
          return response.future;
        }),
      );
      final service = CloudSyncService(
        api: api,
        collections: MemoryCollections(),
      );
      final running = service.automaticTick();
      await entered.future;
      await Future<void>.delayed(Duration.zero);
      expect(CloudSyncService.busy, isTrue);
      await expectLater(
        service.synchronize(),
        throwsA(isA<CloudSyncApiException>()),
      );
      response.complete(http.Response('{"error":"service_unavailable"}', 503));
      await running;
      expect(CloudSyncService.busy, isFalse);
      expect((await service.metadata())['pending'], isNotNull);
      api.close();
    },
  );

  group('local request recovery', () {
    final a = {
      'id': 'a',
      'data': {'name': 'A'},
    };
    final b = {
      'id': 'b',
      'data': {'name': 'B'},
    };
    final duplicate = {
      'radio': [a, a],
    };
    late MemoryCollections collections;
    late List<Map> requests;
    late CloudSyncApi api;

    void seed({bool stale = false, bool response = false}) {
      SharedPreferences.setMockInitialValues({
        'sonarpad_cloud_sync_v1': jsonEncode({
          'group_id': 'g',
          'sequence': 4,
          'baseline': {
            'radio': [a],
          },
          if (stale) ...{
            'pending': {'sequence': 5, 'baseline': {}, 'state': duplicate},
            'pending_local_state': duplicate,
          },
          if (response) 'response': {'group_id': 'g', 'sequence': 5},
        }),
      });
      FlutterSecureStorage.setMockInitialValues({
        'sonarpad_cloud_sync_token': 'a' * 64,
      });
    }

    setUp(() {
      collections = MemoryCollections();
      requests = [];
      api = CloudSyncApi(
        logger: (_) async {},
        client: MockClient((r) async {
          final body = jsonDecode(r.body) as Map;
          requests.add(body);
          return http.Response(
            jsonEncode({
              'group_id': 'g',
              'sequence': body['sequence'],
              'state': body['state'],
            }),
            200,
          );
        }),
      );
      addTearDown(api.close);
    });

    test(
      'automatic retry rebuilds an invalid journal with current edits',
      () async {
        seed(stale: true);
        collections.value = {
          'radio': [a, b],
        };
        final service = CloudSyncService(api: api, collections: collections);
        await service.automaticTick();
        expect(CloudSyncService.automaticFailed, isFalse);
        expect(requests.single['sequence'], 5);
        expect(requests.single['baseline'], {
          'radio': [a],
        });
        expect(requests.single['state'], {
          'radio': [a, b],
        });
        expect(collections.value['radio'], [a, b]);
        final meta = await service.metadata();
        expect(meta['pending'], isNull);
        expect(meta['pending_local_state'], isNull);
        expect(meta['sequence'], 5);
      },
    );

    test(
      'duplicate IDs do not stall upload or merge or remove other favorites',
      () async {
        seed();
        final local = _RawLocalCollections();
        local.value = {
          'radio': [a, b, a],
        };
        final service = CloudSyncService(api: api, collections: local);
        await service.synchronize();
        expect(requests.single['state'], {
          'radio': [a, b],
        });
        expect(local.value['radio'], [a, b]);
        expect((await service.metadata())['pending'], isNull);
        expect(() => parseCloudState(duplicate), throwsFormatException);
      },
    );

    test(
      'duplicate bookmarks keep the newest position across retries',
      () async {
        seed(stale: true);
        final local = _RawLocalCollections();
        Map<String, dynamic> bookmark(int time, int position) => {
          'id': 'episode',
          'data': {'updated_at': time, 'position_seconds': position},
        };
        final newest = bookmark(120, 45);
        local.value = {
          'radio': [a],
          'podcast_bookmarks': [bookmark(10, 70), newest, bookmark(50, 90)],
        };
        final service = CloudSyncService(api: api, collections: local);
        await service.automaticTick();
        expect(requests.single['state']['podcast_bookmarks'], [newest]);
        expect(local.value['podcast_bookmarks'], [newest]);
        expect(CloudSyncService.automaticFailed, isFalse);
      },
    );

    test('never replaces a journal with a saved server response', () async {
      seed(stale: true, response: true);
      final service = CloudSyncService(api: api, collections: collections);
      final original = await service.metadata();
      await expectLater(service.synchronize(), throwsFormatException);
      expect(await service.metadata(), original);
      expect(requests, isEmpty);
    });

    test(
      'malformed local items are not journaled or treated as deletions',
      () async {
        seed();
        final local = _RawLocalCollections();
        local.value = {
          'radio': [
            a,
            {'id': 'bad'},
          ],
        };
        final service = CloudSyncService(api: api, collections: local);
        await expectLater(service.synchronize(), throwsFormatException);
        expect((await service.metadata())['pending'], isNull);
        expect(requests, isEmpty);
        expect(local.value['radio'], hasLength(2));
      },
    );
  });

  test('pending request survives failure and retries identical body', () async {
    final collections = MemoryCollections();
    final requests = <String>[];
    final api = CloudSyncApi(
      logger: (_) async {},
      client: MockClient((r) async {
        if (r.url.queryParameters['action'] == 'create') {
          return http.Response(
            '{"group_id":"g","device_id":"a","sequence":0}',
            200,
          );
        }
        requests.add(r.body);
        if (requests.length == 1) throw StateError('offline');
        final body = jsonDecode(r.body) as Map;
        return http.Response(
          jsonEncode({
            'group_id': 'g',
            'sequence': body['sequence'],
            'state': body['state'],
          }),
          200,
        );
      }),
    );
    final first = CloudSyncService(api: api, collections: collections);
    await expectLater(first.connect(), throwsA(isA<CloudSyncApiException>()));
    collections.value['radio']!.add({
      'id': 'b',
      'data': {'name': 'B'},
    });
    final resumed = CloudSyncService(api: api, collections: collections);
    await resumed.synchronize();
    expect(requests[0], requests[1]);
    expect(collections.value['radio']!.length, 2);
    expect((await resumed.metadata())['baseline']['radio'].length, 1);
    api.close();
  });

  test('local apply failure reuses response without another upload', () async {
    final collections = MemoryCollections()..failWrite = true;
    int uploads = 0;
    final api = CloudSyncApi(
      logger: (_) async {},
      client: MockClient((r) async {
        if (r.url.queryParameters['action'] == 'create') {
          return http.Response('{"group_id":"g","sequence":0}', 200);
        }
        uploads++;
        return http.Response(
          jsonEncode({
            'group_id': 'g',
            'sequence': 1,
            'state': collections.value,
          }),
          200,
        );
      }),
    );
    final service = CloudSyncService(api: api, collections: collections);
    await expectLater(
      service.connect(),
      throwsA(
        isA<CloudSyncApiException>().having(
          (e) => e.code,
          'code',
          'storage_error',
        ),
      ),
    );
    collections.failWrite = false;
    await service.synchronize();
    expect(uploads, 1);
    expect((await service.metadata()).containsKey('pending'), false);
    api.close();
  });

  test(
    'local double and server integer do not trigger sync; a new speed does',
    () async {
      var now = DateTime.utc(2026, 12, 4);
      var uploads = 0;
      CloudState speed(num value) => {
        'preferences': [
          {
            'id': 'playback.audiobook_speed',
            'data': {'value': value},
          },
        ],
      };
      final collections = MemoryCollections()..value = speed(1.0);
      final api = CloudSyncApi(
        client: MockClient((r) async {
          if (r.url.queryParameters['action'] == 'create') {
            return http.Response('{"group_id":"g","sequence":0}', 200);
          }
          final body = jsonDecode(r.body);
          uploads++;
          return http.Response(
            jsonEncode({
              'group_id': 'g',
              'sequence': body['sequence'],
              'state': uploads <= 2 ? speed(1) : body['state'],
            }),
            200,
          );
        }),
      );
      addTearDown(api.close);
      final service = CloudSyncService(
        api: api,
        collections: collections,
        clock: () => now,
      );
      await service.connect();
      await service.automaticTick();
      expect(uploads, 2);
      collections.value = speed(1.0);
      now = now.add(const Duration(seconds: 40));
      await service.automaticTick();
      expect(uploads, 2);
      expect(CloudSyncService.automaticPending, isFalse);
      expect(mergeCloudState(speed(1.5), speed(1), speed(1.0)), speed(1.5));
      collections.value = speed(1.25);
      await service.automaticTick();
      expect(uploads, 3);
      expect((await service.metadata())['baseline'], speed(1.25));
    },
  );

  test(
    'missing remote item is diagnosed and recovered without a second upload',
    () async {
      final directory = await Directory.systemTemp.createTemp(
        'sonarpad-sync-test-',
      );
      final paths = PathProviderPlatform.instance;
      PathProviderPlatform.instance = _LogPaths(directory.path);
      addTearDown(() async {
        PathProviderPlatform.instance = paths;
        await directory.delete(recursive: true);
      });
      final collections = MemoryCollections()..dropLastRadio = true;
      var uploads = 0;
      final api = CloudSyncApi(
        client: MockClient((r) async {
          if (r.url.queryParameters['action'] == 'create') {
            return http.Response('{"group_id":"g","sequence":0}', 200);
          }
          uploads++;
          return http.Response(
            jsonEncode({
              'group_id': 'g',
              'sequence': 1,
              'state': {
                'radio': [
                  ...collections.value['radio']!,
                  {
                    'id': 'private-station-url',
                    'data': {'name': 'Personal station'},
                  },
                ],
              },
            }),
            200,
          );
        }),
      );
      addTearDown(api.close);
      final service = CloudSyncService(api: api, collections: collections);
      await expectLater(
        service.connect(),
        throwsA(
          isA<CloudSyncApiException>().having(
            (e) => e.code,
            'code',
            'storage_error',
          ),
        ),
      );
      final logs = await AppLogger.readLogs();
      expect(logs, contains('verification_failed collection=radio missing=1'));
      expect(logs, contains('stage=verify_write code=storage_error'));
      expect(logs, isNot(contains('private-station-url')));
      expect(logs, isNot(contains('Personal station')));
      final pending = await service.metadata();
      expect(pending['response'], isNotNull);
      expect(pending['last_sync'], isNull);
      collections.dropLastRadio = false;
      await service.synchronize();
      expect(uploads, 1);
      expect(collections.value['radio']!.last['id'], 'private-station-url');
      expect((await service.metadata())['pending'], isNull);
    },
  );

  test(
    'remote deletion wins over offline edit; independent additions survive',
    () {
      final base = <String, List<Map<String, dynamic>>>{
        'radio': [
          {
            'id': 'a',
            'data': {'name': 'A'},
          },
        ],
      };
      final local = <String, List<Map<String, dynamic>>>{
        'radio': [
          {
            'id': 'a',
            'data': {'name': 'Edited'},
          },
          {
            'id': 'b',
            'data': {'name': 'B'},
          },
        ],
      };
      final merged = mergeCloudState(
        {
          'radio': [],
          'tv': [
            {
              'id': 'tv',
              'data': {'name': 'TV'},
            },
          ],
        },
        base,
        local,
      );
      expect(merged['radio']!.map((v) => v['id']), ['b']);
      expect(merged['tv']!.length, 1);
    },
  );
  test(
    'preference scope is frozen on retry and excludes collections',
    () async {
      final collections = MemoryCollections();
      collections.value['preferences'] = [
        {
          'id': 'cutter.mode',
          'data': {'value': 'advanced'},
        },
      ];
      final requests = <Map>[];
      final api = CloudSyncApi(
        logger: (_) async {},
        client: MockClient((r) async {
          if (r.url.queryParameters['action'] == 'create') {
            return http.Response(
              '{"group_id":"g","device_id":"a","sequence":0}',
              200,
            );
          }
          final body = jsonDecode(r.body) as Map;
          requests.add(body);
          if (requests.length == 1) throw StateError('offline');
          return http.Response(
            jsonEncode({
              'group_id': 'g',
              'sequence': body['sequence'],
              'state': {...body['state'], 'radio': []},
            }),
            200,
          );
        }),
      );
      final service = CloudSyncService(api: api, collections: collections);
      await service.setScope(preferences: false, enabled: false);
      await expectLater(
        service.connect(),
        throwsA(isA<CloudSyncApiException>()),
      );
      await expectLater(
        service.setScope(preferences: true, enabled: false),
        throwsA(isA<CloudSyncApiException>()),
      );
      await service.synchronize();
      expect(requests[0], requests[1]);
      expect((requests[0]['state'] as Map).keys, ['preferences']);
      expect((await service.metadata())['baseline'].keys, ['preferences']);
      expect(collections.value.keys, [
        'preferences',
      ]); // Adapter receives selected scope only.
      api.close();
    },
  );
}
