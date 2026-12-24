// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get libraReadingTest => '测试 Libra TTS 朗读';

  @override
  String get libraReadingTestInfo =>
      'Nina 会用意大利语朗读同一则简短新闻两遍。你可以随时停止测试。耗时将保存到诊断日志中。';

  @override
  String get libraExportEngine => 'Libra TTS。高质量语音完全在设备上生成，可能需要一些时间。';

  @override
  String get libraTtsName => 'Libra TTS';

  @override
  String get libraCpuChoose => '朗读时使用多少个线程？';

  @override
  String libraCpuResult(int threads, String seconds) {
    return '$threads 个线程，平均用时 $seconds 秒';
  }

  @override
  String libraCpuApplied(int threads) {
    return 'Libra TTS 现在将使用 $threads 个线程。';
  }

  @override
  String get libraCpuTest => '测试 Libra TTS 在不同线程数下的速度';

  @override
  String get libraCpuTestDone => '测试完成。耗时已记录在日志中，可通过发送诊断信息分享。';

  @override
  String get libraRemoveModel => '从设备中移除 Libra TTS 模型';

  @override
  String get libraRemoveConfirmation =>
      '要删除 Libra TTS 模型吗？下次使用 Libra 语音时可以重新下载。';

  @override
  String get libraModelRemoved => '已从设备中删除 Libra TTS 模型。';

  @override
  String get libraModelBusy => 'Libra TTS 模型正在使用中。请在操作完成后重试。';

  @override
  String get libraDownloadPrompt =>
      '要下载 Libra TTS 语音以离线朗读吗？下载大小为 778 MB，安装需要 3 GB 可用空间。';

  @override
  String get cinemaTrailerRegion => '此预告片在你所在的国家或地区不可用。';

  @override
  String get cinemaNoPlayableFormat => 'YouTube 没有为此预告片提供可播放的格式。';

  @override
  String get convertMediaVideoQuality => '视频质量';

  @override
  String get convertMediaOriginalQuality => '原始质量';

  @override
  String sonarTubeScheduledVideoUnavailable(String schedule) {
    return '$schedule。此视频暂时无法播放。';
  }

  @override
  String get filterByLetter => '按首字母筛选';

  @override
  String get sonarpadAudiodescriptionsSearchLabel => '搜索 Sonarpad 音频描述';

  @override
  String get goToPreviousFile => '转到上一个文件';

  @override
  String get goToNextFile => '转到下一个文件';

  @override
  String get playEntireFolder => '播放整个文件夹';

  @override
  String get resumeFolderPlayback => '继续播放文件夹';

  @override
  String get documentsSortByDateAdded => '按添加日期排序';

  @override
  String get documentsSortedByDateAdded => '文档已按添加日期从新到旧排序。';

  @override
  String get hideVideoControls => '隐藏视频控件';

  @override
  String get showVideoControls => '显示视频控件';

  @override
  String get audioDescriptionDialogueOverlap => '允许在对话和解说期间播放音频描述';

  @override
  String get placesPhoneQuery => '输入电话号码';

  @override
  String get placesPhoneInvalid => '请输入包含区号或国家代码的有效电话号码。';

  @override
  String get routeDeparture => '出发';

  @override
  String get routeLeaveNow => '立即出发';

  @override
  String get routeLeaveAt => '出发时间';

  @override
  String get routeDepartureTimeZone => '出发地时区';

  @override
  String get placesPeopleSearch => '查找人员';

  @override
  String get placesPhoneSearch => '查找电话号码';

  @override
  String get cloudSyncConfirmDeletions => '确认删除';

  @override
  String get cloudSyncDeleteOutgoing => '要从云端和其他设备删除这些项目吗？如果您没有要求删除，请选择“否”。';

  @override
  String get cloudSyncDeleteIncoming => '要按照云端数据从此设备删除这些项目吗？如果您没有要求删除，请选择“否”。';

  @override
  String get cloudSyncDeletionPending => '已阻止意外删除。只有明确执行删除操作后，才会同步删除。';

  @override
  String get cloudSyncFavoriteArticles => '收藏文章';

  @override
  String get routeTransit => '公共交通';

  @override
  String get placesCategory => '类别';

  @override
  String get placesAddress => '地址';

  @override
  String get placesPhone => '电话';

  @override
  String get placesWebsite => '网站';

  @override
  String get placesRating => '评分：%stars% / 5 星';

  @override
  String get placesReviews => '（%count% 条评论）';

  @override
  String get placesUnavailable => '暂无信息';

  @override
  String get placesStatus => '营业状态';

  @override
  String get placesHours => '营业时间';

  @override
  String get placesHoursMissing => '暂无营业时间';

  @override
  String get placesToday => '今天';

  @override
  String get placesTomorrow => '明天';

  @override
  String get placesRange => '%start% 至 %end%';

  @override
  String get placesNextDay => '（次日）';

  @override
  String get placesQuery => '输入地点或商家';

  @override
  String get placesLocation => '城市 / 地址（可选）';

  @override
  String get appTitle => 'Sonarpad';

  @override
  String get appLanguage => '应用语言';

  @override
  String get settingsTheme => '应用主题';

  @override
  String get settingsThemeSystem => '跟随系统';

  @override
  String get settingsThemeLight => '浅色';

  @override
  String get settingsThemeDark => '深色';

  @override
  String get settingsWeatherTemperatureUnit => '天气温度单位';

  @override
  String get weatherTemperatureCelsius => '摄氏度（°C）';

  @override
  String get weatherTemperatureFahrenheit => '华氏度（°F）';

  @override
  String get homeSemanticsLabel => 'Sonarpad，主屏幕';

  @override
  String get settings => '设置';

  @override
  String get settingsHint => '打开设置';

  @override
  String get info => '关于';

  @override
  String get infoHint => '打开应用信息';

  @override
  String get categoryReading => '阅读与文档';

  @override
  String get categoryMedia => '媒体与娱乐';

  @override
  String get sonarTubeTitle => 'SonarTube';

  @override
  String get sonarTubeSearchLabel => '搜索视频、频道或播放列表';

  @override
  String get sonarTubeSearchType => '搜索类型';

  @override
  String get sonarTubeSearchAll => '全部';

  @override
  String get sonarTubeSearchPlaylists => '播放列表';

  @override
  String get sonarTubeSearchChannels => '频道';

  @override
  String get calendarReminderHasTime => '设置时间';

  @override
  String get sonarTubeSearchPrompt => '输入搜索内容以查找视频、频道和播放列表。';

  @override
  String get sonarTubeNoResults => '未找到视频。';

  @override
  String get sonarTubeLoadMore => '加载更多结果';

  @override
  String get sonarTubeVideo => '视频';

  @override
  String get sonarTubeChannel => '频道';

  @override
  String get sonarTubePlaylist => '播放列表';

  @override
  String get sonarTubeLive => '直播';

  @override
  String get sonarTubeResolving => '正在准备视频…';

  @override
  String get sonarTubeFavorites => '收藏';

  @override
  String get sonarTubeSortVideos => '视频排序';

  @override
  String get sonarTubeSortNewest => '最新';

  @override
  String get sonarTubeSortOldest => '最早';

  @override
  String get sonarTubeSortPopular => '热门';

  @override
  String get sonarTubeVideoFavorites => '收藏的视频';

  @override
  String get sonarTubeChannelFavorites => '收藏的频道';

  @override
  String get sonarTubeNoVideoFavorites => '没有收藏的视频或播放列表。';

  @override
  String get sonarTubeNoChannelFavorites => '没有收藏的频道。';

  @override
  String get sonarTubeAddChannelFavorite => '将频道添加到收藏';

  @override
  String get sonarTubeRemoveChannelFavorite => '从收藏中移除频道';

  @override
  String get sonarTubeRecentVideos => '最近的视频';

  @override
  String get sonarTubeDeleteRecentVideo => '删除视频';

  @override
  String get sonarTubeNoRecentVideos => '暂无最近观看的视频。';

  @override
  String get sonarTubeConfirmClearHistory => '确定要清空最近观看的视频记录吗？';

  @override
  String get sonarTubeNoFavorites => '没有收藏的视频、频道或播放列表。';

  @override
  String get sonarTubeAddFavorite => '添加到收藏';

  @override
  String get sonarTubeShareVideo => '分享视频';

  @override
  String get sonarTubePreviousTrack => '转到上一个视频';

  @override
  String get sonarTubeNextTrack => '转到下一个视频';

  @override
  String get sonarTubeShareChannel => '分享频道';

  @override
  String get sonarTubeSharePlaylist => '分享播放列表';

  @override
  String get sonarTubeRemoveFavorite => '从收藏中移除';

  @override
  String sonarTubeFavoriteAdded(String name) {
    return '已将 $name 添加到收藏。';
  }

  @override
  String sonarTubeFavoriteRemoved(String name) {
    return '已将 $name 从收藏中移除。';
  }

  @override
  String get categoryUtilities => '搜索与工具';

  @override
  String get voiceDictionaryTitle => '语音词典';

  @override
  String get voiceDictionaryAdd => '向词典添加条目';

  @override
  String get voiceDictionaryOriginalWord => '原词';

  @override
  String get voiceDictionaryReplacementWord => '替换词';

  @override
  String get voiceDictionaryMatchCase => '区分大小写';

  @override
  String get voiceDictionaryIgnoreCase => '忽略大小写';

  @override
  String get voiceDictionaryEntries => '词典条目';

  @override
  String get voiceDictionaryEmpty => '词典中没有条目。';

  @override
  String get voiceDictionaryRemove => '移除所选条目';

  @override
  String get voiceDictionaryOriginalRequired => '请输入原词。';

  @override
  String get convertMediaTitle => '转换媒体';

  @override
  String get convertMediaInput => '要转换的文件';

  @override
  String get convertMediaOutput => '保存文件夹';

  @override
  String get convertMediaImage => '图像';

  @override
  String get convertMediaBrowse => '浏览...';

  @override
  String get convertMediaFormat => '格式';

  @override
  String get convertMediaBitrate => '比特率（kbps）';

  @override
  String get convertMediaOggQuality => '质量（q）';

  @override
  String get convertMediaFlacCompression => '压缩级别';

  @override
  String get convertMediaWavBitDepth => 'WAV 位深度';

  @override
  String get convertMediaReady => '就绪。';

  @override
  String get convertMediaRunning => '正在转换...';

  @override
  String get convertMediaDone => '转换完成。';

  @override
  String get convertMediaButton => '转换媒体';

  @override
  String get convertMediaNoInput => '请选择要转换的文件。';

  @override
  String get convertMediaNoOutput => '请选择保存文件夹。';

  @override
  String get convertMediaOutputNotWritable =>
      '无法直接访问所选文件夹。文件将保存在 Sonarpad 的内部文件夹中；转换完成后，你可以分享文件，或将其保存到“文件”应用中。';

  @override
  String get convertMediaNoImage => '请选择用于视频的图像。';

  @override
  String get convertMediaSamePath => '转换后的文件必须与源文件不同。';

  @override
  String get convertMediaInvalidBitrate => '比特率无效。请输入 64 到 320 kbps 之间的值。';

  @override
  String convertMediaFailed(Object error) {
    return '转换失败：$error';
  }

  @override
  String get donations => '捐赠';

  @override
  String get donationsHint => '支持 Sonarpad 的开发';

  @override
  String get loading => '正在加载';

  @override
  String get ttsVoiceLanguage => 'TTS 语音语言';

  @override
  String get ttsVoice => 'TTS 语音';

  @override
  String get saveSettings => '保存设置';

  @override
  String get settingsSaved => '设置已保存。';

  @override
  String get settingsSavedTitle => '设置已保存';

  @override
  String get sonarpadCodeValidTitle => '代码有效';

  @override
  String get sonarpadCodeValidMessage => 'Sonarpad 代码正确。设置已保存。';

  @override
  String get sonarpadCodeInvalidTitle => '代码无效';

  @override
  String get sonarpadCodeInvalidMessage => 'Sonarpad 代码无效。请确认复制时没有多余的空格。';

  @override
  String get streamingEditionChanges => '扩展了对音视频流媒体播放的支持。';

  @override
  String get audioCatalogChanges =>
      '在线播放 LibriVox 有声书和 Internet Archive 音频，使用 Shazam 识别电台播放的歌曲。';

  @override
  String get saveCatalogLink => '将链接保存到文档';

  @override
  String get catalogLinkSaved => '链接已保存到文档。';

  @override
  String get podcastEditionChanges =>
      '为自己的视频生成 AI 口述影像，使用 TMDB 识别角色，并通过麦克风录制播客。你可以在 Apple Podcasts 和 Spreaker 上搜索播客，在线播放单集，无需将其保存到设备。';

  @override
  String get localMediaEditionDescription =>
      '使用 Sonarpad，你可以阅读和编辑文档、收听文本并查看新闻。你还可以播放、转换、剪辑和合并自己的音视频文件，并从书签处继续播放。';

  @override
  String get readingEditionDescription =>
      '此版本的 Sonarpad 可用于阅读和编辑文档、使用语音合成朗读文本以及浏览新闻。不包含媒体版块以及 LibriVox 和 Internet Archive 音频目录。';

  @override
  String get infoDescription =>
      'Sonarpad 是一款简单但功能丰富的应用。它专为盲人和视障人士使用 VoiceOver 进行无障碍操作而设计，可用于收听新闻、搜索并订阅播客、导入维基百科文章、将文档添加到资料库并进行保存和编辑。Sonarpad 会持续更新，每项功能都旨在让日常生活更轻松。';

  @override
  String get infoAuthor => '作者：Ambrogio Riili';

  @override
  String get donationsIntro =>
      'Sonarpad 最初是为满足个人需求而创建的，但随着时间推移，它逐渐发展成一款功能更广泛的应用。开发需要持续投入：改进功能、修复错误、探索新想法，并认真测试每一项功能。\n\n如果你觉得 Sonarpad 对你有帮助，并希望支持它的开发，可以进行捐赠。';

  @override
  String get donationsPaypalDesc =>
      '你可以通过 PayPal 使用以下链接捐赠：\nhttps://www.paypal.me/ambrogio86\n如有可能，请在付款备注中填写“Sonarpad”。';

  @override
  String get donationsBankDesc =>
      '你也可以通过银行转账捐赠至 Ambrogio Riili 名下的银行账户。\nIBAN：IT77W0306901020100000064149\n如有可能，请填写清晰的付款用途，例如“Sonarpad”。';

  @override
  String get donationsThanks =>
      '所有支持本项目的人都会在应用和 GitHub 仓库中被提及，除非他们希望保持匿名或使用昵称。\n\n感谢 Jiri Holzinger 和 Paola Vagata 的贡献。\n捷克语翻译感谢 Radek Žalud 和 Jiri Holzinger。\n西班牙语翻译感谢 Arturo Fernandez Rivas。\n\n特别感谢 Leonardo Graziano、Paolo Marcelli、Tiziano Ferraro 以及 Tecnologia accessibile 全体成员一直以来的支持，帮助这个精彩的项目每天不断进步。';

  @override
  String get news => '新闻';

  @override
  String get newsHint => '打开 Google 新闻 RSS';

  @override
  String get podcasts => '播客';

  @override
  String get podcastsHint => '订阅播客，播放或下载单集';

  @override
  String get importFromWikipedia => '维基百科';

  @override
  String get wikipediaHint => '搜索维基百科文章并导入文本';

  @override
  String get newsCategoryTop => '头条新闻';

  @override
  String get settingsHomeGrouping => '将主页图标按类别分组';

  @override
  String get settingsHomeGroupingHint => '关闭后，主页图标将以单一列表显示，不再使用子文件夹';

  @override
  String get newsCategoryMyCity => '我的城市';

  @override
  String get newsLocalCityLabel => '输入你的城市';

  @override
  String get newsLocalCityHint => '更正用于本地新闻的城市';

  @override
  String get update => '更新';

  @override
  String get moveUp => '上移';

  @override
  String get moveDown => '下移';

  @override
  String get hide => '删除';

  @override
  String get moveToPosition => '移动到位置';

  @override
  String positionLabel(int position, String targetName) {
    return '位置 $position：位于 $targetName 之前';
  }

  @override
  String get positionLabelLast => '最后一个位置';

  @override
  String get restoreHiddenSources => '恢复已删除的来源';

  @override
  String get addCustomNewsSource => '添加自定义 RSS 来源';

  @override
  String get newsSourceName => '来源或网站名称';

  @override
  String get newsSourceUrlOrSearch => '网站网址、RSS 源或搜索词';

  @override
  String get deleteNewsSource => '移除';

  @override
  String get importRssSourcesFromOpml => '从 OPML 导入 RSS 来源';

  @override
  String get exportRssSourcesToOpml => '将 RSS 来源导出为 OPML';

  @override
  String rssImportComplete(int count) {
    return '已导入 RSS 来源：$count';
  }

  @override
  String rssImportError(Object error) {
    return 'RSS 导入错误：$error';
  }

  @override
  String get rssExportComplete => 'RSS 来源已导出';

  @override
  String rssExportError(Object error) {
    return 'RSS 导出错误：$error';
  }

  @override
  String get articleTextSemantics => '文章正文';

  @override
  String get newsLanguage => '新闻语言';

  @override
  String get loadingNews => '正在加载新闻';

  @override
  String error(Object error) {
    return '错误：$error';
  }

  @override
  String get noNewsFound => '未找到新闻';

  @override
  String get loadingArticle => '正在加载文章';

  @override
  String get noFullArticleFound => '无法获取完整文章。正在显示订阅源摘要。';

  @override
  String get italian => '意大利语';

  @override
  String get english => '英语';

  @override
  String get french => '法语';

  @override
  String get spanish => '西班牙语';

  @override
  String get german => '德语';

  @override
  String get newsSource => '新闻来源';

  @override
  String get article => '文章';

  @override
  String get articlePreview => '文章预览';

  @override
  String get readFullArticle => '阅读完整文章';

  @override
  String get extractingReaderArticleText => '正在以阅读器模式提取文本...';

  @override
  String get extractingVisibleArticleText => '正在提取页面可见文本...';

  @override
  String source(String source) {
    return '来源：$source';
  }

  @override
  String get readyStatus => '就绪。';

  @override
  String get preparingEdgeTts => '正在准备 Edge TTS 分段朗读...';

  @override
  String get noTextToRead => '没有可朗读的文本。';

  @override
  String chunkCreated(int index, int total) {
    return '已创建第 $index/$total 个分段。正在朗读...';
  }

  @override
  String playingChunk(int index, int total, int size) {
    return '正在播放第 $index/$total 个分段（$size 字节）...';
  }

  @override
  String readingFinished(int readyChunks, int totalChunks, String libraryPath) {
    return '朗读结束。已创建分段：$readyChunks/$totalChunks。资料库：$libraryPath';
  }

  @override
  String get libraryNotSpecified => '未指定';

  @override
  String get readingStopped => '朗读已停止。';

  @override
  String edgeTtsError(Object error) {
    return 'Edge TTS 错误：$error';
  }

  @override
  String audioChunksReady(int readyChunks, int totalChunks) {
    return '音频分段已就绪：$readyChunks / $totalChunks';
  }

  @override
  String get readingInProgress => '正在朗读...';

  @override
  String get readWithEdgeTts => '开始朗读';

  @override
  String get stopReading => '停止朗读';

  @override
  String get startReading => '开始朗读';

  @override
  String get resumeReading => '继续朗读';

  @override
  String get pauseReading => '暂停朗读';

  @override
  String get openOriginalArticle => '打开原始文章';

  @override
  String get searchPodcasts => '搜索播客';

  @override
  String get podcastName => '播客名称';

  @override
  String get podcastSearchHint => '例如：科技、历史、播客名称...';

  @override
  String get searchCountry => '搜索国家/地区';

  @override
  String get browsePodcastCountries => '按国家/地区浏览';

  @override
  String get podcastCountries => '播客国家/地区';

  @override
  String get podcastCategory => '播客类别';

  @override
  String get browsePodcastCategories => '浏览类别';

  @override
  String get selectedPodcastCategory => '已选类别';

  @override
  String get selectedRecently => '最近选择';

  @override
  String get podcastCategories => '播客类别';

  @override
  String get countryItaly => '意大利';

  @override
  String get countryUnitedStatesEnglish => '美国 / 英语';

  @override
  String get countryUnitedKingdom => '英国';

  @override
  String get countrySpain => '西班牙';

  @override
  String get countryFrance => '法国';

  @override
  String get searchInProgress => '正在搜索...';

  @override
  String get newsReadArticles => '阅读文章';

  @override
  String get weatherRecentCities => '最近的城市';

  @override
  String podcastResultsFound(int count) {
    return '找到 $count 个播客';
  }

  @override
  String podcastSearchError(Object error) {
    return '播客搜索错误：$error';
  }

  @override
  String subscribedTo(String title) {
    return '已订阅 $title';
  }

  @override
  String subscriptionError(Object error) {
    return '订阅错误：$error';
  }

  @override
  String podcastSubscriptionError(Object error) {
    return '播客订阅错误：$error';
  }

  @override
  String get searchResults => '搜索结果';

  @override
  String get podcastInfo => '播客信息';

  @override
  String get podcastQuickSubscribe => '快速订阅';

  @override
  String get subscribe => '订阅';

  @override
  String get openPodcast => '打开播客';

  @override
  String get viewEpisodes => '查看单集';

  @override
  String get podcastAuthor => '作者';

  @override
  String get noPodcastDescription => '暂无简介。';

  @override
  String get noPodcastResults => '未找到播客。';

  @override
  String get loadingPodcastInfo => '正在加载播客信息';

  @override
  String get podcastArtwork => '播客封面';

  @override
  String get addFeedUrlManually => '手动添加 RSS 源网址';

  @override
  String get podcastFeedUrl => '播客 RSS 源网址';

  @override
  String get subscribeFromUrl => '通过网址订阅';

  @override
  String get subscribedPodcasts => '已订阅的播客';

  @override
  String get noSubscribedPodcasts => '没有已订阅的播客。搜索播客并轻点结果即可订阅。';

  @override
  String get localAudioFiles => '本地音频文件';

  @override
  String get noLocalAudioFiles => '未找到本地音频文件。';

  @override
  String get importAudioFromITunes => '导入本地音频文件';

  @override
  String localAudioFilesFound(int count) {
    return '找到本地音频文件：$count';
  }

  @override
  String get importPodcastsFromFile => '从文件导入播客';

  @override
  String get exportPodcastsToFile => '将播客导出为 OPML 文件';

  @override
  String podcastImportComplete(int count) {
    return '已导入播客：$count';
  }

  @override
  String podcastImportError(Object error) {
    return '播客导入错误：$error';
  }

  @override
  String get podcastInvalidOpmlFile => '文件无效。请选择 OPML 或 XML 文件。';

  @override
  String get podcastExportComplete => '播客已导出';

  @override
  String podcastExportError(Object error) {
    return '播客导出错误：$error';
  }

  @override
  String get loadingEpisodes => '正在加载单集';

  @override
  String get noAudioEpisodesFound => '订阅源中未找到音频单集。';

  @override
  String get episodes => '单集';

  @override
  String get episodeActions => '单集操作';

  @override
  String downloaded(String path) {
    return '已下载：$path';
  }

  @override
  String episodeError(Object error) {
    return '单集错误：$error';
  }

  @override
  String get play => '播放';

  @override
  String get pause => '暂停';

  @override
  String get rewind15s => '后退 15 秒';

  @override
  String get forward15s => '前进 15 秒';

  @override
  String get stop => '停止';

  @override
  String get back => '返回';

  @override
  String get goToHome => '前往主页';

  @override
  String get episodePlayer => '单集播放器';

  @override
  String nowPlayingTitle(String title) {
    return '正在播放：$title';
  }

  @override
  String get loadingEpisodeAudio => '正在加载单集音频';

  @override
  String get playbackPosition => '播放位置';

  @override
  String playbackPositionValue(String position, String duration) {
    return '$position / $duration';
  }

  @override
  String get adjustVolume => '调节音量';

  @override
  String volumeValue(int percentage) {
    return '音量：$percentage%';
  }

  @override
  String get download => '下载';

  @override
  String get searchWikipedia => '在维基百科中搜索';

  @override
  String get wikipediaLanguage => '维基百科语言';

  @override
  String get search => '搜索';

  @override
  String get wikipediaSearch => '维基百科搜索';

  @override
  String get wikipediaImporting => '正在导入维基百科内容';

  @override
  String get noWikipediaResults => '未找到维基百科结果';

  @override
  String get wikipediaImportMode => '导入方式';

  @override
  String get wikipediaImportWholeArticle => '整篇文章';

  @override
  String get documents => '文档';

  @override
  String get documentsHint => '打开文档资料库';

  @override
  String get documentLibrary => '文档资料库';

  @override
  String get addToLibrary => '添加到资料库';

  @override
  String get documentImportSelectionMode => '你要选择一个文档还是多个文档？';

  @override
  String get documentImportSingle => '一个文档';

  @override
  String get documentImportMultiple => '多个文档';

  @override
  String get noDocuments => '没有文档。请添加文件。';

  @override
  String get noDocumentsInLibrary => '资料库中没有文档。';

  @override
  String get documentAdded => '文档已添加';

  @override
  String get documentsAdded => '文档已添加';

  @override
  String get importDocumentsFromITunes => '从 iTunes / Apple 设备导入文档';

  @override
  String sharedDocumentsImportComplete(int count) {
    return '从 iTunes / Apple 设备导入的文档：$count';
  }

  @override
  String libraryLoadError(Object error) {
    return '资料库加载错误：$error';
  }

  @override
  String fileOpenError(Object error) {
    return '文件打开错误：$error';
  }

  @override
  String get filePathUnavailable => '文件路径不可用。';

  @override
  String fileInaccessible(String name) {
    return '无法访问文件：$name';
  }

  @override
  String documentAddError(Object error) {
    return '添加文档错误：$error';
  }

  @override
  String documentRemoveError(Object error) {
    return '移除错误：$error';
  }

  @override
  String get noExportableTextFound => '未找到可导出的文本。';

  @override
  String get modifiedDocumentNoExportableText => '修改后的文档中没有可导出的文本。';

  @override
  String get documentRemoved => '文档已移除';

  @override
  String get folderRemoved => '文件夹已移除';

  @override
  String get removeFolder => '移除文件夹';

  @override
  String get removeDocument => '移除文档';

  @override
  String get writeNewDocument => '新建文档';

  @override
  String get addDocumentToLibraryHint => '将文档添加到资料库。浏览设备上的文件并添加。';

  @override
  String get documentTypeLabel => '文档';

  @override
  String get documentPosition => '文档位置';

  @override
  String get documentRemainingLessThanOneMinute => '剩余不到 1 分钟';

  @override
  String documentRemainingMinutes(int minutes) {
    return '大约还剩 $minutes 分钟';
  }

  @override
  String documentRemainingHours(int hours) {
    return '大约还剩 $hours 小时';
  }

  @override
  String documentRemainingHoursMinutes(int hours, int minutes) {
    return '大约还剩 $hours 小时 $minutes 分钟';
  }

  @override
  String get folderTypeLabel => '文件夹';

  @override
  String documentAddedOn(String date) {
    return '添加于 $date';
  }

  @override
  String documentTypeDescription(String extension) {
    return '类型 $extension';
  }

  @override
  String get openFolderHint => '双击打开文件夹';

  @override
  String get openDocumentHint => '双击打开并阅读文档';

  @override
  String removeItem(String name) {
    return '移除 $name';
  }

  @override
  String get removePodcast => '移除播客';

  @override
  String get podcastRemoved => '播客已移除';

  @override
  String get documentPickerError => '打开文件时出错';

  @override
  String get readDocument => '阅读文档';

  @override
  String get documentReaderTitle => '文档阅读器';

  @override
  String get documentReaderEditHint => '轻点段落可进行编辑。向上或向下轻扫可添加书签。';

  @override
  String get goToDocumentStart => '转到文档开头';

  @override
  String get goToDocumentEnd => '转到文档末尾';

  @override
  String get documentParagraphSelectionStartAction => '开始选择段落';

  @override
  String get documentParagraphSelectionTapHint => '选择模式已启用。双击可选择或取消选择此段落。';

  @override
  String get documentParagraphSelectionStarted => '选择模式已启用。已选择段落。双击其他段落可继续选择。';

  @override
  String documentParagraphSelectedAnnouncement(int count) {
    return '已选择段落。当前共选择：$count。';
  }

  @override
  String documentParagraphDeselectedAnnouncement(int count) {
    return '已取消选择段落。当前共选择：$count。';
  }

  @override
  String documentParagraphSelectionCount(int count) {
    return '已选择：$count';
  }

  @override
  String get documentDeleteSelectedParagraphs => '删除所选段落';

  @override
  String documentDeleteSelectedParagraphsConfirmation(int count) {
    return '删除所选段落吗？共 $count 个。';
  }

  @override
  String documentSelectedParagraphsDeleted(int count) {
    return '已删除段落：$count。';
  }

  @override
  String get documentExitParagraphSelection => '退出段落选择';

  @override
  String get documentParagraphSelectionExited => '选择模式已关闭。';

  @override
  String get documentBookmarkHintSet => '向上或向下轻扫可设置书签。';

  @override
  String get documentEditParagraphActionHint => '双击可编辑此段落。';

  @override
  String get documentBookmarkHintReplace => '向上或向下轻扫可移除现有书签，或用此段落替换书签。';

  @override
  String get documentSetBookmarkAction => '添加新书签';

  @override
  String get documentRemoveBookmarkAction => '移除书签';

  @override
  String get documentReplaceBookmarkAction => '移除并添加新书签';

  @override
  String get searchInDocument => '在文档中搜索';

  @override
  String get documentIndex => '目录';

  @override
  String get documentSearchFieldLabel => '搜索文本';

  @override
  String get documentSearchFieldHint => '要查找的词语或短语';

  @override
  String get documentSearchEmptyQuery => '请输入要搜索的文本。';

  @override
  String get documentSearchResultsTitle => '文档搜索结果';

  @override
  String noDocumentSearchResults(String query) {
    return '未找到“$query”的结果。';
  }

  @override
  String documentSearchResultParagraph(int number) {
    return '第 $number 段';
  }

  @override
  String get edit => '编辑';

  @override
  String get save => '保存';

  @override
  String get cancel => '取消';

  @override
  String get settingsReadingEngine => '朗读引擎';

  @override
  String get settingsEdgeTtsQuality => 'Edge TTS（高质量在线语音）';

  @override
  String get settingsSystemVoices => '系统语音（VoiceOver / Google）';

  @override
  String get settingsNoSystemVoices => '没有可用的系统语音。';

  @override
  String get settingsDefaultVoiceHint => '默认语音';

  @override
  String get settingsDefaultVoice => '默认';

  @override
  String get settingsVoiceSpeed => '速度：';

  @override
  String get settingsVoicePitch => '音调：';

  @override
  String get settingsVoiceSpeedLabel => '朗读速度';

  @override
  String get settingsVoicePitchLabel => '音调';

  @override
  String get settingsTestVoice => '测试语音';

  @override
  String get settingsTestingVoice => '正在播放...';

  @override
  String get settingsVoiceTestText => '这是所选语音的测试。';

  @override
  String settingsVoiceTestError(Object error) {
    return '语音测试错误：$error';
  }

  @override
  String settingsVoiceSaveError(Object error) {
    return '保存 TTS 语音时出错：$error';
  }

  @override
  String get settingsUnsavedTitle => '未保存的更改';

  @override
  String get settingsUnsavedMessage => '离开设置前要保存更改吗？';

  @override
  String get settingsExitWithoutSaving => '不保存并退出';

  @override
  String get settingsSystemLanguage => '系统语言';

  @override
  String get settingsSystemVoice => '系统语音';

  @override
  String get settingsAutoBookmark => '自动继续';

  @override
  String get settingsDocumentBookmarkHint => '从上次停止的位置继续阅读文档。';

  @override
  String get manageDocumentBookmarks => '管理文档书签';

  @override
  String get settingsLandscapeVideoHint => '横屏全屏播放视频。';

  @override
  String get settingsPodcastMediaSpeedHint => '显示媒体文件的播放速度控件。';

  @override
  String get settingsAutoBookmarkHint => '从上次停止的位置继续文档、播客和媒体。';

  @override
  String get settingsDocumentSliderStep => '文档滑块步长';

  @override
  String get settingsDocumentSliderStepHint => '控制向上或向下轻扫时，文档位置滑块移动的距离。';

  @override
  String get settingsReadingSleepTimer => '朗读睡眠定时器';

  @override
  String get settingsReadingSleepTimerOff => '关闭';

  @override
  String settingsReadingSleepTimerMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String get settingsReadingSleepTimerHint =>
      '在所选时间后自动停止朗读当前文档并保存停止位置。每次开始朗读文档时都会重新开始倒计时。';

  @override
  String get documentReadingSleepTimerStopped => '睡眠定时器：朗读已停止，位置已保存。';

  @override
  String get settingsSeekStep => '媒体后退 / 快进步长';

  @override
  String get aiChatIntro => '我是 Sonarpad AI。有什么可以帮你？';

  @override
  String get meteoTitle => '天气';

  @override
  String get weatherCity => '城市';

  @override
  String get weatherCityHint => '例如：北京';

  @override
  String get weatherCityNotFound => '未找到城市';

  @override
  String get weatherSearchError => '搜索时出错';

  @override
  String get weatherToday => '今天';

  @override
  String get weatherCurrentSituation => '当前天气';

  @override
  String get weatherTomorrow => '明天';

  @override
  String get weatherChooseDay => '选择日期';

  @override
  String get tvRecordingChooseDay => '选择日期';

  @override
  String get weatherCurrentTemperature => '当前温度';

  @override
  String get weatherMaxTemperature => '最高温度';

  @override
  String get weatherMinTemperature => '最低温度';

  @override
  String get weatherPrecipitation => '降水量';

  @override
  String get weatherPrecipitationProbability => '降水概率';

  @override
  String get weatherWind => '风';

  @override
  String get weatherRelativeHumidity => '相对湿度';

  @override
  String get settingsSecretCode => '用于额外功能的 Sonarpad 代码';

  @override
  String get settingsRequestCode => '向作者申请代码';

  @override
  String get settingsPasteCode => '粘贴代码';

  @override
  String get settingsCancel => '取消';

  @override
  String get settingsSend => '发送';

  @override
  String get settingsFillFieldsCode => '请填写所有字段以申请代码。';

  @override
  String get settingsName => '名字';

  @override
  String get settingsSurname => '姓氏';

  @override
  String get settingsEmail => '电子邮件';

  @override
  String get settingsOperatingSystem => '操作系统';

  @override
  String settingsCodeRequestBody(
    String name,
    String surname,
    String email,
    String os,
  ) {
    return '名字：$name；姓氏：$surname；电子邮件：$email；操作系统：$os';
  }

  @override
  String get settingsNameOptional => '名字（可选）';

  @override
  String get settingsMessageOptional => '消息（可选）';

  @override
  String get settingsVerifyCodeAndSave => '正在验证代码并保存...';

  @override
  String get settingsViewSysLog => '查看系统日志';

  @override
  String settingsMailOpenError(Object error) {
    return '打开电子邮件时出错：$error';
  }

  @override
  String get ok => '确定';

  @override
  String get yes => '是';

  @override
  String get no => '否';

  @override
  String get invia => '发送';

  @override
  String get saveArticle => '保存文章';

  @override
  String get shareArticle => '分享文章';

  @override
  String get shareArticleAsTxt => '以 TXT 分享文章';

  @override
  String get articleSavedSuccess => '文章已保存到“文档”';

  @override
  String get annulla => '取消';

  @override
  String get compilaTuttiICampiPerRichiedereIlCodice => '请填写所有字段以申请代码。';

  @override
  String get selectFolder => '选择文件夹';

  @override
  String get shareOriginalFile => '分享原始文件';

  @override
  String get exportDocument => '导出文档';

  @override
  String get exportFolderZip => '将文件夹导出为 ZIP';

  @override
  String get exportFormatPrompt => '要以哪种格式导出文档？';

  @override
  String get textFormat => '文本（.txt）';

  @override
  String get pdfFormat => 'PDF（.pdf）';

  @override
  String get docxFormat => 'DOCX（.docx）';

  @override
  String get epubFormat => 'EPUB（.epub）';

  @override
  String get exportError => '导出错误';

  @override
  String get newFolder => '新建文件夹';

  @override
  String get folderNameHint => '文件夹名称';

  @override
  String get create => '创建';

  @override
  String get createNewFolder => '创建新文件夹';

  @override
  String get importExternalSources => '从外部来源导入';

  @override
  String get importExternalSourcesTitle => '外部来源';

  @override
  String get importFromDropbox => '从 Dropbox 导入文档';

  @override
  String get importFromProjectGutenberg => '从古登堡计划导入';

  @override
  String get projectGutenbergImportUnavailable => '古登堡计划导入功能暂不可用。';

  @override
  String get importFromInternetArchive => '从互联网档案馆导入';

  @override
  String get internetArchiveTitle => '互联网档案馆';

  @override
  String get internetArchiveSearchLabel => '搜索音频';

  @override
  String get internetArchiveSourceLabel => '来源';

  @override
  String get internetArchiveOldTimeRadio => '经典广播';

  @override
  String get internetArchiveSpeeches => '历史演讲';

  @override
  String get internetArchiveLiveMusic => '现场音乐档案';

  @override
  String get internetArchiveNoItemsFound => '未找到音频项目。';

  @override
  String get saveAudioInDocuments => '将音频保存到“文档”';

  @override
  String get audioSavedInDocuments => '音频已保存到“文档”。';

  @override
  String get noAudioTracksAvailable => '没有可用的音轨。';

  @override
  String get importFromLibriVox => '从 LibriVox 导入';

  @override
  String get gutenbergSearchLabel => '搜索书名或作者';

  @override
  String get sourceLanguageLabel => '语言';

  @override
  String get noGutenbergBooksFound => '未找到图书。';

  @override
  String get loadMore => '加载更多';

  @override
  String sourceLanguageValue(String language) {
    return '语言：$language';
  }

  @override
  String get gutenbergImportAndRead => '导入并阅读';

  @override
  String get gutenbergImporting => '正在导入...';

  @override
  String get librivoxSearchLabel => '搜索有声书';

  @override
  String get noLibrivoxAudiobooksFound => '未找到有声书。';

  @override
  String get librivoxAudiobookSaved => '有声书已保存到“文档”。';

  @override
  String get librivoxSaveAudiobook => '将有声书保存到“文档”';

  @override
  String get librivoxSaving => '正在保存...';

  @override
  String get librivoxNoAudioTracks => '没有可用的音轨。';

  @override
  String get librivoxNotTextExportable => 'LibriVox 有声书不能导出为文本。';

  @override
  String sourceDurationValue(String duration) {
    return '时长：$duration';
  }

  @override
  String get importFromPoetryDb => '从 PoetryDB 导入';

  @override
  String get poetryDbSearchLabel => '搜索诗歌';

  @override
  String get poetryDbSearchBy => '搜索方式';

  @override
  String get poetryDbSearchByTitle => '标题';

  @override
  String get poetryDbSearchByAuthor => '作者';

  @override
  String get poetryDbNoPoemsFound => '未找到诗歌。';

  @override
  String poetryDbLineCount(int count) {
    return '$count 行';
  }

  @override
  String get moveDocument => '移动文档';

  @override
  String get documentMoved => '移动成功';

  @override
  String get outOfFolder => '移出文件夹';

  @override
  String get moveToAnotherFolder => '移动到其他文件夹...';

  @override
  String get ttsError => 'TTS 错误';

  @override
  String get editParagraph => '编辑段落';

  @override
  String get editParagraphTextField => '用于编辑段落的文本框';

  @override
  String get editParagraphHint => '编辑段落文本';

  @override
  String get applyAndSave => '应用并保存';

  @override
  String get textEditedAndSaved => '文本已编辑并保存到当前文档。';

  @override
  String get saveError => '保存时出错';

  @override
  String get docSavedInLibrary => '文档已保存到资料库';

  @override
  String get saveInLibrary => '保存到资料库';

  @override
  String get documentTextLabel => '文档文本';

  @override
  String get modifiedInSonarpad => '已在 Sonarpad 中修改';

  @override
  String get noTextAvailableForDocument => '此文档没有可用文本。';

  @override
  String bookmarkSet(int index) {
    return '已在第 $index 段设置书签。';
  }

  @override
  String get bookmarkRemoved => '书签已移除。';

  @override
  String get docEmpty => '文档为空';

  @override
  String get docSavedSuccessfully => '文档保存成功！';

  @override
  String get writeDocument => '编写文档';

  @override
  String get documentTitleOptional => '标题（可选）';

  @override
  String get documentTitleHint => '例如：购物笔记';

  @override
  String get documentTextField => '文档文本';

  @override
  String get documentTextHint => '从这里开始输入...';

  @override
  String get newDocumentDefaultName => '新建文档';

  @override
  String get saving => '正在保存...';

  @override
  String get saveDocument => '保存文档';

  @override
  String get addRssSource => '添加 RSS 来源';

  @override
  String get add => '添加';

  @override
  String get errorPrefix => '错误';

  @override
  String versionBuild(String version, String buildNumber) {
    return '版本 $version（构建 $buildNumber）';
  }

  @override
  String get whatIsNew => '更新内容';

  @override
  String whatIsNewInVersion(String version) {
    return '版本 $version 的更新内容';
  }

  @override
  String changelogLoadError(Object error) {
    return '加载更新内容时出错：$error';
  }

  @override
  String get visitSonarpadSite => '访问 Sonarpad 网站';

  @override
  String visitSonarpadSiteWithUrl(String url) {
    return '访问 Sonarpad 网站：$url';
  }

  @override
  String get nowPlaying => '正在播放';

  @override
  String openImportedDocument(String name) {
    return '要打开“$name”吗？';
  }

  @override
  String get fileImported => '文件已导入';

  @override
  String importZipError(Object error) {
    return 'ZIP 导入错误：$error';
  }

  @override
  String get dropboxLoginPrompt => '登录 Dropbox 以导入你的文档。';

  @override
  String get loginToDropbox => '登录 Dropbox';

  @override
  String get logoutFromDropbox => '退出 Dropbox';

  @override
  String get dropboxLoginFailed => '登录失败或已取消';

  @override
  String dropboxLoadFolderError(Object error) {
    return '文件夹加载错误：$error';
  }

  @override
  String dropboxImportError(Object error) {
    return '导入错误：$error';
  }

  @override
  String get retry => '重试';

  @override
  String get goBack => '返回';

  @override
  String get noSupportedFilesInFolder => '此文件夹中没有支持的文件。';

  @override
  String get articleNotFound => '未找到文章。';

  @override
  String get errorOpening => '打开时出错';

  @override
  String get recentSearches => '最近搜索';

  @override
  String get recentArticles => '最近文章';

  @override
  String get clearHistory => '清除历史记录';

  @override
  String get confirmClearHistory => '确定要清除所有最近搜索吗？';

  @override
  String get clear => '清除';

  @override
  String get noRecentSearches => '没有最近搜索。';

  @override
  String get logCopiedToClipboard => '日志已复制到剪贴板';

  @override
  String get logCleared => '日志已清除';

  @override
  String get parafarmacoDetailReadyAnnouncement => '产品信息已加载。向右轻扫以选择各个部分。';

  @override
  String get systemLog => '系统日志';

  @override
  String get clearSystemLog => '清除日志';

  @override
  String get copySystemLog => '复制日志';

  @override
  String get sendLogToDeveloper => '发送问题报告';

  @override
  String get developerLogNameOptional => '姓名（可选）';

  @override
  String get developerLogSend => '发送';

  @override
  String get developerLogSending => '正在发送报告...';

  @override
  String get developerLogSent => '报告已发送给开发者。';

  @override
  String get developerLogSendFailed => '无法发送报告，请稍后重试。';

  @override
  String get donateWithPaypal => '通过 PayPal 捐赠';

  @override
  String get bankTransferTitle => '银行转账';

  @override
  String get enableVideo => '启用视频';

  @override
  String get calendar => '日历';

  @override
  String get calendarHint => '查看日历、节假日、今日圣人和你的提醒';

  @override
  String get saintOfTheDay => '今日圣人';

  @override
  String get quoteOfTheDay => '每日名言';

  @override
  String get reminders => '提醒';

  @override
  String get addReminder => '添加提醒';

  @override
  String get removeReminder => '移除提醒';

  @override
  String get noReminders => '没有提醒';

  @override
  String get writeReminder => '在这里输入提醒内容...';

  @override
  String get saveReminder => '保存';

  @override
  String get cancelReminder => '取消';

  @override
  String get backToToday => '返回今天';

  @override
  String get calendarToday => '今天';

  @override
  String get calendarTomorrow => '明天';

  @override
  String get calendarYesterday => '昨天';

  @override
  String get share => '分享';

  @override
  String get shareCalendarDayOptions => '分享选项';

  @override
  String get shareCalendarDayOnly => '仅分享日期';

  @override
  String get shareCalendarDayWithReminder => '分享日期和提醒';

  @override
  String get listenToAll => '全部朗读';

  @override
  String reminderSaved(int count) {
    return '$count 个提醒';
  }

  @override
  String get audiodescriptionTitle => '音频描述';

  @override
  String get audiodescriptionRecent => '最近';

  @override
  String get audiodescriptionAll => '全部音频描述';

  @override
  String get audiodescriptionFilm => '电影';

  @override
  String get audiodescriptionSearch => '搜索 Rai 音频描述';

  @override
  String get audiodescriptionLoading => '正在加载...';

  @override
  String get audiodescriptionError => '加载目录时出错';

  @override
  String get audiodescriptionEmpty => '未找到项目';

  @override
  String get radio => '广播';

  @override
  String get radioHint => '搜索广播电台、收听流媒体并管理收藏';

  @override
  String get radioTitle => '世界各地的广播电台';

  @override
  String get radioFavoritesButton => '收藏的广播电台';

  @override
  String get radioNoFavorites => '没有收藏的广播电台。';

  @override
  String get radioSearchText => '搜索广播电台';

  @override
  String get radioSearchHint => '电台名称或城市...';

  @override
  String get radioLanguage => '语言';

  @override
  String get radioBrowseBy => '浏览方式';

  @override
  String get radioBrowseByLanguage => '按语言浏览';

  @override
  String get radioBrowseByCountry => '按国家/地区浏览';

  @override
  String get radioCountry => '国家/地区';

  @override
  String get radioGenre => '类型';

  @override
  String get radioActiveFilters => '当前筛选条件';

  @override
  String get radioResetFilters => '重置筛选条件';

  @override
  String get radioFiltersReset => '筛选条件已重置。';

  @override
  String get radioCity => '城市';

  @override
  String get radioSearch => '搜索';

  @override
  String get radioSearching => '正在加载电台...';

  @override
  String get radioSearchResults => '电台搜索结果';

  @override
  String get radioNoResults => '未找到电台。';

  @override
  String radioResultsFound(int count) {
    return '找到 $count 个广播电台';
  }

  @override
  String radioSearchError(Object error) {
    return '电台搜索错误：$error';
  }

  @override
  String radioNowPlaying(String name) {
    return '正在播放 $name';
  }

  @override
  String radioPlayError(Object error) {
    return '广播流错误：$error';
  }

  @override
  String get radioAddFavorite => '添加到收藏';

  @override
  String get radioRemoveFavorite => '从收藏中移除';

  @override
  String radioFavoriteAdded(String name) {
    return '已将 $name 添加到收藏。';
  }

  @override
  String radioFavoriteRemoved(String name) {
    return '已将 $name 从收藏中移除。';
  }

  @override
  String get tvSearchFieldLabel => '搜索电视频道';

  @override
  String get tvSearchFieldHint => '频道名称...';

  @override
  String get tvSearchButton => '搜索';

  @override
  String get tvSearchResults => '电视频道搜索结果';

  @override
  String get tvSearchEmptyQuery => '请输入要搜索的电视频道名称。';

  @override
  String tvSearchNoResults(String query) {
    return '未找到与 $query 匹配的电视频道。';
  }

  @override
  String get tvOpenChannelHint => '轻点以播放电视频道';

  @override
  String tvNowOnAir(String title) {
    return '正在播出：$title';
  }

  @override
  String get radioAddCommunity => '将电台添加到 Sonarpad 社区';

  @override
  String get radioAddName => '电台名称';

  @override
  String get radioAddUrl => '流媒体地址';

  @override
  String get radioAddSubmit => '验证并添加';

  @override
  String get radioAddMissingFields => '请输入电台名称和流媒体地址。';

  @override
  String get radioCommunityAdded => '电台已成功添加到 Sonarpad 社区。';

  @override
  String radioCommunityAddError(Object error) {
    return '添加电台时出错：$error';
  }

  @override
  String get radioPlay => '播放';

  @override
  String get tvPreviousChannel => '上一个频道';

  @override
  String get tvNextChannel => '下一个频道';

  @override
  String get tvPlayLive => '播放直播';

  @override
  String get playAndRecord => '播放并录制';

  @override
  String get startRecording => '开始录制';

  @override
  String get pauseRecording => '暂停录制';

  @override
  String get resumeRecording => '继续录制';

  @override
  String get stopRecording => '停止录制';

  @override
  String get recordings => '录音';

  @override
  String get recordingInProgressStatus => '录制进行中';

  @override
  String get scheduledRecordingInProgressStatus => '定时录制进行中';

  @override
  String scheduledRecordingPendingStatus(Object dateTime) {
    return '计划于 $dateTime';
  }

  @override
  String recordingCannotOpenBeforeScheduledStart(Object dateTime) {
    return '此录制尚未开始，将于 $dateTime 开始。';
  }

  @override
  String get recordingCannotOpenWhileInProgress => '无法打开此录制，因为录制仍在进行中。';

  @override
  String get blindLibrarySearchCatalog => '搜索目录';

  @override
  String get selectRecordings => '选择录音';

  @override
  String get selectAll => '选择全部';

  @override
  String get deselectAll => '取消全选';

  @override
  String selectionActionCount(String action, int count) {
    return '$action ($count)';
  }

  @override
  String deleteRecordingsConfirmation(int count) {
    return '永久删除 $count 条录音吗？';
  }

  @override
  String get recordingDeleted => '录制内容已删除。';

  @override
  String get recordingsDeleted => '录制内容已删除。';

  @override
  String get noRecordings => '没有录音。';

  @override
  String get recordingStarted => '录制已开始。';

  @override
  String recordingSaved(Object path) {
    return '录音已保存：$path';
  }

  @override
  String recordingError(Object error) {
    return '录制错误：$error';
  }

  @override
  String get routeTitle => '路线';

  @override
  String get routeFrom => '起点';

  @override
  String get routeTo => '终点';

  @override
  String get routeCountry => '国家/地区';

  @override
  String get routeCountryItaly => '意大利';

  @override
  String get routeCountryFrance => '法国';

  @override
  String get routeCountrySpain => '西班牙';

  @override
  String get routeCountryCzechRepublic => '捷克共和国';

  @override
  String get routeVehicle => '出行方式';

  @override
  String get routeType => '路线类型';

  @override
  String get routeIncludeMunicipalities => '包含途经城镇';

  @override
  String get routeWalking => '步行';

  @override
  String get routeCycling => '骑行';

  @override
  String get routeDriving => '驾车';

  @override
  String get routeWheelchair => '轮椅';

  @override
  String get routeFastest => '最快';

  @override
  String get routeShortest => '最短';

  @override
  String get routeCalculate => '计算路线';

  @override
  String get routeCalculating => '正在计算...';

  @override
  String get routeChooseFrom => '选择起点';

  @override
  String get routeChooseTo => '选择目的地';

  @override
  String get routeCancel => '取消';

  @override
  String get routeErrorMissingFields => '请输入起点和目的地';

  @override
  String get routeErrorFromNotFound => '未找到起始地址';

  @override
  String get routeErrorToNotFound => '未找到目的地地址';

  @override
  String get routeResultsTitle => '可用路线';

  @override
  String get routeDistance => '距离';

  @override
  String get routeDuration => '时长';

  @override
  String get routeNavigation => '导航详情';

  @override
  String get routeStartMunicipality => '起始城市';

  @override
  String get routeEnterMunicipality => '进入城市';

  @override
  String routeError(Object error) {
    return '错误：$error';
  }

  @override
  String get radioLanguageIt => '意大利语';

  @override
  String get radioLanguageEn => '英语';

  @override
  String get radioLanguageDe => '德语';

  @override
  String get radioLanguageCountryCh => '瑞士';

  @override
  String get radioLanguageEs => '西班牙语';

  @override
  String get radioLanguagePt => '葡萄牙语';

  @override
  String get radioLanguageSv => '瑞典语';

  @override
  String get radioLanguageVi => '越南语';

  @override
  String get radioLanguageCs => '捷克语';

  @override
  String get radioLanguagePl => '波兰语';

  @override
  String get radioLanguageFr => '法语';

  @override
  String get radioLanguageSr => '塞尔维亚语';

  @override
  String get radioLanguageUk => '乌克兰语';

  @override
  String get radioLanguageHi => '印地语';

  @override
  String get radioLanguageLt => '立陶宛语';

  @override
  String get radioLanguageRu => '俄语';

  @override
  String get radioLanguageZh => '中文';

  @override
  String get radioCountryOptionIt => '意大利';

  @override
  String get radioCountryOptionUs => '美国';

  @override
  String get radioCountryOptionGb => '英国';

  @override
  String get radioCountryOptionFr => '法国';

  @override
  String get radioCountryOptionEs => '西班牙';

  @override
  String get radioCountryOptionDe => '德国';

  @override
  String get radioCountryOptionCh => '瑞士';

  @override
  String get radioCountryOptionAt => '奥地利';

  @override
  String get radioCountryOptionBe => '比利时';

  @override
  String get radioCountryOptionNl => '荷兰';

  @override
  String get radioCountryOptionPt => '葡萄牙';

  @override
  String get radioCountryOptionBr => '巴西';

  @override
  String get radioCountryOptionAr => '阿根廷';

  @override
  String get radioCountryOptionMx => '墨西哥';

  @override
  String get radioCountryOptionCa => '加拿大';

  @override
  String get radioCountryOptionAu => '澳大利亚';

  @override
  String get radioCountryOptionIe => '爱尔兰';

  @override
  String get radioCountryOptionSe => '瑞典';

  @override
  String get radioCountryOptionPl => '波兰';

  @override
  String get radioCountryOptionJp => '日本';

  @override
  String get radioGenreOptionAll => '所有类型';

  @override
  String get radioGenreOptionNews => '新闻';

  @override
  String get radioGenreOptionMusic => '音乐';

  @override
  String get radioGenreOptionSport => '体育';

  @override
  String get radioGenreOptionTalk => '谈话与分析';

  @override
  String get radioGenreOptionPop => '流行音乐';

  @override
  String get radioGenreOptionRock => '摇滚';

  @override
  String get radioGenreOptionClassical => '古典音乐';

  @override
  String get radioGenreOptionJazz => '爵士乐';

  @override
  String get radioGenreOptionDance => '舞曲';

  @override
  String get radioGenreOptionBlues => '蓝调';

  @override
  String get radioGenreOptionCountry => '乡村音乐';

  @override
  String get radioGenreOptionHiphop => '嘻哈';

  @override
  String get radioGenreOptionElectronic => '电子音乐';

  @override
  String get radioGenreOptionLatin => '拉丁音乐';

  @override
  String get radioGenreOptionReggae => '雷鬼';

  @override
  String get radioGenreOptionMetal => '金属';

  @override
  String get radioGenreOptionFolk => '民谣';

  @override
  String get radioGenreOptionReligion => '宗教';

  @override
  String get radioGenreOptionLocal => '本地';

  @override
  String get radioGenreOptionCulture => '文化';

  @override
  String get radioGenreOptionOldies => '70 / 80 / 90 年代';

  @override
  String get radioGenreOptionKids => '儿童';

  @override
  String get radioGenreOptionAmbient => '氛围音乐';

  @override
  String get radioCommunityLanguageItalian => '意大利语';

  @override
  String get radioCommunityLanguageEnglish => '英语';

  @override
  String get radioCommunityLanguageSpanish => '西班牙语';

  @override
  String get radioCommunityLanguageFrench => '法语';

  @override
  String get radioCommunityLanguageGerman => '德语';

  @override
  String get radioCommunityLanguagePortuguese => '葡萄牙语';

  @override
  String get radioCommunityLanguageSwedish => '瑞典语';

  @override
  String get radioCommunityLanguageVietnamese => '越南语';

  @override
  String get radioCommunityLanguageCzech => '捷克语';

  @override
  String get radioCommunityLanguagePolish => '波兰语';

  @override
  String get radioCommunityLanguageSerbian => '塞尔维亚语';

  @override
  String get radioCommunityLanguageUkrainian => '乌克兰语';

  @override
  String get radioCommunityLanguageLithuanian => '立陶宛语';

  @override
  String get radioCommunityLanguageRussian => '俄语';

  @override
  String get radioCommunityLanguageChinese => '中文';

  @override
  String get radioCommunityLanguageHindi => '印地语';

  @override
  String routeDistanceMeters(int meters) {
    return '$meters 米';
  }

  @override
  String routeDistanceKilometers(String kilometers) {
    return '$kilometers 公里';
  }

  @override
  String routeDurationMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String routeDurationHoursMinutes(int hours, int minutes) {
    return '$hours 小时 $minutes 分钟';
  }

  @override
  String get cinemaTitle => '院线电影';

  @override
  String get cinemaNoMovies => '目前未找到电影。';

  @override
  String get cinemaError => '加载电影时出错。';

  @override
  String cinemaReleased(String date) {
    return '上映日期：$date';
  }

  @override
  String get cinemaOverviewLabel => '简介：';

  @override
  String get cinemaUpcomingReleases => '即将上映';

  @override
  String cinemaWillRelease(String date) {
    return '上映日期：$date';
  }

  @override
  String get cinemaOpenTrailer => '打开预告片';

  @override
  String get concertsArtist => '艺人、球队或活动';

  @override
  String get concertsAllCities => '留空以搜索目录中的所有城市';

  @override
  String get concertsDates => '按日期筛选';

  @override
  String get concertsFrom => '开始日期';

  @override
  String get concertsTo => '结束日期';

  @override
  String get concertsDay => '日';

  @override
  String get concertsMonth => '月';

  @override
  String get concertsYear => '年';

  @override
  String get concertsQueryRequired => '要搜索此目录中的所有活动，请输入城市或活动名称，或选择类别。';

  @override
  String get concertsCategory => '类别';

  @override
  String get concertsAllEvents => '所有活动';

  @override
  String get concertsTitle => '搜索演唱会和活动';

  @override
  String get concertsSearchHint => '输入城市（例如北京、上海）';

  @override
  String get concertsSearchLabel => '按城市搜索音乐会';

  @override
  String get concertsSearchTooltip => '搜索';

  @override
  String get concertsInitialText =>
      '国家选择当地的 Eventim/TicketOne 目录，其中可能包含国外活动。购买请前往售票网站，可能需要账户。';

  @override
  String get concertsEmpty => '没有符合筛选条件的演唱会。';

  @override
  String get concertsVenue => '演出地点：';

  @override
  String get concertsBuyTickets => '打开售票网站';

  @override
  String get podcastPlayedEpisodes => '已播放单集';

  @override
  String get podcastSelectDate => '选择日期';

  @override
  String get podcastNoDatesAvailable => '这些单集没有可用日期。';

  @override
  String get podcastChapters => '章节';

  @override
  String get podcastChaptersUnavailable => '此单集没有可用章节。';

  @override
  String get podcastUnplayed => '未播放单集';

  @override
  String get routeReadAction => '朗读路线';

  @override
  String get routeSaveAction => '保存到文档';

  @override
  String get routeOpenAction => '打开路线';

  @override
  String get routeAppleMapsAction => '地图';

  @override
  String get routeGoogleMapsAction => 'Google Maps';

  @override
  String get routeOpenError => '无法打开导航应用。';

  @override
  String get routeSaveSuccess => '路线已保存到文档';

  @override
  String get deleteItem => '删除';

  @override
  String get audiobookMp3Format => 'MP3 有声书（.mp3）';

  @override
  String get audiobookM4bFormat => 'M4B 有声书（.m4b）';

  @override
  String get exportCompleteTitle => '导出完成';

  @override
  String get exportCompleteMessage => '文件已成功创建。要保存到 Sonarpad 还是分享？';

  @override
  String get saveInSonarpad => '保存到 Sonarpad';

  @override
  String get exportSavedInSonarpad => '文件已保存到 Sonarpad 文档。';

  @override
  String get audiobookResumeTitle => '有声书制作已中断';

  @override
  String audiobookResumeMessage(int percent) {
    return '已生成 $percent% 的音频。要按原设置继续吗？';
  }

  @override
  String get audiobookRestart => '从头开始';

  @override
  String get audiobookAnnouncement => '每个分段开头的播报';

  @override
  String get audiobookAnnouncementNone => '不播报';

  @override
  String get audiobookAnnouncementTitle => '书名';

  @override
  String get audiobookAnnouncementTitleNumber => '书名 + 分段编号';

  @override
  String get audiobookAnnouncementFileName => '文件名';

  @override
  String get audiobookAnnouncementFileNameNumber => '文件名 + 分段编号';

  @override
  String audiobookAnnouncePart(String label, int number) {
    return '$label，第 $number 部分';
  }

  @override
  String get audiobookSplit => '拆分有声书';

  @override
  String audiobookPartCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 部分',
      one: '1 部分',
      zero: '不拆分',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPartsReady => '你可以一次保存或分享有声书的所有部分。';

  @override
  String get audiobookExportProgressTitle => '正在创建有声书';

  @override
  String get audiobookExportPreparing => '正在准备有声书...';

  @override
  String get audiobookExportGeneratingAudio => '正在生成音频';

  @override
  String get audiobookExportConvertingAudio => '正在进行最终音频转换...';

  @override
  String get audiobookExportFinalizing => '正在完成...';

  @override
  String get routeRecentRoutes => '最近路线';

  @override
  String get routeRecentRoutesEmpty => '没有最近路线';

  @override
  String routeNavigationFromTo(Object from, Object to, Object date) {
    return '从 $from 到 $to 的导航详情 - $date';
  }

  @override
  String get sortPodcastsAlphabetically => '按字母顺序排列播客';

  @override
  String get sortRadioFavoritesAlphabetically => '按字母顺序排列收藏';

  @override
  String get podcastsSortedAlphabetically => '播客已按字母顺序排列。';

  @override
  String get radioFavoritesSortedAlphabetically => '收藏的电台已按字母顺序排列。';

  @override
  String get settingsIncludeFootnotesInText => '在文本中包含脚注';

  @override
  String get settingsIncludeFootnotesInTextHint =>
      '对于支持的 EPUB 图书，在引用脚注的段落后立即显示相应注释。';

  @override
  String get documentFootnoteLabel => '脚注';

  @override
  String get settingsMultipleDocumentBookmarks => '允许文档使用多个书签';

  @override
  String get settingsMultipleDocumentBookmarksHint =>
      '关闭后，每个文档只保留一个书签。启用后，可以在同一文档中保存多个书签。';

  @override
  String get documentGoToBookmarkAction => '转到书签';

  @override
  String get documentChooseBookmarkTitle => '选择书签';

  @override
  String get documentDeleteBookmarkAction => '删除书签';

  @override
  String get documentKeepBookmarkTitle => '要保留哪个书签？';

  @override
  String get documentKeepBookmarkMessage => '已关闭多个书签。请选择一个要保留的书签，其他书签将被删除。';

  @override
  String documentBookmarkChoiceLabel(int order, int paragraph) {
    return '书签 $order，第 $paragraph 段';
  }

  @override
  String documentBookmarkChoiceLabelWithPreview(
    int order,
    int paragraph,
    String preview,
  ) {
    return '书签 $order，第 $paragraph 段。$preview';
  }

  @override
  String get settingsSonarTubePlayerActions => 'SonarTube 按钮和行为';

  @override
  String get settingsSonarTubeAutoplay => '自动播放';

  @override
  String get settingsSonarTubeAutoplayHint =>
      '视频或音轨结束后，如果有下一项，SonarTube 会自动播放下一项。';

  @override
  String get settingsVideoLandscapeFullscreen => '横屏全屏视频';

  @override
  String get settingsVideoLandscapeFullscreenHint =>
      '启用视频后，将以横屏全屏方式显示。仅音频广播不受影响。';

  @override
  String get settingsPodcastCacheTitle => '播客缓存';

  @override
  String get settingsPodcastCacheHint => '仅清除播客临时文件。订阅、历史记录和已导入音频不会被删除。';

  @override
  String settingsPodcastCacheSize(String size) {
    return '已用空间：$size';
  }

  @override
  String get clearPodcastCache => '清除播客缓存';

  @override
  String get confirmClearPodcastCacheTitle => '清除播客缓存？';

  @override
  String get confirmClearPodcastCacheMessage => '将删除播客临时文件。订阅和单集历史记录不会被删除。';

  @override
  String podcastCacheCleared(String size) {
    return '播客缓存已清除，释放 $size。';
  }

  @override
  String get podcastCacheEmpty => '播客缓存已经为空。';

  @override
  String get pharmacyFeatureTitle => '药品、保健用品和补充剂';

  @override
  String get pharmacyProductsSectionTitle => '保健用品和补充剂';

  @override
  String get pharmacyProductsLoadingTitle => '正在搜索保健用品和补充剂...';

  @override
  String get pharmacyProductsErrorTitle => '搜索保健用品和补充剂时出错';

  @override
  String get pharmacyProductsNoResultsTitle => '未找到保健用品或补充剂';

  @override
  String get mediaCutterTitle => '剪切媒体文件';

  @override
  String get mediaCutterInstruction1 => '打开音频或视频文件，播放并移动到希望剪切的位置。';

  @override
  String get mediaCutterInstruction2 => '暂停后按“分割”，然后在“要保存的片段”中删除不需要的片段，再按“保存”。';

  @override
  String get mediaCutterOpenFile => '打开媒体文件';

  @override
  String mediaCutterSelectedFile(String fileName) {
    return '已选文件：$fileName';
  }

  @override
  String get mediaCutterPosition => '剪切位置';

  @override
  String get mediaCutterPositionHint => '每次前进或后退 1 秒。';

  @override
  String get mediaCutterHideVideoPreview => '隐藏视频';

  @override
  String get mediaCutterVideoRotation => '视频旋转';

  @override
  String get mediaCutterVideoRotationNone => '不旋转';

  @override
  String get mediaCutterVideoRotationRight => '向右旋转';

  @override
  String get mediaCutterVideoRotationLeft => '向左旋转';

  @override
  String get mediaCutterVideoRotationUpsideDown => '旋转 180 度';

  @override
  String get mediaCutterVideoPreview => '视频预览';

  @override
  String get mediaCutterSplit => '分割';

  @override
  String get mediaCutterPartsTitle => '要保存的片段';

  @override
  String get mediaCutterPartsHint =>
      '轻点片段可试听。已删除的片段会从列表中消失，播放时会跳过，也不会被保存。音频效果只会在保存媒体时应用到整个片段。';

  @override
  String mediaCutterPartLabel(int index) {
    return '片段 $index';
  }

  @override
  String mediaCutterPartRange(String start, String end) {
    return '从 $start 到 $end';
  }

  @override
  String get mediaCutterSave => '保存';

  @override
  String get mediaCutterReady => '就绪。';

  @override
  String get mediaCutterUnsavedExitTitle => '文件未保存';

  @override
  String get mediaCutterUnsavedExitMessage => '文件尚未保存。确定要离开吗？';

  @override
  String get mediaCutterNoFile => '请先打开一个媒体文件。';

  @override
  String get mediaCutterInvalidSplitPoint => '请选择文件内部的位置，不能是开头或结尾。';

  @override
  String get mediaCutterSplitAlreadyExists => '此位置已经有分割点。';

  @override
  String mediaCutterSplitAdded(String position) {
    return '已在 $position 添加分割点。';
  }

  @override
  String get mediaCutterSaving => '正在处理...';

  @override
  String mediaCutterSaved(String fileName) {
    return '文件已保存：$fileName';
  }

  @override
  String mediaCutterLoadFailed(Object error) {
    return '无法打开文件：$error';
  }

  @override
  String mediaCutterSaveFailed(Object error) {
    return '保存失败：$error';
  }

  @override
  String get mediaCutterNoPartsToSave => '保存前至少保留一个片段。';

  @override
  String get mediaCutterRestoreDeletedPart => '恢复已删除片段';

  @override
  String get mediaCutterNoDeletedParts => '没有可恢复的已删除片段。';

  @override
  String get mediaCutterPartDeleteAction => '删除';

  @override
  String get mediaCutterPartTapHint => '双击可预览此片段。可使用“编辑片段”、“删除”或“调整效果”操作。';

  @override
  String mediaCutterPartDeleted(String start, String end) {
    return '已删除从 $start 到 $end 的片段。';
  }

  @override
  String mediaCutterPartRestored(String start, String end) {
    return '已恢复从 $start 到 $end 的片段。';
  }

  @override
  String get mediaCutterPartEffectsAction => '调整效果';

  @override
  String get mediaCutterPartEditAction => '编辑片段';

  @override
  String get mediaCutterPartEditDescription => '将片段开头或结尾移动 1 秒，然后试听编辑后的片段。';

  @override
  String mediaCutterPartAdjusted(String start, String end) {
    return '片段已编辑：从 $start 到 $end。';
  }

  @override
  String get mediaCutterPartEffectsTitle => '片段效果';

  @override
  String get mediaCutterPartEffectsDescription => '仅调整此片段的音量和效果。';

  @override
  String get mediaCutterPartVolumeLabel => '片段音量';

  @override
  String mediaCutterPartVolumeValue(int percent) {
    return '片段音量：$percent%';
  }

  @override
  String get mediaCutterPartEffect => '音频效果';

  @override
  String get mediaCutterPartEffectNone => '无效果';

  @override
  String get mediaCutterPartEffectEcho => '轻微回声';

  @override
  String get mediaCutterPartEffectEchoRoom => '房间回声';

  @override
  String get mediaCutterPartEffectEchoChamber => '回声室';

  @override
  String get mediaCutterPartEffectEchoCathedral => '大教堂回声';

  @override
  String get mediaCutterPartEffectLargeRoom => '大房间';

  @override
  String get mediaCutterPartEffectSmallRoom => '小房间';

  @override
  String get mediaCutterPartEffectBathroom => '浴室';

  @override
  String get mediaCutterPartEffectTunnel => '隧道';

  @override
  String get mediaCutterPartEffectRepeatEcho => '重复回声';

  @override
  String get mediaCutterPartEffectCorridor => '走廊';

  @override
  String get mediaCutterPartEffectDelay => '延迟';

  @override
  String get mediaCutterPartEffectReverb => '轻微混响';

  @override
  String get mediaCutterPartEffectChorus => '合唱';

  @override
  String get mediaCutterPartEffectPitchLow => '低音调';

  @override
  String get mediaCutterPartEffectPitchVeryLow => '极低音调';

  @override
  String get mediaCutterPartEffectPitchHigh => '高音调';

  @override
  String get mediaCutterPartEffectPitchVeryHigh => '极高音调';

  @override
  String get mediaCutterPartEffectRobot => '机器人声音';

  @override
  String get mediaCutterPartEffectSuperRobot => '超级机器人';

  @override
  String get mediaCutterPartEffectHelicopter => '直升机';

  @override
  String get mediaCutterPartEffectAlien => '外星人颤音';

  @override
  String get mediaCutterPartEffectBrightVoice => '清亮声音';

  @override
  String get mediaCutterPartEffectDarkVoice => '低沉声音';

  @override
  String get mediaCutterPartEffectGhost => '幽灵';

  @override
  String get mediaCutterPartEffectTelephone => '电话';

  @override
  String get mediaCutterPartEffectOldRadio => '老式收音机';

  @override
  String get mediaCutterPartEffectMegaphone => '扩音器';

  @override
  String get mediaCutterPartEffectUnderwater => '水下';

  @override
  String get mediaCutterPartEffectMonster => '怪物';

  @override
  String get mediaCutterPartEffectChipmunk => '花栗鼠';

  @override
  String get mediaCutterPartEffectDream => '梦境';

  @override
  String get mediaCutterPartEffectDistortion => '失真';

  @override
  String get mediaCutterPartEffectLoFi => '低保真';

  @override
  String get mediaCutterPartEffectReverseEcho => '反向回声';

  @override
  String get mediaCutterPartEffectFadeIn => '淡入';

  @override
  String get mediaCutterPartEffectFadeOut => '淡出';

  @override
  String get mediaCutterPartEffectAmountLabel => '效果强度';

  @override
  String mediaCutterPartEffectAmountValue(int percent) {
    return '效果强度：$percent%';
  }

  @override
  String get mediaCutterPartPreviewAction => '预览';

  @override
  String get mediaCutterPartEffectsSavedOnly => '预览使用所选音量。音频效果会在保存时应用。';

  @override
  String mediaCutterPartEffectsApplied(String start, String end) {
    return '已更新从 $start 到 $end 的片段效果。';
  }

  @override
  String mediaCutterPartEffectsSummary(int percent, String effect) {
    return '音量 $percent%，效果 $effect';
  }

  @override
  String get mediaCutterGuidedModeTitle => '引导式剪切';

  @override
  String get mediaCutterGuidedModeDescription => '适合初学者。选择起点和终点，试听剪切结果，然后应用。';

  @override
  String get mediaCutterAdvancedModeTitle => '高级剪切';

  @override
  String get mediaCutterAdvancedModeDescription =>
      '参考常见媒体编辑程序设计。可以将媒体文件分成多个片段，并删除不需要的部分。';

  @override
  String get mediaCutterChangeCutMode => '更改剪切类型';

  @override
  String get mediaCutterGuidedSetStart => '设置剪切起点';

  @override
  String get mediaCutterGuidedSetEnd => '设置剪切终点';

  @override
  String get mediaCutterGuidedApplyCut => '应用剪切';

  @override
  String get mediaCutterGuidedListenCut => '试听剪切';

  @override
  String get mediaCutterGuidedModifyCut => '编辑剪切';

  @override
  String get mediaCutterGuidedMoveStartBackOneSecond => '将剪切起点后退 1 秒';

  @override
  String get mediaCutterGuidedMoveStartForwardOneSecond => '将剪切起点前进 1 秒';

  @override
  String get mediaCutterGuidedMoveEndBackOneSecond => '将剪切终点后退 1 秒';

  @override
  String get mediaCutterGuidedMoveEndForwardOneSecond => '将剪切终点前进 1 秒';

  @override
  String get mediaCutterCutEditPrecisionLabel => '剪切编辑精度';

  @override
  String mediaCutterCutEditPrecisionValue(String value) {
    return '剪切编辑精度：$value';
  }

  @override
  String get mediaCutterCutEditStepOneSecond => '1 秒';

  @override
  String get mediaCutterCutEditStepHalfSecond => '0.5 秒';

  @override
  String get mediaCutterCutEditStepQuarterSecond => '0.25 秒';

  @override
  String get mediaCutterCutEditStepTenthSecond => '0.10 秒';

  @override
  String mediaCutterMoveStartBackBy(String value) {
    return '将剪切起点后退 $value';
  }

  @override
  String mediaCutterMoveStartForwardBy(String value) {
    return '将剪切起点前进 $value';
  }

  @override
  String mediaCutterMoveEndBackBy(String value) {
    return '将剪切终点后退 $value';
  }

  @override
  String mediaCutterMoveEndForwardBy(String value) {
    return '将剪切终点前进 $value';
  }

  @override
  String mediaCutterGuidedCutAdjusted(String start, String end) {
    return '剪切已更改：从 $start 到 $end。';
  }

  @override
  String get mediaCutterGuidedNoCut => '没有剪切';

  @override
  String get mediaCutterGuidedEffectsAction => '调整文件效果';

  @override
  String get mediaCutterGuidedEffectsDescription => '调整整个结果文件的音量和效果。';

  @override
  String get mediaCutterGuidedFileTapHint => '双击可播放结果文件。使用“调整文件效果”可将效果应用到整个文件。';

  @override
  String mediaCutterGuidedStartSet(String start) {
    return '剪切起点已设为 $start。';
  }

  @override
  String mediaCutterGuidedEndSet(String start, String end) {
    return '剪切终点已设为 $end。剪切范围从 $start 到 $end。';
  }

  @override
  String mediaCutterGuidedCutApplied(String start, String end) {
    return '已应用从 $start 到 $end 的剪切。';
  }

  @override
  String get mediaCutterGuidedNeedStartEnd => '请先设置剪切起点和终点。';

  @override
  String mediaCutterGuidedCutSummary(String start, String end) {
    return '剪切范围：$start 到 $end';
  }

  @override
  String mediaCutterGuidedMultipleCutSummary(int count, String cuts) {
    return '$count 个剪切：$cuts';
  }

  @override
  String get mediaCutterGuidedPendingCutExitMessage =>
      '你有一个尚未应用的引导式剪切。要在不保留它的情况下离开吗？';

  @override
  String mediaCutterSplitAddedAnnouncement(int partNumber) {
    return '已添加分割点。已添加片段 $partNumber。';
  }

  @override
  String get newsAddCommunitySource => '将新闻来源添加到 Sonarpad 社区';

  @override
  String get newsBrowseCommunitySources => '社区新闻来源';

  @override
  String get newsAddCommunityInstructions =>
      '输入来源标题以及 RSS 源网址或网站网址。Sonarpad 会使用所选新闻语言；如果输入的是网站网址，还会尝试自动查找订阅源。';

  @override
  String get newsCommunitySourceName => '来源标题';

  @override
  String get newsCommunitySourceUrl => 'RSS 源或网站网址';

  @override
  String get newsCommunitySubmit => '检查并添加';

  @override
  String get newsCommunityChecking => '正在检查订阅源或网站...';

  @override
  String get newsCommunityMissingFields => '请输入标题以及订阅源或网站网址。';

  @override
  String get newsCommunityAdded => '新闻来源已成功添加到 Sonarpad 社区。';

  @override
  String newsCommunityAddError(Object error) {
    return '添加新闻来源时出错：$error';
  }

  @override
  String newsCommunitySelectedLanguage(Object language) {
    return '所选语言：$language';
  }

  @override
  String get newsCommunitySourcesTitle => '社区新闻来源';

  @override
  String get searchDocuments => '搜索文档';

  @override
  String get searchSonarpadCommunitySources => '搜索 Sonarpad 社区新闻来源';

  @override
  String get newsCommunitySourcesEmpty => '此语言暂无社区新闻来源。';

  @override
  String newsCommunitySourcesError(Object error) {
    return '加载社区新闻来源时出错：$error';
  }

  @override
  String newsCommunitySourceAddedToLibrary(Object name) {
    return '已将 $name 添加到你的新闻资料库。';
  }

  @override
  String newsCommunityAddToLibraryError(Object error) {
    return '添加到资料库时出错：$error';
  }

  @override
  String get newsCommunitySourceTapHint => '轻点可将其添加到你的新闻资料库。';

  @override
  String get developerModeEnabled => '开发者模式已启用。';

  @override
  String get developerModeDisabled => '开发者模式已关闭。';

  @override
  String get developerSectionTitle => '开发者';

  @override
  String get developerUseExperimentalFlutterRenderer => '使用实验性 Flutter 渲染器';

  @override
  String get developerUseExperimentalFlutterRendererHint =>
      '暂时停用 UIKit，以比较 VoiceOver 在纯 Flutter 下的表现。';

  @override
  String get letterJumpSelectLetter => '选择字母';

  @override
  String get letterJumpSelected => '已选择';

  @override
  String get settingsToggleOn => '开启';

  @override
  String get settingsToggleOff => '关闭';

  @override
  String get radioDirectoryLoading => '正在更新广播国家/地区和语言...';

  @override
  String get recentRadios => '最近电台';

  @override
  String get radioNextPage => '下一页';

  @override
  String radioPageOf(Object current, Object total) {
    return '第 $current 页，共 $total 页';
  }

  @override
  String radioPageCurrent(Object current) {
    return '第 $current 页';
  }

  @override
  String get radioNoResultsWithQuery => '未找到电台。请尝试只输入电台名称，不要输入类型，或更改语言/国家地区。';

  @override
  String get radioNoResultsGeneric => '未找到电台。请尝试其他语言、国家/地区或类型。';

  @override
  String radioSearchRawError(Object error) {
    return '电台搜索错误：$error';
  }

  @override
  String get radioBrowserConnectionError => '连接 Radio Browser 时出错。请稍后重试。';

  @override
  String get documentIndexLoadingMessage => '正在加载目录...请稍候。';

  @override
  String get documentIndexUnavailableMessage => '此 EPUB 没有可用目录。';

  @override
  String mediaCutterVolumeSummary(Object percent) {
    return '音量 $percent%';
  }

  @override
  String mediaCutterDurationSummary(Object duration) {
    return '时长 $duration';
  }

  @override
  String get mediaCutterDurationHourOne => '小时';

  @override
  String get mediaCutterDurationHourFew => '小时';

  @override
  String get mediaCutterDurationHourMany => '小时';

  @override
  String get mediaCutterDurationMinuteOne => '分钟';

  @override
  String get mediaCutterDurationMinuteFew => '分钟';

  @override
  String get mediaCutterDurationMinuteMany => '分钟';

  @override
  String get mediaCutterDurationSecondOne => '秒';

  @override
  String get mediaCutterDurationSecondFew => '秒';

  @override
  String get mediaCutterDurationSecondMany => '秒';

  @override
  String get mediaCutterDurationAnd => '和';

  @override
  String mediaCutterSeekStepButton(Object step) {
    return '调整媒体文件移动步长：$step';
  }

  @override
  String get mediaCutterSeekStepTitle => '媒体文件移动步长';

  @override
  String mediaCutterSeekStepSelected(Object step) {
    return '媒体文件移动步长已设为 $step。';
  }

  @override
  String get mediaCutterPartEffectBackwards => '倒放';

  @override
  String get mediaCutterPartEffectTalkingGuitar => '会说话的吉他';

  @override
  String get mediaCutterPartEffectMosquito => '蚊子';

  @override
  String get mediaCutterPartEffectOneOfMany => '一个声音，多位歌手';

  @override
  String get mediaCutterPartEffectOrganVocoder => '会说话的风琴';

  @override
  String get mediaCutterPartEffectWarped => '扭曲';

  @override
  String get mediaCutterPartEffectSwirling => '立体声旋涡';

  @override
  String get mediaCutterPartEffectVader => '电影感低沉声音';

  @override
  String get mediaCutterPartEffectMetallic => '金属音';

  @override
  String get mediaCutterPartEffectSongbird => '鸣禽';

  @override
  String get mediaCutterPartEffectExterminator => '灭绝者';

  @override
  String get mediaCutterPartEffectRainAndThunder => '雨声与雷声';

  @override
  String get mediaCutterPartEffectJungle => '丛林';

  @override
  String get mediaCutterPartEffectCrowd => '人群';

  @override
  String get mediaCutterPartEffectSlotMachines => '老虎机';

  @override
  String get mediaCutterPartEffectTraffic => '交通噪声';

  @override
  String get mediaCutterPartEffectSpaceship => '宇宙飞船';

  @override
  String get mediaCutterPartEffectCricket => '蟋蟀';

  @override
  String get mediaCutterPartEffectSiren => '警报器';

  @override
  String get mediaCutterPartEffectSleighBells => '雪橇铃';

  @override
  String get mediaCutterPartEffectDj => 'DJ 刮碟';

  @override
  String get mediaCutterPartEffectApplause => '掌声';

  @override
  String get mediaCutterPartEffectBadMelody => '跑调旋律';

  @override
  String get mediaCutterPartEffectBadHarmony => '不协和和声';

  @override
  String get mediaCutterPartEffectWarmVoice => '温暖声音';

  @override
  String get mediaCutterPartEffectTurtle => '乌龟';

  @override
  String get mediaCutterPartEffectHaunting => '阴森';

  @override
  String get radioPreviousPage => '上一页';

  @override
  String get noRecentRadios => '没有最近电台。';

  @override
  String get radioBrowseByCity => '按城市浏览';

  @override
  String get radioCityInputHint => '输入城市名称...';

  @override
  String get openItem => '打开';

  @override
  String get clearSearch => '清除搜索';

  @override
  String get clearText => '清除文本';

  @override
  String clearedTextAnnouncement(String value) {
    return '已删除$value。';
  }

  @override
  String get textDeletedAnnouncement => '文本已删除。';

  @override
  String get fileTypeLabel => '文件';

  @override
  String get cinemaTrailerLoading => '正在加载预告片';

  @override
  String get cinemaNoTrailer => '此电影没有可用预告片';

  @override
  String get radioScheduleHours => '小时';

  @override
  String get radioScheduleSelectHours => '选择小时';

  @override
  String get radioScheduleMinutes => '分钟';

  @override
  String get radioScheduleSelectMinutes => '选择分钟';

  @override
  String radioScheduleLabeledValue(Object label, Object value) {
    return '$label：$value';
  }

  @override
  String get radioScheduleStopCurrentFirst => '安排新录制前，请先停止当前录制。';

  @override
  String get radioScheduleStartTime => '开始时间';

  @override
  String get radioScheduleEndTime => '结束时间';

  @override
  String get radioScheduleDialogTitle => '安排录制';

  @override
  String get radioScheduleOpenRequirement =>
      '在你浏览 Sonarpad 的其他屏幕时，计划录制仍会继续工作。Sonarpad 必须保持打开；如果应用被关闭或被系统挂起，则无法保证录制会按时开始。';

  @override
  String radioScheduleStartTimeValue(Object time) {
    return '开始时间：$time';
  }

  @override
  String radioScheduleEndTimeValue(Object time) {
    return '结束时间：$time';
  }

  @override
  String get radioScheduleOptionalTitle => '可选标题';

  @override
  String get radioScheduleTitleHint => '留空则使用广播或电视名称';

  @override
  String get radioScheduleAction => '安排';

  @override
  String radioScheduledRecordingRange(Object start, Object end) {
    return '计划录制：$start - $end。';
  }

  @override
  String get radioScheduledRecordingAlreadyActive => '计划录制未开始：当前已有其他录制正在进行。';

  @override
  String get radioScheduledRecordingStarted => '计划录制已开始。';

  @override
  String radioScheduledRecordingError(Object error) {
    return '计划录制错误：$error';
  }

  @override
  String get radioScheduledRecordingSaved => '计划录制已保存。';

  @override
  String radioScheduledRecordingSaveError(Object error) {
    return '保存计划录制时出错：$error';
  }

  @override
  String get radioScheduledRecordingCancelled => '计划录制已取消。';

  @override
  String radioScheduledRecordingRangeWithTitle(
    Object start,
    Object end,
    Object title,
  ) {
    return '计划录制：$start - $end。标题：$title。';
  }

  @override
  String get radioScheduleCancelAction => '取消计划录制';

  @override
  String get radioLanguageTr => '土耳其语';

  @override
  String get radioCountryOptionTr => '土耳其';

  @override
  String get radioCommunityLanguageTurkish => '土耳其语';

  @override
  String get simplifiedChineseLanguageName => '简体中文';

  @override
  String get chinaCountryName => '中国';

  @override
  String get technicalErrorGeneric => '技术错误。请重试。';

  @override
  String get onlineVideoPreparationFailed => '无法准备视频。';

  @override
  String cinemaTrailerTitle(String title) {
    return '预告片：$title';
  }

  @override
  String mediaCutterExportPartProgress(int index, int total) {
    return '第 $index/$total 部分';
  }

  @override
  String get mediaCutterExportFinalVerification => '最终验证';

  @override
  String get mediaCutterExportMergeParts => '合并片段';

  @override
  String get mediaCutterExportFileCheck => '检查文件';

  @override
  String get mediaCutterExportPublishing => '发布';

  @override
  String get mediaCutterExportCompletion => '完成';

  @override
  String get mediaCutterAddTrack => '添加新音轨';

  @override
  String get mediaCutterChooseAudioTrack => '选择音频文件';

  @override
  String mediaCutterAddedTrackSelected(String name) {
    return '已选择音频文件：$name';
  }

  @override
  String get mediaCutterOriginalTrackVolume => '原始音轨音量';

  @override
  String get mediaCutterNewTrackVolume => '新音轨音量';

  @override
  String get mediaCutterLoopNewTrack => '循环播放新音轨';

  @override
  String get mediaCutterPreviewNewTrack => '试听';

  @override
  String get mediaCutterFinalizeTrack => '完成';

  @override
  String mediaCutterAddedTrackApplied(String name) {
    return '已添加新音轨：$name';
  }

  @override
  String get mediaCutterAddedTrackInvalidAudio => '所选文件不包含有效的音频轨道。';

  @override
  String get mediaCutterAddedTrackPreviewPreparing => '正在准备试听…';

  @override
  String get mediaCutterAddedTrackPreviewFailed => '无法创建试听。';

  @override
  String get mediaCutterMixingAddedTrack => '正在混合新音轨';

  @override
  String get podcastImportIntoMediaCutter => '导入到剪切媒体文件';

  @override
  String get preserveMedia => '保存内容';

  @override
  String get preserveMediaSaving => '正在保存内容…';

  @override
  String get preserveMediaSaved => '内容已保存到 Sonarpad 文档。';

  @override
  String get preserveMediaError => '无法保存内容。';

  @override
  String get mediaProcessingCompleted => '处理完成。';

  @override
  String get saveInSonarpadDocuments => '保存到 Sonarpad 文档';

  @override
  String get mediaCutterProcess => '处理';

  @override
  String get sonarTubeGoToChannel => '前往频道';

  @override
  String get sonarTubeViewComments => '查看评论';

  @override
  String get sonarTubeComments => '评论';

  @override
  String get sonarTubeNoComments => '暂无评论。';

  @override
  String get sonarTubeLoadMoreComments => '加载更多评论';

  @override
  String get sonarTubeTranscribeVideo => '转录视频';

  @override
  String get sonarTubeTranscript => '转录文本';

  @override
  String get sonarTubeNoTranscript => '此视频没有可用的转录文本。';

  @override
  String get sonarTubeCopyTranscript => '复制转录文本';

  @override
  String get sonarTubeTranscriptCopied => '转录文本已复制到剪贴板';

  @override
  String get sonarTubeTranscriptSavedInDocuments => '转录文本已保存到“文档”。';

  @override
  String get copyToClipboard => '复制到剪贴板';

  @override
  String get textCopiedToClipboard => '文本已复制到剪贴板';

  @override
  String get protectDocumentWithPassword => '使用密码保护';

  @override
  String get removeDocumentPasswordProtection => '移除密码保护';

  @override
  String get documentPassword => '密码';

  @override
  String get confirmDocumentPassword => '确认密码';

  @override
  String get chooseDocumentPassword => '请输入并确认密码。打开或共享此文档前将要求输入该密码。';

  @override
  String get enterCurrentDocumentPassword => '请输入当前密码以移除保护。';

  @override
  String get documentPasswordRequired => '请输入密码。';

  @override
  String get documentPasswordsDoNotMatch => '两次输入的密码不一致。';

  @override
  String get incorrectDocumentPassword => '密码不正确。';

  @override
  String get documentPasswordProtectionEnabled => '已启用密码保护。';

  @override
  String get documentPasswordProtectionRemoved => '已移除密码保护。';

  @override
  String get documentPasswordRequiredTitle => '需要密码';

  @override
  String get enterDocumentPasswordToShare => '此文档受密码保护。请输入密码以继续共享。';

  @override
  String get enterDocumentPasswordToOpen => '此文档受密码保护。请输入密码以打开文档。';

  @override
  String get documentPasswordProtectedStatus => '受密码保护';

  @override
  String get rename => '重命名';

  @override
  String get renameRecording => '重命名录制内容';

  @override
  String get newRecordingName => '录制内容的新名称';

  @override
  String get recordingCannotRenameWhileInProgress => '正在进行的录制无法重命名。';

  @override
  String get recordingNameAlreadyExists => '已存在同名录制内容。';

  @override
  String get renameDocument => '重命名文档';

  @override
  String get newDocumentName => '新文档名称';

  @override
  String get documentNameAlreadyExists => '已存在同名文档。';

  @override
  String get recordingExitPrompt => '正在录制。要停止录制还是继续录制？';

  @override
  String get continueRecording => '继续录制';

  @override
  String get settingsShowOnlyMultilingualEdgeVoices => '仅显示多语言语音';

  @override
  String get weatherAirQuality => '空气质量';

  @override
  String get weatherAirQualityGood => '良好';

  @override
  String get weatherAirQualityFair => '尚可';

  @override
  String get weatherAirQualityModerate => '中等';

  @override
  String get weatherAirQualityPoor => '较差';

  @override
  String get weatherAirQualityVeryPoor => '很差';

  @override
  String get weatherAirQualityExtremelyPoor => '极差';

  @override
  String get sonarpadAudiodescriptionsTitle => 'Sonarpad 音频描述';

  @override
  String get sonarpadAudiodescriptionsAll => '所有 Sonarpad 音频描述';

  @override
  String get sonarpadAudiodescriptionsSearchHint => '搜索电影、剧集或单集';

  @override
  String get sortBy => '排序方式';

  @override
  String get sortAlphabetical => '按字母顺序';

  @override
  String get sortChronological => '按时间顺序';

  @override
  String get contentUnavailable => '内容不可用。';

  @override
  String get downloadUnavailable => '下载不可用。';

  @override
  String get sonarTubeChannelPlaylists => '播放列表';

  @override
  String get sonarTubeChannelShorts => 'Shorts';

  @override
  String sonarTubeVideoCount(int count) {
    return '$count 个视频';
  }

  @override
  String get sonarTubeViewDescription => '查看说明';

  @override
  String get sonarTubeDescription => '说明';

  @override
  String get sonarTubeNoDescription => '此视频没有可用的说明。';

  @override
  String get pyannoteTestTitle => '移动版 pyannote 测试';

  @override
  String get pyannoteTestInstructions =>
      '此测试使用与 Windows 相同的 pyannote ONNX 模型。首次比较请使用前 2 分钟的快速测试。';

  @override
  String get pyannoteQuickTest => 'pyannote 快速测试：前 2 分钟';

  @override
  String get pyannoteFullTest => 'pyannote 完整测试：整个文件';

  @override
  String get pyannoteShareArtifacts => '共享标准 WAV 和移动端 JSON 结果';

  @override
  String get pyannoteInitialStatus => '请选择音频或视频文件。首次比较请使用快速测试。';

  @override
  String get pyannotePreparingQuick => '正在准备前 2 分钟的快速测试...';

  @override
  String get pyannotePreparingFull => '正在准备完整测试...';

  @override
  String get pyannoteCompletedStatus =>
      '移动端测试已完成。请共享 WAV 和 JSON，并在 Windows 测试中使用同一个 WAV。';

  @override
  String get pyannoteFilesUnavailable => '上一次测试的文件已不可用。';

  @override
  String get pyannoteFailure => 'pyannote 测试失败。';

  @override
  String get pyannoteShareText =>
      'Sonarpad：移动版 pyannote 一致性测试。Windows 测试也请使用随附的标准 WAV。';

  @override
  String get pyannoteShareSubject => 'Sonarpad pyannote 测试';

  @override
  String get pyannoteBenchmark10Min => 'pyannote 基准测试：前 10 分钟';

  @override
  String get pyannoteBenchmarkPreparing => '正在对前 10 分钟运行 pyannote 基准测试...';

  @override
  String get pyannoteBenchmarkCompleted => '基准测试已完成。详细结果已记录到 Sonarpad 日志中。';

  @override
  String get pyannoteCandidateValidation5x10m => '在五个 10 分钟片段上验证步长 2 + 0.35 填充';

  @override
  String get pyannoteCandidateValidationPreparing =>
      '正在对影片的五个片段运行 pyannote 验证...';

  @override
  String get pyannoteCandidateValidationPassed =>
      '验证完成：步长 2 + 0.35 填充通过安全标准。详情请查看 Sonarpad 日志。';

  @override
  String get pyannoteCandidateValidationFailed =>
      '验证完成：步长 2 + 0.35 填充未通过全部安全标准。详情请查看 Sonarpad 日志。';

  @override
  String get pyannoteXnnpackBenchmark10Min => 'CPU 与 XNNPACK 基准测试：前 10 分钟';

  @override
  String get pyannoteXnnpackBenchmarkPreparing =>
      '正在比较前 10 分钟的 CPU 与 XNNPACK...';

  @override
  String get pyannoteXnnpackBenchmarkCompleted =>
      'CPU 与 XNNPACK 基准测试完成。请查看日志中的一致性和速度结果。';

  @override
  String get audioDescriptionCreateAiTitle => '使用 AI 创建音频描述';

  @override
  String get audioDescriptionChooseVideo => '选择视频';

  @override
  String get audioDescriptionAiService => 'AI 服务';

  @override
  String get audioDescriptionUseGeminiKey => '使用 Gemini API 密钥';

  @override
  String get audioDescriptionUseSonarpadAi => '使用 Sonarpad AI 服务';

  @override
  String get audioDescriptionGeminiApiKey => 'Gemini API 密钥';

  @override
  String get audioDescriptionGeminiModel => 'Gemini 模型';

  @override
  String get audioDescriptionRefreshModels => '刷新模型列表';

  @override
  String get audioDescriptionRefreshingModels => '正在刷新模型...';

  @override
  String get audioDescriptionSonarpadCode => 'Sonarpad AI 个人代码';

  @override
  String get audioDescriptionActivateSonarpad => '激活 / 验证 Sonarpad AI';

  @override
  String get audioDescriptionActivatingSonarpad => '正在激活 Sonarpad AI...';

  @override
  String get audioDescriptionServerManagedModel => '由 Sonarpad AI 服务管理';

  @override
  String get audioDescriptionLanguage => '音频描述语言';

  @override
  String get audioDescriptionCustomInstructions =>
      '给 Gemini 的指示（可选）。例如，重点描述服装，或使用更简单的语言。';

  @override
  String get audioDescriptionDetailLevel => '详细程度';

  @override
  String get audioDescriptionDetailConcise => '简短';

  @override
  String get audioDescriptionDetailNormal => '普通';

  @override
  String get audioDescriptionDetailDetailed => '详细';

  @override
  String get audioDescriptionDetailIntensive => '密集';

  @override
  String get audioDescriptionExtendedPauses => '当描述无法放入静音间隙时启用延长暂停';

  @override
  String get audioDescriptionRecognizeCharacters => '尝试识别角色并使用其姓名';

  @override
  String get audioDescriptionMp3Bitrate => 'MP3 比特率';

  @override
  String get audioDescriptionSourceVolume => '影片音量';

  @override
  String get audioDescriptionSourceVolumeHint =>
      '调整影片的基础音量。播放音频描述时，影片音量仍会自动进一步降低。';

  @override
  String get audioDescriptionAudioNormal => '正常';

  @override
  String get audioDescriptionMixPreview => '试听影片与旁白';

  @override
  String get audioDescriptionMixPreviewPreparing => '正在准备音频试听';

  @override
  String get audioDescriptionMixPreviewStop => '停止音频试听';

  @override
  String get audioDescriptionMixPreviewPhrase => '这是自动降低原声音量的音频描述试听。';

  @override
  String get audioDescriptionMixPreviewHint =>
      '调整音量后，会自动播放一段影片试听，配合所选语音，并在旁白期间自动降低影片音量。';

  @override
  String get audioDescriptionSaveProject => '同时保存项目以便以后编辑';

  @override
  String get audioDescriptionCreate => '创建音频描述';

  @override
  String get audioDescriptionVoiceTesting => '正在测试语音...';

  @override
  String get audioDescriptionApiKeyRequired => '请输入 Gemini API 密钥。';

  @override
  String get audioDescriptionModelsUpdated => 'Gemini 模型列表已更新。';

  @override
  String get audioDescriptionModelsError => '无法刷新 Gemini 模型列表。';

  @override
  String get audioDescriptionSonarpadCodeRequired => '请输入你的 Sonarpad AI 个人代码。';

  @override
  String get audioDescriptionSonarpadActivated => 'Sonarpad AI 已在此设备上激活。';

  @override
  String get audioDescriptionSonarpadActivationError => '无法激活或验证 Sonarpad AI。';

  @override
  String get audioDescriptionSonarpadDeviceLimitReached =>
      '已达到此 Sonarpad AI 代码可关联的最大设备数量。请移除一个已关联的设备，或联系支持人员。';

  @override
  String get audioDescriptionSonarpadBalance => 'Sonarpad AI 余额';

  @override
  String get audioDescriptionSonarpadBalanceUnavailable => '余额不可用。';

  @override
  String get audioDescriptionSonarpadInsufficientCredit =>
      '余额不足。请为你的 API 密钥充值，以继续为内容生成音频描述。';

  @override
  String get audioDescriptionEdgeVoiceReady => '所选 Edge 语音可用。';

  @override
  String get audioDescriptionChooseVideoFirst => '请先选择视频文件。';

  @override
  String get audioDescriptionStagePreparing => '正在准备视频...';

  @override
  String get audioDescriptionStageDialogue => '正在使用 pyannote 检测对话...';

  @override
  String get audioDescriptionStageVideo => '正在准备视频片段...';

  @override
  String get audioDescriptionStageGemini => '正在使用 AI 生成音频描述...';

  @override
  String get audioDescriptionStageTts => '正在创建语音...';

  @override
  String get audioDescriptionStageMixing => '正在创建带音频描述的 MP3...';

  @override
  String get audioDescriptionCompleted => '音频描述已完成。';

  @override
  String get audioDescriptionCancelled => '已取消创建音频描述。';

  @override
  String get audioDescriptionCancelling => '正在取消...';

  @override
  String get audioDescriptionGenerationFailed => '创建音频描述失败。';

  @override
  String get audioDescriptionGetGeminiKey => '获取 Gemini API 密钥';

  @override
  String get audioDescriptionKeepCharacterCatalog => '保存并更新角色目录：适合连续剧';

  @override
  String get audioDescriptionCharacterCatalogChoose => '选择已保存的角色目录';

  @override
  String get audioDescriptionCharacterCatalogNew => '新建目录';

  @override
  String get audioDescriptionCharacterCatalogNameTitle => '角色目录';

  @override
  String get audioDescriptionCharacterCatalogNamePrompt => '要如何命名角色目录？';

  @override
  String get audioDescriptionCharacterCatalogNameError => '请输入角色目录名称。';

  @override
  String get audioDescriptionCharacterCatalogSaved => '角色目录已更新。';

  @override
  String get audioDescriptionCharacterCatalogSaveWarning =>
      '音频描述已创建，但无法保存角色目录：';

  @override
  String get audioDescriptionRecognizeScreenText => '识别重要的屏幕文字并纳入音频描述';

  @override
  String get audioDescriptionHighDemandTitle => 'AI 服务繁忙';

  @override
  String get audioDescriptionHighDemandMessage => '多次尝试后 AI 服务仍不可用。是否继续等待并重试？';

  @override
  String get audioDescriptionContinueWaiting => '继续等待';

  @override
  String get audioDescriptionStopGeneration => '停止';

  @override
  String get audioDescriptionQuotaTitle => 'Gemini 配额已用尽';

  @override
  String get audioDescriptionQuotaMessage =>
      '当前 Gemini 模型的配额已用尽。你可以选择其他模型、继续等待或停止。';

  @override
  String get audioDescriptionSwitchModel => '选择其他模型';

  @override
  String get audioDescriptionOverlapTitle => '最终备用方案';

  @override
  String get audioDescriptionOverlapMessage =>
      '生成的描述都无法安全放入无对白区间。是否使用最终备用方案，允许旁白可能覆盖对白？此功能绝不会自动启用。';

  @override
  String get audioDescriptionAllowOverlap => '使用最终备用方案';

  @override
  String get audioDescriptionResumeTitle => '发现之前的音频描述任务';

  @override
  String get audioDescriptionResumeMessage =>
      'Sonarpad 找到兼容的检查点。要从上次完成的片段继续，还是从头开始？';

  @override
  String get audioDescriptionResume => '继续';

  @override
  String get audioDescriptionRestart => '重新开始';

  @override
  String get audioDescriptionStageBriefRetry => '正在使用简短描述重新分析...';

  @override
  String get audioDescriptionBriefRetryTitle => '使用简短描述重试';

  @override
  String get audioDescriptionBriefRetryMessage =>
      '生成的描述都无法安全放入无对白片段。在允许旁白覆盖对白之前，是否使用非常简短的描述重新分析一次？';

  @override
  String get audioDescriptionRetryBrief => '以简短模式重试';

  @override
  String audioDescriptionProjectEditorDescriptionOption(
    String index,
    String time,
    String text,
  ) {
    return '$index. $time s. $text';
  }

  @override
  String audioDescriptionLanguageCountry(String language, String country) {
    return '$language ($country)';
  }

  @override
  String get audioDescriptionCancelConfirmation => '确定要取消创建音频描述吗？';

  @override
  String get audioDescriptionEditProject => '编辑现有项目';

  @override
  String get audioDescriptionFindProject => '搜索 Sonarpad 文档';

  @override
  String get audioDescriptionBrowseProject => '浏览…';

  @override
  String get audioDescriptionNoSavedProjects => '在 Sonarpad 文档中未找到项目。';

  @override
  String get audioDescriptionContinueAi => '继续 AI 音频描述';

  @override
  String get audioDescriptionNoCheckpoint => '未找到此视频未完成的音频描述。请选择之前使用的原始视频。';

  @override
  String get sonarTubeSaveFormatPrompt => '选择保存格式';

  @override
  String get sonarTubeSaveAsMp4 => '保存为 MP4';

  @override
  String get sonarTubeSaveAsMp3 => '保存为 MP3';

  @override
  String get developerReportText => '问题描述';

  @override
  String get audioDescriptionCreateVideoOutput => '将音频描述保存到视频中';

  @override
  String get audioDescriptionLoadCharacterCatalog => '加载角色目录';

  @override
  String get audioDescriptionImportCharacterCatalog => '从文件导入目录';

  @override
  String get audioDescriptionCharacterCatalogLoaded => '角色目录已加载。';

  @override
  String get audioDescriptionCreateWithAi => '使用 AI 创建音频描述';

  @override
  String get settingsHomeCustomization => '自定义主屏幕';

  @override
  String get settingsHomeCustomizationHint => '选择要显示的项目；关闭分类后还可调整顺序。';

  @override
  String get homeCategories => '分类';

  @override
  String get homeCategoriesHint => '将主屏幕项目按分类分组。';

  @override
  String get homeVisibleItems => '可见项目';

  @override
  String get homeReorderItems => '重新排序项目';

  @override
  String get homeResetDefaults => '恢复默认设置';

  @override
  String get homeResetDefaultsConfirmTitle => '恢复主屏幕？';

  @override
  String get homeResetDefaultsConfirmMessage => '所有可用功能将重新显示，分类将启用，自定义排序将被清除。';

  @override
  String get homeResetDefaultsDone => '主屏幕已恢复为默认设置。';

  @override
  String get homeReorderTitle => '重新排序主屏幕';

  @override
  String get homeMoveItem => '移动项目';

  @override
  String get homeDigitalLibrary => '数字图书馆';

  @override
  String get homeTv => '电视';

  @override
  String get homeRaiPlay => 'RaiPlay';

  @override
  String get homeLa7Play => 'LA7 Play';

  @override
  String get homeRaiPlaySound => 'RaiPlay Sound';

  @override
  String get homeOpeningHours => '营业时间';

  @override
  String get homeDirectory => '搜索地点和商家';

  @override
  String get treccaniTitle => '特雷卡尼百科全书';

  @override
  String get treccaniSearchLabel => '搜索特雷卡尼百科全书';

  @override
  String get treccaniNoResults => '未找到特雷卡尼词条';

  @override
  String get treccaniWholeEntry => '完整词条';

  @override
  String get joinMediaTitle => '合并媒体文件';

  @override
  String get joinMediaDescription => '添加两个或更多音频或视频文件，选择顺序和输出格式，然后合并为一个文件。';

  @override
  String get joinMediaAddFiles => '添加媒体文件';

  @override
  String get joinMediaLoadingFiles => '正在检查所选文件…';

  @override
  String get joinMediaFilesTitle => '要合并的文件';

  @override
  String get joinMediaNoFiles => '尚未添加文件。';

  @override
  String get joinMediaVideoLabel => '视频';

  @override
  String get joinMediaAudioLabel => '音频';

  @override
  String get joinMediaActionsHint => '可用操作：上移、下移、移除。';

  @override
  String get joinMediaRemove => '移除';

  @override
  String get joinMediaOutputMp4 => '输出格式：MP4。纯音频项目使用黑色视频画面；无音频的视频会加入静音轨道。';

  @override
  String get joinMediaOutputMp3 => '输出格式：MP3。';

  @override
  String get joinMediaJoin => '合并';

  @override
  String get joinMediaFileSkipped => '某个文件因无法访问或不含可用音频/视频而被跳过。';

  @override
  String get joinMediaFilesAdded => '已添加媒体文件。';

  @override
  String get joinMediaRemoved => '已移除项目。';

  @override
  String get joinMediaNeedTwoFiles => '至少添加两个文件才能合并。';

  @override
  String get joinMediaProcessing => '正在合并媒体';

  @override
  String get joinMediaCancelled => '已取消合并。';

  @override
  String get joinMediaFailed => '无法合并媒体文件。';

  @override
  String get joinMediaPreparing => '准备中';

  @override
  String get joinMediaNormalizing => '正在准备文件';

  @override
  String get joinMediaMerging => '正在合并文件';

  @override
  String get joinMediaVerifying => '最终验证';

  @override
  String get joinMediaCompleting => '正在完成';

  @override
  String get joinMediaCompleted => '合并完成。请选择文件保存位置。';

  @override
  String get joinMediaFormat => '合并格式';

  @override
  String get joinMediaChooseFormat => '选择合并格式';

  @override
  String get joinMediaAudioFormatHint =>
      '仅包含音频文件时可选择 MP3、M4A、WAV、FLAC、OGG、OPUS、AAC、WMA 或 AIFF。默认：MP3。';

  @override
  String get joinMediaVideoFormatHint =>
      '包含视频或音视频混合文件时可选择 MP4、MKV、MOV、AVI、WMV、MPEG/MPG、FLV、3GP 或 TS。默认：MP4。';

  @override
  String get joinMediaCancelConfirmTitle => '取消合并？';

  @override
  String get joinMediaCancelConfirmMessage => '确定要取消吗？正在运行的 FFmpeg 进程将被停止。';

  @override
  String get joinMediaKeepWorking => '继续';

  @override
  String get joinMediaConfirmCancel => '取消合并';

  @override
  String get joinMediaCancelling => '正在取消…';

  @override
  String get selectDocuments => '选择文档';

  @override
  String get deleteSelectedDocumentsConfirmation => '永久删除所选文档吗？';

  @override
  String documentsRemovedCount(int count) {
    return '已删除文档：$count';
  }

  @override
  String get streamReconnecting => '正在尝试重新连接…';

  @override
  String get streamPlaybackRetryMessage => '频道未能启动。请选择“重试”以刷新流媒体链接。';

  @override
  String get settingsMediaSpeedControl => '启用媒体文件播放速度控制';

  @override
  String get settingsMediaSpeedControlHint =>
      '显示 Sonartube、播客和其他录制内容的速度控制。不适用于直播。';

  @override
  String get settingsPreferRaiAudioDescription => '有音频描述时优先使用';

  @override
  String get settingsPreferRaiAudioDescriptionHint =>
      '在 Rai 频道中，如果有音频描述音轨则自动使用。关闭此选项可优先使用普通意大利语音轨。';

  @override
  String get mediaPlaybackSpeed => '播放速度';

  @override
  String get mediaPlaybackSpeedNormal => '正常';

  @override
  String get mediaPlaybackSpeedUnavailable => '此内容不支持该速度。已恢复之前的播放速度。';

  @override
  String get mediaPlaybackSpeedRecoveryFailed => '无法恢复播放速度。请重新打开内容后重试。';

  @override
  String mediaPlaybackSpeedChanged(String speed) {
    return '播放速度：$speed';
  }

  @override
  String get routeServiceInvalidAddress => '地址无效';

  @override
  String routeServiceGeocodingNetworkError(int statusCode) {
    return '地理编码网络错误：HTTP $statusCode';
  }

  @override
  String routeServiceNetworkError(int statusCode) {
    return '路线网络错误：HTTP $statusCode';
  }

  @override
  String get routeServiceServerError => '服务器错误';

  @override
  String get routeServiceCalculationError => '服务器路线计算错误';

  @override
  String get routeServiceUnauthorized => '客户端未授权。请更新 Sonarpad 或检查应用配置。';

  @override
  String get routeServiceStartNotFound => '未找到起始地址';

  @override
  String get routeServiceDestinationNotFound => '未找到目的地地址';

  @override
  String get radioLanguageRo => '罗马尼亚语';

  @override
  String get radioCountryOptionRo => '罗马尼亚';

  @override
  String get sonarTubeServiceError => 'Errore SonarTube';

  @override
  String get sonarTubeServiceInvalidResponse =>
      'Risposta SonarTube non valida.';

  @override
  String get sonarTubeServiceInnerTubeError => 'Errore API InnerTube.';

  @override
  String get sonarTubeServiceInvalidInnerTubeResponse =>
      'Risposta InnerTube non valida.';

  @override
  String get sonarTubeServiceNoStream =>
      'Nessun flusso riproducibile disponibile.';

  @override
  String get sonarTubeServiceOnlyVideo =>
      'È possibile risolvere soltanto un video.';

  @override
  String get sonarTubeServiceNotCollection =>
      'Un video non è una raccolta SonarTube.';

  @override
  String get listTimestampToday => '今天';

  @override
  String get listTimestampYesterday => '昨天';

  @override
  String get listTimestampDayBeforeYesterday => '前天';

  @override
  String get listTimestampTomorrow => '明天';

  @override
  String get listTimestampDayAfterTomorrow => '后天';

  @override
  String get articleTitleNotFound => '未找到标题';

  @override
  String get articleUnknownTitle => '未知标题';

  @override
  String get articleAuthorPrefix => '作者：';

  @override
  String get audioDescriptionProjectEditorTitle => '编辑音频描述项目';

  @override
  String get audioDescriptionProjectOpen => '打开音频描述项目';

  @override
  String get audioDescriptionProjectLabel => 'Project';

  @override
  String get audioDescriptionProjectChooseSource => '选择原始视频';

  @override
  String get audioDescriptionProjectSource => 'Original video';

  @override
  String get audioDescriptionProjectDescription => '描述';

  @override
  String get audioDescriptionProjectDescriptionText => '描述文本';

  @override
  String get audioDescriptionProjectPreviewDescription => '播放描述';

  @override
  String get audioDescriptionProjectApplyText => '应用修改';

  @override
  String get audioDescriptionProjectDeleteDescription => '删除描述';

  @override
  String get audioDescriptionProjectDeleteConfirmation =>
      'Delete the selected description from the project?';

  @override
  String get audioDescriptionProjectCannotDeleteLast =>
      'The only description in the project cannot be deleted.';

  @override
  String get audioDescriptionProjectApplyVoice => '将语音应用到项目';

  @override
  String get audioDescriptionProjectReadingEngine => 'Reading engine';

  @override
  String get audioDescriptionProjectEdgeVoice => 'Microsoft Edge voice';

  @override
  String get audioDescriptionProjectSystemVoice =>
      'System / VoiceOver / Android voice';

  @override
  String get audioDescriptionProjectVoiceLanguage => 'Voice language';

  @override
  String get audioDescriptionProjectVoice => 'Voice';

  @override
  String get audioDescriptionProjectReexportMp3 => '重新导出 MP3';

  @override
  String get audioDescriptionProjectExportSrt => '导出为 SRT';

  @override
  String get audioDescriptionProjectExportVtt => '导出为 VTT';

  @override
  String get audioDescriptionProjectNormalWithDucking => 'normal with ducking';

  @override
  String get audioDescriptionProjectExtendedPause => 'extended pause';

  @override
  String get audioDescriptionProjectReady => 'Project ready.';

  @override
  String get audioDescriptionProjectDescriptionApplied =>
      'Description checked and saved in the project.';

  @override
  String get audioDescriptionProjectDescriptionDeleted =>
      'Description deleted and project saved.';

  @override
  String get audioDescriptionProjectVoiceChanged =>
      'Voice changed and all descriptions were checked.';

  @override
  String audioDescriptionProjectDescriptionTooLong(
    String actual,
    String available,
  ) {
    return 'The synthesized description lasts $actual seconds, but only $available seconds are available. The previous text was not changed.';
  }

  @override
  String get audioDescriptionProjectSourceMissing =>
      'The original video is not available. Choose it before re-exporting the MP3.';

  @override
  String get audioDescriptionProjectInvalid =>
      'The selected file is not a valid Sonarpad audio description project.';

  @override
  String get audioDescriptionProjectUnsavedText =>
      'Apply the current text before re-exporting the MP3.';

  @override
  String get audioDescriptionProjectWorking => '正在处理项目…';

  @override
  String get audioDescriptionProjectExported => '项目已导出。';

  @override
  String get audioDescriptionProjectSelectFirst => 'Open a project first.';

  @override
  String get audioDescriptionProjectSelectDescription =>
      'Select a description.';

  @override
  String audioDescriptionProjectDescriptionDetails(
    String source,
    String start,
    String end,
    String duration,
    String mode,
  ) {
    return 'Scene $source s; MP3 $start-$end s; voice $duration s; $mode';
  }

  @override
  String get audioDescriptionProjectShare => '共享';

  @override
  String get audioDescriptionProjectSaveDocuments => '保存到 Sonarpad 文档';

  @override
  String get audioDescriptionProjectSavedDocuments =>
      'Files saved in Sonarpad Documents.';

  @override
  String get audioDescriptionProjectCancel => 'Cancel';

  @override
  String get audioDescriptionProjectChooseFromFiles => '从文件选择视频';

  @override
  String get audioDescriptionProjectImportFromPhotos => '从照片导入视频';

  @override
  String get newsCategoryWorld => 'World';

  @override
  String get newsCategoryBusiness => 'Business';

  @override
  String get newsCategoryTechnology => 'Technology';

  @override
  String get newsCategoryEntertainment => 'Entertainment';

  @override
  String get newsCategorySports => 'Sports';

  @override
  String get newsCategoryHealth => 'Health';

  @override
  String get newsArticleSubscribersOnly => '此文章仅供订阅用户阅读。';

  @override
  String wikipediaSearchHttpError(int statusCode) {
    return '维基百科错误：$statusCode';
  }

  @override
  String wikipediaImportHttpError(int statusCode) {
    return '维基百科导入错误：$statusCode';
  }

  @override
  String gutenbergSearchHttpError(int statusCode) {
    return 'Errore Gutenberg $statusCode';
  }

  @override
  String gutenbergDownloadHttpError(int statusCode) {
    return 'Errore download $statusCode';
  }

  @override
  String gutenbergEpubDownloadHttpError(int statusCode) {
    return 'Errore download EPUB $statusCode';
  }

  @override
  String get gutenbergInvalidBookId => 'ID Gutenberg non valido.';

  @override
  String get gutenbergDownloadTimeout =>
      'Download Gutenberg troppo lento. Riprova tra poco o scegli un altro formato.';

  @override
  String get gutenbergUnreadableArchive =>
      'Archivio ZIP Gutenberg senza file di testo leggibile.';

  @override
  String get gutenbergUntitledBook => 'Senza titolo';

  @override
  String get gutenbergUnknownAuthor => 'Autore sconosciuto';

  @override
  String get podcastCategoryAll => '所有类别';

  @override
  String get podcastCategoryArts => '艺术';

  @override
  String get podcastCategoryBusiness => '商务';

  @override
  String get podcastCategoryComedy => '喜剧';

  @override
  String get podcastCategoryEducation => '教育';

  @override
  String get podcastCategoryFiction => '小说';

  @override
  String get podcastCategoryGovernment => '政府';

  @override
  String get podcastCategoryHealthAndFitness => '健康与健身';

  @override
  String get podcastCategoryHistory => '历史';

  @override
  String get podcastCategoryKidsAndFamily => '儿童与家庭';

  @override
  String get podcastCategoryLeisure => '休闲';

  @override
  String get podcastCategoryMusic => '音乐';

  @override
  String get podcastCategoryNews => '新闻';

  @override
  String get podcastCategoryReligionAndSpirituality => '宗教与灵性';

  @override
  String get podcastCategoryScience => '科学';

  @override
  String get podcastCategorySocietyAndCulture => '社会与文化';

  @override
  String get podcastCategorySports => '体育';

  @override
  String get podcastCategoryTechnology => '科技';

  @override
  String get podcastCategoryTrueCrime => '真实犯罪';

  @override
  String get podcastCategoryTvAndFilm => '电视与电影';

  @override
  String get podcastCategoryBooks => '书籍';

  @override
  String get podcastCategoryDesign => '设计';

  @override
  String get podcastCategoryFashionAndBeauty => '时尚与美容';

  @override
  String get podcastCategoryFood => '美食';

  @override
  String get podcastCategoryPerformingArts => '表演艺术';

  @override
  String get podcastCategoryVisualArts => '视觉艺术';

  @override
  String get podcastCategoryCareers => '职业发展';

  @override
  String get podcastCategoryEntrepreneurship => '创业';

  @override
  String get podcastCategoryInvesting => '投资';

  @override
  String get podcastCategoryManagement => '管理';

  @override
  String get podcastCategoryMarketing => '营销';

  @override
  String get podcastCategoryNonProfit => '非营利组织';

  @override
  String get podcastCategoryComedyInterviews => '喜剧访谈';

  @override
  String get podcastCategoryImprov => '即兴喜剧';

  @override
  String get podcastCategoryStandUp => '单口喜剧';

  @override
  String get podcastCategoryCourses => '课程';

  @override
  String get podcastCategoryHowTo => '实用指南';

  @override
  String get podcastCategoryLanguageLearning => '语言学习';

  @override
  String get podcastCategorySelfImprovement => '自我提升';

  @override
  String get podcastCategoryComedyFiction => '喜剧小说';

  @override
  String get podcastCategoryDrama => '剧情';

  @override
  String get podcastCategoryScienceFiction => '科幻小说';

  @override
  String get podcastCategoryAlternativeHealth => '另类健康';

  @override
  String get podcastCategoryFitness => '健身';

  @override
  String get podcastCategoryMedicine => '医学';

  @override
  String get podcastCategoryMentalHealth => '心理健康';

  @override
  String get podcastCategoryNutrition => '营养';

  @override
  String get podcastCategorySexuality => '性';

  @override
  String get podcastCategoryEducationForKids => '儿童教育';

  @override
  String get podcastCategoryParenting => '育儿';

  @override
  String get podcastCategoryPetsAndAnimals => '宠物与动物';

  @override
  String get podcastCategoryStoriesForKids => '儿童故事';

  @override
  String get podcastCategoryAnimationAndManga => '动画与漫画';

  @override
  String get podcastCategoryAutomotive => '汽车';

  @override
  String get podcastCategoryAviation => '航空';

  @override
  String get podcastCategoryCrafts => '手工艺';

  @override
  String get podcastCategoryGames => '游戏';

  @override
  String get podcastCategoryHobbies => '爱好';

  @override
  String get podcastCategoryHomeAndGarden => '家居与园艺';

  @override
  String get podcastCategoryVideoGames => '电子游戏';

  @override
  String get podcastCategoryMusicCommentary => '音乐评论';

  @override
  String get podcastCategoryMusicHistory => '音乐史';

  @override
  String get podcastCategoryMusicInterviews => '音乐访谈';

  @override
  String get podcastCategoryBusinessNews => '商业新闻';

  @override
  String get podcastCategoryDailyNews => '每日新闻';

  @override
  String get podcastCategoryEntertainmentNews => '娱乐新闻';

  @override
  String get podcastCategoryNewsCommentary => '新闻评论';

  @override
  String get podcastCategoryPolitics => '政治';

  @override
  String get podcastCategorySportsNews => '体育新闻';

  @override
  String get podcastCategoryTechNews => '科技新闻';

  @override
  String get podcastCategoryBuddhism => '佛教';

  @override
  String get podcastCategoryChristianity => '基督教';

  @override
  String get podcastCategoryHinduism => '印度教';

  @override
  String get podcastCategoryIslam => '伊斯兰教';

  @override
  String get podcastCategoryJudaism => '犹太教';

  @override
  String get podcastCategoryReligion => '宗教';

  @override
  String get podcastCategorySpirituality => '灵性';

  @override
  String get podcastCategoryAstronomy => '天文学';

  @override
  String get podcastCategoryChemistry => '化学';

  @override
  String get podcastCategoryEarthSciences => '地球科学';

  @override
  String get podcastCategoryLifeSciences => '生命科学';

  @override
  String get podcastCategoryMathematics => '数学';

  @override
  String get podcastCategoryNaturalSciences => '自然科学';

  @override
  String get podcastCategoryNature => '自然';

  @override
  String get podcastCategoryPhysics => '物理学';

  @override
  String get podcastCategorySocialSciences => '社会科学';

  @override
  String get podcastCategoryDocumentary => '纪录片';

  @override
  String get podcastCategoryPersonalJournals => '个人日记';

  @override
  String get podcastCategoryPhilosophy => '哲学';

  @override
  String get podcastCategoryPlacesAndTravel => '地点与旅行';

  @override
  String get podcastCategoryRelationships => '人际关系';

  @override
  String get podcastCategoryBaseball => '棒球';

  @override
  String get podcastCategoryBasketball => '篮球';

  @override
  String get podcastCategoryCricket => '板球';

  @override
  String get podcastCategoryFantasySports => '梦幻体育';

  @override
  String get podcastCategoryFootball => '美式橄榄球';

  @override
  String get podcastCategoryGolf => '高尔夫';

  @override
  String get podcastCategoryHockey => '冰球';

  @override
  String get podcastCategoryRugby => '橄榄球';

  @override
  String get podcastCategoryRunning => '跑步';

  @override
  String get podcastCategorySoccer => '足球';

  @override
  String get podcastCategorySwimming => '游泳';

  @override
  String get podcastCategoryTennis => '网球';

  @override
  String get podcastCategoryVolleyball => '排球';

  @override
  String get podcastCategoryWilderness => '户外';

  @override
  String get podcastCategoryWrestling => '摔跤';

  @override
  String get podcastCategoryAfterShows => '剧后讨论';

  @override
  String get podcastCategoryFilmHistory => '电影史';

  @override
  String get podcastCategoryFilmInterviews => '电影访谈';

  @override
  String get podcastCategoryFilmReviews => '电影评论';

  @override
  String get podcastCategoryTvReviews => '电视评论';

  @override
  String get weatherConditionClearSky => '晴朗';

  @override
  String get weatherConditionMainlyClear => '大部晴朗';

  @override
  String get weatherConditionPartlyCloudy => '局部多云';

  @override
  String get weatherConditionOvercast => '阴天';

  @override
  String get weatherConditionFog => '雾';

  @override
  String get weatherConditionRimeFog => '冻雾';

  @override
  String get weatherConditionLightDrizzle => '小毛毛雨';

  @override
  String get weatherConditionModerateDrizzle => '中等毛毛雨';

  @override
  String get weatherConditionDenseDrizzle => '强毛毛雨';

  @override
  String get weatherConditionLightFreezingDrizzle => '轻微冻毛毛雨';

  @override
  String get weatherConditionDenseFreezingDrizzle => '强冻毛毛雨';

  @override
  String get weatherConditionLightRain => '小雨';

  @override
  String get weatherConditionModerateRain => '中雨';

  @override
  String get weatherConditionHeavyRain => '大雨';

  @override
  String get weatherConditionLightFreezingRain => '轻微冻雨';

  @override
  String get weatherConditionHeavyFreezingRain => '强冻雨';

  @override
  String get weatherConditionLightSnowfall => '小雪';

  @override
  String get weatherConditionModerateSnowfall => '中雪';

  @override
  String get weatherConditionHeavySnowfall => '大雪';

  @override
  String get weatherConditionSnowGrains => '米雪';

  @override
  String get weatherConditionLightRainShowers => '小阵雨';

  @override
  String get weatherConditionModerateRainShowers => '中等阵雨';

  @override
  String get weatherConditionViolentRainShowers => '强阵雨';

  @override
  String get weatherConditionLightSnowShowers => '小阵雪';

  @override
  String get weatherConditionHeavySnowShowers => '强阵雪';

  @override
  String get weatherConditionThunderstorm => '雷暴';

  @override
  String get weatherConditionThunderstormLightHail => '伴有小冰雹的雷暴';

  @override
  String get weatherConditionThunderstormHeavyHail => '伴有强冰雹的雷暴';

  @override
  String get documentsImportFromFiles => '从文件导入';

  @override
  String get sonarTubeOpenUrl => '打开网址';

  @override
  String get sonarTubeUrlPrompt => '粘贴 YouTube 视频网址';

  @override
  String get sonarMusicAll => '全部';

  @override
  String get sonarMusicSong => '歌曲';

  @override
  String get sonarMusicVideo => '音乐视频';

  @override
  String get sonarMusicAlbum => '专辑';

  @override
  String get sonarMusicAllAlbums => '所有专辑';

  @override
  String get sonarMusicArtist => '艺人';

  @override
  String get sonarMusicPlaylist => '播放列表';

  @override
  String get sonarMusicFavorites => '收藏';

  @override
  String get sonarMusicRecent => '最近播放';

  @override
  String get sonarMusicOpen => '打开链接';

  @override
  String get sonarMusicLoad => '加载更多';

  @override
  String get sonarMusicArtistOpen => '查看艺人';

  @override
  String get sonarMusicAlbumOpen => '查看专辑';

  @override
  String get sonarMusicPlayAll => '播放全部';

  @override
  String get sonarMusicShare => '分享';

  @override
  String get sonarMusicAdd => '加入收藏';

  @override
  String get sonarMusicRemove => '取消收藏';

  @override
  String get sonarMusicEmpty => '无结果';

  @override
  String get sonarMusicInvalid => '无法打开';

  @override
  String get sonarMusicDescription => '说明';

  @override
  String get sonarMusicShuffle => '随机播放';

  @override
  String get sonarMusicSave => '保存媒体';

  @override
  String get sonarMusicSuggest => '搜索建议';

  @override
  String get sonarMusicSearchHint => '歌曲、艺人或专辑';

  @override
  String get catalogUntitled => 'Senza titolo';

  @override
  String get catalogUnknownAuthor => 'Autore sconosciuto';

  @override
  String get librivoxChapterFallback => 'Capitolo';

  @override
  String get internetArchiveAudioFallback => 'Audio';

  @override
  String librivoxHttpError(int statusCode) {
    return 'Errore LibriVox $statusCode';
  }

  @override
  String get librivoxBookNotFound => 'Audiolibro non trovato.';

  @override
  String internetArchiveHttpError(int statusCode) {
    return 'Internet Archive $statusCode';
  }

  @override
  String poetryDbHttpError(int statusCode) {
    return 'Errore PoetryDB $statusCode';
  }

  @override
  String get cloudFilePickerLoading => '正在加载文件';

  @override
  String get cloudFilePickerPreparing => '正在准备云端文件…';

  @override
  String get cloudFilePickerUnknownSize => '正在加载…';

  @override
  String get cloudFilePickerCancelling => '正在取消…';

  @override
  String get audioPlaybackNotificationChannelName => '音频播放';

  @override
  String get documentExportFallbackName => '文档';

  @override
  String get documentExportAudiobookSuffix => '有声书';

  @override
  String get convertMediaWavFloat32 => '32 位浮点';

  @override
  String get cloudFilePickerCopying => '正在将文件复制到 Sonarpad';

  @override
  String get audioDescriptionNonverbalVocals => '允许在非语言人声期间进行解说';

  @override
  String get importVideoFromGallery => '从图库选择';

  @override
  String get sharedVideoOpen => '打开视频';

  @override
  String get videoTypeUnavailable => '无法打开此类视频。';

  @override
  String get developerReportEmailOptional => '电子邮件（可选，用于回复）';

  @override
  String get developerReportEmailInvalid => '请输入有效的电子邮件地址，或将此字段留空。';

  @override
  String get convertMediaDestination => '转换文件的保存位置';

  @override
  String get exportAskEveryTime => '每次询问';

  @override
  String get selectAudioTrack => '选择音轨';

  @override
  String get radioSearchSongWithSonarMusic => '用 SonarMusic 搜索这首歌';

  @override
  String get radioRecognizeSong => '识别歌曲';

  @override
  String get radioSongListening => '正在识别歌曲…';

  @override
  String get radioSongNoMatch => '未识别出歌曲。';

  @override
  String get radioSongFailed => '无法识别歌曲，请重试。';

  @override
  String get castToDevice => '投放到设备';

  @override
  String get castAirPlay => '选择隔空播放设备';

  @override
  String get castFormatRejected => '此设备不支持该格式。';

  @override
  String get castNoDevices => '未找到设备。请确认设备连接到同一 Wi-Fi 网络，然后重试。';

  @override
  String get castFailure => '投放失败或连接已断开。你可以在此设备上继续播放。';

  @override
  String get castResumeHere => '在此设备上继续播放';

  @override
  String get settingsShowCast => '在兼容的播放器中显示 «投放到设备»';

  @override
  String get castStop => '停止投放';

  @override
  String get settingsHideCalendarSaints => '在日历中隐藏圣人';

  @override
  String get markdownFormat => 'Markdown (.md)';

  @override
  String get htmlFormat => 'HTML (.html)';

  @override
  String get recordingNotAdvancing => '录制未收到新数据。请检查网络连接，必要时重新开始录制。';

  @override
  String get sonarTubeChannelCourses => '课程';

  @override
  String get sonarTubeChannelPodcasts => '播客';

  @override
  String get favoriteVideosLatest => '最新视频';

  @override
  String get favoriteVideosTitle => '收藏中的最新视频';

  @override
  String get favoriteVideosPartial => '部分频道无法加载。现显示其他频道的视频。';

  @override
  String get favoritesSortAlphabetically => '按字母顺序排序';

  @override
  String get saveMediaContent => '保存内容';

  @override
  String get saveMp4WithAudiodescription => '带音频描述的 MP4';

  @override
  String get audioDescriptionProjectSegment => '重新分析的片段';

  @override
  String get audioDescriptionProjectReanalyze => '重新分析片段';

  @override
  String get audioDescriptionProjectReanalyzeConfirm =>
      '重新分析所选片段？更新的文本将替换对应描述，并保留已保存的时间。新描述只会添加到可用的空隙中。需要重新导出带有音频描述的文件。';

  @override
  String get convertMediaDocumentAudiobookHint =>
      '要将文档转换为有声书，请前往“文档”→“从文件导入”。导入后，选择“导出文档”→“MP3 有声书 (.mp3)”。';

  @override
  String audioDescriptionProjectEditorSegmentOption(
    int index,
    String start,
    String end,
  ) {
    return '$index: $start – $end';
  }

  @override
  String get raiPlayMediaUnavailable =>
      '多次尝试后，RaiPlay 仍未返回可播放的地址。内容可能暂时不可用，请稍后重试。';

  @override
  String get concertsTicketOneLogin => '登录 TicketOne 账户';

  @override
  String get concertsTicketOneRegister => '注册新的 TicketOne 账户';

  @override
  String get savePdfWithoutPassword => '保存无密码 PDF';

  @override
  String get pdfUnprotectedCopyDescription =>
      '保存无需密码的 PDF 副本，保留原有排版和内容。原始 PDF 保持不变。';

  @override
  String get onlineDictionaryTitle => '在线词典';

  @override
  String get onlineDictionaryWord => '词：';

  @override
  String get onlineDictionaryLanguage => '词典语言：';

  @override
  String get onlineDictionaryDefinitions => '定义';

  @override
  String get onlineDictionarySynonyms => '同义词';

  @override
  String get onlineDictionaryNotFound => '未找到该词。';

  @override
  String get onlineDictionaryLimited => '结果过多。请优化搜索条件。';

  @override
  String get onlineDictionaryTranslation => '词典翻译语言：';

  @override
  String get onlineDictionaryNone => '无';

  @override
  String onlineDictionaryEntryTitle(String word, String language) {
    return '$word — $language';
  }

  @override
  String onlineDictionaryDefinition(int number, String text) {
    return '$number. $text';
  }

  @override
  String onlineDictionarySource(String url) {
    return 'Wiktionary — CC BY-SA 4.0\n$url';
  }

  @override
  String get podcastRecorderTitle => '录制播客';

  @override
  String get podcastRecorderHint =>
      '仅录制麦克风。可选背景音乐会在结束后添加，音量设置应用于整段录音。请使用耳机，避免录入扬声器中的屏幕阅读器语音。启用后台录音后，可以切换应用或锁定屏幕；否则录音将暂停。立体声效果取决于麦克风和设备。';

  @override
  String get podcastRecorderMicVolume => '麦克风音量';

  @override
  String get podcastRecorderMusicVolume => '背景音乐音量';

  @override
  String get podcastRecorderListenToMusic => '录音时收听背景音乐。请使用耳机，以免麦克风同时录下背景音乐。';

  @override
  String get podcastRecorderChooseMusic => '选择背景音乐（可选）';

  @override
  String get podcastRecorderRemoveMusic => '移除背景音乐';

  @override
  String get podcastRecorderReady => '录音已就绪。调整音量、试听并保存。';

  @override
  String get podcastRecorderRecovered => '已恢复上次的录音。您可以试听并保存。';

  @override
  String get podcastRecorderPermission => '请在设备设置中允许麦克风访问以进行录音。';

  @override
  String get podcastRecorderLeave => '退出吗？录音将停止，并保留至下次打开。';

  @override
  String get podcastRecorderDiscard => '删除此录音吗？已保存到文档中的副本不会被删除。';

  @override
  String get podcastRecorderChooseIntro => '选择片头音乐（可选）';

  @override
  String get podcastRecorderChooseOutro => '选择片尾音乐（可选）';

  @override
  String get podcastRecorderRemoveIntro => '移除片头音乐';

  @override
  String get podcastRecorderRemoveOutro => '移除片尾音乐';

  @override
  String get dutch => '荷兰语';

  @override
  String get newsTranslateToInterface => '翻译成中文';

  @override
  String get newsTranslationCompleted => '翻译完成';

  @override
  String get newsTranslating => '正在翻译';

  @override
  String get newsShowOriginal => '显示原文';

  @override
  String get newsTranslationFailed => '翻译失败。请重试，原文仍然可用。';

  @override
  String get newsTranslationPartial => '部分翻译：发生错误。仅显示已翻译的部分。您可以返回原文。';

  @override
  String get translateDocument => '翻译文档';

  @override
  String get translationTargetLanguage => '目标语言';

  @override
  String get startTranslation => '开始翻译';

  @override
  String get documentTranslatedSuffix => '已翻译';

  @override
  String get documentTranslationPartial => '部分翻译：错误中断了翻译。新文档包含已翻译的部分。原文档保持不变。';

  @override
  String get documentTranslationTextOnly => '译文将保存为新的文本文档（.txt），不保留原始排版。';

  @override
  String get translatorTitle => '翻译器';

  @override
  String get translationSourceLanguage => '源语言';

  @override
  String get translationDetectLanguage => '自动检测';

  @override
  String get translationInputText => '待翻译文本';

  @override
  String get translationChooseFile => '选择文件';

  @override
  String get translationResult => '翻译结果';

  @override
  String get translationTranslatedText => '译文';

  @override
  String get translationOriginalText => '原文';

  @override
  String get translationSave => '保存译文';

  @override
  String get translationLibraryDocuments => '文档 · Sonarpad';

  @override
  String get sonarTubeChooseTranscriptLanguage => '选择转录语言';

  @override
  String get sonarTubeAutomaticCaptions => '自动生成的字幕';

  @override
  String get mediaCutterSaveScope => '保存范围';

  @override
  String get mediaCutterSaveAll => '保存整个文件';

  @override
  String mediaCutterSaveOnlyPart(int part) {
    return '仅保存第 $part 部分';
  }

  @override
  String get mediaCutterExportVideo => '将音频导出为视频';

  @override
  String get mediaCutterAudioOnly => '仅音频';

  @override
  String get mediaCutterBlackVideo => '黑色画面视频';

  @override
  String get mediaCutterImageVideo => '所选图片视频';

  @override
  String get mediaCutterChooseImage => '选择图片';

  @override
  String get mediaCutterGoToTime => '跳转到时间…';

  @override
  String get mediaCutterTimeHint => '秒、mm:ss 或 hh:mm:ss';

  @override
  String get mediaCutterInvalidTime => '请输入文件时长范围内的有效时间。';

  @override
  String get mediaCutterClearMarkers => '清除标记';

  @override
  String get mediaCutterMarkersCleared => '标记已清除，已应用的剪切保持不变。';

  @override
  String get mediaCutterInsertMedia => '插入另一个文件…';

  @override
  String get mediaCutterInsertBefore => '插入到以下部分之前…';

  @override
  String get mediaCutterAtEnd => '末尾';

  @override
  String get mediaCutterMediaInserted => '文件已插入，现有剪切和效果保持不变。';

  @override
  String get cloudSyncTitle => 'Cloud sync';

  @override
  String get cloudSyncDescription =>
      'Sync radio, news, TV, podcasts and SonarTube. Files and passwords stay on this device.';

  @override
  String get cloudSyncCreate => 'Start on this device';

  @override
  String get cloudSyncJoin => 'Connect using a code';

  @override
  String get cloudSyncCode => 'Connection code';

  @override
  String get cloudSyncNow => 'Sync now';

  @override
  String get cloudSyncInvite => 'Connect another device';

  @override
  String get cloudSyncCodeHelp =>
      'On your other device, open Cloud sync, choose I already have a code and enter this code. Single-use, valid for 10 minutes.';

  @override
  String get cloudSyncDisconnect => 'Disconnect this device';

  @override
  String get cloudSyncDisconnectConfirm =>
      'Disconnect this device? Favorites remain available here.';

  @override
  String get cloudSyncReady => 'Device connected';

  @override
  String get cloudSyncDone => 'Sync completed';

  @override
  String get cloudSyncLocalSaveFailed => 'SonarPad 未能在此设备上完成同步数据的保存。请重试。';

  @override
  String get cloudSyncFailed =>
      'Sync failed. Local data is preserved. Check your connection and retry. If this device was revoked, disconnect it and connect again.';

  @override
  String get cloudSyncBadCode =>
      'Invalid or expired code. Generate a new code on the other device.';

  @override
  String get cloudSyncCollections => '收藏和集合';

  @override
  String get cloudSyncPreferences => '模块偏好设置';

  @override
  String get sonarTubeSearchVideos => '视频';

  @override
  String get cloudSyncHaveCode => 'I already have a code';

  @override
  String get cloudSyncOptions => 'Sync options';

  @override
  String get cloudSyncFirstHelp =>
      'Is this your first device? Choose Start on this device to receive a code for your other devices. If you already have a code, choose I already have a code.';

  @override
  String get cloudSyncConnectedHelp =>
      'Choose Sync now to update favorites and preferences. To connect another device, generate a code.';

  @override
  String get cloudSyncOptionsHelp =>
      'Choose what to sync or disconnect this device. Usually these options need no changes.';

  @override
  String get cloudSyncJoinHelp =>
      'Enter the 8-digit code generated on your other device.';

  @override
  String get cloudSyncWorking => 'Syncing…';

  @override
  String get cloudSyncPending => 'Changes waiting to sync.';

  @override
  String get cloudSyncUpToDate => 'Everything synced.';

  @override
  String get cloudSyncRetrying => 'Sync pending. Will retry automatically.';

  @override
  String get cloudSyncPaused => 'Sync disabled in options.';

  @override
  String cloudSyncLastUpdate(String dateTime) {
    return 'Last sync: $dateTime.';
  }

  @override
  String get cloudSyncAutomaticHelp =>
      'Sync runs automatically while you use the app. You can also choose Sync now.';

  @override
  String get clearFavorites => '清空收藏';

  @override
  String get confirmClearFavorites => '确定要移除此部分的所有收藏吗？';

  @override
  String get clearPodcastSubscriptions => '移除所有订阅';

  @override
  String get confirmClearPodcastSubscriptions => '确定要移除所有播客订阅吗？已下载的文件不会被删除。';

  @override
  String get podcastRecorderChannels => '录音声道';

  @override
  String get podcastRecorderMono => '单声道';

  @override
  String get podcastRecorderStereo => '立体声';

  @override
  String get podcastRecorderBackground => '在后台继续录音';

  @override
  String get alphabeticalSortCompleted => '按字母顺序排序已完成。';

  @override
  String get weatherDailySituation => '当天天气预报';

  @override
  String get podcastBookmarks => '播客书签';

  @override
  String get podcastNoBookmarks => '没有播客书签。';

  @override
  String audioDescriptionRepairText(
    String time,
    String actual,
    String available,
  ) {
    return '$time 处的描述时长为 $actual 秒，可用时间为 $available 秒。要缩短文本吗？';
  }

  @override
  String get mediaCutterAudioCutMode => '音频剪辑模式';

  @override
  String get mediaCutterAudioCutAuto => '自动：尽可能不重新编码';

  @override
  String get mediaCutterAudioCutPrecise => '重新编码以精确剪辑';

  @override
  String recordingScheduleMissed(String title) {
    return '“$title”的定时录制未完成：重新打开 Sonarpad 时，节目已结束。';
  }

  @override
  String get manageAllBookmarks => '管理所有书签';

  @override
  String get noSavedBookmarks => '没有已保存的书签。';

  @override
  String get deleteAllBookmarks => '删除所有书签';

  @override
  String get deleteAllBookmarksConfirmation => '删除所有书签？文档和媒体文件不会被删除。';

  @override
  String get splitDocument => '拆分文档';

  @override
  String get splitMethod => '拆分方式';

  @override
  String get splitByParts => '按份数拆分';

  @override
  String get splitByCharacters => '按字符数拆分';

  @override
  String get splitPartCount => '份数';

  @override
  String get splitCharacterCount => '每份字符数';

  @override
  String get splitCustom => '自定义';

  @override
  String splitRange(int max) {
    return '请输入 1 到 $max 之间的数字。';
  }

  @override
  String splitSaved(int count) {
    return '已在文档中保存 $count 份。';
  }

  @override
  String get splitMediaFile => '拆分媒体文件';

  @override
  String get la7ProtectedContentTitle => '受保护的内容';

  @override
  String get la7RetryInSafari => '在 Safari 中重试';

  @override
  String get la7OpenProtectedEpisodePrompt =>
      '要在 Sonarpad 内置浏览器中播放此集吗？如果 LA7 显示 Cookie 横幅，Sonarpad 将选择不接受并继续。';
}

