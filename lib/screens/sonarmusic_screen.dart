import '../utils/status_message.dart';
import '../widgets/clear_favorites_button.dart';
import '../widgets/favorite_reorder.dart';
import '../services/favorite_channel_videos_service.dart';
import 'package:intl/intl.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/semantics.dart';
import 'package:share_plus/share_plus.dart';

import '../l10n/app_localizations.dart';
import '../l10n/localized_dynamic_labels.dart';
import '../models/media_playback_speed.dart';
import '../models/podcast.dart';
import '../services/app_settings_service.dart';
import '../services/recording_feature_access.dart';
import '../services/sonarmusic_library_service.dart';
import '../services/sonarmusic_service.dart';
import '../services/sonartube_service.dart';
import '../utils/app_logger.dart';
import '../utils/sonarmusic_item_subtitle.dart';
import '../widgets/online_ai_audiodescription_action.dart';
import '../widgets/sonartube_save_media_dialog.dart';
import '../widgets/universal_accessible_view.dart';
import 'podcast_episode_player_screen.dart';

class SonarMusicScreen extends StatefulWidget {
  const SonarMusicScreen({super.key, this.collection, this.searchQuery,
    this.searchType = 'all', this.libraryType,
    this.service, this.library, this.latestVideosService});
  final SonarMusicItem? collection;
  final String? searchQuery, libraryType;
  final String searchType;
  final FavoriteChannelVideosService? latestVideosService;
  final SonarMusicService? service;
  final SonarMusicLibraryService? library;
  @override
  State<SonarMusicScreen> createState() => _SonarMusicScreenState();
}

class _SonarMusicScreenState extends State<SonarMusicScreen> {
  static const _searchTypes = <String>[
    'all', 'song', 'album', 'artist', 'playlist', 'video',
  ];

  late final SonarMusicService _service = widget.service ?? SonarMusicService();
  late final SonarMusicLibraryService _library = widget.library ?? SonarMusicLibraryService();
  late final SonarMusicTubeAdapter _exportAdapter = SonarMusicTubeAdapter(_service);
  final TextEditingController _searchController = TextEditingController();
  final AccessibleListController _accessible = AccessibleListController(debugName: 'sonarmusic');
  final FocusNode _searchFocus = FocusNode();
  List<SonarMusicItem> _items = [];
  Set<String> _favorites = {};
  String? _nextToken, _title, _description;
  String _type = 'all';
  bool _searchTypeChanged = false;
  int _page = 1;
  bool _loading = false, _loadingMore = false, _unlocked = false;
  bool _showSuggestions = false;
  Object? _error;
  String? _opening;
  bool get _home => widget.collection == null && widget.searchQuery == null && widget.libraryType == null;
  bool get _busy => _opening != null;
  bool get _isCollection => widget.collection != null;
  bool get _isRecent => widget.libraryType == 'recent';

  String _label(String key) {
    final l10n = AppLocalizations.of(context);
    return switch (key) {
      'all' => l10n.sonarMusicAll,
      'song' => l10n.sonarMusicSong,
      'video' => l10n.sonarMusicVideo,
      'album' => l10n.sonarMusicAlbum,
      'collection' => l10n.sonarMusicOpen,
      'artist' => l10n.sonarMusicArtist,
      'playlist' => l10n.sonarMusicPlaylist,
      'podcast' => l10n.podcasts,
      'episode' => l10n.episodes,
      'favorites' => l10n.sonarMusicFavorites,
      'latest' => l10n.favoriteVideosTitle,
      'recent' => l10n.sonarMusicRecent,
      'open' => l10n.sonarMusicOpen,
      'load' => l10n.sonarMusicLoad,
      'artist_open' => l10n.sonarMusicArtistOpen,
      'album_open' => l10n.sonarMusicAlbumOpen,
      'play_all' => l10n.sonarMusicPlayAll,
      'share' => l10n.sonarMusicShare,
      'add' => l10n.sonarMusicAdd,
      'remove' => l10n.sonarMusicRemove,
      'empty' => l10n.sonarMusicEmpty,
      'invalid' => l10n.sonarMusicInvalid,
      'description' => l10n.sonarMusicDescription,
      'shuffle' => l10n.sonarMusicShuffle,
      'save' => l10n.sonarMusicSave,
      'suggest' => l10n.sonarMusicSuggest,
      'search_hint' => l10n.sonarMusicSearchHint,
      _ => key,
    };
  }

