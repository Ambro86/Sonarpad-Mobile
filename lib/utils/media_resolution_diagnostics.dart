import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/services.dart';
import 'package:uuid/uuid.dart';

import 'app_logger.dart';
import 'media_log_redaction.dart';

/// Diagnostic context only: never changes requests, URLs or retry decisions.
class MediaResolveAttempt {
  MediaResolveAttempt(this.source, this.input);

  static final _zoneKey = Object();
  static final _parentKey = Object();
  static MediaResolveAttempt? get current =>
      Zone.current[_zoneKey] as MediaResolveAttempt?;
  final String id = const Uuid().v4();
  final String? parentAttemptId = Zone.current[_parentKey] as String?;
  final String source;
  final String input;
  final _clock = Stopwatch()..start();
  final _formats = <String, Map<String, Object?>>{};

  void record(String event, Map<String, Object?> fields) {
    // Logging failures must never affect playback or trigger a fallback.
    try {
      unawaited(
        AppLogger.log(
          'MEDIA_DIAG ${jsonEncode({'event': event, 'resolve_attempt_id': id, 'resolution_source': source, 'elapsed_ms': _clock.elapsedMilliseconds, if (parentAttemptId != null) 'parent_attempt_id': parentAttemptId, ...fields})}',
        ).catchError((Object _) {}),
      );
    } catch (_) {
      /* Diagnostics must remain observational. */
    }
  }

  Future<T> run<T>(Future<T> Function() action) => runZoned(() async {
    record('resolver_start', {
      'input': input,
      'egress_ip': 'not_observed',
      'native_request_headers': 'not_observed',
    });
    try {
      final result = await action();
      record('resolver_end', {'outcome': 'success'});
      return result;
    } catch (error) {
      record('resolver_end', {
        'outcome': 'failure',
        'error': redactMediaLogMessage(error.toString()),
      });
      rethrow;
    }
  }, zoneValues: {_zoneKey: this});

  Future<T> follow<T>(Future<T> Function() action) =>
      runZoned(action, zoneValues: {_parentKey: id});

  void _observe(void Function() action) {
    try {
      action();
    } catch (_) {
      record('diagnostic_unavailable', {});
    }
  }

  void request(Map<String, dynamic> body, Map<String, String> headers) =>
      _observe(() => _request(body, headers));

  void _request(Map<String, dynamic> body, Map<String, String> headers) {
    final client = (body['context'] as Map?)?['client'] as Map?;
    final json = jsonEncode(body);
    record('resolver_request', {
      'request_body_bytes': utf8.encode(json).length,
      'request_body_sha256': sha256.convert(utf8.encode(json)).toString(),
      'client': {
        for (final key in [
          'clientName',
          'clientVersion',
          'androidSdkVersion',
          'osName',
          'osVersion',
          'platform',
          'hl',
          'gl',
        ])
          key: client?[key],
      },
      'user_agent': headers['User-Agent'],
      'visitor_data_present': client?['visitorData'] != null,
      'visitor_header_present': headers.containsKey('X-Goog-Visitor-Id'),
      'po_token_present':
          (body['serviceIntegrityDimensions'] as Map?)?['poToken'] != null,
      'video_id': body['videoId'],
      'content_check_ok': body['contentCheckOk'],
      'racy_check_ok': body['racyCheckOk'],
      'html5_preference':
          ((body['playbackContext'] as Map?)?['contentPlaybackContext']
              as Map?)?['html5Preference'],
    });
  }

  void envelope(http.Response response, int durationMs) =>
      record('resolver_http', {
        'http_status': response.statusCode,
        'duration_ms': durationMs,
        'response_bytes': response.bodyBytes.length,
        'headers': {
          for (final entry in response.headers.entries)
            if ([
              'date',
              'content-type',
              'content-length',
            ].contains(entry.key.toLowerCase()))
              entry.key: entry.value,
        },
      });

  void response(Map<String, dynamic> data) => _observe(() => _response(data));

  void _response(Map<String, dynamic> data) {
    final outbound = data['resolver_diagnostics'];
    if (outbound is List) {
      for (final entry in outbound.whereType<Map>()) {
        record('php_outbound', {'server_record': entry});
      }
    }
    final playerResponse = data.containsKey('playabilityStatus');
    final streaming = data['streamingData'] as Map?;
    final formats = [
      ...?streaming?['formats'] as List?,
      ...?streaming?['adaptiveFormats'] as List?,
    ].whereType<Map>().toList();
    const metadataKeys = [
      'itag',
      'mimeType',
      'mime',
      'bitrate',
      'contentLength',
      'approxDurationMs',
      'audioSampleRate',
      'audioChannels',
      'width',
      'height',
    ];
    for (final format in formats) {
      if (format['url'] is String) {
        _formats[format['url'] as String] = {
          for (final key in metadataKeys) key: ?format[key],
        };
      }
    }
    final chosen = data['chosen'];
    if (chosen is Map && data['stream'] is String) {
      _formats[data['stream'] as String] = {
        for (final key in metadataKeys) key: ?chosen[key],
      };
    }
    final withUrl = formats
        .where((f) => f['url'] is String && (f['url'] as String).isNotEmpty)
        .length;
    final withCipher = formats
        .where((f) => f['signatureCipher'] != null || f['cipher'] != null)
        .length;
    record('resolver_response', {
      // URLs embedded in error messages are redacted centrally by AppLogger.
      'playability_status': _playability(data['playabilityStatus']),
      'server_error': data['error'], 'server_detail': data['detail'],
      'server_playability': data['playability'],
      'stream_type': data['stream_type'],
      'format_count': streaming == null && !playerResponse
          ? null
          : formats.length,
      'formats_with_url': streaming == null && !playerResponse ? null : withUrl,
      'formats_with_cipher': streaming == null && !playerResponse
          ? null
          : withCipher,
      'format_shape': streaming == null
          ? playerResponse
                ? 'no_streaming_data'
                : 'not_exposed_by_server'
          : formats.isEmpty
          ? 'no_formats'
          : withUrl == 0 && withCipher == formats.length
          ? 'all_cipher'
          : withUrl == 0
          ? 'no_plain_url'
          : 'plain_urls_available',
      'formats': [
        for (final format in formats)
          {
            'itag': format['itag'],
            'has_url': format['url'] != null,
            'has_signature_cipher': format['signatureCipher'] != null,
            'has_cipher': format['cipher'] != null,
          },
      ],
      'hls_manifest_present':
          streaming?['hlsManifestUrl'] != null || data['hls_manifest'] != null,
    });
  }