/// The translations for Chinese, as used in China (`zh_CN`).
class AppLocalizationsZhCn extends AppLocalizationsZh {
  AppLocalizationsZhCn() : super('zh_CN');

  @override
  String get libraReadingTest => '测试 Libra TTS 朗读';

  @override
  String get libraReadingTestInfo =>
      'Nina 会用意大利语朗读同一则简短新闻两遍。你可以随时停止测试。耗时将保存到诊断日志中。';

  @override
  String get libraExportEngine => 'Libra TTS。高质量语音完全在设备上生成，可能需要一些时间。';

  @override
  String get libraTtsName => 'Libra TTS';

  @override
  String get libraCpuChoose => '朗读时使用多少个线程？';

  @override
  String libraCpuResult(int threads, String seconds) {
    return '$threads 个线程，平均用时 $seconds 秒';
  }

  @override
  String libraCpuApplied(int threads) {
    return 'Libra TTS 现在将使用 $threads 个线程。';
  }

  @override
  String get libraCpuTest => '测试 Libra TTS 在不同线程数下的速度';

  @override
  String get libraCpuTestDone => '测试完成。耗时已记录在日志中，可通过发送诊断信息分享。';

  @override
  String get libraRemoveModel => '从设备中移除 Libra TTS 模型';

  @override
  String get libraRemoveConfirmation =>
      '要删除 Libra TTS 模型吗？下次使用 Libra 语音时可以重新下载。';

