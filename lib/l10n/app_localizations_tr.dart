// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get libraReadingTest => 'Libra TTS ile okumayı test et';

  @override
  String get libraReadingTestInfo =>
      'Nina aynı kısa haber bültenini İtalyanca olarak iki kez okuyacak. Testi istediğiniz zaman durdurabilirsiniz. Süreler tanılama günlüğüne kaydedilecek.';

  @override
  String get libraExportEngine =>
      'Libra TTS. Kaliteli ses tamamen cihazda üretilir. Sesin oluşturulması zaman alabilir.';

  @override
  String get libraTtsName => 'Libra TTS';

  @override
  String get libraCpuChoose => 'Libra okuma için kaç iş parçacığı kullansın?';

  @override
  String libraCpuResult(int threads, String seconds) {
    return '$threads iş parçacığı, ortalama süre $seconds saniye';
  }

  @override
  String libraCpuApplied(int threads) {
    return 'Libra TTS artık $threads iş parçacığı kullanacak.';
  }

  @override
  String get libraCpuTest =>
      'Libra TTS hızını farklı iş parçacığı sayılarıyla test et';

  @override
  String get libraCpuTestDone =>
      'Test tamamlandı. Süreler, tanılama verilerini gönderirken paylaşabileceğiniz günlüğe kaydedildi.';

  @override
  String get libraRemoveModel => 'Libra TTS modelini cihazdan kaldır';

  @override
  String get libraRemoveConfirmation =>
      'Libra TTS modeli silinsin mi? Bir Libra sesi kullandığınızda modeli yeniden indirebilirsiniz.';

  @override
  String get libraModelRemoved => 'Libra TTS modeli cihazdan silindi.';

  @override
  String get libraModelBusy =>
      'Libra TTS modeli kullanımda. İşlem tamamlandığında tekrar deneyin.';

  @override
  String get libraDownloadPrompt =>
      'Çevrimdışı okuma için Libra TTS sesleri indirilsin mi? İndirme boyutu 778 MB. Kurulum için 3 GB boş alan gerekir.';

  @override
  String get cinemaTrailerRegion => 'Bu fragman ülkenizde kullanılamıyor.';

  @override
  String get cinemaNoPlayableFormat =>
      'YouTube bu fragman için oynatılabilir bir biçim sunmuyor.';

  @override
  String get convertMediaVideoQuality => 'Video kalitesi';

  @override
  String get convertMediaOriginalQuality => 'Özgün kalite';

  @override
  String sonarTubeScheduledVideoUnavailable(String schedule) {
    return '$schedule. Video şu anda kullanılamıyor.';
  }

  @override
  String get filterByLetter => 'Baş harfe göre filtrele';

  @override
  String get sonarpadAudiodescriptionsSearchLabel =>
      'Sonarpad sesli betimlemelerini ara';

  @override
  String get goToPreviousFile => 'Önceki dosyaya git';

  @override
  String get goToNextFile => 'Sonraki dosyaya git';

  @override
  String get playEntireFolder => 'Klasörün tamamını oynat';

  @override
  String get resumeFolderPlayback => 'Klasörü oynatmaya devam et';

  @override
  String get documentsSortByDateAdded => 'Eklenme tarihine göre sırala';

  @override
  String get documentsSortedByDateAdded =>
      'Belgeler eklenme tarihine göre en yeniden en eskiye sıralandı.';

  @override
  String get hideVideoControls => 'Video denetimlerini gizle';

  @override
  String get showVideoControls => 'Video denetimlerini göster';

  @override
  String get audioDescriptionDialogueOverlap =>
      'Diyalog ve spiker anlatımı sırasında sesli betimlemeye izin ver';

  @override
  String get placesPhoneQuery => 'Telefon numarasını girin';

  @override
  String get placesPhoneInvalid =>
      'Alan veya ülke koduyla birlikte geçerli bir telefon numarası girin.';

  @override
  String get routeDeparture => 'Kalkış';

  @override
  String get routeLeaveNow => 'Şimdi hareket et';

  @override
  String get routeLeaveAt => 'Kalkış saati';

  @override
  String get routeDepartureTimeZone => 'Kalkış saat dilimi';

  @override
  String get placesPeopleSearch => 'Kişi ara';

  @override
  String get placesPhoneSearch => 'Telefon numarası ara';

  @override
  String get cloudSyncConfirmDeletions => 'Silmeleri onayla';

  @override
  String get cloudSyncDeleteOutgoing =>
      'Bu öğeler buluttan ve diğer cihazlardan silinsin mi? Bu silmeleri istemediyseniz Hayır seçin.';

  @override
  String get cloudSyncDeleteIncoming =>
      'Buluta göre bu öğeler bu cihazdan silinsin mi? Bu silmeleri istemediyseniz Hayır seçin.';

  @override
  String get cloudSyncDeletionPending =>
      'Beklenmeyen silme engellendi. Silmeler yalnızca açık bir silme komutuyla eşitlenir.';

  @override
  String get cloudSyncFavoriteArticles => 'Favori makaleler';

  @override
  String get routeTransit => 'Toplu taşıma';

  @override
  String get placesCategory => 'Kategori';

  @override
  String get placesAddress => 'Adres';

  @override
  String get placesPhone => 'Telefon';

  @override
  String get placesWebsite => 'Web sitesi';

  @override
  String get placesRating => 'Puan: 5 üzerinden %stars% yıldız';

  @override
  String get placesReviews => ' (%count% yorum)';

  @override
  String get placesUnavailable => 'mevcut değil';

  @override
  String get placesStatus => 'Açıklık durumu';

  @override
  String get placesHours => 'Çalışma saatleri';

  @override
  String get placesHoursMissing => 'Çalışma saatleri mevcut değil';

  @override
  String get placesToday => 'Bugün';

  @override
  String get placesTomorrow => 'Yarın';

  @override
  String get placesRange => '%start% ile %end% arası';

  @override
  String get placesNextDay => ' (ertesi gün)';

  @override
  String get placesQuery => 'Bir yer veya işletme girin';

  @override
  String get placesLocation => 'Şehir / Adres (isteğe bağlı)';

  @override
  String get appTitle => 'Sonarpad';

  @override
  String get appLanguage => 'Uygulama dili';

  @override
  String get settingsTheme => 'Uygulama teması';

  @override
  String get settingsThemeSystem => 'Sistem';

  @override
  String get settingsThemeLight => 'Açık';

  @override
  String get settingsThemeDark => 'Koyu';

  @override
  String get settingsWeatherTemperatureUnit => 'Hava durumu sıcaklık birimi';

  @override
  String get weatherTemperatureCelsius => 'Santigrat (°C)';

  @override
  String get weatherTemperatureFahrenheit => 'Fahrenhayt (°F)';

  @override
  String get homeSemanticsLabel => 'Sonarpad, ana ekran';

  @override
  String get settings => 'Ayarlar';

  @override
  String get settingsHint => 'Ayarları aç';

  @override
  String get info => 'Hakkında';

  @override
  String get infoHint => 'Uygulama bilgilerini aç';

  @override
  String get categoryReading => 'Okuma ve belgeler';

  @override
  String get categoryMedia => 'Medya ve eğlence';

  @override
  String get sonarTubeTitle => 'SonarTube';

  @override
  String get sonarTubeSearchLabel => 'Video, kanal veya oynatma listesi ara';

  @override
  String get sonarTubeSearchType => 'Arama türü';

  @override
  String get sonarTubeSearchAll => 'Tümü';

  @override
  String get sonarTubeSearchPlaylists => 'Oynatma listeleri';

  @override
  String get sonarTubeSearchChannels => 'Kanallar';

  @override
  String get calendarReminderHasTime => 'Saat belirle';

  @override
  String get sonarTubeSearchPrompt =>
      'Video, kanal ve oynatma listesi bulmak için aramak istediğiniz metni girin.';

  @override
  String get sonarTubeNoResults => 'Video bulunamadı.';

  @override
  String get sonarTubeLoadMore => 'Daha fazla sonuç yükle';

  @override
  String get sonarTubeVideo => 'Video';

  @override
  String get sonarTubeChannel => 'Kanal';

  @override
  String get sonarTubePlaylist => 'Oynatma listesi';

  @override
  String get sonarTubeLive => 'Canlı';

  @override
  String get sonarTubeResolving => 'Video hazırlanıyor…';

  @override
  String get sonarTubeFavorites => 'Favoriler';

  @override
  String get sonarTubeSortVideos => 'Videoları sırala';

  @override
  String get sonarTubeSortNewest => 'En yeni';

  @override
  String get sonarTubeSortOldest => 'En eski';

  @override
  String get sonarTubeSortPopular => 'Popüler';

  @override
  String get sonarTubeVideoFavorites => 'Favori videolar';

  @override
  String get sonarTubeChannelFavorites => 'Favori kanallar';

  @override
  String get sonarTubeNoVideoFavorites =>
      'Favori video veya oynatma listesi yok.';

  @override
  String get sonarTubeNoChannelFavorites => 'Favori kanal yok.';

  @override
  String get sonarTubeAddChannelFavorite => 'Kanalı favorilere ekle';

  @override
  String get sonarTubeRemoveChannelFavorite => 'Kanalı favorilerden kaldır';

  @override
  String get sonarTubeRecentVideos => 'Son izlenen videolar';

  @override
  String get sonarTubeDeleteRecentVideo => 'Videoyu sil';

  @override
  String get sonarTubeNoRecentVideos => 'Son izlenen video yok.';

  @override
  String get sonarTubeConfirmClearHistory =>
      'Son izlenen videoların geçmişini temizlemek istediğinizden emin misiniz?';

  @override
  String get sonarTubeNoFavorites =>
      'Favori video, kanal veya oynatma listesi yok.';

  @override
  String get sonarTubeAddFavorite => 'Favorilere ekle';

  @override
  String get sonarTubeShareVideo => 'Videoyu paylaş';

  @override
  String get sonarTubePreviousTrack => 'Önceki videoya git';

  @override
  String get sonarTubeNextTrack => 'Sonraki videoya git';

  @override
  String get sonarTubeShareChannel => 'Kanalı paylaş';

  @override
  String get sonarTubeSharePlaylist => 'Oynatma listesini paylaş';

  @override
  String get sonarTubeRemoveFavorite => 'Favorilerden kaldır';

  @override
  String sonarTubeFavoriteAdded(String name) {
    return '$name favorilere eklendi.';
  }

  @override
  String sonarTubeFavoriteRemoved(String name) {
    return '$name favorilerden kaldırıldı.';
  }

  @override
  String get categoryUtilities => 'Arama ve yardımcı araçlar';

  @override
  String get voiceDictionaryTitle => 'Telaffuz sözlüğü';

  @override
  String get voiceDictionaryAdd => 'Sözlüğe kayıt ekle';

  @override
  String get voiceDictionaryOriginalWord => 'Asıl sözcük';

  @override
  String get voiceDictionaryReplacementWord => 'Yerine kullanılacak sözcük';

  @override
  String get voiceDictionaryMatchCase => 'Büyük/küçük harfe duyarlı';

  @override
  String get voiceDictionaryIgnoreCase => 'Büyük/küçük harfe duyarsız';

  @override
  String get voiceDictionaryEntries => 'Sözlük kayıtları';

  @override
  String get voiceDictionaryEmpty => 'Sözlükte kayıt yok.';

  @override
  String get voiceDictionaryRemove => 'Seçili kaydı kaldır';

  @override
  String get voiceDictionaryOriginalRequired => 'Asıl sözcüğü girin.';

  @override
  String get convertMediaTitle => 'Medya dönüştür';

  @override
  String get convertMediaInput => 'Dönüştürülecek dosya';

  @override
  String get convertMediaOutput => 'Kaydedilecek klasör';

  @override
  String get convertMediaImage => 'Görsel';

  @override
  String get convertMediaBrowse => 'Göz at...';

  @override
  String get convertMediaFormat => 'Biçim';

  @override
  String get convertMediaBitrate => 'Bit hızı (kbps)';

  @override
  String get convertMediaOggQuality => 'Kalite (q)';

  @override
  String get convertMediaFlacCompression => 'Sıkıştırma düzeyi';

  @override
  String get convertMediaWavBitDepth => 'WAV bit derinliği';

  @override
  String get convertMediaReady => 'Hazır.';

  @override
  String get convertMediaRunning => 'Dönüştürülüyor...';

  @override
  String get convertMediaDone => 'Dönüştürme tamamlandı.';

  @override
  String get convertMediaButton => 'Medya dönüştür';

  @override
  String get convertMediaNoInput => 'Dönüştürülecek bir dosya seçin.';

  @override
  String get convertMediaNoOutput => 'Dosyanın kaydedileceği klasörü seçin.';

  @override
  String get convertMediaOutputNotWritable =>
      'Seçilen klasöre doğrudan erişilemiyor. Dosya, Sonarpad uygulamasının dahili klasörüne kaydedilecek. Dönüştürme tamamlandığında dosyayı paylaşabilir veya Dosyalar uygulamasına kaydedebilirsiniz.';

  @override
  String get convertMediaNoImage => 'Video için bir görsel seçin.';

  @override
  String get convertMediaSamePath =>
      'Dönüştürülen dosya, kaynak dosyadan farklı olmalıdır.';

  @override
  String get convertMediaInvalidBitrate =>
      'Geçersiz bit hızı. Lütfen 64 ile 320 kbps arasında bir değer girin.';

  @override
  String convertMediaFailed(Object error) {
    return 'Dönüştürme başarısız oldu: $error';
  }

  @override
  String get donations => 'Bağışlar';

  @override
  String get donationsHint => 'Sonarpad\'in geliştirilmesini destekle';

  @override
  String get loading => 'Yükleniyor';

  @override
  String get ttsVoiceLanguage => 'Metin okuma sesinin dili';

  @override
  String get ttsVoice => 'Metin okuma sesi';

  @override
  String get saveSettings => 'Ayarları kaydet';

  @override
  String get settingsSaved => 'Ayarlar kaydedildi.';

  @override
  String get settingsSavedTitle => 'Ayarlar kaydedildi';

  @override
  String get sonarpadCodeValidTitle => 'Geçerli kod';

  @override
  String get sonarpadCodeValidMessage =>
      'Sonarpad kodu doğru. Ayarlar kaydedildi.';

  @override
  String get sonarpadCodeInvalidTitle => 'Geçersiz kod';

  @override
  String get sonarpadCodeInvalidMessage =>
      'Sonarpad kodu geçerli değil. Kodu fazladan boşluk bırakmadan kopyaladığınızdan emin olun.';

  @override
  String get streamingEditionChanges =>
      'Ses ve video akışı desteği genişletildi.';

  @override
  String get audioCatalogChanges =>
      'LibriVox sesli kitaplarını ve Internet Archive ses kayıtlarını çevrimiçi dinleyin. Radyoda çalan şarkıları Shazam ile tanıyın.';

  @override
  String get saveCatalogLink => 'Bağlantıyı Belgelere kaydet';

  @override
  String get catalogLinkSaved => 'Bağlantı Belgelere kaydedildi.';

  @override
  String get podcastEditionChanges =>
      'Kendi videolarınız için yapay zekâyla sesli betimleme oluşturun, TMDB ile karakterleri belirleyin ve mikrofonla podcast kaydedin. Apple Podcasts ve Spreaker’da podcast arayın ve bölümleri cihazınıza kaydetmeden çevrimiçi dinleyin.';

  @override
  String get localMediaEditionDescription =>
      'Sonarpad ile belgeleri okuyup düzenleyebilir, metinleri dinleyebilir ve haberleri takip edebilirsiniz. Kendi ses ve video dosyalarınızı oynatabilir, dönüştürebilir, kesebilir ve birleştirebilir, oynatmaya yer imlerinden devam edebilirsiniz.';

  @override
  String get readingEditionDescription =>
      'Sonarpad’in bu sürümünde belgeleri okuyup düzenleyebilir, metinleri sesli dinleyebilir ve haberlere göz atabilirsiniz. Medya bölümü ile LibriVox ve Internet Archive ses katalogları bu sürüme dahil değildir.';

  @override
  String get infoDescription =>
      'Sonarpad, birçok özellik sunan, kullanımı kolay bir uygulamadır. Görme engelli ve az gören kişilerin VoiceOver ile erişebilmesi için tasarlanmıştır. Haberleri dinlemenizi, podcast aramanızı ve podcastlere abone olmanızı, Vikipedi maddelerini içe aktarmanızı, kitaplığınıza belge eklemenizi, belgeleri kaydetmenizi ve düzenlemenizi sağlar. Sonarpad sürekli güncellenir ve her özelliği günlük yaşamı kolaylaştırmak için tasarlanır.';

  @override
  String get infoAuthor => 'Geliştirici: Ambrogio Riili';

  @override
  String get donationsIntro =>
      'Sonarpad başlangıçta kişisel ihtiyaçları karşılamak için geliştirildi, ancak zamanla daha kapsamlı bir uygulamaya dönüştü. Geliştirilmesi sürekli emek gerektiriyor: özellikleri iyileştirmek, hataları düzeltmek, yeni fikirler araştırmak ve her işlevi dikkatle test etmek.\n\nSonarpad\'i yararlı buluyor ve geliştirilmesini desteklemek istiyorsanız bağış yapabilirsiniz.';

  @override
  String get donationsPaypalDesc =>
      'Bu bağlantıyı kullanarak PayPal üzerinden bağış yapabilirsiniz:\nhttps://www.paypal.me/ambrogio86\nMümkünse ödeme açıklamasına “Sonarpad” yazın.';

  @override
  String get donationsBankDesc =>
      'Ambrogio Riili adına kayıtlı banka hesabına havale yaparak da bağışta bulunabilirsiniz.\nIBAN: IT77W0306901020100000064149\nMümkünse ödeme açıklamasına “Sonarpad” gibi anlaşılır bir ifade yazın.';

  @override
  String get donationsThanks =>
      'Projeyi destekleyen herkes, anonim kalmayı veya takma ad kullanmayı tercih etmediği sürece, uygulamada ve GitHub deposunda adıyla anılacaktır.\n\nKatkıları için Jiri Holzinger ve Paola Vagata\'ya teşekkürler.\nÇekçe çeviri için Radek Žalud ve Jiri Holzinger\'e teşekkürler.\nİspanyolca çeviri için Arturo Fernandez Rivas\'a teşekkürler.\n\nBu harika projeyi her gün daha da geliştirmemize yardımcı olan tüm destekleri için Leonardo Graziano, Paolo Marcelli, Tiziano Ferraro ve tüm Tecnologia accessibile grubuna çok teşekkürler.';

  @override
  String get news => 'Haberler';

  @override
  String get newsHint => 'Google Haberler RSS akışındaki haberleri aç';

  @override
  String get podcasts => 'Podcastler';

  @override
  String get podcastsHint =>
      'Podcastlere abone olun, bölümleri dinleyin veya indirin';

  @override
  String get importFromWikipedia => 'Vikipedi';

  @override
  String get wikipediaHint =>
      'Bir Vikipedi maddesi arayın ve metnini içe aktarın';

  @override
  String get newsCategoryTop => 'Öne çıkan haberler';

  @override
  String get settingsHomeGrouping =>
      'Ana ekrandaki simgeleri kategorilere göre gruplandır';

  @override
  String get settingsHomeGroupingHint =>
      'Devre dışı bırakıldığında ana simgeler, alt klasörler olmadan tek bir listede gösterilir';

  @override
  String get newsCategoryMyCity => 'Şehrim';

  @override
  String get newsLocalCityLabel => 'Şehrinizi girin';

  @override
  String get newsLocalCityHint =>
      'Yerel haberler için kullanılan şehri düzeltin';

  @override
  String get update => 'Güncelle';

  @override
  String get moveUp => 'Yukarı taşı';

  @override
  String get moveDown => 'Aşağı taşı';

  @override
  String get hide => 'Sil';

  @override
  String get moveToPosition => 'Konuma taşı';

  @override
  String positionLabel(int position, String targetName) {
    return '$position. konum: $targetName öğesinden önce';
  }

  @override
  String get positionLabelLast => 'Son konum';

  @override
  String get restoreHiddenSources => 'Silinen kaynakları geri yükle';

  @override
  String get addCustomNewsSource => 'Özel RSS kaynağı ekle';

  @override
  String get newsSourceName => 'Kaynak veya site adı';

  @override
  String get newsSourceUrlOrSearch =>
      'Web sitesi adresi, RSS akışı veya aranacak sözcük';

  @override
  String get deleteNewsSource => 'Kaldır';

  @override
  String get importRssSourcesFromOpml =>
      'RSS kaynaklarını OPML dosyasından içe aktar';

  @override
  String get exportRssSourcesToOpml =>
      'RSS kaynaklarını OPML dosyasına dışa aktar';

  @override
  String rssImportComplete(int count) {
    return 'İçe aktarılan RSS kaynakları: $count';
  }

  @override
  String rssImportError(Object error) {
    return 'RSS içe aktarma hatası: $error';
  }

  @override
  String get rssExportComplete => 'RSS kaynakları dışa aktarıldı';

  @override
  String rssExportError(Object error) {
    return 'RSS dışa aktarma hatası: $error';
  }

  @override
  String get articleTextSemantics => 'Makale metni';

  @override
  String get newsLanguage => 'Haber dili';

  @override
  String get loadingNews => 'Haberler yükleniyor';

  @override
  String error(Object error) {
    return 'Hata: $error';
  }

  @override
  String get noNewsFound => 'Haber bulunamadı';

  @override
  String get loadingArticle => 'Makale yükleniyor';

  @override
  String get noFullArticleFound =>
      'Makalenin tam metni mevcut değil. Akıştaki özeti gösteriliyor.';

  @override
  String get italian => 'İtalyanca';

  @override
  String get english => 'İngilizce';

  @override
  String get french => 'Fransızca';

  @override
  String get spanish => 'İspanyolca';

  @override
  String get german => 'Almanca';

  @override
  String get newsSource => 'Haber kaynağı';

  @override
  String get article => 'Makale';

  @override
  String get articlePreview => 'Makale önizlemesi';

  @override
  String get readFullArticle => 'Makalenin tamamını oku';

  @override
  String get extractingReaderArticleText =>
      'Metin, okuma modunda ayıklanıyor...';

  @override
  String get extractingVisibleArticleText =>
      'Sayfada görünen metin ayıklanıyor...';

  @override
  String source(String source) {
    return 'Kaynak: $source';
  }

  @override
  String get readyStatus => 'Hazır.';

  @override
  String get preparingEdgeTts =>
      'Edge TTS ile bloklar halinde okuma hazırlanıyor...';

  @override
  String get noTextToRead => 'Okunacak metin yok.';

  @override
  String chunkCreated(int index, int total) {
    return 'Toplam $total bloktan $index. blok oluşturuldu. Okunuyor...';
  }

  @override
  String playingChunk(int index, int total, int size) {
    return 'Toplam $total bloktan $index. blok oynatılıyor ($size bayt)...';
  }

  @override
  String readingFinished(int readyChunks, int totalChunks, String libraryPath) {
    return 'Okuma tamamlandı. Oluşturulan bloklar: $readyChunks/$totalChunks. Kitaplık: $libraryPath';
  }

  @override
  String get libraryNotSpecified => 'belirtilmedi';

  @override
  String get readingStopped => 'Okuma durduruldu.';

  @override
  String edgeTtsError(Object error) {
    return 'Edge TTS hatası: $error';
  }

  @override
  String audioChunksReady(int readyChunks, int totalChunks) {
    return 'Hazır ses blokları: $readyChunks / $totalChunks';
  }

  @override
  String get readingInProgress => 'Okunuyor...';

  @override
  String get readWithEdgeTts => 'Okumayı başlat';

  @override
  String get stopReading => 'Okumayı durdur';

  @override
  String get startReading => 'Okumayı başlat';

  @override
  String get resumeReading => 'Okumaya devam et';

  @override
  String get pauseReading => 'Okumayı duraklat';

  @override
  String get openOriginalArticle => 'Orijinal makaleyi aç';

  @override
  String get searchPodcasts => 'Podcast ara';

  @override
  String get podcastName => 'Podcast adı';

  @override
  String get podcastSearchHint => 'Örnek: teknoloji, tarih, podcast adı...';

  @override
  String get searchCountry => 'Arama ülkesi';

  @override
  String get browsePodcastCountries => 'Ülkeye göre göz at';

  @override
  String get podcastCountries => 'Podcast ülkeleri';

  @override
  String get podcastCategory => 'Podcast kategorisi';

  @override
  String get browsePodcastCategories => 'Kategorilere göz at';

  @override
  String get selectedPodcastCategory => 'Seçili kategori';

  @override
  String get selectedRecently => 'son seçim';

  @override
  String get podcastCategories => 'Podcast kategorileri';

  @override
  String get countryItaly => 'İtalya';

  @override
  String get countryUnitedStatesEnglish =>
      'Amerika Birleşik Devletleri / İngilizce';

  @override
  String get countryUnitedKingdom => 'Birleşik Krallık';

  @override
  String get countrySpain => 'İspanya';

  @override
  String get countryFrance => 'Fransa';

  @override
  String get searchInProgress => 'Aranıyor...';

  @override
  String get newsReadArticles => 'Okunan makaleler';

  @override
  String get weatherRecentCities => 'Son aranan şehirler';

  @override
  String podcastResultsFound(int count) {
    return '$count podcast bulundu';
  }

  @override
  String podcastSearchError(Object error) {
    return 'Podcast arama hatası: $error';
  }

  @override
  String subscribedTo(String title) {
    return 'Abone olundu: $title';
  }

  @override
  String subscriptionError(Object error) {
    return 'Abonelik hatası: $error';
  }

  @override
  String podcastSubscriptionError(Object error) {
    return 'Podcast abonelik hatası: $error';
  }

  @override
  String get searchResults => 'Arama sonuçları';

  @override
  String get podcastInfo => 'Podcast bilgileri';

  @override
  String get podcastQuickSubscribe => 'Hızlı abone ol';

  @override
  String get subscribe => 'Abone ol';

  @override
  String get openPodcast => 'Podcasti aç';

  @override
  String get viewEpisodes => 'Bölümleri görüntüle';

  @override
  String get podcastAuthor => 'Yazar';

  @override
  String get noPodcastDescription => 'Açıklama yok.';

  @override
  String get noPodcastResults => 'Podcast bulunamadı.';

  @override
  String get loadingPodcastInfo => 'Podcast bilgileri yükleniyor';

  @override
  String get podcastArtwork => 'Podcast kapak görseli';

  @override
  String get addFeedUrlManually => 'RSS akışı adresini elle ekle';

  @override
  String get podcastFeedUrl => 'Podcast RSS akışı adresi';

  @override
  String get subscribeFromUrl => 'Adresten abone ol';

  @override
  String get subscribedPodcasts => 'Abone olunan podcastler';

  @override
  String get noSubscribedPodcasts =>
      'Abone olunan podcast yok. Abone olmak için bir podcast arayın ve bir sonuca dokunun.';

  @override
  String get localAudioFiles => 'Yerel ses dosyaları';

  @override
  String get noLocalAudioFiles => 'Yerel ses dosyası bulunamadı.';

  @override
  String get importAudioFromITunes => 'Yerel ses dosyalarını içe aktar';

  @override
  String localAudioFilesFound(int count) {
    return 'Bulunan yerel ses dosyası sayısı: $count';
  }

  @override
  String get importPodcastsFromFile => 'Dosyadan podcastleri içe aktar';

  @override
  String get exportPodcastsToFile => 'Podcastleri OPML dosyasına dışa aktar';

  @override
  String podcastImportComplete(int count) {
    return 'İçe aktarılan podcast sayısı: $count';
  }

  @override
  String podcastImportError(Object error) {
    return 'Podcast içe aktarma hatası: $error';
  }

  @override
  String get podcastInvalidOpmlFile =>
      'Geçersiz dosya. Bir OPML veya XML dosyası seçin.';

  @override
  String get podcastExportComplete => 'Podcastler dışa aktarıldı';

  @override
  String podcastExportError(Object error) {
    return 'Podcast dışa aktarma hatası: $error';
  }

  @override
  String get loadingEpisodes => 'Bölümler yükleniyor';

  @override
  String get noAudioEpisodesFound => 'Akışta sesli bölüm bulunamadı.';

  @override
  String get episodes => 'Bölümler';

  @override
  String get episodeActions => 'Bölüm işlemleri';

  @override
  String downloaded(String path) {
    return 'İndirildi: $path';
  }

  @override
  String episodeError(Object error) {
    return 'Bölüm hatası: $error';
  }

  @override
  String get play => 'Oynat';

  @override
  String get pause => 'Duraklat';

  @override
  String get rewind15s => '15 sn geri sar';

  @override
  String get forward15s => '15 sn ileri sar';

  @override
  String get stop => 'Durdur';

  @override
  String get back => 'Geri';

  @override
  String get goToHome => 'Ana ekrana git';

  @override
  String get episodePlayer => 'Bölüm oynatıcısı';

  @override
  String nowPlayingTitle(String title) {
    return 'Şimdi oynatılıyor: $title';
  }

  @override
  String get loadingEpisodeAudio => 'Bölümün sesi yükleniyor';

  @override
  String get playbackPosition => 'Konum';

  @override
  String playbackPositionValue(String position, String duration) {
    return '$position, toplam süre $duration';
  }

  @override
  String get adjustVolume => 'Ses düzeyini ayarla';

  @override
  String volumeValue(int percentage) {
    return 'Ses düzeyi: %$percentage';
  }

  @override
  String get download => 'İndir';

  @override
  String get searchWikipedia => 'Vikipedi\'de ara';

  @override
  String get wikipediaLanguage => 'Vikipedi dili';

  @override
  String get search => 'Ara';

  @override
  String get wikipediaSearch => 'Vikipedi araması';

  @override
  String get wikipediaImporting => 'Vikipedi\'den içe aktarma';

  @override
  String get noWikipediaResults => 'Vikipedi\'de sonuç bulunamadı';

  @override
  String get wikipediaImportMode => 'İçe aktarma modu';

  @override
  String get wikipediaImportWholeArticle => 'Maddenin tamamı';

  @override
  String get documents => 'Belgeler';

  @override
  String get documentsHint => 'Belge kitaplığını aç';

  @override
  String get documentLibrary => 'Belge kitaplığı';

  @override
  String get addToLibrary => 'Kitaplığa ekle';

  @override
  String get documentImportSelectionMode =>
      'Tek bir belge mi, birden fazla belge mi seçmek istiyorsunuz?';

  @override
  String get documentImportSingle => 'Tek belge';

  @override
  String get documentImportMultiple => 'Birden fazla belge';

  @override
  String get noDocuments => 'Belge yok. Bir dosya ekleyin.';

  @override
  String get noDocumentsInLibrary => 'Kitaplıkta belge yok.';

  @override
  String get documentAdded => 'Belge eklendi';

  @override
  String get documentsAdded => 'Belgeler eklendi';

  @override
  String get importDocumentsFromITunes =>
      'iTunes / Apple Devices üzerinden belge içe aktar';

  @override
  String sharedDocumentsImportComplete(int count) {
    return 'iTunes / Apple Devices üzerinden içe aktarılan belgeler: $count';
  }

  @override
  String libraryLoadError(Object error) {
    return 'Kitaplık yükleme hatası: $error';
  }

  @override
  String fileOpenError(Object error) {
    return 'Dosya açma hatası: $error';
  }

  @override
  String get filePathUnavailable => 'Dosya yolu mevcut değil.';

  @override
  String fileInaccessible(String name) {
    return 'Dosyaya erişilemiyor: $name';
  }

  @override
  String documentAddError(Object error) {
    return 'Belge ekleme hatası: $error';
  }

  @override
  String documentRemoveError(Object error) {
    return 'Kaldırma hatası: $error';
  }

  @override
  String get noExportableTextFound => 'Dışa aktarılabilecek metin bulunamadı.';

  @override
  String get modifiedDocumentNoExportableText =>
      'Düzenlenen belgede dışa aktarılabilecek metin yok.';

  @override
  String get documentRemoved => 'Belge kaldırıldı';

  @override
  String get folderRemoved => 'Klasör kaldırıldı';

  @override
  String get removeFolder => 'Klasörü kaldır';

  @override
  String get removeDocument => 'Belgeyi kaldır';

  @override
  String get writeNewDocument => 'Yeni belge yaz';

  @override
  String get addDocumentToLibraryHint =>
      'Kitaplığa belge ekleyin. Cihazdaki dosyalara göz atın ve ekleyin.';

  @override
  String get documentTypeLabel => 'Belge';

  @override
  String get documentPosition => 'Belgedeki konum';

  @override
  String get documentRemainingLessThanOneMinute => '1 dakikadan az kaldı';

  @override
  String documentRemainingMinutes(int minutes) {
    return 'yaklaşık $minutes dakika kaldı';
  }

  @override
  String documentRemainingHours(int hours) {
    return 'yaklaşık $hours saat kaldı';
  }

  @override
  String documentRemainingHoursMinutes(int hours, int minutes) {
    return 'yaklaşık $hours saat $minutes dakika kaldı';
  }

  @override
  String get folderTypeLabel => 'Klasör';

  @override
  String documentAddedOn(String date) {
    return '$date tarihinde eklendi';
  }

  @override
  String documentTypeDescription(String extension) {
    return 'tür: $extension';
  }

  @override
  String get openFolderHint => 'Klasörü açmak için çift dokunun';

  @override
  String get openDocumentHint => 'Belgeyi açıp okumak için çift dokunun';

  @override
  String removeItem(String name) {
    return '$name öğesini kaldır';
  }

  @override
  String get removePodcast => 'Podcasti kaldır';

  @override
  String get podcastRemoved => 'Podcast kaldırıldı';

  @override
  String get documentPickerError => 'Dosya açılırken hata oluştu';

  @override
  String get readDocument => 'Belgeyi oku';

  @override
  String get documentReaderTitle => 'Belge okuyucu';

  @override
  String get documentReaderEditHint =>
      'Bir paragrafı düzenlemek için üzerine dokunun. Yer işareti eklemek için yukarı veya aşağı kaydırın.';

  @override
  String get goToDocumentStart => 'Belgenin başına git';

  @override
  String get goToDocumentEnd => 'Belgenin sonuna git';

  @override
  String get documentParagraphSelectionStartAction =>
      'Paragraf seçimini başlat';

  @override
  String get documentParagraphSelectionTapHint =>
      'Seçim modu etkin. Bu paragrafı seçmek veya seçimini kaldırmak için çift dokunun.';

  @override
  String get documentParagraphSelectionStarted =>
      'Seçim modu etkin. Paragraf seçildi. Diğer paragrafları seçmek için üzerlerine çift dokunun.';

  @override
  String documentParagraphSelectedAnnouncement(int count) {
    return 'Paragraf seçildi. Toplam seçilen: $count.';
  }

  @override
  String documentParagraphDeselectedAnnouncement(int count) {
    return 'Paragrafın seçimi kaldırıldı. Toplam seçilen: $count.';
  }

  @override
  String documentParagraphSelectionCount(int count) {
    return 'Seçilen: $count';
  }

  @override
  String get documentDeleteSelectedParagraphs => 'Seçili paragrafları sil';

  @override
  String documentDeleteSelectedParagraphsConfirmation(int count) {
    return 'Seçili paragraflar silinsin mi? Toplam: $count.';
  }

  @override
  String documentSelectedParagraphsDeleted(int count) {
    return 'Silinen paragraflar: $count.';
  }

  @override
  String get documentExitParagraphSelection => 'Paragraf seçiminden çık';

  @override
  String get documentParagraphSelectionExited => 'Seçim modu kapatıldı.';

  @override
  String get documentBookmarkHintSet =>
      'Yer işareti eklemek için yukarı veya aşağı kaydırın.';

  @override
  String get documentEditParagraphActionHint =>
      'Bu paragrafı düzenlemek için çift dokunun. ';

  @override
  String get documentBookmarkHintReplace =>
      'Mevcut yer işaretini kaldırmak ya da bu paragrafa taşımak için yukarı veya aşağı kaydırın.';

  @override
  String get documentSetBookmarkAction => 'Yeni yer işareti ekle';

  @override
  String get documentRemoveBookmarkAction => 'Yer işaretini kaldır';

  @override
  String get documentReplaceBookmarkAction =>
      'Yer işaretini kaldır ve yenisini ekle';

  @override
  String get searchInDocument => 'Belgede ara';

  @override
  String get documentIndex => 'İçindekiler';

  @override
  String get documentSearchFieldLabel => 'Aranacak metin';

  @override
  String get documentSearchFieldHint => 'Bulunacak sözcük veya ifade';

  @override
  String get documentSearchEmptyQuery => 'Aranacak metni girin.';

  @override
  String get documentSearchResultsTitle => 'Belgede arama sonuçları';

  @override
  String noDocumentSearchResults(String query) {
    return '$query için sonuç bulunamadı.';
  }

  @override
  String documentSearchResultParagraph(int number) {
    return '$number. paragraf';
  }

  @override
  String get edit => 'Düzenle';

  @override
  String get save => 'Kaydet';

  @override
  String get cancel => 'İptal';

  @override
  String get settingsReadingEngine => 'Okuma motoru';

  @override
  String get settingsEdgeTtsQuality => 'Edge TTS (yüksek kaliteli, çevrimiçi)';

  @override
  String get settingsSystemVoices => 'Sistem sesleri (VoiceOver / Google)';

  @override
  String get settingsNoSystemVoices => 'Kullanılabilir sistem sesi yok.';

  @override
  String get settingsDefaultVoiceHint => 'Varsayılan ses';

  @override
  String get settingsDefaultVoice => 'Varsayılan';

  @override
  String get settingsVoiceSpeed => 'Hız: ';

  @override
  String get settingsVoicePitch => 'Ses perdesi: ';

  @override
  String get settingsVoiceSpeedLabel => 'Okuma hızı';

  @override
  String get settingsVoicePitchLabel => 'Ses perdesi';

  @override
  String get settingsTestVoice => 'Sesi dene';

  @override
  String get settingsTestingVoice => 'Oynatılıyor...';

  @override
  String get settingsVoiceTestText => 'Bu, seçilen sesin bir denemesidir.';

  @override
  String settingsVoiceTestError(Object error) {
    return 'Ses denemesi hatası: $error';
  }

  @override
  String settingsVoiceSaveError(Object error) {
    return 'Metin okuma sesini kaydetme hatası: $error';
  }

  @override
  String get settingsUnsavedTitle => 'Kaydedilmemiş değişiklikler';

  @override
  String get settingsUnsavedMessage =>
      'Ayarlardan çıkmadan önce değişikliklerinizi kaydetmek istiyor musunuz?';

  @override
  String get settingsExitWithoutSaving => 'Kaydetmeden çık';

  @override
  String get settingsSystemLanguage => 'Sistem dili';

  @override
  String get settingsSystemVoice => 'Sistem sesi';

  @override
  String get settingsAutoBookmark => 'Otomatik olarak kaldığı yerden devam et';

  @override
  String get settingsDocumentBookmarkHint =>
      'Belgeleri okumaya kaldığınız yerden devam edin.';

  @override
  String get manageDocumentBookmarks => 'Belge yer imlerini yönet';

  @override
  String get settingsLandscapeVideoHint =>
      'Videoları yatay modda tam ekran göster.';

  @override
  String get settingsPodcastMediaSpeedHint =>
      'Medya dosyaları için oynatma hızı denetimini göster.';

  @override
  String get settingsAutoBookmarkHint =>
      'Belgeleri, podcastleri ve medyayı kaldığınız yerden sürdürün.';

  @override
  String get settingsDocumentSliderStep => 'Belge kaydırıcısının adım aralığı';

  @override
  String get settingsDocumentSliderStepHint =>
      'Yukarı veya aşağı kaydırdığınızda belge konumu kaydırıcısının ne kadar ilerleyeceğini belirler.';

  @override
  String get settingsReadingSleepTimer => 'Okuma uyku zamanlayıcısı';

  @override
  String get settingsReadingSleepTimerOff => 'Kapalı';

  @override
  String settingsReadingSleepTimerMinutes(int minutes) {
    return '$minutes dakika';
  }

  @override
  String get settingsReadingSleepTimerHint =>
      'Seçilen süre sonunda geçerli belgenin okunmasını otomatik olarak durdurur ve durulan yeri kaydeder. Geri sayım, bir belgeyi okumaya her başladığınızda yeniden başlar.';

  @override
  String get documentReadingSleepTimerStopped =>
      'Uyku zamanlayıcısı: okuma durduruldu ve kalınan yer kaydedildi.';

  @override
  String get settingsSeekStep => 'Medya için geri / ileri sarma aralığı';

  @override
  String get aiChatIntro => 'Ben Sonarpad AI. Size nasıl yardımcı olabilirim?';

  @override
  String get meteoTitle => 'Hava durumu';

  @override
  String get weatherCity => 'Şehir';

  @override
  String get weatherCityHint => 'Örnek: Roma';

  @override
  String get weatherCityNotFound => 'Şehir bulunamadı';

  @override
  String get weatherSearchError => 'Arama sırasında hata oluştu';

  @override
  String get weatherToday => 'Bugün';

  @override
  String get weatherCurrentSituation => 'Güncel durum';

  @override
  String get weatherTomorrow => 'Yarın';

  @override
  String get weatherChooseDay => 'Gün seç';

  @override
  String get tvRecordingChooseDay => 'Gün seç';

  @override
  String get weatherCurrentTemperature => 'Güncel sıcaklık';

  @override
  String get weatherMaxTemperature => 'En yüksek sıcaklık';

  @override
  String get weatherMinTemperature => 'En düşük sıcaklık';

  @override
  String get weatherPrecipitation => 'Yağış';

  @override
  String get weatherPrecipitationProbability => 'Yağış olasılığı';

  @override
  String get weatherWind => 'Rüzgâr';

  @override
  String get weatherRelativeHumidity => 'Bağıl nem';

  @override
  String get settingsSecretCode => 'Ek özellikler için Sonarpad kodu';

  @override
  String get settingsRequestCode => 'Geliştiriciden kod iste';

  @override
  String get settingsPasteCode => 'Kodu yapıştır';

  @override
  String get settingsCancel => 'İptal';

  @override
  String get settingsSend => 'Gönder';

  @override
  String get settingsFillFieldsCode =>
      'Kod istemek için tüm alanları doldurun.';

  @override
  String get settingsName => 'Ad';

  @override
  String get settingsSurname => 'Soyad';

  @override
  String get settingsEmail => 'E-posta';

  @override
  String get settingsOperatingSystem => 'İşletim sistemi';

  @override
  String settingsCodeRequestBody(
    String name,
    String surname,
    String email,
    String os,
  ) {
    return 'Ad: $name; Soyad: $surname; E-posta: $email; İşletim sistemi: $os';
  }

  @override
  String get settingsNameOptional => 'Ad (isteğe bağlı)';

  @override
  String get settingsMessageOptional => 'Mesaj (isteğe bağlı)';

  @override
  String get settingsVerifyCodeAndSave =>
      'Kod doğrulanıyor ve ayarlar kaydediliyor...';

  @override
  String get settingsViewSysLog => 'Sistem günlüğünü görüntüle';

  @override
  String settingsMailOpenError(Object error) {
    return 'E-posta açma hatası: $error';
  }

  @override
  String get ok => 'Tamam';

  @override
  String get yes => 'Evet';

  @override
  String get no => 'Hayır';

  @override
  String get invia => 'Gönder';

  @override
  String get saveArticle => 'Makaleyi kaydet';

  @override
  String get shareArticle => 'Makaleyi paylaş';

  @override
  String get shareArticleAsTxt => 'Makaleyi TXT olarak paylaş';

  @override
  String get articleSavedSuccess => 'Makale Belgeler klasörüne kaydedildi';

  @override
  String get annulla => 'İptal';

  @override
  String get compilaTuttiICampiPerRichiedereIlCodice =>
      'Kodu istemek için tüm alanları doldurun.';

  @override
  String get selectFolder => 'Klasör seç';

  @override
  String get shareOriginalFile => 'Özgün dosyayı paylaş';

  @override
  String get exportDocument => 'Belgeyi dışa aktar';

  @override
  String get exportFolderZip => 'Klasörü ZIP olarak dışa aktar';

  @override
  String get exportFormatPrompt =>
      'Belgeyi hangi biçimde dışa aktarmak istiyorsunuz?';

  @override
  String get textFormat => 'Metin (.txt)';

  @override
  String get pdfFormat => 'PDF (.pdf)';

  @override
  String get docxFormat => 'DOCX (.docx)';

  @override
  String get epubFormat => 'EPUB (.epub)';

  @override
  String get exportError => 'Dışa aktarma hatası';

  @override
  String get newFolder => 'Yeni klasör';

  @override
  String get folderNameHint => 'Klasör adı';

  @override
  String get create => 'Oluştur';

  @override
  String get createNewFolder => 'Yeni klasör oluştur';

  @override
  String get importExternalSources => 'Dış kaynaklardan içe aktar';

  @override
  String get importExternalSourcesTitle => 'Dış kaynaklar';

  @override
  String get importFromDropbox => 'Dropbox’tan belge içe aktar';

  @override
  String get importFromProjectGutenberg => 'Project Gutenberg’den içe aktar';

  @override
  String get projectGutenbergImportUnavailable =>
      'Project Gutenberg’den içe aktarma henüz kullanılamıyor.';

  @override
  String get importFromInternetArchive => 'Internet Archive’dan içe aktar';

  @override
  String get internetArchiveTitle => 'Internet Archive';

  @override
  String get internetArchiveSearchLabel => 'Ses kaydı ara';

  @override
  String get internetArchiveSourceLabel => 'Kaynak';

  @override
  String get internetArchiveOldTimeRadio => 'Eski radyo programları';

  @override
  String get internetArchiveSpeeches => 'Tarihî konuşmalar';

  @override
  String get internetArchiveLiveMusic => 'Canlı müzik arşivi';

  @override
  String get internetArchiveNoItemsFound => 'Ses kaydı bulunamadı.';

  @override
  String get saveAudioInDocuments => 'Ses dosyasını Belgeler klasörüne kaydet';

  @override
  String get audioSavedInDocuments =>
      'Ses dosyası Belgeler klasörüne kaydedildi.';

  @override
  String get noAudioTracksAvailable => 'Kullanılabilir ses parçası yok.';

  @override
  String get importFromLibriVox => 'LibriVox’tan içe aktar';

  @override
  String get gutenbergSearchLabel => 'Kitap veya yazar ara';

  @override
  String get sourceLanguageLabel => 'Dil';

  @override
  String get noGutenbergBooksFound => 'Kitap bulunamadı.';

  @override
  String get loadMore => 'Daha fazla yükle';

  @override
  String sourceLanguageValue(String language) {
    return 'Dil: $language';
  }

  @override
  String get gutenbergImportAndRead => 'İçe aktar ve oku';

  @override
  String get gutenbergImporting => 'İçe aktarılıyor...';

  @override
  String get librivoxSearchLabel => 'Sesli kitap ara';

  @override
  String get noLibrivoxAudiobooksFound => 'Sesli kitap bulunamadı.';

  @override
  String get librivoxAudiobookSaved =>
      'Sesli kitap Belgeler klasörüne kaydedildi.';

  @override
  String get librivoxSaveAudiobook => 'Sesli kitabı Belgeler klasörüne kaydet';

  @override
  String get librivoxSaving => 'Kaydediliyor...';

  @override
  String get librivoxNoAudioTracks => 'Kullanılabilir ses parçası yok.';

  @override
  String get librivoxNotTextExportable =>
      'LibriVox sesli kitapları metin olarak dışa aktarılamaz.';

  @override
  String sourceDurationValue(String duration) {
    return 'Süre: $duration';
  }

  @override
  String get importFromPoetryDb => 'PoetryDB’den içe aktar';

  @override
  String get poetryDbSearchLabel => 'Şiir ara';

  @override
  String get poetryDbSearchBy => 'Arama ölçütü';

  @override
  String get poetryDbSearchByTitle => 'Başlık';

  @override
  String get poetryDbSearchByAuthor => 'Yazar';

  @override
  String get poetryDbNoPoemsFound => 'Şiir bulunamadı.';

  @override
  String poetryDbLineCount(int count) {
    return '$count dize';
  }

  @override
  String get moveDocument => 'Belgeyi taşı';

  @override
  String get documentMoved => 'Başarıyla taşındı';

  @override
  String get outOfFolder => 'Klasörden çıkar';

  @override
  String get moveToAnotherFolder => 'Başka bir klasöre taşı...';

  @override
  String get ttsError => 'Metin okuma hatası';

  @override
  String get editParagraph => 'Paragrafı düzenle';

  @override
  String get editParagraphTextField => 'Paragrafı düzenlemek için metin alanı';

  @override
  String get editParagraphHint => 'Paragraf metnini düzenleyin';

  @override
  String get applyAndSave => 'Uygula ve kaydet';

  @override
  String get textEditedAndSaved =>
      'Metin düzenlendi ve geçerli belgeye kaydedildi.';

  @override
  String get saveError => 'Kaydetme sırasında hata oluştu';

  @override
  String get docSavedInLibrary => 'Belge kitaplığa kaydedildi';

  @override
  String get saveInLibrary => 'Kitaplığa kaydet';

  @override
  String get documentTextLabel => 'Belge metni';

  @override
  String get modifiedInSonarpad => 'Sonarpad’de düzenlendi';

  @override
  String get noTextAvailableForDocument => 'Bu belge için metin yok.';

  @override
  String bookmarkSet(int index) {
    return '$index. paragrafa yer işareti eklendi.';
  }

  @override
  String get bookmarkRemoved => 'Yer işareti kaldırıldı.';

  @override
  String get docEmpty => 'Belge boş';

  @override
  String get docSavedSuccessfully => 'Belge başarıyla kaydedildi!';

  @override
  String get writeDocument => 'Belge yaz';

  @override
  String get documentTitleOptional => 'Başlık (isteğe bağlı)';

  @override
  String get documentTitleHint => 'Örnek: Alışveriş listesi';

  @override
  String get documentTextField => 'Belge metni';

  @override
  String get documentTextHint => 'Buraya yazmaya başlayın...';

  @override
  String get newDocumentDefaultName => 'Yeni_Belge';

  @override
  String get saving => 'Kaydediliyor...';

  @override
  String get saveDocument => 'Belgeyi kaydet';

  @override
  String get addRssSource => 'RSS kaynağı ekle';

  @override
  String get add => 'Ekle';

  @override
  String get errorPrefix => 'Hata';

  @override
  String versionBuild(String version, String buildNumber) {
    return 'Sürüm $version (Derleme $buildNumber)';
  }

  @override
  String get whatIsNew => 'Yenilikler';

  @override
  String whatIsNewInVersion(String version) {
    return '$version sürümündeki yenilikler';
  }

  @override
  String changelogLoadError(Object error) {
    return 'Yenilikler yüklenirken hata oluştu: $error';
  }

  @override
  String get visitSonarpadSite => 'Sonarpad web sitesini ziyaret et';

  @override
  String visitSonarpadSiteWithUrl(String url) {
    return 'Sonarpad web sitesini ziyaret et: $url';
  }

  @override
  String get nowPlaying => 'Şimdi oynatılıyor';

  @override
  String openImportedDocument(String name) {
    return '“$name” açılsın mı?';
  }

  @override
  String get fileImported => 'Dosya içe aktarıldı';

  @override
  String importZipError(Object error) {
    return 'ZIP içe aktarma hatası: $error';
  }

  @override
  String get dropboxLoginPrompt =>
      'Belgelerinizi içe aktarmak için Dropbox’ta oturum açın.';

  @override
  String get loginToDropbox => 'Dropbox’ta oturum aç';

  @override
  String get logoutFromDropbox => 'Oturumu kapat';

  @override
  String get dropboxLoginFailed =>
      'Oturum açma başarısız oldu veya iptal edildi';

  @override
  String dropboxLoadFolderError(Object error) {
    return 'Klasör yükleme hatası: $error';
  }

  @override
  String dropboxImportError(Object error) {
    return 'İçe aktarma hatası: $error';
  }

  @override
  String get retry => 'Yeniden dene';

  @override
  String get goBack => 'Geri dön';

  @override
  String get noSupportedFilesInFolder => 'Bu klasörde desteklenen dosya yok.';

  @override
  String get articleNotFound => 'Makale bulunamadı.';

  @override
  String get errorOpening => 'Açılırken hata oluştu';

  @override
  String get recentSearches => 'Son aramalar';

  @override
  String get recentArticles => 'Son görüntülenen makaleler';

  @override
  String get clearHistory => 'Geçmişi temizle';

  @override
  String get confirmClearHistory =>
      'Son aramaların tümünü silmek istediğinizden emin misiniz?';

  @override
  String get clear => 'Temizle';

  @override
  String get noRecentSearches => 'Son arama yok.';

  @override
  String get logCopiedToClipboard => 'Günlük panoya kopyalandı';

  @override
  String get logCleared => 'Günlük temizlendi';

  @override
  String get parafarmacoDetailReadyAnnouncement =>
      'Ürün bilgileri yüklendi. Bölümleri seçmek için sağa kaydırın.';

  @override
  String get systemLog => 'Sistem günlüğü';

  @override
  String get clearSystemLog => 'Günlüğü temizle';

  @override
  String get copySystemLog => 'Günlüğü kopyala';

  @override
  String get sendLogToDeveloper => 'Rapor gönder';

  @override
  String get developerLogNameOptional => 'Ad (isteğe bağlı)';

  @override
  String get developerLogSend => 'Gönder';

  @override
  String get developerLogSending => 'Rapor gönderiliyor...';

  @override
  String get developerLogSent => 'Rapor geliştiriciye gönderildi.';

  @override
  String get developerLogSendFailed =>
      'Rapor gönderilemedi. Lütfen daha sonra yeniden deneyin.';

  @override
  String get donateWithPaypal => 'PayPal ile bağış yap';

  @override
  String get bankTransferTitle => 'Banka havalesi';

  @override
  String get enableVideo => 'Videoyu etkinleştir';

  @override
  String get calendar => 'Takvim';

  @override
  String get calendarHint =>
      'Takvimi, tatilleri, günün azizini ve hatırlatıcılarınızı görüntüleyin';

  @override
  String get saintOfTheDay => 'Günün azizi';

  @override
  String get quoteOfTheDay => 'Günün sözü';

  @override
  String get reminders => 'Hatırlatıcılar';

  @override
  String get addReminder => 'Hatırlatıcı ekle';

  @override
  String get removeReminder => 'Hatırlatıcıyı kaldır';

  @override
  String get noReminders => 'Hatırlatıcı yok';

  @override
  String get writeReminder => 'Hatırlatıcınızı buraya yazın...';

  @override
  String get saveReminder => 'Kaydet';

  @override
  String get cancelReminder => 'İptal';

  @override
  String get backToToday => 'Bugüne dön';

  @override
  String get calendarToday => 'Bugün';

  @override
  String get calendarTomorrow => 'Yarın';

  @override
  String get calendarYesterday => 'Dün';

  @override
  String get share => 'Paylaş';

  @override
  String get shareCalendarDayOptions => 'Paylaşım seçenekleri';

  @override
  String get shareCalendarDayOnly => 'Yalnızca günü paylaş';

  @override
  String get shareCalendarDayWithReminder => 'Günü ve hatırlatıcıyı paylaş';

  @override
  String get listenToAll => 'Tümünü dinle';

  @override
  String reminderSaved(int count) {
    return '$count hatırlatıcı';
  }

  @override
  String get audiodescriptionTitle => 'Rai sesli betimlemeleri';

  @override
  String get audiodescriptionRecent => 'Son eklenenler';

  @override
  String get audiodescriptionAll => 'Tüm sesli betimlemeler';

  @override
  String get audiodescriptionFilm => 'Filmler';

  @override
  String get audiodescriptionSearch => 'Rai sesli betimlemelerini ara';

  @override
  String get audiodescriptionLoading => 'Yükleniyor...';

  @override
  String get audiodescriptionError => 'Katalog yüklenirken hata oluştu';

  @override
  String get audiodescriptionEmpty => 'Öğe bulunamadı';

  @override
  String get radio => 'Radyo';

  @override
  String get radioHint =>
      'Radyo istasyonlarını arayın, yayınları dinleyin ve favorileri yönetin';

  @override
  String get radioTitle => 'Dünyadan radyo istasyonları';

  @override
  String get radioFavoritesButton => 'Favori radyo istasyonları';

  @override
  String get radioNoFavorites => 'Favori radyo istasyonu yok.';

  @override
  String get radioSearchText => 'Radyo istasyonu ara';

  @override
  String get radioSearchHint => 'Radyo istasyonu adı veya şehir...';

  @override
  String get radioLanguage => 'Dil';

  @override
  String get radioBrowseBy => 'Göz atma ölçütü';

  @override
  String get radioBrowseByLanguage => 'Dile göre göz at';

  @override
  String get radioBrowseByCountry => 'Ülkeye göre göz at';

  @override
  String get radioCountry => 'Ülke';

  @override
  String get radioGenre => 'Tür';

  @override
  String get radioActiveFilters => 'Etkin filtreler';

  @override
  String get radioResetFilters => 'Filtreleri sıfırla';

  @override
  String get radioFiltersReset => 'Filtreler sıfırlandı.';

  @override
  String get radioCity => 'Şehir';

  @override
  String get radioSearch => 'Ara';

  @override
  String get radioSearching => 'Radyo istasyonları yükleniyor...';

  @override
  String get radioSearchResults => 'Radyo arama sonuçları';

  @override
  String get radioNoResults => 'Radyo istasyonu bulunamadı.';

  @override
  String radioResultsFound(int count) {
    return '$count radyo istasyonu bulundu';
  }

  @override
  String radioSearchError(Object error) {
    return 'Radyo arama hatası: $error';
  }

  @override
  String radioNowPlaying(String name) {
    return 'Oynatılıyor: $name';
  }

  @override
  String radioPlayError(Object error) {
    return 'Radyo yayını hatası: $error';
  }

  @override
  String get radioAddFavorite => 'Favorilere ekle';

  @override
  String get radioRemoveFavorite => 'Favorilerden kaldır';

  @override
  String radioFavoriteAdded(String name) {
    return '$name favorilere eklendi.';
  }

  @override
  String radioFavoriteRemoved(String name) {
    return '$name favorilerden kaldırıldı.';
  }

  @override
  String get tvSearchFieldLabel => 'TV kanalı ara';

  @override
  String get tvSearchFieldHint => 'Kanal adı...';

  @override
  String get tvSearchButton => 'Ara';

  @override
  String get tvSearchResults => 'TV kanalı arama sonuçları';

  @override
  String get tvSearchEmptyQuery =>
      'Aramak istediğiniz TV kanalının adını girin.';

  @override
  String tvSearchNoResults(String query) {
    return '$query için TV kanalı bulunamadı.';
  }

  @override
  String get tvOpenChannelHint => 'TV kanalını oynatmak için dokunun';

  @override
  String tvNowOnAir(String title) {
    return 'Şu anda yayında: $title';
  }

  @override
  String get radioAddCommunity => 'Sonarpad topluluğuna radyo ekle';

  @override
  String get radioAddName => 'Radyo adı';

  @override
  String get radioAddUrl => 'Yayın adresi';

  @override
  String get radioAddSubmit => 'Doğrula ve ekle';

  @override
  String get radioAddMissingFields =>
      'Lütfen radyo adını ve yayın adresini girin.';

  @override
  String get radioCommunityAdded =>
      'Radyo Sonarpad topluluğuna başarıyla eklendi.';

  @override
  String radioCommunityAddError(Object error) {
    return 'Radyo ekleme hatası: $error';
  }

  @override
  String get radioPlay => 'Oynat';

  @override
  String get tvPreviousChannel => 'Önceki kanal';

  @override
  String get tvNextChannel => 'Sonraki kanal';

  @override
  String get tvPlayLive => 'Canlı yayını oynat';

  @override
  String get playAndRecord => 'Oynat ve kaydet';

  @override
  String get startRecording => 'Kaydı başlat';

  @override
  String get pauseRecording => 'Kaydı duraklat';

  @override
  String get resumeRecording => 'Kaydı sürdür';

  @override
  String get stopRecording => 'Kaydı durdur';

  @override
  String get recordings => 'Kayıtlar';

  @override
  String get recordingInProgressStatus => 'Kayıt devam ediyor';

  @override
  String get scheduledRecordingInProgressStatus =>
      'Planlanmış kayıt devam ediyor';

  @override
  String scheduledRecordingPendingStatus(Object dateTime) {
    return '$dateTime için planlandı';
  }

  @override
  String recordingCannotOpenBeforeScheduledStart(Object dateTime) {
    return 'Bu kayıt henüz başlamadı. Başlangıç zamanı: $dateTime.';
  }

  @override
  String get recordingCannotOpenWhileInProgress =>
      'Bu kayıt hâlâ devam ettiği için açılamaz.';

  @override
  String get blindLibrarySearchCatalog => 'Katalogda ara';

  @override
  String get selectRecordings => 'Kayıtları seç';

  @override
  String get selectAll => 'Tümünü seç';

  @override
  String get deselectAll => 'Tüm seçimleri kaldır';

  @override
  String selectionActionCount(String action, int count) {
    return '$action ($count)';
  }

  @override
  String deleteRecordingsConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kayıt kalıcı olarak silinsin mi?',
      one: 'Bir kayıt kalıcı olarak silinsin mi?',
    );
    return '$_temp0';
  }

  @override
  String get recordingDeleted => 'Kayıt silindi.';

  @override
  String get recordingsDeleted => 'Kayıtlar silindi.';

  @override
  String get noRecordings => 'Kayıt yok.';

  @override
  String get recordingStarted => 'Kayıt başladı.';

  @override
  String recordingSaved(Object path) {
    return 'Kayıt kaydedildi: $path';
  }

  @override
  String recordingError(Object error) {
    return 'Kayıt hatası: $error';
  }

  @override
  String get routeTitle => 'Rotalar';

  @override
  String get routeFrom => 'Başlangıç';

  @override
  String get routeTo => 'Varış';

  @override
  String get routeCountry => 'Ülke';

  @override
  String get routeCountryItaly => 'İtalya';

  @override
  String get routeCountryFrance => 'Fransa';

  @override
  String get routeCountrySpain => 'İspanya';

  @override
  String get routeCountryCzechRepublic => 'Çek Cumhuriyeti';

  @override
  String get routeVehicle => 'Ulaşım şekli';

  @override
  String get routeType => 'Tür';

  @override
  String get routeIncludeMunicipalities =>
      'Geçilen yerleşim yerlerini dahil et';

  @override
  String get routeWalking => 'Yürüyüş';

  @override
  String get routeCycling => 'Bisiklet';

  @override
  String get routeDriving => 'Otomobil';

  @override
  String get routeWheelchair => 'Tekerlekli sandalye';

  @override
  String get routeFastest => 'En hızlı';

  @override
  String get routeShortest => 'En kısa';

  @override
  String get routeCalculate => 'Rotayı hesapla';

  @override
  String get routeCalculating => 'Hesaplanıyor...';

  @override
  String get routeChooseFrom => 'Başlangıç noktasını seç';

  @override
  String get routeChooseTo => 'Varış noktasını seç';

  @override
  String get routeCancel => 'İptal';

  @override
  String get routeErrorMissingFields =>
      'Lütfen başlangıç ve varış noktalarını girin';

  @override
  String get routeErrorFromNotFound => 'Başlangıç adresi için sonuç bulunamadı';

  @override
  String get routeErrorToNotFound => 'Varış adresi için sonuç bulunamadı';

  @override
  String get routeResultsTitle => 'Kullanılabilir rotalar';

  @override
  String get routeDistance => 'Mesafe';

  @override
  String get routeDuration => 'Süre';

  @override
  String get routeNavigation => 'Yol tarifi ayrıntıları';

  @override
  String get routeStartMunicipality => 'Başlangıç yerleşim yeri';

  @override
  String get routeEnterMunicipality => 'Girdiğiniz yerleşim yeri:';

  @override
  String routeError(Object error) {
    return 'Hata: $error';
  }

  @override
  String get radioLanguageIt => 'İtalyanca';

  @override
  String get radioLanguageEn => 'İngilizce';

  @override
  String get radioLanguageDe => 'Almanca';

  @override
  String get radioLanguageCountryCh => 'İsviçre';

  @override
  String get radioLanguageEs => 'İspanyolca';

  @override
  String get radioLanguagePt => 'Portekizce';

  @override
  String get radioLanguageSv => 'İsveççe';

  @override
  String get radioLanguageVi => 'Vietnamca';

  @override
  String get radioLanguageCs => 'Çekçe';

  @override
  String get radioLanguagePl => 'Lehçe';

  @override
  String get radioLanguageFr => 'Fransızca';

  @override
  String get radioLanguageSr => 'Sırpça';

  @override
  String get radioLanguageUk => 'Ukraynaca';

  @override
  String get radioLanguageHi => 'Hintçe';

  @override
  String get radioLanguageLt => 'Litvanca';

  @override
  String get radioLanguageRu => 'Rusça';

  @override
  String get radioLanguageZh => 'Çince';

  @override
  String get radioCountryOptionIt => 'İtalya';

  @override
  String get radioCountryOptionUs => 'Amerika Birleşik Devletleri';

  @override
  String get radioCountryOptionGb => 'Birleşik Krallık';

  @override
  String get radioCountryOptionFr => 'Fransa';

  @override
  String get radioCountryOptionEs => 'İspanya';

  @override
  String get radioCountryOptionDe => 'Almanya';

  @override
  String get radioCountryOptionCh => 'İsviçre';

  @override
  String get radioCountryOptionAt => 'Avusturya';

  @override
  String get radioCountryOptionBe => 'Belçika';

  @override
  String get radioCountryOptionNl => 'Hollanda';

  @override
  String get radioCountryOptionPt => 'Portekiz';

  @override
  String get radioCountryOptionBr => 'Brezilya';

  @override
  String get radioCountryOptionAr => 'Arjantin';

  @override
  String get radioCountryOptionMx => 'Meksika';

  @override
  String get radioCountryOptionCa => 'Kanada';

  @override
  String get radioCountryOptionAu => 'Avustralya';

  @override
  String get radioCountryOptionIe => 'İrlanda';

  @override
  String get radioCountryOptionSe => 'İsveç';

  @override
  String get radioCountryOptionPl => 'Polonya';

  @override
  String get radioCountryOptionJp => 'Japonya';

  @override
  String get radioGenreOptionAll => 'Tüm türler';

  @override
  String get radioGenreOptionNews => 'Haberler';

  @override
  String get radioGenreOptionMusic => 'Müzik';

  @override
  String get radioGenreOptionSport => 'Spor';

  @override
  String get radioGenreOptionTalk => 'Sohbet ve analiz';

  @override
  String get radioGenreOptionPop => 'Pop';

  @override
  String get radioGenreOptionRock => 'Rock';

  @override
  String get radioGenreOptionClassical => 'Klasik müzik';

  @override
  String get radioGenreOptionJazz => 'Caz';

  @override
  String get radioGenreOptionDance => 'Dans';

  @override
  String get radioGenreOptionBlues => 'Blues';

  @override
  String get radioGenreOptionCountry => 'Country müziği';

  @override
  String get radioGenreOptionHiphop => 'Hip hop';

  @override
  String get radioGenreOptionElectronic => 'Elektronik';

  @override
  String get radioGenreOptionLatin => 'Latin müziği';

  @override
  String get radioGenreOptionReggae => 'Reggae';

  @override
  String get radioGenreOptionMetal => 'Metal';

  @override
  String get radioGenreOptionFolk => 'Halk müziği';

  @override
  String get radioGenreOptionReligion => 'Din';

  @override
  String get radioGenreOptionLocal => 'Yerel';

  @override
  String get radioGenreOptionCulture => 'Kültür';

  @override
  String get radioGenreOptionOldies => '70\'ler / 80\'ler / 90\'lar';

  @override
  String get radioGenreOptionKids => 'Çocuk';

  @override
  String get radioGenreOptionAmbient => 'Ambiyans müziği';

  @override
  String get radioCommunityLanguageItalian => 'İtalyanca';

  @override
  String get radioCommunityLanguageEnglish => 'İngilizce';

  @override
  String get radioCommunityLanguageSpanish => 'İspanyolca';

  @override
  String get radioCommunityLanguageFrench => 'Fransızca';

  @override
  String get radioCommunityLanguageGerman => 'Almanca';

  @override
  String get radioCommunityLanguagePortuguese => 'Portekizce';

  @override
  String get radioCommunityLanguageSwedish => 'İsveççe';

  @override
  String get radioCommunityLanguageVietnamese => 'Vietnamca';

  @override
  String get radioCommunityLanguageCzech => 'Çekçe';

  @override
  String get radioCommunityLanguagePolish => 'Lehçe';

  @override
  String get radioCommunityLanguageSerbian => 'Sırpça';

  @override
  String get radioCommunityLanguageUkrainian => 'Ukraynaca';

  @override
  String get radioCommunityLanguageLithuanian => 'Litvanca';

  @override
  String get radioCommunityLanguageRussian => 'Rusça';

  @override
  String get radioCommunityLanguageChinese => 'Çince';

  @override
  String get radioCommunityLanguageHindi => 'Hintçe';

  @override
  String routeDistanceMeters(int meters) {
    return '$meters m';
  }

  @override
  String routeDistanceKilometers(String kilometers) {
    return '$kilometers km';
  }

  @override
  String routeDurationMinutes(int minutes) {
    return '$minutes dk';
  }

  @override
  String routeDurationHoursMinutes(int hours, int minutes) {
    return '$hours sa $minutes dk';
  }

  @override
  String get cinemaTitle => 'Vizyondaki filmler';

  @override
  String get cinemaNoMovies => 'Şu anda film bulunamadı.';

  @override
  String get cinemaError => 'Filmler yüklenirken hata oluştu.';

  @override
  String cinemaReleased(String date) {
    return 'Vizyona giriş tarihi: $date';
  }

  @override
  String get cinemaOverviewLabel => 'Konu:';

  @override
  String get cinemaUpcomingReleases => 'Yakında gösterime girecekler';

  @override
  String cinemaWillRelease(String date) {
    return 'Gösterime gireceği tarih: $date';
  }

  @override
  String get cinemaOpenTrailer => 'Fragmanı aç';

  @override
  String get concertsArtist => 'Sanatçı, takım veya etkinlik';

  @override
  String get concertsAllCities => 'Katalogdaki tüm şehirler için boş bırakın';

  @override
  String get concertsDates => 'Tarihe göre filtrele';

  @override
  String get concertsFrom => 'Başlangıç';

  @override
  String get concertsTo => 'Bitiş';

  @override
  String get concertsDay => 'Gün';

  @override
  String get concertsMonth => 'Ay';

  @override
  String get concertsYear => 'Yıl';

  @override
  String get concertsQueryRequired =>
      'Bu katalogdaki tüm etkinlikleri aramak için bir şehir veya etkinlik adı girin ya da kategori seçin.';

  @override
  String get concertsCategory => 'Kategori';

  @override
  String get concertsAllEvents => 'Tüm etkinlikler';

  @override
  String get concertsTitle => 'Konser ve etkinlik arama';

  @override
  String get concertsSearchHint => 'Bir şehir girin (ör. İstanbul, Ankara)';

  @override
  String get concertsSearchLabel => 'Şehre göre konser ara';

  @override
  String get concertsSearchTooltip => 'Ara';

  @override
  String get concertsInitialText =>
      'Ülke, yurt dışındaki etkinlikleri de içerebilen yerel Eventim/TicketOne kataloğunu seçer. Satın alma satıcının sitesinde devam eder; hesap gerekebilir.';

  @override
  String get concertsEmpty => 'Bu filtrelere uygun konser bulunamadı.';

  @override
  String get concertsVenue => 'Konser mekânı:';

  @override
  String get concertsBuyTickets => 'Satıcının sitesini aç';

  @override
  String get podcastPlayedEpisodes => 'Dinlenen bölümler';

  @override
  String get podcastSelectDate => 'Tarih seç';

  @override
  String get podcastNoDatesAvailable => 'Bu bölümler için tarih bilgisi yok.';

  @override
  String get podcastChapters => 'Bölüm başlıkları';

  @override
  String get podcastChaptersUnavailable =>
      'Bu bölüm için bölüm başlıkları yok.';

  @override
  String get podcastUnplayed => 'Dinlenmeyen bölümler';

  @override
  String get routeReadAction => 'Rotayı oku';

  @override
  String get routeSaveAction => 'Belgelere kaydet';

  @override
  String get routeOpenAction => 'Rotayı aç';

  @override
  String get routeAppleMapsAction => 'Haritalar';

  @override
  String get routeGoogleMapsAction => 'Google Haritalar';

  @override
  String get routeOpenError => 'Navigasyon uygulaması açılamadı.';

  @override
  String get routeSaveSuccess => 'Rota belgelere kaydedildi';

  @override
  String get deleteItem => 'Sil';

  @override
  String get audiobookMp3Format => 'MP3 sesli kitap (.mp3)';

  @override
  String get audiobookM4bFormat => 'M4B sesli kitap (.m4b)';

  @override
  String get exportCompleteTitle => 'Dışa aktarma tamamlandı';

  @override
  String get exportCompleteMessage =>
      'Dosya başarıyla oluşturuldu. Sonarpad’e kaydetmek mi, yoksa paylaşmak mı istiyorsunuz?';

  @override
  String get saveInSonarpad => 'Sonarpad’e kaydet';

  @override
  String get exportSavedInSonarpad =>
      'Dosya Sonarpad Belgeler klasörüne kaydedildi.';

  @override
  String get audiobookResumeTitle => 'Sesli kitap oluşturma işlemi kesildi';

  @override
  String audiobookResumeMessage(int percent) {
    return 'Sesin %$percent kadarı oluşturuldu. İlk ayarlarla devam etmek ister misiniz?';
  }

  @override
  String get audiobookRestart => 'Baştan başla';

  @override
  String get audiobookAnnouncement => 'Her parçanın başında duyuru';

  @override
  String get audiobookAnnouncementNone => 'Duyuru yok';

  @override
  String get audiobookAnnouncementTitle => 'Kitap başlığı';

  @override
  String get audiobookAnnouncementTitleNumber =>
      'Kitap başlığı + parça numarası';

  @override
  String get audiobookAnnouncementFileName => 'Dosya adı';

  @override
  String get audiobookAnnouncementFileNameNumber =>
      'Dosya adı + parça numarası';

  @override
  String audiobookAnnouncePart(String label, int number) {
    return '$label, $number. parça';
  }

  @override
  String get audiobookSplit => 'Sesli kitabı böl';

  @override
  String audiobookPartCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bölüm',
      one: '1 bölüm',
      zero: 'Bölme',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPartsReady =>
      'Sesli kitabın tüm bölümlerini birlikte kaydedebilir veya paylaşabilirsiniz.';

  @override
  String get audiobookExportProgressTitle => 'Sesli kitap oluşturuluyor';

  @override
  String get audiobookExportPreparing => 'Sesli kitap hazırlanıyor...';

  @override
  String get audiobookExportGeneratingAudio => 'Ses oluşturuluyor';

  @override
  String get audiobookExportConvertingAudio =>
      'Ses dosyasının son dönüştürme işlemi yapılıyor...';

  @override
  String get audiobookExportFinalizing => 'Tamamlanıyor...';

  @override
  String get routeRecentRoutes => 'Son rotalar';

  @override
  String get routeRecentRoutesEmpty => 'Son kullanılan rota yok';

  @override
  String routeNavigationFromTo(Object from, Object to, Object date) {
    return 'Yol tarifi ayrıntıları. Başlangıç: $from. Varış: $to - $date';
  }

  @override
  String get sortPodcastsAlphabetically => 'Podcastleri alfabetik sırala';

  @override
  String get sortRadioFavoritesAlphabetically =>
      'Favorileri alfabetik olarak sırala';

  @override
  String get podcastsSortedAlphabetically =>
      'Podcastler alfabetik olarak sıralandı.';

  @override
  String get radioFavoritesSortedAlphabetically =>
      'Favori radyolar alfabetik olarak sıralandı.';

  @override
  String get settingsIncludeFootnotesInText => 'Dipnotları metne dahil et';

  @override
  String get settingsIncludeFootnotesInTextHint =>
      'Desteklenen EPUB kitaplarında her notu, ona atıfta bulunan paragrafın hemen ardından gösterir.';

  @override
  String get documentFootnoteLabel => 'Dipnot';

  @override
  String get settingsMultipleDocumentBookmarks =>
      'Belgelerde birden fazla yer işaretine izin ver';

  @override
  String get settingsMultipleDocumentBookmarksHint =>
      'Devre dışı bırakıldığında her belgede tek bir yer işareti tutulur. Etkinleştirildiğinde aynı belgeye birden fazla yer işareti kaydedebilirsiniz.';

  @override
  String get documentGoToBookmarkAction => 'Yer işaretine git';

  @override
  String get documentChooseBookmarkTitle => 'Yer işareti seç';

  @override
  String get documentDeleteBookmarkAction => 'Yer işaretini sil';

  @override
  String get documentKeepBookmarkTitle =>
      'Hangi yer işaretini tutmak istiyorsunuz?';

  @override
  String get documentKeepBookmarkMessage =>
      'Birden fazla yer işareti kullanımı devre dışı. Tutmak istediğiniz yer işaretini seçin; diğerleri silinecek.';

  @override
  String documentBookmarkChoiceLabel(int order, int paragraph) {
    return '$order. yer işareti, $paragraph. paragraf';
  }

  @override
  String documentBookmarkChoiceLabelWithPreview(
    int order,
    int paragraph,
    String preview,
  ) {
    return '$order. yer işareti, $paragraph. paragraf. $preview';
  }

  @override
  String get settingsSonarTubePlayerActions =>
      'SonarTube düğmeleri ve davranışı';

  @override
  String get settingsSonarTubeAutoplay => 'Otomatik oynatma';

  @override
  String get settingsSonarTubeAutoplayHint =>
      'Bir video veya parça sona erdiğinde SonarTube, varsa sıradakini otomatik olarak oynatır.';

  @override
  String get settingsVideoLandscapeFullscreen => 'Yatay yönde tam ekran video';

  @override
  String get settingsVideoLandscapeFullscreenHint =>
      'Videoyu etkinleştirdiğinizde yatay yönde tam ekran olarak gösterilir. Yalnızca ses yayını yapan radyolar etkilenmez.';

  @override
  String get settingsPodcastCacheTitle => 'Podcast önbelleği';

  @override
  String get settingsPodcastCacheHint =>
      'Yalnızca geçici podcast dosyalarını temizler. Abonelikler, geçmiş ve içe aktarılan ses dosyaları korunur.';

  @override
  String settingsPodcastCacheSize(String size) {
    return 'Kullanılan alan: $size';
  }

  @override
  String get clearPodcastCache => 'Podcast önbelleğini temizle';

  @override
  String get confirmClearPodcastCacheTitle =>
      'Podcast önbelleği temizlensin mi?';

  @override
  String get confirmClearPodcastCacheMessage =>
      'Geçici podcast dosyaları silinecek. Abonelikler ve bölüm geçmişi kaldırılmayacak.';

  @override
  String podcastCacheCleared(String size) {
    return 'Podcast önbelleği temizlendi: $size alan boşaltıldı.';
  }

  @override
  String get podcastCacheEmpty => 'Podcast önbelleği zaten boş.';

  @override
  String get pharmacyFeatureTitle =>
      'İlaçlar, ilaç dışı eczane ürünleri ve takviyeler';

  @override
  String get pharmacyProductsSectionTitle =>
      'İlaç dışı eczane ürünleri ve takviyeler';

  @override
  String get pharmacyProductsLoadingTitle =>
      'İlaç dışı eczane ürünleri ve takviyeler aranıyor...';

  @override
  String get pharmacyProductsErrorTitle =>
      'İlaç dışı eczane ürünleri ve takviyeler aranırken hata oluştu';

  @override
  String get pharmacyProductsNoResultsTitle =>
      'İlaç dışı eczane ürünü veya takviye bulunamadı';

  @override
  String get mediaCutterTitle => 'Medya dosyasını kes';

  @override
  String get mediaCutterInstruction1 =>
      'Bir ses veya video dosyası açın, oynatın ve kesmek istediğiniz noktaya gidin.';

  @override
  String get mediaCutterInstruction2 =>
      'Oynatmayı duraklatın ve Böl düğmesine basın. Ardından Kaydedilecek parçalar bölümünden istemediğiniz parçaları silin ve Kaydet düğmesine basın.';

  @override
  String get mediaCutterOpenFile => 'Medya dosyası aç';

  @override
  String mediaCutterSelectedFile(String fileName) {
    return 'Seçilen dosya: $fileName';
  }

  @override
  String get mediaCutterPosition => 'Kesim konumu';

  @override
  String get mediaCutterPositionHint => 'Birer saniye ileri veya geri gidin.';

  @override
  String get mediaCutterHideVideoPreview => 'Videoyu gizle';

  @override
  String get mediaCutterVideoRotation => 'Video döndürme';

  @override
  String get mediaCutterVideoRotationNone => 'Döndürme yok';

  @override
  String get mediaCutterVideoRotationRight => 'Sağa döndür';

  @override
  String get mediaCutterVideoRotationLeft => 'Sola döndür';

  @override
  String get mediaCutterVideoRotationUpsideDown => '180 derece döndür';

  @override
  String get mediaCutterVideoPreview => 'Video önizlemesi';

  @override
  String get mediaCutterSplit => 'Böl';

  @override
  String get mediaCutterPartsTitle => 'Kaydedilecek parçalar';

  @override
  String get mediaCutterPartsHint =>
      'Bir parçayı dinlemek için üzerine dokunun. Silinen parçalar listeden kaldırılır, oynatma sırasında atlanır ve kaydedilmez. Efektler, yalnızca medya dosyası kaydedilirken parçanın tamamına uygulanır.';

  @override
  String mediaCutterPartLabel(int index) {
    return '$index. parça';
  }

  @override
  String mediaCutterPartRange(String start, String end) {
    return '$start ile $end arası';
  }

  @override
  String get mediaCutterSave => 'Kaydet';

  @override
  String get mediaCutterReady => 'Hazır.';

  @override
  String get mediaCutterUnsavedExitTitle => 'Kaydedilmemiş dosya';

  @override
  String get mediaCutterUnsavedExitMessage =>
      'Dosya kaydedilmedi. Çıkmak istediğinizden emin misiniz?';

  @override
  String get mediaCutterNoFile => 'Önce bir medya dosyası açın.';

  @override
  String get mediaCutterInvalidSplitPoint =>
      'Dosyanın başlangıcı veya sonu dışında bir nokta seçin.';

  @override
  String get mediaCutterSplitAlreadyExists => 'Bu noktada zaten bir bölme var.';

  @override
  String mediaCutterSplitAdded(String position) {
    return '$position konumuna bölme eklendi.';
  }

  @override
  String get mediaCutterSaving => 'İşleniyor...';

  @override
  String mediaCutterSaved(String fileName) {
    return 'Dosya kaydedildi: $fileName';
  }

  @override
  String mediaCutterLoadFailed(Object error) {
    return 'Dosya açılamadı: $error';
  }

  @override
  String mediaCutterSaveFailed(Object error) {
    return 'Kaydedilemedi: $error';
  }

  @override
  String get mediaCutterNoPartsToSave =>
      'Kaydetmek için en az bir parçayı tutun.';

  @override
  String get mediaCutterRestoreDeletedPart => 'Silinen parçayı geri yükle';

  @override
  String get mediaCutterNoDeletedParts => 'Geri yüklenecek silinmiş parça yok.';

  @override
  String get mediaCutterPartDeleteAction => 'Sil';

  @override
  String get mediaCutterPartTapHint =>
      'Bu parçayı önizlemek için iki kez dokunun. Parçayı düzenle, Sil veya Efektleri ayarla eylemlerini kullanın.';

  @override
  String mediaCutterPartDeleted(String start, String end) {
    return '$start ile $end arasındaki parça silindi.';
  }

  @override
  String mediaCutterPartRestored(String start, String end) {
    return '$start ile $end arasındaki parça geri yüklendi.';
  }

  @override
  String get mediaCutterPartEffectsAction => 'Efektleri ayarla';

  @override
  String get mediaCutterPartEditAction => 'Parçayı düzenle';

  @override
  String get mediaCutterPartEditDescription =>
      'Parçanın başlangıcını veya sonunu 1 saniye kaydırın, ardından düzenlenen parçayı dinleyin.';

  @override
  String mediaCutterPartAdjusted(String start, String end) {
    return 'Parça aralığı $start - $end olarak değiştirildi.';
  }

  @override
  String get mediaCutterPartEffectsTitle => 'Parça efektleri';

  @override
  String get mediaCutterPartEffectsDescription =>
      'Ses düzeyini ve efekti yalnızca bu parça için ayarlayın.';

  @override
  String get mediaCutterPartVolumeLabel => 'Parçanın ses düzeyi';

  @override
  String mediaCutterPartVolumeValue(int percent) {
    return 'Parçanın ses düzeyi: %$percent';
  }

  @override
  String get mediaCutterPartEffect => 'Ses efekti';

  @override
  String get mediaCutterPartEffectNone => 'Efekt yok';

  @override
  String get mediaCutterPartEffectEcho => 'Hafif yankı';

  @override
  String get mediaCutterPartEffectEchoRoom => 'Oda yankısı';

  @override
  String get mediaCutterPartEffectEchoChamber => 'Yankı odası';

  @override
  String get mediaCutterPartEffectEchoCathedral => 'Katedral yankısı';

  @override
  String get mediaCutterPartEffectLargeRoom => 'Büyük oda';

  @override
  String get mediaCutterPartEffectSmallRoom => 'Küçük oda';

  @override
  String get mediaCutterPartEffectBathroom => 'Banyo';

  @override
  String get mediaCutterPartEffectTunnel => 'Tünel';

  @override
  String get mediaCutterPartEffectRepeatEcho => 'Tekrarlayan yankı';

  @override
  String get mediaCutterPartEffectCorridor => 'Koridor';

  @override
  String get mediaCutterPartEffectDelay => 'Gecikme';

  @override
  String get mediaCutterPartEffectReverb => 'Hafif yankılanma';

  @override
  String get mediaCutterPartEffectChorus => 'Koro';

  @override
  String get mediaCutterPartEffectPitchLow => 'Kalın ses';

  @override
  String get mediaCutterPartEffectPitchVeryLow => 'Çok kalın ses';

  @override
  String get mediaCutterPartEffectPitchHigh => 'İnce ses';

  @override
  String get mediaCutterPartEffectPitchVeryHigh => 'Çok ince ses';

  @override
  String get mediaCutterPartEffectRobot => 'Robot sesi';

  @override
  String get mediaCutterPartEffectSuperRobot => 'Süper robot';

  @override
  String get mediaCutterPartEffectHelicopter => 'Helikopter';

  @override
  String get mediaCutterPartEffectAlien => 'Uzaylı vibratosu';

  @override
  String get mediaCutterPartEffectBrightVoice => 'Berrak ses';

  @override
  String get mediaCutterPartEffectDarkVoice => 'Koyu ses';

  @override
  String get mediaCutterPartEffectGhost => 'Hayalet';

  @override
  String get mediaCutterPartEffectTelephone => 'Telefon';

  @override
  String get mediaCutterPartEffectOldRadio => 'Eski radyo';

  @override
  String get mediaCutterPartEffectMegaphone => 'Megafon';

  @override
  String get mediaCutterPartEffectUnderwater => 'Su altı';

  @override
  String get mediaCutterPartEffectMonster => 'Canavar';

  @override
  String get mediaCutterPartEffectChipmunk => 'Sincap sesi';

  @override
  String get mediaCutterPartEffectDream => 'Rüya';

  @override
  String get mediaCutterPartEffectDistortion => 'Distorsiyon';

  @override
  String get mediaCutterPartEffectLoFi => 'Lo-fi';

  @override
  String get mediaCutterPartEffectReverseEcho => 'Ters yankı';

  @override
  String get mediaCutterPartEffectFadeIn => 'Sesi yavaşça artır';

  @override
  String get mediaCutterPartEffectFadeOut => 'Sesi yavaşça azalt';

  @override
  String get mediaCutterPartEffectAmountLabel => 'Efekt yoğunluğu';

  @override
  String mediaCutterPartEffectAmountValue(int percent) {
    return 'Efekt yoğunluğu: %$percent';
  }

  @override
  String get mediaCutterPartPreviewAction => 'Önizle';

  @override
  String get mediaCutterPartEffectsSavedOnly =>
      'Önizlemede seçilen ses düzeyi kullanılır. Ses efektleri kaydetme sırasında uygulanır.';

  @override
  String mediaCutterPartEffectsApplied(String start, String end) {
    return '$start ile $end arasındaki parçanın efektleri güncellendi.';
  }

  @override
  String mediaCutterPartEffectsSummary(int percent, String effect) {
    return 'Ses düzeyi %$percent, efekt $effect';
  }

  @override
  String get mediaCutterGuidedModeTitle => 'Rehberli kesim';

  @override
  String get mediaCutterGuidedModeDescription =>
      'Yeni başlayanlar için uygundur. Başlangıç ve bitiş noktalarını seçin, kesimi dinleyin ve uygulayın.';

  @override
  String get mediaCutterAdvancedModeTitle => 'Gelişmiş kesim';

  @override
  String get mediaCutterAdvancedModeDescription =>
      'Yaygın medya düzenleme programlarından esinlenmiştir. Bir medya dosyasını birkaç parçaya bölmenizi ve istemediğiniz parçaları silmenizi sağlar.';

  @override
  String get mediaCutterChangeCutMode => 'Kesim türünü değiştir';

  @override
  String get mediaCutterGuidedSetStart => 'Kesim başlangıcı';

  @override
  String get mediaCutterGuidedSetEnd => 'Kesim bitişi';

  @override
  String get mediaCutterGuidedApplyCut => 'Kesimi uygula';

  @override
  String get mediaCutterGuidedListenCut => 'Kesimi dinle';

  @override
  String get mediaCutterGuidedModifyCut => 'Kesimi düzenle';

  @override
  String get mediaCutterGuidedMoveStartBackOneSecond =>
      'Kesim başlangıcını 1 saniye geri taşı';

  @override
  String get mediaCutterGuidedMoveStartForwardOneSecond =>
      'Kesim başlangıcını 1 saniye ileri taşı';

  @override
  String get mediaCutterGuidedMoveEndBackOneSecond =>
      'Kesim bitişini 1 saniye geri taşı';

  @override
  String get mediaCutterGuidedMoveEndForwardOneSecond =>
      'Kesim bitişini 1 saniye ileri taşı';

  @override
  String get mediaCutterCutEditPrecisionLabel => 'Kesim düzenleme hassasiyeti';

  @override
  String mediaCutterCutEditPrecisionValue(String value) {
    return 'Kesim düzenleme hassasiyeti: $value';
  }

  @override
  String get mediaCutterCutEditStepOneSecond => '1 saniye';

  @override
  String get mediaCutterCutEditStepHalfSecond => '0,5 saniye';

  @override
  String get mediaCutterCutEditStepQuarterSecond => '0,25 saniye';

  @override
  String get mediaCutterCutEditStepTenthSecond => '0,10 saniye';

  @override
  String mediaCutterMoveStartBackBy(String value) {
    return 'Kesim başlangıcını $value geri taşı';
  }

  @override
  String mediaCutterMoveStartForwardBy(String value) {
    return 'Kesim başlangıcını $value ileri taşı';
  }

  @override
  String mediaCutterMoveEndBackBy(String value) {
    return 'Kesim bitişini $value geri taşı';
  }

  @override
  String mediaCutterMoveEndForwardBy(String value) {
    return 'Kesim bitişini $value ileri taşı';
  }

  @override
  String mediaCutterGuidedCutAdjusted(String start, String end) {
    return 'Kesim aralığı $start - $end olarak değiştirildi.';
  }

  @override
  String get mediaCutterGuidedNoCut => 'Kesim yok';

  @override
  String get mediaCutterGuidedEffectsAction => 'Dosya efektlerini ayarla';

  @override
  String get mediaCutterGuidedEffectsDescription =>
      'Oluşan dosyanın tamamının ses düzeyini ve efektlerini ayarlayın.';

  @override
  String get mediaCutterGuidedFileTapHint =>
      'Oluşan dosyayı oynatmak için iki kez dokunun. Dosyanın tamamına efekt uygulamak için Dosya efektlerini ayarla seçeneğini kullanın.';

  @override
  String mediaCutterGuidedStartSet(String start) {
    return 'Kesim başlangıcı $start olarak ayarlandı.';
  }

  @override
  String mediaCutterGuidedEndSet(String start, String end) {
    return 'Kesim bitişi $end olarak ayarlandı. Kesim aralığı: $start - $end.';
  }

  @override
  String mediaCutterGuidedCutApplied(String start, String end) {
    return 'Kesim, $start - $end aralığına uygulandı.';
  }

  @override
  String get mediaCutterGuidedNeedStartEnd =>
      'Önce kesimin başlangıcını ve bitişini ayarlayın.';

  @override
  String mediaCutterGuidedCutSummary(String start, String end) {
    return 'Kesim aralığı: $start - $end';
  }

  @override
  String mediaCutterGuidedMultipleCutSummary(int count, String cuts) {
    return '$count kesim: $cuts';
  }

  @override
  String get mediaCutterGuidedPendingCutExitMessage =>
      'Uygulanmamış bir rehberli kesiminiz var. Bu kesimi kaydetmeden çıkmak istiyor musunuz?';

  @override
  String mediaCutterSplitAddedAnnouncement(int partNumber) {
    return 'Bölme noktası eklendi. $partNumber. parça eklendi.';
  }

  @override
  String get newsAddCommunitySource =>
      'Sonarpad topluluğuna haber kaynağı ekle';

  @override
  String get newsBrowseCommunitySources => 'Topluluğun haber kaynakları';

  @override
  String get newsAddCommunityInstructions =>
      'Haber kaynağının adını ve RSS akışının veya web sitesinin URL\'sini girin. Sonarpad seçilen haber dilini kullanır. Bir web sitesi girerseniz RSS akışını otomatik olarak bulmaya çalışır.';

  @override
  String get newsCommunitySourceName => 'Kaynak adı';

  @override
  String get newsCommunitySourceUrl =>
      'RSS akışının veya web sitesinin URL\'si';

  @override
  String get newsCommunitySubmit => 'Kontrol et ve ekle';

  @override
  String get newsCommunityChecking =>
      'Akış veya web sitesi kontrol ediliyor...';

  @override
  String get newsCommunityMissingFields =>
      'Kaynak adını ve akışın veya web sitesinin URL\'sini girin.';

  @override
  String get newsCommunityAdded =>
      'Haber kaynağı Sonarpad topluluğuna başarıyla eklendi.';

  @override
  String newsCommunityAddError(Object error) {
    return 'Haber kaynağı eklenirken hata oluştu: $error';
  }

  @override
  String newsCommunitySelectedLanguage(Object language) {
    return 'Seçilen dil: $language';
  }

  @override
  String get newsCommunitySourcesTitle => 'Topluluğun haber kaynakları';

  @override
  String get searchDocuments => 'Belge ara';

  @override
  String get searchSonarpadCommunitySources =>
      'Sonarpad topluluğunun haber kaynaklarını ara';

  @override
  String get newsCommunitySourcesEmpty =>
      'Bu dilde topluluğa ait haber kaynağı yok.';

  @override
  String newsCommunitySourcesError(Object error) {
    return 'Topluluğun haber kaynakları yüklenirken hata oluştu: $error';
  }

  @override
  String newsCommunitySourceAddedToLibrary(Object name) {
    return '$name haber kitaplığınıza eklendi.';
  }

  @override
  String newsCommunityAddToLibraryError(Object error) {
    return 'Kitaplığa eklenirken hata oluştu: $error';
  }

  @override
  String get newsCommunitySourceTapHint =>
      'Haber kitaplığınıza eklemek için dokunun.';

  @override
  String get developerModeEnabled => 'Geliştirici modu etkinleştirildi.';

  @override
  String get developerModeDisabled => 'Geliştirici modu devre dışı bırakıldı.';

  @override
  String get developerSectionTitle => 'Geliştirici';

  @override
  String get developerUseExperimentalFlutterRenderer =>
      'Deneysel Flutter görüntüleme motorunu kullan';

  @override
  String get developerUseExperimentalFlutterRendererHint =>
      'VoiceOver davranışını yalnızca Flutter kullanılan durumla karşılaştırmak için UIKit\'i geçici olarak devre dışı bırakır.';

  @override
  String get letterJumpSelectLetter => 'Harf seç';

  @override
  String get letterJumpSelected => 'seçili';

  @override
  String get settingsToggleOn => 'Açık';

  @override
  String get settingsToggleOff => 'Kapalı';

  @override
  String get radioDirectoryLoading =>
      'Radyo ülkeleri ve dilleri güncelleniyor...';

  @override
  String get recentRadios => 'Son dinlenen radyolar';

  @override
  String get radioNextPage => 'Sonraki';

  @override
  String radioPageOf(Object current, Object total) {
    return 'Sayfa $current / $total';
  }

  @override
  String radioPageCurrent(Object current) {
    return 'Sayfa $current';
  }

  @override
  String get radioNoResultsWithQuery =>
      'Radyo istasyonu bulunamadı. Tür belirtmeden yalnızca istasyon adını deneyin veya dili ya da ülkeyi değiştirin.';

  @override
  String get radioNoResultsGeneric =>
      'Radyo istasyonu bulunamadı. Başka bir dil, ülke veya tür deneyin.';

  @override
  String radioSearchRawError(Object error) {
    return 'Radyo arama hatası: $error';
  }

  @override
  String get radioBrowserConnectionError =>
      'Radio Browser bağlantı hatası. Lütfen daha sonra yeniden deneyin.';

  @override
  String get documentIndexLoadingMessage =>
      'İçindekiler yükleniyor... Lütfen bekleyin.';

  @override
  String get documentIndexUnavailableMessage =>
      'Bu EPUB için içindekiler mevcut değil.';

  @override
  String mediaCutterVolumeSummary(Object percent) {
    return 'ses düzeyi %$percent';
  }

  @override
  String mediaCutterDurationSummary(Object duration) {
    return 'süre $duration';
  }

  @override
  String get mediaCutterDurationHourOne => 'saat';

  @override
  String get mediaCutterDurationHourFew => 'saat';

  @override
  String get mediaCutterDurationHourMany => 'saat';

  @override
  String get mediaCutterDurationMinuteOne => 'dakika';

  @override
  String get mediaCutterDurationMinuteFew => 'dakika';

  @override
  String get mediaCutterDurationMinuteMany => 'dakika';

  @override
  String get mediaCutterDurationSecondOne => 'saniye';

  @override
  String get mediaCutterDurationSecondFew => 'saniye';

  @override
  String get mediaCutterDurationSecondMany => 'saniye';

  @override
  String get mediaCutterDurationAnd => 've';

  @override
  String mediaCutterSeekStepButton(Object step) {
    return 'Medya dosyasında atlama aralığını ayarla: $step';
  }

  @override
  String get mediaCutterSeekStepTitle => 'Medya dosyasında atlama aralığı';

  @override
  String mediaCutterSeekStepSelected(Object step) {
    return 'Medya dosyasında atlama aralığı $step olarak ayarlandı.';
  }

  @override
  String get mediaCutterPartEffectBackwards => 'Tersten';

  @override
  String get mediaCutterPartEffectTalkingGuitar => 'Konuşan gitar';

  @override
  String get mediaCutterPartEffectMosquito => 'Sivrisinek';

  @override
  String get mediaCutterPartEffectOneOfMany => 'Tek ses, çok şarkıcı';

  @override
  String get mediaCutterPartEffectOrganVocoder => 'Konuşan org';

  @override
  String get mediaCutterPartEffectWarped => 'Çarpıtılmış';

  @override
  String get mediaCutterPartEffectSwirling => 'Stereo girdap';

  @override
  String get mediaCutterPartEffectVader => 'Sinematik karanlık ses';

  @override
  String get mediaCutterPartEffectMetallic => 'Metalik';

  @override
  String get mediaCutterPartEffectSongbird => 'Ötücü kuş';

  @override
  String get mediaCutterPartEffectExterminator => 'Yok edici';

  @override
  String get mediaCutterPartEffectRainAndThunder => 'Yağmur ve gök gürültüsü';

  @override
  String get mediaCutterPartEffectJungle => 'Tropik orman';

  @override
  String get mediaCutterPartEffectCrowd => 'Kalabalık';

  @override
  String get mediaCutterPartEffectSlotMachines => 'Slot makineleri';

  @override
  String get mediaCutterPartEffectTraffic => 'Trafik';

  @override
  String get mediaCutterPartEffectSpaceship => 'Uzay gemisi';

  @override
  String get mediaCutterPartEffectCricket => 'Cırcır böceği';

  @override
  String get mediaCutterPartEffectSiren => 'Siren';

  @override
  String get mediaCutterPartEffectSleighBells => 'Kızak çanları';

  @override
  String get mediaCutterPartEffectDj => 'DJ scratch efekti';

  @override
  String get mediaCutterPartEffectApplause => 'Alkış';

  @override
  String get mediaCutterPartEffectBadMelody => 'Detone melodi';

  @override
  String get mediaCutterPartEffectBadHarmony => 'Uyumsuz armoni';

  @override
  String get mediaCutterPartEffectWarmVoice => 'Sıcak ses';

  @override
  String get mediaCutterPartEffectTurtle => 'Kaplumbağa';

  @override
  String get mediaCutterPartEffectHaunting => 'Ürkütücü';

  @override
  String get radioPreviousPage => 'Önceki';

  @override
  String get noRecentRadios => 'Yakın zamanda dinlenen radyo yok.';

  @override
  String get radioBrowseByCity => 'Şehre göre göz at';

  @override
  String get radioCityInputHint => 'Şehir adını girin...';

  @override
  String get openItem => 'Aç';

  @override
  String get clearSearch => 'Aramayı temizle';

  @override
  String get clearText => 'Metni temizle';

  @override
  String clearedTextAnnouncement(String value) {
    return '$value silindi.';
  }

  @override
  String get textDeletedAnnouncement => 'Metin silindi.';

  @override
  String get fileTypeLabel => 'Dosya';

  @override
  String get cinemaTrailerLoading => 'Fragman yükleniyor';

  @override
  String get cinemaNoTrailer => 'Bu film için fragman yok';

  @override
  String get radioScheduleHours => 'Saat';

  @override
  String get radioScheduleSelectHours => 'Saati seç';

  @override
  String get radioScheduleMinutes => 'Dakika';

  @override
  String get radioScheduleSelectMinutes => 'Dakikayı seç';

  @override
  String radioScheduleLabeledValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String get radioScheduleStopCurrentFirst =>
      'Yeni bir kayıt planlamadan önce devam eden kaydı durdurun.';

  @override
  String get radioScheduleStartTime => 'Başlangıç saati';

  @override
  String get radioScheduleEndTime => 'Bitiş saati';

  @override
  String get radioScheduleDialogTitle => 'Kayıt planla';

  @override
  String get radioScheduleOpenRequirement =>
      'Planlanmış kayıt, Sonarpad\'in diğer ekranlarına geçtiğinizde de çalışmaya devam eder. Sonarpad açık kalmalıdır; uygulama kapatılır veya sistem tarafından askıya alınırsa kaydın başlayacağı garanti edilemez.';

  @override
  String radioScheduleStartTimeValue(Object time) {
    return 'Başlangıç saati: $time';
  }

  @override
  String radioScheduleEndTimeValue(Object time) {
    return 'Bitiş saati: $time';
  }

  @override
  String get radioScheduleOptionalTitle => 'Başlık (isteğe bağlı)';

  @override
  String get radioScheduleTitleHint =>
      'Radyo veya TV adını kullanmak için boş bırakın';

  @override
  String get radioScheduleAction => 'Planla';

  @override
  String radioScheduledRecordingRange(Object start, Object end) {
    return 'Planlanmış kayıt: $start - $end.';
  }

  @override
  String get radioScheduledRecordingAlreadyActive =>
      'Planlanmış kayıt başlatılmadı: başka bir kayıt zaten devam ediyor.';

  @override
  String get radioScheduledRecordingStarted => 'Planlanmış kayıt başladı.';

  @override
  String radioScheduledRecordingError(Object error) {
    return 'Planlanmış kayıt hatası: $error';
  }

  @override
  String get radioScheduledRecordingSaved => 'Planlanmış kayıt kaydedildi.';

  @override
  String radioScheduledRecordingSaveError(Object error) {
    return 'Planlanmış kaydı kaydetme hatası: $error';
  }

  @override
  String get radioScheduledRecordingCancelled =>
      'Planlanmış kayıt iptal edildi.';

  @override
  String radioScheduledRecordingRangeWithTitle(
    Object start,
    Object end,
    Object title,
  ) {
    return 'Planlanmış kayıt: $start - $end. Başlık: $title.';
  }

  @override
  String get radioScheduleCancelAction => 'Planlanmış kaydı iptal et';

  @override
  String get radioLanguageTr => 'Türkçe';

  @override
  String get radioCountryOptionTr => 'Türkiye';

  @override
  String get radioCommunityLanguageTurkish => 'Türkçe';

  @override
  String get simplifiedChineseLanguageName => 'Basitleştirilmiş Çince';

  @override
  String get chinaCountryName => 'Çin';

  @override
  String get technicalErrorGeneric => 'Teknik hata. Lütfen yeniden deneyin.';

  @override
  String get onlineVideoPreparationFailed => 'Video hazırlanamadı.';

  @override
  String cinemaTrailerTitle(String title) {
    return 'Fragman: $title';
  }

  @override
  String mediaCutterExportPartProgress(int index, int total) {
    return 'Parça $index / $total';
  }

  @override
  String get mediaCutterExportFinalVerification => 'Son kontrol';

  @override
  String get mediaCutterExportMergeParts => 'Parçalar birleştiriliyor';

  @override
  String get mediaCutterExportFileCheck => 'Dosya kontrolü';

  @override
  String get mediaCutterExportPublishing => 'Dosya kaydediliyor';

  @override
  String get mediaCutterExportCompletion => 'Tamamlanıyor';

  @override
  String get mediaCutterAddTrack => 'Yeni ses izi ekle';

  @override
  String get mediaCutterChooseAudioTrack => 'Ses dosyası seç';

  @override
  String mediaCutterAddedTrackSelected(String name) {
    return 'Seçilen ses dosyası: $name';
  }

  @override
  String get mediaCutterOriginalTrackVolume => 'Orijinal ses izinin ses düzeyi';

  @override
  String get mediaCutterNewTrackVolume => 'Yeni ses izinin ses düzeyi';

  @override
  String get mediaCutterLoopNewTrack => 'Yeni ses izini döngüde oynat';

  @override
  String get mediaCutterPreviewNewTrack => 'Önizlemeyi dinle';

  @override
  String get mediaCutterFinalizeTrack => 'Tamamla';

  @override
  String mediaCutterAddedTrackApplied(String name) {
    return 'Yeni ses izi eklendi: $name';
  }

  @override
  String get mediaCutterAddedTrackInvalidAudio =>
      'Seçilen dosya geçerli bir ses izi içermiyor.';

  @override
  String get mediaCutterAddedTrackPreviewPreparing => 'Önizleme hazırlanıyor…';

  @override
  String get mediaCutterAddedTrackPreviewFailed => 'Önizleme oluşturulamadı.';

  @override
  String get mediaCutterMixingAddedTrack => 'Yeni ses izi miksleniyor';

  @override
  String get podcastImportIntoMediaCutter =>
      'Medya dosyasını kes bölümüne aktar';

  @override
  String get preserveMedia => 'İçeriği sakla';

  @override
  String get preserveMediaSaving => 'İçerik kaydediliyor…';

  @override
  String get preserveMediaSaved =>
      'İçerik Sonarpad Belgeler klasörüne kaydedildi.';

  @override
  String get preserveMediaError => 'İçerik saklanamadı.';

  @override
  String get mediaProcessingCompleted => 'İşleme tamamlandı.';

  @override
  String get saveInSonarpadDocuments => 'Sonarpad Belgeler klasörüne kaydet';

  @override
  String get mediaCutterProcess => 'İşle';

  @override
  String get sonarTubeGoToChannel => 'Kanala git';

  @override
  String get sonarTubeViewComments => 'Yorumları görüntüle';

  @override
  String get sonarTubeComments => 'Yorumlar';

  @override
  String get sonarTubeNoComments => 'Yorum yok.';

  @override
  String get sonarTubeLoadMoreComments => 'Daha fazla yorum yükle';

  @override
  String get sonarTubeTranscribeVideo => 'Videoyu metne dönüştür';

  @override
  String get sonarTubeTranscript => 'Metin dökümü';

  @override
  String get sonarTubeNoTranscript => 'Bu video için metin dökümü yok.';

  @override
  String get sonarTubeCopyTranscript => 'Metin dökümünü kopyala';

  @override
  String get sonarTubeTranscriptCopied => 'Metin dökümü panoya kopyalandı';

  @override
  String get sonarTubeTranscriptSavedInDocuments =>
      'Metin dökümü Belgeler klasörüne kaydedildi.';

  @override
  String get copyToClipboard => 'Panoya kopyala';

  @override
  String get textCopiedToClipboard => 'Metin panoya kopyalandı';

  @override
  String get protectDocumentWithPassword => 'Parolayla koru';

  @override
  String get removeDocumentPasswordProtection => 'Parola korumasını kaldır';

  @override
  String get documentPassword => 'Parola';

  @override
  String get confirmDocumentPassword => 'Parolayı doğrula';

  @override
  String get chooseDocumentPassword =>
      'Bir parola girin ve doğrulayın. Bu belgeyi açmadan veya paylaşmadan önce parola istenecektir.';

  @override
  String get enterCurrentDocumentPassword =>
      'Korumayı kaldırmak için geçerli parolayı girin.';

  @override
  String get documentPasswordRequired => 'Bir parola girin.';

  @override
  String get documentPasswordsDoNotMatch => 'Parolalar eşleşmiyor.';

  @override
  String get incorrectDocumentPassword => 'Yanlış parola.';

  @override
  String get documentPasswordProtectionEnabled =>
      'Parola koruması etkinleştirildi.';

  @override
  String get documentPasswordProtectionRemoved => 'Parola koruması kaldırıldı.';

  @override
  String get documentPasswordRequiredTitle => 'Parola gerekli';

  @override
  String get enterDocumentPasswordToShare =>
      'Bu belge korumalı. Paylaşmaya devam etmek için parolayı girin.';

  @override
  String get enterDocumentPasswordToOpen =>
      'Bu belge korumalı. Açmak için parolayı girin.';

  @override
  String get documentPasswordProtectedStatus => 'Parolayla korunuyor';

  @override
  String get rename => 'Yeniden adlandır';

  @override
  String get renameRecording => 'Kaydı yeniden adlandır';

  @override
  String get newRecordingName => 'Yeni kayıt adı';

  @override
  String get recordingCannotRenameWhileInProgress =>
      'Devam eden bir kayıt yeniden adlandırılamaz.';

  @override
  String get recordingNameAlreadyExists => 'Bu ada sahip bir kayıt zaten var.';

  @override
  String get renameDocument => 'Belgeyi yeniden adlandır';

  @override
  String get newDocumentName => 'Yeni belge adı';

  @override
  String get documentNameAlreadyExists => 'Bu ada sahip bir belge zaten var.';

  @override
  String get recordingExitPrompt =>
      'Kayıt devam ediyor. Kaydı durdurmak mı, yoksa kaydetmeye devam etmek mi istiyorsunuz?';

  @override
  String get continueRecording => 'Kayda devam et';

  @override
  String get settingsShowOnlyMultilingualEdgeVoices =>
      'Yalnızca çok dilli sesleri göster';

  @override
  String get weatherAirQuality => 'Hava kalitesi';

  @override
  String get weatherAirQualityGood => 'İyi';

  @override
  String get weatherAirQualityFair => 'Kabul edilebilir';

  @override
  String get weatherAirQualityModerate => 'Orta';

  @override
  String get weatherAirQualityPoor => 'Kötü';

  @override
  String get weatherAirQualityVeryPoor => 'Çok kötü';

  @override
  String get weatherAirQualityExtremelyPoor => 'Son derece kötü';

  @override
  String get sonarpadAudiodescriptionsTitle => 'Sonarpad sesli betimlemeleri';

  @override
  String get sonarpadAudiodescriptionsAll => 'Tüm Sonarpad sesli betimlemeleri';

  @override
  String get sonarpadAudiodescriptionsSearchHint => 'Film, dizi veya bölüm ara';

  @override
  String get sortBy => 'Sıralama ölçütü';

  @override
  String get sortAlphabetical => 'Alfabetik';

  @override
  String get sortChronological => 'Kronolojik';

  @override
  String get contentUnavailable => 'İçerik kullanılamıyor.';

  @override
  String get downloadUnavailable => 'İndirme kullanılamıyor.';

  @override
  String get sonarTubeChannelPlaylists => 'Oynatma listeleri';

  @override
  String get sonarTubeChannelShorts => 'Shorts';

  @override
  String sonarTubeVideoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count video',
      one: '1 video',
    );
    return '$_temp0';
  }

  @override
  String get sonarTubeViewDescription => 'Açıklamayı görüntüle';

  @override
  String get sonarTubeDescription => 'Açıklama';

  @override
  String get sonarTubeNoDescription => 'Bu video için açıklama yok.';

  @override
  String get pyannoteTestTitle => 'Mobil pyannote testi';

  @override
  String get pyannoteTestInstructions =>
      'Bu test, Windows ile aynı pyannote ONNX modelini kullanır. İlk karşılaştırma için ilk 2 dakikayı kapsayan hızlı testi kullanın.';

  @override
  String get pyannoteQuickTest => 'Hızlı pyannote testi: ilk 2 dakika';

  @override
  String get pyannoteFullTest => 'Tam pyannote testi: dosyanın tamamı';

  @override
  String get pyannoteShareArtifacts =>
      'Kanonik WAV dosyasını ve mobil JSON sonucunu paylaş';

  @override
  String get pyannoteInitialStatus =>
      'Bir ses veya video dosyası seçin. İlk karşılaştırma için hızlı testi kullanın.';

  @override
  String get pyannotePreparingQuick =>
      'İlk 2 dakikayı kapsayan hızlı test hazırlanıyor...';

  @override
  String get pyannotePreparingFull => 'Tam test hazırlanıyor...';

  @override
  String get pyannoteCompletedStatus =>
      'Mobil test tamamlandı. WAV ve JSON dosyalarını paylaşın ve Windows testinde aynı WAV dosyasını kullanın.';

  @override
  String get pyannoteFilesUnavailable =>
      'Son testin dosyaları artık mevcut değil.';

  @override
  String get pyannoteFailure => 'Pyannote testi başarısız oldu.';

  @override
  String get pyannoteShareText =>
      'Sonarpad: mobil pyannote eşdeğerlik testi. Ekteki kanonik WAV dosyasını Windows testinde de kullanın.';

  @override
  String get pyannoteShareSubject => 'Sonarpad pyannote testi';

  @override
  String get pyannoteBenchmark10Min =>
      'Pyannote performans testi: ilk 10 dakika';

  @override
  String get pyannoteBenchmarkPreparing =>
      'İlk 10 dakikada pyannote performans testi yürütülüyor...';

  @override
  String get pyannoteBenchmarkCompleted =>
      'Performans testi tamamlandı. Ayrıntılı sonuçlar Sonarpad günlüğüne kaydedildi.';

  @override
  String get pyannoteCandidateValidation5x10m =>
      '10 dakikalık beş kesitte 2 sn adım + 0,35 sn ek süreyi doğrula';

  @override
  String get pyannoteCandidateValidationPreparing =>
      'Filmden alınan beş kesitte pyannote doğrulaması yürütülüyor...';

  @override
  String get pyannoteCandidateValidationPassed =>
      'Doğrulama tamamlandı: 2 sn adım + 0,35 sn ek süre ayarı güvenlik ölçütlerini karşıladı. Ayrıntılar için günlüğe bakın.';

  @override
  String get pyannoteCandidateValidationFailed =>
      'Doğrulama tamamlandı: 2 sn adım + 0,35 sn ek süre ayarı tüm güvenlik ölçütlerini karşılamadı. Ayrıntılar için günlüğe bakın.';

  @override
  String get pyannoteXnnpackBenchmark10Min =>
      'CPU ve XNNPACK performans karşılaştırması: ilk 10 dakika';

  @override
  String get pyannoteXnnpackBenchmarkPreparing =>
      'İlk 10 dakikada CPU ve XNNPACK karşılaştırılıyor...';

  @override
  String get pyannoteXnnpackBenchmarkCompleted =>
      'CPU ve XNNPACK performans karşılaştırması tamamlandı. Eşdeğerlik ve hız için günlüğe bakın.';

  @override
  String get audioDescriptionCreateAiTitle =>
      'Yapay zekâyla sesli betimleme oluştur';

  @override
  String get audioDescriptionChooseVideo => 'Video seç';

  @override
  String get audioDescriptionAiService => 'Yapay zekâ hizmeti';

  @override
  String get audioDescriptionUseGeminiKey => 'Gemini API anahtarı kullan';

  @override
  String get audioDescriptionUseSonarpadAi => 'Sonarpad AI hizmetini kullan';

  @override
  String get audioDescriptionGeminiApiKey => 'Gemini API anahtarı';

  @override
  String get audioDescriptionGeminiModel => 'Gemini modeli';

  @override
  String get audioDescriptionRefreshModels => 'Model listesini yenile';

  @override
  String get audioDescriptionRefreshingModels => 'Modeller yenileniyor...';

  @override
  String get audioDescriptionSonarpadCode => 'Kişisel Sonarpad AI kodu';

  @override
  String get audioDescriptionActivateSonarpad =>
      'Sonarpad AI hizmetini etkinleştir / doğrula';

  @override
  String get audioDescriptionActivatingSonarpad =>
      'Sonarpad AI etkinleştiriliyor...';

  @override
  String get audioDescriptionServerManagedModel =>
      'Sonarpad AI hizmeti tarafından yönetilir';

  @override
  String get audioDescriptionLanguage => 'Sesli betimleme dili';

  @override
  String get audioDescriptionCustomInstructions =>
      'Gemini için talimatlar (isteğe bağlı). Örneğin özellikle kıyafetleri anlat veya daha sade bir dil kullan.';

  @override
  String get audioDescriptionDetailLevel => 'Ayrıntı düzeyi';

  @override
  String get audioDescriptionDetailConcise => 'Kısa';

  @override
  String get audioDescriptionDetailNormal => 'Normal';

  @override
  String get audioDescriptionDetailDetailed => 'Ayrıntılı';

  @override
  String get audioDescriptionDetailIntensive => 'Yoğun';

  @override
  String get audioDescriptionExtendedPauses =>
      'Betimleme sessizliğe sığmadığında uzatılmış duraklamaları etkinleştir';

  @override
  String get audioDescriptionRecognizeCharacters =>
      'Karakterleri tanımaya çalış ve adlarını kullan';

  @override
  String get audioDescriptionMp3Bitrate => 'MP3 bit hızı';

  @override
  String get audioDescriptionSourceVolume => 'Film ses düzeyi';

  @override
  String get audioDescriptionSourceVolumeHint =>
      'Filmin temel ses düzeyini ayarlayın. Sesli betimleme sırasında bu düzey otomatik olarak daha da kısılır.';

  @override
  String get audioDescriptionAudioNormal => 'Normal';

  @override
  String get audioDescriptionMixPreview => 'Film ve ses örneğini dinle';

  @override
  String get audioDescriptionMixPreviewPreparing => 'Ses örneği hazırlanıyor';

  @override
  String get audioDescriptionMixPreviewStop => 'Ses örneğini durdur';

  @override
  String get audioDescriptionMixPreviewPhrase =>
      'Otomatik ses kısma ile sesli betimleme denemesi.';

  @override
  String get audioDescriptionMixPreviewHint =>
      'Ses düzeyini ayarladıktan sonra filmden bir kesit, seçilen ses ve film sesinin otomatik kısılmasıyla kısa bir örnek oynatılır.';

  @override
  String get audioDescriptionSaveProject =>
      'Daha sonra düzenlemek için projeyi de kaydet';

  @override
  String get audioDescriptionCreate => 'Sesli betimleme oluştur';

  @override
  String get audioDescriptionVoiceTesting => 'Ses deneniyor...';

  @override
  String get audioDescriptionApiKeyRequired => 'Bir Gemini API anahtarı girin.';

  @override
  String get audioDescriptionModelsUpdated =>
      'Gemini model listesi güncellendi.';

  @override
  String get audioDescriptionModelsError =>
      'Gemini model listesi yenilenemedi.';

  @override
  String get audioDescriptionSonarpadCodeRequired =>
      'Kişisel Sonarpad AI kodunuzu girin.';

  @override
  String get audioDescriptionSonarpadActivated =>
      'Sonarpad AI bu cihazda etkin.';

  @override
  String get audioDescriptionSonarpadActivationError =>
      'Sonarpad AI etkinleştirilemedi veya doğrulanamadı.';

  @override
  String get audioDescriptionSonarpadDeviceLimitReached =>
      'Bu Sonarpad AI koduyla ilişkilendirilebilecek en fazla cihaz sayısına ulaşıldı. Daha önce ilişkilendirilmiş bir cihazı kaldırın veya destekle iletişime geçin.';

  @override
  String get audioDescriptionSonarpadBalance => 'Sonarpad AI bakiyesi';

  @override
  String get audioDescriptionSonarpadBalanceUnavailable =>
      'Bakiye bilgisine ulaşılamıyor.';

  @override
  String get audioDescriptionSonarpadInsufficientCredit =>
      'Bakiyeniz yetersiz. İçerikleriniz için sesli betimleme oluşturmaya devam etmek üzere API anahtarınıza bakiye yükleyin.';

  @override
  String get audioDescriptionEdgeVoiceReady =>
      'Seçilen Edge sesi kullanılabilir.';

  @override
  String get audioDescriptionChooseVideoFirst =>
      'Önce bir video dosyası seçin.';

  @override
  String get audioDescriptionStagePreparing => 'Video hazırlanıyor...';

  @override
  String get audioDescriptionStageDialogue =>
      'pyannote ile diyaloglar algılanıyor...';

  @override
  String get audioDescriptionStageVideo => 'Video parçaları hazırlanıyor...';

  @override
  String get audioDescriptionStageGemini =>
      'Yapay zekâyla sesli betimlemeler oluşturuluyor...';

  @override
  String get audioDescriptionStageTts => 'Sesler oluşturuluyor...';

  @override
  String get audioDescriptionStageMixing =>
      'Sesli betimlemeli MP3 oluşturuluyor...';

  @override
  String get audioDescriptionCompleted => 'Sesli betimleme tamamlandı.';

  @override
  String get audioDescriptionCancelled =>
      'Sesli betimleme oluşturma iptal edildi.';

  @override
  String get audioDescriptionCancelling => 'İptal ediliyor...';

  @override
  String get audioDescriptionGenerationFailed =>
      'Sesli betimleme oluşturulamadı.';

  @override
  String get audioDescriptionGetGeminiKey => 'Gemini API anahtarı al';

  @override
  String get audioDescriptionKeepCharacterCatalog =>
      'Karakter kataloğunu kaydet ve güncelle: diziler için kullanışlıdır';

  @override
  String get audioDescriptionCharacterCatalogChoose =>
      'Kaydedilmiş bir karakter kataloğu seç';

  @override
  String get audioDescriptionCharacterCatalogNew => 'Yeni katalog';

  @override
  String get audioDescriptionCharacterCatalogNameTitle => 'Karakter kataloğu';

  @override
  String get audioDescriptionCharacterCatalogNamePrompt =>
      'Karakter kataloğuna hangi adı vermek istiyorsunuz?';

  @override
  String get audioDescriptionCharacterCatalogNameError =>
      'Karakter kataloğu için bir ad girin.';

  @override
  String get audioDescriptionCharacterCatalogSaved =>
      'Karakter kataloğu güncellendi.';

  @override
  String get audioDescriptionCharacterCatalogSaveWarning =>
      'Sesli betimleme oluşturuldu, ancak karakter kataloğu kaydedilemedi:';

  @override
  String get audioDescriptionRecognizeScreenText =>
      'Hikâye açısından önemli ekran yazılarını tanı ve sesli betimlemeye dahil et';

  @override
  String get audioDescriptionHighDemandTitle => 'Yapay zekâ hizmeti meşgul';

  @override
  String get audioDescriptionHighDemandMessage =>
      'Birkaç denemeye rağmen yapay zekâ hizmeti hâlâ kullanılamıyor. Beklemeye ve yeniden denemeye devam edilsin mi?';

  @override
  String get audioDescriptionContinueWaiting => 'Beklemeye devam et';

  @override
  String get audioDescriptionStopGeneration => 'Durdur';

  @override
  String get audioDescriptionQuotaTitle => 'Gemini kotası tükendi';

  @override
  String get audioDescriptionQuotaMessage =>
      'Geçerli Gemini modelinin kotası tükendi. Başka bir model seçebilir, beklemeye devam edebilir veya işlemi durdurabilirsiniz.';

  @override
  String get audioDescriptionSwitchModel => 'Başka bir model seç';

  @override
  String get audioDescriptionOverlapTitle => 'Son çare';

  @override
  String get audioDescriptionOverlapMessage =>
      'Oluşturulan betimlemelerin hiçbiri diyalogsuz boşluklara güvenli bir şekilde sığmıyor. Anlatımın diyalogların üzerine gelebileceği son çare yöntemini kullanmak istiyor musunuz? Bu seçenek hiçbir zaman otomatik olarak etkinleştirilmez.';

  @override
  String get audioDescriptionAllowOverlap => 'Son çare yöntemini kullan';

  @override
  String get audioDescriptionResumeTitle =>
      'Önceki sesli betimleme çalışması bulundu';

  @override
  String get audioDescriptionResumeMessage =>
      'Sonarpad uyumlu bir kayıt noktası buldu. Son tamamlanan parçadan devam etmek mi, yoksa baştan başlamak mı istiyorsunuz?';

  @override
  String get audioDescriptionResume => 'Devam et';

  @override
  String get audioDescriptionRestart => 'Yeniden başlat';

  @override
  String get audioDescriptionStageBriefRetry =>
      'Analiz kısa betimlemelerle yeniden deneniyor...';

  @override
  String get audioDescriptionBriefRetryTitle =>
      'Kısa betimlemelerle yeniden dene';

  @override
  String get audioDescriptionBriefRetryMessage =>
      'Oluşturulan betimlemelerin hiçbiri diyalogsuz boşluklara güvenli bir şekilde sığmıyor. Anlatımın diyalogların üzerine gelmesine izin vermeden önce analiz çok kısa betimlemelerle bir kez yeniden denensin mi?';

  @override
  String get audioDescriptionRetryBrief => 'Kısa modda yeniden dene';

  @override
  String audioDescriptionProjectEditorDescriptionOption(
    String index,
    String time,
    String text,
  ) {
    return '$index. $time sn. $text';
  }

  @override
  String audioDescriptionLanguageCountry(String language, String country) {
    return '$language ($country)';
  }

  @override
  String get audioDescriptionCancelConfirmation =>
      'Sesli betimleme oluşturmayı iptal etmek istediğinizden emin misiniz?';

  @override
  String get audioDescriptionEditProject => 'Mevcut projeyi düzenle';

  @override
  String get audioDescriptionFindProject => 'Sonarpad Belgeler klasöründe ara';

  @override
  String get audioDescriptionBrowseProject => 'Göz at…';

  @override
  String get audioDescriptionNoSavedProjects =>
      'Sonarpad Belgeler klasöründe proje bulunamadı.';

  @override
  String get audioDescriptionContinueAi =>
      'Yapay zekâyla sesli betimlemeye devam et';

  @override
  String get audioDescriptionNoCheckpoint =>
      'Bu video için yarım kalmış bir sesli betimleme bulunamadı. Daha önce kullanılan orijinal videoyu seçin.';

  @override
  String get sonarTubeSaveFormatPrompt => 'Kayıt biçimini seç';

  @override
  String get sonarTubeSaveAsMp4 => 'MP4 olarak kaydet';

  @override
  String get sonarTubeSaveAsMp3 => 'MP3 olarak kaydet';

  @override
  String get developerReportText => 'Rapor ayrıntıları';

  @override
  String get audioDescriptionCreateVideoOutput =>
      'Sesli betimlemeyi videoya kaydet';

  @override
  String get audioDescriptionLoadCharacterCatalog =>
      'Karakter kataloğunu yükle';

  @override
  String get audioDescriptionImportCharacterCatalog =>
      'Dosyadan katalog içe aktar';

  @override
  String get audioDescriptionCharacterCatalogLoaded =>
      'Karakter kataloğu yüklendi.';

  @override
  String get audioDescriptionCreateWithAi =>
      'Yapay zekâyla sesli betimleme oluştur';

  @override
  String get settingsHomeCustomization => 'Ana ekranı özelleştir';

  @override
  String get settingsHomeCustomizationHint =>
      'Hangi öğelerin gösterileceğini ve kategoriler kapalıyken sıralarını seçin.';

  @override
  String get homeCategories => 'Kategoriler';

  @override
  String get homeCategoriesHint =>
      'Ana ekran öğelerini kategorilere göre gruplandırın.';

  @override
  String get homeVisibleItems => 'Görünür öğeler';

  @override
  String get homeReorderItems => 'Öğeleri yeniden sırala';

  @override
  String get homeResetDefaults => 'Varsayılanları geri yükle';

  @override
  String get homeResetDefaultsConfirmTitle => 'Ana ekran geri yüklensin mi?';

  @override
  String get homeResetDefaultsConfirmMessage =>
      'Kullanılabilir tüm özellikler yeniden gösterilecek, kategoriler etkinleştirilecek ve özel sıralamalar temizlenecek.';

  @override
  String get homeResetDefaultsDone =>
      'Ana ekran varsayılan ayarlara döndürüldü.';

  @override
  String get homeReorderTitle => 'Ana ekranı yeniden sırala';

  @override
  String get homeMoveItem => 'Öğeyi taşı';

  @override
  String get homeDigitalLibrary => 'Dijital kütüphane';

  @override
  String get homeTv => 'TV';

  @override
  String get homeRaiPlay => 'RaiPlay';

  @override
  String get homeLa7Play => 'LA7 Play';

  @override
  String get homeRaiPlaySound => 'RaiPlay Sound';

  @override
  String get homeOpeningHours => 'Açılış saatleri';

  @override
  String get homeDirectory => 'Yer ve işletme ara';

  @override
  String get treccaniTitle => 'Treccani Ansiklopedisi';

  @override
  String get treccaniSearchLabel => 'Treccani Ansiklopedisi\'nde ara';

  @override
  String get treccaniNoResults => 'Treccani maddesi bulunamadı';

  @override
  String get treccaniWholeEntry => 'Maddenin tamamı';

  @override
  String get joinMediaTitle => 'Medya dosyalarını birleştir';

  @override
  String get joinMediaDescription =>
      'İki veya daha fazla ses ya da video dosyası ekleyin, sıralarını ve çıktı biçimini seçin ve tek bir dosyada birleştirin.';

  @override
  String get joinMediaAddFiles => 'Medya dosyası ekle';

  @override
  String get joinMediaLoadingFiles => 'Seçilen dosyalar kontrol ediliyor…';

  @override
  String get joinMediaFilesTitle => 'Birleştirilecek dosyalar';

  @override
  String get joinMediaNoFiles => 'Henüz dosya eklenmedi.';

  @override
  String get joinMediaVideoLabel => 'Video';

  @override
  String get joinMediaAudioLabel => 'Ses';

  @override
  String get joinMediaActionsHint =>
      'Kullanılabilir işlemler: Yukarı taşı, Aşağı taşı, Kaldır.';

  @override
  String get joinMediaRemove => 'Kaldır';

  @override
  String get joinMediaOutputMp4 =>
      'Çıktı biçimi: MP4. Yalnızca ses içeren dosyalara siyah görüntü, sessiz videolara ise sessiz bir ses izi eklenir.';

  @override
  String get joinMediaOutputMp3 => 'Çıktı biçimi: MP3.';

  @override
  String get joinMediaJoin => 'Birleştir';

  @override
  String get joinMediaFileSkipped =>
      'Bir dosya, erişilemediği veya kullanılabilir ses ya da video içermediği için atlandı.';

  @override
  String get joinMediaFilesAdded => 'Medya dosyaları eklendi.';

  @override
  String get joinMediaRemoved => 'Öğe kaldırıldı.';

  @override
  String get joinMediaNeedTwoFiles =>
      'Birleştirmek için en az iki dosya ekleyin.';

  @override
  String get joinMediaProcessing => 'Medya dosyaları birleştiriliyor';

  @override
  String get joinMediaCancelled => 'Medya birleştirme iptal edildi.';

  @override
  String get joinMediaFailed => 'Medya dosyaları birleştirilemedi.';

  @override
  String get joinMediaPreparing => 'Hazırlanıyor';

  @override
  String get joinMediaNormalizing => 'Dosya hazırlanıyor';

  @override
  String get joinMediaMerging => 'Dosyalar birleştiriliyor';

  @override
  String get joinMediaVerifying => 'Son kontrol';

  @override
  String get joinMediaCompleting => 'Tamamlanıyor';

  @override
  String get joinMediaCompleted =>
      'Medya birleştirme tamamlandı. Dosyayı nereye kaydedeceğinizi seçin.';

  @override
  String get joinMediaFormat => 'Birleştirme biçimi';

  @override
  String get joinMediaChooseFormat => 'Birleştirme biçimini seç';

  @override
  String get joinMediaAudioFormatHint =>
      'Yalnızca ses dosyaları kullanıldığında MP3, M4A, WAV, FLAC, OGG, OPUS, AAC, WMA veya AIFF seçebilirsiniz. Varsayılan: MP3.';

  @override
  String get joinMediaVideoFormatHint =>
      'Video dosyaları veya ses ve video dosyaları birlikte kullanıldığında MP4, MKV, MOV, AVI, WMV, MPEG/MPG, FLV, 3GP veya TS seçebilirsiniz. Varsayılan: MP4.';

  @override
  String get joinMediaCancelConfirmTitle => 'Birleştirme iptal edilsin mi?';

  @override
  String get joinMediaCancelConfirmMessage =>
      'İptal etmek istediğinizden emin misiniz? Devam eden FFmpeg işlemi durdurulacak.';

  @override
  String get joinMediaKeepWorking => 'Devam et';

  @override
  String get joinMediaConfirmCancel => 'Birleştirmeyi iptal et';

  @override
  String get joinMediaCancelling => 'İptal ediliyor…';

  @override
  String get selectDocuments => 'Belgeleri seç';

  @override
  String get deleteSelectedDocumentsConfirmation =>
      'Seçilen belgeler kalıcı olarak silinsin mi?';

  @override
  String documentsRemovedCount(int count) {
    return 'Silinen belge sayısı: $count.';
  }

  @override
  String get streamReconnecting => 'Yeniden bağlanılıyor…';

  @override
  String get streamPlaybackRetryMessage =>
      'Kanal başlatılamadı. Yayın adresini yenilemek için Yeniden dene seçeneğini kullanın.';

  @override
  String get settingsMediaSpeedControl =>
      'Medya oynatma hızı denetimini etkinleştir';

  @override
  String get settingsMediaSpeedControlHint =>
      'Sonartube, podcastler ve diğer kayıtlı içerikler için hız denetimini gösterir. Canlı yayınlar dahil değildir.';

  @override
  String get settingsPreferRaiAudioDescription =>
      'Varsa sesli betimlemeyi tercih et';

  @override
  String get settingsPreferRaiAudioDescriptionHint =>
      'Rai kanallarında varsa sesli betimlemeli ses izini otomatik olarak kullanır. Normal İtalyanca sesi tercih etmek için bu seçeneği kapatın.';

  @override
  String get mediaPlaybackSpeed => 'Oynatma hızı';

  @override
  String get mediaPlaybackSpeedNormal => 'Normal';

  @override
  String get mediaPlaybackSpeedUnavailable =>
      'Bu hız bu içerikte desteklenmiyor. Önceki hız geri yüklendi.';

  @override
  String get mediaPlaybackSpeedRecoveryFailed =>
      'Oynatma hızı geri yüklenemedi. Yeniden denemek için içeriği tekrar açın.';

  @override
  String mediaPlaybackSpeedChanged(String speed) {
    return 'Oynatma hızı: $speed';
  }

  @override
  String get routeServiceInvalidAddress => 'Geçersiz adres';

  @override
  String routeServiceGeocodingNetworkError(int statusCode) {
    return 'Adres aramasında ağ hatası: HTTP $statusCode';
  }

  @override
  String routeServiceNetworkError(int statusCode) {
    return 'Rota hesaplamada ağ hatası: HTTP $statusCode';
  }

  @override
  String get routeServiceServerError => 'Sunucu hatası';

  @override
  String get routeServiceCalculationError => 'Sunucuda rota hesaplama hatası';

  @override
  String get routeServiceUnauthorized =>
      'Yetkisiz istemci. Sonarpad uygulamasını güncelleyin veya uygulama yapılandırmasını kontrol edin.';

  @override
  String get routeServiceStartNotFound => 'Başlangıç adresi bulunamadı';

  @override
  String get routeServiceDestinationNotFound => 'Varış adresi bulunamadı';

  @override
  String get radioLanguageRo => 'Rumence';

  @override
  String get radioCountryOptionRo => 'Romanya';

  @override
  String get sonarTubeServiceError => 'SonarTube hatası';

  @override
  String get sonarTubeServiceInvalidResponse => 'Geçersiz SonarTube yanıtı.';

  @override
  String get sonarTubeServiceInnerTubeError => 'InnerTube API hatası.';

  @override
  String get sonarTubeServiceInvalidInnerTubeResponse =>
      'Geçersiz InnerTube yanıtı.';

  @override
  String get sonarTubeServiceNoStream => 'Oynatılabilir bir akış bulunamadı.';

  @override
  String get sonarTubeServiceOnlyVideo =>
      'Yalnızca videoların oynatma bağlantısı çözümlenebilir.';

  @override
  String get sonarTubeServiceNotCollection =>
      'Bir video, SonarTube koleksiyonu değildir.';

  @override
  String get listTimestampToday => 'bugün';

  @override
  String get listTimestampYesterday => 'dün';

  @override
  String get listTimestampDayBeforeYesterday => 'evvelsi gün';

  @override
  String get listTimestampTomorrow => 'yarın';

  @override
  String get listTimestampDayAfterTomorrow => 'öbür gün';

  @override
  String get articleTitleNotFound => 'Başlık bulunamadı';

  @override
  String get articleUnknownTitle => 'Bilinmeyen başlık';

  @override
  String get articleAuthorPrefix => 'Yazar:';

  @override
  String get audioDescriptionProjectEditorTitle =>
      'Sesli betimleme projesini düzenle';

  @override
  String get audioDescriptionProjectOpen => 'Sesli betimleme projesi aç';

  @override
  String get audioDescriptionProjectLabel => 'Proje';

  @override
  String get audioDescriptionProjectChooseSource => 'Orijinal videoyu seç';

  @override
  String get audioDescriptionProjectSource => 'Orijinal video';

  @override
  String get audioDescriptionProjectDescription => 'Betimleme';

  @override
  String get audioDescriptionProjectDescriptionText => 'Betimleme metni';

  @override
  String get audioDescriptionProjectPreviewDescription => 'Betimlemeyi önizle';

  @override
  String get audioDescriptionProjectApplyText => 'Metni uygula';

  @override
  String get audioDescriptionProjectDeleteDescription => 'Betimlemeyi sil';

  @override
  String get audioDescriptionProjectDeleteConfirmation =>
      'Seçili betimleme projeden silinsin mi?';

  @override
  String get audioDescriptionProjectCannotDeleteLast =>
      'Projedeki tek betimleme silinemez.';

  @override
  String get audioDescriptionProjectApplyVoice => 'Sesi projeye uygula';

  @override
  String get audioDescriptionProjectReadingEngine => 'Okuma motoru';

  @override
  String get audioDescriptionProjectEdgeVoice => 'Microsoft Edge sesi';

  @override
  String get audioDescriptionProjectSystemVoice =>
      'Sistem / VoiceOver / Android sesi';

  @override
  String get audioDescriptionProjectVoiceLanguage => 'Metin okuma sesinin dili';

  @override
  String get audioDescriptionProjectVoice => 'Metin okuma sesi';

  @override
  String get audioDescriptionProjectReexportMp3 =>
      'MP3 dosyasını yeniden dışa aktar';

  @override
  String get audioDescriptionProjectExportSrt => 'SRT olarak dışa aktar';

  @override
  String get audioDescriptionProjectExportVtt => 'VTT olarak dışa aktar';

  @override
  String get audioDescriptionProjectNormalWithDucking =>
      'otomatik ses kısma ile normal';

  @override
  String get audioDescriptionProjectExtendedPause => 'uzatılmış duraklama';

  @override
  String get audioDescriptionProjectReady => 'Proje hazır.';

  @override
  String get audioDescriptionProjectDescriptionApplied =>
      'Betimleme kontrol edildi ve projeye kaydedildi.';

  @override
  String get audioDescriptionProjectDescriptionDeleted =>
      'Betimleme silindi ve proje kaydedildi.';

  @override
  String get audioDescriptionProjectVoiceChanged =>
      'Ses değiştirildi ve tüm betimlemeler kontrol edildi.';

  @override
  String audioDescriptionProjectDescriptionTooLong(
    String actual,
    String available,
  ) {
    return 'Oluşturulan sesli betimleme $actual saniye sürüyor, ancak yalnızca $available saniyelik süre var. Önceki metin değiştirilmedi.';
  }

  @override
  String get audioDescriptionProjectSourceMissing =>
      'Orijinal video kullanılamıyor. MP3 dosyasını yeniden dışa aktarmadan önce videoyu seçin.';

  @override
  String get audioDescriptionProjectInvalid =>
      'Seçilen dosya geçerli bir Sonarpad sesli betimleme projesi değil.';

  @override
  String get audioDescriptionProjectUnsavedText =>
      'MP3 dosyasını yeniden dışa aktarmadan önce mevcut metni uygulayın.';

  @override
  String get audioDescriptionProjectWorking => 'Proje işleniyor…';

  @override
  String get audioDescriptionProjectExported => 'Proje dışa aktarıldı.';

  @override
  String get audioDescriptionProjectSelectFirst => 'Önce bir proje açın.';

  @override
  String get audioDescriptionProjectSelectDescription => 'Bir betimleme seçin.';

  @override
  String audioDescriptionProjectDescriptionDetails(
    String source,
    String start,
    String end,
    String duration,
    String mode,
  ) {
    return 'Sahne $source sn; MP3 $start-$end sn; ses $duration sn; $mode';
  }

  @override
  String get audioDescriptionProjectShare => 'Paylaş';

  @override
  String get audioDescriptionProjectSaveDocuments =>
      'Sonarpad Belgeler klasörüne kaydet';

  @override
  String get audioDescriptionProjectSavedDocuments =>
      'Dosyalar Sonarpad Belgeler klasörüne kaydedildi.';

  @override
  String get audioDescriptionProjectCancel => 'İptal';

  @override
  String get audioDescriptionProjectChooseFromFiles => 'Dosyalar’dan video seç';

  @override
  String get audioDescriptionProjectImportFromPhotos =>
      'Fotoğraflar’dan video içe aktar';

  @override
  String get newsCategoryWorld => 'Dünya';

  @override
  String get newsCategoryBusiness => 'Ekonomi';

  @override
  String get newsCategoryTechnology => 'Teknoloji';

  @override
  String get newsCategoryEntertainment => 'Eğlence';

  @override
  String get newsCategorySports => 'Spor';

  @override
  String get newsCategoryHealth => 'Sağlık';

  @override
  String get newsArticleSubscribersOnly =>
      'Bu makale yalnızca abonelere açıktır.';

  @override
  String wikipediaSearchHttpError(int statusCode) {
    return 'Vikipedi hatası: $statusCode';
  }

  @override
  String wikipediaImportHttpError(int statusCode) {
    return 'Vikipedi içe aktarma hatası: $statusCode';
  }

  @override
  String gutenbergSearchHttpError(int statusCode) {
    return 'Gutenberg hatası: $statusCode';
  }

  @override
  String gutenbergDownloadHttpError(int statusCode) {
    return 'İndirme hatası: $statusCode';
  }

  @override
  String gutenbergEpubDownloadHttpError(int statusCode) {
    return 'EPUB indirme hatası: $statusCode';
  }

  @override
  String get gutenbergInvalidBookId => 'Geçersiz Gutenberg kimliği.';

  @override
  String get gutenbergDownloadTimeout =>
      'Gutenberg indirmesi çok uzun sürüyor. Biraz sonra yeniden deneyin veya başka bir biçim seçin.';

  @override
  String get gutenbergUnreadableArchive =>
      'Gutenberg ZIP arşivinde okunabilir metin dosyası yok.';

  @override
  String get gutenbergUntitledBook => 'Başlıksız';

  @override
  String get gutenbergUnknownAuthor => 'Bilinmeyen yazar';

  @override
  String get podcastCategoryAll => 'Tüm kategoriler';

  @override
  String get podcastCategoryArts => 'Sanat';

  @override
  String get podcastCategoryBusiness => 'İş dünyası';

  @override
  String get podcastCategoryComedy => 'Komedi';

  @override
  String get podcastCategoryEducation => 'Eğitim';

  @override
  String get podcastCategoryFiction => 'Kurgu';

  @override
  String get podcastCategoryGovernment => 'Devlet yönetimi';

  @override
  String get podcastCategoryHealthAndFitness => 'Sağlık ve fitness';

  @override
  String get podcastCategoryHistory => 'Tarih';

  @override
  String get podcastCategoryKidsAndFamily => 'Çocuklar ve aile';

  @override
  String get podcastCategoryLeisure => 'Boş zaman';

  @override
  String get podcastCategoryMusic => 'Müzik';

  @override
  String get podcastCategoryNews => 'Haberler';

  @override
  String get podcastCategoryReligionAndSpirituality => 'Din ve maneviyat';

  @override
  String get podcastCategoryScience => 'Bilim';

  @override
  String get podcastCategorySocietyAndCulture => 'Toplum ve kültür';

  @override
  String get podcastCategorySports => 'Spor';

  @override
  String get podcastCategoryTechnology => 'Teknoloji';

  @override
  String get podcastCategoryTrueCrime => 'Gerçek suç hikâyeleri';

  @override
  String get podcastCategoryTvAndFilm => 'TV ve sinema';

  @override
  String get podcastCategoryBooks => 'Kitaplar';

  @override
  String get podcastCategoryDesign => 'Tasarım';

  @override
  String get podcastCategoryFashionAndBeauty => 'Moda ve güzellik';

  @override
  String get podcastCategoryFood => 'Yemek';

  @override
  String get podcastCategoryPerformingArts => 'Sahne sanatları';

  @override
  String get podcastCategoryVisualArts => 'Görsel sanatlar';

  @override
  String get podcastCategoryCareers => 'Kariyer';

  @override
  String get podcastCategoryEntrepreneurship => 'Girişimcilik';

  @override
  String get podcastCategoryInvesting => 'Yatırım';

  @override
  String get podcastCategoryManagement => 'Yönetim';

  @override
  String get podcastCategoryMarketing => 'Pazarlama';

  @override
  String get podcastCategoryNonProfit => 'Kâr amacı gütmeyen kuruluşlar';

  @override
  String get podcastCategoryComedyInterviews => 'Komedi söyleşileri';

  @override
  String get podcastCategoryImprov => 'Doğaçlama';

  @override
  String get podcastCategoryStandUp => 'Stand-up';

  @override
  String get podcastCategoryCourses => 'Kurslar';

  @override
  String get podcastCategoryHowTo => 'Nasıl yapılır?';

  @override
  String get podcastCategoryLanguageLearning => 'Dil öğrenimi';

  @override
  String get podcastCategorySelfImprovement => 'Kişisel gelişim';

  @override
  String get podcastCategoryComedyFiction => 'Kurgusal komedi';

  @override
  String get podcastCategoryDrama => 'Dram';

  @override
  String get podcastCategoryScienceFiction => 'Bilim kurgu';

  @override
  String get podcastCategoryAlternativeHealth => 'Alternatif sağlık';

  @override
  String get podcastCategoryFitness => 'Fitness';

  @override
  String get podcastCategoryMedicine => 'Tıp';

  @override
  String get podcastCategoryMentalHealth => 'Ruh sağlığı';

  @override
  String get podcastCategoryNutrition => 'Beslenme';

  @override
  String get podcastCategorySexuality => 'Cinsellik';

  @override
  String get podcastCategoryEducationForKids => 'Çocuklar için eğitim';

  @override
  String get podcastCategoryParenting => 'Ebeveynlik';

  @override
  String get podcastCategoryPetsAndAnimals =>
      'Evcil hayvanlar ve hayvan dünyası';

  @override
  String get podcastCategoryStoriesForKids => 'Çocuk hikâyeleri';

  @override
  String get podcastCategoryAnimationAndManga => 'Animasyon ve manga';

  @override
  String get podcastCategoryAutomotive => 'Otomotiv';

  @override
  String get podcastCategoryAviation => 'Havacılık';

  @override
  String get podcastCategoryCrafts => 'El sanatları';

  @override
  String get podcastCategoryGames => 'Oyunlar';

  @override
  String get podcastCategoryHobbies => 'Hobiler';

  @override
  String get podcastCategoryHomeAndGarden => 'Ev ve bahçe';

  @override
  String get podcastCategoryVideoGames => 'Video oyunları';

  @override
  String get podcastCategoryMusicCommentary => 'Müzik yorumları';

  @override
  String get podcastCategoryMusicHistory => 'Müzik tarihi';

  @override
  String get podcastCategoryMusicInterviews => 'Müzik söyleşileri';

  @override
  String get podcastCategoryBusinessNews => 'Ekonomi haberleri';

  @override
  String get podcastCategoryDailyNews => 'Günlük haberler';

  @override
  String get podcastCategoryEntertainmentNews => 'Eğlence haberleri';

  @override
  String get podcastCategoryNewsCommentary => 'Haber yorumları';

  @override
  String get podcastCategoryPolitics => 'Siyaset';

  @override
  String get podcastCategorySportsNews => 'Spor haberleri';

  @override
  String get podcastCategoryTechNews => 'Teknoloji haberleri';

  @override
  String get podcastCategoryBuddhism => 'Budizm';

  @override
  String get podcastCategoryChristianity => 'Hristiyanlık';

  @override
  String get podcastCategoryHinduism => 'Hinduizm';

  @override
  String get podcastCategoryIslam => 'İslam';

  @override
  String get podcastCategoryJudaism => 'Yahudilik';

  @override
  String get podcastCategoryReligion => 'Din';

  @override
  String get podcastCategorySpirituality => 'Maneviyat';

  @override
  String get podcastCategoryAstronomy => 'Astronomi';

  @override
  String get podcastCategoryChemistry => 'Kimya';

  @override
  String get podcastCategoryEarthSciences => 'Yer bilimleri';

  @override
  String get podcastCategoryLifeSciences => 'Yaşam bilimleri';

  @override
  String get podcastCategoryMathematics => 'Matematik';

  @override
  String get podcastCategoryNaturalSciences => 'Doğa bilimleri';

  @override
  String get podcastCategoryNature => 'Doğa';

  @override
  String get podcastCategoryPhysics => 'Fizik';

  @override
  String get podcastCategorySocialSciences => 'Sosyal bilimler';

  @override
  String get podcastCategoryDocumentary => 'Belgesel';

  @override
  String get podcastCategoryPersonalJournals => 'Kişisel günlükler';

  @override
  String get podcastCategoryPhilosophy => 'Felsefe';

  @override
  String get podcastCategoryPlacesAndTravel => 'Gezi ve seyahat';

  @override
  String get podcastCategoryRelationships => 'İlişkiler';

  @override
  String get podcastCategoryBaseball => 'Beyzbol';

  @override
  String get podcastCategoryBasketball => 'Basketbol';

  @override
  String get podcastCategoryCricket => 'Kriket';

  @override
  String get podcastCategoryFantasySports => 'Fantezi sporları';

  @override
  String get podcastCategoryFootball => 'Amerikan futbolu';

  @override
  String get podcastCategoryGolf => 'Golf';

  @override
  String get podcastCategoryHockey => 'Hokey';

  @override
  String get podcastCategoryRugby => 'Ragbi';

  @override
  String get podcastCategoryRunning => 'Koşu';

  @override
  String get podcastCategorySoccer => 'Futbol';

  @override
  String get podcastCategorySwimming => 'Yüzme';

  @override
  String get podcastCategoryTennis => 'Tenis';

  @override
  String get podcastCategoryVolleyball => 'Voleybol';

  @override
  String get podcastCategoryWilderness => 'Vahşi doğa';

  @override
  String get podcastCategoryWrestling => 'Güreş';

  @override
  String get podcastCategoryAfterShows => 'Program sonrası değerlendirmeler';

  @override
  String get podcastCategoryFilmHistory => 'Sinema tarihi';

  @override
  String get podcastCategoryFilmInterviews => 'Sinema söyleşileri';

  @override
  String get podcastCategoryFilmReviews => 'Film incelemeleri';

  @override
  String get podcastCategoryTvReviews => 'TV incelemeleri';

  @override
  String get weatherConditionClearSky => 'Açık';

  @override
  String get weatherConditionMainlyClear => 'Çoğunlukla açık';

  @override
  String get weatherConditionPartlyCloudy => 'Parçalı bulutlu';

  @override
  String get weatherConditionOvercast => 'Kapalı';

  @override
  String get weatherConditionFog => 'Sisli';

  @override
  String get weatherConditionRimeFog => 'Kırağı oluşturan sis';

  @override
  String get weatherConditionLightDrizzle => 'Hafif çisenti';

  @override
  String get weatherConditionModerateDrizzle => 'Orta şiddette çisenti';

  @override
  String get weatherConditionDenseDrizzle => 'Yoğun çisenti';

  @override
  String get weatherConditionLightFreezingDrizzle => 'Hafif donan çisenti';

  @override
  String get weatherConditionDenseFreezingDrizzle => 'Yoğun donan çisenti';

  @override
  String get weatherConditionLightRain => 'Hafif yağmur';

  @override
  String get weatherConditionModerateRain => 'Orta şiddette yağmur';

  @override
  String get weatherConditionHeavyRain => 'Şiddetli yağmur';

  @override
  String get weatherConditionLightFreezingRain => 'Hafif donan yağmur';

  @override
  String get weatherConditionHeavyFreezingRain => 'Şiddetli donan yağmur';

  @override
  String get weatherConditionLightSnowfall => 'Hafif kar yağışı';

  @override
  String get weatherConditionModerateSnowfall => 'Orta şiddette kar yağışı';

  @override
  String get weatherConditionHeavySnowfall => 'Yoğun kar yağışı';

  @override
  String get weatherConditionSnowGrains => 'Kar tanecikleri';

  @override
  String get weatherConditionLightRainShowers => 'Hafif sağanak yağmur';

  @override
  String get weatherConditionModerateRainShowers =>
      'Orta şiddette sağanak yağmur';

  @override
  String get weatherConditionViolentRainShowers =>
      'Çok şiddetli sağanak yağmur';

  @override
  String get weatherConditionLightSnowShowers => 'Hafif kar sağanağı';

  @override
  String get weatherConditionHeavySnowShowers => 'Yoğun kar sağanağı';

  @override
  String get weatherConditionThunderstorm => 'Gök gürültülü fırtına';

  @override
  String get weatherConditionThunderstormLightHail =>
      'Hafif doluyla birlikte gök gürültülü fırtına';

  @override
  String get weatherConditionThunderstormHeavyHail =>
      'Şiddetli doluyla birlikte gök gürültülü fırtına';

  @override
  String get documentsImportFromFiles => 'Dosyalar’dan içe aktar';

  @override
  String get sonarTubeOpenUrl => 'URL aç';

  @override
  String get sonarTubeUrlPrompt => 'Bir YouTube videosunun URL’sini yapıştırın';

  @override
  String get sonarMusicAll => 'Tümü';

  @override
  String get sonarMusicSong => 'Şarkılar';

  @override
  String get sonarMusicVideo => 'Müzik videoları';

  @override
  String get sonarMusicAlbum => 'Albümler';

  @override
  String get sonarMusicAllAlbums => 'Tüm albümler';

  @override
  String get sonarMusicArtist => 'Sanatçılar';

  @override
  String get sonarMusicPlaylist => 'Çalma listeleri';

  @override
  String get sonarMusicFavorites => 'Favoriler';

  @override
  String get sonarMusicRecent => 'Son çalınanlar';

  @override
  String get sonarMusicOpen => 'URL aç';

  @override
  String get sonarMusicLoad => 'Daha fazla yükle';

  @override
  String get sonarMusicArtistOpen => 'Sanatçıya git';

  @override
  String get sonarMusicAlbumOpen => 'Albüme git';

  @override
  String get sonarMusicPlayAll => 'Tümünü çal';

  @override
  String get sonarMusicShare => 'Paylaş';

  @override
  String get sonarMusicAdd => 'Favorilere ekle';

  @override
  String get sonarMusicRemove => 'Favorilerden kaldır';

  @override
  String get sonarMusicEmpty => 'Sonuç bulunamadı';

  @override
  String get sonarMusicInvalid => 'Bu öğe açılamıyor';

  @override
  String get sonarMusicDescription => 'Açıklama';

  @override
  String get sonarMusicShuffle => 'Karışık çal';

  @override
  String get sonarMusicSave => 'Medyayı kaydet';

  @override
  String get sonarMusicSuggest => 'Öneriler';

  @override
  String get sonarMusicSearchHint => 'Şarkı, sanatçı veya albüm';

  @override
  String get catalogUntitled => 'Başlıksız';

  @override
  String get catalogUnknownAuthor => 'Bilinmeyen yazar';

  @override
  String get librivoxChapterFallback => 'Bölüm';

  @override
  String get internetArchiveAudioFallback => 'Ses kaydı';

  @override
  String librivoxHttpError(int statusCode) {
    return 'LibriVox hatası: $statusCode';
  }

  @override
  String get librivoxBookNotFound => 'Sesli kitap bulunamadı.';

  @override
  String internetArchiveHttpError(int statusCode) {
    return 'Internet Archive hatası: $statusCode';
  }

  @override
  String poetryDbHttpError(int statusCode) {
    return 'PoetryDB hatası: $statusCode';
  }

  @override
  String get cloudFilePickerLoading => 'Dosya yükleniyor';

  @override
  String get cloudFilePickerPreparing => 'Buluttaki dosya hazırlanıyor…';

  @override
  String get cloudFilePickerUnknownSize => 'Yükleniyor…';

  @override
  String get cloudFilePickerCancelling => 'İptal ediliyor…';

  @override
  String get audioPlaybackNotificationChannelName => 'Ses oynatma';

  @override
  String get documentExportFallbackName => 'Belge';

  @override
  String get documentExportAudiobookSuffix => 'sesli kitap';

  @override
  String get convertMediaWavFloat32 => '32 bit kayan nokta';

  @override
  String get cloudFilePickerCopying => 'Dosya Sonarpad’e kopyalanıyor';

  @override
  String get audioDescriptionNonverbalVocals =>
      'Sözsüz insan sesleri sırasında betimlemelere izin ver';

  @override
  String get importVideoFromGallery => 'Galeriden seç';

  @override
  String get sharedVideoOpen => 'Videoyu aç';

  @override
  String get videoTypeUnavailable => 'Bu tür videolar açılamıyor.';

  @override
  String get developerReportEmailOptional =>
      'E-posta (isteğe bağlı, yanıt için)';

  @override
  String get developerReportEmailInvalid =>
      'Geçerli bir e-posta adresi girin veya alanı boş bırakın.';

  @override
  String get convertMediaDestination => 'Dönüştürülen dosyaların hedefi';

  @override
  String get exportAskEveryTime => 'Her seferinde sor';

  @override
  String get selectAudioTrack => 'Ses parçası seç';

  @override
  String get radioSearchSongWithSonarMusic => 'Şarkıyı SonarMusic ile ara';

  @override
  String get radioRecognizeSong => 'Şarkıyı tanı';

  @override
  String get radioSongListening => 'Şarkı tanınıyor…';

  @override
  String get radioSongNoMatch => 'Şarkı tanınmadı.';

  @override
  String get radioSongFailed => 'Şarkı tanınamadı. Tekrar deneyin.';

  @override
  String get castToDevice => 'Bir cihaza yayınla';

  @override
  String get castAirPlay => 'AirPlay cihazı seç';

  @override
  String get castFormatRejected => 'Bu cihaz bu biçimi desteklemiyor.';

  @override
  String get castNoDevices =>
      'Cihaz bulunamadı. Aynı Wi-Fi ağına bağlı olduklarını kontrol edip tekrar deneyin.';

  @override
  String get castFailure =>
      'Yayın başarısız oldu veya bağlantı kesildi. Bu cihazda devam edebilirsiniz.';

  @override
  String get castResumeHere => 'Bu cihazda devam et';

  @override
  String get settingsShowCast =>
      'Uyumlu oynatıcılarda «Bir cihaza yayınla» göster';

  @override
  String get castStop => 'Yayını durdur';

  @override
  String get settingsHideCalendarSaints => 'Takvimde azizleri gizle';

  @override
  String get markdownFormat => 'Markdown (.md)';

  @override
  String get htmlFormat => 'HTML (.html)';

  @override
  String get recordingNotAdvancing =>
      'Kayıt yeni veri almıyor. Bağlantınızı kontrol edin ve gerekirse kaydı yeniden başlatın.';

  @override
  String get sonarTubeChannelCourses => 'Kurslar';

  @override
  String get sonarTubeChannelPodcasts => 'Podcastler';

  @override
  String get favoriteVideosLatest => 'Son videolar';

  @override
  String get favoriteVideosTitle => 'Favorilerden son videolar';

  @override
  String get favoriteVideosPartial =>
      'Bazı kanallar yüklenemedi. Diğer kanalların videoları gösteriliyor.';

  @override
  String get favoritesSortAlphabetically => 'Alfabetik sırala';

  @override
  String get saveMediaContent => 'İçeriği kaydet';

  @override
  String get saveMp4WithAudiodescription => 'Sesli betimlemeli MP4';

  @override
  String get audioDescriptionProjectSegment => 'Yeniden analiz edilecek bölüm';

  @override
  String get audioDescriptionProjectReanalyze => 'Bölümü yeniden analiz et';

  @override
  String get audioDescriptionProjectReanalyzeConfirm =>
      'Seçilen bölüm yeniden analiz edilsin mi? Güncellenen metinler, kayıtlı zamanlamalar korunarak ilgili betimlemelerin yerini alır. Yeni betimlemeler yalnızca uygun boşluklara eklenir. Sesli betimlemeli dosyanın yeniden dışa aktarılması gerekir.';

  @override
  String get convertMediaDocumentAudiobookHint =>
      'Bir belgeyi sesli kitaba dönüştürmek için Belgeler → Dosyalardan içe aktar yolunu izleyin. İçe aktardıktan sonra Belgeyi dışa aktar → MP3 sesli kitap (.mp3) seçeneğini seçin.';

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
      'RaiPlay birkaç denemeden sonra oynatılabilir bir adres döndürmedi. İçerik geçici olarak kullanılamıyor olabilir. Lütfen daha sonra tekrar deneyin.';

  @override
  String get concertsTicketOneLogin => 'TicketOne hesabınızla giriş yapın';

  @override
  String get concertsTicketOneRegister => 'Yeni TicketOne hesabı oluşturun';

  @override
  String get savePdfWithoutPassword => 'PDF’yi parolasız kaydet';

  @override
  String get pdfUnprotectedCopyDescription =>
      'PDF’nin düzenini ve içeriğini koruyarak parolasız bir kopyasını kaydedin. Özgün PDF değişmeden kalır.';

  @override
  String get onlineDictionaryTitle => 'Çevrimiçi sözlük';

  @override
  String get onlineDictionaryWord => 'Sözcük:';

  @override
  String get onlineDictionaryLanguage => 'Sözlük dili:';

  @override
  String get onlineDictionaryDefinitions => 'Tanımlar';

  @override
  String get onlineDictionarySynonyms => 'Eş anlamlılar';

  @override
  String get onlineDictionaryNotFound => 'Sözcük bulunamadı.';

  @override
  String get onlineDictionaryLimited => 'Sonuç çok büyük. Aramayı daraltın.';

  @override
  String get onlineDictionaryTranslation => 'Çeviri dili:';

  @override
  String get onlineDictionaryNone => 'Yok';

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
  String get podcastRecorderTitle => 'Podcast kaydet';

  @override
  String get podcastRecorderHint =>
      'Yalnızca mikrofon kaydedilir. İsteğe bağlı fon müziği sonunda eklenir. Ses düzeyleri kaydın tamamına uygulanır. Ekran okuyucunun hoparlörden kayda girmemesi için kulaklık kullanın. Uygulama değiştirmek veya ekranı kilitlemek için arka planda kaydı etkinleştirin; aksi takdirde kayıt duraklatılır. Stereo, mikrofona ve cihaza bağlıdır.';

  @override
  String get podcastRecorderMicVolume => 'Mikrofon ses düzeyi';

  @override
  String get podcastRecorderMusicVolume => 'Fon müziği ses düzeyi';

  @override
  String get podcastRecorderListenToMusic =>
      'Kayıt sırasında fon müziğini dinle. Mikrofonun fon müziğini de kaydetmesini önlemek için kulaklık kullanın.';

  @override
  String get podcastRecorderChooseMusic => 'Fon müziği seç (isteğe bağlı)';

  @override
  String get podcastRecorderRemoveMusic => 'Fon müziğini kaldır';

  @override
  String get podcastRecorderReady =>
      'Kayıt hazır. Ses düzeylerini ayarlayın, dinleyin ve kaydedin.';

  @override
  String get podcastRecorderRecovered =>
      'Önceki kayıt kurtarıldı. Dinleyebilir ve kaydedebilirsiniz.';

  @override
  String get podcastRecorderPermission =>
      'Kayıt yapmak için cihaz ayarlarından mikrofon erişimine izin verin.';

  @override
  String get podcastRecorderLeave =>
      'Çıkılsın mı? Kayıt durdurulacak ve sonraki açılış için saklanacak.';

  @override
  String get podcastRecorderDiscard =>
      'Bu kayıt silinsin mi? Belgeler’e önceden kaydedilmiş kopyalar korunur.';

  @override
  String get podcastRecorderChooseIntro => 'Açılış müziği seç (isteğe bağlı)';

  @override
  String get podcastRecorderChooseOutro => 'Kapanış müziği seç (isteğe bağlı)';

  @override
  String get podcastRecorderRemoveIntro => 'Açılış müziğini kaldır';

  @override
  String get podcastRecorderRemoveOutro => 'Kapanış müziğini kaldır';

  @override
  String get dutch => 'Felemenkçe';

  @override
  String get newsTranslateToInterface => 'Türkçeye çevir';

  @override
  String get newsTranslationCompleted => 'Çeviri tamamlandı';

  @override
  String get newsTranslating => 'Çevriliyor';

  @override
  String get newsShowOriginal => 'Orijinal makaleyi göster';

  @override
  String get newsTranslationFailed =>
      'Çeviri başarısız oldu. Tekrar deneyin; orijinal makale hâlâ kullanılabilir.';

  @override
  String get newsTranslationPartial =>
      'Kısmi çeviri: bir hata oluştu. Yalnızca çevrilmiş bölümler gösteriliyor. Orijinal makaleye dönebilirsiniz.';

  @override
  String get translateDocument => 'Belgeyi çevir';

  @override
  String get translationTargetLanguage => 'Hedef dil';

  @override
  String get startTranslation => 'Çeviriyi başlat';

  @override
  String get documentTranslatedSuffix => 'çevrilmiş';

  @override
  String get documentTranslationPartial =>
      'Kısmi çeviri: bir hata çeviriyi durdurdu. Yeni belge çevrilmiş bölümleri içerir. Orijinal belge değiştirilmedi.';

  @override
  String get documentTranslationTextOnly =>
      'Çeviri, orijinal düzen korunmadan yeni bir metin belgesi (.txt) olarak kaydedilir.';

  @override
  String get translatorTitle => 'Çevirmen';

  @override
  String get translationSourceLanguage => 'Kaynak dil';

  @override
  String get translationDetectLanguage => 'Otomatik algıla';

  @override
  String get translationInputText => 'Çevrilecek metin';

  @override
  String get translationChooseFile => 'Dosya seç';

  @override
  String get translationResult => 'Çeviri sonucu';

  @override
  String get translationTranslatedText => 'Çevrilmiş metin';

  @override
  String get translationOriginalText => 'Orijinal metin';

  @override
  String get translationSave => 'Çeviriyi kaydet';

  @override
  String get translationLibraryDocuments => 'Belgeler · Sonarpad';

  @override
  String get sonarTubeChooseTranscriptLanguage => 'Transkripsiyon dilini seçin';

  @override
  String get sonarTubeAutomaticCaptions => 'Otomatik oluşturulan altyazılar';

  @override
  String get mediaCutterSaveScope => 'Ne kaydedilsin';

  @override
  String get mediaCutterSaveAll => 'Tüm dosyayı kaydet';

  @override
  String mediaCutterSaveOnlyPart(int part) {
    return 'Yalnızca $part. bölümü kaydet';
  }

  @override
  String get mediaCutterExportVideo => 'Sesi video olarak dışa aktar';

  @override
  String get mediaCutterAudioOnly => 'Yalnızca ses';

  @override
  String get mediaCutterBlackVideo => 'Siyah görüntülü video';

  @override
  String get mediaCutterImageVideo => 'Seçilen resimle video';

  @override
  String get mediaCutterChooseImage => 'Resim seç';

  @override
  String get mediaCutterGoToTime => 'Zamana git…';

  @override
  String get mediaCutterTimeHint => 'Saniye, mm:ss veya hh:mm:ss';

  @override
  String get mediaCutterInvalidTime =>
      'Dosya süresi içinde geçerli bir zaman girin.';

  @override
  String get mediaCutterClearMarkers => 'İşaretçileri temizle';

  @override
  String get mediaCutterMarkersCleared =>
      'İşaretçiler temizlendi. Uygulanan kesimler korundu.';

  @override
  String get mediaCutterInsertMedia => 'Başka dosya ekle…';

  @override
  String get mediaCutterInsertBefore => 'Şunun önüne ekle…';

  @override
  String get mediaCutterAtEnd => 'Sona';

  @override
  String get mediaCutterMediaInserted =>
      'Dosya eklendi. Mevcut kesimler ve efektler korundu.';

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
  String get cloudSyncLocalSaveFailed =>
      'SonarPad eşitleme verilerini bu cihaza kaydetmeyi tamamlayamadı. Lütfen tekrar deneyin.';

  @override
  String get cloudSyncFailed =>
      'Sync failed. Local data is preserved. Check your connection and retry. If this device was revoked, disconnect it and connect again.';

  @override
  String get cloudSyncBadCode =>
      'Invalid or expired code. Generate a new code on the other device.';

  @override
  String get cloudSyncCollections => 'Favoriler ve koleksiyonlar';

  @override
  String get cloudSyncPreferences => 'Modül tercihleri';

  @override
  String get sonarTubeSearchVideos => 'Videolar';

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
  String get clearFavorites => 'Favorileri temizle';

  @override
  String get confirmClearFavorites =>
      'Bu bölümdeki tüm favorileri kaldırmak istediğinizden emin misiniz?';

  @override
  String get clearPodcastSubscriptions => 'Tüm abonelikleri kaldır';

  @override
  String get confirmClearPodcastSubscriptions =>
      'Tüm podcast aboneliklerini kaldırmak istediğinizden emin misiniz? İndirilen dosyalar silinmez.';

  @override
  String get podcastRecorderChannels => 'Kayıt kanalları';

  @override
  String get podcastRecorderMono => 'Mono';

  @override
  String get podcastRecorderStereo => 'Stereo';

  @override
  String get podcastRecorderBackground => 'Arka planda kayda devam et';

  @override
  String get alphabeticalSortCompleted => 'Alfabetik sıralama tamamlandı.';

  @override
  String get weatherDailySituation => 'Günlük hava tahmini';

  @override
  String get podcastBookmarks => 'Podcast yer imleri';

  @override
  String get podcastNoBookmarks => 'Podcast yer imi yok.';

  @override
  String audioDescriptionRepairText(
    String time,
    String actual,
    String available,
  ) {
    return '$time konumundaki açıklama $actual sn sürüyor; kullanılabilir süre $available sn. Metni kısaltmak ister misiniz?';
  }

  @override
  String get mediaCutterAudioCutMode => 'Ses kesme modu';

  @override
  String get mediaCutterAudioCutAuto => 'Otomatik: mümkünse yeniden kodlamadan';

  @override
  String get mediaCutterAudioCutPrecise => 'Yeniden kodlayarak hassas kesim';

  @override
  String recordingScheduleMissed(String title) {
    return '“$title” için zamanlanmış kayıt tamamlanmadı: Sonarpad program bittikten sonra yeniden açıldı.';
  }

  @override
  String get manageAllBookmarks => 'Tüm yer işaretlerini yönet';

  @override
  String get noSavedBookmarks => 'Kayıtlı yer işareti yok.';

  @override
  String get deleteAllBookmarks => 'Tüm yer işaretlerini sil';

  @override
  String get deleteAllBookmarksConfirmation =>
      'Tüm yer işaretleri silinsin mi? Belgeler ve medya dosyaları silinmeyecek.';

  @override
  String get splitDocument => 'Belgeyi böl';

  @override
  String get splitMethod => 'Bölme yöntemi';

  @override
  String get splitByParts => 'Parçalara böl';

  @override
  String get splitByCharacters => 'Karakter sayısına göre böl';

  @override
  String get splitPartCount => 'Parça sayısı';

  @override
  String get splitCharacterCount => 'Parça başına karakter';

  @override
  String get splitCustom => 'Özel';

  @override
  String splitRange(int max) {
    return '1 ile $max arasında bir sayı girin.';
  }

  @override
  String splitSaved(int count) {
    return 'Belgelere kaydedilen parça sayısı: $count.';
  }

  @override
  String get splitMediaFile => 'Medya dosyasını böl';

  @override
  String get la7ProtectedContentTitle => 'Korumalı içerik';

  @override
  String get la7RetryInSafari => 'Safari’de yeniden dene';

  @override
  String get la7OpenProtectedEpisodePrompt =>
      'Bölümü Sonarpad’in yerleşik tarayıcısında oynatmak ister misiniz? LA7 bir çerez bildirimi gösterirse Sonarpad kabul etmeden devam etmeyi seçecektir.';
}
