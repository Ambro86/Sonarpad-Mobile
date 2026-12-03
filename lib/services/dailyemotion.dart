import 'dart:convert';
import 'dart:io';

String videoId(Uri url) {
  final parts = url.pathSegments;
  final id = switch ((url.host.toLowerCase(), parts)) {
    ('dai.ly', [final id]) => id,
    ('www.dailymotion.com' || 'dailymotion.com', ['video', final id]) => id,
    (
      'www.dailymotion.com' || 'dailymotion.com',
      ['embed', 'video', final id],
    ) =>
      id,
    _ => '',
  };
  final match = RegExp(r'^([a-zA-Z0-9]+)(?:_.*)?$').firstMatch(id);
  if (!{'https', 'http'}.contains(url.scheme) || match == null) {
    throw const FormatException('Link Dailymotion non riconosciuto');
  }
  return match[1]!;
}

Future<(Uri, String)> readText(HttpClient client, Uri url, String stage) async {
  final request = await client.getUrl(url).timeout(const Duration(seconds: 15));
  final response = await request.close().timeout(const Duration(seconds: 15));
  if (response.statusCode != 200) {
    throw HttpException(
      response.statusCode.toString(),
      uri: Uri(scheme: url.scheme, host: url.host),
    );
  }
  var base = url;
  for (final redirect in response.redirects) {
    base = base.resolveUri(redirect.location);
  }
  final bytes = <int>[];
  await for (final chunk in response.timeout(const Duration(seconds: 15))) {
    if (bytes.length + chunk.length > 4 * 1024 * 1024) {
      throw FormatException(stage);
    }
    bytes.addAll(chunk);
  }
  return (base, utf8.decode(bytes));
}

typedef DailyStreams = ({Uri video, Uri audio});

Uri selectPlaylist(Uri base, String playlist) =>
    selectStreams(base, playlist).video;

DailyStreams selectStreams(
  Uri base,
  String playlist, {
  bool separateTracks = false,
}) {
  final lines = const LineSplitter().convert(playlist.trim());
  if (lines.isEmpty || lines.first.trim() != '#EXTM3U') {
    throw const FormatException('Risposta diversa da una playlist HLS');
  }
  final master = (video: base, audio: base);
  if (!separateTracks &&
      lines.any((line) => line.startsWith('#EXT-X-MEDIA:'))) {
    return master;
  }
  final attribute = RegExp(r'([A-Z0-9-]+)=(?:"([^"]*)"|([^,]+))');
  Map<String, String> attributes(String line) => {
    for (final m in attribute.allMatches(line.substring(line.indexOf(':') + 1)))
      m[1]!: m[2] ?? m[3]!,
  };
  final audioGroups = <String, Map<String, String>>{};
  Map<String, String>? pending;
  String? group;
  Uri? best;
  int bandwidth = -1;
  for (final raw in lines) {
    final line = raw.trim();
    if (line.startsWith('#EXT-X-MEDIA:')) {
      final track = attributes(line);
      final id = track['GROUP-ID'];
      if (track['TYPE'] == 'AUDIO' &&
          id != null &&
          (!audioGroups.containsKey(id) || track['DEFAULT'] == 'YES')) {
        audioGroups[id] = track;
      }
    } else if (line.startsWith('#EXT-X-STREAM-INF:')) {
      pending = attributes(line);
    } else if (pending != null && line.isNotEmpty && !line.startsWith('#')) {
      final rate = int.tryParse(pending['BANDWIDTH'] ?? '') ?? 0;
      if (rate > bandwidth) {
        best = base.resolve(line);
        group = pending['AUDIO'];
        bandwidth = rate;
      }
      pending = null;
    }
  }
  if (best == null) {
    if (lines.any((l) => l.startsWith('#EXTINF:'))) return master;
    throw const FormatException('Nessuna variante o segmento HLS');
  }
  if (group != null && !audioGroups.containsKey(group)) return master;
  final audio = audioGroups[group]?['URI'];
  return (
    video: best,
    audio: audio == null || audio.isEmpty ? best : base.resolve(audio),
  );
}

class DailyVideoUnavailable implements Exception {
  const DailyVideoUnavailable(this.code, this.message);
  final String code;
  final String message;
}

Future<Uri> resolveVideo(Uri video) async =>
    (await resolveStreams(video)).video;

