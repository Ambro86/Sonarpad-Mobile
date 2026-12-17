import '../widgets/clear_favorites_button.dart';
import '../widgets/favorite_reorder.dart';
import 'package:intl/intl.dart';
import '../services/favorite_channel_videos_service.dart';
import '../models/media_playback_speed.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:share_plus/share_plus.dart';

import '../l10n/app_localizations.dart';
import '../l10n/localized_dynamic_labels.dart';
import '../models/podcast.dart';
import '../services/document_library_service.dart';
import '../services/app_settings_service.dart';
import '../services/sonartube_favorites_service.dart';
import '../services/sonartube_history_service.dart';
import '../services/recording_feature_access.dart';
import '../services/sonartube_service.dart';
import '../utils/app_logger.dart';
import '../utils/status_message.dart';
import '../widgets/sonartube_save_media_dialog.dart';
import '../widgets/online_ai_audiodescription_action.dart';
import '../widgets/universal_accessible_view.dart';
import 'document_reader_screen.dart';
import 'podcast_episode_player_screen.dart';

class SonarTubeScreen extends StatefulWidget {
  const SonarTubeScreen({
    super.key,
    this.collection,
    this.latestChannels,
    this.latestVideosService,
    this.searchQuery,
    this.searchType = SonarTubeSearchType.all,
    this.service,
    this.favoritesService,
    this.historyService,
    this.showChannelPlaylists = false,
    this.showChannelShorts = false,
    this.showChannelCourses = false,
    this.showChannelPodcasts = false,
  }) : assert(collection == null || searchQuery == null),
       assert(!showChannelPlaylists || !showChannelShorts),
       assert(!showChannelCourses || (!showChannelPlaylists && !showChannelShorts && !showChannelPodcasts)),
       assert(!showChannelPodcasts || (!showChannelPlaylists && !showChannelShorts));

  final FavoriteChannelVideosService? latestVideosService;
  final List<SonarTubeItem>? latestChannels;
  final SonarTubeItem? collection;
  final String? searchQuery;
  final SonarTubeSearchType searchType;
  final bool showChannelPlaylists;
  final bool showChannelShorts;
  final bool showChannelCourses;
  final bool showChannelPodcasts;
  final SonarTubeService? service;
  final SonarTubeFavoritesService? favoritesService;
  final SonarTubeHistoryService? historyService;

  @override
  State<SonarTubeScreen> createState() => _SonarTubeScreenState();
}

class _SonarTubeScreenState extends State<SonarTubeScreen> {
  late final SonarTubeService _service = widget.service ?? SonarTubeService();
  late final SonarTubeFavoritesService _favoritesService =
      widget.favoritesService ?? SonarTubeFavoritesService();
  late final SonarTubeHistoryService _historyService =
      widget.historyService ?? SonarTubeHistoryService();
  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();
  final GlobalKey _searchSemanticsFocusKey = GlobalKey(
    debugLabel: 'sonartube_search_semantics_target',
  );
  final AccessibleListController _accessibleListController =
      AccessibleListController(debugName: 'sonartube');
  final GlobalKey _loadMoreFocusTargetKey = GlobalKey(
    debugLabel: 'sonartube_load_more_target',
  );
  int? _loadMoreFocusIndex;
  List<SonarTubeItem> _items = const [];
  Set<String> _favoriteKeys = const {};
  String? _query;
  late SonarTubeSearchType _searchType = widget.searchType;
  bool _searchTypeChanged = false;
  String? _nextToken;
  int _page = 1;
  SonarTubeChannelSort _channelSort = SonarTubeChannelSort.newest;
  bool _loading = false;
  bool _loadingMore = false;
  bool _saveMediaUnlocked = false;
  String? _resolvingId;
  String? _openingItemKey;
  Object? _error;

  bool get _itemOpenInProgress => _openingItemKey != null;