  @override
  String get libraModelRemoved => '已从设备中删除 Libra TTS 模型。';

  @override
  String get libraModelBusy => 'Libra TTS 模型正在使用中。请在操作完成后重试。';

  @override
  String get libraDownloadPrompt =>
      '要下载 Libra TTS 语音以离线朗读吗？下载大小为 778 MB，安装需要 3 GB 可用空间。';

  @override
  String get cinemaTrailerRegion => '此预告片在你所在的国家或地区不可用。';

  @override
  String get cinemaNoPlayableFormat => 'YouTube 没有为此预告片提供可播放的格式。';

  @override
  String get convertMediaVideoQuality => '视频质量';

  @override
  String get convertMediaOriginalQuality => '原始质量';

  @override
  String sonarTubeScheduledVideoUnavailable(String schedule) {
    return '$schedule。此视频暂时无法播放。';
  }

  @override
  String get filterByLetter => '按首字母筛选';

  @override
  String get sonarpadAudiodescriptionsSearchLabel => '搜索 Sonarpad 音频描述';

  @override
  String get goToPreviousFile => '转到上一个文件';

  @override
  String get goToNextFile => '转到下一个文件';

  @override
  String get playEntireFolder => '播放整个文件夹';

  @override
  String get resumeFolderPlayback => '继续播放文件夹';

