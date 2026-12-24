import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:sonarpad_mobile_starter/services/sonartube_service.dart';
import 'package:sonarpad_mobile_starter/services/sonarmusic_service.dart';
import 'package:sonarpad_mobile_starter/utils/app_logger.dart';
import 'package:sonarpad_mobile_starter/utils/media_log_redaction.dart';
import 'package:sonarpad_mobile_starter/utils/media_resolution_diagnostics.dart';

class _Paths extends PathProviderPlatform {
  _Paths(this.directory);
  final Directory directory;
  @override
  Future<String?> getApplicationSupportPath() async => directory.path;
}

const _url =
    'https://rr1.googlevideo.com/videoplayback?itag=18&expire=2000000000'
    '&ip=192.0.2.9&rqh=1&mh=aa&mm=31&mn=node&ms=au&mv=m&mvi=1&mt=22&ei=identity'
    '&sig=private-signature&lsig=private-lsig&n=private-n';

Map<String, dynamic> _player(String url) => {
  'playabilityStatus': {'status': 'OK'},
  'videoDetails': {'title': 'Track'},
  'streamingData': {
    'formats': [
      {
        'itag': 18,
        'url': url,
        'mimeType': 'video/mp4',
        'width': 640,
        'height': 360,
        'audioQuality': 'AUDIO_QUALITY_LOW',
        'bitrate': 12345,
      },
    ],
  },
};

