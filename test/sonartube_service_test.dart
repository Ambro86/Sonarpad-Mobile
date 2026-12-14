import 'dart:convert';

import 'package:sonarpad_mobile_starter/l10n/app_localizations_lookup.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sonarpad_mobile_starter/services/sonartube_service.dart';

void main() {
  test('Cinema reports a Polish country restriction without retrying the backend', () async {
    final service = SonarTubeService(client: MockClient((req) async {
      expect(req.url.host,'www.youtube.com');
      return http.Response(jsonEncode({'playabilityStatus': {
        'status': 'UNPLAYABLE', 'reason': 'Film niedostępny',
        'errorScreen': {'playerErrorMessageRenderer': {'subreason': {'runs': [
          {'text': 'Ten zwiastun nie jest dostępny w Twoim kraju.'}
        ]}}}
      }}),200,headers:{'content-type':'application/json; charset=utf-8'});
    }))..setLocaleName('pl');
    await expectLater(service.resolveUrl('https://youtu.be/IEx8D1Wb__U',fallbackTitle:'Film'),
      throwsA(isA<SonarTubePlaybackUnavailable>().having((e)=>e.message,'reason','Ten zwiastun nie jest dostępny w Twoim kraju.')));
  });

  test('Cinema retries ordinary separate streams if the trailer has no HLS version', () async {
    final attempts = <String?>[];
    final service = SonarTubeService(enableDirectNavigation:false,client:MockClient((request) async {
      final prefer = request.url.queryParameters['prefer'];
      attempts.add(prefer);
      return http.Response(jsonEncode(prefer == 'hls' ? {'ok':false,'error':'no_streaming_data'} :
        {'ok':true,'stream':'https://example.test/video','stream_video':'https://example.test/video',
          'stream_audio':'https://example.test/audio'}),prefer == 'hls' ? 502 : 200);
    }));
    final media = await service.recoverPlaybackWithFormatFallback(const SonarTubeItem(kind:SonarTubeItemKind.video,
        id:'kR2r-A9H3Kg',title:'Trailer',url:'https://youtu.be/kR2r-A9H3Kg'));
    expect(attempts,['hls','auto']);
    expect(media.videoUrl,'https://example.test/video');
    expect(media.audioUrl,'https://example.test/audio');
  });

  test('Cinema distinguishes no formats from an explicit country block on the server', () async {
    for (final region in [true,false]) {
      final service = SonarTubeService(enableDirectNavigation:false,client:MockClient((_) async => http.Response(jsonEncode(
        region ? {'ok':false,'error':'not_playable','playability':'UNPLAYABLE','detail':'The uploader has not made this video available in your country'} :
        {'ok':false,'error':'no_streaming_data'}),502)))..setLocaleName('pl');
      final l10n = lookupSupportedAppLocalizations('pl');
      await expectLater(service.resolveUrl('https://youtu.be/IEx8D1Wb__U',fallbackTitle:'Film'),
        throwsA(isA<SonarTubePlaybackUnavailable>().having((e)=>e.message,'reason',region?l10n.cinemaTrailerRegion:l10n.cinemaNoPlayableFormat)));
    }
  });

  for (final (locale, schedule, expected) in [
    ('it', 'Première tra 13 ore', 'Première tra 13 ore. Il video attualmente non è disponibile.'),
    ('it', 'Première tra 1 ora', 'Première tra 1 ora. Il video attualmente non è disponibile.'),
    ('en', 'Premieres in 2 minutes', 'Premieres in 2 minutes. This video is currently unavailable.'),
  ]) {
    test('scheduled video: $schedule', () async {
      final requests = <Uri>[];
      final service = SonarTubeService(client: MockClient((req) async {
        requests.add(req.url);
        expect(jsonDecode(req.body)['context']['client']['hl'], locale);
        return http.Response(jsonEncode({
          'playabilityStatus': {'status': 'LIVE_STREAM_OFFLINE', 'reason': schedule},
        }), 200, headers: {'content-type': 'application/json; charset=utf-8'});
      }))..setLocaleName(locale);
      final strings = lookupSupportedAppLocalizations(locale);
      await expectLater(
        service.resolveUrl('https://youtu.be/kSfWXac1DdU', fallbackTitle: 'Video'),
        throwsA(isA<SonarTubeScheduledVideo>().having(
          (e) => strings.sonarTubeScheduledVideoUnavailable(e.schedule),
          'localized message', expected,
        )),
      );
      expect(requests.map((u) => u.host), ['www.youtube.com']);
    });
  }

  group('direct YouTube transcripts', () {
    const video = SonarTubeItem(
      kind: SonarTubeItemKind.video, id: 'abcdefghijk', title: 'Video', url: '',
    );
    Map<String, dynamic> track(String code, {bool auto = false}) => {
      'languageCode': code, 'name': {'simpleText': code.toUpperCase()},
      if (auto) 'kind': 'asr',
      'baseUrl': 'https://www.youtube.com/api/timedtext?lang=$code&auto=$auto',
    };
    http.Response player(List<Map<String, dynamic>> tracks) => http.Response(jsonEncode({
      'playabilityStatus': {'status': 'OK'},
      'captions': {'playerCaptionsTracklistRenderer': {'captionTracks': tracks}},
    }), 200);
    http.Response captions() => http.Response(jsonEncode({
      'events': [
        {'segs': [{'utf8': 'Una'}, {'utf8': ' frase.'}]},
        {'segs': [{'utf8': '\n'}]},
        {'segs': [{'utf8': 'È così.'}]},
      ],
    }), 200, headers: {'content-type': 'application/json; charset=utf-8'});

    test('selects manual subtitles and reuses the language lookup', () async {
      final calls = <String>[];
      final service = SonarTubeService(client: MockClient((request) async {
        if (request.method == 'POST') {
          calls.add(jsonDecode(request.body)['context']['client']['clientName'] as String);
          return player([track('en'), track('it', auto: true), track('it')]);
        }
        calls.add(request.url.query);
        return captions();
      }));
      final languages = await service.transcriptLanguages(video, preferredLanguage: 'it');
      expect(languages.map((l) => l.code), ['it', 'en']);
      expect(languages.first.autoGenerated, isFalse);
      final result = await service.transcribe(video, languageCode: 'it');
      expect(result.language, 'it');
      expect(result.text, 'Una frase. È così.');
      expect(result.paragraphs, [result.text]);
      expect(calls, ['VISIONOS', 'lang=it&auto=false&fmt=json3']);
    });

    test('continues through profiles on missing or empty caption tracks', () async {
      final calls = <String>[];
      final service = SonarTubeService(client: MockClient((request) async {
        if (request.method == 'POST') {
          final profile = jsonDecode(request.body)['context']['client']['clientName'] as String;
          calls.add(profile);
          if (profile == 'VISIONOS') return player([]);
          if (profile == 'ANDROID') return player([track('en')]);
          return player([track('it', auto: true)]);
        }
        calls.add(request.url.queryParameters['lang']!);
        if (calls.length == 4) return http.Response('', 200);
        return captions();
      }));
      final result = await service.transcribe(video, languageCode: 'it');
      expect(calls, ['VISIONOS', 'ANDROID', 'ANDROID_VR', 'it', 'IOS_PRODUCER', 'it']);
      expect(result.autoGenerated, isTrue);
    });

    test('a playable video without subtitles stays unavailable if PHP fails', () async {
      var players = 0;
      final service = SonarTubeService(client: MockClient((request) async {
        if (request.method == 'POST') {
          players++;
          return player([]);
        }
        return http.Response('unavailable', 503);
      }));
      expect(await service.transcriptLanguages(video, preferredLanguage: 'it'), isEmpty);
      await expectLater(service.transcribe(video), throwsA(isA<SonarTubeTranscriptUnavailableException>()));
      expect(players, 4);
    });

    test('the PHP transcript panel still works after a failed language list', () async {
      final service = SonarTubeService(client: MockClient((request) async {
        if (request.method == 'POST') return player([]);
        if (request.url.queryParameters['list_langs'] == '1') return http.Response('', 502);
        return http.Response(jsonEncode({'ok': true, 'transcript': 'Testo dal pannello.'}), 200);
      }));
      expect(await service.transcriptLanguages(video, preferredLanguage: 'it'), isEmpty);
      expect((await service.transcribe(video)).text, 'Testo dal pannello.');
    });

    test('a timedtext rate limit goes straight to the transcript panel', () async {
      final calls = <String>[];
      final service = SonarTubeService(client: MockClient((request) async {
        calls.add(request.url.path);
        if (request.method == 'POST') return player([track('it'), track('it', auto: true)]);
        if (request.url.host == 'www.youtube.com') return http.Response('', 429);
        return http.Response(jsonEncode({'ok': true, 'transcript': 'Pannello.'}), 200);
      }));
      expect((await service.transcribe(video)).text, 'Pannello.');
      expect(calls, ['/youtubei/v1/player', '/api/timedtext', '/api/youtube_resolve.php']);
    });

    test('PHP can report unavailable captions in an HTTP error', () async {
      final service = SonarTubeService(
        enableDirectNavigation: false,
        client: MockClient((_) async => http.Response(jsonEncode({
          'ok': false, 'error': 'no_captions',
        }), 502)),
      );
      await expectLater(service.transcribe(video), throwsA(isA<SonarTubeTranscriptUnavailableException>()));
    });

    test('a network failure is not reported as missing captions', () async {
      final service = SonarTubeService(client: MockClient((_) async => http.Response('', 503)));
      await expectLater(service.transcribe(video), throwsA(isNot(isA<SonarTubeTranscriptUnavailableException>())));
    });
  });

  test('transcript languages prioritize interface variants without fetching text', () async {
    var calls = 0;
    final service = SonarTubeService(enableDirectNavigation: false, client: MockClient((request) async {
      calls++;
      expect(request.url.queryParameters['list_langs'], '1');
      expect(request.url.queryParameters['transcribe'], '1');
      return http.Response(jsonEncode({'ok': true, 'languages': [
        {'lang': 'en', 'name': 'English', 'auto': false},
        {'lang': 'tr-TR', 'name': 'Turkish', 'auto': true},
        {'lang': 'de', 'name': 'Deutsch', 'auto': false},
        {'lang': 'tr', 'name': 'Türkçe', 'auto': false},
        {'lang': 'tr', 'name': 'Duplicate automatic track', 'auto': true},
        {'lang': '', 'name': 'Invalid'},
      ]}), 200, headers: {'content-type': 'application/json; charset=utf-8'});
    }));
    const video = SonarTubeItem(kind: SonarTubeItemKind.video, id: 'abcdefghijk', title: 'Video', url: '');
    final turkish = await service.transcriptLanguages(video, preferredLanguage: 'tr');
    expect(turkish.map((l) => l.code), ['tr', 'tr-TR', 'en', 'de']);
    expect(turkish.first.name, 'Türkçe');
    expect(turkish.first.autoGenerated, false);
    expect(turkish[1].autoGenerated, true);
    final regional = await service.transcriptLanguages(video, preferredLanguage: 'TR_tr');
    expect(regional.map((l) => l.code), ['tr-TR', 'tr', 'en', 'de']);
    final absent = await service.transcriptLanguages(video, preferredLanguage: 'it');
    expect(absent.map((l) => l.code), ['en', 'tr-TR', 'de', 'tr']);
    expect(calls, 3);
  });

  test(
    'search uses direct InnerTube and preserves mixed result behavior',
    () async {
      var innerTubeRequests = 0;
      final service = SonarTubeService(
        endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
        clientToken: 'test-route-client-token',
        client: MockClient((request) async {
          expect(request.url.host, 'www.youtube.com');
          expect(request.method, 'POST');
          expect(request.url.path, '/youtubei/v1/search');
          innerTubeRequests++;
          final body = Map<String, dynamic>.from(
            jsonDecode(request.body) as Map,
          );
          final params = body['params']?.toString();

          if (params == 'EgIQAQ==') {
            return http.Response(
              jsonEncode({
                'contents': {
                  'itemSectionRenderer': {
                    'contents': [
                      {
                        'videoRenderer': {
                          'videoId': 'exactvid001',
                          'title': {
                            'runs': [
                              {'text': 'Elisa risultato esatto'},
                            ],
                          },
                          'shortBylineText': {
                            'runs': [
                              {
                                'text': 'Elisa',
                                'navigationEndpoint': {
                                  'browseEndpoint': {
                                    'browseId':
                                        'UCabcdefghijklmnopqrstuv',
                                  },
                                },
                              },
                            ],
                          },
                          'lengthText': {'simpleText': '4:12'},
                          'viewCountText': {'simpleText': '100 visualizzazioni'},
                        },
                      },
                    ],
                  },
                },
              }),
              200,
            );
          }
          if (params == 'EgIQAg==') {
            return http.Response(
              jsonEncode({
                'contents': {
                  'channelRenderer': {
                    'channelId': 'UCabcdefghijklmnopqrstuv',
                    'title': {'simpleText': 'Elisa'},
                    'thumbnail': {
                      'thumbnails': [
                        {'url': 'https://img.test/elisa.jpg'},
                      ],
                    },
                  },
                },
              }),
              200,
            );
          }
          if (params == 'EgIQAw==') {
            return http.Response(
              jsonEncode({
                'contents': {
                  'playlistRenderer': {
                    'playlistId': 'PLelisa123',
                    'title': {'simpleText': 'Elisa playlist'},
                  },
                },
              }),
              200,
            );
          }

          expect(body['query'], 'elisa');
          return http.Response(
            jsonEncode({
              'estimatedResults': '1000',
              'contents': {
                'sectionListRenderer': {
                  'contents': [
                    {
                      'itemSectionRenderer': {
                        'contents': [
                          {
                            'videoRenderer': {
                              'videoId': 'general0001',
                              'title': {
                                'runs': [
                                  {'text': 'Elisa video generale'},
                                ],
                              },
                              'viewCountText': {'simpleText': '200 visualizzazioni'},
                              'shortBylineText': {
                                'runs': [
                                  {
                                    'text': 'Elisa',
                                    'navigationEndpoint': {
                                      'browseEndpoint': {
                                        'browseId':
                                            'UCabcdefghijklmnopqrstuv',
                                      },
                                    },
                                  },
                                ],
                              },
                            },
                          },
                        ],
                      },
                    },
                    {
                      'continuationItemRenderer': {
                        'continuationEndpoint': {
                          'continuationCommand': {'token': 'next-page'},
                        },
                      },
                    },
                  ],
                },
              },
            }),
            200,
          );
        }),
      );

      final page = await service.search('elisa');

      expect(innerTubeRequests, 4);
      expect(page.items.map((item) => item.title), [
        'Elisa risultato esatto',
        'Elisa video generale',
        'Elisa',
        'Elisa playlist',
      ]);
      expect(page.items.map((item) => item.kind), [
        SonarTubeItemKind.video,
        SonarTubeItemKind.video,
        SonarTubeItemKind.channel,
        SonarTubeItemKind.playlist,
      ]);
      expect(page.items.first.channelId, 'UCabcdefghijklmnopqrstuv');
      expect(page.nextToken, 'next-page');
      expect(page.hasMore, isTrue);
    },
  );

  test('search falls back to the resolver after direct InnerTube fails', () async {
    var directAttempts = 0;
    var fallbackRequests = 0;
    final service = SonarTubeService(
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      clientToken: 'test-route-client-token',
      client: MockClient((request) async {
        if (request.url.host == 'www.youtube.com') {
          directAttempts++;
          return http.Response('temporary InnerTube failure', 503);
        }
        fallbackRequests++;
        expect(
          request.headers['X-Sonarpad-Route-Token'],
          'test-route-client-token',
        );
        expect(request.url.queryParameters['q'], 'retry');
        expect(request.url.queryParameters['type'], 'all');
        return http.Response(
          jsonEncode({
            'ok': true,
            'page': 1,
            'items': [
              {
                'kind': 'video',
                'id': 'abcdefghijk',
                'title': 'Risultato dal fallback',
                'url': 'https://www.youtube.com/watch?v=abcdefghijk',
                'views': '10 visualizzazioni',
              },
            ],
          }),
          200,
        );
      }),
    );

    final page = await service.search('retry');

    expect(directAttempts, 2);
    expect(fallbackRequests, 1);
    expect(page.items.single.title, 'Risultato dal fallback');
  });

  test('search continuation uses the direct token without supplemental queries', () async {
    var requests = 0;
    late Map<String, dynamic> requestedBody;
    final service = SonarTubeService(
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      client: MockClient((request) async {
        requests++;
        expect(request.url.host, 'www.youtube.com');
        expect(request.url.path, '/youtubei/v1/search');
        requestedBody = Map<String, dynamic>.from(
          jsonDecode(request.body) as Map,
        );
        return http.Response(
          jsonEncode({
            'contents': {
              'videoRenderer': {
                'videoId': 'nextvideo01',
                'title': {'simpleText': 'Elisa pagina due'},
                'viewCountText': {'simpleText': '300 visualizzazioni'},
              },
            },
            'continuationItemRenderer': {
              'continuationEndpoint': {
                'continuationCommand': {'token': 'next-page-3'},
              },
            },
          }),
          200,
        );
      }),
    );

    final page = await service.search(
      'elisa',
      token: 'next-page-2',
      page: 2,
    );

    expect(requests, 1);
    expect(requestedBody['continuation'], 'next-page-2');
    expect(requestedBody.containsKey('query'), isFalse);
    expect(requestedBody.containsKey('params'), isFalse);
    expect(page.page, 2);
    expect(page.items.single.title, 'Elisa pagina due');
    expect(page.nextToken, 'next-page-3');
  });

  test('browse falls back to the resolver when direct navigation is unusable', () async {
    var directAttempts = 0;
    var fallbackRequests = 0;
    final service = SonarTubeService(
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      clientToken: 'test-route-client-token',
      client: MockClient((request) async {
        if (request.url.host == 'www.youtube.com') {
          directAttempts++;
          // HTTP 200 ma nessun renderer video: viene trattato come navigazione
          // diretta non utilizzabile e deve scattare il resolver server.
          return http.Response(jsonEncode({'contents': {}}), 200);
        }
        fallbackRequests++;
        expect(request.url.queryParameters['browse'], 'PLfallback123');
        expect(request.url.queryParameters['kind'], 'playlist');
        expect(
          request.headers['X-Sonarpad-Route-Token'],
          'test-route-client-token',
        );
        return http.Response(
          jsonEncode({
            'ok': true,
            'page': 1,
            'items': [
              {
                'kind': 'video',
                'id': 'abcdefghijk',
                'title': 'Video dal resolver',
                'url': 'https://www.youtube.com/watch?v=abcdefghijk',
                'views': '20 visualizzazioni',
              },
            ],
          }),
          200,
        );
      }),
    );
    const playlist = SonarTubeItem(
      kind: SonarTubeItemKind.playlist,
      id: 'PLfallback123',
      title: 'Playlist fallback',
      url: 'https://www.youtube.com/playlist?list=PLfallback123',
    );

    final page = await service.browse(playlist);

    expect(directAttempts, 2);
    expect(fallbackRequests, 1);
    expect(page.items.single.title, 'Video dal resolver');
  });

  test('channel browse uses the direct Videos tab', () async {
    late Map<String, dynamic> requestedBody;
    final service = SonarTubeService(
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      client: MockClient((request) async {
        expect(request.url.host, 'www.youtube.com');
        expect(request.url.path, '/youtubei/v1/browse');
        requestedBody = Map<String, dynamic>.from(
          jsonDecode(request.body) as Map,
        );
        return http.Response(
          jsonEncode({
            'contents': {
              'playlistVideoRenderer': {
                'videoId': 'abcdefghijk',
                'title': {'simpleText': 'Video del canale'},
                'viewCountText': {'simpleText': '10 visualizzazioni'},
              },
            },
            'continuationItemRenderer': {
              'continuationEndpoint': {
                'continuationCommand': {'token': 'channel-next'},
              },
            },
          }),
          200,
        );
      }),
    );
    const channel = SonarTubeItem(
      kind: SonarTubeItemKind.channel,
      id: 'UCabcdefghijklmnopqrstuv',
      title: 'Canale accessibile',
      url:
          'https://www.youtube.com/channel/UCabcdefghijklmnopqrstuv',
    );

    final page = await service.browse(channel);

    expect(requestedBody['browseId'], 'UCabcdefghijklmnopqrstuv');
    expect(requestedBody['params'], 'EgZ2aWRlb3PyBgQKAjoA');
    expect(page.items.single.title, 'Video del canale');
    expect(page.nextToken, 'channel-next');
  });

  test(
    'channel browse discovers modern YouTube sort continuations and opens oldest server-side',
    () async {
      final requestedBodies = <Map<String, dynamic>>[];
      final service = SonarTubeService(
        endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
        client: MockClient((request) async {
          final body = Map<String, dynamic>.from(
            jsonDecode(request.body) as Map,
          );
          requestedBodies.add(body);
          final continuation = body['continuation'];
          final isOldest = continuation == 'oldest-live-token';
          final isPopular = continuation == 'popular-live-token';
          final response = <String, dynamic>{
            if (!isOldest && !isPopular)
              'chipBarViewModel': {
                'showSheetCommand': {
                  'panelLoadingStrategy': {
                    'inlineContent': {
                      'listViewModel': {
                        'listItems': [
                          {
                            'listItemViewModel': {
                              'isSelected': true,
                              'command': {
                                'continuationCommand': {
                                  'token': 'newest-live-token',
                                },
                              },
                            },
                          },
                          {
                            'listItemViewModel': {
                              'isSelected': false,
                              'command': {
                                'continuationCommand': {
                                  'token': 'popular-live-token',
                                },
                              },
                            },
                          },
                          {
                            'listItemViewModel': {
                              'isSelected': false,
                              'command': {
                                'continuationCommand': {
                                  'token': 'oldest-live-token',
                                },
                              },
                            },
                          },
                        ],
                      },
                    },
                  },
                },
              },
            'videoRenderer': {
              'videoId': isOldest
                  ? 'oldest00001'
                  : isPopular
                  ? 'popular0001'
                  : 'newest00001',
              'title': {
                'simpleText': isOldest
                    ? 'Video più vecchio'
                    : isPopular
                    ? 'Video popolare'
                    : 'Video recente',
              },
              'viewCountText': {'simpleText': '10 visualizzazioni'},
            },
            'continuationItemRenderer': {
              'continuationEndpoint': {
                'continuationCommand': {
                  'token': isOldest
                      ? 'oldest-next'
                      : isPopular
                      ? 'popular-next'
                      : 'newest-next',
                },
              },
            },
          };
          return http.Response.bytes(
            utf8.encode(jsonEncode(response)),
            200,
            headers: const {
              'content-type': 'application/json; charset=utf-8',
            },
          );
        }),
      );
      const channel = SonarTubeItem(
        kind: SonarTubeItemKind.channel,
        id: 'UCabcdefghijklmnopqrstuv',
        title: 'Canale ordinabile',
        url: 'https://www.youtube.com/@canale',
      );

      final page = await service.browse(
        channel,
        channelSort: SonarTubeChannelSort.oldest,
      );

      expect(requestedBodies, hasLength(2));
      expect(requestedBodies.first['params'], 'EgZ2aWRlb3PyBgQKAjoA');
      expect(requestedBodies.last.containsKey('browseId'), isFalse);
      expect(requestedBodies.last['continuation'], 'oldest-live-token');
      expect(page.items.single.title, 'Video più vecchio');
      expect(page.nextToken, 'oldest-next');

      final popularPage = await service.browse(
        channel,
        channelSort: SonarTubeChannelSort.popular,
      );
      expect(requestedBodies, hasLength(3));
      expect(requestedBodies.last.containsKey('browseId'), isFalse);
      expect(requestedBodies.last['continuation'], 'popular-live-token');
      expect(popularPage.items.single.title, 'Video popolare');
      expect(popularPage.nextToken, 'popular-next');
    },
  );

  test(
    'channel browse discovers direct chipBar sort continuations and opens popular server-side',
    () async {
      final requestedBodies = <Map<String, dynamic>>[];
      final service = SonarTubeService(
        endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
        client: MockClient((request) async {
          final body = Map<String, dynamic>.from(
            jsonDecode(request.body) as Map,
          );
          requestedBodies.add(body);
          final continuation = body['continuation'];
          final isPopular = continuation == 'popular-direct-token';
          final response = <String, dynamic>{
            if (!isPopular)
              'chipBarViewModel': {
                'chips': [
                  {
                    'chipViewModel': {
                      'selected': true,
                      'tapCommand': {
                        'continuationCommand': {
                          'token': 'newest-direct-token',
                        },
                      },
                    },
                  },
                  {
                    'chipViewModel': {
                      'selected': false,
                      'tapCommand': {
                        'continuationCommand': {
                          'token': 'popular-direct-token',
                        },
                      },
                    },
                  },
                  {
                    'chipViewModel': {
                      'selected': false,
                      'tapCommand': {
                        'continuationCommand': {
                          'token': 'oldest-direct-token',
                        },
                      },
                    },
                  },
                ],
              },
            'videoRenderer': {
              'videoId': isPopular ? 'popular0001' : 'newest00001',
              'title': {
                'simpleText': isPopular ? 'Video popolare' : 'Video recente',
              },
              'viewCountText': {'simpleText': '20 visualizzazioni'},
            },
            'continuationItemRenderer': {
              'continuationEndpoint': {
                'continuationCommand': {
                  'token': isPopular ? 'popular-next' : 'newest-next',
                },
              },
            },
          };
          return http.Response.bytes(
            utf8.encode(jsonEncode(response)),
            200,
            headers: const {
              'content-type': 'application/json; charset=utf-8',
            },
          );
        }),
      );
      const channel = SonarTubeItem(
        kind: SonarTubeItemKind.channel,
        id: 'UCabcdefghijklmnopqrstuv',
        title: 'Canale con chip diretti',
        url: 'https://www.youtube.com/@canale',
      );

      final page = await service.browse(
        channel,
        channelSort: SonarTubeChannelSort.popular,
      );

      expect(requestedBodies, hasLength(2));
      expect(requestedBodies.first['params'], 'EgZ2aWRlb3PyBgQKAjoA');
      expect(requestedBodies.last.containsKey('browseId'), isFalse);
      expect(requestedBodies.last['continuation'], 'popular-direct-token');
      expect(page.items.single.title, 'Video popolare');
      expect(page.nextToken, 'popular-next');
    },
  );

  test(
    'channel browse uses the real Videos tab instead of the capped uploads playlist',
    () async {
      late Map<String, dynamic> requestedBody;
      final service = SonarTubeService(
        endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
        client: MockClient((request) async {
          requestedBody = Map<String, dynamic>.from(
            jsonDecode(request.body) as Map,
          );
          return http.Response(
            jsonEncode({
              'contents': {
                'richGridRenderer': {
                  'contents': [
                    {
                      'richItemRenderer': {
                        'content': {
                          'videoRenderer': {
                            'videoId': 'abcdefghijk',
                            'title': {'simpleText': 'Video recente'},
                            'viewCountText': {'simpleText': '20 visualizzazioni'},
                          },
                        },
                      },
                    },
                    {
                      'continuationItemRenderer': {
                        'continuationEndpoint': {
                          'continuationCommand': {'token': 'older-videos'},
                        },
                      },
                    },
                  ],
                },
              },
            }),
            200,
          );
        }),
      );
      const channel = SonarTubeItem(
        kind: SonarTubeItemKind.channel,
        id: 'UCabcdefghijklmnopqrstuv',
        title: 'Canale molto lungo',
        url: 'https://www.youtube.com/@canale',
      );

      final page = await service.browse(channel);

      expect(requestedBody['browseId'], channel.id);
      expect(requestedBody['params'], 'EgZ2aWRlb3PyBgQKAjoA');
      expect(page.items.single.title, 'Video recente');
      expect(page.nextToken, 'older-videos');
      expect(page.hasMore, isTrue);
    },
  );

  test(
    'channel Videos tab restores channel, age and views from compact lockup metadata',
    () async {
      final service = SonarTubeService(
        endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
        client: MockClient((request) async {
          return http.Response.bytes(
            utf8.encode(
              jsonEncode({
                'contents': {
                  'richGridRenderer': {
                    'contents': [
                      {
                        'richItemRenderer': {
                          'content': {
                            'lockupViewModel': {
                              'contentType': 'LOCKUP_CONTENT_TYPE_VIDEO',
                              'contentId': 'abcdefghijk',
                              'metadata': {
                                'lockupMetadataViewModel': {
                                  'title': {
                                    'content':
                                        "Generale Vannacci: l'aborto non e un diritto",
                                  },
                                  'metadata': {
                                    'contentMetadataViewModel': {
                                      'metadataRows': [
                                        {
                                          'metadataParts': [
                                            {
                                              'text': {
                                                'content': '207 visualizzazioni',
                                              },
                                            },
                                            {
                                              'text': {
                                                'content': '55 minuti fa',
                                              },
                                            },
                                          ],
                                        },
                                      ],
                                    },
                                  },
                                },
                              },
                              'contentImage': {
                                'thumbnailViewModel': {
                                  'image': {
                                    'sources': [
                                      {'url': 'https://img.test/video.jpg'},
                                    ],
                                  },
                                  'overlays': [
                                    {
                                      'thumbnailBottomOverlayViewModel': {
                                        'badges': [
                                          {
                                            'thumbnailBadgeViewModel': {
                                              'text': '1:48',
                                            },
                                          },
                                        ],
                                      },
                                    },
                                  ],
                                },
                              },
                            },
                          },
                        },
                      },
                      {
                        'continuationItemRenderer': {
                          'continuationEndpoint': {
                            'continuationCommand': {'token': 'next-page'},
                          },
                        },
                      },
                    ],
                  },
                },
              }),
            ),
            200,
            headers: const {'content-type': 'application/json; charset=utf-8'},
          );
        }),
      );
      const channel = SonarTubeItem(
        kind: SonarTubeItemKind.channel,
        id: 'UCLfQVw8Opp0ZcOHbcbY_4CQ',
        title: 'Diego Fusaro',
        url: 'https://www.youtube.com/@DiegoFusaro',
      );

      final page = await service.browse(channel);
      final video = page.items.single;

      expect(video.channel, 'Diego Fusaro');
      expect(video.channelId, channel.id);
      expect(video.duration, '1:48');
      expect(video.published, '55 minuti fa');
      expect(video.views, '207 visualizzazioni');
      expect(page.hasMore, isTrue);
    },
  );

  test(
    'channel browse hides video placeholders without view metadata',
    () async {
      final service = SonarTubeService(
        endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
        client: MockClient((request) async {
          return http.Response(
            jsonEncode({
              'contents': {
                'richGridRenderer': {
                  'contents': [
                    {
                      'richItemRenderer': {
                        'content': {
                          'videoRenderer': {
                            'videoId': 'playable001',
                            'title': {'simpleText': 'Video apribile'},
                            'viewCountText': {
                              'simpleText': '123 visualizzazioni',
                            },
                          },
                        },
                      },
                    },
                    {
                      'richItemRenderer': {
                        'content': {
                          'videoRenderer': {
                            'videoId': 'blocked0001',
                            'title': {'simpleText': 'Placeholder non apribile'},
                          },
                        },
                      },
                    },
                  ],
                },
              },
            }),
            200,
          );
        }),
      );
      const channel = SonarTubeItem(
        kind: SonarTubeItemKind.channel,
        id: 'UCabcdefghijklmnopqrstuv',
        title: 'Canale',
        url: 'https://www.youtube.com/channel/UCabcdefghijklmnopqrstuv',
      );

      final page = await service.browse(channel);

      expect(page.items, hasLength(1));
      expect(page.items.single.id, 'playable001');
      expect(page.items.single.views, '123 visualizzazioni');
    },
  );

  test(
    'channel browse keeps pagination when YouTube uses reloadContinuationData',
    () async {
      final service = SonarTubeService(
        endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
        client: MockClient((request) async {
          return http.Response.bytes(
            utf8.encode(
              jsonEncode({
                'continuationContents': {
                  'playlistVideoListContinuation': {
                    'contents': [
                      {
                        'playlistVideoRenderer': {
                          'videoId': 'oldvideo001',
                          'title': {'simpleText': 'Video più vecchio'},
                          'viewCountText': {'simpleText': '30 visualizzazioni'},
                        },
                      },
                    ],
                    'continuations': [
                      {
                        'reloadContinuationData': {
                          'continuation': 'older-channel-page',
                        },
                      },
                    ],
                  },
                },
              }),
            ),
            200,
            headers: const {'content-type': 'application/json; charset=utf-8'},
          );
        }),
      );
      const channel = SonarTubeItem(
        kind: SonarTubeItemKind.channel,
        id: 'UCabcdefghijklmnopqrstuv',
        title: 'Canale lungo',
        url: 'https://www.youtube.com/channel/UCabcdefghijklmnopqrstuv',
      );

      final page = await service.browse(
        channel,
        token: 'current-channel-page',
        page: 8,
      );

      expect(page.items.single.title, 'Video più vecchio');
      expect(page.nextToken, 'older-channel-page');
      expect(page.hasMore, isTrue);
    },
  );

  test(
    'channel browse accepts continuation nested in command executor',
    () async {
      final service = SonarTubeService(
        endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
        client: MockClient((request) async {
          return http.Response(
            jsonEncode({
              'onResponseReceivedActions': [
                {
                  'appendContinuationItemsAction': {
                    'continuationItems': [
                      {
                        'playlistVideoRenderer': {
                          'videoId': 'oldvideo002',
                          'title': {'simpleText': 'Altro video vecchio'},
                          'viewCountText': {'simpleText': '40 visualizzazioni'},
                        },
                      },
                      {
                        'continuationItemRenderer': {
                          'button': {
                            'buttonRenderer': {
                              'command': {
                                'commandExecutorCommand': {
                                  'commands': [
                                    {
                                      'continuationCommand': {
                                        'token': 'nested-channel-page',
                                      },
                                    },
                                  ],
                                },
                              },
                            },
                          },
                        },
                      },
                    ],
                  },
                },
              ],
            }),
            200,
          );
        }),
      );
      const channel = SonarTubeItem(
        kind: SonarTubeItemKind.channel,
        id: 'UCabcdefghijklmnopqrstuv',
        title: 'Canale lungo',
        url: 'https://www.youtube.com/channel/UCabcdefghijklmnopqrstuv',
      );

      final page = await service.browse(
        channel,
        token: 'current-channel-page',
        page: 9,
      );

      expect(page.items.single.title, 'Altro video vecchio');
      expect(page.nextToken, 'nested-channel-page');
      expect(page.hasMore, isTrue);
    },
  );

  test('browse continuation is sent directly without needing the browse id', () async {
    late Map<String, dynamic> requestedBody;
    final service = SonarTubeService(
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      client: MockClient((request) async {
        requestedBody = Map<String, dynamic>.from(
          jsonDecode(request.body) as Map,
        );
        return http.Response(
          jsonEncode({
            'contents': {
              'playlistVideoRenderer': {
                'videoId': 'abcdefghijk',
                'title': {'simpleText': 'Pagina successiva'},
                'viewCountText': {'simpleText': '50 visualizzazioni'},
              },
            },
          }),
          200,
        );
      }),
    );
    const playlist = SonarTubeItem(
      kind: SonarTubeItemKind.playlist,
      id: 'PL123',
      title: 'Playlist',
      url: 'https://www.youtube.com/playlist?list=PL123',
    );

    final page = await service.browse(
      playlist,
      token: 'continuation-token',
      page: 2,
    );

    expect(requestedBody['continuation'], 'continuation-token');
    expect(requestedBody.containsKey('browseId'), isFalse);
    expect(page.page, 2);
    expect(page.items.single.title, 'Pagina successiva');
  });

  test(
    'resolve uses direct InnerTube player before the PHP resolver',
    () async {
      var serverRequests = 0;
      final service = SonarTubeService(
        endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
        client: MockClient((request) async {
          if (request.url.host == 'www.youtube.com') {
            expect(request.method, 'POST');
            expect(request.url.path, '/youtubei/v1/player');
            final body = Map<String, dynamic>.from(
              jsonDecode(request.body) as Map,
            );
            expect(body['videoId'], 'abcdefghijk');
            return http.Response(
              jsonEncode({
                'playabilityStatus': {'status': 'OK'},
                'videoDetails': {
                  'title': 'Video diretto',
                  'author': 'Canale diretto',
                },
                'streamingData': {
                  'adaptiveFormats': [
                    {
                      'itag': 137,
                      'url': 'https://media.test/video.mp4',
                      'mimeType': 'video/mp4; codecs="avc1.640028"',
                      'width': 1920,
                      'height': 1080,
                      'bitrate': 5000000,
                    },
                    {
                      'itag': 140,
                      'url': 'https://media.test/audio.m4a',
                      'mimeType': 'audio/mp4; codecs="mp4a.40.2"',
                      'audioQuality': 'AUDIO_QUALITY_MEDIUM',
                      'bitrate': 128000,
                    },
                  ],
                },
              }),
              200,
            );
          }
          serverRequests++;
          return http.Response(
            jsonEncode({
              'ok': true,
              'stream': 'https://server.test/fallback.mp4',
            }),
            200,
          );
        }),
      );
      const video = SonarTubeItem(
        kind: SonarTubeItemKind.video,
        id: 'abcdefghijk',
        title: 'Video',
        url: 'https://www.youtube.com/watch?v=abcdefghijk',
      );

      final media = await service.resolve(video);

      expect(serverRequests, 0);
      expect(media.videoUrl, 'https://media.test/video.mp4');
      expect(media.audioUrl, 'https://media.test/audio.m4a');
      expect(media.title, 'Video diretto');
      expect(media.channel, 'Canale diretto');
    },
  );

  test(
    'resolve falls back to youtube_resolve.php when direct player fails',
    () async {
      var directRequests = 0;
      var serverRequests = 0;
      final service = SonarTubeService(
        endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
        client: MockClient((request) async {
          if (request.url.host == 'www.youtube.com') {
            directRequests++;
            return http.Response('temporary player failure', 503);
          }
          serverRequests++;
          expect(request.url.queryParameters['format'], 'json');
          return http.Response(
            jsonEncode({
              'ok': true,
              'title': 'Video dal server',
              'channel': 'Canale server',
              'stream': 'https://media.test/server-video.mp4',
              'stream_video': 'https://media.test/server-video.mp4',
              'stream_audio': 'https://media.test/server-audio.m4a',
            }),
            200,
          );
        }),
      );
      const video = SonarTubeItem(
        kind: SonarTubeItemKind.video,
        id: 'abcdefghijk',
        title: 'Video',
        url: 'https://www.youtube.com/watch?v=abcdefghijk',
      );

      final media = await service.resolve(video);

      expect(directRequests, 4);
      expect(serverRequests, 1);
      expect(media.videoUrl, 'https://media.test/server-video.mp4');
      expect(media.audioUrl, 'https://media.test/server-audio.m4a');
      expect(media.title, 'Video dal server');
    },
  );
  test('browse sends the seed video directly for a generated YouTube Mix', () async {
    late Uri requestedUri;
    late Map<String, dynamic> requestedBody;
    final service = SonarTubeService(
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      client: MockClient((request) async {
        requestedUri = request.url;
        requestedBody = Map<String, dynamic>.from(
          jsonDecode(request.body) as Map,
        );
        return http.Response(
          jsonEncode({
            'contents': {
              'playlistPanelVideoRenderer': {
                'videoId': 'abcdefghijk',
                'title': {'simpleText': 'Mix seed'},
                'viewCountText': {'simpleText': '60 visualizzazioni'},
              },
            },
          }),
          200,
        );
      }),
    );
    const mix = SonarTubeItem(
      kind: SonarTubeItemKind.playlist,
      id: 'RDabcdefghijk',
      title: 'Mix',
      url: 'https://www.youtube.com/watch?v=abcdefghijk&list=RDabcdefghijk',
    );

    await service.browse(mix);

    expect(requestedUri.host, 'www.youtube.com');
    expect(requestedUri.path, '/youtubei/v1/next');
    expect(requestedBody['playlistId'], 'RDabcdefghijk');
    expect(requestedBody['videoId'], 'abcdefghijk');
  });

  test('resolveUrl accepts a direct YouTube trailer URL', () async {
    late Uri requestedUri;
    final service = SonarTubeService(
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      client: MockClient((request) async {
        requestedUri = request.url;
        return http.Response(
          jsonEncode({
            'ok': true,
            'stream': 'https://media.test/trailer.mp4',
          }),
          200,
        );
      }),
    );

    final media = await service.resolveUrl(
      'https://www.youtube.com/watch?v=trailer12345',
      fallbackTitle: 'Titolo film',
    );

    expect(
      requestedUri.queryParameters['url'],
      'https://www.youtube.com/watch?v=trailer12345',
    );
    expect(media.audioUrl, 'https://media.test/trailer.mp4');
    expect(media.title, 'Titolo film');
  });


  test('comments use the dedicated resolver mode and parse pagination', () async {
    late Uri requestedUri;
    final service = SonarTubeService(
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      client: MockClient((request) async {
        requestedUri = request.url;
        return http.Response(
          jsonEncode({
            'ok': true,
            'page': 2,
            'next_token': 'comments-next',
            'items': [
              {
                'id': 'comment-1',
                'text': 'Commento di prova',
                'author': 'Autore',
                'published': '1 giorno fa',
              },
            ],
          }),
          200,
        );
      }),
    );
    const video = SonarTubeItem(
      kind: SonarTubeItemKind.video,
      id: 'abcdefghijk',
      title: 'Video',
      url: 'https://www.youtube.com/watch?v=abcdefghijk',
    );

    final page = await service.comments(video, token: 'token-1', page: 2);

    expect(requestedUri.queryParameters['comments'], '1');
    expect(requestedUri.queryParameters['token'], 'token-1');
    expect(page.items.single.text, 'Commento di prova');
    expect(page.hasMore, isTrue);
  });

  test('channel action resolves missing channel metadata directly from YouTube', () async {
    var fallbackCalled = false;
    final service = SonarTubeService(
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      client: MockClient((request) async {
        if (request.url.host != 'www.youtube.com') {
          fallbackCalled = true;
          return http.Response('{}', 500);
        }
        expect(request.url.path, '/youtubei/v1/player');
        final body = Map<String, dynamic>.from(
          jsonDecode(request.body) as Map,
        );
        expect(body['videoId'], 'abcdefghijk');
        return http.Response(
          jsonEncode({
            'videoDetails': {
              'author': 'Canale diretto',
              'channelId': 'UCabcdefghijklmnopqrstuv',
            },
          }),
          200,
        );
      }),
    );
    const video = SonarTubeItem(
      kind: SonarTubeItemKind.video,
      id: 'abcdefghijk',
      title: 'Video',
      url: 'https://www.youtube.com/watch?v=abcdefghijk',
    );

    final channel = await service.channelForVideo(video);

    expect(fallbackCalled, isFalse);
    expect(channel.id, 'UCabcdefghijklmnopqrstuv');
    expect(channel.title, 'Canale diretto');
  });

  test('channel action uses stored channel id without a request', () async {
    var requested = false;
    final service = SonarTubeService(
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      client: MockClient((request) async {
        requested = true;
        return http.Response('{}', 500);
      }),
    );
    const video = SonarTubeItem(
      kind: SonarTubeItemKind.video,
      id: 'abcdefghijk',
      title: 'Video',
      url: 'https://www.youtube.com/watch?v=abcdefghijk',
      channel: 'Canale',
      channelId: 'UCabcdefghijklmnopqrstuv',
    );

    final channel = await service.channelForVideo(video);

    expect(requested, isFalse);
    expect(channel.kind, SonarTubeItemKind.channel);
    expect(channel.id, 'UCabcdefghijklmnopqrstuv');
  });

  test('transcribe uses resolver transcript mode and requested app language', () async {
    late Uri requestedUri;
    final service = SonarTubeService(
      enableDirectNavigation: false,
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      client: MockClient((request) async {
        requestedUri = request.url;
        return http.Response(
          jsonEncode({
            'ok': true,
            'title': 'Video trascritto',
            'lang': 'it',
            'auto_generated': true,
            'transcript': 'Testo completo della trascrizione.',
            'lines': [
              {'start': 0, 'text': 'Testo completo'},
              {'start': 2, 'text': 'della trascrizione.'},
            ],
          }),
          200,
        );
      }),
    );
    const video = SonarTubeItem(
      kind: SonarTubeItemKind.video,
      id: 'abcdefghijk',
      title: 'Video',
      url: 'https://www.youtube.com/watch?v=abcdefghijk',
    );

    final transcript = await service.transcribe(video);

    expect(requestedUri.queryParameters['transcribe'], '1');
    expect(requestedUri.queryParameters['format'], 'json');
    expect(requestedUri.queryParameters['lang'], 'auto');
    await service.transcribe(video, languageCode: 'tr');
    expect(requestedUri.queryParameters['lang'], 'tr');
    await service.transcribe(video, languageCode: 'en-us');
    expect(requestedUri.queryParameters['lang'], 'en-us');
    expect(requestedUri.queryParameters['timestamps'], '1');
    expect(transcript.text, 'Testo completo della trascrizione.');
    expect(transcript.autoGenerated, isTrue);
    expect(transcript.language, 'it');
    expect(transcript.paragraphs, ['Testo completo della trascrizione.']);
  });

  test('transcribe retries once after a temporary resolver failure', () async {
    var requests = 0;
    final service = SonarTubeService(
      enableDirectNavigation: false,
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      client: MockClient((request) async {
        requests++;
        if (requests == 1) return http.Response('temporarily unavailable', 503);
        return http.Response(
          jsonEncode({
            'ok': true,
            'transcript': 'Trascrizione recuperata al secondo tentativo.',
          }),
          200,
        );
      }),
    );
    const video = SonarTubeItem(
      kind: SonarTubeItemKind.video,
      id: 'abcdefghijk',
      title: 'Video',
      url: 'https://www.youtube.com/watch?v=abcdefghijk',
    );

    final transcript = await service.transcribe(video);

    expect(requests, 2);
    expect(transcript.text, 'Trascrizione recuperata al secondo tentativo.');
    expect(transcript.paragraphs, isNotEmpty);
  });

  test('transcribe groups caption segments into flickable paragraphs', () async {
    final service = SonarTubeService(
      enableDirectNavigation: false,
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      client: MockClient((request) async {
        final lines = List.generate(8, (index) => {
          'start': index * 2,
          'text': 'Segmento ${index + 1} ${List.filled(18, 'testo').join(' ')}',
        });
        return http.Response(
          jsonEncode({
            'ok': true,
            'transcript': 'fallback',
            'lines': lines,
          }),
          200,
        );
      }),
    );
    const video = SonarTubeItem(
      kind: SonarTubeItemKind.video,
      id: 'abcdefghijk',
      title: 'Video',
      url: 'https://www.youtube.com/watch?v=abcdefghijk',
    );

    final transcript = await service.transcribe(video);

    expect(transcript.paragraphs.length, greaterThan(1));
    expect(transcript.text, contains('Segmento 1'));
    expect(transcript.text, contains('Segmento 8'));
  });

  test('transcribe maps missing captions to transcript unavailable', () async {
    final service = SonarTubeService(
      enableDirectNavigation: false,
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      client: MockClient((request) async {
        return http.Response(
          jsonEncode({'ok': false, 'error': 'no_captions'}),
          200,
        );
      }),
    );
    const video = SonarTubeItem(
      kind: SonarTubeItemKind.video,
      id: 'abcdefghijk',
      title: 'Video',
      url: 'https://www.youtube.com/watch?v=abcdefghijk',
    );

    await expectLater(
      service.transcribe(video),
      throwsA(isA<SonarTubeTranscriptUnavailableException>()),
    );
  });


  test('direct search parses modern lockup and mix renderers without server fallback', () async {
    var serverFallbackCalled = false;
    final service = SonarTubeService(
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      client: MockClient((request) async {
        if (request.url.host != 'www.youtube.com') {
          serverFallbackCalled = true;
          return http.Response('{}', 500);
        }
        final body = Map<String, dynamic>.from(
          jsonDecode(request.body) as Map,
        );
        if (body['params'] != null) {
          return http.Response(jsonEncode({'contents': {}}), 200);
        }
        return http.Response(
          jsonEncode({
            'contents': {
              'sectionListRenderer': {
                'contents': [
                  {
                    'lockupViewModel': {
                      'contentType': 'LOCKUP_CONTENT_TYPE_VIDEO',
                      'contentId': 'lockupvid01',
                      'metadata': {
                        'lockupMetadataViewModel': {
                          'title': {'content': 'Video layout moderno'},
                          'metadata': {
                            'contentMetadataViewModel': {
                              'metadataRows': [
                                {
                                  'metadataParts': [
                                    {
                                      'text': {'content': 'Canale moderno'},
                                    },
                                  ],
                                },
                                {
                                  'metadataParts': [
                                    {
                                      'text': {'content': '12.345 visualizzazioni'},
                                    },
                                    {
                                      'text': {'content': '2 giorni fa'},
                                    },
                                  ],
                                },
                              ],
                            },
                          },
                        },
                      },
                      'contentImage': {
                        'thumbnailViewModel': {
                          'image': {
                            'sources': [
                              {'url': 'https://img.test/modern.jpg'},
                            ],
                          },
                          'overlays': [
                            {
                              'thumbnailBottomOverlayViewModel': {
                                'badges': [
                                  {
                                    'thumbnailBadgeViewModel': {'text': '3:21'},
                                  },
                                ],
                              },
                            },
                          ],
                        },
                      },
                    },
                  },
                  {
                    'radioRenderer': {
                      'playlistId': 'RDlockupvid01',
                      'title': {'simpleText': 'Mix moderno'},
                      'navigationEndpoint': {
                        'watchEndpoint': {
                          'playlistId': 'RDlockupvid01',
                          'videoId': 'lockupvid01',
                        },
                      },
                    },
                  },
                  {
                    'continuationItemRenderer': {
                      'continuationEndpoint': {
                        'continuationCommand': {'token': 'modern-next'},
                      },
                    },
                  },
                ],
              },
            },
          }),
          200,
        );
      }),
    );

    final page = await service.search('layout moderno');

    expect(serverFallbackCalled, isFalse);
    expect(page.items.where((item) => item.id == 'lockupvid01').single.kind,
        SonarTubeItemKind.video);
    expect(
      page.items.where((item) => item.id == 'RDlockupvid01').single.kind,
      SonarTubeItemKind.playlist,
    );
    expect(page.nextToken, 'modern-next');
  });

  test('search continuation fallback preserves token and page for the PHP resolver', () async {
    var directAttempts = 0;
    var fallbackRequests = 0;
    final service = SonarTubeService(
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      clientToken: 'test-route-client-token',
      client: MockClient((request) async {
        if (request.url.host == 'www.youtube.com') {
          directAttempts++;
          return http.Response('temporary InnerTube failure', 503);
        }
        fallbackRequests++;
        expect(request.url.queryParameters['q'], 'elisa');
        expect(request.url.queryParameters['token'], 'direct-next-token');
        expect(request.url.queryParameters['page'], '2');
        expect(request.url.queryParameters['type'], 'all');
        expect(
          request.headers['X-Sonarpad-Route-Token'],
          'test-route-client-token',
        );
        return http.Response(
          jsonEncode({
            'ok': true,
            'page': 2,
            'next_token': 'server-next-token',
            'items': [
              {
                'kind': 'video',
                'id': 'servervid01',
                'title': 'Pagina due dal fallback',
                'url': 'https://www.youtube.com/watch?v=servervid01',
                'views': '70 visualizzazioni',
              },
            ],
          }),
          200,
        );
      }),
    );

    final page = await service.search(
      'elisa',
      token: 'direct-next-token',
      page: 2,
    );

    expect(directAttempts, 2);
    expect(fallbackRequests, 1);
    expect(page.page, 2);
    expect(page.nextToken, 'server-next-token');
    expect(page.items.single.title, 'Pagina due dal fallback');
  });

  test('search hides video results without view metadata but keeps collections', () async {
    final service = SonarTubeService(
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      client: MockClient((request) async {
        final body = request.body.isEmpty
            ? <String, dynamic>{}
            : Map<String, dynamic>.from(jsonDecode(request.body) as Map);
        if (body['params'] != null) {
          return http.Response(jsonEncode({'contents': {}}), 200);
        }
        return http.Response(
          jsonEncode({
            'contents': {
              'sectionListRenderer': {
                'contents': [
                  {
                    'itemSectionRenderer': {
                      'contents': [
                        {
                          'videoRenderer': {
                            'videoId': 'playable001',
                            'title': {'simpleText': 'Video valido'},
                            'viewCountText': {'simpleText': '42 visualizzazioni'},
                          },
                        },
                        {
                          'videoRenderer': {
                            'videoId': 'blocked0001',
                            'title': {'simpleText': 'Video non apribile'},
                          },
                        },
                        {
                          'playlistRenderer': {
                            'playlistId': 'PLkeep123',
                            'title': {'simpleText': 'Playlist valida'},
                          },
                        },
                      ],
                    },
                  },
                ],
              },
            },
          }),
          200,
        );
      }),
    );

    final page = await service.search('prova');

    expect(page.items.any((item) => item.id == 'playable001'), isTrue);
    expect(page.items.any((item) => item.id == 'blocked0001'), isFalse);
    expect(page.items.any((item) => item.id == 'PLkeep123'), isTrue);
  });

  test('playlist browse hides video entries without view metadata', () async {
    final service = SonarTubeService(
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      client: MockClient((request) async {
        return http.Response(
          jsonEncode({
            'contents': {
              'playlistVideoListRenderer': {
                'contents': [
                  {
                    'playlistVideoRenderer': {
                      'videoId': 'playable001',
                      'title': {'simpleText': 'Video valido'},
                      'viewCountText': {'simpleText': '42 visualizzazioni'},
                    },
                  },
                  {
                    'playlistVideoRenderer': {
                      'videoId': 'blocked0001',
                      'title': {'simpleText': 'Video non apribile'},
                    },
                  },
                ],
              },
            },
          }),
          200,
        );
      }),
    );
    const playlist = SonarTubeItem(
      kind: SonarTubeItemKind.playlist,
      id: 'PLfilter123',
      title: 'Playlist',
      url: 'https://www.youtube.com/playlist?list=PLfilter123',
    );

    final page = await service.browse(playlist);

    expect(page.items, hasLength(1));
    expect(page.items.single.id, 'playable001');
  });


  test('channel playlists use the verified resolver endpoint and continuation', () async {
    var calls = 0;
    final service = SonarTubeService(
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      clientToken: 'route-token',
      client: MockClient((request) async {
        calls++;
        expect(request.method, 'GET');
        expect(request.url.host, 'example.test');
        expect(request.url.queryParameters['browse'], 'UCabcdefghijklmnopqrstuv');
        expect(request.url.queryParameters['kind'], 'channel_playlists');
        expect(request.url.queryParameters['format'], 'json');
        expect(request.headers['X-Sonarpad-Route-Token'], 'route-token');
        if (calls == 1) {
          expect(request.url.queryParameters['token'], isNull);
          return http.Response(
            jsonEncode({
              'ok': true,
              'page': 1,
              'next_token': 'playlist-next',
              'items': [
                {
                  'kind': 'playlist',
                  'id': 'PLchannel001',
                  'title': 'Playlist del canale',
                  'channel': 'Canale prova',
                  'channel_id': 'UCabcdefghijklmnopqrstuv',
                  'video_count': 24,
                  'url': 'https://www.youtube.com/playlist?list=PLchannel001',
                },
              ],
            }),
            200,
          );
        }
        expect(request.url.queryParameters['token'], 'playlist-next');
        expect(request.url.queryParameters['page'], '2');
        return http.Response(
          jsonEncode({
            'ok': true,
            'page': 2,
            'next_token': null,
            'items': [
              {
                'kind': 'playlist',
                'id': 'PLchannel002',
                'title': 'Seconda playlist',
                'channel': 'Canale prova',
                'channel_id': 'UCabcdefghijklmnopqrstuv',
                'url': 'https://www.youtube.com/playlist?list=PLchannel002',
              },
            ],
          }),
          200,
        );
      }),
    );
    const channel = SonarTubeItem(
      kind: SonarTubeItemKind.channel,
      id: 'UCabcdefghijklmnopqrstuv',
      title: 'Canale prova',
      url: 'https://www.youtube.com/channel/UCabcdefghijklmnopqrstuv',
    );

    final first = await service.channelPlaylists(channel);
    final second = await service.channelPlaylists(
      channel,
      token: first.nextToken,
      page: 2,
    );

    expect(first.items.single.kind, SonarTubeItemKind.playlist);
    expect(first.items.single.id, 'PLchannel001');
    expect(first.items.single.videoCount, 24);
    expect(first.nextToken, 'playlist-next');
    expect(second.items.single.id, 'PLchannel002');
    expect(second.hasMore, isFalse);
    expect(calls, 2);
  });

  test('channel courses use the verified resolver endpoint and continuation', () async {
    var calls = 0;
    final service = SonarTubeService(
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      clientToken: 'route-token',
      client: MockClient((request) async {
        calls++;
        expect(request.method, 'GET');
        expect(request.url.host, 'example.test');
        expect(request.url.queryParameters['browse'], 'UCabcdefghijklmnopqrstuv');
        expect(request.url.queryParameters['kind'], 'channel_courses');
        expect(request.url.queryParameters['format'], 'json');
        expect(request.headers['X-Sonarpad-Route-Token'], 'route-token');
        if (calls == 1) {
          expect(request.url.queryParameters['token'], isNull);
          return http.Response(
            jsonEncode({
              'ok': true,
              'page': 1,
              'next_token': 'playlist-next',
              'items': [
                {
                  'kind': 'playlist',
                  'id': 'PLchannel001',
                  'title': 'Playlist del canale',
                  'channel': 'Canale prova',
                  'channel_id': 'UCabcdefghijklmnopqrstuv',
                  'video_count': 24,
                  'url': 'https://www.youtube.com/playlist?list=PLchannel001',
                },
              ],
            }),
            200,
          );
        }
        expect(request.url.queryParameters['token'], 'playlist-next');
        expect(request.url.queryParameters['page'], '2');
        return http.Response(
          jsonEncode({
            'ok': true,
            'page': 2,
            'next_token': null,
            'items': [
              {
                'kind': 'playlist',
                'id': 'PLchannel002',
                'title': 'Seconda playlist',
                'channel': 'Canale prova',
                'channel_id': 'UCabcdefghijklmnopqrstuv',
                'url': 'https://www.youtube.com/playlist?list=PLchannel002',
              },
            ],
          }),
          200,
        );
      }),
    );
    const channel = SonarTubeItem(
      kind: SonarTubeItemKind.channel,
      id: 'UCabcdefghijklmnopqrstuv',
      title: 'Canale prova',
      url: 'https://www.youtube.com/channel/UCabcdefghijklmnopqrstuv',
    );

    final first = await service.channelCourses(channel);
    final second = await service.channelCourses(
      channel,
      token: first.nextToken,
      page: 2,
    );

    expect(first.items.single.kind, SonarTubeItemKind.playlist);
    expect(first.items.single.id, 'PLchannel001');
    expect(first.items.single.videoCount, 24);
    expect(first.nextToken, 'playlist-next');
    expect(second.items.single.id, 'PLchannel002');
    expect(second.hasMore, isFalse);
    expect(calls, 2);
  });

  test('channel podcasts use the verified resolver endpoint and continuation', () async {
    var calls = 0;
    final service = SonarTubeService(
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      clientToken: 'route-token',
      client: MockClient((request) async {
        calls++;
        expect(request.method, 'GET');
        expect(request.url.host, 'example.test');
        expect(request.url.queryParameters['browse'], 'UCabcdefghijklmnopqrstuv');
        expect(request.url.queryParameters['kind'], 'channel_podcasts');
        expect(request.url.queryParameters['format'], 'json');
        expect(request.headers['X-Sonarpad-Route-Token'], 'route-token');
        if (calls == 1) {
          expect(request.url.queryParameters['token'], isNull);
          return http.Response(
            jsonEncode({
              'ok': true,
              'page': 1,
              'next_token': 'playlist-next',
              'items': [
                {
                  'kind': 'playlist',
                  'id': 'PLchannel001',
                  'title': 'Playlist del canale',
                  'channel': 'Canale prova',
                  'channel_id': 'UCabcdefghijklmnopqrstuv',
                  'video_count': 24,
                  'url': 'https://www.youtube.com/playlist?list=PLchannel001',
                },
              ],
            }),
            200,
          );
        }
        expect(request.url.queryParameters['token'], 'playlist-next');
        expect(request.url.queryParameters['page'], '2');
        return http.Response(
          jsonEncode({
            'ok': true,
            'page': 2,
            'next_token': null,
            'items': [
              {
                'kind': 'playlist',
                'id': 'PLchannel002',
                'title': 'Seconda playlist',
                'channel': 'Canale prova',
                'channel_id': 'UCabcdefghijklmnopqrstuv',
                'url': 'https://www.youtube.com/playlist?list=PLchannel002',
              },
            ],
          }),
          200,
        );
      }),
    );
    const channel = SonarTubeItem(
      kind: SonarTubeItemKind.channel,
      id: 'UCabcdefghijklmnopqrstuv',
      title: 'Canale prova',
      url: 'https://www.youtube.com/channel/UCabcdefghijklmnopqrstuv',
    );

    final first = await service.channelPodcasts(channel);
    final second = await service.channelPodcasts(
      channel,
      token: first.nextToken,
      page: 2,
    );

    expect(first.items.single.kind, SonarTubeItemKind.playlist);
    expect(first.items.single.id, 'PLchannel001');
    expect(first.items.single.videoCount, 24);
    expect(first.nextToken, 'playlist-next');
    expect(second.items.single.id, 'PLchannel002');
    expect(second.hasMore, isFalse);
    expect(calls, 2);
  });

  test('channel Shorts use the verified resolver endpoint and continuation', () async {
    var calls = 0;
    final service = SonarTubeService(
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      clientToken: 'route-token',
      client: MockClient((request) async {
        calls++;
        expect(request.method, 'GET');
        expect(request.url.queryParameters['browse'], 'UCabcdefghijklmnopqrstuv');
        expect(request.url.queryParameters['kind'], 'channel_shorts');
        expect(request.url.queryParameters['format'], 'json');
        expect(request.headers['X-Sonarpad-Route-Token'], 'route-token');
        if (calls == 1) {
          expect(request.url.queryParameters['token'], isNull);
          return http.Response(
            jsonEncode({
              'ok': true,
              'page': 1,
              'next_token': 'shorts-next',
              'items': [
                {
                  'kind': 'video',
                  'id': 'short000001',
                  'title': 'Primo Short',
                  'channel': 'Canale prova',
                  'channel_id': 'UCabcdefghijklmnopqrstuv',
                  'views': '100 visualizzazioni',
                  'url': 'https://www.youtube.com/shorts/short000001',
                },
              ],
            }),
            200,
          );
        }
        expect(request.url.queryParameters['token'], 'shorts-next');
        expect(request.url.queryParameters['page'], '2');
        return http.Response(
          jsonEncode({
            'ok': true,
            'page': 2,
            'next_token': null,
            'items': [
              {
                'kind': 'video',
                'id': 'short000002',
                'title': 'Secondo Short',
                'channel': 'Canale prova',
                'channel_id': 'UCabcdefghijklmnopqrstuv',
                'views': '200 visualizzazioni',
                'url': 'https://www.youtube.com/shorts/short000002',
              },
            ],
          }),
          200,
        );
      }),
    );
    const channel = SonarTubeItem(
      kind: SonarTubeItemKind.channel,
      id: 'UCabcdefghijklmnopqrstuv',
      title: 'Canale prova',
      url: 'https://www.youtube.com/channel/UCabcdefghijklmnopqrstuv',
    );

    final first = await service.channelShorts(channel);
    final second = await service.channelShorts(
      channel,
      token: first.nextToken,
      page: 2,
    );

    expect(first.items.single.kind, SonarTubeItemKind.video);
    expect(first.items.single.id, 'short000001');
    expect(first.items.single.url, contains('/shorts/'));
    expect(first.nextToken, 'shorts-next');
    expect(second.items.single.id, 'short000002');
    expect(second.hasMore, isFalse);
    expect(calls, 2);
  });

  test('video description is loaded lazily from metadata=1 without altering text', () async {
    const description = '  Prima riga\nSeconda riga https://example.com/?a=1&b=2\n';
    final service = SonarTubeService(
      endpoint: Uri.parse('https://example.test/youtube_resolve.php'),
      clientToken: 'route-token',
      client: MockClient((request) async {
        expect(request.method, 'GET');
        expect(request.url.queryParameters['url'], 'abcdefghijk');
        expect(request.url.queryParameters['metadata'], '1');
        expect(request.url.queryParameters['format'], 'json');
        return http.Response(
          jsonEncode({
            'ok': true,
            'id': 'abcdefghijk',
            'description': description,
          }),
          200,
        );
      }),
    );
    const video = SonarTubeItem(
      kind: SonarTubeItemKind.video,
      id: 'abcdefghijk',
      title: 'Video prova',
      url: '',
    );

    expect(await service.videoDescription(video), description);
  });

}