  @override
  String get documentsSortByDateAdded => '按添加日期排序';

  @override
  String get documentsSortedByDateAdded => '文档已按添加日期从新到旧排序。';

  @override
  String get hideVideoControls => '隐藏视频控件';

  @override
  String get showVideoControls => '显示视频控件';

  @override
  String get audioDescriptionDialogueOverlap => '允许在对话和解说期间播放音频描述';

  @override
  String get placesPhoneQuery => '输入电话号码';

  @override
  String get placesPhoneInvalid => '请输入包含区号或国家代码的有效电话号码。';

  @override
  String get routeDeparture => '出发';

  @override
  String get routeLeaveNow => '立即出发';

  @override
  String get routeLeaveAt => '出发时间';

  @override
  String get routeDepartureTimeZone => '出发地时区';

  @override
  String get placesPeopleSearch => '查找人员';

  @override
  String get placesPhoneSearch => '查找电话号码';

  @override
  String get cloudSyncConfirmDeletions => '确认删除';

  @override
  String get cloudSyncDeleteOutgoing => '要从云端和其他设备删除这些项目吗？如果您没有要求删除，请选择“否”。';

  @override
  String get cloudSyncDeleteIncoming => '要按照云端数据从此设备删除这些项目吗？如果您没有要求删除，请选择“否”。';