  Map<String, Object?>? _playability(Object? value) {
    if (value is! Map) return null;
    final screen = value['errorScreen'];
    final renderer = screen is Map
        ? screen['playerErrorMessageRenderer']
        : null;
    return {
      for (final key in ['status', 'reason', 'messages']) key: value[key],
      'subreason': renderer is Map ? _text(renderer['subreason']) : null,
      'error_screen_present': screen != null,
      'error_screen_keys': screen is Map ? screen.keys.toList() : null,
    };
  }

  String? _text(Object? value) {
    if (value is String) return value;
    if (value is! Map) return null;
    if (value['simpleText'] is String) return value['simpleText'] as String;
    final runs = value['runs'];
    return runs is List
        ? runs.whereType<Map>().map((r) => r['text'] ?? '').join()
        : null;
  }

  MediaResolutionDiagnostic issue(String audioUrl, String? videoUrl) {
    final issuedAt = DateTime.now();
    final urls = {
      'audio': mediaUrlDiagnostic(audioUrl),
      if (videoUrl != null) 'video': mediaUrlDiagnostic(videoUrl),
    };
    for (final entry in {'audio': audioUrl, 'video': ?videoUrl}.entries) {
      record('url_issuance', {
        'role': entry.key,
        'issued_at': issuedAt.toUtc().toIso8601String(),
        'url': urls[entry.key],
        'format': _formats[entry.value],
        'issuance_clock': 'device_resolution_completed',
      });
    }
    return MediaResolutionDiagnostic(this, issuedAt, urls);
  }
}

/// Retained on the playback item; never serialized to the library or cloud.
class MediaResolutionDiagnostic {
  MediaResolutionDiagnostic(this.attempt, this.issuedAt, this.urls);
  final MediaResolveAttempt attempt;
  final DateTime issuedAt;
  final Map<String, Map<String, Object?>> urls;

  void delivery(
    String event, {
    required String phase,
    required String url,
    Object? error,
  }) {
    final info = mediaUrlDiagnostic(url);
    final expire = int.tryParse(info['expire']?.toString() ?? '');
    attempt.record('delivery', {
      'stage': event,
      'phase': phase,
      'url': info,
      'since_resolution_ms': DateTime.now().difference(issuedAt).inMilliseconds,
      'expires_in_seconds': expire == null
          ? null
          : expire - DateTime.now().millisecondsSinceEpoch ~/ 1000,
      'error': error == null ? null : redactMediaLogMessage(error.toString()),
      if (error is PlatformException)
        'platform_error': {
          'code': error.code,
          'message': error.message,
          'details': error.details?.toString(),
        },
      'url_reused_unchanged': urls.values.any(
        (u) => u['url_hash'] == info['url_hash'],
      ),
      'observation': 'flutter_player_api',
      'actual_headers': 'not_observed',
      'device_public_ip': 'not_observed',
    });
  }

  void compare(
    MediaResolutionDiagnostic replacement, {
    required String rejectedUrl,
    required String replacementUrl,
  }) {
    final rejected = mediaUrlDiagnostic(rejectedUrl);
    final next = mediaUrlDiagnostic(replacementUrl);
    final oldExpire = int.tryParse(rejected['expire']?.toString() ?? '');
    final newExpire = int.tryParse(next['expire']?.toString() ?? '');
    replacement.attempt.record('delivery_diff', {
      'rejected_attempt_id': attempt.id,
      'replacement_attempt_id': replacement.attempt.id,
      'rejected_source': attempt.source,
      'replacement_source': replacement.attempt.source,
      'rejected': rejected,
      'replacement': next,
      'same_stream_fingerprint':
          rejected['stream_fingerprint'] == next['stream_fingerprint'],
      'same_resolution_source': attempt.source == replacement.attempt.source,
      'expire_delta_seconds': oldExpire == null || newExpire == null
          ? null
          : newExpire - oldExpire,
      'replacement_protocol': next['protocol'],
      'verdict': 'cause_not_determined',
    });
  }
}
