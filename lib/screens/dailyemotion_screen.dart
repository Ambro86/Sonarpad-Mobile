import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../l10n/app_localizations.dart';
import '../media_build.dart';
import '../l10n/localized_dynamic_labels.dart';
import '../models/media_playback_speed.dart';
import '../models/podcast.dart';
import '../services/app_settings_service.dart';
import '../services/recording_feature_access.dart';
import '../services/dailyemotion.dart';
import '../services/dailyemotion_library.dart';
import '../utils/app_logger.dart';
import '../utils/status_message.dart';
import '../widgets/universal_accessible_view.dart';
import 'podcast_episode_player_screen.dart';

class DailyEmotionScreen extends StatefulWidget {
  const DailyEmotionScreen({
    super.key,
    this.query,
    this.collection,
    this.channelsOnly = false,
    this.channel,
  });
  final bool channelsOnly;
  final DailyChannel? channel;
  final String? query;
  final DailyCollection? collection;
  @override
  State<DailyEmotionScreen> createState() => _DailyEmotionState();
}

class _DailyEmotionState extends State<DailyEmotionScreen> {
  final library = DailyEmotionLibrary();
  List<DailyVideo> videos = [];
  Set<String> favorites = {};
  Set<String> favoriteChannels = {};
  bool get channelFavoritesPage =>
      widget.collection == DailyCollection.favoriteChannels;
  bool channelFavoritesLoaded = false;
  String query = '';
  bool channelsOnly = false;
  List<DailyChannel> channels = [];
  int page = 0;
  bool more = false, loading = false, failed = false;
  String? opening;
  bool get home =>
      widget.query == null &&
      widget.collection == null &&
      widget.channel == null;

  @override
  void initState() {
    super.initState();
    if (home) {
      _checkAccess();
    } else {
      load();
    }
  }

  bool _unlocked = false;

  Future<void> _checkAccess() async {
    final unlocked = mediaEnabled
        ? await RecordingFeatureAccess.isUnlocked()
        : videoStreamingEnabled;
    if (!mounted) return;
    if (!unlocked) {
      Navigator.of(context).maybePop();
      return;
    }
    setState(() => _unlocked = true);
  }