  @override
  void initState() {
    super.initState();
    _type = _searchTypes.contains(widget.searchType) ? widget.searchType : 'all';
    _searchController.text = widget.searchQuery ?? '';
    _showSuggestions = _searchController.text.trim().isNotEmpty;
    _searchController.addListener(_updateSuggestionsVisibility);
    _restoreSearchType();
    _init();
  }
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _service.setLocaleName(AppLocalizations.of(context).localeName);
  }
  Future<void> _init() async {
    final favoriteItems = await _library.favorites();
    final unlocked = await RecordingFeatureAccess.isUnlocked();
    if (!mounted) return;
    setState(() { _favorites = favoriteItems.map((e) => e.key).toSet(); _unlocked = unlocked; });
    if (!_home) await _load();
  }
  Future<void> _restoreSearchType() async {
    if (!_home) return;
    try {
      final saved = await AppSettingsService().loadSonarSearchType(music: true);
      final selected = _searchTypes.contains(saved) ? saved : null;
      if (mounted && !_searchTypeChanged && selected != null) {
        setState(() => _type = selected);
      }
    } catch (e) {
      AppLogger.log('[sonarmusic] search_type_restore_failed type=${e.runtimeType}');
    }
  }

  Future<void> _rememberSearchType(String type) async {
    try {
      await AppSettingsService().saveSonarSearchType(type, music: true);
    } catch (e) {
      AppLogger.log('[sonarmusic] search_type_save_failed type=${e.runtimeType}');
    }
  }

  @override
  void dispose() {
    _searchController.dispose(); _searchFocus.dispose(); super.dispose();
  }

  void _updateSuggestionsVisibility() {
    final visible = _searchController.text.trim().isNotEmpty;
    if (!mounted || visible == _showSuggestions) return;
    // Only insert/remove the transient row at the empty/nonempty boundary.
    // Ordinary typing must not send a fresh list model to VoiceOver.
    setState(() => _showSuggestions = visible);
  }

  Future<void> _load({bool more = false}) async {
    if (_loading || _loadingMore) return;
    final page = more ? _page + 1 : 1;
    final token = more ? _nextToken : null;
    int? firstAppendedIndex;
    setState(() { if (more) { _loadingMore = true; } else { _loading = true; _error = null; } });
    try {
      SonarMusicPage result;
      if (widget.libraryType == 'favorites') {
        result = SonarMusicPage(items: await _library.favorites());
      } else if (widget.libraryType == 'latest') {
        final favorites = await _library.favorites();
        final channels = favorites.where((item) => item.kind == 'artist' || item.kind == 'channel')
          .map((item) => SonarTubeItem(kind: SonarTubeItemKind.channel,
            id: item.browseId ?? item.id, title: item.title, url: item.url ?? '')).toList();
        final latest = await (widget.latestVideosService ?? FavoriteChannelVideosService()).load(channels);
        if (!mounted) return;
        final l10n = AppLocalizations.of(context);
        if (latest.failedChannels > 0) _showError(l10n.favoriteVideosPartial);
        result = SonarMusicPage(items: latest.items.map((item) => SonarMusicItem(
          kind: 'video', id: item.id, videoId: item.id, title: item.title,
          url: item.url, artist: item.channel, artistId: item.channelId,
          duration: item.duration,
          subtitle: DateTime.tryParse(item.published ?? '') != null
              ? DateFormat.yMMMd(l10n.localeName).format(DateTime.parse(item.published!).toLocal())
              : item.published,
        )).toList());
      } else if (widget.libraryType == 'recent') {
        result = SonarMusicPage(items: await _library.recent());
      } else if (widget.collection != null) {
        result = await _service.browse(widget.collection!.browseId ?? widget.collection!.id,
            token: token, page: page, params: widget.collection!.browseParams);
      } else {
        result = await _service.search(widget.searchQuery ?? '', type: _type,
            token: token, page: page);
      }
      if (!mounted) return;
      setState(() {
        if (!more) _items = [];
        final previousCount = _items.length;
        final seen = _items.map((e) => e.key).toSet();
        for (final item in result.items) {
          if (seen.add(item.key)) _items.add(item);
        }
        if (more && _items.length > previousCount) {
          firstAppendedIndex = previousCount;
        }
        _nextToken = result.nextToken;
        // Some YouTube Music album headers return an empty title; keep the
        // collection name already shown in the app bar instead.
        final fetchedTitle = result.title?.trim() ?? '';
        _title = fetchedTitle.isNotEmpty ? fetchedTitle : widget.collection?.title;
        _description = result.description;
        _page = page;
      });
    } catch (e, stack) {
      if (widget.libraryType == 'latest') await AppLogger.log('SonarMusic latest videos failed: $e\n$stack');
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() { _loading = false; _loadingMore = false; });
    }

    // Match SonarTube: after “load more”, VoiceOver goes to the first NEW row,
    // never back to the load button or to an already displayed result.
    if (mounted && firstAppendedIndex != null) {
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted) return;
      await _accessible.focusTo('item_$firstAppendedIndex', animated: false);
    }
  }
  Future<void> _suggest() async {
    final query = _searchController.text.trim();
    if (query.isEmpty) return;
    // A route instead of an AlertDialog is essential on iOS: the old dialog
    // left the focused search field and keyboard reachable through VoiceOver.
    _searchFocus.unfocus();
    FocusScope.of(context).unfocus();
    await SystemChannels.textInput.invokeMethod<void>('TextInput.hide');
    final options = await _service.suggestions(query);
    if (!mounted || options.isEmpty) {
      if (mounted) _showError(_label('empty'));
      return;
    }
    final suggestionsTitle = _label('suggest');
    final choice = await Navigator.of(context).push<String>(
      MaterialPageRoute<String>(
        settings: const RouteSettings(name: '/sonarmusic/suggestions'),
        builder: (_) => _SonarMusicSuggestionsPage(
          title: suggestionsTitle,
          suggestions: options,
        ),
      ),
    );
    if (!mounted || choice == null) return;
    _searchController.text = choice;
    await _search();
  }
  Future<void> _search() async {
    final query = _searchController.text.trim();
    if (query.isEmpty) return;
    await Navigator.push(context, MaterialPageRoute(
      settings: const RouteSettings(name: '/sonarmusic/search'),
      builder: (_) => SonarMusicScreen(searchQuery: query, searchType: _type,
        service: _service, library: _library)));
  }
  Future<void> _openLibrary(String type) async {
    await Navigator.push(context, MaterialPageRoute(
      builder: (_) => SonarMusicScreen(libraryType: type, service: _service, library: _library, latestVideosService: widget.latestVideosService)));
    await _refreshFavorites();
  }
  Future<void> _openLatestVideos() => _openLibrary('latest');

  Future<void> _reorderFavorite(SonarMusicItem item, String action) async {
    if (widget.libraryType != 'favorites') return;
    final index = _items.indexWhere((e)=>e.key==item.key);
    final reordered = await reorderFavorites(context,_items,index,action,(e)=>e.title);
    if (reordered==null || !mounted) return;
    await _library.reorderFavorites(reordered.map((e)=>e.key).toList());
    final updated = await _library.favorites();
    if (!mounted) return;
    setState(()=>_items=updated);
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    final newIndex=_items.indexWhere((e)=>e.key==item.key);
    if (newIndex>=0) await _accessible.focusAccessibleRow('item_$newIndex',mode:AccessibleFocusMode.routeReturnJump,animated:false);
    if (mounted && action == 'sort_favorites') {
      showStatusMessage(context, AppLocalizations.of(context).alphabeticalSortCompleted);
    }
  }

  Future<void> _refreshFavorites() async {
    final fav = await _library.favorites();
    if (mounted) setState(() => _favorites = fav.map((e) => e.key).toSet());
  }
  Future<void> _toggleFavorite(SonarMusicItem item, {String? focusId}) async {
    await _library.toggle(item);
    await _refreshFavorites();
    if (widget.libraryType == 'favorites') await _load();
    if (focusId != null && mounted) {
      await _accessible.refreshAccessibilityRow(focusId);
    }
  }
  Future<void> _openUrl() async {
    final controller = TextEditingController();
    final url = await showDialog<String>(context: context, barrierDismissible: false, builder: (dialog) =>
      AlertDialog(title: Text(_label('open')),
        content: TextField(controller: controller, autofocus: true,
          keyboardType: TextInputType.url, textInputAction: TextInputAction.done,
          decoration: InputDecoration(labelText: _label('open')),
          onSubmitted: (text) => Navigator.pop(dialog, text)),
        actions: [TextButton(onPressed: () => Navigator.pop(dialog), child: Text(AppLocalizations.of(context).cancel)),
          FilledButton(onPressed: () => Navigator.pop(dialog, controller.text), child: Text(_label('open')))]));
    controller.dispose();
    if (url == null || url.trim().isEmpty || !mounted) return;
    try {
      final item = await _service.openUrl(url);
      if (mounted) await _openItem(item);
    } catch (_) { if (mounted) _showError(_label('invalid')); }
  }
  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  void _setSearchType(Object? value) {
    final numeric = value is num ? value.toDouble() : double.tryParse('$value');
    if (numeric == null || !numeric.isFinite) return;
    final index = numeric.round().clamp(0, _searchTypes.length - 1).toInt();
    final type = _searchTypes[index];
    if (_type == type) return;
    _searchTypeChanged = true;
    setState(() => _type = type);
    _rememberSearchType(type);
  }

  Future<void> _shareItem(SonarMusicItem item) async {
    final uri = item.url ?? (item.playable
      ? 'https://music.youtube.com/watch?v=${item.videoId}'
      : 'https://music.youtube.com/browse/${item.browseId ?? item.id}');
    await SharePlus.instance.share(ShareParams(text: uri.trim(), subject: item.title));
  }
  bool _canSave(SonarMusicItem item) =>
      _unlocked &&
      AppLocalizations.of(context).localeName == 'it' &&
      item.playable;
  Future<void> _save(SonarMusicItem item) async {
    if (!_canSave(item)) return;
    await saveSonarTubeMediaWithDestination(context,
      service: _exportAdapter, item: item.toVideoItem());
  }
  bool _canCreateAd(SonarMusicItem item) => _unlocked && item.playable;

  Future<void> _createAd(SonarMusicItem item) async {
    // Both songs and music videos expose a playable YouTube video ID.
    if (!_canCreateAd(item)) return;
    await createAiAudiodescriptionFromSonarTube(context,
      service: _exportAdapter, item: item.toVideoItem());
  }
  Future<void> _openArtist(SonarMusicItem item) async {
    var id = item.kind == 'artist' ? (item.browseId ?? item.id) : item.artistId;
    var name = item.kind == 'artist' ? item.title : (item.artist ?? '');
    if ((id == null || id.isEmpty) && item.playable) {
      try {
        final channel = await SonarTubeService().channelForVideo(item.toVideoItem());
        id = channel.id; name = channel.title;
      } catch (_) { /* Some music tracks expose no artist/channel. */ }
    }
    if (!mounted || id == null || id.isEmpty) { if (mounted) _showError(_label('invalid')); return; }
    await _openItem(SonarMusicItem(kind: 'artist', id: id, browseId: id,
      title: name.isEmpty ? _label('artist') : name));
  }
  Future<void> _openVideoInfo(SonarMusicItem item, String mode) async {
    if (!item.playable || !mounted) return;
    await Navigator.push(context, MaterialPageRoute(
      settings: RouteSettings(name: '/sonarmusic/$mode'),
      builder: (_) => SonarMusicVideoInfoScreen(item: item, mode: mode)));
  }
  Future<void> _openAlbum(SonarMusicItem item) async {
    if (item.albumId == null) return;
    await _openItem(SonarMusicItem(kind: 'album', id: item.albumId!,
      browseId: item.albumId, title: item.album ?? _label('album')));
  }
  Future<PodcastEpisode> _episode(SonarMusicItem item, {bool afterPlaybackFailure = false}) async {
    final media = afterPlaybackFailure
        ? await _service.recoverPlayback(item)
        : await _service.resolveForPlayback(item);
    return PodcastEpisode(id: 'sonarmusic:${item.videoId}',
      title: media.title, description: media.channel ?? item.artist ?? '',
      audioUrl: media.audioUrl, videoUrl: media.videoUrl,
      audioTracks: media.audioTracks,
      selectedAudioTrackId: media.selectedAudioTrackId, isLive: media.isLive,
      resolutionDiagnostic: media.resolutionDiagnostic);
  }
  Future<void> _play(SonarMusicItem item, {bool shuffle = false, bool forceAutoplay = false}) async {
    if (_busy || !item.playable) return;
    setState(() => _opening = item.key);
    try {
      var queue = _items.where((i) => i.playable).toList();
      if (shuffle) queue = List.of(queue)..shuffle();
      var current = queue.indexWhere((i) => i.key == item.key);
      if (current < 0) { queue = [item]; current = 0; }
      final first = await _episode(item);
      queue[current] = item.withResolvedTitle(first.title);
      await _library.remember(queue[current]);
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      final prefs = AppSettingsService();
      final autoplay = await prefs.isSonarTubeAutoplayEnabled();
      if (!mounted) return;
      SonarMusicItem currentItem() => queue[current];
      int? prefetchedIndex;
      Future<PodcastEpisode?>? prefetchedEpisode;
      Future<PodcastEpisode?> previewNext() async {
        final target = current + 1;
        if (target >= queue.length) return null;
        if (prefetchedIndex != target || prefetchedEpisode == null) {
          prefetchedIndex = target;
          prefetchedEpisode = _episode(queue[target]);
        }
        try {
          return await prefetchedEpisode!;
        } catch (_) {
          prefetchedIndex = null;
          prefetchedEpisode = null;
          rethrow;
        }
      }
      Future<PodcastEpisode?> navigate(int direction) async {
        final target = current + direction;
        if (target < 0 || target >= queue.length) return null;
        final next = queue[target];
        final result = direction == 1 && prefetchedIndex == target && prefetchedEpisode != null
            ? await prefetchedEpisode!
            : await _episode(next); // Never advance on a failed resolve.
        if (result == null) return null;
        queue[target] = next.withResolvedTitle(result.title);
        await _library.remember(queue[target]);
        current = target;
        prefetchedIndex = null;
        prefetchedEpisode = null;
        return result;
      }
      final extra = <PodcastPlayerExtraAction>[
        PodcastPlayerExtraAction(id: 'favorite', label: () =>
          _favorites.contains(currentItem().key) ? _label('remove') : _label('add'),
          icon: Icons.favorite_border, onPressed: () => _toggleFavorite(currentItem())),
        PodcastPlayerExtraAction(id: 'share', label: () => _label('share'),
          icon: Icons.share, pauseBeforeOpen: true,
          onPressed: () => _shareItem(currentItem())),
        PodcastPlayerExtraAction(id: 'artist', label: () => _label('artist_open'),
          icon: Icons.person_outline, pauseBeforeOpen: true,
          onPressed: () => _openArtist(currentItem())),
        if (item.albumId != null)
          PodcastPlayerExtraAction(id: 'album', label: () => _label('album_open'),
            icon: Icons.album_outlined, pauseBeforeOpen: true,
            onPressed: () => _openAlbum(currentItem())),
        if (item.kind == 'video') ...[
          PodcastPlayerExtraAction(id: 'comments',
            label: () => l10n.sonarTubeViewComments, icon: Icons.comment_outlined,
            pauseBeforeOpen: true,
            onPressed: () => _openVideoInfo(currentItem(), 'comments')),
          PodcastPlayerExtraAction(id: 'transcript',
            label: () => l10n.sonarTubeTranscribeVideo, icon: Icons.subject,
            pauseBeforeOpen: true,
            onPressed: () => _openVideoInfo(currentItem(), 'transcript')),
          PodcastPlayerExtraAction(id: 'description',
            label: () => l10n.sonarTubeViewDescription,
            icon: Icons.description_outlined, pauseBeforeOpen: true,
            onPressed: () => _openVideoInfo(currentItem(), 'description')),
        ],
        if (_canSave(item))
          PodcastPlayerExtraAction(id: 'save_media', label: () => _label('save'),
            icon: Icons.download_outlined, pauseBeforeOpen: true,
            onPressed: () => _save(currentItem())),
        if (_canCreateAd(item))
          PodcastPlayerExtraAction(id: 'create_ad',
            label: () => l10n.audioDescriptionCreateAiTitle,
            icon: Icons.auto_awesome, pauseBeforeOpen: true,
            onPressed: () => _createAd(currentItem())),
      ];
      if (mounted) setState(() => _opening = null);
      await Navigator.push<void>(context, MaterialPageRoute(
        settings: const RouteSettings(name: '/sonarmusic/player'),
        builder: (_) => PodcastEpisodePlayerScreen(
          speedCategory: MediaPlaybackSpeedCategory.sonartube,
          episode: first,
          // Songs and album tracks can also resolve to progressive MP4 media.
          // Use the same initialization as SonarTube, regardless of search kind.
          isVideoSupported: true,
          startWithVideoThenRestorePreference: true,
          refreshEpisode: () => _episode(currentItem(), afterPlaybackFailure: true),
          retryEpisode: () => _episode(currentItem()),
          navigateEpisode: queue.length > 1 ? navigate : null,
          previewNextEpisode: queue.length > 1 ? previewNext : null,
          hasPreviousEpisode: () => current > 0,
          hasNextEpisode: () => current + 1 < queue.length,
          previousEpisodeLabel: l10n.sonarTubePreviousTrack,
          nextEpisodeLabel: l10n.sonarTubeNextTrack,
          showPreviousEpisodeAction: true,
          showNextEpisodeAction: true,
          autoNavigateNext: forceAutoplay || autoplay,
          extraActions: extra,
        )));
    } catch (error, stackTrace) {
      // Diagnostic disk I/O must not postpone the localized error or leave
      // the result disabled while a playback failure is being reported.
      unawaited(AppLogger.log(
        'SonarMusic playback failed error=$error\n$stackTrace',
      ));
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        _showError(l10n.error(l10n.technicalErrorGeneric));
      }
    }
    finally {
      if (mounted) {
        setState(() => _opening = null);
        await _restoreItemFocus(item);
      }
    }
  }
  Future<void> _restoreItemFocus(SonarMusicItem item) async {
    if (!mounted) return;
    final index = _items.indexWhere((entry) => entry.key == item.key);
    if (index < 0) return;
    await _accessible.focusToReturn('item_$index');
  }
  Future<void> _openItem(SonarMusicItem item) async {
    if (_busy || !mounted || !item.available) return;
    if (item.playable) return _play(item);
    if (item.browsable) {
      await Navigator.push<void>(context, MaterialPageRoute(
        settings: const RouteSettings(name: '/sonarmusic/collection'),
        builder: (_) => SonarMusicScreen(collection: item,
          service: _service, library: _library)));
      await _refreshFavorites();
      await _restoreItemFocus(item);
    }
  }
  Future<void> _playAll({bool shuffle = false}) async {
    final playable = _items.where((i) => i.playable).toList();
    if (playable.isEmpty) return;
    if (shuffle) playable.shuffle();
    await _play(playable.first, shuffle: shuffle, forceAutoplay: true);
  }

  Future<void> _deleteRecent(SonarMusicItem item) async {
    if (!_isRecent) return;
    await _library.removeRecent(item);
    if (!mounted) return;
    setState(() => _items.removeWhere((entry) => entry.key == item.key));
  }

  Future<void> _clearHistory() async {
    if (!_isRecent) return;
    final l10n = AppLocalizations.of(context);
    final confirm = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.clearHistory),
        content: Text(l10n.sonarMusicRecent),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel)),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.clear)),
        ],
      ),
    );
    if (confirm != true) return;
    await _library.clearHistory();
    if (!mounted) return;
    setState(() => _items = []);
  }

  String _itemTitle(SonarMusicItem item) {
    final l10n = AppLocalizations.of(context);
    if (item.kind == 'collection' &&
        item.title.toLowerCase() == l10n.sonarMusicAlbum.toLowerCase()) {
      return l10n.sonarMusicAllAlbums;
    }
    return item.title;
  }

  String _itemSubtitle(SonarMusicItem item) {
    final l10n = AppLocalizations.of(context);
    return sonarMusicItemSubtitle(
      title: _itemTitle(item),
      kind: item.kind,
      kindLabel: _label(item.kind),
      artist: item.artist,
      duration: item.duration,
      subtitle: item.subtitle,
      formatDuration: (raw) =>
          l10n.sourceDurationValue(l10n.formatMediaResultDuration(raw)),
    );
  }

  Widget _itemVisual(SonarMusicItem item, int i) {
    final isFav = _favorites.contains(item.key);
    final subtitle = _itemSubtitle(item);
    final actions = <CustomSemanticsAction, VoidCallback>{
      if (widget.libraryType == 'favorites')
        for (final a in favoriteReorderActions(AppLocalizations.of(context),i,_items.length))
          CustomSemanticsAction(label:a.label):()=>_reorderFavorite(item,a.id),
      if (_isRecent) CustomSemanticsAction(
        label: AppLocalizations.of(context).deleteItem): () => _deleteRecent(item),
      CustomSemanticsAction(label: isFav ? _label('remove') : _label('add')):
        () => _toggleFavorite(item, focusId: 'item_$i'),
      CustomSemanticsAction(label: _label('share')):
        () => _shareItem(item),
      if (item.playable) CustomSemanticsAction(label: _label('artist_open')):
        () => _openArtist(item),
      if (item.albumId != null) CustomSemanticsAction(label: _label('album_open')):
        () => _openAlbum(item),
      if (item.kind == 'video') ...{
        CustomSemanticsAction(label: AppLocalizations.of(context).sonarTubeViewComments):
          () => _openVideoInfo(item, 'comments'),
        CustomSemanticsAction(label: AppLocalizations.of(context).sonarTubeTranscribeVideo):
          () => _openVideoInfo(item, 'transcript'),
        CustomSemanticsAction(label: AppLocalizations.of(context).sonarTubeViewDescription):
          () => _openVideoInfo(item, 'description'),
      },
      if (_canSave(item)) CustomSemanticsAction(label: _label('save')):
        () => _save(item),
      if (_canCreateAd(item)) CustomSemanticsAction(
        label: AppLocalizations.of(context).audioDescriptionCreateAiTitle):
        () => _createAd(item),
    };
    return Semantics(
      container: true, button: true,
      label: [_itemTitle(item), subtitle].where((value) => value.isNotEmpty).join(', '),
      onTap: !_busy ? () => _openItem(item) : null,
      customSemanticsActions: actions,
      child: ExcludeSemantics(child: Card(child: Column(children: [
        ListTile(
          leading: item.thumbnail != null ? Image.network(item.thumbnail!,
            width: 56, height: 56, errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.music_note)) : const Icon(Icons.music_note),
          title: Text(_itemTitle(item)), subtitle: Text(subtitle),
          onTap: !_busy ? () => _openItem(item) : null),
        Wrap(spacing: 4, children: [
          if (widget.libraryType == 'favorites') favoriteReorderButtons(AppLocalizations.of(context),i,_items.length,(a)=>_reorderFavorite(item,a)),
          if (_isRecent) IconButton(
            key: ValueKey('sonarmusic_delete_recent_${item.key}'),
            tooltip: AppLocalizations.of(context).deleteItem,
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _deleteRecent(item)),
          IconButton(tooltip: isFav ? _label('remove') : _label('add'),
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
            onPressed: () => _toggleFavorite(item, focusId: 'item_$i')),
          IconButton(tooltip: _label('share'), icon: const Icon(Icons.share),
            onPressed: () => _shareItem(item)),
          if (item.playable) IconButton(tooltip: _label('artist_open'),
            icon: const Icon(Icons.person), onPressed: () => _openArtist(item)),
          if (item.albumId != null) IconButton(tooltip: _label('album_open'),
            icon: const Icon(Icons.album), onPressed: () => _openAlbum(item)),
          if (item.kind == 'video') IconButton(
            tooltip: AppLocalizations.of(context).sonarTubeViewComments,
            icon: const Icon(Icons.comment_outlined),
            onPressed: () => _openVideoInfo(item, 'comments')),
          if (item.kind == 'video') IconButton(
            tooltip: AppLocalizations.of(context).sonarTubeTranscribeVideo,
            icon: const Icon(Icons.subject),
            onPressed: () => _openVideoInfo(item, 'transcript')),
          if (item.kind == 'video') IconButton(
            tooltip: AppLocalizations.of(context).sonarTubeViewDescription,
            icon: const Icon(Icons.description_outlined),
            onPressed: () => _openVideoInfo(item, 'description')),
          if (_canSave(item)) IconButton(tooltip: _label('save'),
            icon: const Icon(Icons.download), onPressed: () => _save(item)),
          if (_canCreateAd(item)) IconButton(
            tooltip: AppLocalizations.of(context).audioDescriptionCreateAiTitle,
            icon: const Icon(Icons.auto_awesome), onPressed: () => _createAd(item)),
        ]),
      ]))));
  }
  Widget _buildList() {
    final l10n = AppLocalizations.of(context);
    final rows = <AccessibleListRow>[
      if (widget.libraryType == 'favorites')
        AccessibleListRow(id: 'latest_videos', title: l10n.favoriteVideosLatest, kind: 'button',
          flutterChild: OutlinedButton(onPressed: _openLatestVideos, child: Text(l10n.favoriteVideosLatest))),
    ];
    if (_isRecent && _items.isNotEmpty) {
      rows.add(AccessibleListRow(
        id: 'clear_history', title: l10n.clearHistory, kind: 'button',
        flutterChild: OutlinedButton.icon(
          key: const ValueKey('sonarmusic_clear_history'),
          onPressed: _clearHistory,
          icon: const Icon(Icons.delete_sweep),
          label: Text(l10n.clearHistory))));
    }
    if (_home) {
      for (final type in ['favorites', 'recent', 'open']) {
        rows.add(AccessibleListRow(id: type, title: _label(type), kind: 'button',
          flutterChild: OutlinedButton(onPressed: () => type == 'open'
            ? _openUrl() : _openLibrary(type), child: Text(_label(type)))));
      }
      rows.add(AccessibleListRow(id: 'search_field', title: l10n.search,
        kind: 'textField', value: _searchController.text,
        placeholder: _label('search_hint'), textInputAction: 'search',
        onSubmitted: (_) => _search(),
        flutterChild: TextField(controller: _searchController,
          focusNode: _searchFocus,
          decoration: InputDecoration(labelText: _label('search_hint'),
            prefixIcon: const Icon(Icons.search),
            suffixIcon: IconButton(icon: const Icon(Icons.clear),
              tooltip: l10n.clearSearch,
              onPressed: () { _searchController.clear(); _searchFocus.requestFocus(); })),
          onSubmitted: (_) => _search())));
      final typeIndex = _searchTypes.indexOf(_type);
      rows.add(AccessibleListRow(
        id: 'search_type',
        title: l10n.sonarTubeSearchType,
        kind: 'slider',
        accessibilityButtonTrait: false,
        value: _label(_type),
        valueLabel: _label(_type),
        sliderValue: typeIndex.toDouble(),
        sliderMin: 0,
        sliderMax: (_searchTypes.length - 1).toDouble(),
        sliderStep: 1,
        options: [
          for (var index = 0; index < _searchTypes.length; index++)
            AccessibleOption(value: index, label: _label(_searchTypes[index])),
        ],
        sliderIncreasedValueLabel: _label(
          _searchTypes[(typeIndex + 1).clamp(0, _searchTypes.length - 1).toInt()],
        ),
        sliderDecreasedValueLabel: _label(
          _searchTypes[(typeIndex - 1).clamp(0, _searchTypes.length - 1).toInt()],
        ),
        onValueChanged: _setSearchType,
      ));
      if (_showSuggestions) {
        rows.add(AccessibleListRow(id: 'suggest', title: _label('suggest'), kind: 'button',
          flutterChild: OutlinedButton(onPressed: _suggest, child: Text(_label('suggest')))));
      }
      rows.add(AccessibleListRow(id: 'search', title: l10n.search, kind: 'button',
        flutterChild: FilledButton(onPressed: _search, child: Text(l10n.search))));
    }
    if (_isCollection) {
      // The collection title is already the AppBar title. Adding it here
      // created a duplicate (sometimes empty) VoiceOver element between
      // Back and Play all on album pages.
      if (_description?.trim().isNotEmpty == true) {
        rows.add(AccessibleListRow(
          id: 'description', title: _description!.trim(), kind: 'text',
          accessibilityButtonTrait: false));
      }
    }
    if ((_isCollection || widget.libraryType != null) && _items.any((e) => e.playable)) {
      rows.add(AccessibleListRow(id: 'play_all', title: _label('play_all'),
        kind: 'button', flutterChild: FilledButton.icon(
          icon: const Icon(Icons.play_arrow), label: Text(_label('play_all')),
          onPressed: _playAll)));
      rows.add(AccessibleListRow(id: 'shuffle', title: _label('shuffle'),
        kind: 'button', flutterChild: OutlinedButton.icon(
          icon: const Icon(Icons.shuffle), label: Text(_label('shuffle')),
          onPressed: () => _playAll(shuffle: true))));
    }
    if (_loading) {
      rows.add(AccessibleListRow(id: 'loading',
        title: l10n.loading, kind: 'text'));
    }
    if (_error != null) {
      rows.add(AccessibleListRow(id: 'error',
        title: l10n.technicalErrorGeneric, kind: 'text'));
      rows.add(AccessibleListRow(id: 'retry', title: l10n.retry,
        kind: 'button', flutterChild: FilledButton(onPressed: _load,
          child: Text(l10n.retry))));
    }
    if (!_home && !_loading && _items.isEmpty && _error == null) {
      rows.add(AccessibleListRow(id: 'empty', title: _label('empty'), kind: 'text'));
    }
    for (var i=0; i<_items.length; i++) {
      final item = _items[i];
      final isFav = _favorites.contains(item.key);
      rows.add(AccessibleListRow(id: 'item_$i', title: _itemTitle(item),
        subtitle: _itemSubtitle(item),
        enabled: item.available && !_busy,
        actions: [
          if (widget.libraryType == 'favorites') ...favoriteReorderActions(l10n,i,_items.length),
          if (_isRecent) AccessibleCustomAction(id: 'delete_recent', label: l10n.deleteItem),
          AccessibleCustomAction(id: 'favorite', label: isFav ? _label('remove') : _label('add')),
          AccessibleCustomAction(id: 'share', label: _label('share')),
          if (item.playable) AccessibleCustomAction(id: 'artist', label: _label('artist_open')),
          if (item.albumId != null) AccessibleCustomAction(id: 'album', label: _label('album_open')),
          if (item.kind == 'video') ...[
            AccessibleCustomAction(id: 'comments', label: l10n.sonarTubeViewComments),
            AccessibleCustomAction(id: 'transcript', label: l10n.sonarTubeTranscribeVideo),
            AccessibleCustomAction(id: 'description', label: l10n.sonarTubeViewDescription),
          ],
          if (_canSave(item)) AccessibleCustomAction(id: 'save_media', label: _label('save')),
          if (_canCreateAd(item)) AccessibleCustomAction(
            id: 'create_ai_audiodescription', label: l10n.audioDescriptionCreateAiTitle),
        ],
        visualActions: [
          if (widget.libraryType == 'favorites') ...favoriteReorderVisuals(l10n,i,_items.length),
          if (_isRecent) AccessibleVisualAction(
            id: 'delete_recent', label: l10n.deleteItem, icon: 'remove'),
        ],
        flutterChild: _itemVisual(item, i)));
    }
    if (_nextToken != null && _nextToken!.isNotEmpty) {
      rows.add(AccessibleListRow(id: 'more', title: _label('load'),
        kind: 'button', enabled: !_loadingMore,
        flutterChild: FilledButton(onPressed: _loadingMore ? null : () => _load(more: true),
          child: Text(_loadingMore ? l10n.loading : _label('load')))));
    }
    return UniversalAccessibleList(debugTag: 'sonarmusic',
        transientRowIds: const ['suggest'],
        controller: _accessible, sections: [AccessibleListSection(rows: rows)],
      onEvent: (event) async {
        final id = event.id ?? '';
        if (id == 'search_field' && event.type == 'textChanged') {
          _searchController.text = event.value?.toString() ?? ''; return;
        }
        if (id == 'search_field' && event.type == 'submit') { await _search(); return; }
        if (id.startsWith('item_')) {
          final index = int.tryParse(id.substring(5));
          if (index == null || index < 0 || index >= _items.length) return;
          final item = _items[index];
          if (event.type == 'activate') await _openItem(item);
          if (event.type == 'customAction') {
            switch (event.action) {
              case 'move_up': case 'move_down': case 'move_position': case 'sort_favorites': await _reorderFavorite(item,event.action!);
              case 'delete_recent': await _deleteRecent(item);
              case 'favorite': await _toggleFavorite(item, focusId: id);
              case 'share': await _shareItem(item);
              case 'artist': await _openArtist(item);
              case 'album': await _openAlbum(item);
              case 'comments': await _openVideoInfo(item, 'comments');
              case 'transcript': await _openVideoInfo(item, 'transcript');
              case 'description': await _openVideoInfo(item, 'description');
              case 'save_media': await _save(item);
              case 'create_ai_audiodescription': await _createAd(item);
            }
          }
          return;
        }
        if (event.type != 'activate') return;
        if (id == 'clear_history') await _clearHistory();
        if (id == 'search') await _search();
        if (id == 'suggest') await _suggest();
        if (id == 'favorites' || id == 'recent') await _openLibrary(id);
        if (id == 'latest_videos') await _openLatestVideos();
        if (id == 'open') await _openUrl();
        if (id == 'retry') await _load();
        if (id == 'more') await _load(more: true);
        if (id == 'play_all') await _playAll();
        if (id == 'shuffle') await _playAll(shuffle: true);
      });
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: widget.searchQuery != null
      ? SonarpadAppBar(
          automaticallyImplyLeading: false,
          leading: SonarpadBackButton(
            key: const ValueKey('sonarmusic_search_results_back'),
            onPressed: () => Navigator.pop(context),
          ),
        )
      : SonarpadAppBar(title: Text(_home ? 'SonarMusic'
          : widget.libraryType != null ? _label(widget.libraryType!)
          : _isCollection ? (_title ?? widget.collection!.title) : 'SonarMusic'),
          actions: [
            if (widget.libraryType == 'favorites' && !_loading && _items.isNotEmpty)
              ClearFavoritesButton(onClear: () async {
                await _library.clearFavorites();
                if (!mounted) return;
                await _refreshFavorites();
                if (mounted) await _load();
              }),
          ]),
    body: SafeArea(child: _buildList()));
}