  @override
  String get cloudSyncDeletionPending => '已阻止意外删除。只有明确执行删除操作后，才会同步删除。';

  @override
  String get cloudSyncFavoriteArticles => '收藏文章';

  @override
  String get routeTransit => '公共交通';

  @override
  String get placesCategory => '类别';

  @override
  String get placesAddress => '地址';

  @override
  String get placesPhone => '电话';

  @override
  String get placesWebsite => '网站';

  @override
  String get placesRating => '评分：%stars% / 5 星';

  @override
  String get placesReviews => '（%count% 条评论）';

  @override
  String get placesUnavailable => '暂无信息';

  @override
  String get placesStatus => '营业状态';

  @override
  String get placesHours => '营业时间';

  @override
  String get placesHoursMissing => '暂无营业时间';

  @override
  String get placesToday => '今天';

  @override
  String get placesTomorrow => '明天';

  @override
  String get placesRange => '%start% 至 %end%';

  @override
  String get placesNextDay => '（次日）';

  @override
  String get placesQuery => '输入地点或商家';

  @override
  String get placesLocation => '城市 / 地址（可选）';

  @override
  String get appTitle => 'Sonarpad';

  @override
  String get appLanguage => '应用语言';

  @override
  String get settingsTheme => '应用主题';

  @override
  String get settingsThemeSystem => '跟随系统';

  @override
  String get settingsThemeLight => '浅色';

  @override
  String get settingsThemeDark => '深色';

  @override
  String get settingsWeatherTemperatureUnit => '天气温度单位';

  @override
  String get weatherTemperatureCelsius => '摄氏度（°C）';

  @override
  String get weatherTemperatureFahrenheit => '华氏度（°F）';

  @override
  String get homeSemanticsLabel => 'Sonarpad，主屏幕';

  @override
  String get settings => '设置';

  @override
  String get settingsHint => '打开设置';

  @override
  String get info => '关于';

  @override
  String get infoHint => '打开应用信息';

  @override
  String get categoryReading => '阅读与文档';

  @override
  String get categoryMedia => '媒体与娱乐';

  @override
  String get sonarTubeTitle => 'SonarTube';

  @override
  String get sonarTubeSearchLabel => '搜索视频、频道或播放列表';

  @override
  String get sonarTubeSearchType => '搜索类型';

  @override
  String get sonarTubeSearchAll => '全部';

  @override
  String get sonarTubeSearchPlaylists => '播放列表';

  @override
  String get sonarTubeSearchChannels => '频道';

  @override
  String get calendarReminderHasTime => '设置时间';

  @override
  String get sonarTubeSearchPrompt => '输入搜索内容以查找视频、频道和播放列表。';

  @override
  String get sonarTubeNoResults => '未找到视频。';

  @override
  String get sonarTubeLoadMore => '加载更多结果';

  @override
  String get sonarTubeVideo => '视频';

  @override
  String get sonarTubeChannel => '频道';

  @override
  String get sonarTubePlaylist => '播放列表';

  @override
  String get sonarTubeLive => '直播';

  @override
  String get sonarTubeResolving => '正在准备视频…';

  @override
  String get sonarTubeFavorites => '收藏';

  @override
  String get sonarTubeSortVideos => '视频排序';

  @override
  String get sonarTubeSortNewest => '最新';

  @override
  String get sonarTubeSortOldest => '最早';

  @override
  String get sonarTubeSortPopular => '热门';

  @override
  String get sonarTubeVideoFavorites => '收藏的视频';

  @override
  String get sonarTubeChannelFavorites => '收藏的频道';

  @override
  String get sonarTubeNoVideoFavorites => '没有收藏的视频或播放列表。';

  @override
  String get sonarTubeNoChannelFavorites => '没有收藏的频道。';

  @override
  String get sonarTubeAddChannelFavorite => '将频道添加到收藏';

  @override
  String get sonarTubeRemoveChannelFavorite => '从收藏中移除频道';

  @override
  String get sonarTubeRecentVideos => '最近的视频';

  @override
  String get sonarTubeDeleteRecentVideo => '删除视频';

  @override
  String get sonarTubeNoRecentVideos => '暂无最近观看的视频。';

  @override
  String get sonarTubeConfirmClearHistory => '确定要清空最近观看的视频记录吗？';

  @override
  String get sonarTubeNoFavorites => '没有收藏的视频、频道或播放列表。';

  @override
  String get sonarTubeAddFavorite => '添加到收藏';

  @override
  String get sonarTubeShareVideo => '分享视频';

  @override
  String get sonarTubePreviousTrack => '转到上一个视频';

  @override
  String get sonarTubeNextTrack => '转到下一个视频';

  @override
  String get sonarTubeShareChannel => '分享频道';

  @override
  String get sonarTubeSharePlaylist => '分享播放列表';

  @override
  String get sonarTubeRemoveFavorite => '从收藏中移除';

  @override
  String sonarTubeFavoriteAdded(String name) {
    return '已将 $name 添加到收藏。';
  }

  @override
  String sonarTubeFavoriteRemoved(String name) {
    return '已将 $name 从收藏中移除。';
  }

  @override
  String get categoryUtilities => '搜索与工具';

  @override
  String get voiceDictionaryTitle => '语音词典';

  @override
  String get voiceDictionaryAdd => '向词典添加条目';

  @override
  String get voiceDictionaryOriginalWord => '原词';

  @override
  String get voiceDictionaryReplacementWord => '替换词';

  @override
  String get voiceDictionaryMatchCase => '区分大小写';

  @override
  String get voiceDictionaryIgnoreCase => '忽略大小写';

  @override
  String get voiceDictionaryEntries => '词典条目';

  @override
  String get voiceDictionaryEmpty => '词典中没有条目。';

  @override
  String get voiceDictionaryRemove => '移除所选条目';

  @override
  String get voiceDictionaryOriginalRequired => '请输入原词。';

  @override
  String get convertMediaTitle => '转换媒体';

  @override
  String get convertMediaInput => '要转换的文件';

  @override
  String get convertMediaOutput => '保存文件夹';

  @override
  String get convertMediaImage => '图像';

  @override
  String get convertMediaBrowse => '浏览...';

  @override
  String get convertMediaFormat => '格式';

  @override
  String get convertMediaBitrate => '比特率（kbps）';

  @override
  String get convertMediaOggQuality => '质量（q）';

  @override
  String get convertMediaFlacCompression => '压缩级别';

  @override
  String get convertMediaWavBitDepth => 'WAV 位深度';

  @override
  String get convertMediaReady => '就绪。';

  @override
  String get convertMediaRunning => '正在转换...';

  @override
  String get convertMediaDone => '转换完成。';

  @override
  String get convertMediaButton => '转换媒体';

  @override
  String get convertMediaNoInput => '请选择要转换的文件。';

  @override
  String get convertMediaNoOutput => '请选择保存文件夹。';

  @override
  String get convertMediaOutputNotWritable =>
      '无法直接访问所选文件夹。文件将保存在 Sonarpad 的内部文件夹中；转换完成后，你可以分享文件，或将其保存到“文件”应用中。';

  @override
  String get convertMediaNoImage => '请选择用于视频的图像。';

  @override
  String get convertMediaSamePath => '转换后的文件必须与源文件不同。';

  @override
  String get convertMediaInvalidBitrate => '比特率无效。请输入 64 到 320 kbps 之间的值。';

  @override
  String convertMediaFailed(Object error) {
    return '转换失败：$error';
  }

  @override
  String get donations => '捐赠';

  @override
  String get donationsHint => '支持 Sonarpad 的开发';

  @override
  String get loading => '正在加载';

  @override
  String get ttsVoiceLanguage => 'TTS 语音语言';

  @override
  String get ttsVoice => 'TTS 语音';

  @override
  String get saveSettings => '保存设置';

  @override
  String get settingsSaved => '设置已保存。';

  @override
  String get settingsSavedTitle => '设置已保存';

  @override
  String get sonarpadCodeValidTitle => '代码有效';

  @override
  String get sonarpadCodeValidMessage => 'Sonarpad 代码正确。设置已保存。';

  @override
  String get sonarpadCodeInvalidTitle => '代码无效';

  @override
  String get sonarpadCodeInvalidMessage => 'Sonarpad 代码无效。请确认复制时没有多余的空格。';

  @override
  String get streamingEditionChanges => '扩展了对音视频流媒体播放的支持。';

  @override
  String get audioCatalogChanges =>
      '在线播放 LibriVox 有声书和 Internet Archive 音频，使用 Shazam 识别电台播放的歌曲。';

  @override
  String get saveCatalogLink => '将链接保存到文档';

  @override
  String get catalogLinkSaved => '链接已保存到文档。';

  @override
  String get podcastEditionChanges =>
      '为自己的视频生成 AI 口述影像，使用 TMDB 识别角色，并通过麦克风录制播客。你可以在 Apple Podcasts 和 Spreaker 上搜索播客，在线播放单集，无需将其保存到设备。';

  @override
  String get localMediaEditionDescription =>
      '使用 Sonarpad，你可以阅读和编辑文档、收听文本并查看新闻。你还可以播放、转换、剪辑和合并自己的音视频文件，并从书签处继续播放。';

  @override
  String get readingEditionDescription =>
      '此版本的 Sonarpad 可用于阅读和编辑文档、使用语音合成朗读文本以及浏览新闻。不包含媒体版块以及 LibriVox 和 Internet Archive 音频目录。';

  @override
  String get infoDescription =>
      'Sonarpad 是一款简单但功能丰富的应用。它专为盲人和视障人士使用 VoiceOver 进行无障碍操作而设计，可用于收听新闻、搜索并订阅播客、导入维基百科文章、将文档添加到资料库并进行保存和编辑。Sonarpad 会持续更新，每项功能都旨在让日常生活更轻松。';

  @override
  String get infoAuthor => '作者：Ambrogio Riili';

  @override
  String get donationsIntro =>
      'Sonarpad 最初是为满足个人需求而创建的，但随着时间推移，它逐渐发展成一款功能更广泛的应用。开发需要持续投入：改进功能、修复错误、探索新想法，并认真测试每一项功能。\n\n如果你觉得 Sonarpad 对你有帮助，并希望支持它的开发，可以进行捐赠。';

  @override
  String get donationsPaypalDesc =>
      '你可以通过 PayPal 使用以下链接捐赠：\nhttps://www.paypal.me/ambrogio86\n如有可能，请在付款备注中填写“Sonarpad”。';

  @override
  String get donationsBankDesc =>
      '你也可以通过银行转账捐赠至 Ambrogio Riili 名下的银行账户。\nIBAN：IT77W0306901020100000064149\n如有可能，请填写清晰的付款用途，例如“Sonarpad”。';

  @override
  String get donationsThanks =>
      '所有支持本项目的人都会在应用和 GitHub 仓库中被提及，除非他们希望保持匿名或使用昵称。\n\n感谢 Jiri Holzinger 和 Paola Vagata 的贡献。\n捷克语翻译感谢 Radek Žalud 和 Jiri Holzinger。\n西班牙语翻译感谢 Arturo Fernandez Rivas。\n\n特别感谢 Leonardo Graziano、Paolo Marcelli、Tiziano Ferraro 以及 Tecnologia accessibile 全体成员一直以来的支持，帮助这个精彩的项目每天不断进步。';

  @override
  String get news => '新闻';

  @override
  String get newsHint => '打开 Google 新闻 RSS';

  @override
  String get podcasts => '播客';

  @override
  String get podcastsHint => '订阅播客，播放或下载单集';

  @override
  String get importFromWikipedia => '维基百科';

  @override
  String get wikipediaHint => '搜索维基百科文章并导入文本';

  @override
  String get newsCategoryTop => '头条新闻';

  @override
  String get settingsHomeGrouping => '将主页图标按类别分组';

  @override
  String get settingsHomeGroupingHint => '关闭后，主页图标将以单一列表显示，不再使用子文件夹';

  @override
  String get newsCategoryMyCity => '我的城市';

  @override
  String get newsLocalCityLabel => '输入你的城市';

  @override
  String get newsLocalCityHint => '更正用于本地新闻的城市';

  @override
  String get update => '更新';

  @override
  String get moveUp => '上移';

  @override
  String get moveDown => '下移';

  @override
  String get hide => '删除';

  @override
  String get moveToPosition => '移动到位置';

  @override
  String positionLabel(int position, String targetName) {
    return '位置 $position：位于 $targetName 之前';
  }

  @override
  String get positionLabelLast => '最后一个位置';

  @override
  String get restoreHiddenSources => '恢复已删除的来源';

  @override
  String get addCustomNewsSource => '添加自定义 RSS 来源';

  @override
  String get newsSourceName => '来源或网站名称';

  @override
  String get newsSourceUrlOrSearch => '网站网址、RSS 源或搜索词';

  @override
  String get deleteNewsSource => '移除';

  @override
  String get importRssSourcesFromOpml => '从 OPML 导入 RSS 来源';

  @override
  String get exportRssSourcesToOpml => '将 RSS 来源导出为 OPML';

  @override
  String rssImportComplete(int count) {
    return '已导入 RSS 来源：$count';
  }

  @override
  String rssImportError(Object error) {
    return 'RSS 导入错误：$error';
  }

  @override
  String get rssExportComplete => 'RSS 来源已导出';

  @override
  String rssExportError(Object error) {
    return 'RSS 导出错误：$error';
  }

  @override
  String get articleTextSemantics => '文章正文';

  @override
  String get newsLanguage => '新闻语言';

  @override
  String get loadingNews => '正在加载新闻';

  @override
  String error(Object error) {
    return '错误：$error';
  }

  @override
  String get noNewsFound => '未找到新闻';

  @override
  String get loadingArticle => '正在加载文章';

  @override
  String get noFullArticleFound => '无法获取完整文章。正在显示订阅源摘要。';

  @override
  String get italian => '意大利语';

  @override
  String get english => '英语';

  @override
  String get french => '法语';

  @override
  String get spanish => '西班牙语';

  @override
  String get german => '德语';

  @override
  String get newsSource => '新闻来源';

  @override
  String get article => '文章';

  @override
  String get articlePreview => '文章预览';

  @override
  String get readFullArticle => '阅读完整文章';

  @override
  String get extractingReaderArticleText => '正在以阅读器模式提取文本...';

  @override
  String get extractingVisibleArticleText => '正在提取页面可见文本...';

  @override
  String source(String source) {
    return '来源：$source';
  }

  @override
  String get readyStatus => '就绪。';

  @override
  String get preparingEdgeTts => '正在准备 Edge TTS 分段朗读...';

  @override
  String get noTextToRead => '没有可朗读的文本。';

  @override
  String chunkCreated(int index, int total) {
    return '已创建第 $index/$total 个分段。正在朗读...';
  }

  @override
  String playingChunk(int index, int total, int size) {
    return '正在播放第 $index/$total 个分段（$size 字节）...';
  }

  @override
  String readingFinished(int readyChunks, int totalChunks, String libraryPath) {
    return '朗读结束。已创建分段：$readyChunks/$totalChunks。资料库：$libraryPath';
  }

  @override
  String get libraryNotSpecified => '未指定';

  @override
  String get readingStopped => '朗读已停止。';

  @override
  String edgeTtsError(Object error) {
    return 'Edge TTS 错误：$error';
  }

  @override
  String audioChunksReady(int readyChunks, int totalChunks) {
    return '音频分段已就绪：$readyChunks / $totalChunks';
  }

  @override
  String get readingInProgress => '正在朗读...';

  @override
  String get readWithEdgeTts => '开始朗读';

  @override
  String get stopReading => '停止朗读';

  @override
  String get startReading => '开始朗读';

  @override
  String get resumeReading => '继续朗读';

  @override
  String get pauseReading => '暂停朗读';

  @override
  String get openOriginalArticle => '打开原始文章';

  @override
  String get searchPodcasts => '搜索播客';

  @override
  String get podcastName => '播客名称';

  @override
  String get podcastSearchHint => '例如：科技、历史、播客名称...';

  @override
  String get searchCountry => '搜索国家/地区';

  @override
  String get browsePodcastCountries => '按国家/地区浏览';

  @override
  String get podcastCountries => '播客国家/地区';

  @override
  String get podcastCategory => '播客类别';

  @override
  String get browsePodcastCategories => '浏览类别';

  @override
  String get selectedPodcastCategory => '已选类别';

  @override
  String get selectedRecently => '最近选择';

  @override
  String get podcastCategories => '播客类别';

  @override
  String get countryItaly => '意大利';

  @override
  String get countryUnitedStatesEnglish => '美国 / 英语';

  @override
  String get countryUnitedKingdom => '英国';

  @override
  String get countrySpain => '西班牙';

  @override
  String get countryFrance => '法国';

  @override
  String get searchInProgress => '正在搜索...';

  @override
  String get newsReadArticles => '阅读文章';

  @override
  String get weatherRecentCities => '最近的城市';

  @override
  String podcastResultsFound(int count) {
    return '找到 $count 个播客';
  }

  @override
  String podcastSearchError(Object error) {
    return '播客搜索错误：$error';
  }

  @override
  String subscribedTo(String title) {
    return '已订阅 $title';
  }

  @override
  String subscriptionError(Object error) {
    return '订阅错误：$error';
  }

  @override
  String podcastSubscriptionError(Object error) {
    return '播客订阅错误：$error';
  }

  @override
  String get searchResults => '搜索结果';

  @override
  String get podcastInfo => '播客信息';

  @override
  String get podcastQuickSubscribe => '快速订阅';

  @override
  String get subscribe => '订阅';

  @override
  String get openPodcast => '打开播客';

  @override
  String get viewEpisodes => '查看单集';

  @override
  String get podcastAuthor => '作者';

  @override
  String get noPodcastDescription => '暂无简介。';

  @override
  String get noPodcastResults => '未找到播客。';

  @override
  String get loadingPodcastInfo => '正在加载播客信息';

  @override
  String get podcastArtwork => '播客封面';

  @override
  String get addFeedUrlManually => '手动添加 RSS 源网址';

  @override
  String get podcastFeedUrl => '播客 RSS 源网址';

  @override
  String get subscribeFromUrl => '通过网址订阅';

  @override
  String get subscribedPodcasts => '已订阅的播客';

  @override
  String get noSubscribedPodcasts => '没有已订阅的播客。搜索播客并轻点结果即可订阅。';

  @override
  String get localAudioFiles => '本地音频文件';

  @override
  String get noLocalAudioFiles => '未找到本地音频文件。';

  @override
  String get importAudioFromITunes => '导入本地音频文件';

  @override
  String localAudioFilesFound(int count) {
    return '找到本地音频文件：$count';
  }

  @override
  String get importPodcastsFromFile => '从文件导入播客';

  @override
  String get exportPodcastsToFile => '将播客导出为 OPML 文件';

  @override
  String podcastImportComplete(int count) {
    return '已导入播客：$count';
  }

  @override
  String podcastImportError(Object error) {
    return '播客导入错误：$error';
  }

  @override
  String get podcastInvalidOpmlFile => '文件无效。请选择 OPML 或 XML 文件。';

  @override
  String get podcastExportComplete => '播客已导出';

  @override
  String podcastExportError(Object error) {
    return '播客导出错误：$error';
  }

  @override
  String get loadingEpisodes => '正在加载单集';

  @override
  String get noAudioEpisodesFound => '订阅源中未找到音频单集。';

  @override
  String get episodes => '单集';

  @override
  String get episodeActions => '单集操作';

  @override
  String downloaded(String path) {
    return '已下载：$path';
  }

  @override
  String episodeError(Object error) {
    return '单集错误：$error';
  }

  @override
  String get play => '播放';

  @override
  String get pause => '暂停';

  @override
  String get rewind15s => '后退 15 秒';

  @override
  String get forward15s => '前进 15 秒';

  @override
  String get stop => '停止';

  @override
  String get back => '返回';

  @override
  String get goToHome => '前往主页';

  @override
  String get episodePlayer => '单集播放器';

  @override
  String nowPlayingTitle(String title) {
    return '正在播放：$title';
  }

  @override
  String get loadingEpisodeAudio => '正在加载单集音频';

  @override
  String get playbackPosition => '播放位置';

  @override
  String playbackPositionValue(String position, String duration) {
    return '$position / $duration';
  }

  @override
  String get adjustVolume => '调节音量';

  @override
  String volumeValue(int percentage) {
    return '音量：$percentage%';
  }

  @override
  String get download => '下载';

  @override
  String get searchWikipedia => '在维基百科中搜索';

  @override
  String get wikipediaLanguage => '维基百科语言';

  @override
  String get search => '搜索';

  @override
  String get wikipediaSearch => '维基百科搜索';

  @override
  String get wikipediaImporting => '正在导入维基百科内容';

  @override
  String get noWikipediaResults => '未找到维基百科结果';

  @override
  String get wikipediaImportMode => '导入方式';

  @override
  String get wikipediaImportWholeArticle => '整篇文章';

  @override
  String get documents => '文档';

  @override
  String get documentsHint => '打开文档资料库';

  @override
  String get documentLibrary => '文档资料库';

  @override
  String get addToLibrary => '添加到资料库';

  @override
  String get documentImportSelectionMode => '你要选择一个文档还是多个文档？';

  @override
  String get documentImportSingle => '一个文档';

  @override
  String get documentImportMultiple => '多个文档';

  @override
  String get noDocuments => '没有文档。请添加文件。';

  @override
  String get noDocumentsInLibrary => '资料库中没有文档。';

  @override
  String get documentAdded => '文档已添加';

  @override
  String get documentsAdded => '文档已添加';

  @override
  String get importDocumentsFromITunes => '从 iTunes / Apple 设备导入文档';

  @override
  String sharedDocumentsImportComplete(int count) {
    return '从 iTunes / Apple 设备导入的文档：$count';
  }

  @override
  String libraryLoadError(Object error) {
    return '资料库加载错误：$error';
  }

  @override
  String fileOpenError(Object error) {
    return '文件打开错误：$error';
  }

  @override
  String get filePathUnavailable => '文件路径不可用。';

  @override
  String fileInaccessible(String name) {
    return '无法访问文件：$name';
  }

  @override
  String documentAddError(Object error) {
    return '添加文档错误：$error';
  }

  @override
  String documentRemoveError(Object error) {
    return '移除错误：$error';
  }

  @override
  String get noExportableTextFound => '未找到可导出的文本。';

  @override
  String get modifiedDocumentNoExportableText => '修改后的文档中没有可导出的文本。';

  @override
  String get documentRemoved => '文档已移除';

  @override
  String get folderRemoved => '文件夹已移除';

  @override
  String get removeFolder => '移除文件夹';

  @override
  String get removeDocument => '移除文档';

  @override
  String get writeNewDocument => '新建文档';

  @override
  String get addDocumentToLibraryHint => '将文档添加到资料库。浏览设备上的文件并添加。';

  @override
  String get documentTypeLabel => '文档';

  @override
  String get documentPosition => '文档位置';

  @override
  String get documentRemainingLessThanOneMinute => '剩余不到 1 分钟';

  @override
  String documentRemainingMinutes(int minutes) {
    return '大约还剩 $minutes 分钟';
  }

  @override
  String documentRemainingHours(int hours) {
    return '大约还剩 $hours 小时';
  }

  @override
  String documentRemainingHoursMinutes(int hours, int minutes) {
    return '大约还剩 $hours 小时 $minutes 分钟';
  }

  @override
  String get folderTypeLabel => '文件夹';

  @override
  String documentAddedOn(String date) {
    return '添加于 $date';
  }

  @override
  String documentTypeDescription(String extension) {
    return '类型 $extension';
  }

  @override
  String get openFolderHint => '双击打开文件夹';

  @override
  String get openDocumentHint => '双击打开并阅读文档';

  @override
  String removeItem(String name) {
    return '移除 $name';
  }

  @override
  String get removePodcast => '移除播客';

  @override
  String get podcastRemoved => '播客已移除';

  @override
  String get documentPickerError => '打开文件时出错';

  @override
  String get readDocument => '阅读文档';

  @override
  String get documentReaderTitle => '文档阅读器';

  @override
  String get documentReaderEditHint => '轻点段落可进行编辑。向上或向下轻扫可添加书签。';

  @override
  String get goToDocumentStart => '转到文档开头';

  @override
  String get goToDocumentEnd => '转到文档末尾';

  @override
  String get documentParagraphSelectionStartAction => '开始选择段落';

  @override
  String get documentParagraphSelectionTapHint => '选择模式已启用。双击可选择或取消选择此段落。';

  @override
  String get documentParagraphSelectionStarted => '选择模式已启用。已选择段落。双击其他段落可继续选择。';

  @override
  String documentParagraphSelectedAnnouncement(int count) {
    return '已选择段落。当前共选择：$count。';
  }

  @override
  String documentParagraphDeselectedAnnouncement(int count) {
    return '已取消选择段落。当前共选择：$count。';
  }

  @override
  String documentParagraphSelectionCount(int count) {
    return '已选择：$count';
  }

  @override
  String get documentDeleteSelectedParagraphs => '删除所选段落';

  @override
  String documentDeleteSelectedParagraphsConfirmation(int count) {
    return '删除所选段落吗？共 $count 个。';
  }

  @override
  String documentSelectedParagraphsDeleted(int count) {
    return '已删除段落：$count。';
  }

  @override
  String get documentExitParagraphSelection => '退出段落选择';

  @override
  String get documentParagraphSelectionExited => '选择模式已关闭。';

  @override
  String get documentBookmarkHintSet => '向上或向下轻扫可设置书签。';

  @override
  String get documentEditParagraphActionHint => '双击可编辑此段落。';

  @override
  String get documentBookmarkHintReplace => '向上或向下轻扫可移除现有书签，或用此段落替换书签。';

  @override
  String get documentSetBookmarkAction => '添加新书签';

  @override
  String get documentRemoveBookmarkAction => '移除书签';

  @override
  String get documentReplaceBookmarkAction => '移除并添加新书签';

  @override
  String get searchInDocument => '在文档中搜索';

  @override
  String get documentIndex => '目录';

  @override
  String get documentSearchFieldLabel => '搜索文本';

  @override
  String get documentSearchFieldHint => '要查找的词语或短语';

  @override
  String get documentSearchEmptyQuery => '请输入要搜索的文本。';

  @override
  String get documentSearchResultsTitle => '文档搜索结果';

  @override
  String noDocumentSearchResults(String query) {
    return '未找到“$query”的结果。';
  }

  @override
  String documentSearchResultParagraph(int number) {
    return '第 $number 段';
  }

  @override
  String get edit => '编辑';

  @override
  String get save => '保存';

  @override
  String get cancel => '取消';

  @override
  String get settingsReadingEngine => '朗读引擎';

  @override
  String get settingsEdgeTtsQuality => 'Edge TTS（高质量在线语音）';

  @override
  String get settingsSystemVoices => '系统语音（VoiceOver / Google）';

  @override
  String get settingsNoSystemVoices => '没有可用的系统语音。';

  @override
  String get settingsDefaultVoiceHint => '默认语音';

  @override
  String get settingsDefaultVoice => '默认';

  @override
  String get settingsVoiceSpeed => '速度：';

  @override
  String get settingsVoicePitch => '音调：';

  @override
  String get settingsVoiceSpeedLabel => '朗读速度';

  @override
  String get settingsVoicePitchLabel => '音调';

  @override
  String get settingsTestVoice => '测试语音';

  @override
  String get settingsTestingVoice => '正在播放...';

  @override
  String get settingsVoiceTestText => '这是所选语音的测试。';

  @override
  String settingsVoiceTestError(Object error) {
    return '语音测试错误：$error';
  }

  @override
  String settingsVoiceSaveError(Object error) {
    return '保存 TTS 语音时出错：$error';
  }

  @override
  String get settingsUnsavedTitle => '未保存的更改';

  @override
  String get settingsUnsavedMessage => '离开设置前要保存更改吗？';

  @override
  String get settingsExitWithoutSaving => '不保存并退出';

  @override
  String get settingsSystemLanguage => '系统语言';

  @override
  String get settingsSystemVoice => '系统语音';

  @override
  String get settingsAutoBookmark => '自动继续';

  @override
  String get settingsDocumentBookmarkHint => '从上次停止的位置继续阅读文档。';

  @override
  String get manageDocumentBookmarks => '管理文档书签';

  @override
  String get settingsLandscapeVideoHint => '横屏全屏播放视频。';

  @override
  String get settingsPodcastMediaSpeedHint => '显示媒体文件的播放速度控件。';

  @override
  String get settingsAutoBookmarkHint => '从上次停止的位置继续文档、播客和媒体。';

  @override
  String get settingsDocumentSliderStep => '文档滑块步长';

  @override
  String get settingsDocumentSliderStepHint => '控制向上或向下轻扫时，文档位置滑块移动的距离。';

  @override
  String get settingsReadingSleepTimer => '朗读睡眠定时器';

  @override
  String get settingsReadingSleepTimerOff => '关闭';

  @override
  String settingsReadingSleepTimerMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String get settingsReadingSleepTimerHint =>
      '在所选时间后自动停止朗读当前文档并保存停止位置。每次开始朗读文档时都会重新开始倒计时。';

  @override
  String get documentReadingSleepTimerStopped => '睡眠定时器：朗读已停止，位置已保存。';

  @override
  String get settingsSeekStep => '媒体后退 / 快进步长';

  @override
  String get aiChatIntro => '我是 Sonarpad AI。有什么可以帮你？';

  @override
  String get meteoTitle => '天气';

  @override
  String get weatherCity => '城市';

  @override
  String get weatherCityHint => '例如：北京';

  @override
  String get weatherCityNotFound => '未找到城市';

  @override
  String get weatherSearchError => '搜索时出错';

  @override
  String get weatherToday => '今天';

  @override
  String get weatherCurrentSituation => '当前天气';

  @override
  String get weatherTomorrow => '明天';

  @override
  String get weatherChooseDay => '选择日期';

  @override
  String get tvRecordingChooseDay => '选择日期';

  @override
  String get weatherCurrentTemperature => '当前温度';

  @override
  String get weatherMaxTemperature => '最高温度';

  @override
  String get weatherMinTemperature => '最低温度';

  @override
  String get weatherPrecipitation => '降水量';

  @override
  String get weatherPrecipitationProbability => '降水概率';

  @override
  String get weatherWind => '风';

  @override
  String get weatherRelativeHumidity => '相对湿度';

  @override
  String get settingsSecretCode => '用于额外功能的 Sonarpad 代码';

  @override
  String get settingsRequestCode => '向作者申请代码';

  @override
  String get settingsPasteCode => '粘贴代码';

  @override
  String get settingsCancel => '取消';

  @override
  String get settingsSend => '发送';

  @override
  String get settingsFillFieldsCode => '请填写所有字段以申请代码。';

  @override
  String get settingsName => '名字';

  @override
  String get settingsSurname => '姓氏';

  @override
  String get settingsEmail => '电子邮件';

  @override
  String get settingsOperatingSystem => '操作系统';

  @override
  String settingsCodeRequestBody(
    String name,
    String surname,
    String email,
    String os,
  ) {
    return '名字：$name；姓氏：$surname；电子邮件：$email；操作系统：$os';
  }

  @override
  String get settingsNameOptional => '名字（可选）';

  @override
  String get settingsMessageOptional => '消息（可选）';

  @override
  String get settingsVerifyCodeAndSave => '正在验证代码并保存...';

  @override
  String get settingsViewSysLog => '查看系统日志';

  @override
  String settingsMailOpenError(Object error) {
    return '打开电子邮件时出错：$error';
  }

  @override
  String get ok => '确定';

  @override
  String get yes => '是';

  @override
  String get no => '否';

  @override
  String get invia => '发送';

  @override
  String get saveArticle => '保存文章';

  @override
  String get shareArticle => '分享文章';

  @override
  String get shareArticleAsTxt => '以 TXT 分享文章';

  @override
  String get articleSavedSuccess => '文章已保存到“文档”';

  @override
  String get annulla => '取消';

  @override
  String get compilaTuttiICampiPerRichiedereIlCodice => '请填写所有字段以申请代码。';

  @override
  String get selectFolder => '选择文件夹';

  @override
  String get shareOriginalFile => '分享原始文件';

  @override
  String get exportDocument => '导出文档';

  @override
  String get exportFolderZip => '将文件夹导出为 ZIP';

  @override
  String get exportFormatPrompt => '要以哪种格式导出文档？';

  @override
  String get textFormat => '文本（.txt）';

  @override
  String get pdfFormat => 'PDF（.pdf）';

  @override
  String get docxFormat => 'DOCX（.docx）';

  @override
  String get epubFormat => 'EPUB（.epub）';

  @override
  String get exportError => '导出错误';

  @override
  String get newFolder => '新建文件夹';

  @override
  String get folderNameHint => '文件夹名称';

  @override
  String get create => '创建';

  @override
  String get createNewFolder => '创建新文件夹';

  @override
  String get importExternalSources => '从外部来源导入';

  @override
  String get importExternalSourcesTitle => '外部来源';

  @override
  String get importFromDropbox => '从 Dropbox 导入文档';

  @override
  String get importFromProjectGutenberg => '从古登堡计划导入';

