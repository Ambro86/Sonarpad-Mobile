import 'package:mime/mime.dart';

import 'podcast.dart';

class ChromecastMedia {
  const ChromecastMedia(this.url, this.mime, {this.externalAudioUrl});
  final String url, mime;
  final String? externalAudioUrl;

  static bool _isHls(Uri uri) {
    final path = uri.path.toLowerCase();
    return path.endsWith('.m3u8') || path.contains('/hls_playlist/');
  }

  static bool _remote(Uri uri) =>
      (uri.scheme == 'https' || uri.scheme == 'http') && uri.host.isNotEmpty;

  static ChromecastMedia? fromEpisode(
    PodcastEpisode episode, {
    required bool video,
    bool localDocument = false,
    bool videoEnabled = true,
    bool allowSplitTracks = false,
  }) {
    if (video && episode.videoUrl != null && episode.videoUrl != episode.audioUrl) {
      if (!allowSplitTracks) return null;
      final id = episode.id ?? '';
      if (!id.startsWith('sonartube:') && !id.startsWith('sonarmusic:')) return null;
      if (!videoEnabled) return fromEpisode(episode, video: false);
      final picture = Uri.tryParse(episode.videoUrl!);
      final sound = Uri.tryParse(episode.audioUrl);
      if (picture == null || sound == null || !_remote(picture) || !_remote(sound)) {
        return null;
      }
      final hls = _isHls(picture) && _isHls(sound);
      // A live pair cannot be staged as a finite MP4.
      if (episode.isLive && !hls) return null;
      return ChromecastMedia(
        picture.toString(),
        hls ? 'application/x-mpegURL' : 'video/mp4',
        externalAudioUrl: sound.toString(),
      );
    }
    final url = video ? episode.videoUrl ?? episode.audioUrl : episode.audioUrl;
    final uri = Uri.tryParse(url);
    if (localDocument && uri != null && uri.isScheme('file') &&
        uri.host.isEmpty && uri.hasAbsolutePath) {
      final path = uri.path.toLowerCase();
      final mime = path.endsWith('.m4b') || path.endsWith('.m4a')
          ? 'audio/mp4'
          : lookupMimeType(path);
      return ChromecastMedia(url, mime ?? 'application/octet-stream');
    }
    if (uri == null || !_remote(uri)) {
      return null;
    }
    final path = uri.path.toLowerCase();
    final hint = uri.queryParameters['mime'];
    final mime =
        hint != null &&
            RegExp(r'^(audio|video)/[a-zA-Z0-9.+-]+$').hasMatch(hint)
        ? hint
        : _isHls(uri)
        ? 'application/x-mpegURL'
        : path.endsWith('.mpd')
        ? 'application/dash+xml'
        : path.endsWith('.mp4')
        ? 'video/mp4'
        : path.endsWith('.m4a')
        ? 'audio/mp4'
        : path.endsWith('.aac')
        ? 'audio/aac'
        : path.endsWith('.ogg') || path.endsWith('.opus')
        ? 'audio/ogg'
        : path.endsWith('.webm')
        ? (video ? 'video/webm' : 'audio/webm')
        : path.endsWith('.wav')
        ? 'audio/wav'
        : path.endsWith('.flac')
        ? 'audio/flac'
        : video
        ? 'video/mp4'
        : 'audio/mpeg';
    return ChromecastMedia(url, mime);
  }
}
