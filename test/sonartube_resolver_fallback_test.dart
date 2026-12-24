import 'dart:async';
import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sonarpad_mobile_starter/services/sonartube_service.dart';

Map<String, dynamic> response({bool original = false}) => {
  'playabilityStatus': {'status': 'OK'},
  'videoDetails': {'videoId': 'FRHIrtaCauI', 'title': 'Video'},
  'streamingData': {
    'hlsManifestUrl': 'https://example.org/master.m3u8',
    'adaptiveFormats': [
      for (final language in original ? ['en.10', 'it.4'] : ['it.4'])
        {'mimeType': 'audio/mp4', 'bitrate': 128000,
         'url': 'https://example.org/$language.m4a',
         'audioTrack': {'id': language,
           'displayName': language == 'it.4' ? 'Italian original' : 'English dubbed',
           'isAutoDubbed': language != 'it.4', 'audioIsDefault': language != 'it.4'}},
      {'mimeType': 'video/mp4', 'height': 480, 'url': 'https://example.org/video.mp4'},
    ],
  },
};

const master = r'''#EXTM3U
#EXT-X-MEDIA:TYPE=AUDIO,GROUP-ID="234",YT-EXT-AUDIO-CONTENT-ID="en.10",DEFAULT=YES,URI="en.m3u8"
#EXT-X-MEDIA:TYPE=AUDIO,GROUP-ID="234",YT-EXT-AUDIO-CONTENT-ID="it.4",DEFAULT=NO,URI="it.m3u8"
#EXT-X-STREAM-INF:BANDWIDTH=400000,RESOLUTION=640x480,CODECS="avc1.4D401E,mp4a.40.2",AUDIO="234"
video.m3u8
''';

void main() {
  test('tries all clients in order and uses IOS_PRODUCER HLS before PHP', () async {
    final calls = <String>[];
    final service = SonarTubeService(client: MockClient((req) async {
      if (req.method == 'GET') {
        expect(req.url.host, 'example.org');
        return http.Response(master, 200);
      }
      final body = jsonDecode(req.body) as Map;
      final client = body['context']['client'] as Map;
      final name = client['clientName'] as String;
      calls.add(name);
      expect(req.headers['X-YouTube-Client-Version'], client['clientVersion']);
      if (name == 'ANDROID') {
        expect(client['clientVersion'], '21.49.128');
        expect(client['androidSdkVersion'], 35);
      }
      expect(req.headers['X-YouTube-Client-Name'],
        {'VISIONOS':'101','ANDROID':'3','ANDROID_VR':'28','IOS_PRODUCER':'92'}[name]);
      if (name == 'IOS_PRODUCER') {
        expect(client['visitorData'], 'shared-session');
        expect(req.headers['X-Goog-Visitor-Id'], 'shared-session');
      }
      return http.Response(jsonEncode(name == 'IOS_PRODUCER' ? response(original: true)
        : {'playabilityStatus': {'status': 'UNPLAYABLE'},
           if (name == 'ANDROID_VR') 'responseContext': {'visitorData': 'shared-session'}}), 200);
    }));
    final media = await service.resolveUrl('FRHIrtaCauI', fallbackTitle: 'Video');
    expect(calls, ['VISIONOS', 'VISIONOS', 'ANDROID', 'ANDROID_VR', 'IOS_PRODUCER']);
    expect(media.audioUrl, 'https://example.org/it.m3u8');
    expect(media.videoUrl, 'https://example.org/video.m3u8');
    expect(media.selectedAudioTrackId, 'it.4');
    expect(media.audioTracks.firstWhere((t) => t.id == 'en.10').url, 'https://example.org/en.m3u8');
  });

  test('VISIONOS bootstraps its own visitor and short circuits later clients', () async {
    var calls = 0;
    final service = SonarTubeService(client: MockClient((req) async {
      if (req.method == 'GET') { return http.Response(master, 200); }
      final c = (jsonDecode(req.body) as Map)['context']['client'];
      expect(c['clientName'], 'VISIONOS');
      if (++calls == 1) { return http.Response(jsonEncode({
        'playabilityStatus': {'status': 'UNPLAYABLE'},
        'responseContext': {'visitorData': 'visitor'},
      }), 200); }
      expect(c['visitorData'], 'visitor');
      return http.Response(jsonEncode(response()), 200);
    }));
    final media = await service.resolveUrl('FRHIrtaCauI', fallbackTitle: 'Video');
    expect(calls, 2);
    expect(media.audioUrl, 'https://example.org/it.m3u8');
  });

  for (final failure in ['missing visitor', 'network', 'timeout', 'HTTP 503']) {
    test('VISIONOS retries once after $failure', () async {
      final calls = <String>[];
      final service = SonarTubeService(client: MockClient((req) async {
        if (req.method == 'GET') return http.Response(master, 200);
        final client = jsonDecode(req.body)['context']['client'] as Map;
        calls.add(client['clientName'] as String);
        if (calls.length == 1) {
          if (failure == 'network') throw http.ClientException('offline');
          if (failure == 'timeout') throw TimeoutException('timeout');
          if (failure == 'HTTP 503') return http.Response('', 503);
          return http.Response(jsonEncode({
            'playabilityStatus': {'status': 'LOGIN_REQUIRED'},
          }), 200);
        }
        return http.Response(jsonEncode(response()), 200);
      }));
      final media = await service.resolveUrl('FRHIrtaCauI', fallbackTitle: 'Video');
      expect(calls, ['VISIONOS', 'VISIONOS']);
      expect(media.audioUrl, 'https://example.org/it.m3u8');
    });
  }

  test('adaptive fallback keeps original audio when HLS cannot be loaded', () async {
    final service = SonarTubeService(client: MockClient((req) async =>
      req.method == 'GET' ? http.Response('', 403) : http.Response(jsonEncode(response(original: true)), 200)));
    final media = await service.resolveUrl('FRHIrtaCauI', fallbackTitle: 'Video');
    expect(media.audioUrl, 'https://example.org/it.4.m4a');
    expect(media.videoUrl, 'https://example.org/video.mp4');
    expect(media.selectedAudioTrackId, 'it.4');
  });
}
