import '../media_build.dart';
import '../l10n/app_localizations.dart';
import '../l10n/travel_strings.dart';
import '../services/home_customization_service.dart';
import '../services/recording_feature_access.dart';

Set<String> availableHomeItemIds({
  required bool isItalian,
  required bool isTvCodeValid,
  required bool isRaiPlayValid,
  required bool isRaiPlaySoundCodeValid,
}) {
  final unlocked = isTvCodeValid || isRaiPlayValid || isRaiPlaySoundCodeValid;
  final onlineMedia = RecordingFeatureAccess.canAccessOnlineMedia(unlocked);
  final ids = <String>{
    HomeItemIds.documents,
    HomeItemIds.calendar,
    HomeItemIds.news,
    HomeItemIds.weather,
    if (onlineMedia) HomeItemIds.podcasts,
    HomeItemIds.podcastRecorder,
    if (onlineMedia) ...[
      HomeItemIds.sonarTube,
      if (unlocked) HomeItemIds.dailyEmotion,
      HomeItemIds.sonarMusic,
    ],
    HomeItemIds.createAiAudioDescription,
    HomeItemIds.convertMedia,
    HomeItemIds.mediaCutter,
    HomeItemIds.mediaJoin,
    if (onlineMedia) HomeItemIds.cinema,
    if (onlineMedia) HomeItemIds.radio,
    HomeItemIds.wikipedia,
    HomeItemIds.onlineDictionary,
    HomeItemIds.translator,
    HomeItemIds.voiceDictionary,
    HomeItemIds.route,
    HomeItemIds.directory,
    HomeItemIds.concerts,
    HomeItemIds.travel,
    HomeItemIds.settings,
    HomeItemIds.info,
  };

  if (isItalian) {
    ids.addAll({
      HomeItemIds.treccani,
      HomeItemIds.digitalLibrary,
      HomeItemIds.openingHours,
      HomeItemIds.pharmacy,
    });
  }

  if (!mediaEnabled) {
    ids.removeAll(HomeItemIds.mediaOrder);
    if (podcastsAndCreationEnabled) {
      ids.addAll(const [
        HomeItemIds.podcasts,
        HomeItemIds.podcastRecorder,
        HomeItemIds.createAiAudioDescription,
      ]);
    }
    if (radioEnabled) ids.add(HomeItemIds.radio);
    if (videoStreamingEnabled) {
      ids.addAll(const [HomeItemIds.dailyEmotion, HomeItemIds.cinema]);
    }
    if (sonarStreamingEnabled) {
      ids.addAll(const [HomeItemIds.sonarTube, HomeItemIds.sonarMusic]);
    }
    if (localMediaEnabled) {
      ids.addAll(const [
        HomeItemIds.convertMedia,
        HomeItemIds.mediaCutter,
        HomeItemIds.mediaJoin,
      ]);
    }
  }
  if (italianStreamingEnabled && isItalian) {
    if (isTvCodeValid) ids.add(HomeItemIds.tv);
    if (isRaiPlayValid) {
      ids.add(HomeItemIds.raiPlay);
      ids.add(HomeItemIds.la7Play);
    }
    if (isRaiPlaySoundCodeValid) {
      ids.add(HomeItemIds.raiPlaySound);
      ids.add(HomeItemIds.audioDescriptions);
    }
    if (unlocked) {
      ids.add(HomeItemIds.sonarpadAudioDescriptions);
    }
  }
  return ids;
}

String homeItemLabel(AppLocalizations l10n, String id) {
  switch (id) {
    case HomeItemIds.documents:
      return l10n.documents;
    case HomeItemIds.calendar:
      return l10n.calendar;
    case HomeItemIds.news:
      return l10n.news;
    case HomeItemIds.weather:
      return l10n.meteoTitle;
    case HomeItemIds.podcastRecorder:
      return l10n.podcastRecorderTitle;
    case HomeItemIds.podcasts:
      return l10n.podcasts;
    case HomeItemIds.sonarTube:
      return l10n.sonarTubeTitle;
    case HomeItemIds.dailyEmotion:
      return 'DailyEmotion';
    case HomeItemIds.sonarMusic:
      return 'SonarMusic';
    case HomeItemIds.createAiAudioDescription:
      return l10n.audioDescriptionCreateAiTitle;
    case HomeItemIds.convertMedia:
      return l10n.convertMediaTitle;
    case HomeItemIds.mediaCutter:
      return l10n.mediaCutterTitle;
    case HomeItemIds.mediaJoin:
      return l10n.joinMediaTitle;
    case HomeItemIds.cinema:
      return l10n.cinemaTitle;
    case HomeItemIds.radio:
      return l10n.radio;
    case HomeItemIds.tv:
      return l10n.homeTv;
    case HomeItemIds.raiPlaySound:
      return l10n.homeRaiPlaySound;
    case HomeItemIds.raiPlay:
      return l10n.homeRaiPlay;
    case HomeItemIds.la7Play:
      return l10n.homeLa7Play;
    case HomeItemIds.audioDescriptions:
      return l10n.audiodescriptionTitle;
    case HomeItemIds.sonarpadAudioDescriptions:
      return l10n.sonarpadAudiodescriptionsTitle;
    case HomeItemIds.onlineDictionary:
      return l10n.onlineDictionaryTitle;
    case HomeItemIds.translator:
      return l10n.translatorTitle;
    case HomeItemIds.wikipedia:
      return l10n.importFromWikipedia;
    case HomeItemIds.treccani:
      return l10n.treccaniTitle;
    case HomeItemIds.voiceDictionary:
      return l10n.voiceDictionaryTitle;
    case HomeItemIds.digitalLibrary:
      return l10n.homeDigitalLibrary;
    case HomeItemIds.route:
      return l10n.routeTitle;
    case HomeItemIds.travel:
      return TravelStrings(l10n.localeName).t('title');
    case HomeItemIds.concerts:
      return l10n.concertsTitle;
    case HomeItemIds.openingHours:
      return l10n.homeOpeningHours;
    case HomeItemIds.directory:
      return l10n.homeDirectory;
    case HomeItemIds.pharmacy:
      return l10n.pharmacyFeatureTitle;
    case HomeItemIds.settings:
      return l10n.settings;
    case HomeItemIds.info:
      return l10n.info;
  }
  return id;
}