  @override
  String get projectGutenbergImportUnavailable => '古登堡计划导入功能暂不可用。';

  @override
  String get importFromInternetArchive => '从互联网档案馆导入';

  @override
  String get internetArchiveTitle => '互联网档案馆';

  @override
  String get internetArchiveSearchLabel => '搜索音频';

  @override
  String get internetArchiveSourceLabel => '来源';

  @override
  String get internetArchiveOldTimeRadio => '经典广播';

  @override
  String get internetArchiveSpeeches => '历史演讲';

  @override
  String get internetArchiveLiveMusic => '现场音乐档案';

  @override
  String get internetArchiveNoItemsFound => '未找到音频项目。';

  @override
  String get saveAudioInDocuments => '将音频保存到“文档”';

  @override
  String get audioSavedInDocuments => '音频已保存到“文档”。';

  @override
  String get noAudioTracksAvailable => '没有可用的音轨。';

  @override
  String get importFromLibriVox => '从 LibriVox 导入';

  @override
  String get gutenbergSearchLabel => '搜索书名或作者';

  @override
  String get sourceLanguageLabel => '语言';

  @override
  String get noGutenbergBooksFound => '未找到图书。';

  @override
  String get loadMore => '加载更多';

  @override
  String sourceLanguageValue(String language) {
    return '语言：$language';
  }

  @override
  String get gutenbergImportAndRead => '导入并阅读';

  @override
  String get gutenbergImporting => '正在导入...';

  @override
  String get librivoxSearchLabel => '搜索有声书';

  @override
  String get noLibrivoxAudiobooksFound => '未找到有声书。';

  @override
  String get librivoxAudiobookSaved => '有声书已保存到“文档”。';

  @override
  String get librivoxSaveAudiobook => '将有声书保存到“文档”';

  @override
  String get librivoxSaving => '正在保存...';

  @override
  String get librivoxNoAudioTracks => '没有可用的音轨。';

  @override
  String get librivoxNotTextExportable => 'LibriVox 有声书不能导出为文本。';

  @override
  String sourceDurationValue(String duration) {
    return '时长：$duration';
  }

  @override
  String get importFromPoetryDb => '从 PoetryDB 导入';

  @override
  String get poetryDbSearchLabel => '搜索诗歌';

  @override
  String get poetryDbSearchBy => '搜索方式';

  @override
  String get poetryDbSearchByTitle => '标题';

  @override
  String get poetryDbSearchByAuthor => '作者';

  @override
  String get poetryDbNoPoemsFound => '未找到诗歌。';

  @override
  String poetryDbLineCount(int count) {
    return '$count 行';
  }

  @override
  String get moveDocument => '移动文档';

  @override
  String get documentMoved => '移动成功';

  @override
  String get outOfFolder => '移出文件夹';

  @override
  String get moveToAnotherFolder => '移动到其他文件夹...';

  @override
  String get ttsError => 'TTS 错误';

  @override
  String get editParagraph => '编辑段落';

  @override
  String get editParagraphTextField => '用于编辑段落的文本框';

  @override
  String get editParagraphHint => '编辑段落文本';

  @override
  String get applyAndSave => '应用并保存';

  @override
  String get textEditedAndSaved => '文本已编辑并保存到当前文档。';

  @override
  String get saveError => '保存时出错';

  @override
  String get docSavedInLibrary => '文档已保存到资料库';

  @override
  String get saveInLibrary => '保存到资料库';

  @override
  String get documentTextLabel => '文档文本';

  @override
  String get modifiedInSonarpad => '已在 Sonarpad 中修改';

  @override
  String get noTextAvailableForDocument => '此文档没有可用文本。';

  @override
  String bookmarkSet(int index) {
    return '已在第 $index 段设置书签。';
  }

  @override
  String get bookmarkRemoved => '书签已移除。';

  @override
  String get docEmpty => '文档为空';

  @override
  String get docSavedSuccessfully => '文档保存成功！';

  @override
  String get writeDocument => '编写文档';

  @override
  String get documentTitleOptional => '标题（可选）';

  @override
  String get documentTitleHint => '例如：购物笔记';

  @override
  String get documentTextField => '文档文本';

  @override
  String get documentTextHint => '从这里开始输入...';

  @override
  String get newDocumentDefaultName => '新建文档';

  @override
  String get saving => '正在保存...';

  @override
  String get saveDocument => '保存文档';

  @override
  String get addRssSource => '添加 RSS 来源';

  @override
  String get add => '添加';

  @override
  String get errorPrefix => '错误';

  @override
  String versionBuild(String version, String buildNumber) {
    return '版本 $version（构建 $buildNumber）';
  }

  @override
  String get whatIsNew => '更新内容';

  @override
  String whatIsNewInVersion(String version) {
    return '版本 $version 的更新内容';
  }

  @override
  String changelogLoadError(Object error) {
    return '加载更新内容时出错：$error';
  }

  @override
  String get visitSonarpadSite => '访问 Sonarpad 网站';

  @override
  String visitSonarpadSiteWithUrl(String url) {
    return '访问 Sonarpad 网站：$url';
  }

  @override
  String get nowPlaying => '正在播放';

  @override
  String openImportedDocument(String name) {
    return '要打开“$name”吗？';
  }

  @override
  String get fileImported => '文件已导入';

  @override
  String importZipError(Object error) {
    return 'ZIP 导入错误：$error';
  }

  @override
  String get dropboxLoginPrompt => '登录 Dropbox 以导入你的文档。';

  @override
  String get loginToDropbox => '登录 Dropbox';

  @override
  String get logoutFromDropbox => '退出 Dropbox';

  @override
  String get dropboxLoginFailed => '登录失败或已取消';

  @override
  String dropboxLoadFolderError(Object error) {
    return '文件夹加载错误：$error';
  }

  @override
  String dropboxImportError(Object error) {
    return '导入错误：$error';
  }

  @override
  String get retry => '重试';

  @override
  String get goBack => '返回';

  @override
  String get noSupportedFilesInFolder => '此文件夹中没有支持的文件。';

  @override
  String get articleNotFound => '未找到文章。';

  @override
  String get errorOpening => '打开时出错';

  @override
  String get recentSearches => '最近搜索';

  @override
  String get recentArticles => '最近文章';

  @override
  String get clearHistory => '清除历史记录';

  @override
  String get confirmClearHistory => '确定要清除所有最近搜索吗？';

  @override
  String get clear => '清除';

  @override
  String get noRecentSearches => '没有最近搜索。';

  @override
  String get logCopiedToClipboard => '日志已复制到剪贴板';

  @override
  String get logCleared => '日志已清除';

  @override
  String get parafarmacoDetailReadyAnnouncement => '产品信息已加载。向右轻扫以选择各个部分。';

  @override
  String get systemLog => '系统日志';

  @override
  String get clearSystemLog => '清除日志';

  @override
  String get copySystemLog => '复制日志';

  @override
  String get sendLogToDeveloper => '发送问题报告';

  @override
  String get developerLogNameOptional => '姓名（可选）';

  @override
  String get developerLogSend => '发送';

  @override
  String get developerLogSending => '正在发送报告...';

  @override
  String get developerLogSent => '报告已发送给开发者。';

  @override
  String get developerLogSendFailed => '无法发送报告，请稍后重试。';

  @override
  String get donateWithPaypal => '通过 PayPal 捐赠';

  @override
  String get bankTransferTitle => '银行转账';

  @override
  String get enableVideo => '启用视频';

  @override
  String get calendar => '日历';

  @override
  String get calendarHint => '查看日历、节假日、今日圣人和你的提醒';

  @override
  String get saintOfTheDay => '今日圣人';

  @override
  String get quoteOfTheDay => '每日名言';

  @override
  String get reminders => '提醒';

  @override
  String get addReminder => '添加提醒';

  @override
  String get removeReminder => '移除提醒';

  @override
  String get noReminders => '没有提醒';

  @override
  String get writeReminder => '在这里输入提醒内容...';

  @override
  String get saveReminder => '保存';

  @override
  String get cancelReminder => '取消';

  @override
  String get backToToday => '返回今天';

  @override
  String get calendarToday => '今天';

  @override
  String get calendarTomorrow => '明天';

  @override
  String get calendarYesterday => '昨天';

  @override
  String get share => '分享';

  @override
  String get shareCalendarDayOptions => '分享选项';

  @override
  String get shareCalendarDayOnly => '仅分享日期';

  @override
  String get shareCalendarDayWithReminder => '分享日期和提醒';

  @override
  String get listenToAll => '全部朗读';

  @override
  String reminderSaved(int count) {
    return '$count 个提醒';
  }

  @override
  String get audiodescriptionTitle => '音频描述';

  @override
  String get audiodescriptionRecent => '最近';

  @override
  String get audiodescriptionAll => '全部音频描述';

  @override
  String get audiodescriptionFilm => '电影';

  @override
  String get audiodescriptionSearch => '搜索 Rai 音频描述';

  @override
  String get audiodescriptionLoading => '正在加载...';

  @override
  String get audiodescriptionError => '加载目录时出错';

  @override
  String get audiodescriptionEmpty => '未找到项目';

  @override
  String get radio => '广播';

  @override
  String get radioHint => '搜索广播电台、收听流媒体并管理收藏';

  @override
  String get radioTitle => '世界各地的广播电台';

  @override
  String get radioFavoritesButton => '收藏的广播电台';

  @override
  String get radioNoFavorites => '没有收藏的广播电台。';

  @override
  String get radioSearchText => '搜索广播电台';

  @override
  String get radioSearchHint => '电台名称或城市...';

  @override
  String get radioLanguage => '语言';

  @override
  String get radioBrowseBy => '浏览方式';

  @override
  String get radioBrowseByLanguage => '按语言浏览';

  @override
  String get radioBrowseByCountry => '按国家/地区浏览';

  @override
  String get radioCountry => '国家/地区';

  @override
  String get radioGenre => '类型';

  @override
  String get radioActiveFilters => '当前筛选条件';

  @override
  String get radioResetFilters => '重置筛选条件';

  @override
  String get radioFiltersReset => '筛选条件已重置。';

  @override
  String get radioCity => '城市';

  @override
  String get radioSearch => '搜索';

  @override
  String get radioSearching => '正在加载电台...';

  @override
  String get radioSearchResults => '电台搜索结果';

  @override
  String get radioNoResults => '未找到电台。';

  @override
  String radioResultsFound(int count) {
    return '找到 $count 个广播电台';
  }

  @override
  String radioSearchError(Object error) {
    return '电台搜索错误：$error';
  }

  @override
  String radioNowPlaying(String name) {
    return '正在播放 $name';
  }

  @override
  String radioPlayError(Object error) {
    return '广播流错误：$error';
  }

  @override
  String get radioAddFavorite => '添加到收藏';

  @override
  String get radioRemoveFavorite => '从收藏中移除';

  @override
  String radioFavoriteAdded(String name) {
    return '已将 $name 添加到收藏。';
  }

  @override
  String radioFavoriteRemoved(String name) {
    return '已将 $name 从收藏中移除。';
  }

  @override
  String get tvSearchFieldLabel => '搜索电视频道';

  @override
  String get tvSearchFieldHint => '频道名称...';

  @override
  String get tvSearchButton => '搜索';

  @override
  String get tvSearchResults => '电视频道搜索结果';

  @override
  String get tvSearchEmptyQuery => '请输入要搜索的电视频道名称。';

  @override
  String tvSearchNoResults(String query) {
    return '未找到与 $query 匹配的电视频道。';
  }

  @override
  String get tvOpenChannelHint => '轻点以播放电视频道';

  @override
  String tvNowOnAir(String title) {
    return '正在播出：$title';
  }

  @override
  String get radioAddCommunity => '将电台添加到 Sonarpad 社区';

  @override
  String get radioAddName => '电台名称';

  @override
  String get radioAddUrl => '流媒体地址';

  @override
  String get radioAddSubmit => '验证并添加';

  @override
  String get radioAddMissingFields => '请输入电台名称和流媒体地址。';

  @override
  String get radioCommunityAdded => '电台已成功添加到 Sonarpad 社区。';

  @override
  String radioCommunityAddError(Object error) {
    return '添加电台时出错：$error';
  }

  @override
  String get radioPlay => '播放';

  @override
  String get tvPreviousChannel => '上一个频道';

  @override
  String get tvNextChannel => '下一个频道';

  @override
  String get tvPlayLive => '播放直播';

  @override
  String get playAndRecord => '播放并录制';

  @override
  String get startRecording => '开始录制';

  @override
  String get pauseRecording => '暂停录制';

  @override
  String get resumeRecording => '继续录制';

  @override
  String get stopRecording => '停止录制';

  @override
  String get recordings => '录音';

  @override
  String get recordingInProgressStatus => '录制进行中';

  @override
  String get scheduledRecordingInProgressStatus => '定时录制进行中';

  @override
  String scheduledRecordingPendingStatus(Object dateTime) {
    return '计划于 $dateTime';
  }

  @override
  String recordingCannotOpenBeforeScheduledStart(Object dateTime) {
    return '此录制尚未开始，将于 $dateTime 开始。';
  }

  @override
  String get recordingCannotOpenWhileInProgress => '无法打开此录制，因为录制仍在进行中。';

  @override
  String get blindLibrarySearchCatalog => '搜索目录';

  @override
  String get selectRecordings => '选择录音';

  @override
  String get selectAll => '选择全部';

  @override
  String get deselectAll => '取消全选';

  @override
  String selectionActionCount(String action, int count) {
    return '$action ($count)';
  }

  @override
  String deleteRecordingsConfirmation(int count) {
    return '永久删除 $count 条录音吗？';
  }

  @override
  String get recordingDeleted => '录制内容已删除。';

  @override
  String get recordingsDeleted => '录制内容已删除。';

  @override
  String get noRecordings => '没有录音。';

  @override
  String get recordingStarted => '录制已开始。';

  @override
  String recordingSaved(Object path) {
    return '录音已保存：$path';
  }

  @override
  String recordingError(Object error) {
    return '录制错误：$error';
  }

  @override
  String get routeTitle => '路线';

  @override
  String get routeFrom => '起点';

  @override
  String get routeTo => '终点';

  @override
  String get routeCountry => '国家/地区';

  @override
  String get routeCountryItaly => '意大利';

  @override
  String get routeCountryFrance => '法国';

  @override
  String get routeCountrySpain => '西班牙';

  @override
  String get routeCountryCzechRepublic => '捷克共和国';

  @override
  String get routeVehicle => '出行方式';

  @override
  String get routeType => '路线类型';

  @override
  String get routeIncludeMunicipalities => '包含途经城镇';

  @override
  String get routeWalking => '步行';

  @override
  String get routeCycling => '骑行';

  @override
  String get routeDriving => '驾车';

  @override
  String get routeWheelchair => '轮椅';

  @override
  String get routeFastest => '最快';

  @override
  String get routeShortest => '最短';

  @override
  String get routeCalculate => '计算路线';

  @override
  String get routeCalculating => '正在计算...';

  @override
  String get routeChooseFrom => '选择起点';

  @override
  String get routeChooseTo => '选择目的地';

  @override
  String get routeCancel => '取消';

  @override
  String get routeErrorMissingFields => '请输入起点和目的地';

  @override
  String get routeErrorFromNotFound => '未找到起始地址';

  @override
  String get routeErrorToNotFound => '未找到目的地地址';

  @override
  String get routeResultsTitle => '可用路线';

  @override
  String get routeDistance => '距离';

  @override
  String get routeDuration => '时长';

  @override
  String get routeNavigation => '导航详情';

  @override
  String get routeStartMunicipality => '起始城市';

  @override
  String get routeEnterMunicipality => '进入城市';

  @override
  String routeError(Object error) {
    return '错误：$error';
  }

  @override
  String get radioLanguageIt => '意大利语';

  @override
  String get radioLanguageEn => '英语';

  @override
  String get radioLanguageDe => '德语';

  @override
  String get radioLanguageCountryCh => '瑞士';

  @override
  String get radioLanguageEs => '西班牙语';

  @override
  String get radioLanguagePt => '葡萄牙语';

  @override
  String get radioLanguageSv => '瑞典语';

  @override
  String get radioLanguageVi => '越南语';

  @override
  String get radioLanguageCs => '捷克语';

  @override
  String get radioLanguagePl => '波兰语';

  @override
  String get radioLanguageFr => '法语';

  @override
  String get radioLanguageSr => '塞尔维亚语';

  @override
  String get radioLanguageUk => '乌克兰语';

  @override
  String get radioLanguageHi => '印地语';

  @override
  String get radioLanguageLt => '立陶宛语';

  @override
  String get radioLanguageRu => '俄语';

  @override
  String get radioLanguageZh => '中文';

  @override
  String get radioCountryOptionIt => '意大利';

  @override
  String get radioCountryOptionUs => '美国';

  @override
  String get radioCountryOptionGb => '英国';

  @override
  String get radioCountryOptionFr => '法国';

  @override
  String get radioCountryOptionEs => '西班牙';

  @override
  String get radioCountryOptionDe => '德国';

  @override
  String get radioCountryOptionCh => '瑞士';

  @override
  String get radioCountryOptionAt => '奥地利';

  @override
  String get radioCountryOptionBe => '比利时';

  @override
  String get radioCountryOptionNl => '荷兰';

  @override
  String get radioCountryOptionPt => '葡萄牙';

  @override
  String get radioCountryOptionBr => '巴西';

  @override
  String get radioCountryOptionAr => '阿根廷';

  @override
  String get radioCountryOptionMx => '墨西哥';

  @override
  String get radioCountryOptionCa => '加拿大';

  @override
  String get radioCountryOptionAu => '澳大利亚';

  @override
  String get radioCountryOptionIe => '爱尔兰';

  @override
  String get radioCountryOptionSe => '瑞典';

  @override
  String get radioCountryOptionPl => '波兰';

  @override
  String get radioCountryOptionJp => '日本';

  @override
  String get radioGenreOptionAll => '所有类型';

  @override
  String get radioGenreOptionNews => '新闻';

  @override
  String get radioGenreOptionMusic => '音乐';

  @override
  String get radioGenreOptionSport => '体育';

  @override
  String get radioGenreOptionTalk => '谈话与分析';

  @override
  String get radioGenreOptionPop => '流行音乐';

  @override
  String get radioGenreOptionRock => '摇滚';

  @override
  String get radioGenreOptionClassical => '古典音乐';

  @override
  String get radioGenreOptionJazz => '爵士乐';

  @override
  String get radioGenreOptionDance => '舞曲';

  @override
  String get radioGenreOptionBlues => '蓝调';

  @override
  String get radioGenreOptionCountry => '乡村音乐';

  @override
  String get radioGenreOptionHiphop => '嘻哈';

  @override
  String get radioGenreOptionElectronic => '电子音乐';

  @override
  String get radioGenreOptionLatin => '拉丁音乐';

  @override
  String get radioGenreOptionReggae => '雷鬼';

  @override
  String get radioGenreOptionMetal => '金属';

  @override
  String get radioGenreOptionFolk => '民谣';

  @override
  String get radioGenreOptionReligion => '宗教';

  @override
  String get radioGenreOptionLocal => '本地';

  @override
  String get radioGenreOptionCulture => '文化';

  @override
  String get radioGenreOptionOldies => '70 / 80 / 90 年代';

  @override
  String get radioGenreOptionKids => '儿童';

  @override
  String get radioGenreOptionAmbient => '氛围音乐';

  @override
  String get radioCommunityLanguageItalian => '意大利语';

  @override
  String get radioCommunityLanguageEnglish => '英语';

  @override
  String get radioCommunityLanguageSpanish => '西班牙语';

  @override
  String get radioCommunityLanguageFrench => '法语';

  @override
  String get radioCommunityLanguageGerman => '德语';

  @override
  String get radioCommunityLanguagePortuguese => '葡萄牙语';

  @override
  String get radioCommunityLanguageSwedish => '瑞典语';

  @override
  String get radioCommunityLanguageVietnamese => '越南语';

  @override
  String get radioCommunityLanguageCzech => '捷克语';

  @override
  String get radioCommunityLanguagePolish => '波兰语';

  @override
  String get radioCommunityLanguageSerbian => '塞尔维亚语';

  @override
  String get radioCommunityLanguageUkrainian => '乌克兰语';

  @override
  String get radioCommunityLanguageLithuanian => '立陶宛语';

  @override
  String get radioCommunityLanguageRussian => '俄语';

  @override
  String get radioCommunityLanguageChinese => '中文';

  @override
  String get radioCommunityLanguageHindi => '印地语';

  @override
  String routeDistanceMeters(int meters) {
    return '$meters 米';
  }

  @override
  String routeDistanceKilometers(String kilometers) {
    return '$kilometers 公里';
  }

  @override
  String routeDurationMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String routeDurationHoursMinutes(int hours, int minutes) {
    return '$hours 小时 $minutes 分钟';
  }

  @override
  String get cinemaTitle => '院线电影';

  @override
  String get cinemaNoMovies => '目前未找到电影。';

  @override
  String get cinemaError => '加载电影时出错。';

  @override
  String cinemaReleased(String date) {
    return '上映日期：$date';
  }

  @override
  String get cinemaOverviewLabel => '简介：';

  @override
  String get cinemaUpcomingReleases => '即将上映';

  @override
  String cinemaWillRelease(String date) {
    return '上映日期：$date';
  }

  @override
  String get cinemaOpenTrailer => '打开预告片';

  @override
  String get concertsArtist => '艺人、球队或活动';

  @override
  String get concertsAllCities => '留空以搜索目录中的所有城市';

  @override
  String get concertsDates => '按日期筛选';

  @override
  String get concertsFrom => '开始日期';

  @override
  String get concertsTo => '结束日期';

  @override
  String get concertsDay => '日';

  @override
  String get concertsMonth => '月';

  @override
  String get concertsYear => '年';

  @override
  String get concertsQueryRequired => '要搜索此目录中的所有活动，请输入城市或活动名称，或选择类别。';

  @override
  String get concertsCategory => '类别';

  @override
  String get concertsAllEvents => '所有活动';

  @override
  String get concertsTitle => '搜索演唱会和活动';

  @override
  String get concertsSearchHint => '输入城市（例如北京、上海）';

  @override
  String get concertsSearchLabel => '按城市搜索音乐会';

  @override
  String get concertsSearchTooltip => '搜索';

  @override
  String get concertsInitialText =>
      '国家选择当地的 Eventim/TicketOne 目录，其中可能包含国外活动。购买请前往售票网站，可能需要账户。';

  @override
  String get concertsEmpty => '没有符合筛选条件的演唱会。';

  @override
  String get concertsVenue => '演出地点：';

  @override
  String get concertsBuyTickets => '打开售票网站';

  @override
  String get podcastPlayedEpisodes => '已播放单集';

  @override
  String get podcastSelectDate => '选择日期';

  @override
  String get podcastNoDatesAvailable => '这些单集没有可用日期。';

  @override
  String get podcastChapters => '章节';

  @override
  String get podcastChaptersUnavailable => '此单集没有可用章节。';

  @override
  String get podcastUnplayed => '未播放单集';

  @override
  String get routeReadAction => '朗读路线';

  @override
  String get routeSaveAction => '保存到文档';

  @override
  String get routeOpenAction => '打开路线';

  @override
  String get routeAppleMapsAction => '地图';

  @override
  String get routeGoogleMapsAction => 'Google Maps';

  @override
  String get routeOpenError => '无法打开导航应用。';

  @override
  String get routeSaveSuccess => '路线已保存到文档';

  @override
  String get deleteItem => '删除';

  @override
  String get audiobookMp3Format => 'MP3 有声书（.mp3）';

  @override
  String get audiobookM4bFormat => 'M4B 有声书（.m4b）';

  @override
  String get exportCompleteTitle => '导出完成';

  @override
  String get exportCompleteMessage => '文件已成功创建。要保存到 Sonarpad 还是分享？';

  @override
  String get saveInSonarpad => '保存到 Sonarpad';

  @override
  String get exportSavedInSonarpad => '文件已保存到 Sonarpad 文档。';

  @override
  String get audiobookResumeTitle => '有声书制作已中断';

  @override
  String audiobookResumeMessage(int percent) {
    return '已生成 $percent% 的音频。要按原设置继续吗？';
  }

  @override
  String get audiobookRestart => '从头开始';

  @override
  String get audiobookAnnouncement => '每个分段开头的播报';

  @override
  String get audiobookAnnouncementNone => '不播报';

  @override
  String get audiobookAnnouncementTitle => '书名';

  @override
  String get audiobookAnnouncementTitleNumber => '书名 + 分段编号';

  @override
  String get audiobookAnnouncementFileName => '文件名';

  @override
  String get audiobookAnnouncementFileNameNumber => '文件名 + 分段编号';

  @override
  String audiobookAnnouncePart(String label, int number) {
    return '$label，第 $number 部分';
  }

  @override
  String get audiobookSplit => '拆分有声书';

  @override
  String audiobookPartCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 部分',
      one: '1 部分',
      zero: '不拆分',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPartsReady => '你可以一次保存或分享有声书的所有部分。';

  @override
  String get audiobookExportProgressTitle => '正在创建有声书';

  @override
  String get audiobookExportPreparing => '正在准备有声书...';

  @override
  String get audiobookExportGeneratingAudio => '正在生成音频';

  @override
  String get audiobookExportConvertingAudio => '正在进行最终音频转换...';

  @override
  String get audiobookExportFinalizing => '正在完成...';

  @override
  String get routeRecentRoutes => '最近路线';

  @override
  String get routeRecentRoutesEmpty => '没有最近路线';

  @override
  String routeNavigationFromTo(Object from, Object to, Object date) {
    return '从 $from 到 $to 的导航详情 - $date';
  }

  @override
  String get sortPodcastsAlphabetically => '按字母顺序排列播客';

  @override
  String get sortRadioFavoritesAlphabetically => '按字母顺序排列收藏';

  @override
  String get podcastsSortedAlphabetically => '播客已按字母顺序排列。';

  @override
  String get radioFavoritesSortedAlphabetically => '收藏的电台已按字母顺序排列。';

  @override
  String get settingsIncludeFootnotesInText => '在文本中包含脚注';

  @override
  String get settingsIncludeFootnotesInTextHint =>
      '对于支持的 EPUB 图书，在引用脚注的段落后立即显示相应注释。';

  @override
  String get documentFootnoteLabel => '脚注';

  @override
  String get settingsMultipleDocumentBookmarks => '允许文档使用多个书签';

  @override
  String get settingsMultipleDocumentBookmarksHint =>
      '关闭后，每个文档只保留一个书签。启用后，可以在同一文档中保存多个书签。';

  @override
  String get documentGoToBookmarkAction => '转到书签';

  @override
  String get documentChooseBookmarkTitle => '选择书签';

  @override
  String get documentDeleteBookmarkAction => '删除书签';

  @override
  String get documentKeepBookmarkTitle => '要保留哪个书签？';

  @override
  String get documentKeepBookmarkMessage => '已关闭多个书签。请选择一个要保留的书签，其他书签将被删除。';

  @override
  String documentBookmarkChoiceLabel(int order, int paragraph) {
    return '书签 $order，第 $paragraph 段';
  }

  @override
  String documentBookmarkChoiceLabelWithPreview(
    int order,
    int paragraph,
    String preview,
  ) {
    return '书签 $order，第 $paragraph 段。$preview';
  }

  @override
  String get settingsSonarTubePlayerActions => 'SonarTube 按钮和行为';

  @override
  String get settingsSonarTubeAutoplay => '自动播放';

  @override
  String get settingsSonarTubeAutoplayHint =>
      '视频或音轨结束后，如果有下一项，SonarTube 会自动播放下一项。';

  @override
  String get settingsVideoLandscapeFullscreen => '横屏全屏视频';

  @override
  String get settingsVideoLandscapeFullscreenHint =>
      '启用视频后，将以横屏全屏方式显示。仅音频广播不受影响。';

  @override
  String get settingsPodcastCacheTitle => '播客缓存';

  @override
  String get settingsPodcastCacheHint => '仅清除播客临时文件。订阅、历史记录和已导入音频不会被删除。';

  @override
  String settingsPodcastCacheSize(String size) {
    return '已用空间：$size';
  }

  @override
  String get clearPodcastCache => '清除播客缓存';

  @override
  String get confirmClearPodcastCacheTitle => '清除播客缓存？';

  @override
  String get confirmClearPodcastCacheMessage => '将删除播客临时文件。订阅和单集历史记录不会被删除。';

  @override
  String podcastCacheCleared(String size) {
    return '播客缓存已清除，释放 $size。';
  }

  @override
  String get podcastCacheEmpty => '播客缓存已经为空。';

  @override
  String get pharmacyFeatureTitle => '药品、保健用品和补充剂';

  @override
  String get pharmacyProductsSectionTitle => '保健用品和补充剂';

  @override
  String get pharmacyProductsLoadingTitle => '正在搜索保健用品和补充剂...';

  @override
  String get pharmacyProductsErrorTitle => '搜索保健用品和补充剂时出错';

  @override
  String get pharmacyProductsNoResultsTitle => '未找到保健用品或补充剂';

  @override
  String get mediaCutterTitle => '剪切媒体文件';

  @override
  String get mediaCutterInstruction1 => '打开音频或视频文件，播放并移动到希望剪切的位置。';

  @override
  String get mediaCutterInstruction2 => '暂停后按“分割”，然后在“要保存的片段”中删除不需要的片段，再按“保存”。';

  @override
  String get mediaCutterOpenFile => '打开媒体文件';

  @override
  String mediaCutterSelectedFile(String fileName) {
    return '已选文件：$fileName';
  }

  @override
  String get mediaCutterPosition => '剪切位置';

  @override
  String get mediaCutterPositionHint => '每次前进或后退 1 秒。';

  @override
  String get mediaCutterHideVideoPreview => '隐藏视频';

  @override
  String get mediaCutterVideoRotation => '视频旋转';

  @override
  String get mediaCutterVideoRotationNone => '不旋转';

  @override
  String get mediaCutterVideoRotationRight => '向右旋转';

  @override
  String get mediaCutterVideoRotationLeft => '向左旋转';

  @override
  String get mediaCutterVideoRotationUpsideDown => '旋转 180 度';

  @override
  String get mediaCutterVideoPreview => '视频预览';

  @override
  String get mediaCutterSplit => '分割';

  @override
  String get mediaCutterPartsTitle => '要保存的片段';

  @override
  String get mediaCutterPartsHint =>
      '轻点片段可试听。已删除的片段会从列表中消失，播放时会跳过，也不会被保存。音频效果只会在保存媒体时应用到整个片段。';

  @override
  String mediaCutterPartLabel(int index) {
    return '片段 $index';
  }

  @override
  String mediaCutterPartRange(String start, String end) {
    return '从 $start 到 $end';
  }

  @override
  String get mediaCutterSave => '保存';

  @override
  String get mediaCutterReady => '就绪。';

  @override
  String get mediaCutterUnsavedExitTitle => '文件未保存';

  @override
  String get mediaCutterUnsavedExitMessage => '文件尚未保存。确定要离开吗？';

  @override
  String get mediaCutterNoFile => '请先打开一个媒体文件。';

  @override
  String get mediaCutterInvalidSplitPoint => '请选择文件内部的位置，不能是开头或结尾。';

  @override
  String get mediaCutterSplitAlreadyExists => '此位置已经有分割点。';

  @override
  String mediaCutterSplitAdded(String position) {
    return '已在 $position 添加分割点。';
  }

  @override
  String get mediaCutterSaving => '正在处理...';

  @override
  String mediaCutterSaved(String fileName) {
    return '文件已保存：$fileName';
  }

  @override
  String mediaCutterLoadFailed(Object error) {
    return '无法打开文件：$error';
  }

  @override
  String mediaCutterSaveFailed(Object error) {
    return '保存失败：$error';
  }

  @override
  String get mediaCutterNoPartsToSave => '保存前至少保留一个片段。';

  @override
  String get mediaCutterRestoreDeletedPart => '恢复已删除片段';

  @override
  String get mediaCutterNoDeletedParts => '没有可恢复的已删除片段。';

  @override
  String get mediaCutterPartDeleteAction => '删除';

  @override
  String get mediaCutterPartTapHint => '双击可预览此片段。可使用“编辑片段”、“删除”或“调整效果”操作。';

  @override
  String mediaCutterPartDeleted(String start, String end) {
    return '已删除从 $start 到 $end 的片段。';
  }

  @override
  String mediaCutterPartRestored(String start, String end) {
    return '已恢复从 $start 到 $end 的片段。';
  }

  @override
  String get mediaCutterPartEffectsAction => '调整效果';

  @override
  String get mediaCutterPartEditAction => '编辑片段';

  @override
  String get mediaCutterPartEditDescription => '将片段开头或结尾移动 1 秒，然后试听编辑后的片段。';

  @override
  String mediaCutterPartAdjusted(String start, String end) {
    return '片段已编辑：从 $start 到 $end。';
  }

  @override
  String get mediaCutterPartEffectsTitle => '片段效果';

  @override
  String get mediaCutterPartEffectsDescription => '仅调整此片段的音量和效果。';

  @override
  String get mediaCutterPartVolumeLabel => '片段音量';

  @override
  String mediaCutterPartVolumeValue(int percent) {
    return '片段音量：$percent%';
  }

  @override
  String get mediaCutterPartEffect => '音频效果';

  @override
  String get mediaCutterPartEffectNone => '无效果';

  @override
  String get mediaCutterPartEffectEcho => '轻微回声';

  @override
  String get mediaCutterPartEffectEchoRoom => '房间回声';

  @override
  String get mediaCutterPartEffectEchoChamber => '回声室';

  @override
  String get mediaCutterPartEffectEchoCathedral => '大教堂回声';

  @override
  String get mediaCutterPartEffectLargeRoom => '大房间';

  @override
  String get mediaCutterPartEffectSmallRoom => '小房间';

  @override
  String get mediaCutterPartEffectBathroom => '浴室';

  @override
  String get mediaCutterPartEffectTunnel => '隧道';

  @override
  String get mediaCutterPartEffectRepeatEcho => '重复回声';

  @override
  String get mediaCutterPartEffectCorridor => '走廊';

  @override
  String get mediaCutterPartEffectDelay => '延迟';

  @override
  String get mediaCutterPartEffectReverb => '轻微混响';

  @override
  String get mediaCutterPartEffectChorus => '合唱';

  @override
  String get mediaCutterPartEffectPitchLow => '低音调';

  @override
  String get mediaCutterPartEffectPitchVeryLow => '极低音调';

  @override
  String get mediaCutterPartEffectPitchHigh => '高音调';

  @override
  String get mediaCutterPartEffectPitchVeryHigh => '极高音调';

  @override
  String get mediaCutterPartEffectRobot => '机器人声音';

  @override
  String get mediaCutterPartEffectSuperRobot => '超级机器人';

  @override
  String get mediaCutterPartEffectHelicopter => '直升机';

  @override
  String get mediaCutterPartEffectAlien => '外星人颤音';

  @override
  String get mediaCutterPartEffectBrightVoice => '清亮声音';

  @override
  String get mediaCutterPartEffectDarkVoice => '低沉声音';

  @override
  String get mediaCutterPartEffectGhost => '幽灵';

  @override
  String get mediaCutterPartEffectTelephone => '电话';

  @override
  String get mediaCutterPartEffectOldRadio => '老式收音机';

  @override
  String get mediaCutterPartEffectMegaphone => '扩音器';

  @override
  String get mediaCutterPartEffectUnderwater => '水下';

  @override
  String get mediaCutterPartEffectMonster => '怪物';

  @override
  String get mediaCutterPartEffectChipmunk => '花栗鼠';

  @override
  String get mediaCutterPartEffectDream => '梦境';

  @override
  String get mediaCutterPartEffectDistortion => '失真';

  @override
  String get mediaCutterPartEffectLoFi => '低保真';

  @override
  String get mediaCutterPartEffectReverseEcho => '反向回声';

  @override
  String get mediaCutterPartEffectFadeIn => '淡入';

  @override
  String get mediaCutterPartEffectFadeOut => '淡出';

  @override
  String get mediaCutterPartEffectAmountLabel => '效果强度';

  @override
  String mediaCutterPartEffectAmountValue(int percent) {
    return '效果强度：$percent%';
  }

  @override
  String get mediaCutterPartPreviewAction => '预览';

  @override
  String get mediaCutterPartEffectsSavedOnly => '预览使用所选音量。音频效果会在保存时应用。';

  @override
  String mediaCutterPartEffectsApplied(String start, String end) {
    return '已更新从 $start 到 $end 的片段效果。';
  }

  @override
  String mediaCutterPartEffectsSummary(int percent, String effect) {
    return '音量 $percent%，效果 $effect';
  }

  @override
  String get mediaCutterGuidedModeTitle => '引导式剪切';

  @override
  String get mediaCutterGuidedModeDescription => '适合初学者。选择起点和终点，试听剪切结果，然后应用。';

