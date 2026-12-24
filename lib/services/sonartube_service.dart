import '../utils/media_resolution_diagnostics.dart';
import '../models/media_audio_track.dart';
import 'dart:convert';
import 'dart:async';

import 'package:http/http.dart' as http;

import '../utils/app_logger.dart';
import '../l10n/app_localizations.dart';
import '../l10n/app_localizations_lookup.dart';

enum SonarTubeItemKind { video, channel, playlist }

enum SonarTubeSearchType { all, playlists, channels, courses, podcasts, videos }

enum SonarTubeChannelSort { newest, oldest, popular }

class _SonarTubeChannelSortUnavailable implements Exception {
  const _SonarTubeChannelSortUnavailable();
}

class _InnerTubeHttpFailure implements Exception {
  const _InnerTubeHttpFailure(this.statusCode);

  final int statusCode;

  @override
  String toString() => statusCode.toString();
}

class SonarTubeItem {
  const SonarTubeItem({
    required this.kind,
    required this.id,
    required this.title,
    required this.url,
    this.channel,
    this.channelId,
    this.thumbnailUrl,
    this.duration,
    this.published,
    this.views,
    this.subscribers,
    this.handle,
    this.description,
    this.videoCount,
    this.collectionType,
    this.isLive = false,
  });

  final SonarTubeItemKind kind;
  final String id;
  final String title;
  final String url;
  final String? channel;
  final String? channelId;
  final String? thumbnailUrl;
  final String? duration;
  final String? published;
  final String? views;
  final String? subscribers;
  final String? handle;
  final String? description;
  final int? videoCount;
  final String? collectionType;
  final bool isLive;

  String? get canonicalChannelId {
    final directId = id.trim();
    if (RegExp(r'^UC[A-Za-z0-9_-]{20,}$').hasMatch(directId)) {
      return directId;
    }
    final channelId = this.channelId?.trim();
    if (channelId != null &&
        RegExp(r'^UC[A-Za-z0-9_-]{20,}$').hasMatch(channelId)) {
      return channelId;
    }
    final uri = Uri.tryParse(url);
    if (uri != null) {
      final segments = uri.pathSegments;
      final channelIndex = segments.indexOf('channel');
      if (channelIndex >= 0 && channelIndex + 1 < segments.length) {
        final fromUrl = segments[channelIndex + 1].trim();
        if (RegExp(r'^UC[A-Za-z0-9_-]{20,}$').hasMatch(fromUrl)) {
          return fromUrl;
        }
      }
    }
    return null;
  }

  SonarTubeItem withResolvedTitle(String resolvedTitle) {
    final updated = resolvedTitle.trim();
    if (updated.isEmpty || updated == title) return this;
    return SonarTubeItem(
      kind: kind, id: id, title: updated, url: url,
      channel: channel, channelId: channelId, thumbnailUrl: thumbnailUrl,
      duration: duration, published: published, views: views,
      subscribers: subscribers, handle: handle, description: description,
      videoCount: videoCount, collectionType: collectionType, isLive: isLive,
    );
  }
}

class SonarTubePage {
  const SonarTubePage({
    required this.items,
    required this.page,
    this.nextToken,
  });

  final List<SonarTubeItem> items;
  final int page;
  final String? nextToken;

  bool get hasMore => nextToken != null && nextToken!.isNotEmpty;
}

class SonarTubeResolvedMedia {
  const SonarTubeResolvedMedia({
    required this.title,
    required this.audioUrl,
    this.videoUrl,
    this.channel,
    this.isLive = false,
    this.audioTracks = const [],
    this.selectedAudioTrackId,
    this.resolutionDiagnostic,
  });

  final String title;
  final String audioUrl;
  final String? videoUrl;
  final String? channel;
  final bool isLive;
  final List<MediaAudioTrack> audioTracks;
  final String? selectedAudioTrackId;
  final MediaResolutionDiagnostic? resolutionDiagnostic;

  static Future<SonarTubeResolvedMedia> diagnose(
    String source, String input, Future<SonarTubeResolvedMedia> Function() action,
  ) {
    final attempt = MediaResolveAttempt(source, input);
    return attempt.run(() async {
      final media = await action();
      return SonarTubeResolvedMedia(
        title: media.title, audioUrl: media.audioUrl, videoUrl: media.videoUrl,
        channel: media.channel, isLive: media.isLive, audioTracks: media.audioTracks,
        selectedAudioTrackId: media.selectedAudioTrackId,
        resolutionDiagnostic: attempt.issue(media.audioUrl, media.videoUrl),
      );
    });
  }
}


class SonarTubeComment {
  const SonarTubeComment({
    required this.id,
    required this.text,
    this.author,
    this.published,
    this.likes,
    this.authorChannelId,
    this.thumbnailUrl,
    this.replyCount = 0,
    this.pinned = false,
  });

  final String id;
  final String text;
  final String? author;
  final String? published;
  final String? likes;
  final String? authorChannelId;
  final String? thumbnailUrl;
  final int replyCount;
  final bool pinned;
}

class SonarTubeCommentsPage {
  const SonarTubeCommentsPage({
    required this.items,
    required this.page,
    this.nextToken,
  });

  final List<SonarTubeComment> items;
  final int page;
  final String? nextToken;

  bool get hasMore => nextToken != null && nextToken!.isNotEmpty;
}


class SonarTubePlaybackUnavailable implements Exception {
  const SonarTubePlaybackUnavailable(this.message, {this.regionBlocked = false});
  final String message;
  final bool regionBlocked;
  @override
  String toString() => message;
}

class SonarTubeNoPlayableFormat extends SonarTubePlaybackUnavailable {
  const SonarTubeNoPlayableFormat(super.message);

  static bool matchesServerCode(Object? code) =>
      const {'no_streaming_data', 'no_playable_stream', 'no_stream'}.contains(code);
}

class SonarTubeScheduledVideo implements Exception {
  const SonarTubeScheduledVideo(this.schedule);
  final String schedule;
}

class SonarTubeTranscriptUnavailableException implements Exception {
  const SonarTubeTranscriptUnavailableException();
}

class SonarTubeTranscriptLanguage {
  const SonarTubeTranscriptLanguage({required this.code, required this.name, required this.autoGenerated});
  final String code;
  final String name;
  final bool autoGenerated;
}

typedef _CaptionTrack = ({SonarTubeTranscriptLanguage language, Uri url});
typedef _CaptionSource = ({String id, String profile, List<_CaptionTrack> tracks});

class SonarTubeTranscript {
  const SonarTubeTranscript({
    required this.text,
    this.title,
    this.language,
    this.autoGenerated = false,
    this.paragraphs = const [],
  });

  final String text;
  final String? title;
  final String? language;
  final bool autoGenerated;
  final List<String> paragraphs;
}

class _SonarTubeDirectFormat {
  const _SonarTubeDirectFormat({
    required this.url,
    required this.hasVideo,
    required this.hasAudio,
    required this.progressive,
    required this.height,
    required this.bitrate,
  });

  final String url;
  final bool hasVideo;
  final bool hasAudio;
  final bool progressive;
  final int height;
  final int bitrate;
}

class SonarTubeService {
  static const String _channelNewestVideosParams = 'EgZ2aWRlb3PyBgQKAjoA';

  final Map<String, Map<SonarTubeChannelSort, String>>
      _channelSortContinuationCache =
      <String, Map<SonarTubeChannelSort, String>>{};
  final Map<String, Map<SonarTubeChannelSort, String>>
      _channelSortParamsCache = <String, Map<SonarTubeChannelSort, String>>{};

  static const _youtubeApiKey = 'AIzaSyA8eiZmM1FaDVjRy-df2KTyQ_vfUWA8808';
  static const _webClientVersion = '2.20260722.01.00';
  static const _androidClientVersion = '21.49.128';
  static const _androidUserAgent =
      'com.google.android.youtube/21.49.128 '
      '(Linux; U; Android 15; en_US; SM-S928B Build/AP3A.240905.015.A2) gzip';
  static final Uri _youtubeSearchEndpoint = Uri.parse(
    'https://www.youtube.com/youtubei/v1/search'
    '?prettyPrint=false&key=$_youtubeApiKey',
  );
  static final Uri _youtubeBrowseEndpoint = Uri.parse(
    'https://www.youtube.com/youtubei/v1/browse'
    '?prettyPrint=false&key=$_youtubeApiKey',
  );
  static final Uri _youtubeNextEndpoint = Uri.parse(
    'https://www.youtube.com/youtubei/v1/next'
    '?prettyPrint=false&key=$_youtubeApiKey',
  );
  static final Uri _youtubePlayerEndpoint = Uri.parse(
    'https://www.youtube.com/youtubei/v1/player'
    '?prettyPrint=false&key=$_youtubeApiKey',
  );
  static const _compiledClientToken = String.fromEnvironment(
    'SONARPAD_ROUTE_CLIENT_TOKEN',
  );

  SonarTubeService({
    http.Client? client,
    Uri? endpoint,
    String? clientToken,
    bool enableDirectNavigation = true,
  }) : _client = client ?? http.Client(),
       endpoint =
           endpoint ?? Uri.parse('https://sonarpad.com/api/youtube_resolve.php'),
       _clientToken = clientToken ?? _compiledClientToken,
       _directNavigationEnabled = enableDirectNavigation;

  final http.Client _client;
  final Uri endpoint;
  final String _clientToken;
  final bool _directNavigationEnabled;
  String _youtubeLanguage = 'it';
  String _youtubeRegion = 'IT';
  String? _playerVisitorData;
  static const _playerProfiles = ['VISIONOS', 'ANDROID', 'ANDROID_VR', 'IOS_PRODUCER'];
  _CaptionSource? _pendingCaptions;

  AppLocalizations get _strings => lookupSupportedAppLocalizations(
        _youtubeLanguage,
        fallbackLanguage: 'it',
      );

  void setLocaleName(String localeName) {
    final normalized = localeName.replaceAll('-', '_').toLowerCase();
    if (normalized == 'cs') {
      _youtubeLanguage = 'cs';
      _youtubeRegion = 'CZ';
    } else if (normalized == 'de') {
      _youtubeLanguage = 'de';
      _youtubeRegion = 'DE';
    } else if (normalized == 'nl' || normalized.startsWith('nl_')) {
      _youtubeLanguage = 'nl';
      _youtubeRegion = 'NL';
    } else if (normalized == 'en') {
      _youtubeLanguage = 'en';
      _youtubeRegion = 'US';
    } else if (normalized == 'es') {
      _youtubeLanguage = 'es';
      _youtubeRegion = 'ES';
    } else if (normalized == 'fr') {
      _youtubeLanguage = 'fr';
      _youtubeRegion = 'FR';
    } else if (normalized == 'pl') {
      _youtubeLanguage = 'pl';
      _youtubeRegion = 'PL';
    } else if (normalized == 'pt') {
      _youtubeLanguage = 'pt-PT';
      _youtubeRegion = 'PT';
    } else if (normalized == 'pt_br') {
      _youtubeLanguage = 'pt-BR';
      _youtubeRegion = 'BR';
    } else if (normalized == 'uk') {
      _youtubeLanguage = 'uk';
      _youtubeRegion = 'UA';
    } else if (normalized == 'ro' || normalized.startsWith('ro_')) {
      _youtubeLanguage = 'ro';
      _youtubeRegion = 'RO';
    } else if (normalized == 'tr' || normalized.startsWith('tr_')) {
      _youtubeLanguage = 'tr';
      _youtubeRegion = 'TR';
    } else if (normalized == 'zh' || normalized == 'zh_cn') {
      _youtubeLanguage = 'zh-CN';
      _youtubeRegion = 'CN';
    } else {
      _youtubeLanguage = 'it';
      _youtubeRegion = 'IT';
    }
  }

  Future<SonarTubePage> search(
    String query, {
    SonarTubeSearchType type = SonarTubeSearchType.all,
    String? token,
    int page = 1,
  }) async {
    final visited = <String>{?token};
    var result = await _searchPage(query, type: type, token: token, page: page);
    if (type != SonarTubeSearchType.courses && type != SonarTubeSearchType.podcasts) {
      return result;
    }
    for (var attempt = 0; attempt < 2 && result.items.isEmpty && result.hasMore; attempt++) {
      if (!visited.add(result.nextToken!)) break;
      result = await _searchPage(query, type: type, token: result.nextToken, page: result.page + 1);
    }
    return result;
  }

  Future<SonarTubePage> _searchPage(
    String query, {
    SonarTubeSearchType type = SonarTubeSearchType.all,
    String? token,
    int page = 1,
  }) async {
    final trimmedQuery = query.trim();
    final fallbackQuery = <String, String>{
      'hl': _youtubeLanguage,
      'gl': _youtubeRegion,
      'q': trimmedQuery,
      'type': _searchRequestType(type),
      'format': 'json',
      if (token != null && token.isNotEmpty) 'token': token,
      'page': '$page',
    };
    final result = !_directNavigationEnabled
        ? await _loadServerPage(fallbackQuery)
        : await _loadNavigationPage(
            operation: 'search',
            direct: () => _searchDirect(
              trimmedQuery,
              type: type,
              token: token,
              page: page,
            ),
            fallbackQuery: fallbackQuery,
          );
    final playableResult = _filterUnplayableVideoEntries(result);
    if (type == SonarTubeSearchType.all) return playableResult;
    // Apply the requested kind to both providers. YouTube may return an
    // unrelated shelf alongside a filtered search, and the server fallback
    // must not reintroduce those entries either.
    return SonarTubePage(
      items: playableResult.items
          .where((item) => _matchesSearchType(item, type))
          .toList(growable: false),
      page: playableResult.page,
      nextToken: playableResult.nextToken,
    );
  }

  String _searchRequestType(SonarTubeSearchType type) => switch (type) {
    SonarTubeSearchType.all => 'all',
    SonarTubeSearchType.videos => 'video',
    SonarTubeSearchType.playlists => 'playlist',
    SonarTubeSearchType.channels => 'channel',
    SonarTubeSearchType.courses => 'course',
    SonarTubeSearchType.podcasts => 'podcast',
  };

  bool _matchesSearchType(SonarTubeItem item, SonarTubeSearchType type) =>
      switch (type) {
        SonarTubeSearchType.all => true,
        SonarTubeSearchType.videos => item.kind == SonarTubeItemKind.video,
        SonarTubeSearchType.playlists =>
          item.kind == SonarTubeItemKind.playlist,
        SonarTubeSearchType.channels => item.kind == SonarTubeItemKind.channel,
        SonarTubeSearchType.courses => item.kind == SonarTubeItemKind.playlist && item.collectionType == 'course',
        SonarTubeSearchType.podcasts => item.kind == SonarTubeItemKind.playlist && item.collectionType == 'podcast',
      };