Future<DailyStreams> resolveStreams(
  Uri video, {
  bool separateTracks = false,
  String? language,
}) async {
  final client = HttpClient();
  try {
    final id = videoId(video);
    final endpoint = Uri.https(
      'www.dailymotion.com',
      '/player/metadata/video/$id',
      {'app': 'com.dailymotion.neon', 'locale': ?language},
    );
    final (_, json) = await readText(client, endpoint, 'Metadati');
    final data = jsonDecode(json);
    if (data case {'error': final Map error}) {
      if (error['code'] == 'DM002' || error['status_code'] == 410) {
        throw DailyVideoUnavailable(
          error['code']?.toString() ?? '410',
          error['message'] as String? ?? '',
        );
      }
    }
    if (data is! Map || data['qualities'] is! Map) {
      throw const FormatException('Metadati privi di formati riproducibili');
    }
    for (final group in (data['qualities'] as Map).values.whereType<List>()) {
      for (final entry in group.whereType<Map>()) {
        final type = entry['type'].toString().toLowerCase();
        if (!type.contains('mpegurl') || entry['url'] is! String) continue;
        final (base, body) = await readText(
          client,
          Uri.parse(entry['url']),
          'Playlist HLS',
        );
        final streams = selectStreams(
          base,
          body,
          separateTracks: separateTracks,
        );
        if (streams.video == base) return streams;
        Future<Uri> verify(Uri url) async {
          final (finalUrl, variant) = await readText(
            client,
            url,
            'Variante HLS',
          );
          selectPlaylist(finalUrl, variant);
          return finalUrl;
        }

        final verified = await verify(streams.video);
        return (
          video: verified,
          audio: streams.audio == streams.video
              ? verified
              : await verify(streams.audio),
        );
      }
    }
    throw const FormatException('Il video non offre una playlist HLS');
  } finally {
    client.close(force: true);
  }
}

Future<({List<DailyVideo> videos, bool more})> searchVideos(
  String query,
  int page, {
  String? channelId,
}) async {
  final client = HttpClient();
  try {
    final url = Uri.https(
      'api.dailymotion.com',
      channelId == null ? '/videos' : '/user/$channelId/videos',
      {
        if (channelId == null) 'search': query,
        'fields': 'id,title,duration,owner.screenname,owner.id',
        'page': page.toString(),
        'limit': '25',
      },
    );
    final (_, body) = await readText(client, url, 'DailyEmotion');
    final json = jsonDecode(body) as Map;
    return (
      videos: (json['list'] as List)
          .whereType<Map>()
          .map(DailyVideo.fromJson)
          .toList(),
      more: json['has_more'] == true,
    );
  } finally {
    client.close(force: true);
  }
}

class DailyVideo {
  const DailyVideo(
    this.id,
    this.title,
    this.channel,
    this.seconds, [
    this.channelId,
  ]);
  final String id, title, channel;
  final int seconds;
  final String? channelId;
  Uri get url => Uri.https('www.dailymotion.com', '/video/$id');

  factory DailyVideo.fromJson(Map data) => DailyVideo(
    data['id'] as String,
    data['title'] as String,
    data['owner.screenname'] as String? ?? '',
    data['duration'] as int? ?? 0,
    data['owner.id'] as String?,
  );
  Map<String, Object> toJson() => {
    'id': id,
    'title': title,
    'owner.screenname': channel,
    'duration': seconds,
    'owner.id': ?channelId,
  };
}

Future<DailyVideo> lookupVideo(String id) async {
  final client = HttpClient();
  try {
    final url = Uri.https('api.dailymotion.com', '/video/$id', {
      'fields': 'id,title,duration,owner.screenname,owner.id',
    });
    final (_, body) = await readText(client, url, 'DailyEmotion');
    return DailyVideo.fromJson(jsonDecode(body) as Map);
  } finally {
    client.close(force: true);
  }
}

typedef DailyChannel = ({String id, String title});
Future<({List<DailyChannel> channels, bool more})> searchChannels(
  String query,
  int page,
) async {
  final client = HttpClient();
  try {
    final url = Uri.https('api.dailymotion.com', '/users', {
      'search': query,
      'page': '$page',
      'limit': '25',
      'fields': 'id,screenname',
    });
    final (_, body) = await readText(client, url, 'DailyEmotion');
    final data = jsonDecode(body) as Map;
    return (
      channels: [
        for (final v in data['list'] as List)
          (id: v['id'] as String, title: v['screenname'] as String),
      ],
      more: data['has_more'] == true,
    );
  } finally {
    client.close(force: true);
  }
}