  @override
  String get mediaCutterAdvancedModeTitle => '高级剪切';

  @override
  String get mediaCutterAdvancedModeDescription =>
      '参考常见媒体编辑程序设计。可以将媒体文件分成多个片段，并删除不需要的部分。';

  @override
  String get mediaCutterChangeCutMode => '更改剪切类型';

  @override
  String get mediaCutterGuidedSetStart => '设置剪切起点';

  @override
  String get mediaCutterGuidedSetEnd => '设置剪切终点';

  @override
  String get mediaCutterGuidedApplyCut => '应用剪切';

  @override
  String get mediaCutterGuidedListenCut => '试听剪切';

  @override
  String get mediaCutterGuidedModifyCut => '编辑剪切';

  @override
  String get mediaCutterGuidedMoveStartBackOneSecond => '将剪切起点后退 1 秒';

  @override
  String get mediaCutterGuidedMoveStartForwardOneSecond => '将剪切起点前进 1 秒';

  @override
  String get mediaCutterGuidedMoveEndBackOneSecond => '将剪切终点后退 1 秒';

  @override
  String get mediaCutterGuidedMoveEndForwardOneSecond => '将剪切终点前进 1 秒';

  @override
  String get mediaCutterCutEditPrecisionLabel => '剪切编辑精度';

  @override
  String mediaCutterCutEditPrecisionValue(String value) {
    return '剪切编辑精度：$value';
  }

  @override
  String get mediaCutterCutEditStepOneSecond => '1 秒';

  @override
  String get mediaCutterCutEditStepHalfSecond => '0.5 秒';

  @override
  String get mediaCutterCutEditStepQuarterSecond => '0.25 秒';

  @override
  String get mediaCutterCutEditStepTenthSecond => '0.10 秒';

  @override
  String mediaCutterMoveStartBackBy(String value) {
    return '将剪切起点后退 $value';
  }

  @override
  String mediaCutterMoveStartForwardBy(String value) {
    return '将剪切起点前进 $value';
  }

  @override
  String mediaCutterMoveEndBackBy(String value) {
    return '将剪切终点后退 $value';
  }

  @override
  String mediaCutterMoveEndForwardBy(String value) {
    return '将剪切终点前进 $value';
  }

  @override
  String mediaCutterGuidedCutAdjusted(String start, String end) {
    return '剪切已更改：从 $start 到 $end。';
  }

  @override
  String get mediaCutterGuidedNoCut => '没有剪切';

  @override
  String get mediaCutterGuidedEffectsAction => '调整文件效果';

  @override
  String get mediaCutterGuidedEffectsDescription => '调整整个结果文件的音量和效果。';

  @override
  String get mediaCutterGuidedFileTapHint => '双击可播放结果文件。使用“调整文件效果”可将效果应用到整个文件。';

  @override
  String mediaCutterGuidedStartSet(String start) {
    return '剪切起点已设为 $start。';
  }

  @override
  String mediaCutterGuidedEndSet(String start, String end) {
    return '剪切终点已设为 $end。剪切范围从 $start 到 $end。';
  }

  @override
  String mediaCutterGuidedCutApplied(String start, String end) {
    return '已应用从 $start 到 $end 的剪切。';
  }

  @override
  String get mediaCutterGuidedNeedStartEnd => '请先设置剪切起点和终点。';

  @override
  String mediaCutterGuidedCutSummary(String start, String end) {
    return '剪切范围：$start 到 $end';
  }

  @override
  String mediaCutterGuidedMultipleCutSummary(int count, String cuts) {
    return '$count 个剪切：$cuts';
  }

  @override
  String get mediaCutterGuidedPendingCutExitMessage =>
      '你有一个尚未应用的引导式剪切。要在不保留它的情况下离开吗？';

  @override
  String mediaCutterSplitAddedAnnouncement(int partNumber) {
    return '已添加分割点。已添加片段 $partNumber。';
  }

  @override
  String get newsAddCommunitySource => '将新闻来源添加到 Sonarpad 社区';

  @override
  String get newsBrowseCommunitySources => '社区新闻来源';

  @override
  String get newsAddCommunityInstructions =>
      '输入来源标题以及 RSS 源网址或网站网址。Sonarpad 会使用所选新闻语言；如果输入的是网站网址，还会尝试自动查找订阅源。';

  @override
  String get newsCommunitySourceName => '来源标题';

  @override
  String get newsCommunitySourceUrl => 'RSS 源或网站网址';

  @override
  String get newsCommunitySubmit => '检查并添加';

  @override
  String get newsCommunityChecking => '正在检查订阅源或网站...';

  @override
  String get newsCommunityMissingFields => '请输入标题以及订阅源或网站网址。';

  @override
  String get newsCommunityAdded => '新闻来源已成功添加到 Sonarpad 社区。';

  @override
  String newsCommunityAddError(Object error) {
    return '添加新闻来源时出错：$error';
  }

  @override
  String newsCommunitySelectedLanguage(Object language) {
    return '所选语言：$language';
  }

  @override
  String get newsCommunitySourcesTitle => '社区新闻来源';

  @override
  String get searchDocuments => '搜索文档';

  @override
  String get searchSonarpadCommunitySources => '搜索 Sonarpad 社区新闻来源';

  @override
  String get newsCommunitySourcesEmpty => '此语言暂无社区新闻来源。';

  @override
  String newsCommunitySourcesError(Object error) {
    return '加载社区新闻来源时出错：$error';
  }

  @override
  String newsCommunitySourceAddedToLibrary(Object name) {
    return '已将 $name 添加到你的新闻资料库。';
  }

  @override
  String newsCommunityAddToLibraryError(Object error) {
    return '添加到资料库时出错：$error';
  }

  @override
  String get newsCommunitySourceTapHint => '轻点可将其添加到你的新闻资料库。';

  @override
  String get developerModeEnabled => '开发者模式已启用。';

  @override
  String get developerModeDisabled => '开发者模式已关闭。';

  @override
  String get developerSectionTitle => '开发者';

  @override
  String get developerUseExperimentalFlutterRenderer => '使用实验性 Flutter 渲染器';

  @override
  String get developerUseExperimentalFlutterRendererHint =>
      '暂时停用 UIKit，以比较 VoiceOver 在纯 Flutter 下的表现。';

  @override
  String get letterJumpSelectLetter => '选择字母';

  @override
  String get letterJumpSelected => '已选择';

  @override
  String get settingsToggleOn => '开启';

  @override
  String get settingsToggleOff => '关闭';

  @override
  String get radioDirectoryLoading => '正在更新广播国家/地区和语言...';

  @override
  String get recentRadios => '最近电台';

  @override
  String get radioNextPage => '下一页';

  @override
  String radioPageOf(Object current, Object total) {
    return '第 $current 页，共 $total 页';
  }

  @override
  String radioPageCurrent(Object current) {
    return '第 $current 页';
  }

  @override
  String get radioNoResultsWithQuery => '未找到电台。请尝试只输入电台名称，不要输入类型，或更改语言/国家地区。';

  @override
  String get radioNoResultsGeneric => '未找到电台。请尝试其他语言、国家/地区或类型。';

  @override
  String radioSearchRawError(Object error) {
    return '电台搜索错误：$error';
  }

  @override
  String get radioBrowserConnectionError => '连接 Radio Browser 时出错。请稍后重试。';

  @override
  String get documentIndexLoadingMessage => '正在加载目录...请稍候。';

  @override
  String get documentIndexUnavailableMessage => '此 EPUB 没有可用目录。';

  @override
  String mediaCutterVolumeSummary(Object percent) {
    return '音量 $percent%';
  }

  @override
  String mediaCutterDurationSummary(Object duration) {
    return '时长 $duration';
  }

  @override
  String get mediaCutterDurationHourOne => '小时';

  @override
  String get mediaCutterDurationHourFew => '小时';

  @override
  String get mediaCutterDurationHourMany => '小时';

  @override
  String get mediaCutterDurationMinuteOne => '分钟';

  @override
  String get mediaCutterDurationMinuteFew => '分钟';

  @override
  String get mediaCutterDurationMinuteMany => '分钟';

  @override
  String get mediaCutterDurationSecondOne => '秒';

  @override
  String get mediaCutterDurationSecondFew => '秒';

  @override
  String get mediaCutterDurationSecondMany => '秒';

  @override
  String get mediaCutterDurationAnd => '和';

  @override
  String mediaCutterSeekStepButton(Object step) {
    return '调整媒体文件移动步长：$step';
  }

  @override
  String get mediaCutterSeekStepTitle => '媒体文件移动步长';

  @override
  String mediaCutterSeekStepSelected(Object step) {
    return '媒体文件移动步长已设为 $step。';
  }

  @override
  String get mediaCutterPartEffectBackwards => '倒放';

  @override
  String get mediaCutterPartEffectTalkingGuitar => '会说话的吉他';

  @override
  String get mediaCutterPartEffectMosquito => '蚊子';

  @override
  String get mediaCutterPartEffectOneOfMany => '一个声音，多位歌手';

  @override
  String get mediaCutterPartEffectOrganVocoder => '会说话的风琴';

  @override
  String get mediaCutterPartEffectWarped => '扭曲';

  @override
  String get mediaCutterPartEffectSwirling => '立体声旋涡';

  @override
  String get mediaCutterPartEffectVader => '电影感低沉声音';

  @override
  String get mediaCutterPartEffectMetallic => '金属音';

  @override
  String get mediaCutterPartEffectSongbird => '鸣禽';

  @override
  String get mediaCutterPartEffectExterminator => '灭绝者';

  @override
  String get mediaCutterPartEffectRainAndThunder => '雨声与雷声';

  @override
  String get mediaCutterPartEffectJungle => '丛林';

  @override
  String get mediaCutterPartEffectCrowd => '人群';

  @override
  String get mediaCutterPartEffectSlotMachines => '老虎机';

  @override
  String get mediaCutterPartEffectTraffic => '交通噪声';

  @override
  String get mediaCutterPartEffectSpaceship => '宇宙飞船';

  @override
  String get mediaCutterPartEffectCricket => '蟋蟀';

  @override
  String get mediaCutterPartEffectSiren => '警报器';

  @override
  String get mediaCutterPartEffectSleighBells => '雪橇铃';

  @override
  String get mediaCutterPartEffectDj => 'DJ 刮碟';

  @override
  String get mediaCutterPartEffectApplause => '掌声';

  @override
  String get mediaCutterPartEffectBadMelody => '跑调旋律';

  @override
  String get mediaCutterPartEffectBadHarmony => '不协和和声';

  @override
  String get mediaCutterPartEffectWarmVoice => '温暖声音';

  @override
  String get mediaCutterPartEffectTurtle => '乌龟';

  @override
  String get mediaCutterPartEffectHaunting => '阴森';

  @override
  String get radioPreviousPage => '上一页';

  @override
  String get noRecentRadios => '没有最近电台。';

  @override
  String get radioBrowseByCity => '按城市浏览';

  @override
  String get radioCityInputHint => '输入城市名称...';

  @override
  String get openItem => '打开';

  @override
  String get clearSearch => '清除搜索';

  @override
  String get clearText => '清除文本';

  @override
  String clearedTextAnnouncement(String value) {
    return '已删除$value。';
  }

  @override
  String get textDeletedAnnouncement => '文本已删除。';

  @override
  String get fileTypeLabel => '文件';

  @override
  String get cinemaTrailerLoading => '正在加载预告片';

  @override
  String get cinemaNoTrailer => '此电影没有可用预告片';

  @override
  String get radioScheduleHours => '小时';

  @override
  String get radioScheduleSelectHours => '选择小时';

  @override
  String get radioScheduleMinutes => '分钟';

  @override
  String get radioScheduleSelectMinutes => '选择分钟';

  @override
  String radioScheduleLabeledValue(Object label, Object value) {
    return '$label：$value';
  }

  @override
  String get radioScheduleStopCurrentFirst => '安排新录制前，请先停止当前录制。';

  @override
  String get radioScheduleStartTime => '开始时间';

  @override
  String get radioScheduleEndTime => '结束时间';

  @override
  String get radioScheduleDialogTitle => '安排录制';

  @override
  String get radioScheduleOpenRequirement =>
      '在你浏览 Sonarpad 的其他屏幕时，计划录制仍会继续工作。Sonarpad 必须保持打开；如果应用被关闭或被系统挂起，则无法保证录制会按时开始。';

  @override
  String radioScheduleStartTimeValue(Object time) {
    return '开始时间：$time';
  }

  @override
  String radioScheduleEndTimeValue(Object time) {
    return '结束时间：$time';
  }

  @override
  String get radioScheduleOptionalTitle => '可选标题';

  @override
  String get radioScheduleTitleHint => '留空则使用广播或电视名称';

  @override
  String get radioScheduleAction => '安排';

  @override
  String radioScheduledRecordingRange(Object start, Object end) {
    return '计划录制：$start - $end。';
  }

  @override
  String get radioScheduledRecordingAlreadyActive => '计划录制未开始：当前已有其他录制正在进行。';

  @override
  String get radioScheduledRecordingStarted => '计划录制已开始。';

  @override
  String radioScheduledRecordingError(Object error) {
    return '计划录制错误：$error';
  }

  @override
  String get radioScheduledRecordingSaved => '计划录制已保存。';

  @override
  String radioScheduledRecordingSaveError(Object error) {
    return '保存计划录制时出错：$error';
  }

  @override
  String get radioScheduledRecordingCancelled => '计划录制已取消。';

  @override
  String radioScheduledRecordingRangeWithTitle(
    Object start,
    Object end,
    Object title,
  ) {
    return '计划录制：$start - $end。标题：$title。';
  }

  @override
  String get radioScheduleCancelAction => '取消计划录制';

  @override
  String get radioLanguageTr => '土耳其语';

  @override
  String get radioCountryOptionTr => '土耳其';

  @override
  String get radioCommunityLanguageTurkish => '土耳其语';

  @override
  String get simplifiedChineseLanguageName => '简体中文';

  @override
  String get chinaCountryName => '中国';

  @override
  String get technicalErrorGeneric => '技术错误。请重试。';

  @override
  String get onlineVideoPreparationFailed => '无法准备视频。';

  @override
  String cinemaTrailerTitle(String title) {
    return '预告片：$title';
  }

  @override
  String mediaCutterExportPartProgress(int index, int total) {
    return '第 $index/$total 部分';
  }

  @override
  String get mediaCutterExportFinalVerification => '最终验证';

  @override
  String get mediaCutterExportMergeParts => '合并片段';

  @override
  String get mediaCutterExportFileCheck => '检查文件';

  @override
  String get mediaCutterExportPublishing => '发布';

  @override
  String get mediaCutterExportCompletion => '完成';

  @override
  String get mediaCutterAddTrack => '添加新音轨';

  @override
  String get mediaCutterChooseAudioTrack => '选择音频文件';

  @override
  String mediaCutterAddedTrackSelected(String name) {
    return '已选择音频文件：$name';
  }

  @override
  String get mediaCutterOriginalTrackVolume => '原始音轨音量';

  @override
  String get mediaCutterNewTrackVolume => '新音轨音量';

  @override
  String get mediaCutterLoopNewTrack => '循环播放新音轨';

  @override
  String get mediaCutterPreviewNewTrack => '试听';

  @override
  String get mediaCutterFinalizeTrack => '完成';

  @override
  String mediaCutterAddedTrackApplied(String name) {
    return '已添加新音轨：$name';
  }

  @override
  String get mediaCutterAddedTrackInvalidAudio => '所选文件不包含有效的音频轨道。';

  @override
  String get mediaCutterAddedTrackPreviewPreparing => '正在准备试听…';

  @override
  String get mediaCutterAddedTrackPreviewFailed => '无法创建试听。';

  @override
  String get mediaCutterMixingAddedTrack => '正在混合新音轨';

  @override
  String get podcastImportIntoMediaCutter => '导入到剪切媒体文件';

  @override
  String get preserveMedia => '保存内容';

  @override
  String get preserveMediaSaving => '正在保存内容…';

  @override
  String get preserveMediaSaved => '内容已保存到 Sonarpad 文档。';

  @override
  String get preserveMediaError => '无法保存内容。';

  @override
  String get mediaProcessingCompleted => '处理完成。';

  @override
  String get saveInSonarpadDocuments => '保存到 Sonarpad 文档';

  @override
  String get mediaCutterProcess => '处理';

  @override
  String get sonarTubeGoToChannel => '前往频道';

  @override
  String get sonarTubeViewComments => '查看评论';

  @override
  String get sonarTubeComments => '评论';

  @override
  String get sonarTubeNoComments => '暂无评论。';

  @override
  String get sonarTubeLoadMoreComments => '加载更多评论';

  @override
  String get sonarTubeTranscribeVideo => '转录视频';

  @override
  String get sonarTubeTranscript => '转录文本';

  @override
  String get sonarTubeNoTranscript => '此视频没有可用的转录文本。';

  @override
  String get sonarTubeCopyTranscript => '复制转录文本';

  @override
  String get sonarTubeTranscriptCopied => '转录文本已复制到剪贴板';

  @override
  String get sonarTubeTranscriptSavedInDocuments => '转录文本已保存到“文档”。';

  @override
  String get copyToClipboard => '复制到剪贴板';

  @override
  String get textCopiedToClipboard => '文本已复制到剪贴板';

  @override
  String get protectDocumentWithPassword => '使用密码保护';

  @override
  String get removeDocumentPasswordProtection => '移除密码保护';

  @override
  String get documentPassword => '密码';

  @override
  String get confirmDocumentPassword => '确认密码';

  @override
  String get chooseDocumentPassword => '请输入并确认密码。打开或共享此文档前将要求输入该密码。';

  @override
  String get enterCurrentDocumentPassword => '请输入当前密码以移除保护。';

  @override
  String get documentPasswordRequired => '请输入密码。';

  @override
  String get documentPasswordsDoNotMatch => '两次输入的密码不一致。';

  @override
  String get incorrectDocumentPassword => '密码不正确。';

  @override
  String get documentPasswordProtectionEnabled => '已启用密码保护。';

  @override
  String get documentPasswordProtectionRemoved => '已移除密码保护。';

  @override
  String get documentPasswordRequiredTitle => '需要密码';

  @override
  String get enterDocumentPasswordToShare => '此文档受密码保护。请输入密码以继续共享。';

  @override
  String get enterDocumentPasswordToOpen => '此文档受密码保护。请输入密码以打开文档。';

  @override
  String get documentPasswordProtectedStatus => '受密码保护';

  @override
  String get rename => '重命名';

  @override
  String get renameRecording => '重命名录制内容';

  @override
  String get newRecordingName => '录制内容的新名称';

  @override
  String get recordingCannotRenameWhileInProgress => '正在进行的录制无法重命名。';

  @override
  String get recordingNameAlreadyExists => '已存在同名录制内容。';

  @override
  String get renameDocument => '重命名文档';

  @override
  String get newDocumentName => '新文档名称';

  @override
  String get documentNameAlreadyExists => '已存在同名文档。';

  @override
  String get recordingExitPrompt => '正在录制。要停止录制还是继续录制？';

  @override
  String get continueRecording => '继续录制';

  @override
  String get settingsShowOnlyMultilingualEdgeVoices => '仅显示多语言语音';

  @override
  String get weatherAirQuality => '空气质量';

  @override
  String get weatherAirQualityGood => '良好';

  @override
  String get weatherAirQualityFair => '尚可';

  @override
  String get weatherAirQualityModerate => '中等';

  @override
  String get weatherAirQualityPoor => '较差';

  @override
  String get weatherAirQualityVeryPoor => '很差';

  @override
  String get weatherAirQualityExtremelyPoor => '极差';

  @override
  String get sonarpadAudiodescriptionsTitle => 'Sonarpad 音频描述';

  @override
  String get sonarpadAudiodescriptionsAll => '所有 Sonarpad 音频描述';

  @override
  String get sonarpadAudiodescriptionsSearchHint => '搜索电影、剧集或单集';

  @override
  String get sortBy => '排序方式';

  @override
  String get sortAlphabetical => '按字母顺序';

  @override
  String get sortChronological => '按时间顺序';

  @override
  String get contentUnavailable => '内容不可用。';

  @override
  String get downloadUnavailable => '下载不可用。';

  @override
  String get sonarTubeChannelPlaylists => '播放列表';

  @override
  String get sonarTubeChannelShorts => 'Shorts';

  @override
  String sonarTubeVideoCount(int count) {
    return '$count 个视频';
  }

  @override
  String get sonarTubeViewDescription => '查看说明';

  @override
  String get sonarTubeDescription => '说明';

  @override
  String get sonarTubeNoDescription => '此视频没有可用的说明。';

  @override
  String get pyannoteTestTitle => '移动版 pyannote 测试';

  @override
  String get pyannoteTestInstructions =>
      '此测试使用与 Windows 相同的 pyannote ONNX 模型。首次比较请使用前 2 分钟的快速测试。';

  @override
  String get pyannoteQuickTest => 'pyannote 快速测试：前 2 分钟';

  @override
  String get pyannoteFullTest => 'pyannote 完整测试：整个文件';

  @override
  String get pyannoteShareArtifacts => '共享标准 WAV 和移动端 JSON 结果';

  @override
  String get pyannoteInitialStatus => '请选择音频或视频文件。首次比较请使用快速测试。';

  @override
  String get pyannotePreparingQuick => '正在准备前 2 分钟的快速测试...';

  @override
  String get pyannotePreparingFull => '正在准备完整测试...';

  @override
  String get pyannoteCompletedStatus =>
      '移动端测试已完成。请共享 WAV 和 JSON，并在 Windows 测试中使用同一个 WAV。';

  @override
  String get pyannoteFilesUnavailable => '上一次测试的文件已不可用。';

  @override
  String get pyannoteFailure => 'pyannote 测试失败。';

  @override
  String get pyannoteShareText =>
      'Sonarpad：移动版 pyannote 一致性测试。Windows 测试也请使用随附的标准 WAV。';

  @override
  String get pyannoteShareSubject => 'Sonarpad pyannote 测试';

  @override
  String get pyannoteBenchmark10Min => 'pyannote 基准测试：前 10 分钟';

  @override
  String get pyannoteBenchmarkPreparing => '正在对前 10 分钟运行 pyannote 基准测试...';

  @override
  String get pyannoteBenchmarkCompleted => '基准测试已完成。详细结果已记录到 Sonarpad 日志中。';

  @override
  String get pyannoteCandidateValidation5x10m => '在五个 10 分钟片段上验证步长 2 + 0.35 填充';

  @override
  String get pyannoteCandidateValidationPreparing =>
      '正在对影片的五个片段运行 pyannote 验证...';

  @override
  String get pyannoteCandidateValidationPassed =>
      '验证完成：步长 2 + 0.35 填充通过安全标准。详情请查看 Sonarpad 日志。';

  @override
  String get pyannoteCandidateValidationFailed =>
      '验证完成：步长 2 + 0.35 填充未通过全部安全标准。详情请查看 Sonarpad 日志。';

  @override
  String get pyannoteXnnpackBenchmark10Min => 'CPU 与 XNNPACK 基准测试：前 10 分钟';

  @override
  String get pyannoteXnnpackBenchmarkPreparing =>
      '正在比较前 10 分钟的 CPU 与 XNNPACK...';

  @override
  String get pyannoteXnnpackBenchmarkCompleted =>
      'CPU 与 XNNPACK 基准测试完成。请查看日志中的一致性和速度结果。';

  @override
  String get audioDescriptionCreateAiTitle => '使用 AI 创建音频描述';

  @override
  String get audioDescriptionChooseVideo => '选择视频';

  @override
  String get audioDescriptionAiService => 'AI 服务';

  @override
  String get audioDescriptionUseGeminiKey => '使用 Gemini API 密钥';

  @override
  String get audioDescriptionUseSonarpadAi => '使用 Sonarpad AI 服务';

  @override
  String get audioDescriptionGeminiApiKey => 'Gemini API 密钥';

  @override
  String get audioDescriptionGeminiModel => 'Gemini 模型';

  @override
  String get audioDescriptionRefreshModels => '刷新模型列表';

  @override
  String get audioDescriptionRefreshingModels => '正在刷新模型...';

  @override
  String get audioDescriptionSonarpadCode => 'Sonarpad AI 个人代码';

  @override
  String get audioDescriptionActivateSonarpad => '激活 / 验证 Sonarpad AI';

  @override
  String get audioDescriptionActivatingSonarpad => '正在激活 Sonarpad AI...';

  @override
  String get audioDescriptionServerManagedModel => '由 Sonarpad AI 服务管理';

  @override
  String get audioDescriptionLanguage => '音频描述语言';

  @override
  String get audioDescriptionCustomInstructions =>
      '给 Gemini 的指示（可选）。例如，重点描述服装，或使用更简单的语言。';

  @override
  String get audioDescriptionDetailLevel => '详细程度';

  @override
  String get audioDescriptionDetailConcise => '简短';

  @override
  String get audioDescriptionDetailNormal => '普通';

  @override
  String get audioDescriptionDetailDetailed => '详细';

  @override
  String get audioDescriptionDetailIntensive => '密集';

  @override
  String get audioDescriptionExtendedPauses => '当描述无法放入静音间隙时启用延长暂停';

  @override
  String get audioDescriptionRecognizeCharacters => '尝试识别角色并使用其姓名';

  @override
  String get audioDescriptionMp3Bitrate => 'MP3 比特率';

  @override
  String get audioDescriptionSourceVolume => '影片音量';

  @override
  String get audioDescriptionSourceVolumeHint =>
      '调整影片的基础音量。播放音频描述时，影片音量仍会自动进一步降低。';

  @override
  String get audioDescriptionAudioNormal => '正常';

  @override
  String get audioDescriptionMixPreview => '试听影片与旁白';

  @override
  String get audioDescriptionMixPreviewPreparing => '正在准备音频试听';

  @override
  String get audioDescriptionMixPreviewStop => '停止音频试听';

  @override
  String get audioDescriptionMixPreviewPhrase => '这是自动降低原声音量的音频描述试听。';

  @override
  String get audioDescriptionMixPreviewHint =>
      '调整音量后，会自动播放一段影片试听，配合所选语音，并在旁白期间自动降低影片音量。';

  @override
  String get audioDescriptionSaveProject => '同时保存项目以便以后编辑';

  @override
  String get audioDescriptionCreate => '创建音频描述';

  @override
  String get audioDescriptionVoiceTesting => '正在测试语音...';

  @override
  String get audioDescriptionApiKeyRequired => '请输入 Gemini API 密钥。';

  @override
  String get audioDescriptionModelsUpdated => 'Gemini 模型列表已更新。';

  @override
  String get audioDescriptionModelsError => '无法刷新 Gemini 模型列表。';

  @override
  String get audioDescriptionSonarpadCodeRequired => '请输入你的 Sonarpad AI 个人代码。';

  @override
  String get audioDescriptionSonarpadActivated => 'Sonarpad AI 已在此设备上激活。';

  @override
  String get audioDescriptionSonarpadActivationError => '无法激活或验证 Sonarpad AI。';

  @override
  String get audioDescriptionSonarpadDeviceLimitReached =>
      '已达到此 Sonarpad AI 代码可关联的最大设备数量。请移除一个已关联的设备，或联系支持人员。';

  @override
  String get audioDescriptionSonarpadBalance => 'Sonarpad AI 余额';

  @override
  String get audioDescriptionSonarpadBalanceUnavailable => '余额不可用。';

  @override
  String get audioDescriptionSonarpadInsufficientCredit =>
      '余额不足。请为你的 API 密钥充值，以继续为内容生成音频描述。';

  @override
  String get audioDescriptionEdgeVoiceReady => '所选 Edge 语音可用。';

  @override
  String get audioDescriptionChooseVideoFirst => '请先选择视频文件。';

  @override
  String get audioDescriptionStagePreparing => '正在准备视频...';

  @override
  String get audioDescriptionStageDialogue => '正在使用 pyannote 检测对话...';

  @override
  String get audioDescriptionStageVideo => '正在准备视频片段...';

  @override
  String get audioDescriptionStageGemini => '正在使用 AI 生成音频描述...';

  @override
  String get audioDescriptionStageTts => '正在创建语音...';

  @override
  String get audioDescriptionStageMixing => '正在创建带音频描述的 MP3...';

  @override
  String get audioDescriptionCompleted => '音频描述已完成。';

  @override
  String get audioDescriptionCancelled => '已取消创建音频描述。';

  @override
  String get audioDescriptionCancelling => '正在取消...';

  @override
  String get audioDescriptionGenerationFailed => '创建音频描述失败。';

  @override
  String get audioDescriptionGetGeminiKey => '获取 Gemini API 密钥';

  @override
  String get audioDescriptionKeepCharacterCatalog => '保存并更新角色目录：适合连续剧';

  @override
  String get audioDescriptionCharacterCatalogChoose => '选择已保存的角色目录';

  @override
  String get audioDescriptionCharacterCatalogNew => '新建目录';

  @override
  String get audioDescriptionCharacterCatalogNameTitle => '角色目录';

  @override
  String get audioDescriptionCharacterCatalogNamePrompt => '要如何命名角色目录？';

  @override
  String get audioDescriptionCharacterCatalogNameError => '请输入角色目录名称。';

  @override
  String get audioDescriptionCharacterCatalogSaved => '角色目录已更新。';

  @override
  String get audioDescriptionCharacterCatalogSaveWarning =>
      '音频描述已创建，但无法保存角色目录：';

  @override
  String get audioDescriptionRecognizeScreenText => '识别重要的屏幕文字并纳入音频描述';

  @override
  String get audioDescriptionHighDemandTitle => 'AI 服务繁忙';

  @override
  String get audioDescriptionHighDemandMessage => '多次尝试后 AI 服务仍不可用。是否继续等待并重试？';

  @override
  String get audioDescriptionContinueWaiting => '继续等待';

  @override
  String get audioDescriptionStopGeneration => '停止';

  @override
  String get audioDescriptionQuotaTitle => 'Gemini 配额已用尽';

  @override
  String get audioDescriptionQuotaMessage =>
      '当前 Gemini 模型的配额已用尽。你可以选择其他模型、继续等待或停止。';

  @override
  String get audioDescriptionSwitchModel => '选择其他模型';

  @override
  String get audioDescriptionOverlapTitle => '最终备用方案';

  @override
  String get audioDescriptionOverlapMessage =>
      '生成的描述都无法安全放入无对白区间。是否使用最终备用方案，允许旁白可能覆盖对白？此功能绝不会自动启用。';

  @override
  String get audioDescriptionAllowOverlap => '使用最终备用方案';

  @override
  String get audioDescriptionResumeTitle => '发现之前的音频描述任务';

  @override
  String get audioDescriptionResumeMessage =>
      'Sonarpad 找到兼容的检查点。要从上次完成的片段继续，还是从头开始？';

  @override
  String get audioDescriptionResume => '继续';

  @override
  String get audioDescriptionRestart => '重新开始';

  @override
  String get audioDescriptionStageBriefRetry => '正在使用简短描述重新分析...';

  @override
  String get audioDescriptionBriefRetryTitle => '使用简短描述重试';

  @override
  String get audioDescriptionBriefRetryMessage =>
      '生成的描述都无法安全放入无对白片段。在允许旁白覆盖对白之前，是否使用非常简短的描述重新分析一次？';

  @override
  String get audioDescriptionRetryBrief => '以简短模式重试';

  @override
  String audioDescriptionProjectEditorDescriptionOption(
    String index,
    String time,
    String text,
  ) {
    return '$index. $time s. $text';
  }

  @override
  String audioDescriptionLanguageCountry(String language, String country) {
    return '$language ($country)';
  }

  @override
  String get audioDescriptionCancelConfirmation => '确定要取消创建音频描述吗？';

  @override
  String get audioDescriptionEditProject => '编辑现有项目';

  @override
  String get audioDescriptionFindProject => '搜索 Sonarpad 文档';

  @override
  String get audioDescriptionBrowseProject => '浏览…';

  @override
  String get audioDescriptionNoSavedProjects => '在 Sonarpad 文档中未找到项目。';

  @override
  String get audioDescriptionContinueAi => '继续 AI 音频描述';

  @override
  String get audioDescriptionNoCheckpoint => '未找到此视频未完成的音频描述。请选择之前使用的原始视频。';

  @override
  String get sonarTubeSaveFormatPrompt => '选择保存格式';

  @override
  String get sonarTubeSaveAsMp4 => '保存为 MP4';

  @override
  String get sonarTubeSaveAsMp3 => '保存为 MP3';

  @override
  String get developerReportText => '问题描述';

  @override
  String get audioDescriptionCreateVideoOutput => '将音频描述保存到视频中';

  @override
  String get audioDescriptionLoadCharacterCatalog => '加载角色目录';

  @override
  String get audioDescriptionImportCharacterCatalog => '从文件导入目录';

  @override
  String get audioDescriptionCharacterCatalogLoaded => '角色目录已加载。';

  @override
  String get audioDescriptionCreateWithAi => '使用 AI 创建音频描述';

  @override
  String get settingsHomeCustomization => '自定义主屏幕';

  @override
  String get settingsHomeCustomizationHint => '选择要显示的项目；关闭分类后还可调整顺序。';

  @override
  String get homeCategories => '分类';

  @override
  String get homeCategoriesHint => '将主屏幕项目按分类分组。';

  @override
  String get homeVisibleItems => '可见项目';

  @override
  String get homeReorderItems => '重新排序项目';

  @override
  String get homeResetDefaults => '恢复默认设置';

  @override
  String get homeResetDefaultsConfirmTitle => '恢复主屏幕？';

  @override
  String get homeResetDefaultsConfirmMessage => '所有可用功能将重新显示，分类将启用，自定义排序将被清除。';

  @override
  String get homeResetDefaultsDone => '主屏幕已恢复为默认设置。';

  @override
  String get homeReorderTitle => '重新排序主屏幕';

  @override
  String get homeMoveItem => '移动项目';

  @override
  String get homeDigitalLibrary => '数字图书馆';

  @override
  String get homeTv => '电视';

  @override
  String get homeRaiPlay => 'RaiPlay';

  @override
  String get homeLa7Play => 'LA7 Play';

  @override
  String get homeRaiPlaySound => 'RaiPlay Sound';

  @override
  String get homeOpeningHours => '营业时间';

  @override
  String get homeDirectory => '搜索地点和商家';

  @override
  String get treccaniTitle => '特雷卡尼百科全书';

  @override
  String get treccaniSearchLabel => '搜索特雷卡尼百科全书';

  @override
  String get treccaniNoResults => '未找到特雷卡尼词条';

  @override
  String get treccaniWholeEntry => '完整词条';

  @override
  String get joinMediaTitle => '合并媒体文件';

  @override
  String get joinMediaDescription => '添加两个或更多音频或视频文件，选择顺序和输出格式，然后合并为一个文件。';

  @override
  String get joinMediaAddFiles => '添加媒体文件';

  @override
  String get joinMediaLoadingFiles => '正在检查所选文件…';

  @override
  String get joinMediaFilesTitle => '要合并的文件';

  @override
  String get joinMediaNoFiles => '尚未添加文件。';

  @override
  String get joinMediaVideoLabel => '视频';

  @override
  String get joinMediaAudioLabel => '音频';

  @override
  String get joinMediaActionsHint => '可用操作：上移、下移、移除。';

  @override
  String get joinMediaRemove => '移除';

  @override
  String get joinMediaOutputMp4 => '输出格式：MP4。纯音频项目使用黑色视频画面；无音频的视频会加入静音轨道。';

  @override
  String get joinMediaOutputMp3 => '输出格式：MP3。';

  @override
  String get joinMediaJoin => '合并';

  @override
  String get joinMediaFileSkipped => '某个文件因无法访问或不含可用音频/视频而被跳过。';

  @override
  String get joinMediaFilesAdded => '已添加媒体文件。';

  @override
  String get joinMediaRemoved => '已移除项目。';

  @override
  String get joinMediaNeedTwoFiles => '至少添加两个文件才能合并。';

  @override
  String get joinMediaProcessing => '正在合并媒体';

  @override
  String get joinMediaCancelled => '已取消合并。';

  @override
  String get joinMediaFailed => '无法合并媒体文件。';

  @override
  String get joinMediaPreparing => '准备中';

  @override
  String get joinMediaNormalizing => '正在准备文件';

  @override
  String get joinMediaMerging => '正在合并文件';

  @override
  String get joinMediaVerifying => '最终验证';

  @override
  String get joinMediaCompleting => '正在完成';

  @override
  String get joinMediaCompleted => '合并完成。请选择文件保存位置。';

  @override
  String get joinMediaFormat => '合并格式';

  @override
  String get joinMediaChooseFormat => '选择合并格式';

  @override
  String get joinMediaAudioFormatHint =>
      '仅包含音频文件时可选择 MP3、M4A、WAV、FLAC、OGG、OPUS、AAC、WMA 或 AIFF。默认：MP3。';

