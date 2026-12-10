import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:uuid/uuid.dart';

// A process-local salt permits comparison without retaining a public IP.
final _diagnosticSalt = const Uuid().v4();
String mediaDiagnosticHash(String value) =>
    sha256.convert(utf8.encode('$_diagnosticSalt:$value')).toString();

Map<String, Object?> mediaUrlDiagnostic(String value) {
  try {
    return _mediaUrlDiagnostic(value);
  } catch (_) {
    return {'invalid_url': true};
  }
}

Map<String, Object?> _mediaUrlDiagnostic(String value) {
  final uri = Uri.tryParse(value);
  if (uri == null) return {'invalid_url': true};
  final query = <String, String>{};
  final segments = uri.pathSegments;
  // HLS manifests can carry signed parameters in the path instead of query.
  for (var i = 0; i + 1 < segments.length; i++) {
    if (const {
      'expire',
      'ip',
      'itag',
      'rqh',
      'sparams',
      'lsparams',
      'mh',
      'mm',
      'mn',
      'ms',
      'mv',
      'mvi',
      'mt',
      'ei',
      'n',
    }.contains(segments[i])) {
      query[segments[i]] = segments[i + 1];
    }
  }
  query.addAll(uri.queryParameters);
  final identityPath = [
    for (var i = 0; i < segments.length; i++)
      if (i > 0 &&
          const {
            'expire',
            'ip',
            'sig',
            'lsig',
            'signature',
            'n',
          }.contains(segments[i - 1]))
        '_'
      else
        segments[i],
  ].join('/');
  final hls = uri.path.contains('/manifest/') || uri.path.endsWith('.m3u8');
  final path = uri.path.startsWith('/videoplayback')
      ? '/videoplayback'
      : uri.path.contains('/manifest/')
      ? uri.path.split('/').take(4).join('/')
      : uri.path;
  return {
    'host': uri.host,
    'path': path,
    'protocol': hls ? 'hls' : 'https_file',
    'host_class': uri.host.startsWith('redirector.')
        ? 'redirector'
        : uri.host.startsWith('manifest.')
        ? 'manifest'
        : uri.host.endsWith('.googlevideo.com')
        ? 'googlevideo_cdn'
        : 'other',
    'url_hash': mediaDiagnosticHash(value),
    'stream_fingerprint': mediaDiagnosticHash(
      [
        uri.host,
        identityPath,
        for (final key in [
          'itag',
          'mh',
          'mm',
          'mn',
          'ms',
          'mv',
          'mvi',
          'mt',
          'ei',
        ])
          query[key] ?? '',
      ].join('|'),
    ),
    for (final key in [
      'itag',
      'expire',
      'rqh',
      'sparams',
      'lsparams',
      'mh',
      'mm',
      'mn',
      'ms',
      'mv',
      'mvi',
      'mt',
    ])
      if (query.containsKey(key)) key: query[key],
    if (query.containsKey('ip')) 'ip_hash': mediaDiagnosticHash(query['ip']!),
    if (query.containsKey('n')) 'n_hash': mediaDiagnosticHash(query['n']!),
    for (final key in ['sig', 'lsig', 'signature', 'n', 'ei'])
      if (query.containsKey(key)) '${key}_present': true,
  };
}

String redactMediaLogMessage(String message) =>
    message.replaceAllMapped(RegExp(r'''https?://[^\s"'<>\\]+'''), (match) {
      final raw = match.group(0)!;
      final uri = Uri.tryParse(raw);
      if (uri == null) return raw;
      final host = uri.host.toLowerCase();
      if (host == 'googlevideo.com' || host.endsWith('.googlevideo.com')) {
        final info = mediaUrlDiagnostic(raw);
        // Do not retain signatures, IPs, visitor data or arbitrary URL params.
        return '${uri.scheme}://$host${info['path']}?[media_url_redacted]';
      }
      if ((host == 'youtube.com' || host.endsWith('.youtube.com')) &&
          uri.path.contains('/youtubei/')) {
        return '${uri.scheme}://$host${uri.path}?[query_redacted]';
      }
      return raw;
    });
