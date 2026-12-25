import 'package:flutter/material.dart';
import 'package:sonarpad_mobile_starter/screens/podcast_episode_player_screen.dart';
import 'package:sonarpad_mobile_starter/models/media_playback_speed.dart';
import 'package:sonarpad_mobile_starter/models/media_audio_track.dart';
import 'package:sonarpad_mobile_starter/models/podcast.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'package:sonarpad_mobile_starter/media_build.dart';
import 'package:sonarpad_mobile_starter/screens/sonarmusic_screen.dart';
import 'package:sonarpad_mobile_starter/screens/sonartube_screen.dart';
import 'package:sonarpad_mobile_starter/services/sonarmusic_service.dart';
import 'package:sonarpad_mobile_starter/services/sonartube_service.dart';

class _Tube extends SonarTubeService {
  @override
  Future<SonarTubeResolvedMedia> resolveForPlayback(SonarTubeItem item) async =>
      const SonarTubeResolvedMedia(
        title: 'Test result',
        audioUrl: 'https://example.org/audio',
        videoUrl: 'https://example.org/video',
      );

  @override
  Future<SonarTubePage> search(
    String query, {
    SonarTubeSearchType type = SonarTubeSearchType.all,
    String? token,
    int page = 1,
  }) async => const SonarTubePage(
    page: 1,
    items: [
      SonarTubeItem(
        kind: SonarTubeItemKind.video,
        id: 'abcdefghijk',
        title: 'Test result',
        url: 'https://example.org/stream',
      ),
    ],
  );
}

class _Music extends SonarMusicService {
  @override
  Future<SonarTubeResolvedMedia> resolveForPlayback(
    SonarMusicItem item,
  ) async => const SonarTubeResolvedMedia(
    title: 'Test result',
    audioUrl: 'https://example.org/audio',
    videoUrl: 'https://example.org/video',
  );

  @override
  Future<SonarMusicPage> search(
    String query, {
    String type = 'all',
    String? token,
    int page = 1,
  }) async => const SonarMusicPage(
    items: [
      SonarMusicItem(
        kind: 'song',
        id: 'track',
        videoId: 'abcdefghijk',
        title: 'Test result',
        url: 'https://example.org/stream',
      ),
    ],
  );
}

class _Observer extends NavigatorObserver {
  MaterialPageRoute<dynamic>? player;
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (route is MaterialPageRoute &&
        route.settings.name?.endsWith('/player') == true) {
      player = route;
    }
  }
}

void main() {
  test('Sonar queue and recovery accept only remote playback sources', () {
    bool playable(
      String id, {
      String url = 'https://example.org/audio',
      String? video,
      List<MediaAudioTrack> tracks = const [],
    }) => PodcastEpisodePlayerScreen(
      episode: PodcastEpisode(
        id: id,
        title: 'Result',
        description: '',
        audioUrl: url,
        videoUrl: video,
        audioTracks: tracks,
      ),
      speedCategory: MediaPlaybackSpeedCategory.sonartube,
      isVideoSupported: true,
      refreshEpisode: () async => null,
      navigateEpisode: (_) async => null,
      previewNextEpisode: () async => null,
    ).supportsBuild;
    expect(
      playable('sonartube:test', video: 'https://example.org/video'),
      sonarStreamingEnabled,
    );
    expect(playable('sonarmusic:test'), sonarStreamingEnabled);
    expect(playable('dailyemotion:test'), videoStreamingEnabled);
    expect(playable('cinema_trailer:42'), videoStreamingEnabled);
    expect(playable('news-video:42'), mediaEnabled);
    expect(playable('dailyemotion:test', video: 'file:///local.mp4'), mediaEnabled);
    expect(playable('sonarmusic:test', url: 'file:///local.mp3'), mediaEnabled);
    expect(
      playable('sonartube:test', video: 'file:///local.mp4'),
      mediaEnabled,
    );
    expect(
      playable(
        'sonartube:test',
        tracks: const [
          MediaAudioTrack(
            id: 'a',
            label: 'a',
            url: 'https://example.org/audio',
            fallbackUrls: ['file:///local.mp3'],
          ),
        ],
      ),
      mediaEnabled,
    );
  });
  test('RSS news audio accepts only remote audio in the streaming build', () {
    bool playable(String id, String url) => PodcastEpisodePlayerScreen(
      episode: PodcastEpisode(id: id, title: 'News', description: '', audioUrl: url),
    ).supportsBuild;
    const url = 'https://example.org/article.mp3';
    expect(playable('news-audio:42', url), videoStreamingEnabled);
    expect(playable('news-audio:42', 'file:///local.mp3'), mediaEnabled);
    expect(playable('news-video:42', url), mediaEnabled);
  });

  test('TGCOM24 accepts only a matching remote news video', () {
    bool playable(String id, String url, {String? video}) =>
        PodcastEpisodePlayerScreen(
          episode: PodcastEpisode(id: id, title: 'News', description: '',
              audioUrl: url, videoUrl: video ?? url),
          isVideoSupported: true,
          refreshEpisode: () async => null,
        ).supportsBuild;
    const url = 'https://example.org/live.m3u8';
    expect(playable('news-video:42', url), videoStreamingEnabled);
    expect(playable('news-audio:42', url), mediaEnabled);
    expect(playable('news-video:42', 'file:///local.mp4'), mediaEnabled);
    expect(playable('news-video:42', url, video: 'https://example.org/other'), mediaEnabled);
  });
  if (!sonarStreamingEnabled || mediaEnabled) return;
  for (final music in [false, true]) {
    final section = music ? 'sonarmusic' : 'sonartube';
    testWidgets(
      'Public $section result pushes the internal player without export',
      (tester) async {
        SharedPreferences.setMockInitialValues({});
        final observer = _Observer();
        await tester.pumpWidget(
          MaterialApp(
            navigatorObservers: [observer],
            locale: const Locale('en'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: music
                ? SonarMusicScreen(searchQuery: 'query', service: _Music())
                : SonarTubeScreen(searchQuery: 'query', service: _Tube()),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.byIcon(Icons.download), findsNothing);
        expect(find.byIcon(Icons.save_alt), findsNothing);
        await tester.tap(find.textContaining('Test result').first);
        // Inspect the pushed route without starting native playback in the test.
        await tester.idle();
        expect(observer.player?.settings.name, '/$section/player');
        final player =
            observer.player!.builder(observer.navigator!.context)
                as PodcastEpisodePlayerScreen;
        expect(player.supportsBuild, isTrue);
        expect(player.refreshEpisode, isNotNull);
        expect(
          player.extraActions.map((action) => action.id),
          isNot(contains('save_media')),
        );
        expect(
          player.extraActions.map((action) => action.id),
          isNot(contains('create_ai_audiodescription')),
        );
        await tester.pumpWidget(const SizedBox.shrink());
      },
    );
  }
}