  bool get _isCollection => widget.collection != null;
  bool get _isChannelPlaylists =>
      widget.showChannelPlaylists &&
      widget.collection?.kind == SonarTubeItemKind.channel;
  bool get _isChannelShorts =>
      widget.showChannelShorts &&
      widget.collection?.kind == SonarTubeItemKind.channel;
  bool get _isChannelCourses =>
      widget.showChannelCourses &&
      widget.collection?.kind == SonarTubeItemKind.channel;
  bool get _isChannelPodcasts =>
      widget.showChannelPodcasts &&
      widget.collection?.kind == SonarTubeItemKind.channel;
  bool get _isChannelCollection =>
      !_isChannelPlaylists &&
      !_isChannelShorts &&
      !_isChannelCourses &&
      !_isChannelPodcasts &&
      widget.collection?.kind == SonarTubeItemKind.channel;
  bool get _isPlaylistCollection =>
      widget.collection?.kind == SonarTubeItemKind.playlist;
  bool get _hasCollectionFavoriteButton =>
      _isChannelCollection || _isPlaylistCollection;
  bool get _isSearchResults => widget.searchQuery != null || widget.latestChannels != null;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _service.setLocaleName(AppLocalizations.of(context).localeName);
  }

  @override
  void initState() {
    super.initState();
    assert(
      (!widget.showChannelPlaylists && !widget.showChannelShorts && !widget.showChannelCourses && !widget.showChannelPodcasts) ||
          widget.collection?.kind == SonarTubeItemKind.channel,
    );
    _restoreSearchType();
    _loadFavoriteKeys();
    _loadSaveMediaAccess();
    WidgetsBinding.instance.addPostFrameCallback((_) => _initializeInitialContent());
  }


  Future<void> _restoreSearchType() async {
    if (_isCollection || _isSearchResults) return;
    try {
      final saved = await AppSettingsService().loadSonarSearchType(music: false);
      final selected = SonarTubeSearchType.values.where((type) => type.name == saved).firstOrNull;
      if (mounted && !_searchTypeChanged && selected != null) {
        setState(() => _searchType = selected);
      }
    } catch (e) {
      AppLogger.log('[sonartube] search_type_restore_failed type=${e.runtimeType}');
    }
  }

  Future<void> _rememberSearchType(String type) async {
    try {
      await AppSettingsService().saveSonarSearchType(type, music: false);
    } catch (e) {
      AppLogger.log('[sonartube] search_type_save_failed type=${e.runtimeType}');
    }
  }

  Future<void> _restoreRememberedChoices() async {
    final savedSort = await AppSettingsService().loadSonarTubeChannelSort();
    if (!mounted || savedSort == null) return;
    final matches = SonarTubeChannelSort.values.where((sort) => sort.name == savedSort);
    if (matches.isNotEmpty) setState(() => _channelSort = matches.first);
  }

  Future<void> _initializeInitialContent() async {
    await _restoreRememberedChoices();
    if (!mounted) return;
    if (_isCollection) {
      await _loadCollection();
    } else if (_isSearchResults) {
      await _loadSearchResults();
    }
  }

  String _openUrlLabel(AppLocalizations l10n) => l10n.sonarTubeOpenUrl;

  String _urlPromptLabel(AppLocalizations l10n) => l10n.sonarTubeUrlPrompt;

  Future<void> _openUrl() async {
    if (_itemOpenInProgress || !mounted) return;
    final l10n = AppLocalizations.of(context);
    final controller = TextEditingController();
    final url = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: Text(_openUrlLabel(l10n)),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.url,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(labelText: _urlPromptLabel(l10n)),
          onSubmitted: (value) => Navigator.pop(dialogContext, value.trim()),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: Text(l10n.cancel)),
          FilledButton(onPressed: () => Navigator.pop(dialogContext, controller.text.trim()), child: Text(_openUrlLabel(l10n))),
        ],
      ),
    );
    controller.dispose();
    if (!mounted || url == null || url.trim().isEmpty) return;
    final normalized = url.trim();
    final videoId = _service.youtubeVideoIdFromInput(normalized);
    if (videoId == null) {
      showStatusMessage(context, l10n.error(l10n.technicalErrorGeneric));
      return;
    }
    final item = SonarTubeItem(
      kind: SonarTubeItemKind.video,
      id: videoId,
      title: videoId,
      url: normalized,
    );
    await _openItem(item);
  }
  Future<void> _loadFavoriteKeys() async {
    final favorites = await _favoritesService.loadFavorites();
    if (!mounted) return;
    setState(() {
      _favoriteKeys = favorites.map(_favoritesService.itemKey).toSet();
    });
  }

  Future<void> _loadSaveMediaAccess() async {
    final unlocked = await RecordingFeatureAccess.isUnlocked();
    if (!mounted) return;
    setState(() => _saveMediaUnlocked = unlocked);
  }

  bool _canSaveMedia(AppLocalizations l10n, SonarTubeItem item) =>
      _saveMediaUnlocked &&
      l10n.localeName == 'it' &&
      item.kind == SonarTubeItemKind.video &&
      !item.isLive;

  bool _canCreateAiAudiodescription(
    AppLocalizations l10n,
    SonarTubeItem item,
  ) => _saveMediaUnlocked && item.kind == SonarTubeItemKind.video && !item.isLive;

  Future<void> _saveMedia(SonarTubeItem item) async {
    if (!mounted || item.kind != SonarTubeItemKind.video || item.isLive) return;
    await saveSonarTubeMediaWithDestination(
      context,
      service: _service,
      item: item,
    );
  }

  Future<void> _createAiAudiodescription(SonarTubeItem item) async {
    if (!mounted || item.kind != SonarTubeItemKind.video || item.isLive) return;
    await createAiAudiodescriptionFromSonarTube(
      context,
      service: _service,
      item: item,
    );
  }

  String _favoriteLabelForItem(
    AppLocalizations l10n,
    SonarTubeItem item, {
    required bool isFavorite,
  }) {
    if (item.kind == SonarTubeItemKind.channel) {
      return isFavorite
          ? l10n.sonarTubeRemoveChannelFavorite
          : l10n.sonarTubeAddChannelFavorite;
    }
    return isFavorite
        ? l10n.sonarTubeRemoveFavorite
        : l10n.sonarTubeAddFavorite;
  }

  String _channelSortLabel(
    AppLocalizations l10n,
    SonarTubeChannelSort sort,
  ) => switch (sort) {
    SonarTubeChannelSort.newest => l10n.sonarTubeSortNewest,
    SonarTubeChannelSort.oldest => l10n.sonarTubeSortOldest,
    SonarTubeChannelSort.popular => l10n.sonarTubeSortPopular,
  };

  Future<void> _chooseChannelSort() async {
    if (!_isChannelCollection || _loading || _loadingMore) return;
    final l10n = AppLocalizations.of(context);
    final selected = await showDialog<SonarTubeChannelSort>(
      barrierDismissible: false,
      context: context,
      builder: (dialogContext) => RadioGroup<SonarTubeChannelSort>(
        groupValue: _channelSort,
        onChanged: (value) {
          if (value != null) Navigator.pop(dialogContext, value);
        },
        child: SimpleDialog(
          title: Text(l10n.sonarTubeSortVideos),
          children: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: Text(AppLocalizations.of(dialogContext).cancel)),
            for (final sort in SonarTubeChannelSort.values)
              RadioListTile<SonarTubeChannelSort>(
                value: sort,
                title: Text(_channelSortLabel(l10n, sort)),
              ),
          ],
        ),
      ),
    );
    if (!mounted || selected == null || selected == _channelSort) return;
    setState(() {
      _channelSort = selected;
      _loadMoreFocusIndex = null;
    });
    await AppSettingsService().saveSonarTubeChannelSort(selected.name);
    await _loadCollection();
    if (!mounted || !useSharedAccessibleViewModel) return;
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    await _accessibleListController.focusTo('channel_sort', animated: false);
  }

  Widget _buildChannelSortButton(AppLocalizations l10n) {
    return FilledButton.tonalIcon(
      key: const ValueKey('sonartube_channel_sort'),
      onPressed: (_loading || _loadingMore) ? null : _chooseChannelSort,
      icon: const Icon(Icons.sort),
      label: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.sonarTubeSortVideos),
          Text(_channelSortLabel(l10n, _channelSort)),
        ],
      ),
    );
  }

  String _collectionTitle(AppLocalizations l10n) => _isChannelPlaylists
      ? l10n.sonarTubeChannelPlaylists
      : _isChannelShorts
          ? l10n.sonarTubeChannelShorts
          : _isChannelCourses ? l10n.sonarTubeChannelCourses
          : _isChannelPodcasts ? l10n.sonarTubeChannelPodcasts
          : widget.collection!.title;

  Future<void> _openChannelPlaylists() async {
    if (!_isChannelCollection || !mounted) return;
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/sonartube/channel-playlists'),
        builder: (_) => SonarTubeScreen(
          collection: widget.collection!,
          showChannelPlaylists: true,
          service: _service,
          favoritesService: _favoritesService,
          historyService: _historyService,
        ),
      ),
    );
    if (!mounted || !useSharedAccessibleViewModel) return;
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    await _accessibleListController.focusTo(
      'channel_playlists',
      animated: false,
    );
  }

  Widget _buildChannelPlaylistsButton(AppLocalizations l10n) {
    return FilledButton.tonalIcon(
      key: const ValueKey('sonartube_channel_playlists'),
      onPressed: (_loading || _loadingMore) ? null : _openChannelPlaylists,
      icon: const Icon(Icons.playlist_play),
      label: Text(l10n.sonarTubeChannelPlaylists),
    );
  }

  Future<void> _openChannelShorts() async {
    if (!_isChannelCollection || !mounted) return;
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/sonartube/channel-shorts'),
        builder: (_) => SonarTubeScreen(
          collection: widget.collection!,
          showChannelShorts: true,
          service: _service,
          favoritesService: _favoritesService,
          historyService: _historyService,
        ),
      ),
    );
    if (!mounted || !useSharedAccessibleViewModel) return;
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    await _accessibleListController.focusTo('channel_shorts', animated: false);
  }

  Widget _buildChannelShortsButton(AppLocalizations l10n) {
    return FilledButton.tonalIcon(
      key: const ValueKey('sonartube_channel_shorts'),
      onPressed: (_loading || _loadingMore) ? null : _openChannelShorts,
      icon: const Icon(Icons.video_collection_outlined),
      label: Text(l10n.sonarTubeChannelShorts),
    );
  }

  Future<void> _openChannelCourses() async {
    if (!_isChannelCollection || !mounted) return;
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/sonartube/channel-courses'),
        builder: (_) => SonarTubeScreen(
          collection: widget.collection!,
          showChannelCourses: true,
          service: _service,
          favoritesService: _favoritesService,
          historyService: _historyService,
        ),
      ),
    );
    if (!mounted || !useSharedAccessibleViewModel) return;
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    await _accessibleListController.focusTo('channel_courses', animated: false);
  }

  Widget _buildChannelCoursesButton(AppLocalizations l10n) {
    return FilledButton.tonalIcon(
      key: const ValueKey('sonartube_channel_courses'),
      onPressed: (_loading || _loadingMore) ? null : _openChannelCourses,
      icon: const Icon(Icons.video_collection_outlined),
      label: Text(l10n.sonarTubeChannelCourses),
    );
  }

  Future<void> _openChannelPodcasts() async {
    if (!_isChannelCollection || !mounted) return;
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/sonartube/channel-podcasts'),
        builder: (_) => SonarTubeScreen(
          collection: widget.collection!,
          showChannelPodcasts: true,
          service: _service,
          favoritesService: _favoritesService,
          historyService: _historyService,
        ),
      ),
    );
    if (!mounted || !useSharedAccessibleViewModel) return;
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    await _accessibleListController.focusTo('channel_podcasts', animated: false);
  }

  Widget _buildChannelPodcastsButton(AppLocalizations l10n) {
    return FilledButton.tonalIcon(
      key: const ValueKey('sonartube_channel_podcasts'),
      onPressed: (_loading || _loadingMore) ? null : _openChannelPodcasts,
      icon: const Icon(Icons.video_collection_outlined),
      label: Text(l10n.sonarTubeChannelPodcasts),
    );
  }

  Future<void> _toggleFavorite(
    SonarTubeItem item, {
    String? accessibleRowId,
  }) async {
    final key = _favoritesService.itemKey(item);
    final added = await _favoritesService.toggleFavorite(item);
    if (!mounted) return;
    setState(() {
      final next = Set<String>.from(_favoriteKeys);
      if (added) {
        next.add(key);
      } else {
        next.remove(key);
      }
      _favoriteKeys = next;
    });
    await WidgetsBinding.instance.endOfFrame;
    if (accessibleRowId != null) {
      await _accessibleListController.refreshAccessibilityRow(accessibleRowId);
    }
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    showStatusMessage(
      context,
      added
          ? l10n.sonarTubeFavoriteAdded(item.title)
          : l10n.sonarTubeFavoriteRemoved(item.title),
    );
  }

  Future<void> _openFavorites() async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/sonartube/favorites'),
        builder: (_) => _SonarTubeFavoritesScreen(
          favoritesService: _favoritesService,
          service: _service,
          onOpenItem: _openItem,
        ),
      ),
    );
    await _loadFavoriteKeys();
  }

  Future<void> _openRecentVideos() async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/sonartube/recent-videos'),
        builder: (_) => _SonarTubeRecentVideosScreen(
          historyService: _historyService,
          service: _service,
          onOpenItem: _openItem,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  Future<void> _search() async {
    final query = _searchController.text.trim();
    if (query.isEmpty) {
      _searchFocusNode.requestFocus();
      return;
    }
    FocusScope.of(context).unfocus();
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/sonartube/search-results'),
        builder: (_) => SonarTubeScreen(
          searchQuery: query,
          searchType: _searchType,
          service: _service,
          favoritesService: _favoritesService,
          historyService: _historyService,
        ),
      ),
    );
    if (mounted) {
      await _loadFavoriteKeys();
    }
  }

  Future<void> _loadSearchResults() async {
    if (_loading || !_isSearchResults) return;
    final query = widget.searchQuery?.trim() ?? '';
    _query = query;
    setState(() {
      _loading = true;
      _error = null;
      _items = const [];
      _nextToken = null;
      _page = 1;
    });
    try {
      final SonarTubePage result;
      if (widget.latestChannels != null) {
        final latest = await (widget.latestVideosService ?? FavoriteChannelVideosService(tube: _service)).load(widget.latestChannels!);
        result = SonarTubePage(items: latest.items, page: 1);
        if (mounted && latest.failedChannels > 0) {
          showStatusMessage(context, AppLocalizations.of(context).favoriteVideosPartial);
        }
      } else {
        result = await _service.search(query, type: _searchType);
      }
      if (!mounted) return;
      setState(() {
        _items = result.items;
        _nextToken = result.nextToken;
        _page = result.page;
      });
    } catch (error, stack) {
      if (widget.latestChannels != null) await AppLogger.log('SonarTube latest videos failed: $error\n$stack');
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _loadCollection() async {
    if (_loading) return;
    setState(() {
      _loading = true;
      _error = null;
      _items = const [];
      _nextToken = null;
      _page = 1;
    });
    try {
      final result = _isChannelCourses
          ? await _service.channelCourses(widget.collection!)
          : _isChannelPodcasts
          ? await _service.channelPodcasts(widget.collection!)
          : _isChannelPlaylists
          ? await _service.channelPlaylists(widget.collection!)
          : _isChannelShorts
              ? await _service.channelShorts(widget.collection!)
              : await _service.browse(
                  widget.collection!,
                  channelSort: _channelSort,
                );
      if (!mounted) return;
      setState(() {
        _items = result.items;
        _nextToken = result.nextToken;
        _page = result.page;
      });
    } catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _retryCurrentLoad() async {
    if (_isSearchResults) {
      await _loadSearchResults();
      return;
    }
    if (_isCollection) {
      await _loadCollection();
    }
  }

  Future<void> _loadMore() async {
    var token = _nextToken;
    if (token == null || token.isEmpty || _loadingMore) return;
    final firstAppendedIndex = _items.length;
    var shouldFocusFirstAppendedItem = false;
    setState(() {
      _loadingMore = true;
      _error = null;
    });
    try {
      final known = _items.map(_sonarTubeItemKey).toSet();
      final appended = <SonarTubeItem>[];
      var currentPage = _page;
      final visitedTokens = <String>{};

      // YouTube continuation pages can occasionally contain only items that
      // were already present. Follow a few consecutive continuation tokens
      // in the same user action, but never loop forever on a stale token.
      for (var attempt = 0; attempt < 3 && token != null; attempt++) {
        if (!visitedTokens.add(token)) {
          token = null;
          break;
        }
        final nextPage = currentPage + 1;
        final result = _isChannelCourses
            ? await _service.channelCourses(widget.collection!, token: token, page: nextPage)
            : _isChannelPodcasts
            ? await _service.channelPodcasts(widget.collection!, token: token, page: nextPage)
            : _isChannelPlaylists
            ? await _service.channelPlaylists(
                widget.collection!,
                token: token,
                page: nextPage,
              )
            : _isChannelShorts
                ? await _service.channelShorts(
                    widget.collection!,
                    token: token,
                    page: nextPage,
                  )
                : _isCollection
                    ? await _service.browse(
                        widget.collection!,
                        token: token,
                        page: nextPage,
                        channelSort: _channelSort,
                      )
                    : await _service.search(
                        _query!,
                        type: _searchType,
                        token: token,
                        page: nextPage,
                      );
        currentPage = result.page;
        for (final item in result.items) {
          if (known.add(_sonarTubeItemKey(item))) {
            appended.add(item);
          }
        }
        final nextToken = result.nextToken;
        token = nextToken == null ||
                nextToken.isEmpty ||
                visitedTokens.contains(nextToken)
            ? null
            : nextToken;
        if (appended.isNotEmpty) break;
      }

      if (!mounted) return;
      setState(() {
        if (appended.isNotEmpty) {
          _items = [..._items, ...appended];
          shouldFocusFirstAppendedItem = true;
          _loadMoreFocusIndex = firstAppendedIndex;
        }
        _nextToken = appended.isEmpty ? null : token;
        _page = currentPage;
      });
    } catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _loadingMore = false);
    }

    if (!mounted || !shouldFocusFirstAppendedItem) return;

    if (!useSharedAccessibleViewModel) {
      await _focusFirstAppendedMaterialResult(firstAppendedIndex);
      return;
    }

    // Keep both collection browsing and the clean search-results route
    // renderer-neutral. On iOS this request is handled by UIKit; on Android
    // the shared Flutter renderer receives the same row id.
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    await _accessibleListController.focusTo(
      'item_$firstAppendedIndex',
      animated: false,
    );
  }

  Future<void> _focusFirstAppendedMaterialResult(int index) async {
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted || _loadMoreFocusIndex != index) return;

    final targetContext = _loadMoreFocusTargetKey.currentContext;
    if (targetContext == null || !targetContext.mounted) return;

    await Scrollable.ensureVisible(
      targetContext,
      alignment: 0.35,
      duration: Duration.zero,
    );
    if (!mounted || !targetContext.mounted) return;

    await WidgetsBinding.instance.endOfFrame;
    if (!mounted || _loadMoreFocusIndex != index) return;
    _loadMoreFocusTargetKey.currentContext
        ?.findRenderObject()
        ?.sendSemanticsEvent(const FocusSemanticEvent());
  }

  String _sonarTubeItemKey(SonarTubeItem item) =>
      '${item.kind.name}:${item.id}';


  String _shareableItemUrl(SonarTubeItem item) {
    final originalUrl = item.url.trim();
    final uri = Uri.tryParse(originalUrl);
    if (uri != null &&
        (uri.scheme == 'http' || uri.scheme == 'https') &&
        uri.host.isNotEmpty) {
      return originalUrl;
    }

    return switch (item.kind) {
      SonarTubeItemKind.video =>
        Uri.https('www.youtube.com', '/watch', {'v': item.id}).toString(),
      SonarTubeItemKind.channel =>
        Uri.https('www.youtube.com', '/channel/${item.id}').toString(),
      SonarTubeItemKind.playlist =>
        Uri.https('www.youtube.com', '/playlist', {'list': item.id}).toString(),
    };
  }

  String _shareActionId(SonarTubeItem item) => switch (item.kind) {
    SonarTubeItemKind.video => 'share_video',
    SonarTubeItemKind.channel => 'share_channel',
    SonarTubeItemKind.playlist => 'share_playlist',
  };

  String _shareActionLabel(AppLocalizations l10n, SonarTubeItem item) =>
      switch (item.kind) {
        SonarTubeItemKind.video => l10n.sonarTubeShareVideo,
        SonarTubeItemKind.channel => l10n.sonarTubeShareChannel,
        SonarTubeItemKind.playlist => l10n.sonarTubeSharePlaylist,
      };

  Future<void> _shareItem(SonarTubeItem item) async {
    final url = _shareableItemUrl(item);
    await SharePlus.instance.share(
      ShareParams(
        text: url.trim(),
        subject: item.title,
      ),
    );
  }

  Future<SonarTubeItem> _prepareChannelForOpen(SonarTubeItem channel) async {
    if (channel.kind != SonarTubeItemKind.channel) return channel;

    // Se non e' un preferito restituisce null e non fa alcuna richiesta.
    // Se invece e' gia' salvato, unisce subito i dati freschi eventualmente
    // presenti nel risultato corrente con quelli statici del preferito.
    var prepared = await _favoritesService.updateFavoriteMetadata(channel);
    if (prepared == null) return channel;

    final hasHandle = prepared.handle?.trim().isNotEmpty ?? false;
    final hasSubscribers = prepared.subscribers?.trim().isNotEmpty ?? false;
    if (!hasHandle || !hasSubscribers || prepared.canonicalChannelId == null) {
      prepared = await _service.refreshChannelMetadata(prepared);
      await _favoritesService.updateFavoriteMetadata(prepared);
    }
    return prepared;
  }

  Future<void> _openChannelForVideo(SonarTubeItem item) async {
    if (item.kind != SonarTubeItemKind.video) return;
    try {
      final resolvedChannel = await _service.channelForVideo(item);
      final channel = await _prepareChannelForOpen(resolvedChannel);
      if (!mounted) return;
      await Navigator.push<void>(
        context,
        MaterialPageRoute(
          settings: const RouteSettings(name: '/sonartube/channel'),
          builder: (_) => SonarTubeScreen(
            collection: channel,
            service: _service,
            favoritesService: _favoritesService,
            historyService: _historyService,
          ),
        ),
      );
    } catch (error) {
      if (mounted) setState(() => _error = error);
    }
  }

  Future<void> _openComments(SonarTubeItem item) async {
    if (item.kind != SonarTubeItemKind.video || !mounted) return;
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/sonartube/comments'),
        builder: (_) => _SonarTubeCommentsScreen(
          item: item,
          service: _service,
        ),
      ),
    );
  }

  Future<void> _openTranscript(SonarTubeItem item, {String? languageCode}) async {
    if (item.kind != SonarTubeItemKind.video || !mounted) return;
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/sonartube/transcript'),
        builder: (_) => _SonarTubeTranscriptScreen(
          item: item,
          service: _service,
          languageCode: languageCode,
        ),
      ),
    );
  }

  Future<void> _openDescription(SonarTubeItem item) async {
    if (item.kind != SonarTubeItemKind.video || !mounted) return;
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/sonartube/description'),
        builder: (_) => _SonarTubeDescriptionScreen(
          item: item,
          service: _service,
        ),
      ),
    );
  }

  Future<void> _openItem(SonarTubeItem item) async {
    final itemKey = _sonarTubeItemKey(item);
    if (_openingItemKey != null) {
      await AppLogger.log(
        'SonarTube: duplicate open ignored active=$_openingItemKey requested=$itemKey',
      );
      return;
    }

    // Claim the open synchronously, before any resolver/network await. Rebuilding
    // the row as disabled is not enough: a second accessibility activation can
    // arrive before Flutter/UIKit has applied that rebuild.
    _openingItemKey = itemKey;
    if (mounted) {
      setState(() {
        _resolvingId = item.kind == SonarTubeItemKind.video ? item.id : null;
        _error = null;
      });
    }

    try {
      if (item.kind != SonarTubeItemKind.video) {
        final collection = item.kind == SonarTubeItemKind.channel
            ? await _prepareChannelForOpen(item)
            : item;
        if (!mounted) return;
        await Navigator.push<void>(
          context,
          MaterialPageRoute(
            settings: const RouteSettings(name: '/sonartube/collection'),
            builder: (_) => SonarTubeScreen(
              collection: collection,
              service: _service,
              favoritesService: _favoritesService,
              historyService: _historyService,
            ),
          ),
        );
        return;
      }

      final navigationItems = _isCollection
          ? _items
              .where((candidate) => candidate.kind == SonarTubeItemKind.video)
              .toList(growable: false)
          : const <SonarTubeItem>[];
      var navigationIndex = navigationItems.indexWhere(
        (candidate) => _sonarTubeItemKey(candidate) == _sonarTubeItemKey(item),
      );
      final episode = await _resolveEpisode(item);
      await _historyService.addRecentVideo(item.withResolvedTitle(episode.title));
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      final settings = AppSettingsService();
      final playerActions = await settings.loadSonarTubePlayerActions();
      final autoplay = await settings.isSonarTubeAutoplayEnabled();
      if (!mounted) return;

      SonarTubeItem currentVideoItem() => navigationIndex >= 0
          ? navigationItems[navigationIndex]
          : item;

      String currentFavoriteLabel() {
        final currentItem = currentVideoItem();
        final isFavorite = _favoriteKeys.contains(
          _favoritesService.itemKey(currentItem),
        );
        return _favoriteLabelForItem(
          l10n,
          currentItem,
          isFavorite: isFavorite,
        );
      }

      final extraPlayerActions = <PodcastPlayerExtraAction>[
        if (playerActions.contains(
          AppSettingsService.sonarTubePlayerActionShare,
        ))
          PodcastPlayerExtraAction(
            id: 'share_video',
            label: () => l10n.sonarTubeShareVideo,
            icon: Icons.share,
            pauseBeforeOpen: true,
            onPressed: () => _shareItem(currentVideoItem()),
          ),
        if (_canCreateAiAudiodescription(l10n, item))
          PodcastPlayerExtraAction(
            id: 'create_ai_audiodescription',
            label: () => l10n.audioDescriptionCreateAiTitle,
            icon: Icons.auto_awesome,
            pauseBeforeOpen: true,
            onPressed: () => _createAiAudiodescription(currentVideoItem()),
          ),
        if (playerActions.contains(
          AppSettingsService.sonarTubePlayerActionFavorite,
        ))
          PodcastPlayerExtraAction(
            id: 'favorite',
            label: currentFavoriteLabel,
            icon: Icons.favorite_border,
            onPressed: () => _toggleFavorite(currentVideoItem()),
          ),
        if (playerActions.contains(
          AppSettingsService.sonarTubePlayerActionChannel,
        ))
          PodcastPlayerExtraAction(
            id: 'go_channel',
            label: () => l10n.sonarTubeGoToChannel,
            icon: Icons.account_circle_outlined,
            pauseBeforeOpen: true,
            onPressed: () => _openChannelForVideo(currentVideoItem()),
          ),
        if (playerActions.contains(
          AppSettingsService.sonarTubePlayerActionComments,
        ))
          PodcastPlayerExtraAction(
            id: 'view_comments',
            label: () => l10n.sonarTubeViewComments,
            icon: Icons.comment_outlined,
            pauseBeforeOpen: true,
            onPressed: () => _openComments(currentVideoItem()),
          ),
        if (playerActions.contains(
          AppSettingsService.sonarTubePlayerActionTranscript,
        ))
          PodcastPlayerExtraAction(
            id: 'transcribe_video',
            label: () => l10n.sonarTubeTranscribeVideo,
            icon: Icons.subject,
            pauseBeforeOpen: true,
            onPressed: () => _openTranscript(currentVideoItem()),
            onPressedWithEpisode: (episode) {
              final track = episode.audioTracks.where(
                (track) => track.id == episode.selectedAudioTrackId,
              ).firstOrNull;
              return _openTranscript(currentVideoItem(), languageCode: track?.languageCode);
            },
          ),
        if (playerActions.contains(
          AppSettingsService.sonarTubePlayerActionDescription,
        ))
          PodcastPlayerExtraAction(
            id: 'view_description',
            label: () => l10n.sonarTubeViewDescription,
            icon: Icons.description_outlined,
            pauseBeforeOpen: true,
            onPressed: () => _openDescription(currentVideoItem()),
          ),
      ];

      int? prefetchedIndex;
      Future<PodcastEpisode?>? prefetchedEpisode;
      Future<PodcastEpisode?> previewNextEpisode() async {
        final target = navigationIndex + 1;
        if (navigationIndex < 0 || target >= navigationItems.length) return null;
        if (prefetchedIndex != target || prefetchedEpisode == null) {
          prefetchedIndex = target;
          prefetchedEpisode = _resolveEpisode(navigationItems[target]);
        }
        try {
          return await prefetchedEpisode!;
        } catch (_) {
          prefetchedIndex = null;
          prefetchedEpisode = null;
          rethrow;
        }
      }

      Future<PodcastEpisode?> navigateEpisode(int direction) async {
        final targetIndex = navigationIndex + direction;
        if (navigationIndex < 0 ||
            targetIndex < 0 ||
            targetIndex >= navigationItems.length) {
          return null;
        }
        final targetItem = navigationItems[targetIndex];
        final PodcastEpisode? resolved;
        try {
          resolved = direction == 1 && prefetchedIndex == targetIndex && prefetchedEpisode != null
              ? await prefetchedEpisode!
              : await _resolveEpisode(targetItem);
        } on SonarTubeScheduledVideo catch (video) {
          if (mounted) showStatusMessage(context, l10n.sonarTubeScheduledVideoUnavailable(video.schedule));
          return null;
        }
        if (resolved == null) return null;
        await _historyService.addRecentVideo(targetItem.withResolvedTitle(resolved.title));
        navigationIndex = targetIndex;
        prefetchedIndex = null;
        prefetchedEpisode = null;
        return resolved;
      }

      await Navigator.push<void>(
        context,
        MaterialPageRoute(
          settings: const RouteSettings(name: '/sonartube/player'),
          builder: (_) => PodcastEpisodePlayerScreen(
              speedCategory: MediaPlaybackSpeedCategory.sonartube,
            episode: episode,
            isVideoSupported: true,
            startWithVideoThenRestorePreference: true,
            refreshEpisode: () {
              final currentItem = navigationIndex >= 0
                  ? navigationItems[navigationIndex]
                  : item;
              return _resolveEpisode(currentItem, afterPlaybackFailure: true);
            },
            navigateEpisode: navigationIndex >= 0 ? navigateEpisode : null,
            previewNextEpisode: navigationIndex >= 0 ? previewNextEpisode : null,
            hasPreviousEpisode: navigationIndex >= 0
                ? () => navigationIndex > 0
                : null,
            hasNextEpisode: navigationIndex >= 0
                ? () => navigationIndex + 1 < navigationItems.length
                : null,
            previousEpisodeLabel: navigationIndex >= 0
                ? l10n.sonarTubePreviousTrack
                : null,
            nextEpisodeLabel: navigationIndex >= 0
                ? l10n.sonarTubeNextTrack
                : null,
            showPreviousEpisodeAction: playerActions.contains(
              AppSettingsService.sonarTubePlayerActionPrevious,
            ),
            showNextEpisodeAction: playerActions.contains(
              AppSettingsService.sonarTubePlayerActionNext,
            ),
            autoNavigateNext: autoplay,
            extraActions: extraPlayerActions,
          ),
        ),
      );
    } on SonarTubeScheduledVideo catch (video) {
      if (mounted) {
        setState(() => _resolvingId = null);
        final message = AppLocalizations.of(context).sonarTubeScheduledVideoUnavailable(video.schedule);
        await showDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (dialogContext) => AlertDialog(
            title: Text(message),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: Text(AppLocalizations.of(dialogContext).ok),
              ),
            ],
          ),
        );
      }
    } catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (_openingItemKey == itemKey) {
        _openingItemKey = null;
      }
      if (mounted) {
        setState(() {
          if (_resolvingId == item.id) _resolvingId = null;
        });
      }
    }
  }

  Future<PodcastEpisode> _resolveEpisode(
    SonarTubeItem item, {bool afterPlaybackFailure = false}
  ) async {
    final media = afterPlaybackFailure
        ? await _service.recoverPlaybackWithFormatFallback(item)
        : await _service.resolveForPlayback(item);
    return PodcastEpisode(
      id: 'sonartube:${item.id}',
      title: media.title,
      description: media.channel ?? '',
      audioUrl: media.audioUrl,
      videoUrl: media.videoUrl,
      audioTracks: media.audioTracks,
      selectedAudioTrackId: media.selectedAudioTrackId,
      resolutionDiagnostic: media.resolutionDiagnostic,
      isLive: media.isLive,
    );
  }

  String _itemType(AppLocalizations l10n, SonarTubeItem item) {
    return switch (item.kind) {
      SonarTubeItemKind.video => item.isLive ? l10n.sonarTubeLive : '',
      SonarTubeItemKind.channel => l10n.sonarTubeChannel,
      SonarTubeItemKind.playlist => l10n.sonarTubePlaylist,
    };
  }

  String? _subtitle(AppLocalizations l10n, SonarTubeItem item) {
    final values = <String>[
      _itemType(l10n, item),
      if (item.kind == SonarTubeItemKind.channel &&
          (item.handle?.isNotEmpty ?? false))
        item.handle!,
      if (item.kind == SonarTubeItemKind.channel &&
          (item.subscribers?.isNotEmpty ?? false))
        item.subscribers!,
      if (item.kind != SonarTubeItemKind.channel &&
          (item.channel?.isNotEmpty ?? false))
        item.channel!,
      if (item.kind == SonarTubeItemKind.playlist && item.videoCount != null)
        l10n.sonarTubeVideoCount(item.videoCount!),
      if (item.duration?.isNotEmpty ?? false)
        l10n.sourceDurationValue(l10n.formatMediaResultDuration(item.duration!)),
      if (item.published?.isNotEmpty ?? false)
        DateTime.tryParse(item.published!) != null
          ? DateFormat.yMMMd(l10n.localeName).format(DateTime.parse(item.published!).toLocal())
          : item.published!,
      if (item.views?.isNotEmpty ?? false) item.views!,
    ].where((value) => value.isNotEmpty).toList();
    return values.isEmpty ? null : values.join('. ');
  }

  List<AccessibleVisualAction> _sightedVisualActions(
    AppLocalizations l10n,
    SonarTubeItem item, {
    required bool isFavorite,
    required String favoriteLabel,
  }) {
    return [
      AccessibleVisualAction(
        id: 'favorite',
        label: favoriteLabel,
        icon: isFavorite ? 'favorite_filled' : 'favorite',
      ),
      AccessibleVisualAction(
        id: _shareActionId(item),
        label: _shareActionLabel(l10n, item),
        icon: 'share',
      ),
      if (_canSaveMedia(l10n, item))
        const AccessibleVisualAction(
          id: 'save_media',
          label: sonarTubeSaveMediaLabel,
          icon: 'save',
        ),
      if (_canCreateAiAudiodescription(l10n, item))
        AccessibleVisualAction(
          id: 'create_ai_audiodescription',
          label: l10n.audioDescriptionCreateAiTitle,
          icon: 'ai',
        ),
      if (item.kind == SonarTubeItemKind.video)
        AccessibleVisualAction(
          id: 'go_channel',
          label: l10n.sonarTubeGoToChannel,
          icon: 'channel',
        ),
      if (item.kind == SonarTubeItemKind.video)
        AccessibleVisualAction(
          id: 'view_comments',
          label: l10n.sonarTubeViewComments,
          icon: 'comments',
        ),
      if (item.kind == SonarTubeItemKind.video)
        AccessibleVisualAction(
          id: 'transcribe_video',
          label: l10n.sonarTubeTranscribeVideo,
          icon: 'transcript',
        ),
      if (item.kind == SonarTubeItemKind.video)
        AccessibleVisualAction(
          id: 'view_description',
          label: l10n.sonarTubeViewDescription,
          icon: 'description',
        ),
    ];
  }

  Widget _buildSightedActionBar(
    AppLocalizations l10n,
    SonarTubeItem item, {
    required bool isFavorite,
    required String favoriteLabel,
  }) {
    final enabled = !_itemOpenInProgress;
    return ExcludeSemantics(
      child: Wrap(
        alignment: WrapAlignment.end,
        spacing: 2,
        children: [
          IconButton(
            key: ValueKey(
              'sonartube_favorite_${item.kind.name}_${item.id}',
            ),
            tooltip: favoriteLabel,
            onPressed: enabled ? () => _toggleFavorite(item) : null,
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
          ),
          IconButton(
            key: ValueKey('sonartube_share_${item.kind.name}_${item.id}'),
            tooltip: _shareActionLabel(l10n, item),
            onPressed: enabled ? () => _shareItem(item) : null,
            icon: const Icon(Icons.share),
          ),
          if (_canSaveMedia(l10n, item))
            IconButton(
              key: ValueKey('sonartube_save_media_${item.id}'),
              tooltip: sonarTubeSaveMediaLabel,
              onPressed: enabled ? () => _saveMedia(item) : null,
              icon: const Icon(Icons.save_alt),
            ),
          if (_canCreateAiAudiodescription(l10n, item))
            IconButton(
              key: ValueKey('sonartube_create_ai_audiodescription_${item.id}'),
              tooltip: l10n.audioDescriptionCreateAiTitle,
              onPressed: enabled ? () => _createAiAudiodescription(item) : null,
              icon: const Icon(Icons.auto_awesome),
            ),
          if (item.kind == SonarTubeItemKind.video)
            IconButton(
              key: ValueKey('sonartube_channel_${item.id}'),
              tooltip: l10n.sonarTubeGoToChannel,
              onPressed: enabled ? () => _openChannelForVideo(item) : null,
              icon: const Icon(Icons.account_circle_outlined),
            ),
          if (item.kind == SonarTubeItemKind.video)
            IconButton(
              key: ValueKey('sonartube_comments_${item.id}'),
              tooltip: l10n.sonarTubeViewComments,
              onPressed: enabled ? () => _openComments(item) : null,
              icon: const Icon(Icons.comment_outlined),
            ),
          if (item.kind == SonarTubeItemKind.video)
            IconButton(
              key: ValueKey('sonartube_transcript_${item.id}'),
              tooltip: l10n.sonarTubeTranscribeVideo,
              onPressed: enabled ? () => _openTranscript(item) : null,
              icon: const Icon(Icons.subject),
            ),
          if (item.kind == SonarTubeItemKind.video)
            IconButton(
              key: ValueKey('sonartube_description_${item.id}'),
              tooltip: l10n.sonarTubeViewDescription,
              onPressed: enabled ? () => _openDescription(item) : null,
              icon: const Icon(Icons.description_outlined),
            ),
        ],
      ),
    );
  }

  Widget _buildFlutterSonarTubeItem(
    AppLocalizations l10n,
    SonarTubeItem item, {
    required bool resolving,
    required bool isFavorite,
    required String favoriteLabel,
    required String? subtitle,
    bool includeCustomActions = false,
  }) {
    final card = Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTile(
            leading: item.thumbnailUrl == null
                ? ExcludeSemantics(
                    child: Icon(
                      item.kind == SonarTubeItemKind.video
                          ? Icons.play_circle_outline
                          : item.kind == SonarTubeItemKind.channel
                              ? Icons.account_circle
                              : Icons.playlist_play,
                    ),
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.network(
                      item.thumbnailUrl!,
                      width: 88,
                      height: 56,
                      fit: BoxFit.cover,
                      excludeFromSemantics: true,
                      errorBuilder: (_, _, _) => const ExcludeSemantics(
                        child: SizedBox(
                          width: 88,
                          child: Icon(Icons.video_library),
                        ),
                      ),
                    ),
                  ),
            title: Text(item.title),
            subtitle: Text(
              resolving ? l10n.sonarTubeResolving : (subtitle ?? ''),
            ),
            trailing: resolving
                ? const SizedBox.square(
                    dimension: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : null,
            enabled: !_itemOpenInProgress,
            onTap: !_itemOpenInProgress ? () => _openItem(item) : null,
          ),
          if (!resolving)
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: _buildSightedActionBar(
                l10n,
                item,
                isFavorite: isFavorite,
                favoriteLabel: favoriteLabel,
              ),
            ),
        ],
      ),
    );
    return Semantics(
      key: ValueKey('sonartube_${item.kind.name}_${item.id}'),
      container: true,
      button: true,
      label: [
        item.title,
        if (subtitle?.isNotEmpty ?? false) subtitle!,
      ].join(', '),
      onTap: !_itemOpenInProgress ? () => _openItem(item) : null,
      customSemanticsActions: includeCustomActions
          ? {
              CustomSemanticsAction(label: favoriteLabel):
                  () => _toggleFavorite(item),
              CustomSemanticsAction(label: _shareActionLabel(l10n, item)):
                  () => _shareItem(item),
              if (_canSaveMedia(l10n, item))
                const CustomSemanticsAction(label: sonarTubeSaveMediaLabel):
                    () => _saveMedia(item),
              if (_canCreateAiAudiodescription(l10n, item))
                CustomSemanticsAction(
                  label: l10n.audioDescriptionCreateAiTitle,
                ): () => _createAiAudiodescription(item),
              if (item.kind == SonarTubeItemKind.video)
                CustomSemanticsAction(label: l10n.sonarTubeGoToChannel):
                    () => _openChannelForVideo(item),
              if (item.kind == SonarTubeItemKind.video)
                CustomSemanticsAction(label: l10n.sonarTubeViewComments):
                    () => _openComments(item),
              if (item.kind == SonarTubeItemKind.video)
                CustomSemanticsAction(label: l10n.sonarTubeTranscribeVideo):
                    () => _openTranscript(item),
              if (item.kind == SonarTubeItemKind.video)
                CustomSemanticsAction(label: l10n.sonarTubeViewDescription):
                    () => _openDescription(item),
            }
          : null,
      child: ExcludeSemantics(child: card),
    );
  }

  void _clearSearchText() {
    final previousValue = _searchController.text;
    if (previousValue.isEmpty) return;
    _searchController.clear();
    announceClearedEditableText(context, previousValue);
    _searchFocusNode.requestFocus();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _searchSemanticsFocusKey.currentContext
          ?.findRenderObject()
          ?.sendSemanticsEvent(const FocusSemanticEvent());
    });
  }

  Widget _buildSearchField(AppLocalizations l10n) {
    return Semantics(
      container: true,
      explicitChildNodes: true,
      child: ValueListenableBuilder<TextEditingValue>(
        valueListenable: _searchController,
        builder: (context, value, _) => Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Semantics(
                sortKey: const OrdinalSortKey(1),
                child: KeyedSubtree(
                  key: _searchSemanticsFocusKey,
                  child: TextField(
                    key: const ValueKey('sonartube_search_field'),
                    controller: _searchController,
                    focusNode: _searchFocusNode,
                    decoration: InputDecoration(
                      labelText: l10n.sonarTubeSearchLabel,
                      hintText: l10n.sonarTubeSearchPrompt,
                      prefixIcon: const Icon(Icons.search),
                    ),
                    textInputAction: TextInputAction.search,
                    onSubmitted: (_) => _search(),
                  ),
                ),
              ),
            ),
            if (value.text.isNotEmpty) ...[
              const SizedBox(width: 8),
              Semantics(
                sortKey: const OrdinalSortKey(2),
                child: IconButton(
                  tooltip: l10n.clearSearch,
                  icon: const Icon(Icons.clear),
                  onPressed: _clearSearchText,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _searchTypeLabel(
    AppLocalizations l10n,
    SonarTubeSearchType type,
  ) => switch (type) {
    SonarTubeSearchType.all => l10n.sonarTubeSearchAll,
    SonarTubeSearchType.videos => l10n.sonarTubeSearchVideos,
    SonarTubeSearchType.playlists => l10n.sonarTubeSearchPlaylists,
    SonarTubeSearchType.channels => l10n.sonarTubeSearchChannels,
    SonarTubeSearchType.courses => l10n.sonarTubeChannelCourses,
    SonarTubeSearchType.podcasts => l10n.sonarTubeChannelPodcasts,
  };

  SonarTubeSearchType _searchTypeAt(double value) =>
      SonarTubeSearchType.values[
        value.round().clamp(0, SonarTubeSearchType.values.length - 1).toInt()
      ];

  void _setSearchType(double value) {
    if (!value.isFinite) return;
    final selected = _searchTypeAt(value);
    if (selected == _searchType) return;
    // Keep the same adjustable row and the entered query while the user
    // chooses a filter. Searching is still an explicit separate action.
    _searchTypeChanged = true;
    setState(() => _searchType = selected);
    _rememberSearchType(selected.name);
  }

  Widget _buildSearchTypeSlider(AppLocalizations l10n) {
    final index = _searchType.index.toDouble();
    final label = _searchTypeLabel(l10n, _searchType);
    return Semantics(
      key: const ValueKey('sonartube_search_type_slider_semantics'),
      slider: true,
      label: l10n.sonarTubeSearchType,
      value: label,
      increasedValue: _searchTypeLabel(l10n, _searchTypeAt(index + 1)),
      decreasedValue: _searchTypeLabel(l10n, _searchTypeAt(index - 1)),
      onIncrease: () => _setSearchType(index + 1),
      onDecrease: () => _setSearchType(index - 1),
      child: ExcludeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.radioScheduleLabeledValue(l10n.sonarTubeSearchType, label)),
            Slider(
              key: const ValueKey('sonartube_search_type_slider'),
              value: index,
              min: 0,
              max: (SonarTubeSearchType.values.length - 1).toDouble(),
              divisions: SonarTubeSearchType.values.length - 1,
              label: label,
              onChanged: _setSearchType,
            ),
          ],
        ),
      ),
    );
  }

  AccessibleListRow _searchTypeRow(AppLocalizations l10n) {
    final index = _searchType.index.toDouble();
    return AccessibleListRow(
      id: 'search_type',
      title: l10n.sonarTubeSearchType,
      kind: 'slider',
      accessibilityButtonTrait: false,
      value: _searchTypeLabel(l10n, _searchType),
      valueLabel: _searchTypeLabel(l10n, _searchType),
      sliderValue: index,
      sliderMin: 0,
      sliderMax: (SonarTubeSearchType.values.length - 1).toDouble(),
      sliderStep: 1,
      sliderIncreasedValueLabel:
          _searchTypeLabel(l10n, _searchTypeAt(index + 1)),
      sliderDecreasedValueLabel:
          _searchTypeLabel(l10n, _searchTypeAt(index - 1)),
      options: [
        for (final type in SonarTubeSearchType.values)
          AccessibleOption(
            value: type.index,
            label: _searchTypeLabel(l10n, type),
          ),
      ],
      flutterChild: _buildSearchTypeSlider(l10n),
    );
  }

  Widget _buildSharedAccessibleSonarTube(AppLocalizations l10n) {
    final rows = <AccessibleListRow>[];
    if (_isCollection) {
      rows.add(
        AccessibleListRow(
          id: 'collection_title',
          title: _collectionTitle(l10n),
          kind: 'header',
          accessibilityButtonTrait: false,
          flutterChild: Text(
            _collectionTitle(l10n),
            key: const ValueKey('sonartube_collection_content_title'),
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
      );
    }
    if (!_isCollection) {
      rows.add(AccessibleListRow(
        id: 'favorites',
        title: l10n.sonarTubeFavorites,
        flutterChild: OutlinedButton.icon(
          key: const ValueKey('sonartube_favorites_button'),
          onPressed: _openFavorites,
          icon: const Icon(Icons.favorite),
          label: Text(l10n.sonarTubeFavorites),
        ),
      ));
      rows.add(AccessibleListRow(
        id: 'recent_videos',
        title: l10n.sonarTubeRecentVideos,
        flutterChild: OutlinedButton.icon(
          key: const ValueKey('sonartube_recent_videos_button'),
          onPressed: _openRecentVideos,
          icon: const Icon(Icons.history),
          label: Text(l10n.sonarTubeRecentVideos),
        ),
      ));
      rows.add(AccessibleListRow(
        id: 'open_url',
        title: _openUrlLabel(l10n),
        kind: 'button',
        enabled: !_itemOpenInProgress,
        flutterChild: OutlinedButton.icon(
          key: const ValueKey('sonartube_open_url_button'),
          onPressed: _itemOpenInProgress ? null : _openUrl,
          icon: const Icon(Icons.link),
          label: Text(_openUrlLabel(l10n)),
        ),
      ));
      rows.add(AccessibleListRow(
        id: 'query',
        title: l10n.sonarTubeSearchLabel,
        kind: 'textField',
        value: _searchController.text,
        placeholder: l10n.sonarTubeSearchPrompt,
        textInputAction: 'search',
        onSubmitted: (_) => _search(),
        flutterChild: _buildSearchField(l10n),
      ));
      rows.add(_searchTypeRow(l10n));
      rows.add(AccessibleListRow(
        id: 'search',
        title: l10n.search,
        kind: 'button',
        enabled: !_loading,
        flutterChild: FilledButton(
          key: const ValueKey('sonartube_search_button'),
          onPressed: _loading ? null : _search,
          child: Text(l10n.search),
        ),
      ));
    }
    if (_isChannelCollection) {
      final channel = widget.collection!;
      final isFavorite = _favoriteKeys.contains(_favoritesService.itemKey(channel));
      final label = _favoriteLabelForItem(
        l10n,
        channel,
        isFavorite: isFavorite,
      );
      rows.add(AccessibleListRow(
        id: 'channel_favorite',
        title: label,
        kind: 'button',
        flutterChild: FilledButton.tonalIcon(
          key: const ValueKey('sonartube_collection_channel_favorite'),
          onPressed: () => _toggleFavorite(
            channel,
            accessibleRowId: 'channel_favorite',
          ),
          icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
          label: Text(label),
        ),
      ));
    }
    if (_isChannelCollection) {
      rows.add(
        AccessibleListRow(
          id: 'channel_playlists',
          title: l10n.sonarTubeChannelPlaylists,
          kind: 'button',
          enabled: !_loading && !_loadingMore,
          flutterChild: _buildChannelPlaylistsButton(l10n),
        ),
      );
    }
    if (_isChannelCollection) {
      rows.add(
        AccessibleListRow(
          id: 'channel_shorts',
          title: l10n.sonarTubeChannelShorts,
          kind: 'button',
          enabled: !_loading && !_loadingMore,
          flutterChild: _buildChannelShortsButton(l10n),
        ),
      );
    }
    if (_isChannelCollection) {
      rows.add(
        AccessibleListRow(
          id: 'channel_courses',
          title: l10n.sonarTubeChannelCourses,
          kind: 'button',
          enabled: !_loading && !_loadingMore,
          flutterChild: _buildChannelCoursesButton(l10n),
        ),
      );
    }
    if (_isChannelCollection) {
      rows.add(
        AccessibleListRow(
          id: 'channel_podcasts',
          title: l10n.sonarTubeChannelPodcasts,
          kind: 'button',
          enabled: !_loading && !_loadingMore,
          flutterChild: _buildChannelPodcastsButton(l10n),
        ),
      );
    }
    if (_isChannelCollection) {
      rows.add(
        AccessibleListRow(
          id: 'channel_sort',
          title: l10n.sonarTubeSortVideos,
          subtitle: _channelSortLabel(l10n, _channelSort),
          kind: 'button',
          enabled: !_loading && !_loadingMore,
          flutterChild: _buildChannelSortButton(l10n),
        ),
      );
    }
    if (_isPlaylistCollection) {
      final playlist = widget.collection!;
      final isFavorite =
          _favoriteKeys.contains(_favoritesService.itemKey(playlist));
      final label = _favoriteLabelForItem(
        l10n,
        playlist,
        isFavorite: isFavorite,
      );
      rows.add(AccessibleListRow(
        id: 'playlist_favorite',
        title: label,
        kind: 'button',
        flutterChild: FilledButton.tonalIcon(
          key: const ValueKey('sonartube_collection_playlist_favorite'),
          onPressed: () => _toggleFavorite(
            playlist,
            accessibleRowId: 'playlist_favorite',
          ),
          icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
          label: Text(label),
        ),
      ));
    }
    if (_loading) {
      rows.add(AccessibleListRow(
        id: 'loading',
        title: l10n.loading,
        kind: 'text',
      ));
    }
    if (_error != null) {
      rows.add(AccessibleListRow(
        id: 'error',
        title: l10n.error(l10n.technicalErrorGeneric),
        kind: 'text',
      ));
      if (_isCollection) {
        rows.add(AccessibleListRow(
          id: 'retry',
          title: l10n.retry,
          kind: 'button',
          enabled: !_loading,
          flutterChild: FilledButton.tonal(
            key: const ValueKey('sonartube_retry'),
            onPressed: _loading ? null : _retryCurrentLoad,
            child: Text(l10n.retry),
          ),
        ));
      }
    }
    if (!_loading && _items.isEmpty && (_query != null || _isCollection)) {
      rows.add(AccessibleListRow(
        id: 'empty',
        title: l10n.sonarTubeNoResults,
        kind: 'text',
      ));
    }
    for (var i = 0; i < _items.length; i++) {
      final item = _items[i];
      final resolving = _resolvingId == item.id;
      final isFavorite = _favoriteKeys.contains(_favoritesService.itemKey(item));
      final favoriteLabel = _favoriteLabelForItem(
        l10n,
        item,
        isFavorite: isFavorite,
      );
      final subtitle = resolving ? l10n.sonarTubeResolving : _subtitle(l10n, item);
      rows.add(AccessibleListRow(
        id: 'item_$i',
        title: item.title,
        subtitle: subtitle,
        accessibilityLabel: [
          item.title,
          if (subtitle?.isNotEmpty ?? false) subtitle!,
        ].join(', '),
        enabled: !_itemOpenInProgress,
        actions: [
          AccessibleCustomAction(id: 'favorite', label: favoriteLabel),
          AccessibleCustomAction(
            id: _shareActionId(item),
            label: _shareActionLabel(l10n, item),
          ),
          if (_canSaveMedia(l10n, item))
            const AccessibleCustomAction(
              id: 'save_media',
              label: sonarTubeSaveMediaLabel,
            ),
          if (_canCreateAiAudiodescription(l10n, item))
            AccessibleCustomAction(
              id: 'create_ai_audiodescription',
              label: l10n.audioDescriptionCreateAiTitle,
            ),
          if (item.kind == SonarTubeItemKind.video)
            AccessibleCustomAction(
              id: 'go_channel',
              label: l10n.sonarTubeGoToChannel,
            ),
          if (item.kind == SonarTubeItemKind.video)
            AccessibleCustomAction(
              id: 'view_comments',
              label: l10n.sonarTubeViewComments,
            ),
          if (item.kind == SonarTubeItemKind.video)
            AccessibleCustomAction(
              id: 'transcribe_video',
              label: l10n.sonarTubeTranscribeVideo,
            ),
          if (item.kind == SonarTubeItemKind.video)
            AccessibleCustomAction(
              id: 'view_description',
              label: l10n.sonarTubeViewDescription,
            ),
        ],
        visualActions: _sightedVisualActions(
          l10n,
          item,
          isFavorite: isFavorite,
          favoriteLabel: favoriteLabel,
        ),
        flutterChild: _buildFlutterSonarTubeItem(
          l10n,
          item,
          resolving: resolving,
          isFavorite: isFavorite,
          favoriteLabel: favoriteLabel,
          subtitle: subtitle,
        ),
      ));
    }
    if (_nextToken != null) {
      rows.add(AccessibleListRow(
        id: 'load_more',
        title: _loadingMore ? l10n.loading : l10n.sonarTubeLoadMore,
        kind: 'button',
        enabled: !_loadingMore,
        flutterChild: FilledButton.tonal(
          key: const ValueKey('sonartube_load_more'),
          onPressed: _loadingMore ? null : _loadMore,
          child: _loadingMore
              ? SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    semanticsLabel: l10n.loading,
                  ),
                )
              : Text(l10n.sonarTubeLoadMore),
        ),
      ));
    }

    return UniversalAccessibleList(
      controller: _accessibleListController,
      sections: [AccessibleListSection(rows: rows)],
      onEvent: (event) async {
        if (event.id == 'search_type' && event.type == 'slider') {
          final value = (event.value as num?)?.toDouble();
          if (value != null) _setSearchType(value);
          return;
        }
        if (event.id == 'open_url' && event.type == 'activate') {
          await _openUrl();
          return;
        }
        if (event.id == 'query' && event.type == 'textChanged') {
          _searchController.text = event.value?.toString() ?? '';
          return;
        }
        if (event.type == 'customAction' &&
            event.action?.startsWith('share_') == true &&
            event.id?.startsWith('item_') == true) {
          final index = int.tryParse(event.id!.substring(5));
          if (index != null && index >= 0 && index < _items.length) {
            final item = _items[index];
            if (event.action == _shareActionId(item)) {
              await _shareItem(item);
            }
          }
          return;
        }
        if (event.type == 'customAction' &&
            event.action == 'save_media' &&
            event.id?.startsWith('item_') == true) {
          final index = int.tryParse(event.id!.substring(5));
          if (index != null && index >= 0 && index < _items.length) {
            await _saveMedia(_items[index]);
          }
          return;
        }
        if (event.type == 'customAction' &&
            event.action == 'create_ai_audiodescription' &&
            event.id?.startsWith('item_') == true) {
          final index = int.tryParse(event.id!.substring(5));
          if (index != null && index >= 0 && index < _items.length) {
            await _createAiAudiodescription(_items[index]);
          }
          return;
        }
        if (event.type == 'customAction' &&
            (event.action == 'go_channel' ||
                event.action == 'view_comments' ||
                event.action == 'transcribe_video' ||
                event.action == 'view_description') &&
            event.id?.startsWith('item_') == true) {
          final index = int.tryParse(event.id!.substring(5));
          if (index != null && index >= 0 && index < _items.length) {
            final item = _items[index];
            if (event.action == 'go_channel') {
              await _openChannelForVideo(item);
            } else if (event.action == 'view_comments') {
              await _openComments(item);
            } else if (event.action == 'transcribe_video') {
              await _openTranscript(item);
            } else {
              await _openDescription(item);
            }
          }
          return;
        }
        if (event.type == 'customAction' &&
            event.action == 'favorite' &&
            event.id?.startsWith('item_') == true) {
          final index = int.tryParse(event.id!.substring(5));
          if (index != null && index >= 0 && index < _items.length) {
            await _toggleFavorite(
              _items[index],
              accessibleRowId: event.id,
            );
          }
          return;
        }
        if (event.type != 'activate' || event.id == null) return;
        if (event.id == 'favorites') {
          await _openFavorites();
        } else if (event.id == 'channel_favorite' && _isChannelCollection) {
          await _toggleFavorite(
            widget.collection!,
            accessibleRowId: 'channel_favorite',
          );
        } else if (event.id == 'playlist_favorite' && _isPlaylistCollection) {
          await _toggleFavorite(
            widget.collection!,
            accessibleRowId: 'playlist_favorite',
          );
        } else if (event.id == 'channel_courses' && _isChannelCollection) {
          await _openChannelCourses();
        } else if (event.id == 'channel_podcasts' && _isChannelCollection) {
          await _openChannelPodcasts();
        } else if (event.id == 'channel_playlists' && _isChannelCollection) {
          await _openChannelPlaylists();
        } else if (event.id == 'channel_shorts' && _isChannelCollection) {
          await _openChannelShorts();
        } else if (event.id == 'channel_sort' && _isChannelCollection) {
          await _chooseChannelSort();
        } else if (event.id == 'recent_videos') {
          await _openRecentVideos();
        } else if (event.id == 'search') {
          await _search();
        } else if (event.id == 'retry') {
          await _retryCurrentLoad();
        } else if (event.id == 'load_more') {
          await _loadMore();
        } else if (event.id!.startsWith('item_')) {
          final index = int.tryParse(event.id!.substring(5));
          if (index != null && index >= 0 && index < _items.length) {
            await _openItem(_items[index]);
          }
        }
      },
    );
  }

  Widget _buildSearchResultsAccessible(AppLocalizations l10n) {
    final rows = <AccessibleListRow>[
      AccessibleListRow(
        id: 'title',
        title: widget.latestChannels != null ? l10n.favoriteVideosTitle : l10n.searchResults,
        kind: 'text',
        accessibilityButtonTrait: false,
        flutterChild: Text(
          widget.latestChannels != null ? l10n.favoriteVideosTitle : l10n.searchResults,
          key: const ValueKey('sonartube_search_results_title'),
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
    ];

    if (_loading) {
      rows.add(
        AccessibleListRow(
          id: 'loading',
          title: l10n.loading,
          kind: 'text',
          accessibilityButtonTrait: false,
          flutterChild: LinearProgressIndicator(semanticsLabel: l10n.loading),
        ),
      );
    } else if (_error != null) {
      final message = l10n.error(l10n.technicalErrorGeneric);
      rows.add(
        AccessibleListRow(
          id: 'error',
          title: message,
          kind: 'text',
          accessibilityButtonTrait: false,
          flutterChild: Text(
            message,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
            textAlign: TextAlign.center,
          ),
        ),
      );
      rows.add(
        AccessibleListRow(
          id: 'retry',
          title: l10n.retry,
          kind: 'button',
          enabled: !_loading,
          flutterChild: FilledButton.tonal(
            key: const ValueKey('sonartube_search_retry'),
            onPressed: _loading ? null : _loadSearchResults,
            child: Text(l10n.retry),
          ),
        ),
      );
    } else if (_items.isEmpty) {
      rows.add(
        AccessibleListRow(
          id: 'empty',
          title: l10n.sonarTubeNoResults,
          kind: 'text',
          accessibilityButtonTrait: false,
          flutterChild: Text(
            l10n.sonarTubeNoResults,
            textAlign: TextAlign.center,
          ),
        ),
      );
    } else {
      for (var index = 0; index < _items.length; index++) {
        final item = _items[index];
        final resolving = _resolvingId == item.id;
        final isFavorite = _favoriteKeys.contains(
          _favoritesService.itemKey(item),
        );
        final favoriteLabel = _favoriteLabelForItem(
          l10n,
          item,
          isFavorite: isFavorite,
        );
        final subtitle = resolving
            ? l10n.sonarTubeResolving
            : _subtitle(l10n, item);
        rows.add(
          AccessibleListRow(
            id: 'item_$index',
            title: item.title,
            subtitle: subtitle,
            accessibilityLabel: [
              item.title,
              if (subtitle?.isNotEmpty ?? false) subtitle!,
            ].join(', '),
            enabled: !_itemOpenInProgress,
            actions: [
              AccessibleCustomAction(id: 'favorite', label: favoriteLabel),
              AccessibleCustomAction(
                id: _shareActionId(item),
                label: _shareActionLabel(l10n, item),
              ),
              if (_canSaveMedia(l10n, item))
                const AccessibleCustomAction(
                  id: 'save_media',
                  label: sonarTubeSaveMediaLabel,
                ),
              if (_canCreateAiAudiodescription(l10n, item))
                AccessibleCustomAction(
                  id: 'create_ai_audiodescription',
                  label: l10n.audioDescriptionCreateAiTitle,
                ),
              if (item.kind == SonarTubeItemKind.video)
                AccessibleCustomAction(
                  id: 'go_channel',
                  label: l10n.sonarTubeGoToChannel,
                ),
              if (item.kind == SonarTubeItemKind.video)
                AccessibleCustomAction(
                  id: 'view_comments',
                  label: l10n.sonarTubeViewComments,
                ),
              if (item.kind == SonarTubeItemKind.video)
                AccessibleCustomAction(
                  id: 'transcribe_video',
                  label: l10n.sonarTubeTranscribeVideo,
                ),
              if (item.kind == SonarTubeItemKind.video)
                AccessibleCustomAction(
                  id: 'view_description',
                  label: l10n.sonarTubeViewDescription,
                ),
            ],
            visualActions: _sightedVisualActions(
              l10n,
              item,
              isFavorite: isFavorite,
              favoriteLabel: favoriteLabel,
            ),
            flutterChild: _buildFlutterSonarTubeItem(
              l10n,
              item,
              resolving: resolving,
              isFavorite: isFavorite,
              favoriteLabel: favoriteLabel,
              subtitle: subtitle,
            ),
          ),
        );
      }
      if (_nextToken != null) {
        rows.add(
          AccessibleListRow(
            id: 'load_more',
            title: _loadingMore ? l10n.loading : l10n.sonarTubeLoadMore,
            kind: 'button',
            enabled: !_loadingMore,
            flutterChild: FilledButton.tonal(
              key: const ValueKey('sonartube_load_more'),
              onPressed: _loadingMore ? null : _loadMore,
              child: _loadingMore
                  ? SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        semanticsLabel: l10n.loading,
                      ),
                    )
                  : Text(l10n.sonarTubeLoadMore),
            ),
          ),
        );
      }
    }

    return UniversalAccessibleList(
      controller: _accessibleListController,
      sections: [AccessibleListSection(rows: rows)],
      onEvent: (event) async {
        if (event.type == 'customAction' &&
            event.id?.startsWith('item_') == true) {
          final index = int.tryParse(event.id!.substring(5));
          if (index == null || index < 0 || index >= _items.length) return;
          final item = _items[index];
          if (event.action == 'favorite') {
            await _toggleFavorite(item, accessibleRowId: event.id);
          } else if (event.action == _shareActionId(item)) {
            await _shareItem(item);
          } else if (event.action == 'save_media') {
            await _saveMedia(item);
          } else if (event.action == 'create_ai_audiodescription') {
            await _createAiAudiodescription(item);
          } else if (event.action == 'go_channel') {
            await _openChannelForVideo(item);
          } else if (event.action == 'view_comments') {
            await _openComments(item);
          } else if (event.action == 'transcribe_video') {
            await _openTranscript(item);
          } else if (event.action == 'view_description') {
            await _openDescription(item);
          }
          return;
        }
        if (event.type != 'activate' || event.id == null) return;
        if (event.id == 'retry') {
          await _loadSearchResults();
        } else if (event.id == 'load_more') {
          await _loadMore();
        } else if (event.id!.startsWith('item_')) {
          final index = int.tryParse(event.id!.substring(5));
          if (index != null && index >= 0 && index < _items.length) {
            await _openItem(_items[index]);
          }
        }
      },
    );
  }

  Widget _buildSearchResultsMaterial(AppLocalizations l10n) {
    final rows = <Widget>[
      Text(
        widget.latestChannels != null ? l10n.favoriteVideosTitle : l10n.searchResults,
        key: const ValueKey('sonartube_search_results_title'),
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      const SizedBox(height: 12),
    ];

    if (_loading) {
      rows.add(LinearProgressIndicator(semanticsLabel: l10n.loading));
    } else if (_error != null) {
      rows.add(
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.error(l10n.technicalErrorGeneric),
              style: TextStyle(color: Theme.of(context).colorScheme.error),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            FilledButton.tonal(
              key: const ValueKey('sonartube_search_retry'),
              onPressed: _loading ? null : _loadSearchResults,
              child: Text(l10n.retry),
            ),
          ],
        ),
      );
    } else if (_items.isEmpty) {
      rows.add(Text(l10n.sonarTubeNoResults, textAlign: TextAlign.center));
    } else {
      for (var index = 0; index < _items.length; index++) {
        final item = _items[index];
        final resolving = _resolvingId == item.id;
        final isFavorite = _favoriteKeys.contains(
          _favoritesService.itemKey(item),
        );
        final favoriteLabel = _favoriteLabelForItem(
          l10n,
          item,
          isFavorite: isFavorite,
        );
        final subtitle = resolving
            ? l10n.sonarTubeResolving
            : _subtitle(l10n, item);
        final itemWidget = _buildFlutterSonarTubeItem(
          l10n,
          item,
          resolving: resolving,
          isFavorite: isFavorite,
          favoriteLabel: favoriteLabel,
          subtitle: subtitle,
          includeCustomActions: true,
        );
        rows.add(
          index == _loadMoreFocusIndex
              ? KeyedSubtree(
                  key: _loadMoreFocusTargetKey,
                  child: itemWidget,
                )
              : itemWidget,
        );
      }
      if (_nextToken != null) {
        rows.add(
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Center(
              child: FilledButton.tonal(
                key: const ValueKey('sonartube_load_more'),
                onPressed: _loadingMore ? null : _loadMore,
                child: _loadingMore
                    ? SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          semanticsLabel: l10n.loading,
                        ),
                      )
                    : Text(l10n.sonarTubeLoadMore),
              ),
            ),
          ),
        );
      }
    }

    return Scaffold(
      appBar: SonarpadAppBar(
        automaticallyImplyLeading: false,
        leading: SonarpadBackButton(
          key: const ValueKey('sonartube_search_results_back'),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: rows.length,
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (_, index) => rows[index],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    _service.setLocaleName(l10n.localeName);
    if (_isSearchResults) {
      return useSharedAccessibleViewModel
          ? Scaffold(
              appBar: SonarpadAppBar(
                automaticallyImplyLeading: false,
                leading: SonarpadBackButton(
                  key: const ValueKey('sonartube_search_results_back'),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              body: SafeArea(
                child: _buildSearchResultsAccessible(l10n),
              ),
            )
          : _buildSearchResultsMaterial(l10n);
    }
    return Scaffold(
      appBar: SonarpadAppBar(
        automaticallyImplyLeading: !_isCollection,
        excludeHeaderSemantics: _isCollection && useSharedAccessibleViewModel,
        leading: _isCollection
            ? SonarpadBackButton(
                key: const ValueKey('sonartube_collection_back'),
                onPressed: () => Navigator.pop(context),
              )
            : null,
        title: _isCollection && useSharedAccessibleViewModel
            ? ExcludeSemantics(
                child: Text(_collectionTitle(l10n)),
              )
            : Text(_isCollection ? _collectionTitle(l10n) : l10n.sonarTubeTitle),
      ),
      body: SafeArea(
        child: useSharedAccessibleViewModel
            ? _buildSharedAccessibleSonarTube(l10n)
            : Column(
          children: [
            if (!_isCollection)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    OutlinedButton.icon(
                      key: const ValueKey('sonartube_favorites_button'),
                      onPressed: _openFavorites,
                      icon: const Icon(Icons.favorite),
                      label: Text(l10n.sonarTubeFavorites),
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      key: const ValueKey('sonartube_recent_videos_button'),
                      onPressed: _openRecentVideos,
                      icon: const Icon(Icons.history),
                      label: Text(l10n.sonarTubeRecentVideos),
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      key: const ValueKey('sonartube_open_url_button'),
                      onPressed: _itemOpenInProgress ? null : _openUrl,
                      icon: const Icon(Icons.link),
                      label: Text(_openUrlLabel(l10n)),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _buildSearchField(l10n),
                        ),
                        const SizedBox(width: 12),
                        FilledButton(
                          key: const ValueKey('sonartube_search_button'),
                          onPressed: _loading ? null : _search,
                          child: Text(l10n.search),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildSearchTypeSlider(l10n),
                  ],
                ),
              ),
            if (_loading) LinearProgressIndicator(semanticsLabel: l10n.loading),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.error(l10n.technicalErrorGeneric),
                      style: TextStyle(color: Theme.of(context).colorScheme.error),
                      textAlign: TextAlign.center,
                    ),
                    if (_isCollection) ...[
                      const SizedBox(height: 12),
                      FilledButton.tonal(
                        key: const ValueKey('sonartube_retry'),
                        onPressed: _loading ? null : _retryCurrentLoad,
                        child: Text(l10n.retry),
                      ),
                    ],
                  ],
                ),
              ),
            Expanded(
              child: !_loading &&
                      _items.isEmpty &&
                      _query == null &&
                      !_isCollection
                  ? Center(
                      child: Text(
                        l10n.sonarTubeSearchPrompt,
                        textAlign: TextAlign.center,
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
                      itemCount: (_hasCollectionFavoriteButton ? 1 : 0) +
                          (_isChannelCollection ? 5 : 0) +
                          _items.length +
                          (!_loading && _items.isEmpty && _isCollection ? 1 : 0) +
                          (_nextToken == null ? 0 : 1),
                      itemBuilder: (context, index) {
                        var leadingControls = 0;
                        if (_hasCollectionFavoriteButton) {
                          if (index == leadingControls) {
                            final collection = widget.collection!;
                            final isFavorite = _favoriteKeys.contains(
                              _favoritesService.itemKey(collection),
                            );
                            final label = _favoriteLabelForItem(
                              l10n,
                              collection,
                              isFavorite: isFavorite,
                            );
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: FilledButton.tonalIcon(
                                key: _isChannelCollection
                                    ? const ValueKey(
                                        'sonartube_collection_channel_favorite',
                                      )
                                    : const ValueKey(
                                        'sonartube_collection_playlist_favorite',
                                      ),
                                onPressed: () => _toggleFavorite(collection),
                                icon: Icon(
                                  isFavorite
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                ),
                                label: Text(label),
                              ),
                            );
                          }
                          leadingControls++;
                        }
                        if (_isChannelCollection) {
                          if (index == leadingControls) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: _buildChannelPlaylistsButton(l10n),
                            );
                          }
                          leadingControls++;
                          if (index == leadingControls) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: _buildChannelShortsButton(l10n),
                            );
                          }
                          leadingControls++;
                          if (index == leadingControls) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: _buildChannelCoursesButton(l10n),
                            );
                          }
                          leadingControls++;
                          if (index == leadingControls) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: _buildChannelPodcastsButton(l10n),
                            );
                          }
                          leadingControls++;
                          if (index == leadingControls) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: _buildChannelSortButton(l10n),
                            );
                          }
                          leadingControls++;
                        }
                        var itemIndex = index - leadingControls;
                        if (itemIndex < _items.length) {
                          final item = _items[itemIndex];
                        final resolving = _resolvingId == item.id;
                        final isFavorite = _favoriteKeys.contains(
                          _favoritesService.itemKey(item),
                        );
                        final favoriteLabel = _favoriteLabelForItem(
                          l10n,
                          item,
                          isFavorite: isFavorite,
                        );
                        final subtitle = resolving
                            ? l10n.sonarTubeResolving
                            : _subtitle(l10n, item);
                          final itemWidget = _buildFlutterSonarTubeItem(
                            l10n,
                            item,
                            resolving: resolving,
                            isFavorite: isFavorite,
                            favoriteLabel: favoriteLabel,
                            subtitle: subtitle,
                            includeCustomActions: true,
                          );
                          return itemIndex == _loadMoreFocusIndex
                              ? KeyedSubtree(
                                  key: _loadMoreFocusTargetKey,
                                  child: itemWidget,
                                )
                              : itemWidget;
                        }
                        itemIndex -= _items.length;
                        if (!_loading && _items.isEmpty && _isCollection) {
                          if (itemIndex == 0) {
                            return Padding(
                              padding: const EdgeInsets.all(16),
                              child: Text(
                                l10n.sonarTubeNoResults,
                                textAlign: TextAlign.center,
                              ),
                            );
                          }
                          itemIndex--;
                        }
                        return Padding(
                          padding: const EdgeInsets.all(12),
                          child: Center(
                            child: FilledButton.tonal(
                              key: const ValueKey('sonartube_load_more'),
                              onPressed: _loadingMore ? null : _loadMore,
                              child: _loadingMore
                                  ? SizedBox.square(
                                      dimension: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        semanticsLabel: l10n.loading,
                                      ),
                                    )
                                  : Text(l10n.sonarTubeLoadMore),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}


class _SonarTubeTranscriptScreen extends StatefulWidget {
  const _SonarTubeTranscriptScreen({
    required this.item,
    required this.service,
    this.languageCode,
  });

  final SonarTubeItem item;
  final SonarTubeService service;
  final String? languageCode;

  @override
  State<_SonarTubeTranscriptScreen> createState() =>
      _SonarTubeTranscriptScreenState();
}

class _SonarTubeTranscriptScreenState
    extends State<_SonarTubeTranscriptScreen> {
  bool _loading = true;
  bool _unavailable = false;
  bool _failed = false;

  bool _started = false;
  List<SonarTubeTranscriptLanguage>? _languages;
  String? _selectedLanguage;


  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    _loadLanguages();
  }

  Future<void> _loadLanguages() async {
    try {
      final l10n = AppLocalizations.of(context);
      widget.service.setLocaleName(l10n.localeName);
      final languages = await widget.service.transcriptLanguages(
        widget.item, preferredLanguage: l10n.localeName,
      );
      if (!mounted) return;
      if (languages.isEmpty) {
        // Some videos expose only YouTube's transcript panel. Keep that fallback.
        await _load();
        return;
      }
      setState(() { _languages = languages; _loading = false; });
    } catch (_) {
      if (mounted) setState(() { _failed = true; _loading = false; });
    }
  }

  Future<void> _selectLanguage(SonarTubeTranscriptLanguage language) async {
    if (_loading) return;
    setState(() {
      _selectedLanguage = language.code;
      _loading = true;
      _failed = false;
      _unavailable = false;
    });
    await _load();
  }

  Future<void> _load() async {
    try {
      final language = _selectedLanguage ?? widget.languageCode ?? Localizations.localeOf(context).languageCode;
      final transcript = await widget.service.transcribe(
        widget.item,
        languageCode: language,
      );
      await AppLogger.log('SonarTube transcript: requested=$language '
          'returned=${transcript.language ?? "unknown"} autoGenerated=${transcript.autoGenerated}');
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      var safeTitle = (transcript.title ?? widget.item.title)
          .replaceAll(RegExp(r'[\\/:*?"<>|]'), '_')
          .replaceAll(RegExp(r'\s+'), ' ')
          .trim();
      if (safeTitle.isEmpty) safeTitle = l10n.sonarTubeTranscript;
      if (safeTitle.length > 120) safeTitle = safeTitle.substring(0, 120).trim();
      final content = transcript.paragraphs.isEmpty
          ? transcript.text
          : transcript.paragraphs.join('\n\n');
      final document = await DocumentLibraryService().createTextDocument(
        name: '$safeTitle - ${l10n.sonarTubeTranscript}.txt',
        content: content,
        isTemporary: true,
      );
      if (!mounted) return;
      await Navigator.of(context).pushReplacement<void, void>(
        MaterialPageRoute(
          settings: const RouteSettings(name: '/documents/reader'),
          builder: (_) => DocumentReaderScreen(document: document),
        ),
      );
    } on SonarTubeTranscriptUnavailableException {
      if (!mounted) return;
      setState(() {
        _unavailable = true;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _failed = true;
        _loading = false;
      });
    }
  }

  Future<void> _retry() async {
    if (_loading) return;
    setState(() {
      _loading = true;
      _unavailable = false;
      _failed = false;
    });
    if (_selectedLanguage == null) {
      await _loadLanguages();
    } else {
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    widget.service.setLocaleName(l10n.localeName);
    if (_languages != null && !_loading && !_failed && !_unavailable) {
      return Scaffold(
        appBar: SonarpadAppBar(title: Text(l10n.sonarTubeChooseTranscriptLanguage)),
        body: SafeArea(child: UniversalAccessibleList(
          debugTag: 'transcript_languages',
          sections: [AccessibleListSection(rows: [
            for (final language in _languages!)
              AccessibleListRow(
                id: language.code,
                title: language.name,
                subtitle: language.autoGenerated ? l10n.sonarTubeAutomaticCaptions : null,
                kind: 'button',
                onActivate: () => _selectLanguage(language),
              ),
          ])],
        )),
      );
    }
    final flutterRows = <Widget>[
      Text(
        l10n.sonarTubeTranscript,
        key: const ValueKey('sonartube_transcript_title'),
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      Text(
        widget.item.title,
        style: Theme.of(context).textTheme.titleMedium,
      ),
    ];
    final accessibleRows = <AccessibleListRow>[
      AccessibleListRow(
        id: 'title',
        title: l10n.sonarTubeTranscript,
        kind: 'text',
        accessibilityButtonTrait: false,
        flutterChild: flutterRows[0],
      ),
      AccessibleListRow(
        id: 'video_title',
        title: widget.item.title,
        kind: 'text',
        accessibilityButtonTrait: false,
        flutterChild: flutterRows[1],
      ),
    ];

    if (_loading) {
      final child = LinearProgressIndicator(semanticsLabel: l10n.loading);
      flutterRows.add(child);
      accessibleRows.add(
        AccessibleListRow(
          id: 'loading',
          title: l10n.loading,
          kind: 'text',
          accessibilityButtonTrait: false,
          flutterChild: child,
        ),
      );
    } else if (_unavailable) {
      final child = Text(
        l10n.sonarTubeNoTranscript,
        textAlign: TextAlign.center,
      );
      flutterRows.add(child);
      accessibleRows.add(
        AccessibleListRow(
          id: 'unavailable',
          title: l10n.sonarTubeNoTranscript,
          kind: 'text',
          accessibilityButtonTrait: false,
          flutterChild: child,
        ),
      );
    } else if (_failed) {
      final message = l10n.error(l10n.technicalErrorGeneric);
      final child = Text(message, textAlign: TextAlign.center);
      final retryButton = FilledButton.tonal(
        key: const ValueKey('sonartube_transcript_retry'),
        onPressed: _retry,
        child: Text(l10n.retry),
      );
      flutterRows.add(child);
      flutterRows.add(retryButton);
      accessibleRows.add(
        AccessibleListRow(
          id: 'error',
          title: message,
          kind: 'text',
          accessibilityButtonTrait: false,
          flutterChild: child,
        ),
      );
      accessibleRows.add(
        AccessibleListRow(
          id: 'retry',
          title: l10n.retry,
          kind: 'button',
          flutterChild: retryButton,
        ),
      );
    }

    return Scaffold(
      appBar: SonarpadAppBar(
        automaticallyImplyLeading: false,
        leading: SonarpadBackButton(
          key: const ValueKey('sonartube_transcript_back'),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: useSharedAccessibleViewModel
            ? UniversalAccessibleList(
                sections: [AccessibleListSection(rows: accessibleRows)],
                onEvent: (event) async {
                  if (event.type != 'activate') return;
                  if (event.id == 'retry') {
                    await _retry();
                  }
                },
              )
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: flutterRows.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (_, index) => flutterRows[index],
              ),
      ),
    );
  }
}

class _SonarTubeDescriptionScreen extends StatefulWidget {
  const _SonarTubeDescriptionScreen({
    required this.item,
    required this.service,
  });

  final SonarTubeItem item;
  final SonarTubeService service;

  @override
  State<_SonarTubeDescriptionScreen> createState() =>
      _SonarTubeDescriptionScreenState();
}
class _SonarTubeDescriptionScreenState
    extends State<_SonarTubeDescriptionScreen> {
  bool _loading = true;
  bool _unavailable = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final description = await widget.service.videoDescription(widget.item);
      if (!mounted) return;
      if (description.trim().isEmpty) {
        setState(() {
          _unavailable = true;
          _loading = false;
        });
        return;
      }
      final l10n = AppLocalizations.of(context);
      var safeTitle = widget.item.title
          .replaceAll(RegExp(r'[\\/:*?"<>|]'), '_')
          .replaceAll(RegExp(r'\s+'), ' ')
          .trim();
      if (safeTitle.isEmpty) safeTitle = l10n.sonarTubeDescription;
      if (safeTitle.length > 120) safeTitle = safeTitle.substring(0, 120).trim();
      final document = await DocumentLibraryService().createTextDocument(
        name: '$safeTitle - ${l10n.sonarTubeDescription}.txt',
        content: description,
        isTemporary: true,
      );
      if (!mounted) return;
      await Navigator.of(context).pushReplacement<void, void>(
        MaterialPageRoute(
          settings: const RouteSettings(name: '/documents/reader'),
          builder: (_) => DocumentReaderScreen(document: document),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _failed = true;
        _loading = false;
      });
    }
  }

  Future<void> _retry() async {
    if (_loading) return;
    setState(() {
      _loading = true;
      _unavailable = false;
      _failed = false;
    });
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    widget.service.setLocaleName(l10n.localeName);
    final flutterRows = <Widget>[
      Text(
        l10n.sonarTubeDescription,
        key: const ValueKey('sonartube_description_title'),
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      Text(
        widget.item.title,
        style: Theme.of(context).textTheme.titleMedium,
      ),
    ];
    final accessibleRows = <AccessibleListRow>[
      AccessibleListRow(
        id: 'title',
        title: l10n.sonarTubeDescription,
        kind: 'text',
        accessibilityButtonTrait: false,
        flutterChild: flutterRows[0],
      ),
      AccessibleListRow(
        id: 'video_title',
        title: widget.item.title,
        kind: 'text',
        accessibilityButtonTrait: false,
        flutterChild: flutterRows[1],
      ),
    ];

    if (_loading) {
      final child = LinearProgressIndicator(semanticsLabel: l10n.loading);
      flutterRows.add(child);
      accessibleRows.add(
        AccessibleListRow(
          id: 'loading',
          title: l10n.loading,
          kind: 'text',
          accessibilityButtonTrait: false,
          flutterChild: child,
        ),
      );
    } else if (_unavailable) {
      final child = Text(
        l10n.sonarTubeNoDescription,
        textAlign: TextAlign.center,
      );
      flutterRows.add(child);
      accessibleRows.add(
        AccessibleListRow(
          id: 'unavailable',
          title: l10n.sonarTubeNoDescription,
          kind: 'text',
          accessibilityButtonTrait: false,
          flutterChild: child,
        ),
      );
    } else if (_failed) {
      final message = l10n.error(l10n.technicalErrorGeneric);
      final child = Text(message, textAlign: TextAlign.center);
      final retryButton = FilledButton.tonal(
        key: const ValueKey('sonartube_description_retry'),
        onPressed: _retry,
        child: Text(l10n.retry),
      );
      flutterRows.add(child);
      flutterRows.add(retryButton);
      accessibleRows.add(
        AccessibleListRow(
          id: 'error',
          title: message,
          kind: 'text',
          accessibilityButtonTrait: false,
          flutterChild: child,
        ),
      );
      accessibleRows.add(
        AccessibleListRow(
          id: 'retry',
          title: l10n.retry,
          kind: 'button',
          flutterChild: retryButton,
        ),
      );
    }

    return Scaffold(
      appBar: SonarpadAppBar(
        automaticallyImplyLeading: false,
        leading: SonarpadBackButton(
          key: const ValueKey('sonartube_description_back'),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: useSharedAccessibleViewModel
            ? UniversalAccessibleList(
                sections: [AccessibleListSection(rows: accessibleRows)],
                onEvent: (event) async {
                  if (event.type == 'activate' && event.id == 'retry') {
                    await _retry();
                  }
                },
              )
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: flutterRows.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (_, index) => flutterRows[index],
              ),
      ),
    );
  }
}

class _SonarTubeCommentsScreen extends StatefulWidget {
  const _SonarTubeCommentsScreen({
    required this.item,
    required this.service,
  });

  final SonarTubeItem item;
  final SonarTubeService service;

  @override
  State<_SonarTubeCommentsScreen> createState() =>
      _SonarTubeCommentsScreenState();
}

class _SonarTubeCommentsScreenState extends State<_SonarTubeCommentsScreen> {
  List<SonarTubeComment> _comments = const [];
  String? _nextToken;
  int _page = 1;
  bool _loading = true;
  bool _loadingMore = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final page = await widget.service.comments(widget.item);
      if (!mounted) return;
      setState(() {
        _comments = page.items;
        _nextToken = page.nextToken;
        _page = page.page;
        _failed = false;
      });
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _loadMore() async {
    final token = _nextToken;
    if (token == null || token.isEmpty || _loadingMore) return;
    setState(() => _loadingMore = true);
    try {
      final page = await widget.service.comments(
        widget.item,
        token: token,
        page: _page + 1,
      );
      if (!mounted) return;
      final known = _comments.map((comment) => comment.id).toSet();
      setState(() {
        _comments = [
          ..._comments,
          ...page.items.where((comment) => known.add(comment.id)),
        ];
        _nextToken = page.nextToken;
        _page = page.page;
        _failed = false;
      });
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _loadingMore = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    widget.service.setLocaleName(l10n.localeName);
    final flutterRows = <Widget>[
      Text(
        l10n.sonarTubeComments,
        key: const ValueKey('sonartube_comments_title'),
        style: Theme.of(context).textTheme.headlineSmall,
      ),
    ];
    final accessibleRows = <AccessibleListRow>[
      AccessibleListRow(
        id: 'title',
        title: l10n.sonarTubeComments,
        kind: 'text',
        accessibilityButtonTrait: false,
        flutterChild: flutterRows[0],
      ),
    ];

    if (_loading) {
      final child = LinearProgressIndicator(semanticsLabel: l10n.loading);
      flutterRows.add(child);
      accessibleRows.add(
        AccessibleListRow(
          id: 'loading',
          title: l10n.loading,
          kind: 'text',
          accessibilityButtonTrait: false,
          flutterChild: child,
        ),
      );
    } else if (_failed && _comments.isEmpty) {
      final message = l10n.error(l10n.technicalErrorGeneric);
      final child = Text(message, textAlign: TextAlign.center);
      flutterRows.add(child);
      accessibleRows.add(
        AccessibleListRow(
          id: 'error',
          title: message,
          kind: 'text',
          accessibilityButtonTrait: false,
          flutterChild: child,
        ),
      );
    } else if (_comments.isEmpty) {
      final child = Text(
        l10n.sonarTubeNoComments,
        textAlign: TextAlign.center,
      );
      flutterRows.add(child);
      accessibleRows.add(
        AccessibleListRow(
          id: 'empty',
          title: l10n.sonarTubeNoComments,
          kind: 'text',
          accessibilityButtonTrait: false,
          flutterChild: child,
        ),
      );
    } else {
      for (var index = 0; index < _comments.length; index++) {
        final comment = _comments[index];
        final author = comment.author?.trim() ?? '';
        final published = comment.published?.trim() ?? '';
        final title = author.isEmpty ? comment.text : author;
        final details = <String>[
          if (author.isNotEmpty) comment.text,
          if (published.isNotEmpty) published,
        ].join('\n');
        final child = Card(
          key: ValueKey('sonartube_comment_${comment.id}'),
          child: ListTile(
            title: Text(title),
            subtitle: details.isEmpty ? null : Text(details),
          ),
        );
        flutterRows.add(child);
        accessibleRows.add(
          AccessibleListRow(
            id: 'comment_$index',
            title: title,
            subtitle: details.isEmpty ? null : details,
            kind: 'text',
            accessibilityButtonTrait: false,
            flutterChild: child,
          ),
        );
      }
      if (_failed) {
        final message = l10n.error(l10n.technicalErrorGeneric);
        final child = Text(message, textAlign: TextAlign.center);
        flutterRows.add(child);
        accessibleRows.add(
          AccessibleListRow(
            id: 'error_more',
            title: message,
            kind: 'text',
            accessibilityButtonTrait: false,
            flutterChild: child,
          ),
        );
      }
      if (_nextToken != null && _nextToken!.isNotEmpty) {
        final child = SizedBox(
          width: double.infinity,
          child: FilledButton.tonal(
            key: const ValueKey('sonartube_comments_load_more'),
            onPressed: _loadingMore ? null : _loadMore,
            child: _loadingMore
                ? SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      semanticsLabel: l10n.loading,
                    ),
                  )
                : Text(l10n.sonarTubeLoadMoreComments),
          ),
        );
        flutterRows.add(child);
        accessibleRows.add(
          AccessibleListRow(
            id: 'load_more',
            title: _loadingMore ? l10n.loading : l10n.sonarTubeLoadMoreComments,
            kind: 'button',
            enabled: !_loadingMore,
            flutterChild: child,
          ),
        );
      }
    }

    return Scaffold(
      appBar: SonarpadAppBar(
        automaticallyImplyLeading: false,
        leading: SonarpadBackButton(
          key: const ValueKey('sonartube_comments_back'),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: useSharedAccessibleViewModel
            ? UniversalAccessibleList(
                sections: [AccessibleListSection(rows: accessibleRows)],
                onEvent: (event) async {
                  if (event.type != 'activate' || event.id == null) return;
                  if (event.id == 'load_more') {
                    await _loadMore();
                  }
                },
              )
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: flutterRows.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (_, index) => flutterRows[index],
              ),
      ),
    );
  }
}

