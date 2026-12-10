import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonarpad_mobile_starter/services/sonarmusic_service.dart';
import 'package:sonarpad_mobile_starter/services/sonarmusic_library_service.dart';

void main() {
  group('SonarMusic playback recovery', () {
    const song = SonarMusicItem(
      kind: 'song', id: 'K9FxNsUHDAc', videoId: 'K9FxNsUHDAc', title: 'Cader Idris',
    );
    final endpoint = Uri.parse('https://example.test/api/youtube_music_resolve.php');

    test('uses the audio track from another format when HLS is unavailable', () async {
      final formats = <String?>[];
      final videos = <String?>[];
      final service = SonarMusicService(endpoint: endpoint, client: MockClient((req) async {
        if (req.method == 'POST') return http.Response('{}', 503);
        final query = req.url.queryParameters;
        formats.add(query['prefer']);
        videos.add(query['url']);
        if (query['prefer'] == 'hls') {
          return http.Response('{"ok":false,"error":"no_streaming_data"}', 502);
        }
        return http.Response(jsonEncode({
          'ok': true, 'stream': 'https://example.test/video',
          'stream_video': 'https://example.test/video', 'stream_audio': 'https://example.test/audio',
        }), 200);
      }));
      final media = await service.recoverPlayback(song);
      expect(formats, ['hls', 'auto']);
      expect(videos, List.filled(2, 'https://www.youtube.com/watch?v=${song.videoId}'));
      expect(media.audioUrl, 'https://example.test/audio');
    });

    test('an explicit verification request does not trigger a format fallback', () async {
      final requests = <http.Request>[];
      final service = SonarMusicService(endpoint: endpoint, client: MockClient((req) async {
        requests.add(req);
        return http.Response(jsonEncode({
          'ok': false, 'error': 'not_playable', 'detail': 'Sign in to confirm you are not a bot',
        }), 200);
      }));
      await expectLater(service.recoverPlayback(song), throwsA(
        isA<Exception>().having((e) => e.toString(), 'reason', contains('Sign in to confirm')),
      ));
      expect(requests.single.url.queryParameters['prefer'], 'hls');
    });
  });

  test('Fivelandia album returns its twelve tracks, not recommended albums', () async {
    final fixture = File('test/fixtures/sonarmusic/fivelandia_11.json').readAsStringSync();
    final service = SonarMusicService(client: MockClient((request) async {
      if (request.method != 'POST') throw StateError('Unexpected PHP fallback');
      return http.Response(fixture, 200, headers: {'content-type': 'application/json; charset=utf-8'});
    }));
    final result = await service.browse('MPREb_X6w2nwaDyy9');
    expect(result.title, 'Fivelandia 11');
    expect(result.items.length, 12);
    expect(result.items.every((item) => item.playable), isTrue);
    expect(result.items.first.title, 'Tazmania');
    expect(result.nextToken, isNull);
  });

  for (final id in ['MPREalbum', 'VLplaylist']) {
    test('$id keeps track pagination separate from recommendations', () async {
      var calls = 0;
      Map<String, Object> row(String title) => {'musicResponsiveListItemRenderer': {
        'flexColumns': [{'musicResponsiveListItemFlexColumnRenderer': {'text': {'simpleText': title}}}],
        'playlistItemData': {'videoId': title},
      }};
      final service = SonarMusicService(client: MockClient((request) async {
        final body = jsonDecode(request.body) as Map;
        final continued = body['continuation'] == 'tracks-next';
        calls++;
        return http.Response(jsonEncode(continued ? {
          'onResponseReceivedActions': [{'appendContinuationItemsAction': {
            'continuationItems': [row('second')],
          }}],
        } : {
          'contents': [
            {'musicCarouselShelfRenderer': {
              'contents': [row('unrelated')],
              'continuations': [{'nextContinuationData': {'continuation': 'wrong-next'}}],
            }},
            {'musicShelfRenderer': {
              'contents': [row('first'), {'continuationItemRenderer': {
                'continuationEndpoint': {'continuationCommand': {'token': 'tracks-next'}},
              }}],
            }},
          ],
        }), 200);
      }));
      final first = await service.browse(id);
      expect(first.items.map((i) => i.title), ['first']);
      expect(first.nextToken, 'tracks-next');
      final second = await service.browse(id, token: first.nextToken, page: 2);
      expect(second.items.map((i) => i.title), ['second']);
      expect(second.nextToken, isNull);
      expect(calls, 2);
    });
  }

  test('empty server album never substitutes recommendation sections', () async {
    final service = SonarMusicService(directCatalog: false,
      client: MockClient((_) async => http.Response(jsonEncode({
        'ok': true, 'items': [], 'sections': [{'items': [
          {'kind': 'album', 'id': 'MPREwrong', 'title': 'Wrong album'},
        ]}],
      }), 200)));
    expect((await service.browse('MPREempty')).items, isEmpty);
  });

  for (final locale in ['tr', 'tr-TR', 'tr_TR']) {
    test('Turkish music locale $locale reaches direct and fallback requests', () async {
      final requests = <http.Request>[];
      final service = SonarMusicService(
        endpoint: Uri.parse('https://example.test/api/youtube_music_resolve.php'),
        client: MockClient((request) async {
          requests.add(request);
          if (request.method == 'POST') {
            return http.Response('Unavailable', 503);
          }
          expect(request.url.queryParameters['hl'], 'tr');
          expect(request.url.queryParameters['gl'], 'TR');
          return http.Response(
            jsonEncode({'ok': true, 'items': [
              {'kind': 'song', 'id': 'abc12345678', 'video_id': 'abc12345678',
                'title': 'Özgün başlık', 'artist': 'Sanatçı'},
            ]}),
            200,
            headers: {'content-type': 'application/json; charset=utf-8'},
          );
        }),
      );
      service.setLocaleName(locale);
      final page = await service.search('İstanbul', type: 'song');
      expect(page.items.single.title, 'Özgün başlık');
      expect(page.items.single.artist, 'Sanatçı');
      expect(requests.map((request) => request.method), ['POST', 'GET']);
      // Check after search(): its direct-request catch must not swallow a
      // failed test assertion before the successful PHP fallback.
      final body = jsonDecode(requests.first.body) as Map<String, dynamic>;
      final directClient = (body['context'] as Map)['client'] as Map;
      expect(directClient['hl'], 'tr');
      expect(directClient['gl'], 'TR');
    });
  }

  test('direct search preserves artist, song and pagination', () async {
    final service = SonarMusicService(client: MockClient((request) async {
      expect(request.url.host, 'music.youtube.com');
      expect(request.method, 'POST');
      final body = jsonDecode(request.body) as Map<String, dynamic>;
      expect(body['query'], 'elisa');
      return http.Response(jsonEncode({
        'contents': [
          {'musicResponsiveListItemRenderer': {
            'flexColumns': [
              {'musicResponsiveListItemFlexColumnRenderer': {'text': {'runs': [{'text': 'Luce'}]}}},
              {'musicResponsiveListItemFlexColumnRenderer': {'text': {'runs': [
                {'text': 'Elisa', 'navigationEndpoint': {'browseEndpoint': {'browseId': 'UCexample123'}}}
              ]}}},
            ],
            'navigationEndpoint': {'watchEndpoint': {'videoId': 'abc12345678'}},
          }},
          {'musicTwoRowItemRenderer': {
            'title': {'runs': [{'text': 'Elisa'}]},
            'navigationEndpoint': {'browseEndpoint': {'browseId': 'UCexample123'}}
          }},
          {'musicShelfRenderer': {'continuations': [
            {'nextContinuationData': {'continuation': 'music-next'}}
          ]}},
        ]
      }), 200);
    }), endpoint: Uri.parse('https://example.test/api/youtube_music_resolve.php'));
    final page = await service.search('elisa', type: 'song');
    expect(page.items.length, 2);
    expect(page.items.first.videoId, 'abc12345678');
    expect(page.items.first.artistId, 'UCexample123');
    expect(page.items.last.kind, 'artist');
    expect(page.nextToken, 'music-next');
  });

  test('music PHP is fallback for failed direct catalog', () async {
    final service = SonarMusicService(clientToken: 'test-token',
      endpoint: Uri.parse('https://example.test/api/youtube_music_resolve.php'),
      client: MockClient((request) async {
        if (request.method == 'POST') return http.Response('unavailable', 503);
        expect(request.url.path, '/api/youtube_music_resolve.php');
        expect(request.url.queryParameters['type'], 'album');
        expect(request.headers.entries.any((header) =>
          header.key.toLowerCase() == 'x-sonarpad-route-token' &&
          header.value == 'test-token'), isTrue);
        return http.Response(jsonEncode({'ok': true, 'items': [
          {'kind': 'album', 'id': 'MPREalbum123', 'browse_id': 'MPREalbum123', 'title': 'Album test'}
        ], 'next_token': 't2'}), 200);
      }));
    final page = await service.search('prova', type: 'album');
    expect(page.items.single.title, 'Album test');
    expect(page.nextToken, 't2');
  });

  test('favorites and recently played remain independent from SonarTube', () async {
    SharedPreferences.setMockInitialValues({});
    final library = SonarMusicLibraryService();
    const music = SonarMusicItem(kind: 'song', id: 'abc12345678',
      videoId: 'abc12345678', title: 'Un brano');
    expect(await library.toggle(music), true);
    expect((await library.favorites()).single.title, 'Un brano');
    await library.remember(music);
    await library.remember(music);
    expect((await library.recent()).length, 1);
    await library.clearHistory();
    expect(await library.recent(), isEmpty);
    expect((await library.favorites()).length, 1);
  });

  test('album and playlist links open collection rather than player', () async {
    final service = SonarMusicService(directCatalog: false);
    final album = await service.openUrl('https://music.youtube.com/browse/MPREabc123');
    expect(album.browsable, isTrue);
    expect(album.playable, isFalse);
    final playlist = await service.openUrl('https://music.youtube.com/playlist?list=PLabc123');
    expect(playlist.browseId, 'VLPLabc123');
    final song = await service.openUrl('https://music.youtube.com/watch?v=abc12345678');
    expect(song.playable, isTrue);
  });
}
