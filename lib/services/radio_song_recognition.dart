import 'dart:async';
import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new/return_code.dart';
import 'package:flutter/services.dart';
import 'radio_recording_service.dart';

class RecognizedRadioSong {
  const RecognizedRadioSong._(this.title, this.artist);
  final String title;
  final String artist;
  String get label => [title, artist].where((s) => s.isNotEmpty).join(' — ');

  static RecognizedRadioSong? fromMatch(Map<String, String?>? match) {
    final title = match?['title']?.trim() ?? '';
    final artist = match?['artist']?.trim() ?? '';
    return title.isEmpty && artist.isEmpty ? null : RecognizedRadioSong._(title, artist);
  }
}

class RadioSongRecognition {
  static const _channel = MethodChannel('sonarpad/radio_song');
  static String? _token;
  static DateTime? _renewAt;

  static Future<String> _developerToken() async {
    final token = _token;
    if (token != null && DateTime.now().isBefore(_renewAt!)) return token;
    const clientToken = String.fromEnvironment('SONARPAD_ROUTE_CLIENT_TOKEN');
    if (clientToken.isEmpty) throw StateError('route_client_token_missing');
    final response = await http
        .post(
          Uri.https('sonarpad.com', '/shazam-token.php'),
          headers: {
            'User-Agent': 'SonarPad/1.0',
            'X-Sonarpad-Route-Token': clientToken,
          },
        )
        .timeout(const Duration(seconds: 8));
    if (response.statusCode != 200) throw StateError('token_unavailable');
    final issued = (jsonDecode(response.body) as Map)['token'] as String;
    _renewAt = DateTime.now().add(const Duration(minutes: 8));
    _token = issued;
    return issued;
  }

  bool _cancelled = false;
  int? _sessionId;

  static List<String> sampleArguments(
    String url,
    String path, {
    bool rawPcm = false,
  }) => [
    '-nostdin',
    '-rw_timeout',
    '7000000',
    '-user_agent',
    RadioRecordingService.defaultStreamUserAgent,
    '-i',
    url,
    '-map',
    '0:a:0',
    '-vn',
    '-t',
    '10',
    '-ac',
    '1',
    '-ar',
    '16000',
    '-c:a',
    'pcm_s16le',
    '-f',
    rawPcm ? 's16le' : 'wav',
    path,
  ];

  Future<RecognizedRadioSong?> recognize(String url) async {
    final directory = await Directory.systemTemp.createTemp('sonarpad-song-');
    try {
      if (_cancelled) return null;
      final sample = File('${directory.path}/sample.wav');
      final finished = Completer<bool>();
      final session = await FFmpegKit.executeWithArgumentsAsync(
        sampleArguments(url, sample.path, rawPcm: Platform.isAndroid),
        (s) async {
          try {
            finished.complete(ReturnCode.isSuccess(await s.getReturnCode()));
          } catch (error, stack) {
            finished.completeError(error, stack);
          }
        },
      );
      _sessionId = session.getSessionId();
      if (_cancelled) await cancel();
      final success = await finished.future.timeout(
        const Duration(seconds: 25),
      );
      _sessionId = null;
      if (_cancelled) return null;
      if (!success || await sample.length() <= 44) {
        throw StateError('radio_sample_failed');
      }
      Object arguments = sample.path;
      if (Platform.isAndroid) {
        final token = await _developerToken();
        if (_cancelled) return null;
        arguments = {
          'path': sample.path,
          'token': token,
        };
      }
      return RecognizedRadioSong.fromMatch(
        await _channel.invokeMapMethod<String, String?>('match', arguments),
      );
    } finally {
      try {
        await cancel();
      } finally {
        if (await directory.exists()) await directory.delete(recursive: true);
      }
    }
  }

  Future<void> cancel() async {
    _cancelled = true;
    final id = _sessionId;
    _sessionId = null;
    if (id != null) await FFmpegKit.cancel(id);
  }
}
