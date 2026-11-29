import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonarpad_mobile_starter/services/app_settings_service.dart';
import 'package:sonarpad_mobile_starter/services/audio_player_service.dart';

import 'package:sonarpad_mobile_starter/models/podcast.dart';

import 'audio_voice_preview_test.dart' show PreviewPlayer;

class NativeQueueTestPlayer extends PreviewPlayer {
  final indexEvents = StreamController<int?>.broadcast(sync: true);
  final sources = <AudioSource>[];
  int? selectedIndex = 0;

  @override
  Duration get duration => const Duration(minutes: 2);

  @override
  List<AudioSource> get audioSources => sources;

  @override
  int? get currentIndex => selectedIndex;

  @override
  Stream<int?> get currentIndexStream => indexEvents.stream;

  @override
  Future<Duration?> setAudioSource(
    AudioSource source, {
    bool preload = true,
    int? initialIndex,
    Duration? initialPosition,
  }) async {
    sources..clear()..add(source);
    selectedIndex = 0;
    return super.setAudioSource(source, initialPosition: initialPosition);
  }

  @override
  Future<Duration?> setAudioSources(List<AudioSource> audioSources, {bool preload = true,
      int? initialIndex, Duration? initialPosition, ShuffleOrder? shuffleOrder}) async {
    sources..clear()..addAll(audioSources);
    selectedIndex = initialIndex ?? 0;
    currentPosition = initialPosition ?? Duration.zero;
    processingState = ProcessingState.ready;
    return duration;
  }

  @override
  Future<void> addAudioSource(AudioSource source) async {
    sources.add(source);
  }

  @override
  Future<void> seek(Duration? position, {int? index}) async {
    currentPosition = position ?? Duration.zero;
    if (index != null) {
      selectedIndex = index;
      indexEvents.add(index);
    }
  }

  void nativeAdvance() {
    selectedIndex = 1;
    currentPosition = Duration.zero;
    indexEvents.add(1);
  }

  @override
  Future<void> dispose() async {
    await indexEvents.close();
    await super.dispose();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppSettingsService().setAutoBookmarkEnabled(true);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('com.ryanheise.audio_session'),
      (_) async => null,
    );
  });

  test('folder buttons navigate within the native queue and update resume while paused', () async {
    final player = NativeQueueTestPlayer();
    final service = AudioPlayerService(player: player);
    final tracks = [
      for (final name in ['one.mp3', 'two.mp4', 'three.mp3'])
        PodcastEpisode(title: name, description: '', audioUrl: 'file:///$name', id: 'document_media:$name'),
    ];
    try {
      await service.setUrl(tracks.first.audioUrl, mediaId: tracks.first.id,
          folderId: 'zip', folderTracks: tracks);
      expect(service.canSkipFolderFile(-1), isFalse);
      player.currentPosition = const Duration(seconds: 21);
      await service.skipFolderFile(1);
      expect(player.currentIndex, 1);
      expect(player.currentPosition, Duration.zero);
      expect(player.playing, isFalse);
      final settings = AppSettingsService();
      expect(await settings.getMediaBookmark(tracks.first.id!), 21);
      expect(service.canSkipFolderFile(-1), isTrue);
      expect(service.canSkipFolderFile(1), isTrue);
      await service.skipFolderFile(1);
      expect(service.canSkipFolderFile(1), isFalse);
      await service.skipFolderFile(1);
      expect(player.currentIndex, 2);
      await service.skipFolderFile(-1);
      final mark = (await settings.folderBookmarks())['zip']!;
      expect(mark.mediaId, tracks[1].id);
      expect(mark.position, Duration.zero);
      expect(player.audioSources, hasLength(3));
    } finally {
      await service.stopAndDispose();
    }
  });

  test('call interruption saves the third file and offset across player recreation', () async {
    final tracks = [
      for (var i = 1; i <= 3; i++)
        PodcastEpisode(title: 'Part $i', description: '', id: 'document_media:$i', audioUrl: 'file:///part$i.mp3'),
    ];
    final settings = AppSettingsService();
    final first = NativeQueueTestPlayer();
    final audio = AudioPlayerService(player: first);
    await audio.setUrl(tracks.first.audioUrl, mediaId: tracks.first.id, folderId: 'book', folderTracks: tracks);
    expect(first.sources.map((s) => ((s as IndexedAudioSource).tag as MediaItem).id),
        tracks.map((t) => t.id));
    unawaited(first.play());
    first.nativeAdvance();
    first.selectedIndex = 2;
    first.indexEvents.add(2);
    first.currentPosition = const Duration(milliseconds: 60123);
    first.interrupt();
    await audio.stopAndDispose();
    final single = NativeQueueTestPlayer();
    final standalone = AudioPlayerService(player: single);
    await standalone.setUrl(tracks[1].audioUrl, mediaId: tracks[1].id, title: tracks[1].title);
    single.currentPosition = const Duration(seconds: 5);
    await standalone.stopAndDispose();
    expect(await settings.getMediaBookmark(tracks[1].id!), 5);
    final bookmark = (await settings.folderBookmarks())['book']!;
    expect(bookmark.mediaId, tracks.last.id);
    expect(bookmark.position.inMilliseconds, 60123);
    expect(await settings.getMediaBookmark(tracks.last.id!), 60);
    final next = NativeQueueTestPlayer();
    final resumed = AudioPlayerService(player: next);
    final index = tracks.indexWhere((t) => t.id == bookmark.mediaId);
    await resumed.setUrl(tracks[index].audioUrl, mediaId: tracks[index].id,
        folderId: 'book', folderTracks: tracks, folderIndex: index, folderPosition: bookmark.position);
    expect(next.currentIndex, 2);
    expect(next.currentPosition, bookmark.position);
    next.complete();
    await resumed.stopAndDispose();
    expect((await settings.folderBookmarks())['book'], isNull);
  });

  for (final platform in ['ios', 'android']) {
    test('native SonarTube/Music successor and bookmark $platform', () async {
      final player = NativeQueueTestPlayer();
      final service = AudioPlayerService(player: player, isAndroid: platform == 'android');
      final settings = AppSettingsService();
      try {
        await service.setUrl('https://example.test/first.mp3',
          mediaId: 'sonarmusic:first', title: 'First');
        final nextIndex = await service.queueNextUrl(
          'https://example.test/second.mp3',
          mediaId: 'sonarmusic:second', title: 'Second');
        expect(nextIndex, 1);
        expect(player.audioSources.length, 2);
        expect((player.sources.last as IndexedAudioSource).tag, isA<MediaItem>());
        expect(service.currentIndex, 0);
        expect(await service.queueNextUrl('https://example.test/third.mp3',
          mediaId: 'sonarmusic:third', title: 'Third'), isNull,
          reason: 'Never queue over an already queued successor');
        player.nativeAdvance();
        expect(service.currentIndex, 1);
        player.currentPosition = const Duration(seconds: 12);
        await service.saveCurrentBookmark();
        expect(await settings.getMediaBookmark('sonarmusic:second'), 12);
        expect(await settings.getMediaBookmark('sonarmusic:first'), isNull);
      } finally {
        await service.dispose();
      }
    });
  }
}
