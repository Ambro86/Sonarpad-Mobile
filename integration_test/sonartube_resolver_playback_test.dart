import 'dart:async';
import 'dart:io';
import 'package:sonarpad_mobile_starter/utils/app_logger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ffmpeg_kit_flutter_new/ffprobe_kit.dart';
import 'package:video_player/video_player.dart';
import 'package:sonarpad_mobile_starter/models/podcast.dart';
import 'package:sonarpad_mobile_starter/services/app_settings_service.dart';
import 'package:sonarpad_mobile_starter/services/audio_player_service.dart';
import 'package:sonarpad_mobile_starter/services/sonartube_service.dart';
import 'package:sonarpad_mobile_starter/services/sonarmusic_service.dart';
import 'package:sonarpad_mobile_starter/services/sonartube_media_export_service.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  final service = SonarTubeService(endpoint: Uri.parse('http://127.0.0.1:9/no-php'));
  const song = SonarTubeItem(kind: SonarTubeItemKind.video, id: 'FRHIrtaCauI',
    url: 'https://www.youtube.com/watch?v=FRHIrtaCauI', title: 'Vola mio mini pony', duration: '2:45');

  testWidgets('native HLS audio/video resume from bookmark and alternate language preserves position', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold()));
    final settings = AppSettingsService();
    await settings.setAutoBookmarkEnabled(true);
    final media = await service.resolve(song);
    expect(media.videoUrl, isNotNull);
    expect(media.audioUrl, contains('m3u8'));
    final audio = AudioPlayerService();
    final video = VideoPlayerController.networkUrl(Uri.parse(media.videoUrl!),
      videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true));
    try {
      await video.initialize().timeout(const Duration(seconds: 45));
      await video.setVolume(0);
      await settings.saveMediaBookmark('sonartube:resolver-test', 107);
      await audio.setUrl(media.audioUrl, title: media.title, mediaId: 'sonartube:resolver-test');
      expect(audio.position.inSeconds, closeTo(107, 1));
      await video.seekTo(audio.position);
      await video.play();
      unawaited(audio.play());
      await Future<void>.delayed(const Duration(seconds: 5));
      expect(video.value.position.inSeconds, greaterThan(109));
      expect(audio.position.inSeconds, greaterThan(109));
      expect((video.value.position - audio.position).inMilliseconds.abs(), lessThan(2000));
      expect(video.value.size.width, greaterThan(0));
      await video.pause();
      await audio.stop();
      debugPrint('LIVE_PASS bookmark=107 audio=${audio.position.inSeconds} video=${video.value.position.inSeconds}');
    } finally { await video.dispose(); await audio.dispose(); }

    final multilingual = await service.resolveUrl('EvA7-0XpGxM', fallbackTitle: 'Original audio');
    final original = multilingual.audioTracks.firstWhere((t) => t.id == multilingual.selectedAudioTrackId);
    expect(original.languageCode, 'it');
    final other = multilingual.audioTracks.firstWhere((t) => t.languageCode?.startsWith('en') == true);
    var episode = PodcastEpisode(title: multilingual.title, description: '',
      audioUrl: multilingual.audioUrl, videoUrl: multilingual.videoUrl,
      audioTracks: multilingual.audioTracks, selectedAudioTrackId: multilingual.selectedAudioTrackId);
    final switched = AudioPlayerService();
    try {
      for (final track in [original, other, original]) {
        episode = episode.withAudioTrack(track.id);
        expect(episode.videoUrl, multilingual.videoUrl);
        await switched.setUrl(episode.audioUrl, title: episode.title, mediaId: 'sonartube:language-test');
        await switched.seek(const Duration(seconds: 107));
        unawaited(switched.play());
        await Future<void>.delayed(const Duration(seconds: 3));
        expect(switched.position.inSeconds, greaterThan(108));
        await switched.stop();
        debugPrint('LIVE_PASS language=${track.id} start=107 continued');
      }
    } finally { await switched.dispose(); }
  }, timeout: const Timeout(Duration(minutes: 5)));

  testWidgets('SonarMusic MP4 MP3 and audiodescription staging use native resolver and merged original streams', (tester) async {
    final music = SonarMusicService(tubeService: service,
      endpoint: Uri.parse('http://127.0.0.1:9/no-music-php'));
    final adapter = SonarMusicTubeAdapter(music);
    final exporter = SonarTubeMediaExportService();
    final progress = <double>[];
    final outputs = <String>[];
    try {
      outputs.add(await exporter.exportMp4(service: adapter, item: song, onProgress: progress.add));
      outputs.add(await exporter.exportMp3(service: adapter, item: song));
      outputs.add(await exporter.export(service: adapter, item: song));
      for (var i = 0; i < outputs.length; i++) {
        final file = File(outputs[i]);
        expect(await file.length(), greaterThan(10000));
        final session = await FFprobeKit.getMediaInformation(file.path);
        final info = session.getMediaInformation()!;
        final streams = info.getStreams();
        expect(streams.any((s) => s.getType() == 'audio'), isTrue);
        if (i != 1) expect(streams.any((s) => s.getType() == 'video'), isTrue);
        expect(double.parse(info.getDuration()!), closeTo(165, 2));
        debugPrint('LIVE_PASS export=$i bytes=${await file.length()} duration=${info.getDuration()}');
      }
      expect(progress.any((v) => v > 0.03 && v < 1), isTrue);
    } catch (error) {
      final logs = (await AppLogger.readLogs()).split('\n');
      for (final line in logs.skip(logs.length > 35 ? logs.length - 35 : 0)) {
        debugPrint(line);
      }
      rethrow;
    } finally {
      for (final output in outputs) { final file = File(output); if (await file.exists()) await file.delete(); }
    }
  }, timeout: const Timeout(Duration(minutes: 6)));
}