  Future<SonarTubePage> browse(
    SonarTubeItem collection, {
    String? token,
    int page = 1,
    SonarTubeChannelSort channelSort = SonarTubeChannelSort.newest,
  }) async {
    if (collection.kind == SonarTubeItemKind.video) {
      throw ArgumentError(_strings.sonarTubeServiceNotCollection);
    }
    final seedVideoId = _mixSeedVideoId(collection);
    final fallbackQuery = <String, String>{
      'hl': _youtubeLanguage,
      'gl': _youtubeRegion,
      'browse': collection.kind == SonarTubeItemKind.channel
          ? collection.canonicalChannelId ?? collection.id : collection.id,
      'kind': collection.kind.name,
      'title': collection.title,
      'format': 'json',
      if (seedVideoId != null && seedVideoId.isNotEmpty) 'seed': seedVideoId,
      if (token != null && token.isNotEmpty) 'token': token,
      'page': '$page',
      if (collection.kind == SonarTubeItemKind.channel)
        'sort': channelSort.name,
    };
    final result = !_directNavigationEnabled
        ? await _loadServerPage(fallbackQuery)
        : await _loadNavigationPage(
            operation: 'browse:${collection.kind.name}',
            direct: () => _browseDirect(
              collection,
              token: token,
              page: page,
              seedVideoId: seedVideoId,
              channelSort: channelSort,
            ),
            fallbackQuery: fallbackQuery,
          );
    // Collections contain playable videos. Apply the same validity rule to
    // channels, playlists and mixes, including the server fallback, so no
    // navigation path can reintroduce entries that the player cannot open.
    return _filterUnplayableVideoEntries(result, videosOnly: true);
  }

  Future<SonarTubePage> channelPlaylists(
    SonarTubeItem channel, {
    String? token,
    int page = 1,
  }) async {
    if (channel.kind != SonarTubeItemKind.channel) {
      throw ArgumentError('channel_required');
    }
    return _loadServerPage({
      'hl': _youtubeLanguage,
      'gl': _youtubeRegion,
      'browse': channel.canonicalChannelId ?? channel.id,
      'kind': 'channel_playlists',
      'title': channel.title,
      'format': 'json',
      if (token != null && token.isNotEmpty) 'token': token,
      'page': '$page',
    });
  }

  Future<SonarTubePage> channelCourses(
    SonarTubeItem channel, {
    String? token,
    int page = 1,
  }) async {
    if (channel.kind != SonarTubeItemKind.channel) {
      throw ArgumentError('channel_required');
    }
    return _loadServerPage({
      'hl': _youtubeLanguage,
      'gl': _youtubeRegion,
      'browse': channel.canonicalChannelId ?? channel.id,
      'kind': 'channel_courses',
      'title': channel.title,
      'format': 'json',
      if (token != null && token.isNotEmpty) 'token': token,
      'page': '$page',
    });
  }

  Future<SonarTubePage> channelPodcasts(
    SonarTubeItem channel, {
    String? token,
    int page = 1,
  }) async {
    if (channel.kind != SonarTubeItemKind.channel) {
      throw ArgumentError('channel_required');
    }
    return _loadServerPage({
      'hl': _youtubeLanguage,
      'gl': _youtubeRegion,
      'browse': channel.canonicalChannelId ?? channel.id,
      'kind': 'channel_podcasts',
      'title': channel.title,
      'format': 'json',
      if (token != null && token.isNotEmpty) 'token': token,
      'page': '$page',
    });
  }

  Future<SonarTubePage> channelShorts(
    SonarTubeItem channel, {
    String? token,
    int page = 1,
  }) async {
    if (channel.kind != SonarTubeItemKind.channel) {
      throw ArgumentError('channel_required');
    }
    return _loadServerPage({
      'hl': _youtubeLanguage,
      'gl': _youtubeRegion,
      'browse': channel.canonicalChannelId ?? channel.id,
      'kind': 'channel_shorts',
      'title': channel.title,
      'format': 'json',
      if (token != null && token.isNotEmpty) 'token': token,
      'page': '$page',
    });
  }

  Future<String> videoDescription(SonarTubeItem item) async {
    if (item.kind != SonarTubeItemKind.video) {
      throw ArgumentError('video_required');
    }
    final data = await _request({
      'url': item.url.isEmpty ? item.id : item.url,
      'metadata': '1',
      'format': 'json',
    });
    final description = data['description'];
    return description is String
        ? description
        : description?.toString() ?? '';
  }

  String? _mixSeedVideoId(SonarTubeItem collection) {
    if (collection.kind != SonarTubeItemKind.playlist ||
        !collection.id.startsWith('RD')) {
      return null;
    }
    final uri = Uri.tryParse(collection.url);
    final seed = uri?.queryParameters['v'];
    if (seed != null && RegExp(r'^[A-Za-z0-9_-]{11}$').hasMatch(seed)) {
      return seed;
    }
    if (collection.id.length == 13) {
      final derived = collection.id.substring(2);
      if (RegExp(r'^[A-Za-z0-9_-]{11}$').hasMatch(derived)) {
        return derived;
      }
    }
    return null;
  }

  Future<SonarTubeResolvedMedia> resolve(SonarTubeItem item) {
    if (item.kind != SonarTubeItemKind.video) {
      throw ArgumentError(_strings.sonarTubeServiceOnlyVideo);
    }
    return resolveUrl(
      item.url.isEmpty ? item.id : item.url,
      fallbackTitle: item.title,
      fallbackChannel: item.channel,
      fallbackLive: item.isLive,
    );
  }

  /// A player failure can be a CDN routing failure even when InnerTube says
  /// OK. Resolve through the server so recovery does not repeat the same route.
  Future<SonarTubeResolvedMedia> recoverPlayback(SonarTubeItem item) async {
    if (item.kind != SonarTubeItemKind.video) {
      throw ArgumentError(_strings.sonarTubeServiceOnlyVideo);
    }
    await AppLogger.log('SonarTube playback recovery id=${item.id} provider=server');
    Future<SonarTubeResolvedMedia> request() => _resolveUrlServer(
      item.url.isEmpty ? item.id : item.url,
      fallbackTitle: item.title, fallbackChannel: item.channel, fallbackLive: item.isLive, preferHls: true,
    ).timeout(const Duration(seconds: 30));
    late SonarTubeResolvedMedia media;
    try {
      media = await request();
    } on TimeoutException {
      await AppLogger.log('SonarTube HLS recovery timed out; retrying once');
      media = await request();
    }
    await AppLogger.log('SonarTube playback recovery resolved id=${item.id} '
        'audioHost=${Uri.tryParse(media.audioUrl)?.host} '
        'videoHost=${Uri.tryParse(media.videoUrl ?? media.audioUrl)?.host}');
    return media;
  }

  Future<SonarTubeResolvedMedia> recoverPlaybackWithFormatFallback(SonarTubeItem item) async {
    try {
      return await recoverPlayback(item);
    } on SonarTubeNoPlayableFormat {
      // A playable audio or video stream may exist without an HLS rendition.
      return resolve(item);
    }
  }

  Future<SonarTubeResolvedMedia> resolveForPlayback(SonarTubeItem item) async {
    try {
      return await resolve(item);
    } on SonarTubeNoPlayableFormat {
      return recoverPlayback(item);
    }
  }

  Future<SonarTubeResolvedMedia> resolveUrl(
    String url, {
    required String fallbackTitle,
    String? fallbackChannel,
    bool fallbackLive = false,
  }) async {
    final trimmedUrl = url.trim();
    if (trimmedUrl.isEmpty) {
      throw ArgumentError.value(url, 'url');
    }

    SonarTubePlaybackUnavailable? directReason;
    if (_directNavigationEnabled) {
      final videoId = _youtubeVideoIdFromInput(trimmedUrl);
      if (videoId != null) {
        try {
          final media = await _resolveDirectPlayer(
            videoId,
            fallbackTitle: fallbackTitle,
            fallbackChannel: fallbackChannel,
          );
          await AppLogger.log(
            'SonarTube resolve direct InnerTube ok id=$videoId '
            'separate=${media.videoUrl != null}',
          );
          return media;
        } on SonarTubeScheduledVideo {
          rethrow;
        } catch (error) {
          if (error is SonarTubePlaybackUnavailable) {
            if (error.regionBlocked) rethrow;
            directReason = error;
          }
          await AppLogger.log(
            'SonarTube resolve direct InnerTube failed id=$videoId '
            'error=$error; fallback=server',
          );
        }
      }
    }

    try {
      return await _resolveUrlServer(trimmedUrl, fallbackTitle: fallbackTitle,
          fallbackChannel: fallbackChannel, fallbackLive: fallbackLive);
    } catch (error) {
      if (error is SonarTubePlaybackUnavailable && error.regionBlocked) rethrow;
      if (directReason != null) throw directReason;
      rethrow;
    }
  }

  SonarTubePlaybackUnavailable _playbackUnavailable(String reason) {
    final text = reason.toLowerCase();
    final regionBlocked = const [
      'in your country', 'in deinem land', 'in ihrem land', 'nel tuo paese',
      'dans votre pays', 'en tu país', 'en tu pais', 'no seu país',
      'w twoim kraju', 'w twojej lokalizacji', 've vaší zemi', 'у вашій країні',
      'în țara ta', 'in jouw land', 'in je land', 'ülkenizde', '所在的国家', '所在国家',
    ].any(text.contains);
    return SonarTubePlaybackUnavailable(
      regionBlocked ? _strings.cinemaTrailerRegion : reason,
      regionBlocked: regionBlocked,
    );
  }

  Future<SonarTubeResolvedMedia> _resolveUrlServer(
    String url, {
    required String fallbackTitle,
    String? fallbackChannel,
    bool fallbackLive = false,
    bool preferHls = false,
  }) => SonarTubeResolvedMedia.diagnose(
    preferHls ? 'hls_refresh' : endpoint.path.contains('youtube_music') ? 'php_music' : 'php_video',
    _youtubeVideoIdFromInput(url) ?? 'unknown',
    () => _resolveUrlServerUntraced(url, fallbackTitle: fallbackTitle,
      fallbackChannel: fallbackChannel, fallbackLive: fallbackLive, preferHls: preferHls),
  );

  Future<SonarTubeResolvedMedia> _resolveUrlServerUntraced(
    String url, {
    required String fallbackTitle,
    String? fallbackChannel,
    bool fallbackLive = false,
    bool preferHls = false,
  }) async {
    final data = await _request({
      'url': url,
      'quality': 'best',
      'prefer': preferHls ? 'hls' : 'auto',
      'format': 'json',
    });

    final stream = _string(data['stream']);
    final streamVideo = _string(data['stream_video']);
    final streamAudio = _string(data['stream_audio']);
    if (stream == null) {
      throw SonarTubeNoPlayableFormat(_strings.cinemaNoPlayableFormat);
    }

    final hasSeparateStreams =
        streamVideo != null && streamAudio != null && stream == streamVideo;
    return SonarTubeResolvedMedia(
      title: _string(data['title']) ?? fallbackTitle,
      channel: _string(data['channel']) ?? fallbackChannel,
      audioUrl: hasSeparateStreams ? streamAudio : stream,
      audioTracks: MediaAudioTrack.fromServer(data['audio_tracks']),
      selectedAudioTrackId: _string(data['selected_audio_track_id']),
      videoUrl: hasSeparateStreams ? streamVideo : null,
      isLive: switch (data['live_status']) {
        'is_live' => true,
        'was_live' || 'post_live' || 'not_live' => false,
        _ when _isFixedYoutubeFile(stream) => false,
        _ => data['is_live'] == true || data['isLive'] == true ||
            data['live'] == true ||
            (data['is_live'] == null && data['isLive'] == null &&
                data['live'] == null && data['live_status'] == null &&
                (fallbackLive || (Uri.tryParse(stream)?.path.toLowerCase().endsWith('.m3u8') ?? false))),
      },
    );
  }

