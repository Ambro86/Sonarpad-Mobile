import 'dart:async';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new/return_code.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:sonarpad_mobile_starter/models/podcast.dart';
import 'package:sonarpad_mobile_starter/services/app_settings_service.dart';
import 'package:sonarpad_mobile_starter/services/audio_player_service.dart';
import 'package:sonarpad_mobile_starter/services/document_library_service.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => JustAudioBackground.init(
    androidNotificationChannelId: 'com.ryanheise.bg_demo.channel.audio',
    androidNotificationChannelName: 'Audio', androidNotificationOngoing: true,
  ));
  testWidgets('native folder queue advances through a ZIP and resumes track three', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold()));
    final library = DocumentLibraryService();
    final work = await Directory.systemTemp.createTemp('folder-playback-');
    final media = (await rootBundle.load('assets/audio/effect_sources/old_radio_static.mp3')).buffer.asUint8List();
    final archive = Archive();
    for (final n in [10, 1, 2]) {
      archive.addFile(ArchiveFile('Part $n.mp3', media.length, media));
    }
    archive.addFile(ArchiveFile('Notes.txt', 1, [65]));
    final zip = await File('${work.path}/Book.zip').writeAsBytes(ZipEncoder().encode(archive)!);
    final saved = await library.importFile(zip);
    await library.add(saved);
    var player = AudioPlayerService();
    try {
      expect(await library.zipContainsMedia(saved), isTrue);
      final root = await library.openZip(saved);
      final files = library.folderMedia(root.id);
      expect(files.map((d) => d.name), ['Part 1.mp3', 'Part 2.mp3', 'Part 10.mp3']);
      final tracks = <PodcastEpisode>[
        for (final file in files) PodcastEpisode(id: 'document_media:${file.id}', title: file.name,
          description: '', audioUrl: Uri.file(await library.resolveFilePath(file)).toString()),
      ];
      await player.setUrl(tracks.first.audioUrl, mediaId: tracks.first.id,
          folderId: saved.id, folderTracks: tracks);
      final third = player.currentIndexStream.firstWhere((i) => i == 2);
      debugPrint('FOLDER_PLAYBACK_LOCK_READY');
      unawaited(player.play());
      await third.timeout(const Duration(seconds: 45));
      await player.positionStream.firstWhere((position) =>
          position >= const Duration(seconds: 3) && position < const Duration(seconds: 4))
          .timeout(const Duration(seconds: 10));
      await player.pause();
      final paused = player.position;
      expect(paused.inMilliseconds, greaterThan(500));
      await player.stopAndDispose();
      player = AudioPlayerService();
      await player.setUrl(tracks[1].audioUrl, mediaId: tracks[1].id, title: tracks[1].title);
      unawaited(player.play());
      await player.positionStream.firstWhere((p) => p >= const Duration(seconds: 5))
          .timeout(const Duration(seconds: 15));
      await player.pause();
      await player.stopAndDispose();
      expect(await AppSettingsService().getMediaBookmark(tracks[1].id!), 5);
      final bookmark = (await AppSettingsService().folderBookmarks())[saved.id]!;
      expect(bookmark.mediaId, tracks[2].id);
      expect((bookmark.position - paused).inMilliseconds.abs(), lessThan(250));
      player = AudioPlayerService();
      final index = tracks.indexWhere((episode) => episode.id == bookmark.mediaId);
      await player.setUrl(tracks[index].audioUrl, mediaId: tracks[index].id,
          folderId: saved.id, folderTracks: tracks, folderIndex: index, folderPosition: bookmark.position);
      expect(player.currentIndex, 2);
      expect((player.position - paused).inMilliseconds.abs(), lessThan(250));
      final ended = player.completionStream.first;
      unawaited(player.play());
      await ended.timeout(const Duration(seconds: 20));
      await player.saveCurrentBookmark();
      expect((await AppSettingsService().folderBookmarks())[saved.id], isNull);
    } finally {
      await player.stopAndDispose();
      await library.remove(saved.id);
      await work.delete(recursive: true);
    }
  });
  for (final zipped in [false, true]) {
    testWidgets('${zipped ? "ZIP" : "Folder"} skips interleaved TXT and resumes inside a video MP4',
        (tester) async {
      await tester.pumpWidget(const MaterialApp(home: Scaffold()));
      final work = await Directory.systemTemp.createTemp('folder-mixed-');
      final library = DocumentLibraryService();
      var player = AudioPlayerService();
      String? containerId;
      try {
        final mp3 = (await rootBundle.load('assets/audio/effect_sources/old_radio_static.mp3'))
            .buffer.asUint8List();
        final video = File('${work.path}/03.mp4');
        final session = await FFmpegKit.executeWithArguments([
          '-f', 'lavfi', '-i', 'color=black:s=64x64:r=5',
          '-f', 'lavfi', '-i', 'sine=frequency=440:sample_rate=44100',
          '-t', '8', '-c:v', 'mpeg4', '-c:a', 'aac', video.path,
        ]);
        expect(ReturnCode.isSuccess(await session.getReturnCode()), isTrue,
            reason: await session.getOutput());
        final entries = {'01.mp3': mp3, '02.txt': [65], '03.mp4': await video.readAsBytes(),
          '04.txt': [66], '05.mp3': mp3};
        if (zipped) {
          final archive = Archive();
          entries.forEach((name, bytes) => archive.addFile(ArchiveFile(name, bytes.length, bytes)));
          final zip = await File('${work.path}/Mixed.zip').writeAsBytes(ZipEncoder().encode(archive)!);
          final saved = await library.importFile(zip);
          await library.add(saved);
          containerId = saved.id;
          expect(await library.zipContainsMedia(saved), isTrue);
          await library.openZip(saved);
        } else {
          containerId = (await library.createFolder('Mixed')).id;
          for (final entry in entries.entries) {
            final source = await File('${work.path}/${entry.key}').writeAsBytes(entry.value);
            await library.add(await library.importFile(source, parentId: containerId));
          }
        }
        Future<List<PodcastEpisode>> reopen() async {
          final reloaded = DocumentLibraryService();
          await reloaded.load();
          final files = reloaded.folderMedia(containerId!);
          expect(files.map((f) => f.extension), ['mp3', 'mp4', 'mp3']);
          return [
            for (final file in files) PodcastEpisode(id: 'document_media:${file.id}',
              title: file.name, description: '', audioUrl: Uri.file(await reloaded.resolveFilePath(file)).toString()),
          ];
        }
        var tracks = await reopen();
        await player.setUrl(tracks.first.audioUrl, mediaId: tracks.first.id,
            folderId: containerId, folderTracks: tracks);
        final second = player.currentIndexStream.firstWhere((index) => index == 1);
        unawaited(player.play());
        await second.timeout(const Duration(seconds: 20));
        await player.positionStream.firstWhere((p) => p.inSeconds == 4)
            .timeout(const Duration(seconds: 12));
        await player.pause();
        final paused = player.position;
        expect(paused.inMilliseconds, inInclusiveRange(3900, 5100));
        await player.stopAndDispose();

        tracks = await reopen();
        final mark = (await AppSettingsService().folderBookmarks())[containerId]!;
        final index = tracks.indexWhere((track) => track.id == mark.mediaId);
        expect(index, 1);
        expect((mark.position - paused).inMilliseconds.abs(), lessThan(250));
        player = AudioPlayerService();
        await player.setUrl(tracks[index].audioUrl, mediaId: mark.mediaId, folderId: containerId,
            folderTracks: tracks, folderIndex: index, folderPosition: mark.position);
        expect(player.currentIndex, index);
        expect((player.position - paused).inMilliseconds.abs(), lessThan(250));
        final third = player.currentIndexStream.firstWhere((i) => i == 2);
        unawaited(player.play());
        await third.timeout(const Duration(seconds: 12));
        await player.positionStream.firstWhere((p) => p.inSeconds == 1)
            .timeout(const Duration(seconds: 6));
        debugPrint('Mixed ${zipped ? "ZIP" : "folder"} resumed MP4 at ${mark.position.inMilliseconds} ms and advanced to final MP3');
      } finally {
        await player.stopAndDispose();
        if (containerId != null) await library.remove(containerId);
        await work.delete(recursive: true);
      }
    });
  }
}