  Future<void> load() async {
    if (loading) return;
    setState(() {
      loading = true;
      failed = false;
    });
    try {
      final saved = await library.load(DailyCollection.favorites);
      final savedChannels = await library.loadChannels();
      if (!mounted) return;
      setState(() {
        favoriteChannels = savedChannels.map((c) => c.id).toSet();
        channelFavoritesLoaded = true;
      });
      final collection = widget.collection;
      final items = collection == DailyCollection.favorites
          ? saved
          : collection == DailyCollection.recent
          ? await library.load(DailyCollection.recent)
          : null;
      final channelResults = widget.channelsOnly
          ? await searchChannels(widget.query!, page + 1)
          : null;
      final result =
          !channelFavoritesPage && items == null && channelResults == null
          ? await searchVideos(
              widget.query ?? '',
              page + 1,
              channelId: widget.channel?.id,
            )
          : null;
      if (!mounted) return;
      setState(() {
        favorites = saved.map((v) => v.id).toSet();
        if (channelFavoritesPage) {
          channels = savedChannels;
        } else if (items != null) {
          videos = items;
        } else if (channelResults != null) {
          final seen = channels.map((c) => c.id).toSet();
          channels = [
            ...channels,
            ...channelResults.channels.where((c) => seen.add(c.id)),
          ];
          page++;
          more = channelResults.more;
        } else {
          final seen = videos.map((v) => v.id).toSet();
          videos = [...videos, ...result!.videos.where((v) => seen.add(v.id))];
          page++;
          more = result.more;
        }
      });
    } catch (e) {
      await AppLogger.log(
        '[DailyEmotion] list page=${page + 1} error=${e.runtimeType}',
      );
      if (mounted) setState(() => failed = true);
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  Future<void> push(DailyEmotionScreen screen) =>
      Navigator.push<void>(context, MaterialPageRoute(builder: (_) => screen));

  Future<void> search(String value) async {
    if (value.trim().isEmpty) return;
    FocusScope.of(context).unfocus();
    await push(
      DailyEmotionScreen(query: value.trim(), channelsOnly: channelsOnly),
    );
  }

  Future<void> openUrl() async {
    final l = AppLocalizations.of(context);
    var value = '';
    final input = await showDialog<String>(
      barrierDismissible: false,
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.sonarTubeOpenUrl),
        content: TextField(
          autofocus: true,
          decoration: InputDecoration(labelText: l.sonarTubeOpenUrl),
          onChanged: (v) => value = v,
          onSubmitted: (v) => Navigator.pop(ctx, v),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, value),
            child: Text(l.ok),
          ),
        ],
      ),
    );
    if (input == null || !mounted) return;
    try {
      final id = videoId(Uri.parse(input.trim()));
      final video = await lookupVideo(id);
      if (mounted) await play(video, [video]);
    } catch (e) {
      if (mounted) showStatusMessage(context, l.technicalErrorGeneric);
    }
  }

  Future<void> play(DailyVideo first, List<DailyVideo> queue) async {
    if (opening != null) return;
    final l = AppLocalizations.of(context);
    setState(() => opening = first.id);
    final language = Localizations.localeOf(context).toLanguageTag();
    var index = queue.indexWhere((v) => v.id == first.id);
    Future<PodcastEpisode> resolve(
      DailyVideo v, {
      bool separateTracks = false,
    }) async {
      final streams = await resolveStreams(
        v.url,
        separateTracks: separateTracks,
        language: language,
      );
      return PodcastEpisode(
        id: 'dailyemotion:${v.id}',
        title: v.title,
        description: v.channel,
        audioUrl: streams.audio.toString(),
        videoUrl: streams.video.toString(),
      );
    }

    try {
      final episode = await resolve(first);
      final settings = AppSettingsService();
      final autoplay = await settings.isSonarTubeAutoplayEnabled();
      final actions = await settings.loadSonarTubePlayerActions();
      if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
      if (home) await refreshFavorites();
      await library.remember(first);
      if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
      await Navigator.push<void>(
        context,
        MaterialPageRoute(
          settings: const RouteSettings(name: '/dailyemotion/player'),
          builder: (_) => PodcastEpisodePlayerScreen(
            episode: episode,
            speedCategory: MediaPlaybackSpeedCategory.sonartube,
            isVideoSupported: true,
            startWithVideoThenRestorePreference: true,
            refreshEpisode: () => resolve(queue[index], separateTracks: true),
            autoNavigateNext: autoplay,
            extraActions: [
              if (actions.contains(
                AppSettingsService.sonarTubePlayerActionFavorite,
              ))
                PodcastPlayerExtraAction(
                  id: 'favorite',
                  label: () => favorites.contains(queue[index].id)
                      ? l.sonarTubeRemoveFavorite
                      : l.sonarTubeAddFavorite,
                  icon: Icons.favorite_border,
                  onPressed: () => act('favorite', queue[index]),
                ),
              if (actions.contains(
                AppSettingsService.sonarTubePlayerActionShare,
              ))
                PodcastPlayerExtraAction(
                  id: 'share_video',
                  label: () => l.sonarTubeShareVideo,
                  icon: Icons.share,
                  pauseBeforeOpen: true,
                  onPressed: () => act('share', queue[index]),
                ),
            ],
            previousEpisodeLabel: l.sonarTubePreviousTrack,
            nextEpisodeLabel: l.sonarTubeNextTrack,
            showPreviousEpisodeAction: actions.contains(
              AppSettingsService.sonarTubePlayerActionPrevious,
            ),
            showNextEpisodeAction: actions.contains(
              AppSettingsService.sonarTubePlayerActionNext,
            ),
            hasPreviousEpisode: () => index > 0,
            hasNextEpisode: () => index + 1 < queue.length,
            navigateEpisode: (direction) async {
              final next = index + direction;
              if (next < 0 || next >= queue.length) return null;
              late final PodcastEpisode episode;
              try {
                episode = await resolve(queue[next]);
              } on DailyVideoUnavailable catch (e) {
                if (mounted) {
                  showStatusMessage(
                    context,
                    e.message.isEmpty ? l.contentUnavailable : e.message,
                  );
                }
                return null;
              }
              await library.remember(queue[next]);
              index = next;
              return episode;
            },
          ),
        ),
      );
      if (mounted && widget.collection == DailyCollection.recent) await load();
    } on DailyVideoUnavailable catch (e) {
      await AppLogger.log(
        '[DailyEmotion] play id=${first.id} unavailable=${e.code}',
      );
      if (mounted) {
        showStatusMessage(
          context,
          e.message.isEmpty ? l.contentUnavailable : e.message,
        );
      }
    } catch (e) {
      await AppLogger.log(
        '[DailyEmotion] play id=${first.id} error=${e.runtimeType}',
      );
      if (mounted) showStatusMessage(context, l.technicalErrorGeneric);
    } finally {
      if (mounted) setState(() => opening = null);
    }
  }

  Future<void> refreshFavorites() async {
    final saved = await library.load(DailyCollection.favorites);
    if (!mounted) return;
    setState(() {
      favorites = saved.map((v) => v.id).toSet();
      if (widget.collection == DailyCollection.favorites) videos = saved;
    });
  }

  Future<void> refreshChannels() async {
    final saved = await library.loadChannels();
    if (!mounted) return;
    setState(() {
      favoriteChannels = saved.map((c) => c.id).toSet();
      if (channelFavoritesPage) channels = saved;
    });
  }

  Future<void> channelAction(String action, DailyChannel channel) async {
    final l = AppLocalizations.of(context);
    try {
      if (action == 'up' || action == 'down') {
        await library.moveChannel(channel.id, action == 'up' ? -1 : 1);
        await refreshChannels();
        return;
      }
      final add = !favoriteChannels.contains(channel.id);
      await library.favoriteChannel(channel, add);
      await refreshChannels();
      if (mounted) {
        showStatusMessage(
          context,
          add
              ? l.sonarTubeFavoriteAdded(channel.title)
              : l.sonarTubeFavoriteRemoved(channel.title),
        );
      }
    } catch (_) {
      if (mounted) showStatusMessage(context, l.technicalErrorGeneric);
    }
  }

  Future<void> act(String action, DailyVideo video) async {
    final l = AppLocalizations.of(context);
    try {
      if (action == 'channel' && video.channelId != null) {
        await push(
          DailyEmotionScreen(
            channel: (id: video.channelId!, title: video.channel),
          ),
        );
        if (mounted) await refreshFavorites();
        return;
      }
      if (action == 'share') {
        final box = context.findRenderObject() as RenderBox?;
        await SharePlus.instance.share(
          ShareParams(
            text: video.url.toString(),
            subject: video.title,
            sharePositionOrigin: box == null
                ? null
                : box.localToGlobal(Offset.zero) & box.size,
          ),
        );
        return;
      }
      if (action == 'up' || action == 'down') {
        await library.move(video.id, action == 'up' ? -1 : 1);
        await load();
        return;
      }
      final add = !favorites.contains(video.id);
      await library.favorite(video, add);
      await refreshFavorites();
      if (!mounted) return;
      showStatusMessage(
        context,
        add
            ? l.sonarTubeFavoriteAdded(video.title)
            : l.sonarTubeFavoriteRemoved(video.title),
      );
    } catch (e) {
      if (mounted) showStatusMessage(context, l.technicalErrorGeneric);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (home && !_unlocked) return const SizedBox.shrink();
    final l = AppLocalizations.of(context);
    final title = home
        ? 'DailyEmotion'
        : widget.collection == DailyCollection.favorites
        ? l.sonarTubeFavorites
        : widget.collection == DailyCollection.recent
        ? l.sonarTubeRecentVideos
        : channelFavoritesPage
        ? l.sonarTubeChannelFavorites
        : widget.channel?.title ?? l.searchResults;
    AccessibleListRow button(
      String id,
      String text,
      VoidCallback f, {
      IconData? icon,
    }) => AccessibleListRow(
      id: id,
      title: text,
      kind: 'button',
      onActivate: f,
      flutterChild: icon == null
          ? null
          : OutlinedButton.icon(
              onPressed: f,
              icon: Icon(icon),
              label: Text(text),
            ),
    );
    final rows = <AccessibleListRow>[];
    if (home) {
      rows.addAll([
        button(
          'favorites',
          l.sonarTubeFavorites,
          () => push(
            const DailyEmotionScreen(collection: DailyCollection.favorites),
          ),
          icon: Icons.favorite,
        ),
        button(
          'favorite_channels',
          l.sonarTubeChannelFavorites,
          () => push(
            const DailyEmotionScreen(
              collection: DailyCollection.favoriteChannels,
            ),
          ),
          icon: Icons.favorite,
        ),
        button(
          'recent',
          l.sonarTubeRecentVideos,
          () => push(
            const DailyEmotionScreen(collection: DailyCollection.recent),
          ),
          icon: Icons.history,
        ),
        button('url', l.sonarTubeOpenUrl, openUrl, icon: Icons.link),
        AccessibleListRow(
          id: 'query',
          title: l.radioScheduleLabeledValue(l.search, 'DailyEmotion'),
          kind: 'textField',
          value: query,
          textInputAction: 'search',
          clearAsSearch: true,
          onValueChanged: (v) => query = v?.toString() ?? '',
          onSubmitted: search,
        ),
        AccessibleListRow(
          id: 'type',
          title: l.sonarTubeSearchType,
          kind: 'slider',
          sliderMin: 0,
          sliderMax: 1,
          sliderStep: 1,
          sliderValue: channelsOnly ? 1 : 0,
          valueLabel: channelsOnly
              ? l.sonarTubeSearchChannels
              : l.sonarTubeSearchVideos,
          sliderIncreasedValueLabel: l.sonarTubeSearchChannels,
          sliderDecreasedValueLabel: l.sonarTubeSearchVideos,
          options: [
            AccessibleOption(value: 0, label: l.sonarTubeSearchVideos),
            AccessibleOption(value: 1, label: l.sonarTubeSearchChannels),
          ],
          onValueChanged: (v) {
            if (v is num) setState(() => channelsOnly = v.round() == 1);
          },
        ),
        button('search', l.search, () => search(query)),
      ]);
    } else {
      String favoriteLabel(DailyChannel c) => favoriteChannels.contains(c.id)
          ? l.sonarTubeRemoveChannelFavorite
          : l.sonarTubeAddChannelFavorite;
      final current = widget.channel;
      if (current != null && channelFavoritesLoaded) {
        rows.add(
          button(
            'channel_favorite',
            favoriteLabel(current),
            () => channelAction('favorite', current),
          ),
        );
      }
      for (final (index, c) in channels.indexed) {
        final actions = [
          AccessibleVisualAction(
            id: 'favorite',
            label: favoriteLabel(c),
            icon: favoriteChannels.contains(c.id)
                ? 'favorite_filled'
                : 'favorite',
          ),
          if (channelFavoritesPage && index > 0)
            AccessibleVisualAction(id: 'up', label: l.moveUp, icon: 'move_up'),
          if (channelFavoritesPage && index + 1 < channels.length)
            AccessibleVisualAction(
              id: 'down',
              label: l.moveDown,
              icon: 'move_down',
            ),
        ];
        rows.add(
          AccessibleListRow(
            id: 'channel_${c.id}',
            title: c.title,
            subtitle: l.sonarTubeChannel,
            onActivate: () async {
              await push(DailyEmotionScreen(channel: c));
              if (mounted) await refreshChannels();
            },
            visualActions: actions,
            actions: [
              for (final a in actions)
                AccessibleCustomAction(id: a.id, label: a.label),
            ],
            onCustomAction: (action) => channelAction(action, c),
          ),
        );
      }
      for (final (index, v) in videos.indexed) {
        final fav = favorites.contains(v.id);
        final actions = <AccessibleVisualAction>[
          AccessibleVisualAction(
            id: 'favorite',
            label: fav ? l.sonarTubeRemoveFavorite : l.sonarTubeAddFavorite,
            icon: fav ? 'favorite_filled' : 'favorite',
          ),
          AccessibleVisualAction(
            id: 'share',
            label: l.sonarTubeShareVideo,
            icon: 'share',
          ),
          if (v.channelId != null)
            AccessibleVisualAction(
              id: 'channel',
              label: l.sonarTubeGoToChannel,
              icon: 'channel',
            ),
          if (widget.collection == DailyCollection.favorites && index > 0)
            AccessibleVisualAction(id: 'up', label: l.moveUp, icon: 'move_up'),
          if (widget.collection == DailyCollection.favorites &&
              index + 1 < videos.length)
            AccessibleVisualAction(
              id: 'down',
              label: l.moveDown,
              icon: 'move_down',
            ),
        ];
        final duration = l.sourceDurationValue(
          l.formatPlaybackSpokenDuration(Duration(seconds: v.seconds)),
        );
        rows.add(
          AccessibleListRow(
            id: 'video_${v.id}',
            title: v.title,
            subtitle: opening == v.id
                ? l.sonarTubeResolving
                : [
                    if (v.channel.isNotEmpty) v.channel,
                    if (v.seconds > 0) duration,
                  ].join(', '),
            enabled: opening == null,
            onActivate: () => play(v, List.of(videos)),
            visualActions: actions,
            actions: [
              for (final a in actions)
                AccessibleCustomAction(id: a.id, label: a.label),
            ],
            onCustomAction: (action) => act(action, v),
          ),
        );
      }
      if (loading) {
        rows.add(
          AccessibleListRow(id: 'loading', title: l.loading, kind: 'text'),
        );
      } else if (failed) {
        rows.add(
          AccessibleListRow(
            id: 'error',
            title: l.technicalErrorGeneric,
            kind: 'text',
          ),
        );
        rows.add(button('retry', l.retry, load));
      } else if (videos.isEmpty && channels.isEmpty) {
        rows.add(
          AccessibleListRow(
            id: 'empty',
            kind: 'text',
            title: channelFavoritesPage
                ? l.sonarTubeNoChannelFavorites
                : widget.collection == DailyCollection.favorites
                ? l.sonarTubeNoFavorites
                : widget.collection == DailyCollection.recent
                ? l.sonarTubeNoRecentVideos
                : l.sonarTubeNoResults,
          ),
        );
      } else if (more) {
        rows.add(button('more', l.sonarTubeLoadMore, load));
      }
    }
    return Scaffold(
      appBar: SonarpadAppBar(title: Text(title)),
      body: SafeArea(
        child: UniversalAccessibleList(
          sections: [AccessibleListSection(rows: rows)],
        ),
      ),
    );
  }
}