  @override
  String get joinMediaVideoFormatHint =>
      '包含视频或音视频混合文件时可选择 MP4、MKV、MOV、AVI、WMV、MPEG/MPG、FLV、3GP 或 TS。默认：MP4。';

  @override
  String get joinMediaCancelConfirmTitle => '取消合并？';

  @override
  String get joinMediaCancelConfirmMessage => '确定要取消吗？正在运行的 FFmpeg 进程将被停止。';

  @override
  String get joinMediaKeepWorking => '继续';

  @override
  String get joinMediaConfirmCancel => '取消合并';

  @override
  String get joinMediaCancelling => '正在取消…';

  @override
  String get selectDocuments => '选择文档';

  @override
  String get deleteSelectedDocumentsConfirmation => '永久删除所选文档吗？';

  @override
  String documentsRemovedCount(int count) {
    return '已删除文档：$count';
  }

  @override
  String get streamReconnecting => '正在尝试重新连接…';

  @override
  String get streamPlaybackRetryMessage => '频道未能启动。请选择“重试”以刷新流媒体链接。';

  @override
  String get settingsMediaSpeedControl => '启用媒体文件播放速度控制';

  @override
  String get settingsMediaSpeedControlHint =>
      '显示 Sonartube、播客和其他录制内容的速度控制。不适用于直播。';

  @override
  String get settingsPreferRaiAudioDescription => '有音频描述时优先使用';

  @override
  String get settingsPreferRaiAudioDescriptionHint =>
      '在 Rai 频道中，如果有音频描述音轨则自动使用。关闭此选项可优先使用普通意大利语音轨。';

  @override
  String get mediaPlaybackSpeed => '播放速度';

  @override
  String get mediaPlaybackSpeedNormal => '正常';

  @override
  String get mediaPlaybackSpeedUnavailable => '此内容不支持该速度。已恢复之前的播放速度。';

  @override
  String get mediaPlaybackSpeedRecoveryFailed => '无法恢复播放速度。请重新打开内容后重试。';

  @override
  String mediaPlaybackSpeedChanged(String speed) {
    return '播放速度：$speed';
  }

  @override
  String get routeServiceInvalidAddress => '地址无效';

  @override
  String routeServiceGeocodingNetworkError(int statusCode) {
    return '地理编码网络错误：HTTP $statusCode';
  }

  @override
  String routeServiceNetworkError(int statusCode) {
    return '路线网络错误：HTTP $statusCode';
  }

  @override
  String get routeServiceServerError => '服务器错误';

  @override
  String get routeServiceCalculationError => '服务器路线计算错误';

  @override
  String get routeServiceUnauthorized => '客户端未授权。请更新 Sonarpad 或检查应用配置。';

  @override
  String get routeServiceStartNotFound => '未找到起始地址';

  @override
  String get routeServiceDestinationNotFound => '未找到目的地地址';

  @override
  String get radioLanguageRo => '罗马尼亚语';

  @override
  String get radioCountryOptionRo => '罗马尼亚';

  @override
  String get sonarTubeServiceError => 'Errore SonarTube';

  @override
  String get sonarTubeServiceInvalidResponse =>
      'Risposta SonarTube non valida.';

  @override
  String get sonarTubeServiceInnerTubeError => 'Errore API InnerTube.';

  @override
  String get sonarTubeServiceInvalidInnerTubeResponse =>
      'Risposta InnerTube non valida.';

  @override
  String get sonarTubeServiceNoStream =>
      'Nessun flusso riproducibile disponibile.';

  @override
  String get sonarTubeServiceOnlyVideo =>
      'È possibile risolvere soltanto un video.';

  @override
  String get sonarTubeServiceNotCollection =>
      'Un video non è una raccolta SonarTube.';

  @override
  String get listTimestampToday => '今天';

  @override
  String get listTimestampYesterday => '昨天';

  @override
  String get listTimestampDayBeforeYesterday => '前天';

  @override
  String get listTimestampTomorrow => '明天';

  @override
  String get listTimestampDayAfterTomorrow => '后天';

  @override
  String get articleTitleNotFound => '未找到标题';

  @override
  String get articleUnknownTitle => '未知标题';

  @override
  String get articleAuthorPrefix => '作者：';

  @override
  String get audioDescriptionProjectEditorTitle => '编辑音频描述项目';

  @override
  String get audioDescriptionProjectOpen => '打开音频描述项目';

  @override
  String get audioDescriptionProjectLabel => 'Project';

  @override
  String get audioDescriptionProjectChooseSource => '选择原始视频';

  @override
  String get audioDescriptionProjectSource => 'Original video';

  @override
  String get audioDescriptionProjectDescription => '描述';

  @override
  String get audioDescriptionProjectDescriptionText => '描述文本';

  @override
  String get audioDescriptionProjectPreviewDescription => '播放描述';

  @override
  String get audioDescriptionProjectApplyText => '应用修改';

  @override
  String get audioDescriptionProjectDeleteDescription => '删除描述';

  @override
  String get audioDescriptionProjectDeleteConfirmation =>
      'Delete the selected description from the project?';

  @override
  String get audioDescriptionProjectCannotDeleteLast =>
      'The only description in the project cannot be deleted.';

  @override
  String get audioDescriptionProjectApplyVoice => '将语音应用到项目';

  @override
  String get audioDescriptionProjectReadingEngine => 'Reading engine';

  @override
  String get audioDescriptionProjectEdgeVoice => 'Microsoft Edge voice';

  @override
  String get audioDescriptionProjectSystemVoice =>
      'System / VoiceOver / Android voice';

  @override
  String get audioDescriptionProjectVoiceLanguage => 'Voice language';

  @override
  String get audioDescriptionProjectVoice => 'Voice';

  @override
  String get audioDescriptionProjectReexportMp3 => '重新导出 MP3';

  @override
  String get audioDescriptionProjectExportSrt => '导出为 SRT';

  @override
  String get audioDescriptionProjectExportVtt => '导出为 VTT';

  @override
  String get audioDescriptionProjectNormalWithDucking => 'normal with ducking';

  @override
  String get audioDescriptionProjectExtendedPause => 'extended pause';

  @override
  String get audioDescriptionProjectReady => 'Project ready.';

  @override
  String get audioDescriptionProjectDescriptionApplied =>
      'Description checked and saved in the project.';

  @override
  String get audioDescriptionProjectDescriptionDeleted =>
      'Description deleted and project saved.';

  @override
  String get audioDescriptionProjectVoiceChanged =>
      'Voice changed and all descriptions were checked.';

  @override
  String audioDescriptionProjectDescriptionTooLong(
    String actual,
    String available,
  ) {
    return 'The synthesized description lasts $actual seconds, but only $available seconds are available. The previous text was not changed.';
  }

  @override
  String get audioDescriptionProjectSourceMissing =>
      'The original video is not available. Choose it before re-exporting the MP3.';

  @override
  String get audioDescriptionProjectInvalid =>
      'The selected file is not a valid Sonarpad audio description project.';

  @override
  String get audioDescriptionProjectUnsavedText =>
      'Apply the current text before re-exporting the MP3.';

  @override
  String get audioDescriptionProjectWorking => '正在处理项目…';

  @override
  String get audioDescriptionProjectExported => '项目已导出。';

  @override
  String get audioDescriptionProjectSelectFirst => 'Open a project first.';

  @override
  String get audioDescriptionProjectSelectDescription =>
      'Select a description.';

  @override
  String audioDescriptionProjectDescriptionDetails(
    String source,
    String start,
    String end,
    String duration,
    String mode,
  ) {
    return 'Scene $source s; MP3 $start-$end s; voice $duration s; $mode';
  }

  @override
  String get audioDescriptionProjectShare => '共享';

  @override
  String get audioDescriptionProjectSaveDocuments => '保存到 Sonarpad 文档';

  @override
  String get audioDescriptionProjectSavedDocuments =>
      'Files saved in Sonarpad Documents.';

  @override
  String get audioDescriptionProjectCancel => 'Cancel';

  @override
  String get audioDescriptionProjectChooseFromFiles => '从文件选择视频';

  @override
  String get audioDescriptionProjectImportFromPhotos => '从照片导入视频';

  @override
  String get newsCategoryWorld => 'World';

  @override
  String get newsCategoryBusiness => 'Business';

  @override
  String get newsCategoryTechnology => 'Technology';

  @override
  String get newsCategoryEntertainment => 'Entertainment';

  @override
  String get newsCategorySports => 'Sports';

  @override
  String get newsCategoryHealth => 'Health';

  @override
  String get newsArticleSubscribersOnly => '此文章仅供订阅用户阅读。';

  @override
  String wikipediaSearchHttpError(int statusCode) {
    return '维基百科错误：$statusCode';
  }

  @override
  String wikipediaImportHttpError(int statusCode) {
    return '维基百科导入错误：$statusCode';
  }

  @override
  String gutenbergSearchHttpError(int statusCode) {
    return 'Errore Gutenberg $statusCode';
  }

  @override
  String gutenbergDownloadHttpError(int statusCode) {
    return 'Errore download $statusCode';
  }

  @override
  String gutenbergEpubDownloadHttpError(int statusCode) {
    return 'Errore download EPUB $statusCode';
  }

  @override
  String get gutenbergInvalidBookId => 'ID Gutenberg non valido.';

  @override
  String get gutenbergDownloadTimeout =>
      'Download Gutenberg troppo lento. Riprova tra poco o scegli un altro formato.';

  @override
  String get gutenbergUnreadableArchive =>
      'Archivio ZIP Gutenberg senza file di testo leggibile.';

  @override
  String get gutenbergUntitledBook => 'Senza titolo';

  @override
  String get gutenbergUnknownAuthor => 'Autore sconosciuto';

  @override
  String get podcastCategoryAll => '所有类别';

  @override
  String get podcastCategoryArts => '艺术';

  @override
  String get podcastCategoryBusiness => '商务';

  @override
  String get podcastCategoryComedy => '喜剧';

  @override
  String get podcastCategoryEducation => '教育';

  @override
  String get podcastCategoryFiction => '小说';

  @override
  String get podcastCategoryGovernment => '政府';

  @override
  String get podcastCategoryHealthAndFitness => '健康与健身';

  @override
  String get podcastCategoryHistory => '历史';

  @override
  String get podcastCategoryKidsAndFamily => '儿童与家庭';

  @override
  String get podcastCategoryLeisure => '休闲';

  @override
  String get podcastCategoryMusic => '音乐';

  @override
  String get podcastCategoryNews => '新闻';

  @override
  String get podcastCategoryReligionAndSpirituality => '宗教与灵性';

  @override
  String get podcastCategoryScience => '科学';

  @override
  String get podcastCategorySocietyAndCulture => '社会与文化';

  @override
  String get podcastCategorySports => '体育';

  @override
  String get podcastCategoryTechnology => '科技';

  @override
  String get podcastCategoryTrueCrime => '真实犯罪';

  @override
  String get podcastCategoryTvAndFilm => '电视与电影';

  @override
  String get podcastCategoryBooks => '书籍';

  @override
  String get podcastCategoryDesign => '设计';

  @override
  String get podcastCategoryFashionAndBeauty => '时尚与美容';

  @override
  String get podcastCategoryFood => '美食';

  @override
  String get podcastCategoryPerformingArts => '表演艺术';

  @override
  String get podcastCategoryVisualArts => '视觉艺术';

  @override
  String get podcastCategoryCareers => '职业发展';

  @override
  String get podcastCategoryEntrepreneurship => '创业';

  @override
  String get podcastCategoryInvesting => '投资';

  @override
  String get podcastCategoryManagement => '管理';

  @override
  String get podcastCategoryMarketing => '营销';

  @override
  String get podcastCategoryNonProfit => '非营利组织';

  @override
  String get podcastCategoryComedyInterviews => '喜剧访谈';

  @override
  String get podcastCategoryImprov => '即兴喜剧';

  @override
  String get podcastCategoryStandUp => '单口喜剧';

  @override
  String get podcastCategoryCourses => '课程';

  @override
  String get podcastCategoryHowTo => '实用指南';

  @override
  String get podcastCategoryLanguageLearning => '语言学习';

  @override
  String get podcastCategorySelfImprovement => '自我提升';

  @override
  String get podcastCategoryComedyFiction => '喜剧小说';

  @override
  String get podcastCategoryDrama => '剧情';

  @override
  String get podcastCategoryScienceFiction => '科幻小说';

  @override
  String get podcastCategoryAlternativeHealth => '另类健康';

  @override
  String get podcastCategoryFitness => '健身';

  @override
  String get podcastCategoryMedicine => '医学';

  @override
  String get podcastCategoryMentalHealth => '心理健康';

  @override
  String get podcastCategoryNutrition => '营养';

  @override
  String get podcastCategorySexuality => '性';

  @override
  String get podcastCategoryEducationForKids => '儿童教育';

  @override
  String get podcastCategoryParenting => '育儿';

  @override
  String get podcastCategoryPetsAndAnimals => '宠物与动物';

  @override
  String get podcastCategoryStoriesForKids => '儿童故事';

  @override
  String get podcastCategoryAnimationAndManga => '动画与漫画';

  @override
  String get podcastCategoryAutomotive => '汽车';

  @override
  String get podcastCategoryAviation => '航空';

  @override
  String get podcastCategoryCrafts => '手工艺';

  @override
  String get podcastCategoryGames => '游戏';

  @override
  String get podcastCategoryHobbies => '爱好';

  @override
  String get podcastCategoryHomeAndGarden => '家居与园艺';

  @override
  String get podcastCategoryVideoGames => '电子游戏';

  @override
  String get podcastCategoryMusicCommentary => '音乐评论';

  @override
  String get podcastCategoryMusicHistory => '音乐史';

  @override
  String get podcastCategoryMusicInterviews => '音乐访谈';

  @override
  String get podcastCategoryBusinessNews => '商业新闻';

  @override
  String get podcastCategoryDailyNews => '每日新闻';

  @override
  String get podcastCategoryEntertainmentNews => '娱乐新闻';

  @override
  String get podcastCategoryNewsCommentary => '新闻评论';

  @override
  String get podcastCategoryPolitics => '政治';

  @override
  String get podcastCategorySportsNews => '体育新闻';

  @override
  String get podcastCategoryTechNews => '科技新闻';

  @override
  String get podcastCategoryBuddhism => '佛教';

  @override
  String get podcastCategoryChristianity => '基督教';

  @override
  String get podcastCategoryHinduism => '印度教';

  @override
  String get podcastCategoryIslam => '伊斯兰教';

  @override
  String get podcastCategoryJudaism => '犹太教';

  @override
  String get podcastCategoryReligion => '宗教';

  @override
  String get podcastCategorySpirituality => '灵性';

  @override
  String get podcastCategoryAstronomy => '天文学';

  @override
  String get podcastCategoryChemistry => '化学';

  @override
  String get podcastCategoryEarthSciences => '地球科学';

  @override
  String get podcastCategoryLifeSciences => '生命科学';

  @override
  String get podcastCategoryMathematics => '数学';

  @override
  String get podcastCategoryNaturalSciences => '自然科学';

  @override
  String get podcastCategoryNature => '自然';

  @override
  String get podcastCategoryPhysics => '物理学';

  @override
  String get podcastCategorySocialSciences => '社会科学';

  @override
  String get podcastCategoryDocumentary => '纪录片';

  @override
  String get podcastCategoryPersonalJournals => '个人日记';

  @override
  String get podcastCategoryPhilosophy => '哲学';

  @override
  String get podcastCategoryPlacesAndTravel => '地点与旅行';

  @override
  String get podcastCategoryRelationships => '人际关系';

  @override
  String get podcastCategoryBaseball => '棒球';

  @override
  String get podcastCategoryBasketball => '篮球';

  @override
  String get podcastCategoryCricket => '板球';

  @override
  String get podcastCategoryFantasySports => '梦幻体育';

  @override
  String get podcastCategoryFootball => '美式橄榄球';

  @override
  String get podcastCategoryGolf => '高尔夫';

  @override
  String get podcastCategoryHockey => '冰球';

  @override
  String get podcastCategoryRugby => '橄榄球';

  @override
  String get podcastCategoryRunning => '跑步';

  @override
  String get podcastCategorySoccer => '足球';

  @override
  String get podcastCategorySwimming => '游泳';

  @override
  String get podcastCategoryTennis => '网球';

  @override
  String get podcastCategoryVolleyball => '排球';

  @override
  String get podcastCategoryWilderness => '户外';

  @override
  String get podcastCategoryWrestling => '摔跤';

  @override
  String get podcastCategoryAfterShows => '剧后讨论';

  @override
  String get podcastCategoryFilmHistory => '电影史';

  @override
  String get podcastCategoryFilmInterviews => '电影访谈';

  @override
  String get podcastCategoryFilmReviews => '电影评论';

  @override
  String get podcastCategoryTvReviews => '电视评论';

  @override
  String get weatherConditionClearSky => '晴朗';

  @override
  String get weatherConditionMainlyClear => '大部晴朗';

  @override
  String get weatherConditionPartlyCloudy => '局部多云';

  @override
  String get weatherConditionOvercast => '阴天';

  @override
  String get weatherConditionFog => '雾';

  @override
  String get weatherConditionRimeFog => '冻雾';

  @override
  String get weatherConditionLightDrizzle => '小毛毛雨';

  @override
  String get weatherConditionModerateDrizzle => '中等毛毛雨';

  @override
  String get weatherConditionDenseDrizzle => '强毛毛雨';

  @override
  String get weatherConditionLightFreezingDrizzle => '轻微冻毛毛雨';

  @override
  String get weatherConditionDenseFreezingDrizzle => '强冻毛毛雨';

  @override
  String get weatherConditionLightRain => '小雨';

  @override
  String get weatherConditionModerateRain => '中雨';

  @override
  String get weatherConditionHeavyRain => '大雨';

  @override
  String get weatherConditionLightFreezingRain => '轻微冻雨';

  @override
  String get weatherConditionHeavyFreezingRain => '强冻雨';

  @override
  String get weatherConditionLightSnowfall => '小雪';

  @override
  String get weatherConditionModerateSnowfall => '中雪';

  @override
  String get weatherConditionHeavySnowfall => '大雪';

  @override
  String get weatherConditionSnowGrains => '米雪';

  @override
  String get weatherConditionLightRainShowers => '小阵雨';

  @override
  String get weatherConditionModerateRainShowers => '中等阵雨';

  @override
  String get weatherConditionViolentRainShowers => '强阵雨';

  @override
  String get weatherConditionLightSnowShowers => '小阵雪';

  @override
  String get weatherConditionHeavySnowShowers => '强阵雪';

  @override
  String get weatherConditionThunderstorm => '雷暴';

  @override
  String get weatherConditionThunderstormLightHail => '伴有小冰雹的雷暴';

  @override
  String get weatherConditionThunderstormHeavyHail => '伴有强冰雹的雷暴';

  @override
  String get documentsImportFromFiles => '从文件导入';

  @override
  String get sonarTubeOpenUrl => '打开网址';

  @override
  String get sonarTubeUrlPrompt => '粘贴 YouTube 视频网址';

  @override
  String get sonarMusicAll => '全部';

  @override
  String get sonarMusicSong => '歌曲';

  @override
  String get sonarMusicVideo => '音乐视频';

  @override
  String get sonarMusicAlbum => '专辑';

  @override
  String get sonarMusicAllAlbums => '所有专辑';

  @override
  String get sonarMusicArtist => '艺人';

  @override
  String get sonarMusicPlaylist => '播放列表';

  @override
  String get sonarMusicFavorites => '收藏';

  @override
  String get sonarMusicRecent => '最近播放';

  @override
  String get sonarMusicOpen => '打开链接';

  @override
  String get sonarMusicLoad => '加载更多';

  @override
  String get sonarMusicArtistOpen => '查看艺人';

  @override
  String get sonarMusicAlbumOpen => '查看专辑';

  @override
  String get sonarMusicPlayAll => '播放全部';

  @override
  String get sonarMusicShare => '分享';

  @override
  String get sonarMusicAdd => '加入收藏';

  @override
  String get sonarMusicRemove => '取消收藏';

  @override
  String get sonarMusicEmpty => '无结果';

  @override
  String get sonarMusicInvalid => '无法打开';

  @override
  String get sonarMusicDescription => '说明';

  @override
  String get sonarMusicShuffle => '随机播放';

  @override
  String get sonarMusicSave => '保存媒体';

  @override
  String get sonarMusicSuggest => '搜索建议';

  @override
  String get sonarMusicSearchHint => '歌曲、艺人或专辑';

  @override
  String get catalogUntitled => 'Senza titolo';

  @override
  String get catalogUnknownAuthor => 'Autore sconosciuto';

  @override
  String get librivoxChapterFallback => 'Capitolo';

  @override
  String get internetArchiveAudioFallback => 'Audio';

  @override
  String librivoxHttpError(int statusCode) {
    return 'Errore LibriVox $statusCode';
  }

  @override
  String get librivoxBookNotFound => 'Audiolibro non trovato.';

  @override
  String internetArchiveHttpError(int statusCode) {
    return 'Internet Archive $statusCode';
  }

  @override
  String poetryDbHttpError(int statusCode) {
    return 'Errore PoetryDB $statusCode';
  }

  @override
  String get cloudFilePickerLoading => '正在加载文件';

  @override
  String get cloudFilePickerPreparing => '正在准备云端文件…';

  @override
  String get cloudFilePickerUnknownSize => '正在加载…';

  @override
  String get cloudFilePickerCancelling => '正在取消…';

  @override
  String get audioPlaybackNotificationChannelName => '音频播放';

  @override
  String get documentExportFallbackName => '文档';

  @override
  String get documentExportAudiobookSuffix => '有声书';

  @override
  String get convertMediaWavFloat32 => '32 位浮点';

  @override
  String get cloudFilePickerCopying => '正在将文件复制到 Sonarpad';

  @override
  String get audioDescriptionNonverbalVocals => '允许在非语言人声期间进行解说';

  @override
  String get importVideoFromGallery => '从图库选择';

  @override
  String get sharedVideoOpen => '打开视频';

  @override
  String get videoTypeUnavailable => '无法打开此类视频。';

  @override
  String get developerReportEmailOptional => '电子邮件（可选，用于回复）';

  @override
  String get developerReportEmailInvalid => '请输入有效的电子邮件地址，或将此字段留空。';

  @override
  String get convertMediaDestination => '转换文件的保存位置';

  @override
  String get exportAskEveryTime => '每次询问';

  @override
  String get selectAudioTrack => '选择音轨';

  @override
  String get radioSearchSongWithSonarMusic => '用 SonarMusic 搜索这首歌';

  @override
  String get radioRecognizeSong => '识别歌曲';

  @override
  String get radioSongListening => '正在识别歌曲…';

  @override
  String get radioSongNoMatch => '未识别出歌曲。';

  @override
  String get radioSongFailed => '无法识别歌曲，请重试。';

  @override
  String get castToDevice => '投放到设备';

  @override
  String get castAirPlay => '选择隔空播放设备';

  @override
  String get castFormatRejected => '此设备不支持该格式。';

  @override
  String get castNoDevices => '未找到设备。请确认设备连接到同一 Wi-Fi 网络，然后重试。';

  @override
  String get castFailure => '投放失败或连接已断开。你可以在此设备上继续播放。';

  @override
  String get castResumeHere => '在此设备上继续播放';

  @override
  String get settingsShowCast => '在兼容的播放器中显示 «投放到设备»';

  @override
  String get castStop => '停止投放';

  @override
  String get settingsHideCalendarSaints => '在日历中隐藏圣人';

  @override
  String get markdownFormat => 'Markdown (.md)';

  @override
  String get htmlFormat => 'HTML (.html)';

  @override
  String get recordingNotAdvancing => '录制未收到新数据。请检查网络连接，必要时重新开始录制。';

  @override
  String get sonarTubeChannelCourses => '课程';

  @override
  String get sonarTubeChannelPodcasts => '播客';

  @override
  String get favoriteVideosLatest => '最新视频';

  @override
  String get favoriteVideosTitle => '收藏中的最新视频';

  @override
  String get favoriteVideosPartial => '部分频道无法加载。现显示其他频道的视频。';

  @override
  String get favoritesSortAlphabetically => '按字母顺序排序';

  @override
  String get saveMediaContent => '保存内容';

  @override
  String get saveMp4WithAudiodescription => '带音频描述的 MP4';

  @override
  String get audioDescriptionProjectSegment => '重新分析的片段';

  @override
  String get audioDescriptionProjectReanalyze => '重新分析片段';

  @override
  String get audioDescriptionProjectReanalyzeConfirm =>
      '重新分析所选片段？更新的文本将替换对应描述，并保留已保存的时间。新描述只会添加到可用的空隙中。需要重新导出带有音频描述的文件。';

  @override
  String get convertMediaDocumentAudiobookHint =>
      '要将文档转换为有声书，请前往“文档”→“从文件导入”。导入后，选择“导出文档”→“MP3 有声书 (.mp3)”。';

  @override
  String audioDescriptionProjectEditorSegmentOption(
    int index,
    String start,
    String end,
  ) {
    return '$index: $start – $end';
  }

  @override
  String get raiPlayMediaUnavailable =>
      '多次尝试后，RaiPlay 仍未返回可播放的地址。内容可能暂时不可用，请稍后重试。';

  @override
  String get concertsTicketOneLogin => '登录 TicketOne 账户';

  @override
  String get concertsTicketOneRegister => '注册新的 TicketOne 账户';

  @override
  String get savePdfWithoutPassword => '保存无密码 PDF';

  @override
  String get pdfUnprotectedCopyDescription =>
      '保存无需密码的 PDF 副本，保留原有排版和内容。原始 PDF 保持不变。';

  @override
  String get onlineDictionaryTitle => '在线词典';

  @override
  String get onlineDictionaryWord => '词：';

  @override
  String get onlineDictionaryLanguage => '词典语言：';

  @override
  String get onlineDictionaryDefinitions => '定义';

  @override
  String get onlineDictionarySynonyms => '同义词';

  @override
  String get onlineDictionaryNotFound => '未找到该词。';

  @override
  String get onlineDictionaryLimited => '结果过多。请优化搜索条件。';

  @override
  String get onlineDictionaryTranslation => '词典翻译语言：';

  @override
  String get onlineDictionaryNone => '无';

  @override
  String onlineDictionaryEntryTitle(String word, String language) {
    return '$word — $language';
  }

  @override
  String onlineDictionaryDefinition(int number, String text) {
    return '$number. $text';
  }

  @override
  String onlineDictionarySource(String url) {
    return 'Wiktionary — CC BY-SA 4.0\n$url';
  }

  @override
  String get podcastRecorderTitle => '录制播客';

  @override
  String get podcastRecorderHint =>
      '仅录制麦克风。可选背景音乐会在结束后添加，音量设置应用于整段录音。请使用耳机，避免录入扬声器中的屏幕阅读器语音。启用后台录音后，可以切换应用或锁定屏幕；否则录音将暂停。立体声效果取决于麦克风和设备。';

  @override
  String get podcastRecorderMicVolume => '麦克风音量';

  @override
  String get podcastRecorderMusicVolume => '背景音乐音量';

  @override
  String get podcastRecorderListenToMusic => '录音时收听背景音乐。请使用耳机，以免麦克风同时录下背景音乐。';

  @override
  String get podcastRecorderChooseMusic => '选择背景音乐（可选）';

  @override
  String get podcastRecorderRemoveMusic => '移除背景音乐';

  @override
  String get podcastRecorderReady => '录音已就绪。调整音量、试听并保存。';

  @override
  String get podcastRecorderRecovered => '已恢复上次的录音。您可以试听并保存。';

  @override
  String get podcastRecorderPermission => '请在设备设置中允许麦克风访问以进行录音。';

  @override
  String get podcastRecorderLeave => '退出吗？录音将停止，并保留至下次打开。';

  @override
  String get podcastRecorderDiscard => '删除此录音吗？已保存到文档中的副本不会被删除。';

  @override
  String get podcastRecorderChooseIntro => '选择片头音乐（可选）';

  @override
  String get podcastRecorderChooseOutro => '选择片尾音乐（可选）';

  @override
  String get podcastRecorderRemoveIntro => '移除片头音乐';

  @override
  String get podcastRecorderRemoveOutro => '移除片尾音乐';

  @override
  String get dutch => '荷兰语';

  @override
  String get newsTranslateToInterface => '翻译成中文';

  @override
  String get newsTranslationCompleted => '翻译完成';

  @override
  String get newsTranslating => '正在翻译';

  @override
  String get newsShowOriginal => '显示原文';

  @override
  String get newsTranslationFailed => '翻译失败。请重试，原文仍然可用。';

  @override
  String get newsTranslationPartial => '部分翻译：发生错误。仅显示已翻译的部分。您可以返回原文。';

  @override
  String get translateDocument => '翻译文档';

  @override
  String get translationTargetLanguage => '目标语言';

  @override
  String get startTranslation => '开始翻译';

  @override
  String get documentTranslatedSuffix => '已翻译';

  @override
  String get documentTranslationPartial => '部分翻译：错误中断了翻译。新文档包含已翻译的部分。原文档保持不变。';

  @override
  String get documentTranslationTextOnly => '译文将保存为新的文本文档（.txt），不保留原始排版。';

  @override
  String get translatorTitle => '翻译器';

  @override
  String get translationSourceLanguage => '源语言';

  @override
  String get translationDetectLanguage => '自动检测';

  @override
  String get translationInputText => '待翻译文本';

  @override
  String get translationChooseFile => '选择文件';

  @override
  String get translationResult => '翻译结果';

  @override
  String get translationTranslatedText => '译文';

  @override
  String get translationOriginalText => '原文';

  @override
  String get translationSave => '保存译文';

  @override
  String get translationLibraryDocuments => '文档 · Sonarpad';

  @override
  String get sonarTubeChooseTranscriptLanguage => '选择转录语言';

  @override
  String get sonarTubeAutomaticCaptions => '自动生成的字幕';

  @override
  String get mediaCutterSaveScope => '保存范围';

  @override
  String get mediaCutterSaveAll => '保存整个文件';

  @override
  String mediaCutterSaveOnlyPart(int part) {
    return '仅保存第 $part 部分';
  }

  @override
  String get mediaCutterExportVideo => '将音频导出为视频';

  @override
  String get mediaCutterAudioOnly => '仅音频';

  @override
  String get mediaCutterBlackVideo => '黑色画面视频';

  @override
  String get mediaCutterImageVideo => '所选图片视频';

  @override
  String get mediaCutterChooseImage => '选择图片';

  @override
  String get mediaCutterGoToTime => '跳转到时间…';

  @override
  String get mediaCutterTimeHint => '秒、mm:ss 或 hh:mm:ss';

  @override
  String get mediaCutterInvalidTime => '请输入文件时长范围内的有效时间。';

  @override
  String get mediaCutterClearMarkers => '清除标记';

  @override
  String get mediaCutterMarkersCleared => '标记已清除，已应用的剪切保持不变。';

  @override
  String get mediaCutterInsertMedia => '插入另一个文件…';

  @override
  String get mediaCutterInsertBefore => '插入到以下部分之前…';

  @override
  String get mediaCutterAtEnd => '末尾';

  @override
  String get mediaCutterMediaInserted => '文件已插入，现有剪切和效果保持不变。';

  @override
  String get cloudSyncTitle => 'Cloud sync';

  @override
  String get cloudSyncDescription =>
      'Sync radio, news, TV, podcasts and SonarTube. Files and passwords stay on this device.';

  @override
  String get cloudSyncCreate => 'Start on this device';

  @override
  String get cloudSyncJoin => 'Connect using a code';

  @override
  String get cloudSyncCode => 'Connection code';

  @override
  String get cloudSyncNow => 'Sync now';

  @override
  String get cloudSyncInvite => 'Connect another device';

  @override
  String get cloudSyncCodeHelp =>
      'On your other device, open Cloud sync, choose I already have a code and enter this code. Single-use, valid for 10 minutes.';

  @override
  String get cloudSyncDisconnect => 'Disconnect this device';

  @override
  String get cloudSyncDisconnectConfirm =>
      'Disconnect this device? Favorites remain available here.';

  @override
  String get cloudSyncReady => 'Device connected';

  @override
  String get cloudSyncDone => 'Sync completed';

  @override
  String get cloudSyncLocalSaveFailed => 'SonarPad 未能在此设备上完成同步数据的保存。请重试。';

  @override
  String get cloudSyncFailed =>
      'Sync failed. Local data is preserved. Check your connection and retry. If this device was revoked, disconnect it and connect again.';

  @override
  String get cloudSyncBadCode =>
      'Invalid or expired code. Generate a new code on the other device.';

  @override
  String get cloudSyncCollections => '收藏和集合';

  @override
  String get cloudSyncPreferences => '模块偏好设置';

  @override
  String get sonarTubeSearchVideos => '视频';

  @override
  String get cloudSyncHaveCode => 'I already have a code';

  @override
  String get cloudSyncOptions => 'Sync options';

  @override
  String get cloudSyncFirstHelp =>
      'Is this your first device? Choose Start on this device to receive a code for your other devices. If you already have a code, choose I already have a code.';

  @override
  String get cloudSyncConnectedHelp =>
      'Choose Sync now to update favorites and preferences. To connect another device, generate a code.';

  @override
  String get cloudSyncOptionsHelp =>
      'Choose what to sync or disconnect this device. Usually these options need no changes.';

  @override
  String get cloudSyncJoinHelp =>
      'Enter the 8-digit code generated on your other device.';

  @override
  String get cloudSyncWorking => 'Syncing…';

  @override
  String get cloudSyncPending => 'Changes waiting to sync.';

  @override
  String get cloudSyncUpToDate => 'Everything synced.';

  @override
  String get cloudSyncRetrying => 'Sync pending. Will retry automatically.';

  @override
  String get cloudSyncPaused => 'Sync disabled in options.';

  @override
  String cloudSyncLastUpdate(String dateTime) {
    return 'Last sync: $dateTime.';
  }

  @override
  String get cloudSyncAutomaticHelp =>
      'Sync runs automatically while you use the app. You can also choose Sync now.';

  @override
  String get clearFavorites => '清空收藏';

  @override
  String get confirmClearFavorites => '确定要移除此部分的所有收藏吗？';

  @override
  String get clearPodcastSubscriptions => '移除所有订阅';

  @override
  String get confirmClearPodcastSubscriptions => '确定要移除所有播客订阅吗？已下载的文件不会被删除。';

  @override
  String get podcastRecorderChannels => '录音声道';

  @override
  String get podcastRecorderMono => '单声道';

  @override
  String get podcastRecorderStereo => '立体声';

  @override
  String get podcastRecorderBackground => '在后台继续录音';

  @override
  String get alphabeticalSortCompleted => '按字母顺序排序已完成。';

  @override
  String get weatherDailySituation => '当天天气预报';

  @override
  String get podcastBookmarks => '播客书签';

  @override
  String get podcastNoBookmarks => '没有播客书签。';

  @override
  String audioDescriptionRepairText(
    String time,
    String actual,
    String available,
  ) {
    return '$time 处的描述时长为 $actual 秒，可用时间为 $available 秒。要缩短文本吗？';
  }

  @override
  String get mediaCutterAudioCutMode => '音频剪辑模式';

  @override
  String get mediaCutterAudioCutAuto => '自动：尽可能不重新编码';

  @override
  String get mediaCutterAudioCutPrecise => '重新编码以精确剪辑';

  @override
  String recordingScheduleMissed(String title) {
    return '“$title”的定时录制未完成：重新打开 Sonarpad 时，节目已结束。';
  }

  @override
  String get manageAllBookmarks => '管理所有书签';

  @override
  String get noSavedBookmarks => '没有已保存的书签。';

  @override
  String get deleteAllBookmarks => '删除所有书签';

  @override
  String get deleteAllBookmarksConfirmation => '删除所有书签？文档和媒体文件不会被删除。';

  @override
  String get splitDocument => '拆分文档';

  @override
  String get splitMethod => '拆分方式';

  @override
  String get splitByParts => '按份数拆分';

  @override
  String get splitByCharacters => '按字符数拆分';

  @override
  String get splitPartCount => '份数';

  @override
  String get splitCharacterCount => '每份字符数';

  @override
  String get splitCustom => '自定义';

  @override
  String splitRange(int max) {
    return '请输入 1 到 $max 之间的数字。';
  }

  @override
  String splitSaved(int count) {
    return '已在文档中保存 $count 份。';
  }

  @override
  String get splitMediaFile => '拆分媒体文件';

  @override
  String get la7ProtectedContentTitle => '受保护的内容';

  @override
  String get la7RetryInSafari => '在 Safari 中重试';

  @override
  String get la7OpenProtectedEpisodePrompt =>
      '要在 Sonarpad 内置浏览器中播放此集吗？如果 LA7 显示 Cookie 横幅，Sonarpad 将选择不接受并继续。';
}
