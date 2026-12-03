import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import 'collection_storage.dart';
import 'dailyemotion.dart';

enum DailyCollection { favorites, recent, favoriteChannels }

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
      throw StateError(_key(list));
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

  Future<List<DailyChannel>> loadChannels() async {
    final prefs = await SharedPreferences.getInstance();
    return [
      for (final encoded
          in prefs.getStringList(_key(DailyCollection.favoriteChannels)) ??
              <String>[])
        if (jsonDecode(encoded) case {
          'id': final String id,
          'title': final String title,
        })
          (id: id, title: title),
    ];
  }

  Future<void> _editChannels(void Function(List<DailyChannel>) edit) =>
      CollectionStorage.run(() async {
        final items = await loadChannels();
        edit(items);
        final prefs = await SharedPreferences.getInstance();
        final key = _key(DailyCollection.favoriteChannels);
        if (!await prefs.setStringList(key, [
          for (final c in items) jsonEncode({'id': c.id, 'title': c.title}),
        ])) {
          throw StateError(key);
        }
      });

  Future<void> favoriteChannel(DailyChannel channel, bool add) =>
      _editChannels((items) {
        if (!add) {
          items.removeWhere((c) => c.id == channel.id);
        } else if (!items.any((c) => c.id == channel.id)) {
          items.add(channel);
        }
      });

  Future<void> moveChannel(String id, int direction) => _editChannels((items) {
    final i = items.indexWhere((c) => c.id == id);
    final target = i + direction;
    if (i >= 0 && target >= 0 && target < items.length) {
      items.insert(target, items.removeAt(i));
    }
  });

  Future<void> remember(DailyVideo video) =>
      _edit(DailyCollection.recent, (videos) {
        videos.removeWhere((v) => v.id == video.id);
        videos.insert(0, video);
        if (videos.length > 100) videos.removeRange(100, videos.length);
      });
}