class _SonarTubeRecentVideosScreen extends StatefulWidget {
  const _SonarTubeRecentVideosScreen({
    required this.historyService,
    required this.service,
    required this.onOpenItem,
  });

  final SonarTubeHistoryService historyService;
  final SonarTubeService service;
  final Future<void> Function(SonarTubeItem item) onOpenItem;

  @override
  State<_SonarTubeRecentVideosScreen> createState() =>
      _SonarTubeRecentVideosScreenState();
}

class _SonarTubeRecentVideosScreenState
    extends State<_SonarTubeRecentVideosScreen> {
  final AccessibleListController _accessibleListController =
      AccessibleListController(debugName: 'sonartube-recent-videos');
  List<SonarTubeItem> _recent = const [];
  bool _loading = true;
  bool _openingRecentVideo = false;
  bool _saveMediaUnlocked = false;

  @override
  void initState() {
    super.initState();
    _load();
    _loadSaveMediaAccess();
  }

  Future<void> _load() async {
    final recent = await widget.historyService.loadRecentVideos();
    if (!mounted) return;
    setState(() {
      _recent = recent;
      _loading = false;
    });
  }

  Future<void> _loadSaveMediaAccess() async {
    final unlocked = await RecordingFeatureAccess.isUnlocked();
    if (!mounted) return;
    setState(() => _saveMediaUnlocked = unlocked);
  }

  bool _canSaveMedia(AppLocalizations l10n, SonarTubeItem item) =>
      _saveMediaUnlocked &&
      l10n.localeName == 'it' &&
      item.kind == SonarTubeItemKind.video &&
      !item.isLive;

  bool _canCreateAiAudiodescription(
    AppLocalizations l10n,
    SonarTubeItem item,
  ) => _saveMediaUnlocked && item.kind == SonarTubeItemKind.video && !item.isLive;

  Future<void> _saveMedia(SonarTubeItem item) async {
    if (!mounted || item.isLive) return;
    await saveSonarTubeMediaWithDestination(
      context,
      service: widget.service,
      item: item,
    );
  }

  Future<void> _createAiAudiodescription(SonarTubeItem item) async {
    if (!mounted || item.kind != SonarTubeItemKind.video || item.isLive) return;
    await createAiAudiodescriptionFromSonarTube(
      context,
      service: widget.service,
      item: item,
    );
  }

  int _recentIndexFor(SonarTubeItem item) {
    return _recent.indexWhere((candidate) => candidate.id == item.id);
  }

  Future<void> _restoreRecentVideoFocus(SonarTubeItem item) async {
    if (!mounted || !useSharedAccessibleViewModel) return;
    final index = _recentIndexFor(item);
    if (index < 0) return;

    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    await _accessibleListController.focusAccessibleRow(
      'recent_$index',
      mode: AccessibleFocusMode.routeReturnJump,
      animated: false,
    );
  }

  Future<void> _openRecentVideo(SonarTubeItem item) async {
    if (_openingRecentVideo) {
      await AppLogger.log(
        'SonarTube recent: duplicate open ignored id=${item.id}',
      );
      return;
    }
    _openingRecentVideo = true;
    if (mounted) setState(() {});
    try {
      await widget.onOpenItem(item);
      if (!mounted) return;
      await _load();
      await _restoreRecentVideoFocus(item);
    } finally {
      _openingRecentVideo = false;
      if (mounted) setState(() {});
    }
  }

  Future<void> _deleteRecentVideo(SonarTubeItem item) async {
    await widget.historyService.removeRecentVideo(item.id);
    if (!mounted) return;
    setState(() {
      _recent = _recent
          .where((candidate) => candidate.id != item.id)
          .toList(growable: false);
    });
  }

  Future<void> _openDescription(SonarTubeItem item) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/sonartube/description'),
        builder: (_) => _SonarTubeDescriptionScreen(
          item: item,
          service: widget.service,
        ),
      ),
    );
  }

  Future<void> _clearHistory() async {
    final l10n = AppLocalizations.of(context);
    final confirm = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.clearHistory),
        content: Text(l10n.sonarTubeConfirmClearHistory),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.clear),
          ),
        ],
      ),
    );
    if (confirm != true) return;
    await widget.historyService.clearRecentVideos();
    if (!mounted) return;
    setState(() => _recent = const []);
  }

  String? _subtitle(AppLocalizations l10n, SonarTubeItem item) {
    final values = <String>[
      if (item.channel?.isNotEmpty ?? false) item.channel!,
      if (item.duration?.isNotEmpty ?? false)
        l10n.sourceDurationValue(l10n.formatMediaResultDuration(item.duration!)),
      if (item.published?.isNotEmpty ?? false) item.published!,
      if (item.views?.isNotEmpty ?? false) item.views!,
    ];
    return values.isEmpty ? null : values.join('. ');
  }

  Widget _buildSharedAccessibleRecentVideos(AppLocalizations l10n) {
    final rows = <AccessibleListRow>[];
    if (_loading) {
      rows.add(
        AccessibleListRow(
          id: 'loading',
          title: l10n.loading,
          kind: 'text',
          accessibilityButtonTrait: false,
        ),
      );
    } else if (_recent.isEmpty) {
      rows.add(
        AccessibleListRow(
          id: 'empty',
          title: l10n.sonarTubeNoRecentVideos,
          kind: 'text',
          accessibilityButtonTrait: false,
        ),
      );
    } else {
      rows.add(
        AccessibleListRow(
          id: 'clear_history',
          title: l10n.clearHistory,
          kind: 'button',
        ),
      );
      rows.addAll(
        _recent.asMap().entries.map((entry) {
          final item = entry.value;
          return AccessibleListRow(
            id: 'recent_${entry.key}',
            title: item.title,
            subtitle: _subtitle(l10n, item),
            kind: 'action',
            enabled: !_openingRecentVideo,
            actions: [
              AccessibleCustomAction(
                id: 'delete_video',
                label: l10n.sonarTubeDeleteRecentVideo,
              ),
              if (_canSaveMedia(l10n, item))
                const AccessibleCustomAction(
                  id: 'save_media',
                  label: sonarTubeSaveMediaLabel,
                ),
              if (_canCreateAiAudiodescription(l10n, item))
                AccessibleCustomAction(
                  id: 'create_ai_audiodescription',
                  label: l10n.audioDescriptionCreateAiTitle,
                ),
              AccessibleCustomAction(
                id: 'view_description',
                label: l10n.sonarTubeViewDescription,
              ),
            ],
            visualActions: [
              AccessibleVisualAction(
                id: 'delete_video',
                label: l10n.sonarTubeDeleteRecentVideo,
                icon: 'remove',
              ),
              if (_canSaveMedia(l10n, item))
                const AccessibleVisualAction(
                  id: 'save_media',
                  label: sonarTubeSaveMediaLabel,
                  icon: 'save',
                ),
              if (_canCreateAiAudiodescription(l10n, item))
                AccessibleVisualAction(
                  id: 'create_ai_audiodescription',
                  label: l10n.audioDescriptionCreateAiTitle,
                  icon: 'ai',
                ),
              AccessibleVisualAction(
                id: 'view_description',
                label: l10n.sonarTubeViewDescription,
                icon: 'description',
              ),
            ],
          );
        }),
      );
    }

    return UniversalAccessibleList(
      controller: _accessibleListController,
      sections: [AccessibleListSection(rows: rows)],
      onEvent: (event) async {
        if (event.id == null) return;
        if (event.id == 'clear_history' && event.type == 'activate') {
          await _clearHistory();
          return;
        }
        if (!event.id!.startsWith('recent_')) return;
        final index = int.tryParse(event.id!.substring(7));
        if (index == null || index < 0 || index >= _recent.length) return;
        final item = _recent[index];
        if (event.type == 'customAction' &&
            event.action == 'delete_video') {
          await _deleteRecentVideo(item);
          return;
        }
        if (event.type == 'customAction' && event.action == 'save_media') {
          await _saveMedia(item);
          return;
        }
        if (event.type == 'customAction' &&
            event.action == 'create_ai_audiodescription') {
          await _createAiAudiodescription(item);
          return;
        }
        if (event.type == 'customAction' &&
            event.action == 'view_description') {
          await _openDescription(item);
          return;
        }
        if (event.type == 'activate' && mounted) {
          await _openRecentVideo(item);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: SonarpadAppBar(
        automaticallyImplyLeading: false,
        leading: SonarpadBackButton(
          key: const ValueKey('sonartube_recent_videos_back'),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(l10n.sonarTubeRecentVideos),
        actions: [
          if (_recent.isNotEmpty && !useSharedAccessibleViewModel)
            IconButton(
              key: const ValueKey('sonartube_clear_recent_videos'),
              tooltip: l10n.clearHistory,
              onPressed: _clearHistory,
              icon: const Icon(Icons.delete_sweep),
            ),
        ],
      ),
      body: SafeArea(
        child: useSharedAccessibleViewModel
            ? _buildSharedAccessibleRecentVideos(l10n)
            : _loading
                ? Center(
                    child: CircularProgressIndicator(
                      semanticsLabel: l10n.loading,
                    ),
                  )
                : _recent.isEmpty
                    ? Center(
                        child: Text(
                          l10n.sonarTubeNoRecentVideos,
                          textAlign: TextAlign.center,
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: _recent.length,
                        itemBuilder: (context, index) {
                          final item = _recent[index];
                          return Semantics(
                            key: ValueKey('sonartube_recent_video_${item.id}'),
                            container: true,
                            customSemanticsActions: {
                              CustomSemanticsAction(
                                label: l10n.sonarTubeDeleteRecentVideo,
                              ): () => _deleteRecentVideo(item),
                              if (_canSaveMedia(l10n, item))
                                const CustomSemanticsAction(
                                  label: sonarTubeSaveMediaLabel,
                                ): () => _saveMedia(item),
                              if (_canCreateAiAudiodescription(l10n, item))
                                CustomSemanticsAction(
                                  label: l10n.audioDescriptionCreateAiTitle,
                                ): () => _createAiAudiodescription(item),
                              CustomSemanticsAction(
                                label: l10n.sonarTubeViewDescription,
                              ): () => _openDescription(item),
                            },
                            child: ListTile(
                              leading: item.thumbnailUrl == null
                                  ? const Icon(Icons.play_circle_outline)
                                  : ClipRRect(
                                      borderRadius: BorderRadius.circular(6),
                                      child: Image.network(
                                        item.thumbnailUrl!,
                                        width: 88,
                                        height: 56,
                                        fit: BoxFit.cover,
                                        excludeFromSemantics: true,
                                        errorBuilder: (_, _, _) =>
                                            const SizedBox(
                                          width: 88,
                                          child: Icon(Icons.video_library),
                                        ),
                                      ),
                                    ),
                              title: Text(item.title),
                              subtitle: _subtitle(l10n, item) == null
                                  ? null
                                  : Text(_subtitle(l10n, item)!),
                              trailing: ExcludeSemantics(
                                child: Wrap(
                                  spacing: 2,
                                  children: [
                                    if (_canSaveMedia(l10n, item))
                                      IconButton(
                                        key: ValueKey(
                                          'sonartube_save_media_recent_${item.id}',
                                        ),
                                        tooltip: sonarTubeSaveMediaLabel,
                                        icon: const Icon(Icons.save_alt),
                                        onPressed: () => _saveMedia(item),
                                      ),
                                    if (_canCreateAiAudiodescription(l10n, item))
                                      IconButton(
                                        key: ValueKey(
                                          'sonartube_create_ai_recent_${item.id}',
                                        ),
                                        tooltip: l10n.audioDescriptionCreateAiTitle,
                                        icon: const Icon(Icons.auto_awesome),
                                        onPressed: () =>
                                            _createAiAudiodescription(item),
                                      ),
                                    IconButton(
                                      key: ValueKey(
                                        'sonartube_description_recent_${item.id}',
                                      ),
                                      tooltip: l10n.sonarTubeViewDescription,
                                      icon: const Icon(
                                        Icons.description_outlined,
                                      ),
                                      onPressed: () => _openDescription(item),
                                    ),
                                    IconButton(
                                      key: ValueKey('sonartube_delete_recent_video_${item.id}'),
                                      tooltip: l10n.sonarTubeDeleteRecentVideo,
                                      icon: const Icon(Icons.delete_outline),
                                      onPressed: () => _deleteRecentVideo(item),
                                    ),
                                  ],
                                ),
                              ),
                              enabled: !_openingRecentVideo,
                              onTap: _openingRecentVideo
                                  ? null
                                  : () => _openRecentVideo(item),
                            ),
                          );
                        },
                      ),
      ),
    );
  }
}

class _SonarTubeFavoritesScreen extends StatefulWidget {
  const _SonarTubeFavoritesScreen({
    required this.favoritesService,
    required this.service,
    required this.onOpenItem,
  });

  final SonarTubeFavoritesService favoritesService;
  final SonarTubeService service;
  final Future<void> Function(SonarTubeItem item) onOpenItem;

  @override
  State<_SonarTubeFavoritesScreen> createState() =>
      _SonarTubeFavoritesScreenState();
}

class _SonarTubeFavoritesScreenState extends State<_SonarTubeFavoritesScreen> {
  final AccessibleListController _accessibleListController =
      AccessibleListController(debugName: 'sonartube-favorites');
  List<SonarTubeItem> _favorites = const [];
  bool _loading = true;
  bool _openingFavoriteItem = false;
  bool _saveMediaUnlocked = false;

  @override
  void initState() {
    super.initState();
    _load();
    _loadSaveMediaAccess();
  }

  Future<void> _openLatestVideos() async {
    await Navigator.push<void>(context, MaterialPageRoute(builder: (_) => SonarTubeScreen(
      latestChannels: List.of(_favorites), service: widget.service,
      favoritesService: widget.favoritesService,
    )));
    await _load();
  }

  Future<void> _load() async {
    final favorites = await widget.favoritesService.loadFavorites();
    if (!mounted) return;
    setState(() {
      _favorites = favorites;
      _loading = false;
    });
  }

  Future<void> _loadSaveMediaAccess() async {
    final unlocked = await RecordingFeatureAccess.isUnlocked();
    if (!mounted) return;
    setState(() => _saveMediaUnlocked = unlocked);
  }

  bool _canSaveMedia(AppLocalizations l10n, SonarTubeItem item) =>
      _saveMediaUnlocked &&
      l10n.localeName == 'it' &&
      item.kind == SonarTubeItemKind.video &&
      !item.isLive;

  bool _canCreateAiAudiodescription(
    AppLocalizations l10n,
    SonarTubeItem item,
  ) => _saveMediaUnlocked && item.kind == SonarTubeItemKind.video && !item.isLive;

  Future<void> _saveMedia(SonarTubeItem item) async {
    if (!mounted || item.kind != SonarTubeItemKind.video || item.isLive) return;
    await saveSonarTubeMediaWithDestination(
      context,
      service: widget.service,
      item: item,
    );
  }

  Future<void> _createAiAudiodescription(SonarTubeItem item) async {
    if (!mounted || item.kind != SonarTubeItemKind.video || item.isLive) return;
    await createAiAudiodescriptionFromSonarTube(
      context,
      service: widget.service,
      item: item,
    );
  }

  Future<void> _reorderFavorite(SonarTubeItem item, String action) async {
    final reordered=await reorderFavorites(context,_favorites,_favoriteIndexFor(item),action,(e)=>e.title);
    if (reordered==null || !mounted) return;
    await widget.favoritesService.reorderFavorites(reordered.map(widget.favoritesService.itemKey).toList());
    await _load();
    await _restoreFavoriteFocus(item);
    if (mounted && action == 'sort_favorites') {
      showStatusMessage(context, AppLocalizations.of(context).alphabeticalSortCompleted);
    }
  }

  Future<void> _remove(SonarTubeItem item) async {
    await widget.favoritesService.toggleFavorite(item);
    if (!mounted) return;
    showStatusMessage(
      context,
      AppLocalizations.of(context).sonarTubeFavoriteRemoved(item.title),
    );
    await _load();
  }

  int _favoriteIndexFor(SonarTubeItem item) {
    final key = widget.favoritesService.itemKey(item);
    return _favorites.indexWhere(
      (favorite) => widget.favoritesService.itemKey(favorite) == key,
    );
  }

  Future<void> _restoreFavoriteFocus(SonarTubeItem item) async {
    if (!mounted || !useSharedAccessibleViewModel) return;
    final index = _favoriteIndexFor(item);
    if (index < 0) return;

    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    await _accessibleListController.focusAccessibleRow(
      'favorite_$index',
      mode: AccessibleFocusMode.routeReturnJump,
      animated: false,
    );
  }

  Future<SonarTubeItem> _prepareFavoriteChannelForOpen(
    SonarTubeItem channel,
  ) async {
    var prepared =
        await widget.favoritesService.updateFavoriteMetadata(channel) ?? channel;
    final hasHandle = prepared.handle?.trim().isNotEmpty ?? false;
    final hasSubscribers = prepared.subscribers?.trim().isNotEmpty ?? false;
    if (!hasHandle || !hasSubscribers || prepared.canonicalChannelId == null) {
      prepared = await widget.service.refreshChannelMetadata(prepared);
      await widget.favoritesService.updateFavoriteMetadata(prepared);
    }
    return prepared;
  }

  Future<void> _openFavoriteChannel(SonarTubeItem item) async {
    if (item.kind != SonarTubeItemKind.channel) return;
    try {
      final channel = await _prepareFavoriteChannelForOpen(item);
      if (!mounted) return;
      await Navigator.push<void>(
        context,
        MaterialPageRoute(
          settings: const RouteSettings(name: '/sonartube/channel'),
          builder: (_) => SonarTubeScreen(
            collection: channel,
            service: widget.service,
            favoritesService: widget.favoritesService,
          ),
        ),
      );
      if (!mounted) return;
      await _load();
      await _restoreFavoriteFocus(item);
    } catch (_) {
      if (!mounted) return;
      showStatusMessage(
        context,
        AppLocalizations.of(context).error(
          AppLocalizations.of(context).technicalErrorGeneric,
        ),
      );
    }
  }

  Future<void> _openFavoriteItem(SonarTubeItem item) async {
    if (_openingFavoriteItem) {
      await AppLogger.log(
        'SonarTube favorites: duplicate open ignored id=${item.id}',
      );
      return;
    }
    _openingFavoriteItem = true;
    if (mounted) setState(() {});
    try {
      if (item.kind == SonarTubeItemKind.channel) {
        await _openFavoriteChannel(item);
        return;
      }
      await widget.onOpenItem(item);
      if (!mounted) return;
      await _load();
      await _restoreFavoriteFocus(item);
    } finally {
      _openingFavoriteItem = false;
      if (mounted) setState(() {});
    }
  }

  Future<void> _openChannel(SonarTubeItem item) async {
    try {
      final channel = await widget.service.channelForVideo(item);
      if (!mounted) return;
      await Navigator.push<void>(
        context,
        MaterialPageRoute(
          settings: const RouteSettings(name: '/sonartube/channel'),
          builder: (_) => SonarTubeScreen(
            collection: channel,
            service: widget.service,
            favoritesService: widget.favoritesService,
          ),
        ),
      );
      if (!mounted) return;
      await _load();
      await _restoreFavoriteFocus(item);
    } catch (_) {
      if (!mounted) return;
      showStatusMessage(
        context,
        AppLocalizations.of(context).error(
          AppLocalizations.of(context).technicalErrorGeneric,
        ),
      );
    }
  }

  Future<void> _openComments(SonarTubeItem item) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/sonartube/comments'),
        builder: (_) => _SonarTubeCommentsScreen(
          item: item,
          service: widget.service,
        ),
      ),
    );
  }

  Future<void> _openTranscript(SonarTubeItem item) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/sonartube/transcript'),
        builder: (_) => _SonarTubeTranscriptScreen(
          item: item,
          service: widget.service,
        ),
      ),
    );
  }

  Future<void> _openDescription(SonarTubeItem item) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/sonartube/description'),
        builder: (_) => _SonarTubeDescriptionScreen(
          item: item,
          service: widget.service,
        ),
      ),
    );
  }

  Widget _buildSharedAccessibleFavorites(AppLocalizations l10n) {
    final rows = <AccessibleListRow>[
      if (!_loading) AccessibleListRow(id: 'latest_videos', title: l10n.favoriteVideosLatest,
        kind: 'button', flutterChild: OutlinedButton(onPressed: _openLatestVideos,
          child: Text(l10n.favoriteVideosLatest))),
    ];
    if (_loading) {
      rows.add(
        AccessibleListRow(
          id: 'loading',
          title: l10n.loading,
          kind: 'text',
          accessibilityButtonTrait: false,
        ),
      );
    } else if (_favorites.isEmpty) {
      rows.add(
        AccessibleListRow(
          id: 'empty',
          title: l10n.sonarTubeNoFavorites,
          kind: 'text',
          accessibilityButtonTrait: false,
        ),
      );
    } else {
      rows.addAll(
        _favorites.asMap().entries.map((entry) {
          final item = entry.value;
          final type = switch (item.kind) {
            SonarTubeItemKind.video => l10n.sonarTubeVideo,
            SonarTubeItemKind.channel => l10n.sonarTubeChannel,
            SonarTubeItemKind.playlist => l10n.sonarTubePlaylist,
          };
          final favoriteSubtitle = <String>[
            type,
            if (item.kind == SonarTubeItemKind.channel &&
                (item.handle?.isNotEmpty ?? false))
              item.handle!,
            if (item.kind == SonarTubeItemKind.channel &&
                (item.subscribers?.isNotEmpty ?? false))
              item.subscribers!,
          ].join(' · ');
          final removeLabel = item.kind == SonarTubeItemKind.channel
              ? l10n.sonarTubeRemoveChannelFavorite
              : l10n.sonarTubeRemoveFavorite;
          return AccessibleListRow(
            id: 'favorite_${entry.key}',
            title: item.title,
            subtitle: favoriteSubtitle,
            enabled: !_openingFavoriteItem,
            actions: [
              ...favoriteReorderActions(l10n,entry.key,_favorites.length),
              AccessibleCustomAction(id: 'remove', label: removeLabel),
              if (_canSaveMedia(l10n, item))
                const AccessibleCustomAction(
                  id: 'save_media',
                  label: sonarTubeSaveMediaLabel,
                ),
              if (_canCreateAiAudiodescription(l10n, item))
                AccessibleCustomAction(
                  id: 'create_ai_audiodescription',
                  label: l10n.audioDescriptionCreateAiTitle,
                ),
              if (item.kind == SonarTubeItemKind.video)
                AccessibleCustomAction(
                  id: 'go_channel',
                  label: l10n.sonarTubeGoToChannel,
                ),
              if (item.kind == SonarTubeItemKind.video)
                AccessibleCustomAction(
                  id: 'view_comments',
                  label: l10n.sonarTubeViewComments,
                ),
              if (item.kind == SonarTubeItemKind.video)
                AccessibleCustomAction(
                  id: 'transcribe_video',
                  label: l10n.sonarTubeTranscribeVideo,
                ),
              if (item.kind == SonarTubeItemKind.video)
                AccessibleCustomAction(
                  id: 'view_description',
                  label: l10n.sonarTubeViewDescription,
                ),
            ],
            visualActions: [
              ...favoriteReorderVisuals(l10n,entry.key,_favorites.length),
              AccessibleVisualAction(
                id: 'remove',
                label: removeLabel,
                icon: 'remove',
              ),
              if (_canSaveMedia(l10n, item))
                const AccessibleVisualAction(
                  id: 'save_media',
                  label: sonarTubeSaveMediaLabel,
                  icon: 'save',
                ),
              if (_canCreateAiAudiodescription(l10n, item))
                AccessibleVisualAction(
                  id: 'create_ai_audiodescription',
                  label: l10n.audioDescriptionCreateAiTitle,
                  icon: 'ai',
                ),
              if (item.kind == SonarTubeItemKind.video)
                AccessibleVisualAction(
                  id: 'go_channel',
                  label: l10n.sonarTubeGoToChannel,
                  icon: 'channel',
                ),
              if (item.kind == SonarTubeItemKind.video)
                AccessibleVisualAction(
                  id: 'view_comments',
                  label: l10n.sonarTubeViewComments,
                  icon: 'comments',
                ),
              if (item.kind == SonarTubeItemKind.video)
                AccessibleVisualAction(
                  id: 'transcribe_video',
                  label: l10n.sonarTubeTranscribeVideo,
                  icon: 'transcript',
                ),
              if (item.kind == SonarTubeItemKind.video)
                AccessibleVisualAction(
                  id: 'view_description',
                  label: l10n.sonarTubeViewDescription,
                  icon: 'description',
                ),
            ],
          );
        }),
      );
    }

    return UniversalAccessibleList(
      controller: _accessibleListController,
      sections: [AccessibleListSection(rows: rows)],
      onEvent: (event) async {
        if (event.type == 'activate' && event.id == 'latest_videos') { await _openLatestVideos(); return; }
        if (event.id?.startsWith('favorite_') != true) return;
        final index = int.tryParse(event.id!.substring(9));
        if (index == null || index < 0 || index >= _favorites.length) return;
        final item = _favorites[index];
        if (event.type == 'customAction' && const ['move_up','move_down','move_position','sort_favorites'].contains(event.action)) {
          await _reorderFavorite(item,event.action!);
        } else if (event.type == 'customAction' && event.action == 'remove') {
          await _remove(item);
        } else if (event.type == 'customAction' &&
            event.action == 'save_media') {
          await _saveMedia(item);
        } else if (event.type == 'customAction' &&
            event.action == 'create_ai_audiodescription') {
          await _createAiAudiodescription(item);
        } else if (event.type == 'customAction' &&
            event.action == 'go_channel') {
          await _openChannel(item);
        } else if (event.type == 'customAction' &&
            event.action == 'view_comments') {
          await _openComments(item);
        } else if (event.type == 'customAction' &&
            event.action == 'transcribe_video') {
          await _openTranscript(item);
        } else if (event.type == 'customAction' &&
            event.action == 'view_description') {
          await _openDescription(item);
        } else if (event.type == 'activate') {
          await _openFavoriteItem(item);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    widget.service.setLocaleName(l10n.localeName);
    return Scaffold(
      appBar: SonarpadAppBar(
        automaticallyImplyLeading: false,
        leading: SonarpadBackButton(
          key: const ValueKey('sonartube_favorites_back'),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(l10n.sonarTubeFavorites),
        actions: [
          if (!_loading && _favorites.isNotEmpty)
            ClearFavoritesButton(onClear: () async {
              await widget.favoritesService.clearFavorites();
              if (mounted) await _load();
            }),
        ],
      ),
      body: SafeArea(
        child: Column(children: [
          if (!useSharedAccessibleViewModel && !_loading)
            OutlinedButton(onPressed: _openLatestVideos, child: Text(l10n.favoriteVideosLatest)),
          Expanded(child: useSharedAccessibleViewModel
            ? _buildSharedAccessibleFavorites(l10n)
            : _loading
                ? Center(
                    child: CircularProgressIndicator(
                      semanticsLabel: l10n.loading,
                    ),
                  )
                : _favorites.isEmpty
                    ? Center(
                        child: Text(
                          l10n.sonarTubeNoFavorites,
                          textAlign: TextAlign.center,
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: _favorites.length,
                        itemBuilder: (context, index) {
                          final item = _favorites[index];
                          final type = switch (item.kind) {
                            SonarTubeItemKind.video => l10n.sonarTubeVideo,
                            SonarTubeItemKind.channel => l10n.sonarTubeChannel,
                            SonarTubeItemKind.playlist => l10n.sonarTubePlaylist,
                          };
                          final favoriteSubtitle = <String>[
                            type,
                            if (item.kind == SonarTubeItemKind.channel &&
                                (item.handle?.isNotEmpty ?? false))
                              item.handle!,
                            if (item.kind == SonarTubeItemKind.channel &&
                                (item.subscribers?.isNotEmpty ?? false))
                              item.subscribers!,
                          ].join(' · ');
                          final removeLabel =
                              item.kind == SonarTubeItemKind.channel
                                  ? l10n.sonarTubeRemoveChannelFavorite
                                  : l10n.sonarTubeRemoveFavorite;
                          return Semantics(
                            customSemanticsActions: {
                              for (final a in favoriteReorderActions(l10n,index,_favorites.length))
                                CustomSemanticsAction(label:a.label):()=>_reorderFavorite(item,a.id),
                              CustomSemanticsAction(label: removeLabel):
                                  () => _remove(item),
                              if (_canSaveMedia(l10n, item))
                                const CustomSemanticsAction(
                                  label: sonarTubeSaveMediaLabel,
                                ): () => _saveMedia(item),
                              if (_canCreateAiAudiodescription(l10n, item))
                                CustomSemanticsAction(
                                  label: l10n.audioDescriptionCreateAiTitle,
                                ): () => _createAiAudiodescription(item),
                              if (item.kind == SonarTubeItemKind.video)
                                CustomSemanticsAction(
                                  label: l10n.sonarTubeGoToChannel,
                                ): () => _openChannel(item),
                              if (item.kind == SonarTubeItemKind.video)
                                CustomSemanticsAction(
                                  label: l10n.sonarTubeViewComments,
                                ): () => _openComments(item),
                              if (item.kind == SonarTubeItemKind.video)
                                CustomSemanticsAction(
                                  label: l10n.sonarTubeTranscribeVideo,
                                ): () => _openTranscript(item),
                              if (item.kind == SonarTubeItemKind.video)
                                CustomSemanticsAction(
                                  label: l10n.sonarTubeViewDescription,
                                ): () => _openDescription(item),
                            },
                            child: Card(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  favoriteReorderButtons(l10n,index,_favorites.length,(a)=>_reorderFavorite(item,a)),
                                  ListTile(
                                    key: ValueKey(
                                      'sonartube_favorite_item_${item.kind.name}_${item.id}',
                                    ),
                                    leading: item.thumbnailUrl == null
                                        ? Icon(
                                            item.kind == SonarTubeItemKind.video
                                                ? Icons.play_circle_outline
                                                : item.kind ==
                                                        SonarTubeItemKind.channel
                                                    ? Icons.account_circle
                                                    : Icons.playlist_play,
                                          )
                                        : ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(6),
                                            child: Image.network(
                                              item.thumbnailUrl!,
                                              width: 88,
                                              height: 56,
                                              fit: BoxFit.cover,
                                              excludeFromSemantics: true,
                                              errorBuilder: (_, _, _) =>
                                                  const SizedBox(
                                                width: 88,
                                                child:
                                                    Icon(Icons.video_library),
                                              ),
                                            ),
                                          ),
                                    title: Text(item.title),
                                    subtitle: Text(favoriteSubtitle),
                                    trailing: ExcludeSemantics(
                                      child: IconButton(
                                        key: ValueKey(
                                          'sonartube_remove_favorite_${item.kind.name}_${item.id}',
                                        ),
                                        tooltip: removeLabel,
                                        onPressed: () => _remove(item),
                                        icon: const Icon(Icons.favorite),
                                      ),
                                    ),
                                    enabled: !_openingFavoriteItem,
                                    onTap: _openingFavoriteItem
                                        ? null
                                        : () => _openFavoriteItem(item),
                                  ),
                                  if (item.kind == SonarTubeItemKind.video)
                                    Align(
                                      alignment:
                                          AlignmentDirectional.centerEnd,
                                      child: ExcludeSemantics(
                                        child: Wrap(
                                          spacing: 2,
                                          children: [
                                            if (_canSaveMedia(l10n, item))
                                              IconButton(
                                                tooltip: sonarTubeSaveMediaLabel,
                                                onPressed: () =>
                                                    _saveMedia(item),
                                                icon: const Icon(Icons.save_alt),
                                              ),
                                            if (_canCreateAiAudiodescription(l10n, item))
                                              IconButton(
                                                tooltip: l10n.audioDescriptionCreateAiTitle,
                                                onPressed: () =>
                                                    _createAiAudiodescription(item),
                                                icon: const Icon(Icons.auto_awesome),
                                              ),
                                            IconButton(
                                              tooltip:
                                                  l10n.sonarTubeGoToChannel,
                                              onPressed: () =>
                                                  _openChannel(item),
                                              icon: const Icon(
                                                Icons.account_circle_outlined,
                                              ),
                                            ),
                                            IconButton(
                                              tooltip:
                                                  l10n.sonarTubeViewComments,
                                              onPressed: () =>
                                                  _openComments(item),
                                              icon: const Icon(
                                                Icons.comment_outlined,
                                              ),
                                            ),
                                            IconButton(
                                              tooltip: l10n
                                                  .sonarTubeTranscribeVideo,
                                              onPressed: () =>
                                                  _openTranscript(item),
                                              icon: const Icon(Icons.subject),
                                            ),
                                            IconButton(
                                              tooltip: l10n
                                                  .sonarTubeViewDescription,
                                              onPressed: () =>
                                                  _openDescription(item),
                                              icon: const Icon(
                                                Icons.description_outlined,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ]),
      ),
    );
  }
}
