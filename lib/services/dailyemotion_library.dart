import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import 'collection_storage.dart';
import 'dailyemotion.dart';

enum DailyCollection { favorites, recent }

class DailyEmotionLibrary {
  static String _key(DailyCollection list) =>
      'sonarpad_dailyemotion_${list.name}';

  Future<List<DailyVideo>> load(DailyCollection list) async {
    final prefs = await SharedPreferences.getInstance();
    return [
      for (final value in prefs.getStringList(_key(list)) ?? <String>[])
        DailyVideo.fromJson(jsonDecode(value) as Map),
    ];
  }

  Future<void> _edit(
    DailyCollection list,
    void Function(List<DailyVideo>) edit,
  ) => CollectionStorage.run(() async {
    final videos = await load(list);
    edit(videos);
    final prefs = await SharedPreferences.getInstance();
    if (!await prefs.setStringList(_key(list), [
      for (final video in videos) jsonEncode(video.toJson()),
    ])) {
      throw StateError('DailyEmotion storage');
    }
  });

  Future<void> favorite(DailyVideo video, bool add) =>
      _edit(DailyCollection.favorites, (videos) {
        final index = videos.indexWhere((v) => v.id == video.id);
        if (add && index < 0) videos.add(video);
        if (!add && index >= 0) videos.removeAt(index);
      });

  Future<void> move(String id, int direction) =>
      _edit(DailyCollection.favorites, (videos) {
        final index = videos.indexWhere((v) => v.id == id);
        final target = index + direction;
        if (index >= 0 && target >= 0 && target < videos.length) {
          videos.insert(target, videos.removeAt(index));
        }
      });

  Future<void> remember(DailyVideo video) =>
      _edit(DailyCollection.recent, (videos) {
        videos.removeWhere((v) => v.id == video.id);
        videos.insert(0, video);
        if (videos.length > 100) videos.removeRange(100, videos.length);
      });
}