Future<List<Map<String, dynamic>>> _records() async =>
    (await AppLogger.readLogs())
        .split('\n')
        .where((line) => line.contains('MEDIA_DIAG '))
        .map(
          (line) =>
              jsonDecode(line.substring(line.indexOf('MEDIA_DIAG ') + 11))
                  as Map<String, dynamic>,
        )
        .toList();

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;
  late PathProviderPlatform original;
  setUp(() async {
    directory = await Directory.systemTemp.createTemp('sonarpad-media-diag-');
    original = PathProviderPlatform.instance;
    PathProviderPlatform.instance = _Paths(directory);
  });
  tearDown(() async {
    await AppLogger.readLogs();
    PathProviderPlatform.instance = original;
    await directory.delete(recursive: true);
  });

  test(
    'VISIONOS resolves first and logging does not alter the selected URL',
    () async {
      final profiles = <String>[];
      final service = SonarTubeService(
        client: MockClient((req) async {
          profiles.add(
            (jsonDecode(req.body)['context']['client']['clientName']) as String,
          );
          expect(req.headers['X-YouTube-Client-Name'], '101');
          return http.Response(jsonEncode(_player(_url)), 200);
        }),
      );
      final media = await service.resolveUrl(
        'abcdefghijk',
        fallbackTitle: 'Track',
      );
      expect(profiles, ['VISIONOS']);
      expect(media.audioUrl, _url);
      final records = await _records();
      final id = media.resolutionDiagnostic!.attempt.id;
      expect(records.every((r) => r['resolve_attempt_id'] == id), isTrue);
      final issued = records.singleWhere((r) => r['event'] == 'url_issuance');
      expect(issued['format']['itag'], 18);
      expect(issued['url']['rqh'], '1');
      final log = await AppLogger.readLogs();
      for (final secret in [
        'private-signature',
        'private-lsig',
        'private-n',
        '192.0.2.9',
      ]) {
        expect(log, isNot(contains(secret)));
      }
    },
  );

  for (final scenario in [
    'retry_success',
    'still_no_url',
    'antibot',
    'http_error',
  ]) {
    test(
      'SonarMusic client fallback is bounded and selective: $scenario',
      () async {
        final requests = <String>[];
        final client = MockClient((req) async {
          if (req.method == 'GET') {
            requests.add('PHP');
            expect(req.url.path, '/api/youtube_music_resolve.php');
            return http.Response(jsonEncode({'ok': true, 'stream': _url}), 200);
          }
          final profile =
              jsonDecode(req.body)['context']['client']['clientName'] as String;
          requests.add(profile);
          if (profile == 'VISIONOS' || scenario == 'antibot') {
            return http.Response(
              jsonEncode({
                'playabilityStatus': {
                  'status': 'LOGIN_REQUIRED',
                  'reason': 'Sign in to confirm you are not a bot',
                },
              }),
              200,
            );
          }
          if (scenario == 'http_error') {
            return http.Response('unavailable', 503);
          }
          if (scenario == 'retry_success' && profile == 'IOS_PRODUCER') {
            return http.Response(jsonEncode(_player(_url)), 200);
          }
          return http.Response(
            jsonEncode({
              'playabilityStatus': {'status': 'OK'},
              'streamingData': {
                'adaptiveFormats': [
                  {'itag': 140},
                ],
              },
            }),
            200,
          );
        });
        final endpoint = Uri.parse(
          'https://example.test/api/youtube_music_resolve.php',
        );
        final service = SonarMusicService(
          client: client,
          endpoint: endpoint,
          tubeService: SonarTubeService(client: client, endpoint: endpoint),
        );
        final media = await service.resolveForPlayback(
          const SonarMusicItem(
            kind: 'song',
            id: 'ay20merCTtQ',
            videoId: 'ay20merCTtQ',
            title: 'Treetop Flyer (Demo)',
          ),
        );
        expect(requests, switch (scenario) {
          'retry_success' => ['VISIONOS', 'VISIONOS', 'ANDROID', 'ANDROID_VR', 'IOS_PRODUCER'],
          _ => ['VISIONOS', 'VISIONOS', 'ANDROID', 'ANDROID_VR', 'IOS_PRODUCER', 'PHP'],
        });
        expect(media.audioUrl, _url);
        final records = await _records();
        final attempts = records
            .where(
              (r) =>
                  r['event'] == 'resolver_start' &&
                  const ['direct_android', 'direct_android_vr', 'direct_ios_producer'].contains(r['resolution_source']),
            )
            .toList();
        expect(
          attempts.length,
          3,
        );
        expect(
          attempts.map((r) => r['resolve_attempt_id']).toSet(),
          hasLength(attempts.length),
        );
        if (scenario == 'retry_success') {
          expect(
            media.resolutionDiagnostic!.attempt.id,
            attempts.last['resolve_attempt_id'],
          );
        }
      },
    );
  }

  test(
    'cipher-only VISIONOS falls back to ANDROID and records the distinction',
    () async {
      final profiles = <String>[];
      final service = SonarTubeService(
        client: MockClient((req) async {
          final profile =
              jsonDecode(req.body)['context']['client']['clientName'] as String;
          profiles.add(profile);
          return http.Response(
            jsonEncode(
              profile == 'VISIONOS'
                  ? {
                      'playabilityStatus': {'status': 'OK'},
                      'streamingData': {
                        'formats': [
                          {'itag': 18, 'signatureCipher': 'private-cipher'},
                        ],
                      },
                    }
                  : _player(_url),
            ),
            200,
          );
        }),
      );
      final media = await service.resolveUrl(
        'abcdefghijk',
        fallbackTitle: 'Track',
      );
      expect(profiles, ['VISIONOS', 'VISIONOS', 'ANDROID']);
      expect(media.audioUrl, _url);
      final records = await _records();
      final attempts = records.where((r) =>
          r['event'] == 'player_attempt' && r['profile'] == 'VISIONOS');
      expect(attempts.map((r) => r['attempt']), [1, 2]);
      final ciphers = records.where((r) => r['format_shape'] == 'all_cipher');
      expect(ciphers, hasLength(2));
      for (final cipher in ciphers) {
        expect(cipher['formats_with_url'], 0);
        expect(cipher['formats_with_cipher'], 1);
        expect(cipher['resolve_attempt_id'],
            isNot(media.resolutionDiagnostic!.attempt.id));
      }
      expect(await AppLogger.readLogs(), isNot(contains('private-cipher')));
    },
  );

  test(
    'recovery diff joins the failed item to HLS without claiming a 403 cause',
    () async {
      final service = SonarTubeService(
        enableDirectNavigation: false,
        client: MockClient(
          (req) async => http.Response(
            jsonEncode({
              'ok': true,
              'stream': req.url.queryParameters['prefer'] == 'hls'
                  ? 'https://manifest.googlevideo.com/api/manifest/hls_variant/expire/2000000300/ip/192.0.2.10/signature/private-path/index.m3u8'
                  : _url,
            }),
            200,
          ),
        ),
      );
      final rejected = await service.resolveUrl(
        'abcdefghijk',
        fallbackTitle: 'Track',
      );
      final origin = rejected.resolutionDiagnostic!;
      origin.delivery(
        'failure',
        phase: 'mode_transition_audio',
        url: _url,
        error: PlatformException(code: 'VideoError', message: 'HTTP 403'),
      );
      final replacement = await origin.attempt.follow(
        () => service.recoverPlayback(
          const SonarTubeItem(
            kind: SonarTubeItemKind.video,
            id: 'abcdefghijk',
            title: 'Track',
            url: 'abcdefghijk',
          ),
        ),
      );
      origin.compare(
        replacement.resolutionDiagnostic!,
        rejectedUrl: _url,
        replacementUrl: replacement.audioUrl,
      );
      final records = await _records();
      final diff = records.singleWhere((r) => r['event'] == 'delivery_diff');
      expect(diff['rejected_attempt_id'], origin.attempt.id);
      expect(
        diff['replacement_attempt_id'],
        replacement.resolutionDiagnostic!.attempt.id,
      );
      expect(diff['parent_attempt_id'], origin.attempt.id);
      expect(diff['same_stream_fingerprint'], isFalse);
      expect(diff['replacement_protocol'], 'hls');
      expect(diff['expire_delta_seconds'], 300);
      expect(diff['verdict'], 'cause_not_determined');
      final delivery = records.singleWhere((r) => r['event'] == 'delivery');
      expect(delivery['phase'], 'mode_transition_audio');
      expect(delivery['platform_error']['code'], 'VideoError');
      expect(delivery['actual_headers'], 'not_observed');
      final log = await AppLogger.readLogs();
      expect(log, isNot(contains('192.0.2.10')));
      expect(log, isNot(contains('private-path')));
    },
  );

  test(
    'existing logs redact query and HLS path secrets, preserving other logs',
    () async {
      await AppLogger.log('audio url=$_url');
      await AppLogger.log(
        'error https://manifest.googlevideo.com/api/manifest/hls_playlist/ip/192.0.2.9/signature/private-path/index.m3u8',
      );
      await AppLogger.log('ordinary diagnostic');
      final log = await AppLogger.readLogs();
      expect(log, contains('ordinary diagnostic'));
      expect(log, contains('rr1.googlevideo.com/videoplayback'));
      for (final secret in [
        'private-signature',
        'private-lsig',
        '192.0.2.9',
        'private-path',
      ]) {
        expect(log, isNot(contains(secret)));
      }
      final resigned = _url
          .replaceAll('2000000000', '2000000300')
          .replaceAll('private-signature', 'replacement');
      expect(
        mediaUrlDiagnostic(resigned)['stream_fingerprint'],
        mediaUrlDiagnostic(_url)['stream_fingerprint'],
      );
      expect(
        mediaUrlDiagnostic(resigned)['url_hash'],
        isNot(mediaUrlDiagnostic(_url)['url_hash']),
      );
    },
  );

  test(
    'malformed diagnostic fields preserve the original resolver exception',
    () async {
      final failure = StateError('original');
      await expectLater(
        MediaResolveAttempt('direct', 'abcdefghijk').run(() async {
          MediaResolveAttempt.current!.response({
            'playabilityStatus': {
              'status': 'LOGIN_REQUIRED',
              'reason': 'Sign in to confirm you are not a bot',
            },
          });
          MediaResolveAttempt.current!.response({
            'playabilityStatus': {'status': 'OK'},
            'streamingData': {},
          });
          MediaResolveAttempt.current!.response({'streamingData': 'malformed'});
          throw failure;
        }),
        throwsA(same(failure)),
      );
      final records = await _records();
      expect(records.last['outcome'], 'failure');
      expect(
        records.map((r) => r['format_shape']),
        containsAll(['no_streaming_data', 'no_formats']),
      );
    },
  );
}
