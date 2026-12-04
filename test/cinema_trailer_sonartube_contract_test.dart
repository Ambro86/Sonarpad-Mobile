import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('cinema trailers use the SonarTube resolver and Sonarpad player', () {
    final cinema = File('lib/screens/cinema_detail_screen.dart').readAsStringSync().replaceAll('\r\n', '\n');
    final sonarTube = File('lib/services/sonartube_service.dart').readAsStringSync().replaceAll('\r\n', '\n');

    expect(sonarTube, contains('Future<SonarTubeResolvedMedia> resolveUrl('));
    expect(cinema, contains('_sonarTubeService.resolveUrl('));
    expect(cinema, contains('PodcastEpisodePlayerScreen('));
    expect(cinema, contains('startWithVideoThenRestorePreference: true'));
    expect(cinema, contains('refreshEpisode: () => _resolveTrailerEpisode(afterPlaybackFailure: true)'));
    expect(cinema, isNot(contains("import 'trailer_screen.dart';")));
    expect(cinema, isNot(contains('TrailerScreen(')));
  });


  test('cinema trailer player keeps Back first in VoiceOver order', () {
    final cinema = File('lib/screens/cinema_detail_screen.dart').readAsStringSync().replaceAll('\r\n', '\n');
    final player = File(
      'lib/screens/podcast_episode_player_screen.dart',
    ).readAsStringSync().replaceAll('\r\n', '\n');

    expect(cinema, contains("RouteSettings(name: '/cinema/trailer')"));
    expect(cinema, contains('PodcastEpisodePlayerScreen('));
    expect(player, contains("ValueKey('podcast_player_back')"));
    expect(player, contains('excludeHeaderSemantics: true'));
    expect(player, contains("id: 'now_playing_title'"));
    expect(
      player,
      contains(
        "title: ExcludeSemantics(\n          child: Text(l10n.nowPlayingTitle(_episode.title)),",
      ),
    );
  });
  test('cinema trailer player exposes volume for inline video audio', () {
    final player = File(
      'lib/screens/podcast_episode_player_screen.dart',
    ).readAsStringSync().replaceAll('\r\n', '\n');

    expect(player, contains('class _VideoVolumeSlider extends StatefulWidget'));
    expect(player, contains("ValueKey('video_volume_slider_semantics')"));
    expect(player, contains('label: l10n.adjustVolume'));
    expect(
      player,
      contains('_VideoVolumeSlider(controller: _videoController!)'),
    );
  });

}