/// Full-screen suggestions route: no input field, keyboard, underlying
/// search controls, or duplicate "Ignore" action in VoiceOver's traversal.
class _SonarMusicSuggestionsPage extends StatelessWidget {
  const _SonarMusicSuggestionsPage({
    required this.title,
    required this.suggestions,
  });

  final String title;
  final List<String> suggestions;

  @override
  Widget build(BuildContext context) => Scaffold(
    // One standard Back control, including Sonarpad's Home action, instead
    // of a separate Cancel control without the shared navigation semantics.
    appBar: SonarpadAppBar(title: Text(title)),
    body: ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) => ListTile(
        title: Text(suggestions[index]),
        onTap: () => Navigator.of(context).pop(suggestions[index]),
      ),
    ),
  );
}

/// Read-only video information. Reuses SonarTube's existing comments,
/// transcript and description services, without duplicating their parsers.
class SonarMusicVideoInfoScreen extends StatefulWidget {
  const SonarMusicVideoInfoScreen({super.key, required this.item, required this.mode});
  final SonarMusicItem item;
  final String mode;
  @override
  State<SonarMusicVideoInfoScreen> createState() => _SonarMusicVideoInfoScreenState();
}
class _SonarMusicVideoInfoScreenState extends State<SonarMusicVideoInfoScreen> {
  final _tube = SonarTubeService();
  final _accessible = AccessibleListController(debugName: 'sonarmusic-info');
  List<String> _lines = [];
  String? _next;
  int _page = 1;
  bool _loading = false;
  String? _error;
  @override
  void initState() { super.initState(); _load(); }
  Future<void> _load({bool more = false}) async {
    if (_loading) return;
    setState(() { _loading = true; _error = null; });
    try {
      final video = widget.item.toVideoItem();
      List<String> lines;
      String? next;
      if (widget.mode == 'comments') {
        final page = await _tube.comments(video,
          token: more ? _next : null, page: more ? _page + 1 : 1);
        lines = page.items.map((comment) => [
          if (comment.author != null) comment.author!,
          comment.text,
          if (comment.published != null) comment.published!,
        ].join(', ')).toList();
        next = page.nextToken;
      } else if (widget.mode == 'transcript') {
        final transcript = await _tube.transcribe(video);
        lines = transcript.paragraphs.isNotEmpty
          ? transcript.paragraphs : [transcript.text];
      } else {
        lines = [await _tube.videoDescription(video)];
      }
      if (!mounted) return;
      setState(() {
        if (more) { _lines.addAll(lines); _page++; }
        else { _lines = lines; _page = 1; }
        _next = next;
      });
    } on SonarTubeTranscriptUnavailableException {
      if (mounted) setState(() => _lines = [AppLocalizations.of(context).sonarTubeNoTranscript]);
    } catch (e) { if (mounted) setState(() => _error = '$e'); }
    finally { if (mounted) setState(() => _loading = false); }
  }
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final title = widget.mode == 'comments' ? l10n.sonarTubeViewComments
      : widget.mode == 'transcript' ? l10n.sonarTubeTranscribeVideo
      : l10n.sonarTubeViewDescription;
    final rows = <AccessibleListRow>[
      if (_loading) AccessibleListRow(id: 'loading', title: l10n.loading,
        kind: 'text', accessibilityButtonTrait: false),
      if (_error != null) AccessibleListRow(id: 'error',
        title: l10n.technicalErrorGeneric,
        kind: 'text', accessibilityButtonTrait: false),
      if (_error != null) AccessibleListRow(id: 'retry', title: l10n.retry,
        flutterChild: FilledButton(onPressed: _load, child: Text(l10n.retry))),
      for (var i = 0; i < _lines.length; i++) AccessibleListRow(
        id: 'text_$i', title: _lines[i], kind: 'text',
        accessibilityButtonTrait: false,
        flutterChild: Padding(padding: const EdgeInsets.all(12),
          child: SelectableText(_lines[i]))),
      if (_next != null && _next!.isNotEmpty) AccessibleListRow(
        id: 'more', title: l10n.sonarTubeLoadMore,
        flutterChild: FilledButton(onPressed: () => _load(more: true),
          child: Text(l10n.sonarTubeLoadMore))),
    ];
    return Scaffold(appBar: SonarpadAppBar(title: Text(title)),
      body: UniversalAccessibleList(controller: _accessible,
        sections: [AccessibleListSection(rows: rows)],
        onEvent: (event) async {
          if (event.type == 'activate' && event.id == 'retry') await _load();
          if (event.type == 'activate' && event.id == 'more') await _load(more: true);
        }));
  }
}