  // Older resolvers also mark archived broadcasts as live. A finite
  // Googlevideo VOD file can be resumed even if it originated as a live event.
  static bool _isFixedYoutubeFile(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null || !uri.host.endsWith('.googlevideo.com') ||
        uri.queryParameters['source'] != 'youtube') {
      return false;
    }
    final duration = double.tryParse(uri.queryParameters['dur'] ?? '');
    return duration != null && duration.isFinite && duration > 0;
  }

  Future<SonarTubeResolvedMedia> _resolveDirectPlayer(
    String videoId, {
    required String fallbackTitle,
    String? fallbackChannel,
  }) async {
    Object? lastError;
    for (final profile in _playerProfiles) {
      final attempts = profile == 'VISIONOS' ? 2 : 1;
      for (var attempt = 1; attempt <= attempts; attempt++) {
        try {
          return await SonarTubeResolvedMedia.diagnose(
            'direct_${profile.toLowerCase()}', videoId, () {
              MediaResolveAttempt.current?.record('player_attempt', {
                'profile': profile,
                'attempt': attempt,
              });
              return _resolveDirectPlayerUntraced(videoId,
                clientName: profile, alternativeAudio: profile == 'VISIONOS',
                fallbackTitle: fallbackTitle, fallbackChannel: fallbackChannel);
            });
        } on SonarTubeScheduledVideo {
          rethrow;
        } catch (error) {
          if (error is SonarTubePlaybackUnavailable && error.regionBlocked) rethrow;
          lastError = error;
          await AppLogger.log('SonarTube $profile player failed id=$videoId '
              'attempt=$attempt error=$error');
          if (error is _InnerTubeHttpFailure &&
              error.statusCode < 500 && error.statusCode != 408) {
            break;
          }
        }
      }
    }
    throw lastError!;
  }

  Future<SonarTubeResolvedMedia> _resolveDirectPlayerUntraced(
    String videoId, {
    required String fallbackTitle,
    String? fallbackChannel,
    bool alternativeAudio = false,
    String? clientName,
  }) async {
    final data = await _playerDataDirect(videoId,
        alternativeAudio: alternativeAudio, clientName: clientName,
        retryWithVisitor: false);
    final playability = _asMap(data['playabilityStatus']);
    final status = _string(playability?['status']);
    if (status != 'OK') {
      final reason = _string(playability?['reason']) ??
          _youtubeText(playability?['messages']);
      // YouTube already localizes the countdown using the player request's hl.
      if (reason.isNotEmpty &&
          (status == 'LIVE_STREAM_OFFLINE' ||
              RegExp(r'^premi[èe]res?\s', caseSensitive: false).hasMatch(reason))) {
        throw SonarTubeScheduledVideo(reason.trim().replaceFirst(RegExp(r'[.。]+$'), ''));
      }
      if (status == 'UNPLAYABLE') {
        final renderer = _asMap(_asMap(playability?['errorScreen'])?['playerErrorMessageRenderer']);
        final subreason = _youtubeText(renderer?['subreason']).trim();
        if (subreason.isNotEmpty || reason.isNotEmpty) {
          throw _playbackUnavailable(subreason.isEmpty ? reason : subreason);
        }
      }
      throw FormatException(
        reason.isEmpty ? 'youtube_not_playable' : reason,
      );
    }

    final streaming = _asMap(data['streamingData']);
    if (streaming == null) {
      throw const FormatException('youtube_no_streaming_data');
    }

    final formats = _directPlayableFormats(streaming);
    var audioTracks = MediaAudioTrack.fromYouTube(streaming);
    String? audioManifest;
    final preferredAudioId = _originalAudioTrackId(streaming);
    final declaredTracks = _asList(streaming['adaptiveFormats'])
        .map((value) => _string(_asMap(_asMap(value)?['audioTrack'])?['id']))
        .whereType<String>().toSet();
    if (declaredTracks.length > 1) {
      try {
        // Android adaptive URLs can be listed but reject playback (HTTP 403).
        // Keep the main stream and obtain the same track IDs with a media
        // profile that supports them, retaining YouTube's visitor context.
        final alternative = (alternativeAudio || clientName == 'IOS_PRODUCER') && audioTracks.isNotEmpty
            ? data : await _playerDataDirect(videoId,
          alternativeAudio: true,
          visitorData: _string(_asMap(data['responseContext'])?['visitorData']));
        final alternativeStreaming = _asMap(alternative['streamingData']);
        if (_string(_asMap(alternative['videoDetails'])?['videoId']) == videoId &&
            alternativeStreaming != null) {
          final tracks = MediaAudioTrack.fromYouTube(alternativeStreaming);
          if (tracks.isNotEmpty && tracks.length >= audioTracks.length) {
            audioTracks = tracks;
          }
          final manifest = _string(alternativeStreaming['hlsManifestUrl']);
          audioManifest = manifest;
        }
      } catch (_) {
        await AppLogger.log('SonarTube: alternate audio profile unavailable');
      }
    }
    await AppLogger.log('SonarTube: audio tracks available=${audioTracks.length} '
        'declared=${declaredTracks.length} id=$videoId');
    final progressive = formats
        .where((format) => format.progressive)
        .toList(growable: false)
      ..sort(_compareDirectVideoFormats);
    final videoOnly = formats
        .where((format) => format.hasVideo && !format.hasAudio)
        .toList(growable: false)
      ..sort(_compareDirectVideoFormats);
    final audioOnly = formats
        .where((format) => format.hasAudio && !format.hasVideo)
        .toList(growable: false)
      ..sort(_compareDirectAudioFormats);

    final details = _asMap(data['videoDetails']);
    final microformat = _asMap(data['microformat']);
    final playerMicroformat = _asMap(microformat?['playerMicroformatRenderer']);
    final liveDetails = _asMap(playerMicroformat?['liveBroadcastDetails']);
    final isLive = details?['isLive'] == true ||
        details?['isLiveContent'] == true ||
        liveDetails?['isLiveNow'] == true;
    final liveNow = liveDetails?['isLiveNow'];
    final detailsLive = details?['isLive'];
    final hls = _string(streaming['hlsManifestUrl']) ?? audioManifest;

    String? audioUrl;
    String? videoUrl;
    String? hlsTrackId;
    if (!isLive && hls != null) {
      try {
        final response = await _client.get(Uri.parse(hls)).timeout(const Duration(seconds: 4));
        if (response.statusCode == 200) {
          audioTracks = await _withHlsAudioTracks(audioTracks, hls, playlist: response.body);
          final selected = _selectHlsStreams(hls, response.body, preferredAudioId);
          if (selected != null) {
            audioUrl = selected.audio;
            videoUrl = selected.video;
            hlsTrackId = selected.trackId;
          }
        }
      } catch (error) {
        await AppLogger.log('SonarTube HLS selection failed id=$videoId: $error');
      }
    }
    if (audioUrl != null) {
      // Matched HLS playlists support seeking without large MP4 range reads.
    } else if (isLive && hls != null) {
      audioUrl = hls;
    } else if (progressive.isNotEmpty) {
      audioUrl = progressive.first.url;
      final original = audioTracks.where((track) => track.id == preferredAudioId).firstOrNull;
      final explicitOriginal = _asList(streaming['adaptiveFormats']).map(_asMap)
          .map((format) => _asMap(format?['audioTrack']))
          .any((track) => track?['id'] == preferredAudioId &&
              (track?['isAutoDubbed'] == false ||
               (_string(track?['displayName']) ?? '').toLowerCase().contains('original')));
      if (original != null && explicitOriginal) {
        videoUrl = audioUrl;
        audioUrl = original.url;
      }
    } else if (videoOnly.isNotEmpty && audioOnly.isNotEmpty) {
      videoUrl = videoOnly.first.url;
      audioUrl = audioTracks.where((track) => track.id == preferredAudioId)
          .firstOrNull?.url ?? audioOnly.first.url;
    } else if (videoOnly.isNotEmpty) {
      // Mantiene lo stesso comportamento del resolver PHP quando e'
      // disponibile soltanto un URL video riproducibile.
      audioUrl = videoOnly.first.url;
    } else if (audioOnly.isNotEmpty) {
      audioUrl = audioTracks.where((track) => track.id == preferredAudioId)
          .firstOrNull?.url ?? audioOnly.first.url;
    } else if (hls != null) {
      audioUrl = hls;
    }

    if (audioUrl == null) {
      throw const FormatException('youtube_no_direct_stream');
    }

    final playbackIsLive = liveNow is bool
        ? liveNow
        : liveDetails?['endTimestamp'] != null
            ? false
            : detailsLive is bool
                ? detailsLive
                : isLive && !_isFixedYoutubeFile(audioUrl);
    // The playing codec can differ from the AAC variant offered in the picker.
    // A progressive stream can contain the original language even when a
    // dubbed adaptive track is marked audioIsDefault. Only identify the track
    // from the stream actually loaded; otherwise leave the selection unknown
    // so choosing that default language still loads its own audio URL.
    final playingTrackId = [
        ..._asList(streaming['formats']),
        ..._asList(streaming['adaptiveFormats']),
      ]
        .map(_asMap).where((format) => format?['url'] == audioUrl)
        .map((format) => _string(_asMap(format?['audioTrack'])?['id']))
        .whereType<String>().firstOrNull;
    return SonarTubeResolvedMedia(
      title: _string(details?['title']) ?? fallbackTitle,
      channel: _string(details?['author']) ?? fallbackChannel,
      audioUrl: audioUrl,
      videoUrl: videoUrl,
      audioTracks: playbackIsLive ? const [] : audioTracks,
      selectedAudioTrackId: hlsTrackId ?? playingTrackId ?? audioTracks.where((track) =>
          track.url == audioUrl || track.fallbackUrls.contains(audioUrl))
          .firstOrNull?.id,
      // isLiveContent also describes archived broadcasts; an explicit
      // isLiveNow/isLive=false or endTimestamp keeps recordings eligible.
      isLive: playbackIsLive,
    );
  }

  List<_SonarTubeDirectFormat> _directPlayableFormats(
    Map<String, dynamic> streaming,
  ) {
    final formats = <_SonarTubeDirectFormat>[];
    for (final key in const ['formats', 'adaptiveFormats']) {
      for (final raw in _asList(streaming[key])) {
        final format = _asMap(raw);
        if (format == null) continue;
        final url = _string(format['url']);
        if (url == null) {
          // Come il PHP stabile: niente decipher JS nel client. Se YouTube
          // restituisce soltanto cipher, l'intero resolve torna al server.
          continue;
        }
        final mimeType = _string(format['mimeType']) ?? '';
        final width = _int(format['width']);
        final height = _int(format['height']) ?? 0;
        final bitrate = _int(format['bitrate']) ??
            _int(format['averageBitrate']) ??
            0;
        final hasVideo = mimeType.startsWith('video/') ||
            width != null ||
            format['qualityLabel'] != null;
        final hasAudio = mimeType.startsWith('audio/') ||
            format['audioQuality'] != null ||
            format['audioSampleRate'] != null;
        final itag = _int(format['itag']);
        final progressive =
            (hasVideo &&
                hasAudio &&
                format['audioQuality'] != null &&
                width != null) ||
            const {18, 22, 37, 38}.contains(itag);
        formats.add(
          _SonarTubeDirectFormat(
            url: url,
            hasVideo: hasVideo,
            hasAudio: hasAudio,
            progressive: progressive,
            height: height,
            bitrate: bitrate,
          ),
        );
      }
    }
    return formats;
  }

  int _compareDirectVideoFormats(
    _SonarTubeDirectFormat a,
    _SonarTubeDirectFormat b,
  ) {
    final byHeight = b.height.compareTo(a.height);
    return byHeight != 0 ? byHeight : b.bitrate.compareTo(a.bitrate);
  }

  int _compareDirectAudioFormats(
    _SonarTubeDirectFormat a,
    _SonarTubeDirectFormat b,
  ) => b.bitrate.compareTo(a.bitrate);

  String? youtubeVideoIdFromInput(String input) => _youtubeVideoIdFromInput(input);

  String? _youtubeVideoIdFromInput(String input) {
    final value = input.trim();
    final idPattern = RegExp(r'^[A-Za-z0-9_-]{11}$');
    if (idPattern.hasMatch(value)) return value;

    var normalized = value;
    if (!RegExp(r'^https?://', caseSensitive: false).hasMatch(normalized)) {
      normalized = 'https://${normalized.replaceFirst(RegExp(r'^/+'), '')}';
    }
    final uri = Uri.tryParse(normalized);
    if (uri == null || uri.host.isEmpty) return null;
    final host = uri.host.toLowerCase().replaceFirst(RegExp(r'^www\.'), '');
    final allowed = host == 'youtube.com' ||
        host == 'm.youtube.com' ||
        host == 'music.youtube.com' ||
        host == 'youtube-nocookie.com' ||
        host == 'youtu.be' ||
        host.endsWith('.youtube.com') ||
        host.endsWith('.youtube-nocookie.com');
    if (!allowed) return null;

    if (host == 'youtu.be') {
      final id = uri.pathSegments.isEmpty ? '' : uri.pathSegments.first;
      return idPattern.hasMatch(id) ? id : null;
    }

    final queryId = uri.queryParameters['v'];
    if (queryId != null && idPattern.hasMatch(queryId)) return queryId;
    final segments = uri.pathSegments;
    if (segments.length >= 2 &&
        const {'shorts', 'embed', 'live', 'v'}.contains(segments[0]) &&
        idPattern.hasMatch(segments[1])) {
      return segments[1];
    }
    return null;
  }


  Future<SonarTubeItem> channelForVideo(SonarTubeItem item) async {
    if (item.kind != SonarTubeItemKind.video) {
      throw ArgumentError('video_required');
    }
    var channelId = item.channelId;
    var channelTitle = item.channel;
    if (channelId == null || channelId.isEmpty) {
      if (_directNavigationEnabled) {
        try {
          final data = await _playerMetadataDirect(item.id);
          channelId = _string(data['channelId']);
          channelTitle = _string(data['author']) ?? channelTitle;
        } catch (_) {
          // Il resolver server resta il fallback anche per l'apertura del
          // canale quando il risultato video non contiene già il channelId.
        }
      }
      if (channelId == null || channelId.isEmpty) {
        final data = await _request({
          'url': item.url.isEmpty ? item.id : item.url,
          'metadata': '1',
          'format': 'json',
        });
        channelId = _string(data['channel_id']);
        channelTitle = _string(data['channel']) ?? channelTitle;
      }
    }
    if (channelId == null || channelId.isEmpty) {
      throw const FormatException('channel_unavailable');
    }
    return SonarTubeItem(
      kind: SonarTubeItemKind.channel,
      id: channelId,
      title: channelTitle ?? item.channel ?? item.title,
      url: Uri.https('www.youtube.com', '/channel/$channelId').toString(),
      channel: channelTitle,
    );
  }

  Future<SonarTubeItem> refreshChannelMetadata(SonarTubeItem item) async {
    if (item.kind != SonarTubeItemKind.channel) {
      throw ArgumentError('channel_required');
    }
    if (_hasCompleteChannelMetadata(item)) return item;

    SonarTubeItem? refreshed;
    if (_directNavigationEnabled) {
      try {
        final data = await _searchInnerTube(item.title, type: 'channel');
        refreshed = _exactChannelFromItems(
          _extractNavigationItems(data),
          item.id,
          reference: item,
        );
      } catch (error) {
        await AppLogger.log(
          'SonarTube: channel metadata direct refresh failed id=${item.id} '
          'error=$error',
        );
      }
    }

    if (refreshed == null) {
      try {
        final page = await _loadServerPage({
          'hl': _youtubeLanguage,
          'gl': _youtubeRegion,
          'q': item.title,
          'type': 'channel',
          'format': 'json',
          'page': '1',
        });
        refreshed = _exactChannelFromItems(page.items, item.id, reference: item);
      } catch (error) {
        await AppLogger.log(
          'SonarTube: channel metadata server refresh failed id=${item.id} '
          'error=$error',
        );
      }
    }

    if (refreshed == null) return item;
    return _mergeChannelMetadata(item, refreshed);
  }

  bool _hasCompleteChannelMetadata(SonarTubeItem item) =>
      item.canonicalChannelId != null &&
      (item.handle?.trim().isNotEmpty ?? false) &&
      (item.subscribers?.trim().isNotEmpty ?? false);

  SonarTubeItem? _exactChannelFromItems(
    Iterable<SonarTubeItem> items,
    String channelId, {
    SonarTubeItem? reference,
  }) {
    String? handleOf(SonarTubeItem item) {
      final segments = Uri.tryParse(item.url)?.pathSegments ?? const <String>[];
      final handle = item.handle ?? (item.id.startsWith('@') ? item.id :
          (segments.isNotEmpty && segments.first.startsWith('@') ? segments.first : null));
      final normalized = handle?.trim().toLowerCase().replaceFirst(RegExp(r'^/?@'), '');
      return normalized == null || normalized.isEmpty ? null : normalized;
    }
    final expectedHandle = reference == null ? null : handleOf(reference);
    for (final candidate in items) {
      if (candidate.kind == SonarTubeItemKind.channel &&
          (candidate.id == channelId ||
              (reference?.canonicalChannelId != null && candidate.canonicalChannelId == reference!.canonicalChannelId) ||
              (reference?.canonicalChannelId == null && expectedHandle != null && handleOf(candidate) == expectedHandle))) {
        return candidate;
      }
    }
    return null;
  }

  SonarTubeItem _mergeChannelMetadata(
    SonarTubeItem existing,
    SonarTubeItem refreshed,
  ) {
    String? prefer(String? newer, String? older) {
      final value = newer?.trim();
      return value != null && value.isNotEmpty ? value : older;
    }

    return SonarTubeItem(
      kind: SonarTubeItemKind.channel,
      id: existing.id,
      title: refreshed.title.trim().isNotEmpty
          ? refreshed.title
          : existing.title,
      url: prefer(refreshed.url, existing.url) ?? existing.url,
      channel: prefer(refreshed.channel, existing.channel),
      channelId: prefer(refreshed.canonicalChannelId, existing.channelId),
      thumbnailUrl: prefer(refreshed.thumbnailUrl, existing.thumbnailUrl),
      duration: existing.duration,
      published: existing.published,
      views: existing.views,
      subscribers: prefer(refreshed.subscribers, existing.subscribers),
      handle: prefer(refreshed.handle, existing.handle),
      description: prefer(refreshed.description, existing.description),
      isLive: existing.isLive,
    );
  }

  Future<SonarTubeCommentsPage> comments(
    SonarTubeItem item, {
    String? token,
    int page = 1,
  }) async {
    if (item.kind != SonarTubeItemKind.video) {
      throw ArgumentError('video_required');
    }
    final data = await _request({
      'hl': _youtubeLanguage,
      'gl': _youtubeRegion,
      'url': item.url.isEmpty ? item.id : item.url,
      'comments': '1',
      'format': 'json',
      if (token != null && token.isNotEmpty) 'token': token,
      'page': '$page',
    });
    final rawItems = data['items'] is List ? data['items'] as List : const [];
    final items = rawItems
        .whereType<Map>()
        .map((raw) => Map<String, dynamic>.from(raw))
        .map((raw) {
          final id = _string(raw['id']);
          final text = _string(raw['text']);
          if (id == null || text == null) return null;
          return SonarTubeComment(
            id: id,
            text: text,
            author: _string(raw['author']),
            published: _string(raw['published']),
            likes: _string(raw['likes']),
            authorChannelId: _string(raw['author_channel_id']),
            thumbnailUrl: _string(raw['thumbnail']),
            replyCount: _int(raw['reply_count']) ?? 0,
            pinned: raw['pinned'] == true,
          );
        })
        .whereType<SonarTubeComment>()
        .toList(growable: false);
    return SonarTubeCommentsPage(
      items: items,
      page: _int(data['page']) ?? page,
      nextToken: _string(data['next_token']),
    );
  }


  // Keep the response from the language picker until the user picks a track.
  Stream<_CaptionSource> _captionSources(SonarTubeItem item, {bool usePending = false}) async* {
    if (!_directNavigationEnabled) return;
    final id = _youtubeVideoIdFromInput(item.id) ?? _youtubeVideoIdFromInput(item.url);
    if (id == null) return;
    final pending = _pendingCaptions;
    _pendingCaptions = null;
    var start = 0;
    var playable = false;
    var found = false;
    if (usePending && pending != null && pending.id == id) {
      yield pending;
      if (pending.tracks.isEmpty) return;
      found = true;
      start = _playerProfiles.indexOf(pending.profile) + 1;
    }
    for (final profile in _playerProfiles.skip(start)) {
      try {
        final data = await _playerDataDirect(id, clientName: profile);
        final status = _asMap(data['playabilityStatus'])?['status'];
        if (status != 'OK') {
          unawaited(AppLogger.log('SonarTube captions id=$id profile=$profile status=$status'));
          continue;
        }
        playable = true;
        final captions = _asMap(data['captions']);
        final renderer = _asMap(captions?['playerCaptionsTracklistRenderer']);
        final tracks = <_CaptionTrack>[];
        for (final raw in _asList(renderer?['captionTracks']).whereType<Map>()) {
          final code = _string(raw['languageCode']);
          final uri = Uri.tryParse(_string(raw['baseUrl']) ?? '');
          if (code == null || code == 'live_chat' || raw['vssId'] == 'live_chat' ||
              uri == null || uri.scheme != 'https' ||
              !(uri.host == 'youtube.com' || uri.host.endsWith('.youtube.com'))) {
            continue;
          }
          tracks.add((url: uri, language: SonarTubeTranscriptLanguage(
            code: code, name: _nullableYoutubeText(raw['name']) ?? code,
            autoGenerated: raw['kind'] == 'asr',
          )));
        }
        unawaited(AppLogger.log('SonarTube captions id=$id profile=$profile tracks=${tracks.length}'));
        if (tracks.isNotEmpty) {
          found = true;
          yield (id: id, profile: profile, tracks: tracks);
        }
      } catch (error) {
        final reason = error is _InnerTubeHttpFailure ? error.statusCode : error.runtimeType;
        unawaited(AppLogger.log('SonarTube captions id=$id profile=$profile error=$reason'));
        if (error is _InnerTubeHttpFailure && error.statusCode == 429) return;
      }
    }
    // A playable video without tracks differs from a network failure.
    if (playable && !found) {
      yield (id: id, profile: _playerProfiles.last, tracks: const <_CaptionTrack>[]);
    }
  }

  Future<List<SonarTubeTranscriptLanguage>> transcriptLanguages(
    SonarTubeItem item, {required String preferredLanguage}) async {
    if (item.kind != SonarTubeItemKind.video) throw ArgumentError('video_required');
    final languages = <String, SonarTubeTranscriptLanguage>{};
    await for (final source in _captionSources(item)) {
      _pendingCaptions = source;
      for (final track in source.tracks) {
        final language = track.language;
        if (languages[language.code]?.autoGenerated != false) {
          languages[language.code] = language;
        }
      }
      break;
    }
    if (languages.isEmpty) {
      try {
        final data = await _request({
          'url': item.url.isEmpty ? item.id : item.url,
          'transcribe': '1', 'list_langs': '1', 'format': 'json',
        });
        for (final entry in _asList(data['languages']).whereType<Map>()) {
          final code = _string(entry['lang']);
          if (code == null) continue;
          languages.putIfAbsent(code, () => SonarTubeTranscriptLanguage(
            code: code, name: _string(entry['name']) ?? code,
            autoGenerated: entry['auto'] == true,
          ));
        }
      } catch (error) {
        // An unavailable language list must not block the transcript panel.
        unawaited(AppLogger.log('SonarTube caption list PHP id=${item.id} error=${error.runtimeType}'));
      }
    }
    String normalize(String value) => value.replaceAll('_', '-').toLowerCase();
    final preferred = normalize(preferredLanguage);
    int rank(SonarTubeTranscriptLanguage language) {
      final code = normalize(language.code);
      if (code == preferred) return 0;
      return code.split('-').first == preferred.split('-').first ? 1 : 2;
    }
    final result = languages.values.toList();
    final order = result.map((language) => language.code).toList();
    result.sort((a, b) {
      final priority = rank(a).compareTo(rank(b));
      return priority != 0 ? priority : order.indexOf(a.code).compareTo(order.indexOf(b.code));
    });
    return result;
  }

  Future<SonarTubeTranscript?> _readCaptions(
    _CaptionSource source, String languageCode, String title,
  ) async {
    final requested = languageCode.trim().toLowerCase().replaceAll('_', '-');
    final automatic = requested.isEmpty || requested == 'auto';
    final wanted = automatic ? _youtubeLanguage : requested;
    final matches = source.tracks.where((track) =>
        track.language.code.toLowerCase() == wanted);
    final choices = matches.isNotEmpty ? matches : source.tracks.where((track) =>
        track.language.code.toLowerCase().split('-').first == wanted.split('-').first);
    final tracks = choices.isEmpty && automatic ? source.tracks : choices;
    for (final track in [
      ...tracks.where((t) => !t.language.autoGenerated),
      ...tracks.where((t) => t.language.autoGenerated),
    ]) {
      final label = 'SonarTube transcript id=${source.id} profile=${source.profile} lang=${track.language.code}';
      try {
        final uri = track.url.replace(queryParameters: {...track.url.queryParameters, 'fmt': 'json3'});
        final response = await _client.get(uri).timeout(const Duration(seconds: 6));
        if (response.statusCode != 200 || response.bodyBytes.isEmpty) {
          unawaited(AppLogger.log('$label HTTP=${response.statusCode} bytes=${response.bodyBytes.length}'));
          if (response.statusCode == 429) throw const _InnerTubeHttpFailure(429);
          continue;
        }
        final data = _asMap(jsonDecode(utf8.decode(response.bodyBytes)));
        final pieces = <String>[];
        for (final event in _asList(data?['events']).whereType<Map>()) {
          final text = _asList(event['segs']).whereType<Map>()
              .map((segment) => segment['utf8']).whereType<String>()
              .join().replaceAll(RegExp(r'\s+'), ' ').trim();
          if (text.isNotEmpty) pieces.add(text);
        }
        unawaited(AppLogger.log('$label segments=${pieces.length}'));
        if (pieces.isEmpty) continue;
        return SonarTubeTranscript(
          text: pieces.join(' '), title: title, language: track.language.code,
          autoGenerated: track.language.autoGenerated,
          paragraphs: _groupTranscriptParagraphs(pieces),
        );
      } on _InnerTubeHttpFailure {
        rethrow;
      } catch (error) {
        unawaited(AppLogger.log('$label error=${error.runtimeType}'));
      }
    }
    return null;
  }

  Future<SonarTubeTranscript> transcribe(
    SonarTubeItem item, {
    String languageCode = 'auto',
  }) async {
    if (item.kind != SonarTubeItemKind.video) {
      throw ArgumentError('video_required');
    }
    var noCaptions = false;
    await for (final source in _captionSources(item, usePending: true)) {
      noCaptions = source.tracks.isEmpty;
      try {
        final direct = await _readCaptions(source, languageCode, item.title);
        if (direct != null) return direct;
      } on _InnerTubeHttpFailure {
        // A timedtext rate limit applies to all profiles on this device.
        break;
      }
    }
    Object? lastFailure;
    for (var attempt = 0; attempt < 2; attempt++) {
      try {
        final data = await _request(
          {
            'url': item.url.isEmpty ? item.id : item.url,
            'transcribe': '1',
            'timestamps': '1',
            'format': 'json',
            'lang': languageCode.trim().isEmpty ? 'auto' : languageCode.trim(),
          },
          allowApiError: true,
        );
        if (data['ok'] != true) {
          final error = _string(data['error']);
          if (error == 'no_captions' || error == 'no_track') {
            throw const SonarTubeTranscriptUnavailableException();
          }
          if (attempt == 0) {
            await Future<void>.delayed(const Duration(milliseconds: 250));
            continue;
          }
          if (error == 'empty_transcript') {
            throw const SonarTubeTranscriptUnavailableException();
          }
          throw Exception(error ?? 'transcript_failed');
        }
        final transcript = _string(data['transcript']);
        if (transcript == null || transcript.trim().isEmpty) {
          if (attempt == 0) {
            await Future<void>.delayed(const Duration(milliseconds: 250));
            continue;
          }
          throw const SonarTubeTranscriptUnavailableException();
        }
        final segmentTexts = (data['lines'] is List
                ? data['lines'] as List
                : const <dynamic>[])
            .whereType<Map>()
            .map((line) => _string(line['text']))
            .whereType<String>()
            .toList(growable: false);
        final plainText = segmentTexts.isEmpty
            ? transcript.trim()
            : segmentTexts.join(' ');
        return SonarTubeTranscript(
          text: plainText,
          title: _string(data['title']) ?? item.title,
          language: _string(data['lang']),
          autoGenerated: data['auto_generated'] == true,
          paragraphs: _groupTranscriptParagraphs(
            segmentTexts.isEmpty
                ? plainText.split(RegExp(r'\s+'))
                : segmentTexts,
          ),
        );
      } on SonarTubeTranscriptUnavailableException {
        rethrow;
      } catch (error) {
        lastFailure = error;
        if (attempt == 0) {
          await Future<void>.delayed(const Duration(milliseconds: 250));
          continue;
        }
      }
    }
    unawaited(AppLogger.log('SonarTube transcript PHP id=${item.id} error=${lastFailure.runtimeType} noCaptions=$noCaptions'));
    if (noCaptions) throw const SonarTubeTranscriptUnavailableException();
    throw lastFailure ?? Exception('transcript_failed');
  }

  List<String> _groupTranscriptParagraphs(List<String> pieces) {
    final paragraphs = <String>[];
    final current = StringBuffer();
    for (final rawPiece in pieces) {
      final piece = rawPiece.trim().replaceAll(RegExp(r'\s+'), ' ');
      if (piece.isEmpty) continue;
      if (current.isNotEmpty) current.write(' ');
      current.write(piece);
      final text = current.toString();
      final sentenceEnd = RegExp(r'[.!?…][\"”’)]?$').hasMatch(piece);
      if ((text.length >= 220 && sentenceEnd) || text.length >= 420) {
        paragraphs.add(text);
        current.clear();
      }
    }
    if (current.isNotEmpty) paragraphs.add(current.toString());
    return paragraphs;
  }

  Future<SonarTubePage> _loadNavigationPage({
    required String operation,
    required Future<SonarTubePage> Function() direct,
    required Map<String, String> fallbackQuery,
  }) async {
    Object? directFailure;
    for (var attempt = 0; attempt < 2; attempt++) {
      try {
        final page = await direct();
        await AppLogger.log(
          'SonarTube: direct InnerTube $operation success '
          'attempt=${attempt + 1} page=${page.page} items=${page.items.length} '
          'hasMore=${page.hasMore}',
        );
        return page;
      } catch (error) {
        directFailure = error;
        await AppLogger.log(
          'SonarTube: direct InnerTube $operation failed '
          'attempt=${attempt + 1} error=$error',
        );
        if (attempt == 0) {
          await Future<void>.delayed(const Duration(milliseconds: 300));
        }
      }
    }

    await AppLogger.log(
      'SonarTube: direct InnerTube $operation unavailable; '
      'using server fallback host=${endpoint.host}',
    );
    try {
      final page = await _loadServerPage(fallbackQuery);
      await AppLogger.log(
        'SonarTube: server fallback $operation success '
        'page=${page.page} items=${page.items.length} hasMore=${page.hasMore}',
      );
      return page;
    } catch (fallbackFailure) {
      await AppLogger.log(
        'SonarTube: server fallback $operation failed error=$fallbackFailure',
      );
      throw Exception(
        'SonarTube navigation failed. '
        'direct=$directFailure; fallback=$fallbackFailure',
      );
    }
  }

  Future<SonarTubePage> _loadServerPage(Map<String, String> query) async {
    Object? lastFailure;
    for (var attempt = 0; attempt < 2; attempt++) {
      try {
        final data = await _request(query);
        final rawItems = data['items'] is List
            ? data['items'] as List
            : data['videos'] is List
            ? data['videos'] as List
            : const [];
        final items = rawItems
            .whereType<Map>()
            .map((raw) => _parseItem(Map<String, dynamic>.from(raw)))
            .whereType<SonarTubeItem>()
            .toList(growable: false);
        return SonarTubePage(
          items: items,
          page: _int(data['page']) ?? 1,
          nextToken: _string(data['next_token']),
        );
      } catch (error) {
        lastFailure = error;
        if (attempt == 0) {
          await Future<void>.delayed(const Duration(milliseconds: 300));
        }
      }
    }
    throw lastFailure ?? Exception('sonartube_page_failed');
  }

  Future<SonarTubePage> _searchDirect(
    String query, {
    SonarTubeSearchType type = SonarTubeSearchType.all,
    String? token,
    int page = 1,
  }) async {
    final continuation = token?.trim() ?? '';
    if (query.isEmpty && continuation.isEmpty) {
      return SonarTubePage(items: const [], page: page);
    }

    final data = await _searchInnerTube(
      query,
      continuation: continuation,
      type: _searchRequestType(type),
    );
    var items = _extractNavigationItems(data);
    final nextToken = _findSearchContinuation(data);

    // Replica il resolver PHP: sulla prima pagina generale aggiunge davanti
    // i video della ricerca filtrata e, in coda, alcuni canali e playlist.
    if (continuation.isEmpty && type == SonarTubeSearchType.all) {
      final known = <String>{
        for (final item in items) _navigationItemKey(item),
      };

      final supplements = await Future.wait([
        _trySearchSupplement(query, 'video'),
        _trySearchSupplement(query, 'channel'),
        _trySearchSupplement(query, 'playlist'),
      ]);

      final exactVideos = <SonarTubeItem>[];
      for (final item in supplements[0]) {
        if (item.kind != SonarTubeItemKind.video) continue;
        final key = _navigationItemKey(item);
        if (!known.add(key)) continue;
        exactVideos.add(item);
        if (exactVideos.length >= 20) break;
      }
      if (exactVideos.isNotEmpty) {
        items = [...exactVideos, ...items];
      }

      final extraKinds = [
        SonarTubeItemKind.channel,
        SonarTubeItemKind.playlist,
      ];
      for (var index = 0; index < extraKinds.length; index++) {
        final expectedKind = extraKinds[index];
        final extraItems = supplements[index + 1];
        var added = 0;
        for (final item in extraItems) {
          if (item.kind != expectedKind) continue;
          final key = _navigationItemKey(item);
          if (!known.add(key)) continue;
          items.add(item);
          added++;
          if (added >= 5) break;
        }
      }
    }

    // Keep channels and playlists in search results, but hide video entries
    // that lack the metadata SonarTube needs to treat them as playable.
    items = items
        .where(
          (item) =>
              _matchesSearchType(item, type) &&
              (item.kind != SonarTubeItemKind.video ||
                  _isUsableVideoResult(item)),
        )
        .toList(growable: false);

    // Courses and podcasts share the playlist search: a page can legitimately
    // contain only other collection types. Keep its continuation for scanning.
    if (items.isEmpty && query.isNotEmpty &&
        type != SonarTubeSearchType.courses &&
        type != SonarTubeSearchType.podcasts) {
      throw const FormatException('empty_direct_search_results');
    }
    return SonarTubePage(
      items: List.unmodifiable(items),
      page: page,
      nextToken: nextToken,
    );
  }

  Future<List<SonarTubeItem>> _trySearchSupplement(
    String query,
    String type,
  ) async {
    try {
      final data = await _searchInnerTube(query, type: type);
      return _extractNavigationItems(data);
    } catch (_) {
      // Le ricerche supplementari migliorano l'aderenza dei risultati, ma la
      // risposta generale resta valida anche se uno di questi tentativi fallisce.
      return const [];
    }
  }

  Future<Map<String, dynamic>> _searchInnerTube(
    String query, {
    String continuation = '',
    String type = 'all',
  }) {
    final payload = <String, dynamic>{
      'context': _youtubeBrowseContext(),
    };
    if (continuation.isNotEmpty) {
      payload['continuation'] = continuation;
    } else {
      payload['query'] = query;
      final params = _searchParamsForType(type);
      if (params != null) payload['params'] = params;
    }
    return _postInnerTube(_youtubeSearchEndpoint, payload, webClient: true);
  }

  Future<SonarTubePage> _browseDirect(
    SonarTubeItem collection, {
    String? token,
    int page = 1,
    String? seedVideoId,
    SonarTubeChannelSort channelSort = SonarTubeChannelSort.newest,
  }) async {
    final continuation = token?.trim() ?? '';
    final isPlaylist = collection.kind == SonarTubeItemKind.playlist;
    final isGeneratedMix = isPlaylist && collection.id.startsWith('RD');
    final payload = <String, dynamic>{
      'context': _youtubeBrowseContext(),
    };
    var channelSortAppliedInInitialPayload = false;
    var channelSortRequestMode = 'default';

    if (continuation.isNotEmpty) {
      payload['continuation'] = continuation;
      channelSortAppliedInInitialPayload = true;
      channelSortRequestMode = 'page-continuation';
    } else if (isGeneratedMix) {
      var seed = seedVideoId?.trim() ?? '';
      if (seed.isEmpty && collection.id.length == 13) {
        final derived = collection.id.substring(2);
        if (RegExp(r'^[A-Za-z0-9_-]{11}$').hasMatch(derived)) {
          seed = derived;
        }
      }
      payload['playlistId'] = collection.id;
      if (seed.isNotEmpty) payload['videoId'] = seed;
    } else if (isPlaylist) {
      payload['browseId'] = collection.id.startsWith('VL')
          ? collection.id
          : 'VL${collection.id}';
    } else {
      final channelId = _channelBrowseId(collection);
      if (channelId != null) {
        // Apri il vero tab Video del canale invece della playlist Uploads.
        // Il formato WEB attuale (agosto 2026) espone Popular/Oldest nel menu
        // del tab Video come continuationCommand, non necessariamente come
        // browseEndpoint.params. Conserva anche il parser params legacy.
        if (channelSort == SonarTubeChannelSort.newest) {
          payload['browseId'] = channelId;
          payload['params'] =
              _channelSortParamsCache[channelId]?[channelSort] ??
              _channelNewestVideosParams;
          channelSortAppliedInInitialPayload = true;
          channelSortRequestMode = 'newest-params';
        } else {
          final modernSortContinuation =
              _channelSortContinuationCache[channelId]?[channelSort];
          final legacySortParams =
              _channelSortParamsCache[channelId]?[channelSort];
          if (modernSortContinuation != null &&
              modernSortContinuation.isNotEmpty) {
            payload['continuation'] = modernSortContinuation;
            channelSortAppliedInInitialPayload = true;
            channelSortRequestMode = 'sort-continuation';
          } else {
            payload['browseId'] = channelId;
            if (legacySortParams != null && legacySortParams.isNotEmpty) {
              payload['params'] = legacySortParams;
              channelSortAppliedInInitialPayload = true;
              channelSortRequestMode = 'sort-params-legacy';
            } else {
              // Prima richiesta: scopri dal tab Più recenti il menu di
              // ordinamento reale restituito da YouTube.
              payload['params'] = _channelNewestVideosParams;
              channelSortRequestMode = 'sort-discovery';
            }
          }
        }
      } else {
        // Compatibilità con eventuali preferiti molto vecchi che non hanno un
        // channel id UC recuperabile. Mantieni il percorso precedente e lascia
        // disponibile il resolver server come fallback.
        final uploadsId = collection.id.startsWith('UU')
            ? collection.id
            : 'UU${collection.id}';
        payload['browseId'] = uploadsId.startsWith('VL')
            ? uploadsId
            : 'VL$uploadsId';
      }
    }

    if (collection.kind == SonarTubeItemKind.channel) {
      await AppLogger.log(
        'SonarTube: channel browse request '
        'title=${_logValue(collection.title)} id=${_logValue(collection.id)} '
        'page=$page continuation=${continuation.isNotEmpty} '
        'mode=$channelSortRequestMode sort=${channelSort.name} '
        'browseId=${_logValue(_string(payload['browseId']))}',
      );
    }

    var data = await _postInnerTube(
      isGeneratedMix ? _youtubeNextEndpoint : _youtubeBrowseEndpoint,
      payload,
      webClient: true,
    );

    if (collection.kind == SonarTubeItemKind.channel && continuation.isEmpty) {
      final channelId = _channelBrowseId(collection);
      if (channelId != null) {
        await _cacheChannelSortCommands(channelId, data);

        if (channelSort != SonarTubeChannelSort.newest &&
            !channelSortAppliedInInitialPayload) {
          final modernSortContinuation =
              _channelSortContinuationCache[channelId]?[channelSort];
          final legacySortParams =
              _channelSortParamsCache[channelId]?[channelSort];
          late final Map<String, dynamic> sortedPayload;
          late final String sortedMode;
          if (modernSortContinuation != null &&
              modernSortContinuation.isNotEmpty) {
            sortedPayload = <String, dynamic>{
              'context': _youtubeBrowseContext(),
              'continuation': modernSortContinuation,
            };
            sortedMode = 'continuation-modern';
          } else if (legacySortParams != null && legacySortParams.isNotEmpty) {
            sortedPayload = <String, dynamic>{
              'context': _youtubeBrowseContext(),
              'browseId': channelId,
              'params': legacySortParams,
            };
            sortedMode = 'params-legacy';
          } else {
            await AppLogger.log(
              'SonarTube: channel sort command unavailable '
              'id=${_logValue(channelId)} sort=${channelSort.name}',
            );
            throw const _SonarTubeChannelSortUnavailable();
          }

          await AppLogger.log(
            'SonarTube: channel sort apply '
            'id=${_logValue(channelId)} sort=${channelSort.name} '
            'mode=$sortedMode',
          );
          data = await _postInnerTube(
            _youtubeBrowseEndpoint,
            sortedPayload,
            webClient: true,
          );
          await _cacheChannelSortCommands(channelId, data);
        }
      }
    }

    final channelBrowseId = collection.kind == SonarTubeItemKind.channel
        ? _channelBrowseId(collection)
        : null;
    final parsedVideos = _extractNavigationItems(
      data,
      channelContextTitle:
          collection.kind == SonarTubeItemKind.channel ? collection.title : null,
      channelContextId: channelBrowseId,
    ).where((item) => item.kind == SonarTubeItemKind.video).toList(
      growable: false,
    );
    // YouTube can expose placeholder/non-playable lockups that look like
    // videos but have no view metadata. Device traces show that these entries
    // cannot be resolved by SonarTube, so reject them consistently in every
    // collection, including channels, playlists and generated mixes.
    final videos = parsedVideos
        .where(_isUsableVideoResult)
        .toList(growable: false);
    final filteredUnplayable = parsedVideos.length - videos.length;
    final nextToken = _findSearchContinuation(data);
    if (collection.kind == SonarTubeItemKind.channel) {
      await AppLogger.log(
        'SonarTube: channel browse response '
        'title=${_logValue(collection.title)} id=${_logValue(collection.id)} '
        'page=$page sort=${channelSort.name} items=${videos.length} filteredUnplayable=$filteredUnplayable '
        'hasMore=${nextToken != null && nextToken.isNotEmpty} '
        '${_continuationDiagnostics(data)}',
      );
    }
    if (videos.isEmpty && continuation.isEmpty) {
      // Un canale/playlist scelto dall'utente normalmente contiene almeno un
      // video. Se la risposta diretta cambia layout e il parser non riconosce
      // più nulla, considera il tentativo non riuscito e lascia spazio al
      // resolver server, che può essere aggiornato indipendentemente dall'app.
      throw const FormatException('empty_direct_browse_results');
    }
    return SonarTubePage(
      items: videos,
      page: page,
      nextToken: nextToken,
    );
  }

  Future<void> _cacheChannelSortCommands(String channelId, dynamic data) async {
    final modernContinuations =
        _extractModernChannelSortContinuations(data);
    if (modernContinuations.isNotEmpty) {
      final cache = _channelSortContinuationCache.putIfAbsent(
        channelId,
        () => <SonarTubeChannelSort, String>{},
      );
      cache.addAll(modernContinuations);
    }

    final legacyParams = _extractChannelSortParams(data);
    if (legacyParams.isNotEmpty) {
      final cache = _channelSortParamsCache.putIfAbsent(
        channelId,
        () => <SonarTubeChannelSort, String>{},
      );
      cache.addAll(legacyParams);
    }
    _channelSortParamsCache
        .putIfAbsent(channelId, () => <SonarTubeChannelSort, String>{})
        .putIfAbsent(
          SonarTubeChannelSort.newest,
          () => _channelNewestVideosParams,
        );

    if (modernContinuations.isNotEmpty || legacyParams.isNotEmpty) {
      final available = <SonarTubeChannelSort>{
        ...?_channelSortContinuationCache[channelId]?.keys,
        ...?_channelSortParamsCache[channelId]?.keys,
      };
      await AppLogger.log(
        'SonarTube: channel sort commands discovered '
        'id=${_logValue(channelId)} '
        'modern=${modernContinuations.keys.map((key) => key.name).join(',')} '
        'legacy=${legacyParams.keys.map((key) => key.name).join(',')} '
        'available=${available.map((key) => key.name).join(',')}',
      );
    }
  }

  SonarTubePage _filterUnplayableVideoEntries(
    SonarTubePage page, {
    bool videosOnly = false,
  }) {
    final usableItems = page.items.where((item) {
      if (item.kind != SonarTubeItemKind.video) return !videosOnly;
      return _isUsableVideoResult(item);
    }).toList(growable: false);
    if (usableItems.length == page.items.length) return page;
    return SonarTubePage(
      items: usableItems,
      page: page.page,
      nextToken: page.nextToken,
    );
  }

  bool _isUsableVideoResult(SonarTubeItem item) {
    if (item.id.trim().isEmpty) return false;
    return item.views?.trim().isNotEmpty ?? false;
  }

  Map<SonarTubeChannelSort, String> _extractModernChannelSortContinuations(
    dynamic root,
  ) {
    var result = <SonarTubeChannelSort, String>{};
    const uiOrder = <SonarTubeChannelSort>[
      SonarTubeChannelSort.newest,
      SonarTubeChannelSort.popular,
      SonarTubeChannelSort.oldest,
    ];

    void walk(dynamic node) {
      if (result.length == uiOrder.length) return;
      if (node is Map) {
        final map = Map<String, dynamic>.from(node);

        // YouTube usa attualmente due varianti WEB per il menu di
        // ordinamento del tab Video. Alcuni canali espongono direttamente
        // tre chipViewModel nella chipBarViewModel; altri aprono un
        // listViewModel tramite showSheetCommand. In entrambi i casi le tre
        // scelte sono newest, popular, oldest e portano continuationCommand.
        final chipBar = _asMap(map['chipBarViewModel']);
        if (chipBar != null) {
          final chips = _asList(chipBar['chips'])
              .map(_asMap)
              .whereType<Map<String, dynamic>>()
              .map((wrapper) => _asMap(wrapper['chipViewModel']))
              .whereType<Map<String, dynamic>>()
              .toList(growable: false);
          if (chips.length >= uiOrder.length &&
              chips.first['selected'] == true) {
            final candidate = <SonarTubeChannelSort, String>{};
            for (var index = 0; index < uiOrder.length; index++) {
              final token = _continuationTokenFromNode(chips[index]);
              if (token != null && token.isNotEmpty) {
                candidate[uiOrder[index]] = token;
              }
            }
            if (candidate.length == uiOrder.length) {
              result = candidate;
              return;
            }
          }
        }

        final listView = _asMap(map['listViewModel']);
        if (listView != null) {
          final items = _asList(listView['listItems'])
              .map(_asMap)
              .whereType<Map<String, dynamic>>()
              .map((wrapper) => _asMap(wrapper['listItemViewModel']))
              .whereType<Map<String, dynamic>>()
              .toList(growable: false);
          if (items.length >= uiOrder.length &&
              items.first['isSelected'] == true) {
            final candidate = <SonarTubeChannelSort, String>{};
            for (var index = 0; index < uiOrder.length; index++) {
              final token = _continuationTokenFromNode(items[index]);
              if (token != null && token.isNotEmpty) {
                candidate[uiOrder[index]] = token;
              }
            }
            if (candidate.length == uiOrder.length) {
              result = candidate;
              return;
            }
          }
        }
        for (final child in map.values) {
          walk(child);
        }
      } else if (node is List) {
        for (final child in node) {
          walk(child);
        }
      }
    }

    walk(root);
    return result;
  }

  String? _continuationTokenFromNode(dynamic node) {
    if (node is Map) {
      final map = Map<String, dynamic>.from(node);
      final command = _asMap(map['continuationCommand']);
      final token = _string(command?['token']);
      if (token != null && token.isNotEmpty) return token;
      for (final child in map.values) {
        final found = _continuationTokenFromNode(child);
        if (found != null) return found;
      }
    } else if (node is List) {
      for (final child in node) {
        final found = _continuationTokenFromNode(child);
        if (found != null) return found;
      }
    }
    return null;
  }

  Map<SonarTubeChannelSort, String> _extractChannelSortParams(dynamic root) {
    final chipGroups = <List<Map<String, dynamic>>>[];

    void walk(dynamic node) {
      if (node is Map) {
        final map = Map<String, dynamic>.from(node);
        final chipCloud = _asMap(map['chipCloudRenderer']);
        if (chipCloud != null) {
          final chips = <Map<String, dynamic>>[];
          for (final rawChip in _asList(chipCloud['chips'])) {
            final wrapper = _asMap(rawChip);
            final chip = _asMap(wrapper?['chipCloudChipRenderer']);
            if (chip != null) chips.add(chip);
          }
          if (chips.length >= 3) chipGroups.add(chips);
        }
        for (final child in map.values) {
          walk(child);
        }
      } else if (node is List) {
        for (final child in node) {
          walk(child);
        }
      }
    }

    walk(root);
    if (chipGroups.isEmpty) return const <SonarTubeChannelSort, String>{};

    for (final chips in chipGroups) {
      final candidates = <({String? params, bool selected})>[];
      for (final chip in chips) {
        final endpoint = _asMap(chip['navigationEndpoint']);
        final browse = _asMap(endpoint?['browseEndpoint']);
        final params = _string(browse?['params']);
        candidates.add((
          params: params,
          selected: chip['isSelected'] == true,
        ));
      }

      // The Videos tab exposes its sort chips in the UI order
      // Latest, Popular, Oldest. Prefer a group whose first item is selected,
      // which identifies the sort cloud of the default Videos request without
      // depending on translated labels.
      final selectedIndex = candidates.indexWhere((entry) => entry.selected);
      if (selectedIndex != 0 || candidates.length < 3) continue;
      final popular = candidates[1].params;
      final oldest = candidates[2].params;
      if (popular == null || popular.isEmpty || oldest == null || oldest.isEmpty) {
        continue;
      }
      return <SonarTubeChannelSort, String>{
        SonarTubeChannelSort.newest:
            candidates[0].params ?? _channelNewestVideosParams,
        SonarTubeChannelSort.popular: popular,
        SonarTubeChannelSort.oldest: oldest,
      };
    }
    return const <SonarTubeChannelSort, String>{};
  }

  String? _channelBrowseId(SonarTubeItem collection) => collection.canonicalChannelId;

  String _logValue(String? value) {
    final text = value?.replaceAll(RegExp(r'\s+'), ' ').trim() ?? '';
    if (text.isEmpty) return '-';
    return text.length <= 120 ? text : '${text.substring(0, 117)}...';
  }

  String _continuationDiagnostics(dynamic root) {
    var continuationItems = 0;
    var continuationContainers = 0;
    var nextData = 0;
    var reloadData = 0;
    var continuationCommands = 0;
    var appendActions = 0;

    void walk(dynamic node) {
      if (node is Map) {
        final map = Map<String, dynamic>.from(node);
        if (map.containsKey('continuationItemRenderer')) continuationItems++;
        if (map.containsKey('continuations')) continuationContainers++;
        if (map.containsKey('nextContinuationData')) nextData++;
        if (map.containsKey('reloadContinuationData')) reloadData++;
        if (map.containsKey('continuationCommand')) continuationCommands++;
        if (map.containsKey('appendContinuationItemsAction')) appendActions++;
        for (final child in map.values) {
          walk(child);
        }
      } else if (node is List) {
        for (final child in node) {
          walk(child);
        }
      }
    }

    walk(root);
    return 'continuationNodes='
        'item:$continuationItems,containers:$continuationContainers,'
        'next:$nextData,reload:$reloadData,commands:$continuationCommands,'
        'append:$appendActions';
  }

  String? _originalAudioTrackId(Map<String, dynamic> streaming) {
    String? selected;
    var bestRank = -1;
    for (final raw in _asList(streaming['adaptiveFormats'])) {
      final track = _asMap(_asMap(raw)?['audioTrack']);
      final id = _string(track?['id']);
      if (id == null) continue;
      final rank = ((_string(track?['displayName']) ?? '').toLowerCase().contains('original') ? 4 : 0) +
          (track?['isAutoDubbed'] != true ? 2 : 0) + (track?['audioIsDefault'] == true ? 1 : 0);
      if (rank > bestRank) { selected = id; bestRank = rank; }
    }
    return selected;
  }

  Map<String, String> _hlsAttributes(String line) => {
    for (final match in RegExp(r'([A-Z0-9-]+)=(?:"([^"]*)"|([^,]*))').allMatches(line))
      match.group(1)!: match.group(2) ?? match.group(3)!,
  };

  ({String audio, String video, String? trackId})? _selectHlsStreams(
    String manifest, String playlist, String? preferredAudioId,
  ) {
    final master = Uri.parse(manifest);
    final groups = <String, ({String url, String? id, int rank})>{};
    final lines = const LineSplitter().convert(playlist);
    final variants = <({String url, String group, int height, int avc, int bitrate})>[];
    for (var i = 0; i < lines.length; i++) {
      final line = lines[i].trim();
      final attrs = _hlsAttributes(line);
      if (line.startsWith('#EXT-X-MEDIA:') && attrs['TYPE'] == 'AUDIO') {
        final group = attrs['GROUP-ID']; final child = attrs['URI'];
        if (group == null || child == null) continue;
        final uri = master.resolve(child);
        if (uri.scheme != 'https' && uri.scheme != 'http') continue;
        final id = attrs['YT-EXT-AUDIO-CONTENT-ID'];
        final rank = (preferredAudioId != null && id == preferredAudioId ? 4 : 0) +
            ((attrs['NAME'] ?? '').toLowerCase().contains('original') ? 2 : 0) +
            (attrs['DEFAULT'] == 'YES' ? 1 : 0);
        if (!groups.containsKey(group) || rank > groups[group]!.rank) {
          groups[group] = (url: uri.toString(), id: id, rank: rank);
        }
      } else if (line.startsWith('#EXT-X-STREAM-INF:') && i + 1 < lines.length) {
        final group = attrs['AUDIO'];
        final height = int.tryParse((attrs['RESOLUTION'] ?? '').split('x').last);
        final child = lines[++i].trim();
        if (group == null || height == null || child.startsWith('#')) continue;
        final uri = master.resolve(child);
        if (uri.scheme != 'https' && uri.scheme != 'http') continue;
        variants.add((url: uri.toString(), group: group, height: height,
          avc: (attrs['CODECS'] ?? '').contains('avc1') ? 1 : 0,
          bitrate: int.tryParse(attrs['BANDWIDTH'] ?? '') ?? 0));
      }
    }
    variants.removeWhere((variant) => !groups.containsKey(variant.group));
    variants.sort((a, b) {
      final codec = b.avc.compareTo(a.avc);
      if (codec != 0) return codec;
      final height = b.height.compareTo(a.height);
      return height != 0 ? height : b.bitrate.compareTo(a.bitrate);
    });
    if (variants.isEmpty) return null;
    final video = variants.first;
    final audio = groups[video.group]!;
    return (audio: audio.url, video: video.url, trackId: audio.id);
  }

  Future<List<MediaAudioTrack>> _withHlsAudioTracks(
    List<MediaAudioTrack> tracks, String manifest, {String? playlist}
  ) async {
    final master = Uri.parse(manifest);
    if (playlist == null) {
      final response = await _client.get(master).timeout(const Duration(seconds: 4));
      if (response.statusCode != 200) return tracks;
      playlist = response.body;
    }
    final urls = <String, List<String>>{};
    for (final line in const LineSplitter().convert(playlist)) {
      if (!line.startsWith('#EXT-X-MEDIA:')) continue;
      final attributes = <String, String>{
        for (final match in RegExp(r'([A-Z0-9-]+)=(?:"([^"]*)"|([^,]*))').allMatches(line))
          match.group(1)!: match.group(2) ?? match.group(3)!,
      };
      if (attributes['TYPE'] != 'AUDIO') continue;
      final id = attributes['YT-EXT-AUDIO-CONTENT-ID'];
      final child = attributes['URI'];
      if (id == null || child == null || child.isEmpty) continue;
      final uri = master.resolve(child);
      if (uri.scheme != 'https' && uri.scheme != 'http') continue;
      final variants = urls.putIfAbsent(id, () => []);
      if (variants.contains(uri.toString())) continue;
      // YouTube's AAC-LC rendition, ahead of the lower bitrate HE-AAC.
      if (attributes['GROUP-ID'] == '234') {
        variants.insert(0, uri.toString());
      } else {
        variants.add(uri.toString());
      }
    }
    await AppLogger.log('SonarTube: HLS audio matched='
        '${tracks.where((track) => urls.containsKey(track.id)).length}/${tracks.length}');
    return tracks.map((track) {
      final variants = urls[track.id];
      if (variants == null || variants.isEmpty) return track;
      // Use the native HLS path for fragmented audio on Apple players. Match
      // the exact content ID so original, dubbed and descriptive stay distinct.
      return MediaAudioTrack(id: track.id, label: track.label,
        isDefault: track.isDefault, url: variants.first,
        fallbackUrls: {...variants.skip(1), track.url, ...track.fallbackUrls}.toList());
    }).toList();
  }

  Future<Map<String, dynamic>> _playerDataDirect(String videoId, {
    bool alternativeAudio = false,
    String? visitorData,
    String? clientName,
    bool retryWithVisitor = true,
  }) async {
    if (!RegExp(r'^[A-Za-z0-9_-]{11}$').hasMatch(videoId)) {
      throw const FormatException('invalid_video_id');
    }
    final profile = alternativeAudio ? 'VISIONOS' : clientName ?? 'ANDROID';
    final payload = <String, dynamic>{
        'context': {
          'client': {
            'hl': _youtubeLanguage,
            'gl': _youtubeRegion,
            'visitorData': ?(visitorData ?? _playerVisitorData),
            if (profile == 'VISIONOS') ...{
              'clientName': 'VISIONOS',
              'clientVersion': '1.02',
              'deviceMake': 'Apple',
              'deviceModel': 'RealityDevice17,1',
              'userAgent': 'Mozilla/5.0 (Macintosh; Intel Mac OS X 15_7_3) '
                  'AppleWebKit/605.1.15 (KHTML, like Gecko) '
                  'Version/26.0 Safari/605.1.15',
              'osName': 'visionOS',
              'osVersion': '26.5.23O471',
            } else if (profile == 'ANDROID_VR') ...{
              'clientName': 'ANDROID_VR',
              'clientVersion': '1.65.10',
              'userAgent': 'com.google.android.apps.youtube.vr.oculus/1.65.10 (Linux; U; Android 12; en_US; Oculus Quest 3; Build/SQ3A.220605.009.A1; Cronet/132.0.6808.3)',
              'deviceMake': 'Oculus', 'deviceModel': 'Quest 3',
              'androidSdkVersion': 32, 'osName': 'Android', 'osVersion': '12',
            } else if (profile == 'IOS_PRODUCER') ...{
              'clientName': 'IOS_PRODUCER', 'clientVersion': '0.147.945',
              'userAgent': 'com.google.ios.youtubeproducer/0.147.945 (iPhone16,2; U; CPU iOS 18_3_2 like Mac OS X;)',
              'deviceMake': 'Apple', 'deviceModel': 'iPhone16,2',
              'osName': 'iPhone', 'osVersion': '18.3.2.22D82',
            } else ...{
              'clientName': 'ANDROID',
              'clientVersion': _androidClientVersion,
              'androidSdkVersion': 35,
              'osName': 'Android',
              'osVersion': '15',
              'platform': 'MOBILE',
            },
          },
        },
        'videoId': videoId,
        'playbackContext': {
          'contentPlaybackContext': {
            'html5Preference': 'HTML5_PREF_WANTS',
          },
        },
        'contentCheckOk': true,
        'racyCheckOk': true,
      };
    var data = await _postInnerTube(_youtubePlayerEndpoint, payload,
        webClient: false, timeout: const Duration(seconds: 3));
    // Playback retries the entire resolution, including failures without visitor data.
    if (retryWithVisitor && profile == 'VISIONOS' &&
        _asMap(data['playabilityStatus'])?['status'] != 'OK') {
      final visitor = _string(_asMap(data['responseContext'])?['visitorData']);
      if (visitor != null && visitorData == null) {
        (payload['context']['client'] as Map)['visitorData'] = visitor;
        data = await _postInnerTube(_youtubePlayerEndpoint, payload,
            webClient: false, timeout: const Duration(seconds: 3));
      }
    }
    _playerVisitorData = _string(_asMap(data['responseContext'])?['visitorData']) ?? _playerVisitorData;
    return data;
  }

  Future<Map<String, dynamic>> _playerMetadataDirect(String videoId) async {
    final data = await _playerDataDirect(videoId);
    final details = data['videoDetails'];
    if (details is! Map) {
      throw const FormatException('channel_unavailable');
    }
    return Map<String, dynamic>.from(details);
  }

  Map<String, dynamic> _youtubeBrowseContext() {
    return {
      'client': {
        'hl': _youtubeLanguage,
        'gl': _youtubeRegion,
        'clientName': 'WEB',
        'clientVersion': _webClientVersion,
        'platform': 'DESKTOP',
      },
    };
  }

  String? _searchParamsForType(String type) {
    return switch (type) {
      'video' || 'videos' => 'EgIQAQ==',
      'live' || 'stream' => 'EgJAAQ==',
      'channel' || 'channels' => 'EgIQAg==',
      'playlist' || 'playlists' || 'course' || 'podcast' => 'EgIQAw==',
      'all' || '' => null,
      _ => 'EgIQAQ==',
    };
  }

  Future<Map<String, dynamic>> _postInnerTube(
    Uri uri,
    Map<String, dynamic> payload, {
    required bool webClient,
    Duration timeout = const Duration(seconds: 10),
  }) async {
    final client = _asMap(_asMap(payload['context'])?['client']);
    final visitor = _string(client?['visitorData']);
    final requestHeaders = <String, String>{
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'Accept-Language': _youtubeLanguage,
            'User-Agent': _string(client?['userAgent']) ?? _androidUserAgent,
            'X-YouTube-Client-Name': webClient ? '1' :
                switch (client?['clientName']) { 'VISIONOS' => '101', 'ANDROID_VR' => '28', 'IOS_PRODUCER' => '92', _ => '3' },
            'X-Goog-Visitor-Id': ?visitor,
            'X-YouTube-Client-Version':
                webClient ? _webClientVersion :
                    (client?['clientVersion']
                        ?.toString() ?? _androidClientVersion),
          };
    final diagnostic = uri.path.endsWith('/player') ? MediaResolveAttempt.current : null;
    diagnostic?.request(payload, requestHeaders);
    final requestClock = Stopwatch()..start();
    final response = await _client
        .post(
          uri,
          headers: requestHeaders,
          body: jsonEncode(payload),
        )
        .timeout(timeout);
    diagnostic?.envelope(response, requestClock.elapsedMilliseconds);
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw _InnerTubeHttpFailure(response.statusCode);
    }
    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! Map) {
      throw FormatException(_strings.sonarTubeServiceInvalidInnerTubeResponse);
    }
    final data = Map<String, dynamic>.from(decoded);
    diagnostic?.response(data);
    if (data['error'] != null) {
      throw FormatException(_strings.sonarTubeServiceInnerTubeError);
    }
    return data;
  }

  List<SonarTubeItem> _extractNavigationItems(
    Map<String, dynamic> root, {
    String? channelContextTitle,
    String? channelContextId,
  }) {
    final items = <SonarTubeItem>[];
    final seen = <String>{};

    void addVideo(Map<String, dynamic> video) {
      final id = _string(video['videoId']);
      if (id == null || seen.contains(id)) return;
      final title = _youtubeText(video['title'] ?? video['headline']);
      if (title.isEmpty) return;
      seen.add(id);
      final parsedChannel = _youtubeText(
        video['shortBylineText'] ??
            video['longBylineText'] ??
            video['ownerText'],
      );
      final channel = parsedChannel.isNotEmpty
          ? parsedChannel
          : channelContextTitle ?? '';
      final published = _youtubeText(video['publishedTimeText']);
      final views = _youtubeText(
        video['viewCountText'] ?? video['shortViewCountText'],
      );
      final badgesJson = _safeJson(video['badges']).toLowerCase();
      final liveText = '$published $views'.toLowerCase();
      items.add(
        SonarTubeItem(
          kind: SonarTubeItemKind.video,
          id: id,
          title: title,
          url: Uri.https(
            'www.youtube.com',
            '/watch',
            {'v': id},
          ).toString(),
          channel: channel.isEmpty ? null : channel,
          channelId: _youtubeChannelIdFromNode(video) ?? channelContextId,
          published: published.isEmpty ? null : published,
          views: views.isEmpty ? null : views,
          duration: _nullableYoutubeText(video['lengthText']),
          thumbnailUrl: _youtubeBestThumb(video['thumbnail']),
          isLive: liveText.contains('in diretta') || badgesJson.contains('live'),
        ),
      );
    }

    void addChannel(Map<String, dynamic> channel) {
      var id = _string(channel['channelId']);
      final navigation = _asMap(channel['navigationEndpoint']);
      final browseEndpoint = _asMap(navigation?['browseEndpoint']);
      id ??= _string(browseEndpoint?['browseId']);
      if (id == null || seen.contains('ch_$id')) return;
      final title = _youtubeText(channel['title']);
      if (title.isEmpty) return;
      seen.add('ch_$id');
      final canonicalBaseUrl = _string(browseEndpoint?['canonicalBaseUrl']);
      final subscriberText =
          _nullableYoutubeText(channel['subscriberCountText']);
      final subscriberTextIsHandle =
          subscriberText?.trimLeft().startsWith('@') ?? false;
      final handle = canonicalBaseUrl != null && canonicalBaseUrl.startsWith('/@')
          ? canonicalBaseUrl.substring(1)
          : subscriberTextIsHandle
              ? subscriberText
              : null;
      // Nei channelRenderer dei risultati di ricerca YouTube usa oggi
      // subscriberCountText per l'handle e videoCountText per gli iscritti.
      // Riutilizziamo videoCountText soltanto quando subscriberCountText e'
      // chiaramente un handle, cosi' non confondiamo il numero di video nei
      // normali feed/canali con il numero di iscritti.
      final subscribers = subscriberTextIsHandle
          ? _nullableYoutubeText(channel['videoCountText'])
          : subscriberText;
      items.add(
        SonarTubeItem(
          kind: SonarTubeItemKind.channel,
          id: id,
          title: title,
          channel: title,
          url: canonicalBaseUrl != null
              ? 'https://www.youtube.com$canonicalBaseUrl'
              : Uri.https(
                  'www.youtube.com',
                  '/channel/$id',
                ).toString(),
          thumbnailUrl: _youtubeBestThumb(channel['thumbnail']),
          subscribers: subscribers,
          handle: handle,
          description: _nullableYoutubeText(channel['descriptionSnippet']),
        ),
      );
    }

    void addPlaylist(Map<String, dynamic> playlist) {
      final navigation = _asMap(playlist['navigationEndpoint']);
      final watchEndpoint = _asMap(navigation?['watchEndpoint']);
      final id = _string(playlist['playlistId']) ??
          _string(watchEndpoint?['playlistId']);
      if (id == null || seen.contains('pl_$id')) return;
      final title = _youtubeText(playlist['title']);
      if (title.isEmpty) return;
      seen.add('pl_$id');
      final seed = id.startsWith('RD')
          ? _youtubeFirstVideoId(playlist)
          : null;
      items.add(
        SonarTubeItem(
          kind: SonarTubeItemKind.playlist,
          id: id,
          title: title,
          channel: _nullableYoutubeText(
            playlist['shortBylineText'] ?? playlist['longBylineText'],
          ),
          thumbnailUrl: _youtubeBestThumb(
            _firstListItem(playlist['thumbnails']) ?? playlist['thumbnail'],
          ),
          url: _playlistUrl(id, seed),
        ),
      );
    }

    void addLockup(Map<String, dynamic> lockup) {
      final contentType = _string(lockup['contentType']) ?? '';
      final isVideo = contentType == 'LOCKUP_CONTENT_TYPE_VIDEO';
      final isPlaylist = contentType == 'LOCKUP_CONTENT_TYPE_PLAYLIST' ||
          contentType == 'LOCKUP_CONTENT_TYPE_PODCAST' ||
          contentType == 'LOCKUP_CONTENT_TYPE_COURSE';
      if (!isVideo && !isPlaylist) return;
      final id = _string(lockup['contentId']);
      if (id == null) return;
      final seenKey = isPlaylist ? 'pl_$id' : id;
      if (seen.contains(seenKey)) return;

      final metadata = _asMap(
        _asMap(lockup['metadata'])?['lockupMetadataViewModel'],
      );
      final contentMetadata = _asMap(
        _asMap(metadata?['metadata'])?['contentMetadataViewModel'],
      );
      final metadataRows = _asList(contentMetadata?['metadataRows']);
      // Badge-only rows (for example the Hype chart) are not channel/view
      // metadata. Check membership before ignoring them, so a publication
      // date on its own cannot make a members-only video appear playable.
      if (isVideo && metadataRows.any((row) =>
          _asList(_asMap(row)?['badges']).any((badge) =>
              _asMap(_asMap(badge)?['badgeViewModel'])?['badgeStyle'] ==
                  'BADGE_MEMBERS_ONLY'))) {
        return;
      }
      final rows = metadataRows.where((row) =>
          _asList(_asMap(row)?['metadataParts']).isNotEmpty).toList();
      String? channel;
      String? views;
      String? published;
      if (rows.length == 1 &&
          (channelContextTitle != null ||
              (isVideo && _asMap(metadata?['image'])?['decoratedAvatarViewModel'] != null))) {
        // In channel tabs and course playlists YouTube can omit the channel
        // name and packs views + publication age into the only metadata row.
        // Treating its first value as the channel produced labels such as
        // "199 visualizzazioni · 1:48" and lost "55 minuti fa".
        channel = channelContextTitle;
        views = _nestedString(
          rows,
          const [0, 'metadataParts', 0, 'text', 'content'],
        );
        published = _nestedString(
          rows,
          const [0, 'metadataParts', 1, 'text', 'content'],
        );
      } else {
        // Search results currently expose the channel on the first row and
        // views + publication age on the second row.
        channel = _nestedString(
          rows,
          const [0, 'metadataParts', 0, 'text', 'content'],
        );
        views = _nestedString(
          rows,
          const [1, 'metadataParts', 0, 'text', 'content'],
        );
        published = _nestedString(
          rows,
          const [1, 'metadataParts', 1, 'text', 'content'],
        );
      }
      final sources = _asList(
        _asMap(
          _asMap(
            _asMap(lockup['contentImage'])?['thumbnailViewModel'],
          )?['image'],
        )?['sources'],
      );
      final lastSource = sources.isEmpty ? null : _asMap(sources.last);
      final thumbnail = _string(lastSource?['url']);
      final overlays = _asList(
        _asMap(
          _asMap(lockup['contentImage'])?['thumbnailViewModel'],
        )?['overlays'],
      );
      final firstOverlay = overlays.isEmpty ? null : _asMap(overlays.first);
      final badges = _asList(
        _asMap(
          firstOverlay?['thumbnailBottomOverlayViewModel'],
        )?['badges'],
      );
      final firstBadge = badges.isEmpty ? null : _asMap(badges.first);
      final duration = _string(
        _asMap(firstBadge?['thumbnailBadgeViewModel'])?['text'],
      );
      final title = _string(_asMap(metadata?['title'])?['content']);
      if (title == null) return;
      seen.add(seenKey);
      final seed = isPlaylist && id.startsWith('RD')
          ? _youtubeFirstVideoId(lockup)
          : null;
      items.add(
        SonarTubeItem(
          kind: isPlaylist
              ? SonarTubeItemKind.playlist
              : SonarTubeItemKind.video,
          collectionType: switch (contentType) {
            'LOCKUP_CONTENT_TYPE_COURSE' => 'course',
            'LOCKUP_CONTENT_TYPE_PODCAST' => 'podcast',
            _ => null,
          },
          id: id,
          title: title,
          channel: channel,
          channelId: isVideo
              ? _youtubeChannelIdFromNode(lockup) ?? channelContextId
              : null,
          published: published,
          views: views,
          duration: duration,
          thumbnailUrl: thumbnail,
          url: isPlaylist
              ? _playlistUrl(id, seed)
              : Uri.https(
                  'www.youtube.com',
                  '/watch',
                  {'v': id},
                ).toString(),
        ),
      );
    }

    void addRadio(Map<String, dynamic> radio) {
      final navigation = _asMap(radio['navigationEndpoint']);
      final watchEndpoint = _asMap(navigation?['watchEndpoint']);
      final id = _string(radio['playlistId']) ??
          _string(watchEndpoint?['playlistId']);
      if (id == null || seen.contains('pl_$id')) return;
      var seed = _string(watchEndpoint?['videoId']);
      seed ??= _youtubeFirstVideoId(radio);
      final title = _nullableYoutubeText(
            radio['title'] ?? radio['headline'],
          ) ??
          'Mix';
      seen.add('pl_$id');
      items.add(
        SonarTubeItem(
          kind: SonarTubeItemKind.playlist,
          id: id,
          title: title,
          channel: _nullableYoutubeText(
            radio['shortBylineText'] ?? radio['longBylineText'],
          ),
          thumbnailUrl: _youtubeBestThumb(radio['thumbnail']),
          url: _playlistUrl(id, seed),
        ),
      );
    }

    _walkYoutubeTree(root, (node) {
      // Shorts-only playlists use these cards instead of playlistVideoRenderer.
      // Adapt their fields to the existing video parser and playback path.
      final shorts = _asMap(node['shortsLockupViewModel']);
      if (shorts != null) {
        final command = _asMap(_asMap(shorts['onTap'])?['innertubeCommand']);
        final endpoint = _asMap(command?['reelWatchEndpoint']);
        final metadata = _asMap(shorts['overlayMetadata']);
        final image = _asMap(
          _asMap(_asMap(shorts['thumbnailViewModel'])?['thumbnailViewModel'])?['image'],
        );
        addVideo({
          'videoId': endpoint?['videoId'],
          'title': {'simpleText': _asMap(metadata?['primaryText'])?['content']},
          'viewCountText': {
            'simpleText': _asMap(metadata?['secondaryText'])?['content'],
          },
          'thumbnail': {'thumbnails': image?['sources']},
        });
      }
      final videoRenderer = _asMap(node['videoRenderer']);
      if (videoRenderer != null) addVideo(videoRenderer);
      final compactVideoRenderer = _asMap(node['compactVideoRenderer']);
      if (compactVideoRenderer != null) addVideo(compactVideoRenderer);
      final playlistVideoRenderer = _asMap(node['playlistVideoRenderer']);
      if (playlistVideoRenderer != null) addVideo(playlistVideoRenderer);
      final playlistPanelVideoRenderer =
          _asMap(node['playlistPanelVideoRenderer']);
      if (playlistPanelVideoRenderer != null) {
        addVideo(playlistPanelVideoRenderer);
      }
      final radioRenderer = _asMap(node['radioRenderer']);
      if (radioRenderer != null) addRadio(radioRenderer);
      final compactRadioRenderer = _asMap(node['compactRadioRenderer']);
      if (compactRadioRenderer != null) addRadio(compactRadioRenderer);
      final channelRenderer = _asMap(node['channelRenderer']);
      if (channelRenderer != null) addChannel(channelRenderer);
      final playlistRenderer = _asMap(node['playlistRenderer']);
      if (playlistRenderer != null) addPlaylist(playlistRenderer);
      final compactPlaylistRenderer = _asMap(node['compactPlaylistRenderer']);
      if (compactPlaylistRenderer != null) {
        addPlaylist(compactPlaylistRenderer);
      }
      final gridPlaylistRenderer = _asMap(node['gridPlaylistRenderer']);
      if (gridPlaylistRenderer != null) addPlaylist(gridPlaylistRenderer);
      final lockupViewModel = _asMap(node['lockupViewModel']);
      if (lockupViewModel != null) addLockup(lockupViewModel);
      final gridVideoRenderer = _asMap(node['gridVideoRenderer']);
      if (gridVideoRenderer != null) addVideo(gridVideoRenderer);
    });
    return items;
  }

  String _navigationItemKey(SonarTubeItem item) =>
      '${item.kind.name}:${item.id}';

  String _playlistUrl(String id, String? seed) {
    if (seed != null && seed.isNotEmpty) {
      return Uri.https(
        'www.youtube.com',
        '/watch',
        {'v': seed, 'list': id},
      ).toString();
    }
    return Uri.https(
      'www.youtube.com',
      '/playlist',
      {'list': id},
    ).toString();
  }

  String? _findSearchContinuation(dynamic root) {
    // YouTube changes the continuation envelope fairly often. Keep the search
    // anchored to continuationItemRenderer first (the real "load more" row),
    // but accept the modern commandExecutorCommand nesting as well.
    String? continuationTokenFrom(dynamic node) {
      if (node is Map) {
        final map = Map<String, dynamic>.from(node);

        final command = _asMap(map['continuationCommand']);
        final commandToken = _string(command?['token']);
        if (commandToken != null && commandToken.isNotEmpty) {
          return commandToken;
        }

        for (final key in const [
          'nextContinuationData',
          'reloadContinuationData',
        ]) {
          final data = _asMap(map[key]);
          final token = _string(data?['continuation']);
          if (token != null && token.isNotEmpty) return token;
        }

        for (final child in map.values) {
          final found = continuationTokenFrom(child);
          if (found != null) return found;
        }
      } else if (node is List) {
        for (final child in node) {
          final found = continuationTokenFrom(child);
          if (found != null) return found;
        }
      }
      return null;
    }

    String? findContinuationItem(dynamic node) {
      if (node is Map) {
        final map = Map<String, dynamic>.from(node);
        final renderer = _asMap(map['continuationItemRenderer']);
        if (renderer != null) {
          final token = continuationTokenFrom(renderer);
          if (token != null) return token;
        }
        for (final child in map.values) {
          final found = findContinuationItem(child);
          if (found != null) return found;
        }
      } else if (node is List) {
        for (final child in node) {
          final found = findContinuationItem(child);
          if (found != null) return found;
        }
      }
      return null;
    }

    final preferred = findContinuationItem(root);
    if (preferred != null) return preferred;

    // Older playlist responses, and some current experiment buckets, expose
    // the next page under a continuations[] entry instead of rendering a
    // continuationItemRenderer. This was the important missing case for long
    // channel histories: SonarTube interpreted that layout as end-of-list and
    // removed "Carica altri" even though YouTube still had older videos.
    String? findContinuationContainer(dynamic node) {
      if (node is Map) {
        final map = Map<String, dynamic>.from(node);
        final continuations = _asList(map['continuations']);
        for (final entry in continuations) {
          final token = continuationTokenFrom(entry);
          if (token != null) return token;
        }
        for (final child in map.values) {
          final found = findContinuationContainer(child);
          if (found != null) return found;
        }
      } else if (node is List) {
        for (final child in node) {
          final found = findContinuationContainer(child);
          if (found != null) return found;
        }
      }
      return null;
    }

    final containerToken = findContinuationContainer(root);
    if (containerToken != null) return containerToken;

    // Last compatibility fallback for responses where next/reload data is
    // not wrapped in a continuations[] array. Do not recursively accept an
    // arbitrary continuationCommand here: search/browse responses can contain
    // unrelated shelf/menu continuations, which would make "Carica altri"
    // jump to the wrong feed.
    String? findUnwrappedContinuationData(dynamic node) {
      if (node is Map) {
        final map = Map<String, dynamic>.from(node);
        for (final key in const [
          'nextContinuationData',
          'reloadContinuationData',
        ]) {
          final data = _asMap(map[key]);
          final token = _string(data?['continuation']);
          if (token != null && token.isNotEmpty) return token;
        }
        for (final child in map.values) {
          final found = findUnwrappedContinuationData(child);
          if (found != null) return found;
        }
      } else if (node is List) {
        for (final child in node) {
          final found = findUnwrappedContinuationData(child);
          if (found != null) return found;
        }
      }
      return null;
    }

    return findUnwrappedContinuationData(root);
  }

  String _youtubeText(dynamic node) {
    if (node == null) return '';
    if (node is String) return node;
    if (node is! Map) return '';
    final map = Map<String, dynamic>.from(node);
    final simpleText = map['simpleText'];
    if (simpleText is String) return simpleText;
    final runs = map['runs'];
    if (runs is List) {
      final buffer = StringBuffer();
      for (final run in runs) {
        final runMap = _asMap(run);
        final text = runMap?['text'];
        if (text != null) buffer.write(text);
      }
      return buffer.toString();
    }
    final accessibility = _asMap(map['accessibility']);
    final accessibilityData = _asMap(accessibility?['accessibilityData']);
    return _string(accessibilityData?['label']) ?? '';
  }

  String? _nullableYoutubeText(dynamic node) {
    final text = _youtubeText(node).trim();
    return text.isEmpty ? null : text;
  }

  String? _youtubeChannelIdFromNode(dynamic node) {
    if (node is Map) {
      final map = Map<String, dynamic>.from(node);
      final browseId = _string(map['browseId']);
      if (browseId != null &&
          RegExp(r'^UC[A-Za-z0-9_-]{22}$').hasMatch(browseId)) {
        return browseId;
      }
      for (final child in map.values) {
        final found = _youtubeChannelIdFromNode(child);
        if (found != null) return found;
      }
    } else if (node is List) {
      for (final child in node) {
        final found = _youtubeChannelIdFromNode(child);
        if (found != null) return found;
      }
    }
    return null;
  }

  String? _youtubeBestThumb(dynamic node) {
    final map = _asMap(node);
    if (map == null) return null;
    final thumbnails = _asList(map['thumbnails']);
    if (thumbnails.isEmpty) return null;
    final last = _asMap(thumbnails.last);
    return _string(last?['url']);
  }

  String? _youtubeFirstVideoId(dynamic node) {
    if (node is Map) {
      final map = Map<String, dynamic>.from(node);
      final videoId = _string(map['videoId']);
      if (videoId != null &&
          RegExp(r'^[A-Za-z0-9_-]{11}$').hasMatch(videoId)) {
        return videoId;
      }
      for (final child in map.values) {
        final found = _youtubeFirstVideoId(child);
        if (found != null) return found;
      }
    } else if (node is List) {
      for (final child in node) {
        final found = _youtubeFirstVideoId(child);
        if (found != null) return found;
      }
    }
    return null;
  }

  void _walkYoutubeTree(
    dynamic node,
    void Function(Map<String, dynamic>) visitor,
  ) {
    if (node is Map) {
      final map = Map<String, dynamic>.from(node);
      visitor(map);
      for (final child in map.values) {
        _walkYoutubeTree(child, visitor);
      }
    } else if (node is List) {
      for (final child in node) {
        _walkYoutubeTree(child, visitor);
      }
    }
  }

  Map<String, dynamic>? _asMap(dynamic value) {
    if (value is! Map) return null;
    return Map<String, dynamic>.from(value);
  }

  List<dynamic> _asList(dynamic value) {
    return value is List ? value : const <dynamic>[];
  }

  dynamic _firstListItem(dynamic value) {
    final list = _asList(value);
    return list.isEmpty ? null : list.first;
  }

  String? _nestedString(List<dynamic> root, List<dynamic> path) {
    dynamic current = root;
    for (final segment in path) {
      if (segment is int) {
        if (current is! List ||
            segment < 0 ||
            segment >= current.length) {
          return null;
        }
        current = current[segment];
      } else if (segment is String) {
        if (current is! Map) return null;
        current = current[segment];
      } else {
        return null;
      }
    }
    return _string(current);
  }

  String _safeJson(dynamic value) {
    try {
      return jsonEncode(value);
    } catch (_) {
      return '';
    }
  }

  Future<Map<String, dynamic>> _request(
    Map<String, String> query, {
    bool allowApiError = false,
  }) async {
    final uri = endpoint.replace(
      queryParameters: {
        ...endpoint.queryParameters,
        ...query,
        'hl': _youtubeLanguage,
        'gl': _youtubeRegion,
      },
    );
    final diagnostic = query.containsKey('url') ? MediaResolveAttempt.current : null;
    diagnostic?.record('resolver_request', {
      'endpoint_host': endpoint.host, 'endpoint_path': endpoint.path,
      'query': {for (final key in ['quality', 'prefer', 'hl', 'gl'])
        key: uri.queryParameters[key]},
      'outbound_php_fingerprint': 'awaiting_server_response',
    });
    final requestClock = Stopwatch()..start();
    final response = await _client.get(
      uri,
      headers: {
        'Accept': 'application/json',
        'X-Sonarpad-Resolve-Attempt': ?diagnostic?.id,
        if (_clientToken.isNotEmpty) 'X-Sonarpad-Route-Token': _clientToken,
      },
    );
    diagnostic?.envelope(response, requestClock.elapsedMilliseconds);
    if (query['transcribe'] == '1') {
      unawaited(AppLogger.log('SonarTube transcript PHP list=${query.containsKey("list_langs")} HTTP=${response.statusCode}'));
    }
    Never failHttp() => throw Exception('HTTP ${response.statusCode}');
    final httpError = response.statusCode < 200 || response.statusCode >= 300;
    final resolving = query.containsKey('url') && query['format'] == 'json';
    if (httpError && !(resolving && const {404, 502}.contains(response.statusCode))) {
      failHttp();
    }
    Object? decoded;
    try {
      decoded = jsonDecode(utf8.decode(response.bodyBytes));
    } on FormatException {
      if (!httpError) rethrow;
    }
    if (decoded is Map) diagnostic?.response(Map<String, dynamic>.from(decoded));
    if (resolving && decoded is Map && decoded['ok'] == false) {
      if (allowApiError && query['transcribe'] == '1') {
        return Map<String, dynamic>.from(decoded);
      }
      final detail = _string(decoded['detail']) ?? '';
      if (decoded['error'] == 'not_playable' && decoded['playability'] == 'UNPLAYABLE' && detail.isNotEmpty) {
        throw _playbackUnavailable(detail);
      }
      if (SonarTubeNoPlayableFormat.matchesServerCode(decoded['error'])) {
        throw SonarTubeNoPlayableFormat(_strings.cinemaNoPlayableFormat);
      }
    }
    if (httpError) failHttp();
    if (decoded is! Map) {
      throw FormatException(_strings.sonarTubeServiceInvalidResponse);
    }
    final data = Map<String, dynamic>.from(decoded);
    if (data['ok'] != true && !allowApiError) {
      final detail = _string(data['detail']);
      final error = _string(data['error']) ??
          _strings.sonarTubeServiceError;
      throw Exception(detail == null ? error : '$error: $detail');
    }
    return data;
  }

  SonarTubeItem? _parseItem(Map<String, dynamic> raw) {
    final kind = switch (_string(raw['kind'])) {
      'video' => SonarTubeItemKind.video,
      'channel' => SonarTubeItemKind.channel,
      'playlist' => SonarTubeItemKind.playlist,
      _ => null,
    };
    final id = _string(raw['id']);
    final title = _string(raw['title']);
    if (kind == null || id == null || title == null) return null;
    return SonarTubeItem(
      kind: kind,
      id: id,
      title: title,
      url: _string(raw['url']) ?? '',
      channel: _string(raw['channel']),
      channelId: _string(raw['channel_id']),
      thumbnailUrl: _string(raw['thumbnail']),
      duration: _string(raw['duration']),
      published: _string(raw['published']),
      views: _string(raw['views']),
      subscribers: _string(raw['subscribers']),
      handle: _string(raw['handle']),
      description: _string(raw['description']),
      videoCount: _int(raw['video_count']),
      collectionType: _string(raw['collection_type']),
      isLive: raw['live'] == true,
    );
  }

  String? _string(dynamic value) {
    final text = value?.toString().trim();
    return text == null || text.isEmpty ? null : text;
  }

  int? _int(dynamic value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '');
  }
}
