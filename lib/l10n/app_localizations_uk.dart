// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get libraReadingTest => 'Перевірити читання за допомогою Libra TTS';

  @override
  String get libraReadingTestInfo =>
      'Ніна двічі прочитає той самий короткий випуск новин італійською. Тест можна зупинити будь-коли. Час буде збережено в журналі діагностики.';

  @override
  String get libraExportEngine =>
      'Libra TTS. Якісний голос, що генерується повністю на пристрої. Генерування може тривати деякий час.';

  @override
  String get libraTtsName => 'Libra TTS';

  @override
  String get libraCpuChoose => 'Скільки потоків використовувати для читання?';

  @override
  String libraCpuResult(int threads, String seconds) {
    return 'Кількість потоків: $threads, середній час: $seconds с';
  }

  @override
  String libraCpuApplied(int threads) {
    return 'Libra TTS тепер використовує таку кількість потоків: $threads.';
  }

  @override
  String get libraCpuTest =>
      'Перевірити швидкість Libra TTS з різною кількістю потоків';

  @override
  String get libraCpuTestDone =>
      'Перевірку завершено. Час записано в журнал, яким можна поділитися, надіславши діагностику.';

  @override
  String get libraRemoveModel => 'Видалити модель Libra TTS із пристрою';

  @override
  String get libraRemoveConfirmation =>
      'Видалити модель Libra TTS? Ви зможете завантажити її знову, коли скористаєтеся голосом Libra.';

  @override
  String get libraModelRemoved => 'Модель Libra TTS видалено з пристрою.';

  @override
  String get libraModelBusy =>
      'Модель Libra TTS зараз використовується. Спробуйте ще раз після завершення операції.';

  @override
  String get libraDownloadPrompt =>
      'Завантажити голоси Libra TTS для читання офлайн? Обсяг завантаження — 778 МБ. Для встановлення потрібно 3 ГБ вільного місця.';

  @override
  String get cinemaTrailerRegion => 'Цей трейлер недоступний у вашій країні.';

  @override
  String get cinemaNoPlayableFormat =>
      'На YouTube немає формату, у якому можна відтворити цей трейлер.';

  @override
  String get convertMediaVideoQuality => 'Якість відео';

  @override
  String get convertMediaOriginalQuality => 'Початкова якість';

  @override
  String sonarTubeScheduledVideoUnavailable(String schedule) {
    return '$schedule. Наразі це відео недоступне.';
  }

  @override
  String get filterByLetter => 'Фільтрувати за першою літерою';

  @override
  String get sonarpadAudiodescriptionsSearchLabel =>
      'Шукати аудіоописи Sonarpad';

  @override
  String get goToPreviousFile => 'Перейти до попереднього файлу';

  @override
  String get goToNextFile => 'Перейти до наступного файлу';

  @override
  String get playEntireFolder => 'Відтворити всю папку';

  @override
  String get resumeFolderPlayback => 'Продовжити відтворення папки';

  @override
  String get documentsSortByDateAdded => 'Сортувати за датою додавання';

  @override
  String get documentsSortedByDateAdded =>
      'Документи відсортовано за датою додавання, від найновіших.';

  @override
  String get hideVideoControls => 'Приховати елементи керування відео';

  @override
  String get showVideoControls => 'Показати елементи керування відео';

  @override
  String get audioDescriptionDialogueOverlap =>
      'Дозволити аудіоописи під час діалогів і коментарів';

  @override
  String get placesPhoneQuery => 'Введіть номер телефону';

  @override
  String get placesPhoneInvalid =>
      'Введіть дійсний номер телефону разом із кодом міста або країни.';

  @override
  String get routeDeparture => 'Відправлення';

  @override
  String get routeLeaveNow => 'Вирушити зараз';

  @override
  String get routeLeaveAt => 'Вирушити о';

  @override
  String get routeDepartureTimeZone => 'Часовий пояс відправлення';

  @override
  String get placesPeopleSearch => 'Пошук людей';

  @override
  String get placesPhoneSearch => 'Пошук номера телефону';

  @override
  String get cloudSyncConfirmDeletions => 'Підтвердити видалення';

  @override
  String get cloudSyncDeleteOutgoing =>
      'Видалити ці елементи з хмари та інших пристроїв? Виберіть Ні, якщо ви цього не запитували.';

  @override
  String get cloudSyncDeleteIncoming =>
      'Видалити ці елементи з цього пристрою за даними хмари? Виберіть Ні, якщо ви цього не запитували.';

  @override
  String get cloudSyncDeletionPending =>
      'Неочікуване видалення заблоковано. Видалення синхронізуються лише за явною командою.';

  @override
  String get cloudSyncFavoriteArticles => 'Улюблені статті';

  @override
  String get routeTransit => 'Громадський транспорт';

  @override
  String get placesCategory => 'Категорія';

  @override
  String get placesAddress => 'Адреса';

  @override
  String get placesPhone => 'Телефон';

  @override
  String get placesWebsite => 'Вебсайт';

  @override
  String get placesRating => 'Оцінка: %stars% із 5 зірок';

  @override
  String get placesReviews => ' (відгуків: %count%)';

  @override
  String get placesUnavailable => 'недоступно';

  @override
  String get placesStatus => 'Стан роботи';

  @override
  String get placesHours => 'Години роботи';

  @override
  String get placesHoursMissing => 'Години роботи недоступні';

  @override
  String get placesToday => 'Сьогодні';

  @override
  String get placesTomorrow => 'Завтра';

  @override
  String get placesRange => 'з %start% до %end%';

  @override
  String get placesNextDay => ' наступного дня';

  @override
  String get placesQuery => 'Введіть місце або підприємство';

  @override
  String get placesLocation => 'Місто / Адреса (необов’язково)';

  @override
  String get appTitle => 'Sonarpad';

  @override
  String get appLanguage => 'Мова застосунку';

  @override
  String get settingsTheme => 'Тема застосунку';

  @override
  String get settingsThemeSystem => 'Системна';

  @override
  String get settingsThemeLight => 'Світла';

  @override
  String get settingsThemeDark => 'Темна';

  @override
  String get settingsWeatherTemperatureUnit => 'Одиниця температури погоди';

  @override
  String get weatherTemperatureCelsius => 'Цельсій (°C)';

  @override
  String get weatherTemperatureFahrenheit => 'Фаренгейт (°F)';

  @override
  String get homeSemanticsLabel => 'Sonarpad, головний екран';

  @override
  String get settings => 'Налаштування';

  @override
  String get settingsHint => 'Відкрити налаштування';

  @override
  String get info => 'Про застосунок';

  @override
  String get infoHint => 'Відкрити інформацію про застосунок';

  @override
  String get categoryReading => 'Читання та документи';

  @override
  String get categoryMedia => 'Медіа та розваги';

  @override
  String get sonarTubeTitle => 'SonarTube';

  @override
  String get sonarTubeSearchLabel =>
      'Пошук відео, каналів або списків відтворення';

  @override
  String get sonarTubeSearchType => 'Тип пошуку';

  @override
  String get sonarTubeSearchAll => 'Усе';

  @override
  String get sonarTubeSearchPlaylists => 'Плейлисти';

  @override
  String get sonarTubeSearchChannels => 'Канали';

  @override
  String get calendarReminderHasTime => 'Установити час';

  @override
  String get sonarTubeSearchPrompt =>
      'Введіть запит, щоб знайти відео, канали та списки відтворення.';

  @override
  String get sonarTubeNoResults => 'Відео не знайдено.';

  @override
  String get sonarTubeLoadMore => 'Завантажити більше результатів';

  @override
  String get sonarTubeVideo => 'Відео';

  @override
  String get sonarTubeChannel => 'Канал';

  @override
  String get sonarTubePlaylist => 'Список відтворення';

  @override
  String get sonarTubeLive => 'Наживо';

  @override
  String get sonarTubeResolving => 'Підготовка відео…';

  @override
  String get sonarTubeFavorites => 'Вибране';

  @override
  String get sonarTubeSortVideos => 'Сортувати відео';

  @override
  String get sonarTubeSortNewest => 'Найновіші';

  @override
  String get sonarTubeSortOldest => 'Найстаріші';

  @override
  String get sonarTubeSortPopular => 'Популярні';

  @override
  String get sonarTubeVideoFavorites => 'Улюблені відео';

  @override
  String get sonarTubeChannelFavorites => 'Улюблені канали';

  @override
  String get sonarTubeNoVideoFavorites =>
      'Немає улюблених відео або списків відтворення.';

  @override
  String get sonarTubeNoChannelFavorites => 'Немає улюблених каналів.';

  @override
  String get sonarTubeAddChannelFavorite => 'Додати канал до вибраного';

  @override
  String get sonarTubeRemoveChannelFavorite => 'Видалити канал із вибраного';

  @override
  String get sonarTubeRecentVideos => 'Нещодавні відео';

  @override
  String get sonarTubeDeleteRecentVideo => 'Видалити відео';

  @override
  String get sonarTubeNoRecentVideos => 'Немає нещодавніх відео.';

  @override
  String get sonarTubeConfirmClearHistory =>
      'Справді очистити історію нещодавніх відео?';

  @override
  String get sonarTubeNoFavorites =>
      'Немає улюблених відео, каналів або списків відтворення.';

  @override
  String get sonarTubeAddFavorite => 'Додати до вибраного';

  @override
  String get sonarTubeShareVideo => 'Поділитися відео';

  @override
  String get sonarTubePreviousTrack => 'Перейти до попереднього відео';

  @override
  String get sonarTubeNextTrack => 'Перейти до наступного відео';

  @override
  String get sonarTubeShareChannel => 'Поділитися каналом';

  @override
  String get sonarTubeSharePlaylist => 'Поділитися списком відтворення';

  @override
  String get sonarTubeRemoveFavorite => 'Видалити з вибраного';

  @override
  String sonarTubeFavoriteAdded(String name) {
    return '$name додано до вибраного.';
  }

  @override
  String sonarTubeFavoriteRemoved(String name) {
    return '$name видалено з вибраного.';
  }

  @override
  String get categoryUtilities => 'Пошук та інструменти';

  @override
  String get voiceDictionaryTitle => 'Словник вимови';

  @override
  String get voiceDictionaryAdd => 'Додати записи до словника';

  @override
  String get voiceDictionaryOriginalWord => 'Початкове слово';

  @override
  String get voiceDictionaryReplacementWord => 'Заміна';

  @override
  String get voiceDictionaryMatchCase => 'Враховувати регістр';

  @override
  String get voiceDictionaryIgnoreCase => 'Не враховувати регістр';

  @override
  String get voiceDictionaryEntries => 'Записи словника';

  @override
  String get voiceDictionaryEmpty => 'У словнику немає записів.';

  @override
  String get voiceDictionaryRemove => 'Видалити вибраний запис';

  @override
  String get voiceDictionaryOriginalRequired => 'Введіть початкове слово.';

  @override
  String get convertMediaTitle => 'Конвертувати медіа';

  @override
  String get convertMediaInput => 'Файл для конвертації';

  @override
  String get convertMediaOutput => 'Папка збереження';

  @override
  String get convertMediaImage => 'Зображення';

  @override
  String get convertMediaBrowse => 'Огляд...';

  @override
  String get convertMediaFormat => 'Формат';

  @override
  String get convertMediaBitrate => 'Бітрейт (кбіт/с)';

  @override
  String get convertMediaOggQuality => 'Якість (q)';

  @override
  String get convertMediaFlacCompression => 'Рівень стиснення';

  @override
  String get convertMediaWavBitDepth => 'Розрядність WAV';

  @override
  String get convertMediaReady => 'Готово.';

  @override
  String get convertMediaRunning => 'Конвертація...';

  @override
  String get convertMediaDone => 'Конвертацію завершено.';

  @override
  String get convertMediaButton => 'Конвертувати медіа';

  @override
  String get convertMediaNoInput => 'Виберіть файл для конвертації.';

  @override
  String get convertMediaNoOutput => 'Виберіть папку збереження.';

  @override
  String get convertMediaOutputNotWritable =>
      'Вибрана папка недоступна для прямого запису. Файл буде збережено у внутрішній папці Sonarpad; після завершення конвертації ним можна буде поділитися або зберегти у програмі «Файли».';

  @override
  String get convertMediaNoImage => 'Виберіть зображення для відео.';

  @override
  String get convertMediaSamePath =>
      'Конвертований файл має відрізнятися від вихідного.';

  @override
  String get convertMediaInvalidBitrate =>
      'Некоректний бітрейт. Введіть значення від 64 до 320 кбіт/с.';

  @override
  String convertMediaFailed(Object error) {
    return 'Помилка конвертації: $error';
  }

  @override
  String get donations => 'Пожертви';

  @override
  String get donationsHint => 'Підтримати розвиток Sonarpad';

  @override
  String get loading => 'Завантаження';

  @override
  String get ttsVoiceLanguage => 'Мова голосу TTS';

  @override
  String get ttsVoice => 'Голос TTS';

  @override
  String get saveSettings => 'Зберегти налаштування';

  @override
  String get settingsSaved => 'Налаштування збережено.';

  @override
  String get settingsSavedTitle => 'Налаштування збережено';

  @override
  String get sonarpadCodeValidTitle => 'Код дійсний';

  @override
  String get sonarpadCodeValidMessage =>
      'Код Sonarpad правильний. Налаштування збережено.';

  @override
  String get sonarpadCodeInvalidTitle => 'Недійсний код';

  @override
  String get sonarpadCodeInvalidMessage =>
      'Код Sonarpad недійсний. Перевірте, чи ви скопіювали його без зайвих пробілів.';

  @override
  String get streamingEditionChanges =>
      'Розширено підтримку потокового відтворення аудіо та відео.';

  @override
  String get audioCatalogChanges =>
      'Слухайте онлайн аудіокниги LibriVox та аудіозаписи Internet Archive. Розпізнавайте пісні на радіо за допомогою Shazam.';

  @override
  String get saveCatalogLink => 'Зберегти посилання в документах';

  @override
  String get catalogLinkSaved => 'Посилання збережено в документах.';

  @override
  String get podcastEditionChanges =>
      'Створюйте аудіоописи власних відео за допомогою ШІ, визначайте персонажів через TMDB і записуйте подкасти з мікрофона. Шукайте подкасти в Apple Podcasts і Spreaker та слухайте випуски онлайн без збереження на пристрої.';

  @override
  String get localMediaEditionDescription =>
      'У Sonarpad можна читати й редагувати документи, слухати тексти та переглядати новини. Власні аудіо- й відеофайли можна відтворювати, конвертувати, обрізати й об’єднувати, а також відновлювати відтворення із закладок.';

  @override
  String get readingEditionDescription =>
      'У цій версії Sonarpad можна читати й редагувати документи, слухати тексти за допомогою синтезу мовлення та переглядати новини. Розділ «Медіа» й аудіокаталоги LibriVox та Internet Archive не включено.';

  @override
  String get infoDescription =>
      'Sonarpad — простий застосунок із багатьма функціями. Він створений доступним для VoiceOver для незрячих і слабозорих людей та дає змогу слухати новини, шукати подкасти й підписуватися на них, імпортувати статті Wikipedia, додавати документи до бібліотеки, зберігати й редагувати їх. Sonarpad постійно оновлюється, а кожна функція створюється, щоб полегшувати повсякденне життя.';

  @override
  String get infoAuthor => 'Автор: Ambrogio Riili';

  @override
  String get donationsIntro =>
      'Спочатку Sonarpad було створено для особистих потреб, але з часом він перетворився на ширший застосунок. Його розвиток потребує постійної роботи: удосконалення функцій, виправлення помилок, пошуку нових ідей і ретельного тестування кожної можливості.\n\nЯкщо Sonarpad корисний для вас і ви хочете підтримати його розвиток, ви можете зробити пожертву.';

  @override
  String get donationsPaypalDesc =>
      'Ви можете зробити пожертву через PayPal за цим посиланням:\nhttps://www.paypal.me/ambrogio86\nЯкщо можливо, додайте «Sonarpad» як примітку до платежу.';

  @override
  String get donationsBankDesc =>
      'Ви також можете зробити пожертву банківським переказом на рахунок Ambrogio Riili.\nIBAN: IT77W0306901020100000064149\nЯкщо можливо, вкажіть зрозуміле призначення платежу, наприклад «Sonarpad».';

  @override
  String get donationsThanks =>
      'Кожного, хто підтримує проєкт, буде згадано в застосунку та в репозиторії GitHub, якщо людина не бажає залишитися анонімною або використати псевдонім.\n\nДякуємо Jiri Holzinger і Paola Vagata за їхній внесок.\nЗа чеський переклад дякуємо Radek Žalud і Jiri Holzinger.\nЗа іспанський переклад дякуємо Arturo Fernandez Rivas.\n\nВелика подяка Leonardo Graziano, Paolo Marcelli, Tiziano Ferraro та всій групі Tecnologia accessibile за всю їхню підтримку в щоденному вдосконаленні цього чудового проєкту.';

  @override
  String get news => 'Новини';

  @override
  String get newsHint => 'Відкрити новини з RSS Google News';

  @override
  String get podcasts => 'Подкасти';

  @override
  String get podcastsHint =>
      'Підписуватися на подкасти, відтворювати або завантажувати епізоди';

  @override
  String get importFromWikipedia => 'Wikipedia';

  @override
  String get wikipediaHint => 'Знайти статтю Wikipedia та імпортувати текст';

  @override
  String get newsCategoryTop => 'Головні новини';

  @override
  String get settingsHomeGrouping =>
      'Групувати значки головного екрана за категоріями';

  @override
  String get settingsHomeGroupingHint =>
      'Якщо вимкнено, основні значки відображатимуться одним списком без підпапок';

  @override
  String get newsCategoryMyCity => 'Моє місто';

  @override
  String get newsLocalCityLabel => 'Введіть своє місто';

  @override
  String get newsLocalCityHint =>
      'Виправити місто, яке використовується для місцевих новин';

  @override
  String get update => 'Оновити';

  @override
  String get moveUp => 'Перемістити вгору';

  @override
  String get moveDown => 'Перемістити вниз';

  @override
  String get hide => 'Видалити';

  @override
  String get moveToPosition => 'Перемістити на позицію';

  @override
  String positionLabel(int position, String targetName) {
    return 'Позиція $position: перед $targetName';
  }

  @override
  String get positionLabelLast => 'Остання позиція';

  @override
  String get restoreHiddenSources => 'Відновити видалені джерела';

  @override
  String get addCustomNewsSource => 'Додати власне RSS-джерело';

  @override
  String get newsSourceName => 'Назва джерела або сайту';

  @override
  String get newsSourceUrlOrSearch =>
      'URL сайту, RSS-канал або слово для пошуку';

  @override
  String get deleteNewsSource => 'Вилучити';

  @override
  String get importRssSourcesFromOpml => 'Імпортувати RSS-джерела з OPML';

  @override
  String get exportRssSourcesToOpml => 'Експортувати RSS-джерела в OPML';

  @override
  String rssImportComplete(int count) {
    return 'Імпортовано RSS-джерел: $count';
  }

  @override
  String rssImportError(Object error) {
    return 'Помилка імпорту RSS: $error';
  }

  @override
  String get rssExportComplete => 'RSS-джерела експортовано';

  @override
  String rssExportError(Object error) {
    return 'Помилка експорту RSS: $error';
  }

  @override
  String get articleTextSemantics => 'Текст статті';

  @override
  String get newsLanguage => 'Мова новин';

  @override
  String get loadingNews => 'Завантаження новин';

  @override
  String error(Object error) {
    return 'Помилка: $error';
  }

  @override
  String get noNewsFound => 'Новин не знайдено';

  @override
  String get loadingArticle => 'Завантаження статті';

  @override
  String get noFullArticleFound =>
      'Повний текст статті недоступний. Показано короткий опис із каналу.';

  @override
  String get italian => 'Італійська';

  @override
  String get english => 'Англійська';

  @override
  String get french => 'Французька';

  @override
  String get spanish => 'Іспанська';

  @override
  String get german => 'Німецька';

  @override
  String get newsSource => 'Джерело новин';

  @override
  String get article => 'Стаття';

  @override
  String get articlePreview => 'Попередній перегляд статті';

  @override
  String get readFullArticle => 'Читати повну статтю';

  @override
  String get extractingReaderArticleText =>
      'Видобування тексту в режимі читання...';

  @override
  String get extractingVisibleArticleText =>
      'Видобування видимого тексту зі сторінки...';

  @override
  String source(String source) {
    return 'Джерело: $source';
  }

  @override
  String get readyStatus => 'Готово.';

  @override
  String get preparingEdgeTts => 'Підготовка читання Edge TTS блоками...';

  @override
  String get noTextToRead => 'Немає тексту для читання.';

  @override
  String chunkCreated(int index, int total) {
    return 'Створено блок $index з $total. Читання триває...';
  }

  @override
  String playingChunk(int index, int total, int size) {
    return 'Відтворюється блок $index з $total ($size байт)...';
  }

  @override
  String readingFinished(int readyChunks, int totalChunks, String libraryPath) {
    return 'Читання завершено. Створено блоків: $readyChunks/$totalChunks. Бібліотека: $libraryPath';
  }

  @override
  String get libraryNotSpecified => 'не вказано';

  @override
  String get readingStopped => 'Читання зупинено.';

  @override
  String edgeTtsError(Object error) {
    return 'Помилка Edge TTS: $error';
  }

  @override
  String audioChunksReady(int readyChunks, int totalChunks) {
    return 'Готові аудіоблоки: $readyChunks / $totalChunks';
  }

  @override
  String get readingInProgress => 'Читання триває...';

  @override
  String get readWithEdgeTts => 'Почати читання';

  @override
  String get stopReading => 'Зупинити читання';

  @override
  String get startReading => 'Почати читання';

  @override
  String get resumeReading => 'Продовжити читання';

  @override
  String get pauseReading => 'Призупинити читання';

  @override
  String get openOriginalArticle => 'Відкрити оригінальну статтю';

  @override
  String get searchPodcasts => 'Шукати подкасти';

  @override
  String get podcastName => 'Назва подкасту';

  @override
  String get podcastSearchHint =>
      'Наприклад: технології, історія, назва подкасту...';

  @override
  String get searchCountry => 'Країна пошуку';

  @override
  String get browsePodcastCountries => 'Перегляд за країнами';

  @override
  String get podcastCountries => 'Країни подкастів';

  @override
  String get podcastCategory => 'Категорія подкасту';

  @override
  String get browsePodcastCategories => 'Перегляд категорій';

  @override
  String get selectedPodcastCategory => 'Вибрана категорія';

  @override
  String get selectedRecently => 'нещодавно вибрано';

  @override
  String get podcastCategories => 'Категорії подкастів';

  @override
  String get countryItaly => 'Італія';

  @override
  String get countryUnitedStatesEnglish => 'Сполучені Штати / англійська';

  @override
  String get countryUnitedKingdom => 'Велика Британія';

  @override
  String get countrySpain => 'Іспанія';

  @override
  String get countryFrance => 'Франція';

  @override
  String get searchInProgress => 'Пошук триває...';

  @override
  String get newsReadArticles => 'Прочитані статті';

  @override
  String get weatherRecentCities => 'Недавні міста';

  @override
  String podcastResultsFound(int count) {
    return 'Знайдено подкастів: $count';
  }

  @override
  String podcastSearchError(Object error) {
    return 'Помилка пошуку подкастів: $error';
  }

  @override
  String subscribedTo(String title) {
    return 'Підписано на $title';
  }

  @override
  String subscriptionError(Object error) {
    return 'Помилка підписки: $error';
  }

  @override
  String podcastSubscriptionError(Object error) {
    return 'Помилка підписки на подкаст: $error';
  }

  @override
  String get searchResults => 'Результати пошуку';

  @override
  String get podcastInfo => 'Інформація про подкаст';

  @override
  String get podcastQuickSubscribe => 'Швидка підписка';

  @override
  String get subscribe => 'Підписатися';

  @override
  String get openPodcast => 'Відкрити подкаст';

  @override
  String get viewEpisodes => 'Переглянути епізоди';

  @override
  String get podcastAuthor => 'Автор';

  @override
  String get noPodcastDescription => 'Опис недоступний.';

  @override
  String get noPodcastResults => 'Подкастів не знайдено.';

  @override
  String get loadingPodcastInfo => 'Завантаження інформації про подкаст';

  @override
  String get podcastArtwork => 'Обкладинка подкасту';

  @override
  String get addFeedUrlManually => 'Додати URL RSS-стрічки вручну';

  @override
  String get podcastFeedUrl => 'URL RSS-стрічки подкасту';

  @override
  String get subscribeFromUrl => 'Підписатися за URL';

  @override
  String get subscribedPodcasts => 'Підписки на подкасти';

  @override
  String get noSubscribedPodcasts =>
      'Немає підписок на подкасти. Знайдіть подкаст і торкніться результату, щоб підписатися.';

  @override
  String get localAudioFiles => 'Локальні аудіофайли';

  @override
  String get noLocalAudioFiles => 'Локальних аудіофайлів не знайдено.';

  @override
  String get importAudioFromITunes => 'Імпортувати локальні аудіофайли';

  @override
  String localAudioFilesFound(int count) {
    return 'Знайдено локальних аудіофайлів: $count';
  }

  @override
  String get importPodcastsFromFile => 'Імпортувати подкасти з файлу';

  @override
  String get exportPodcastsToFile => 'Експортувати подкасти у файл OPML';

  @override
  String podcastImportComplete(int count) {
    return 'Імпортовано подкастів: $count';
  }

  @override
  String podcastImportError(Object error) {
    return 'Помилка імпорту подкастів: $error';
  }

  @override
  String get podcastInvalidOpmlFile =>
      'Недійсний файл. Виберіть файл OPML або XML.';

  @override
  String get podcastExportComplete => 'Подкасти експортовано';

  @override
  String podcastExportError(Object error) {
    return 'Помилка експорту подкастів: $error';
  }

  @override
  String get loadingEpisodes => 'Завантаження епізодів';

  @override
  String get noAudioEpisodesFound => 'У стрічці не знайдено аудіоепізодів.';

  @override
  String get episodes => 'Епізоди';

  @override
  String get episodeActions => 'Дії з епізодом';

  @override
  String downloaded(String path) {
    return 'Завантажено: $path';
  }

  @override
  String episodeError(Object error) {
    return 'Помилка епізоду: $error';
  }

  @override
  String get play => 'Відтворити';

  @override
  String get pause => 'Пауза';

  @override
  String get rewind15s => 'Назад 15 с';

  @override
  String get forward15s => 'Вперед 15 с';

  @override
  String get stop => 'Зупинити';

  @override
  String get back => 'Назад';

  @override
  String get goToHome => 'Перейти на головний екран';

  @override
  String get episodePlayer => 'Програвач епізоду';

  @override
  String nowPlayingTitle(String title) {
    return 'Відтворюється: $title';
  }

  @override
  String get loadingEpisodeAudio => 'Завантаження аудіо епізоду';

  @override
  String get playbackPosition => 'Позиція';

  @override
  String playbackPositionValue(String position, String duration) {
    return '$position з $duration';
  }

  @override
  String get adjustVolume => 'Налаштувати гучність';

  @override
  String volumeValue(int percentage) {
    return 'Гучність: $percentage%';
  }

  @override
  String get download => 'Завантажити';

  @override
  String get searchWikipedia => 'Пошук у Wikipedia';

  @override
  String get wikipediaLanguage => 'Мова Wikipedia';

  @override
  String get search => 'Пошук';

  @override
  String get wikipediaSearch => 'Пошук Wikipedia';

  @override
  String get wikipediaImporting => 'Імпорт із Wikipedia';

  @override
  String get noWikipediaResults => 'У Wikipedia нічого не знайдено';

  @override
  String get wikipediaImportMode => 'Режим імпорту';

  @override
  String get wikipediaImportWholeArticle => 'Уся стаття';

  @override
  String get documents => 'Документи';

  @override
  String get documentsHint => 'Відкрити бібліотеку документів';

  @override
  String get documentLibrary => 'Бібліотека документів';

  @override
  String get addToLibrary => 'Додати до бібліотеки';

  @override
  String get documentImportSelectionMode =>
      'Вибрати один документ чи кілька документів?';

  @override
  String get documentImportSingle => 'Один документ';

  @override
  String get documentImportMultiple => 'Кілька документів';

  @override
  String get noDocuments => 'Документів немає. Додайте файл.';

  @override
  String get noDocumentsInLibrary => 'У бібліотеці немає документів.';

  @override
  String get documentAdded => 'Документ додано';

  @override
  String get documentsAdded => 'Документи додано';

  @override
  String get importDocumentsFromITunes =>
      'Імпортувати документи з iTunes / Apple Devices';

  @override
  String sharedDocumentsImportComplete(int count) {
    return 'Імпортовано документів з iTunes / Apple Devices: $count';
  }

  @override
  String libraryLoadError(Object error) {
    return 'Помилка завантаження бібліотеки: $error';
  }

  @override
  String fileOpenError(Object error) {
    return 'Помилка відкриття файлу: $error';
  }

  @override
  String get filePathUnavailable => 'Шлях до файлу недоступний.';

  @override
  String fileInaccessible(String name) {
    return 'Файл недоступний: $name';
  }

  @override
  String documentAddError(Object error) {
    return 'Помилка додавання документа: $error';
  }

  @override
  String documentRemoveError(Object error) {
    return 'Помилка видалення: $error';
  }

  @override
  String get noExportableTextFound => 'Тексту для експорту не знайдено.';

  @override
  String get modifiedDocumentNoExportableText =>
      'Змінений документ не містить тексту для експорту.';

  @override
  String get documentRemoved => 'Документ видалено';

  @override
  String get folderRemoved => 'Папку видалено';

  @override
  String get removeFolder => 'Видалити папку';

  @override
  String get removeDocument => 'Видалити документ';

  @override
  String get writeNewDocument => 'Створити новий документ';

  @override
  String get addDocumentToLibraryHint =>
      'Додати документ до бібліотеки. Перегляньте файли на пристрої та додайте потрібні.';

  @override
  String get documentTypeLabel => 'Документ';

  @override
  String get documentPosition => 'Позиція в документі';

  @override
  String get documentRemainingLessThanOneMinute => 'залишилося менше 1 хвилини';

  @override
  String documentRemainingMinutes(int minutes) {
    return 'залишилося приблизно $minutes хвилин';
  }

  @override
  String documentRemainingHours(int hours) {
    return 'залишилося приблизно $hours годин';
  }

  @override
  String documentRemainingHoursMinutes(int hours, int minutes) {
    return 'залишилося приблизно $hours годин і $minutes хвилин';
  }

  @override
  String get folderTypeLabel => 'Папка';

  @override
  String documentAddedOn(String date) {
    return 'додано $date';
  }

  @override
  String documentTypeDescription(String extension) {
    return 'тип $extension';
  }

  @override
  String get openFolderHint => 'Торкніться двічі, щоб відкрити папку';

  @override
  String get openDocumentHint =>
      'Торкніться двічі, щоб відкрити й прочитати документ';

  @override
  String removeItem(String name) {
    return 'Видалити $name';
  }

  @override
  String get removePodcast => 'Видалити подкаст';

  @override
  String get podcastRemoved => 'Подкаст видалено';

  @override
  String get documentPickerError => 'Помилка відкриття файлу';

  @override
  String get readDocument => 'Читати документ';

  @override
  String get documentReaderTitle => 'Читання документа';

  @override
  String get documentReaderEditHint =>
      'Торкніться абзацу, щоб змінити його. Проведіть угору або вниз, щоб додати закладку.';

  @override
  String get goToDocumentStart => 'Перейти на початок документа';

  @override
  String get goToDocumentEnd => 'Перейти в кінець документа';

  @override
  String get documentParagraphSelectionStartAction => 'Почати вибір абзаців';

  @override
  String get documentParagraphSelectionTapHint =>
      'Режим вибору активний. Торкніться двічі, щоб вибрати або скасувати вибір цього абзацу.';

  @override
  String get documentParagraphSelectionStarted =>
      'Режим вибору активний. Абзац вибрано. Торкайтеся двічі інших абзаців, щоб вибирати їх.';

  @override
  String documentParagraphSelectedAnnouncement(int count) {
    return 'Абзац вибрано. Усього вибрано: $count.';
  }

  @override
  String documentParagraphDeselectedAnnouncement(int count) {
    return 'Вибір абзацу скасовано. Усього вибрано: $count.';
  }

  @override
  String documentParagraphSelectionCount(int count) {
    return 'Вибрано: $count';
  }

  @override
  String get documentDeleteSelectedParagraphs => 'Видалити вибрані абзаци';

  @override
  String documentDeleteSelectedParagraphsConfirmation(int count) {
    return 'Видалити вибрані абзаци? Усього: $count.';
  }

  @override
  String documentSelectedParagraphsDeleted(int count) {
    return 'Видалено абзаців: $count.';
  }

  @override
  String get documentExitParagraphSelection => 'Вийти з режиму вибору абзаців';

  @override
  String get documentParagraphSelectionExited => 'Режим вибору вимкнено.';

  @override
  String get documentBookmarkHintSet =>
      'Проведіть угору або вниз, щоб установити закладку.';

  @override
  String get documentEditParagraphActionHint =>
      'Торкніться двічі, щоб змінити цей абзац.';

  @override
  String get documentBookmarkHintReplace =>
      'Проведіть угору або вниз, щоб видалити наявну закладку або замінити її цим абзацом.';

  @override
  String get documentSetBookmarkAction => 'Додати нову закладку';

  @override
  String get documentRemoveBookmarkAction => 'Видалити закладку';

  @override
  String get documentReplaceBookmarkAction => 'Видалити й додати нову закладку';

  @override
  String get searchInDocument => 'Пошук у документі';

  @override
  String get documentIndex => 'Зміст';

  @override
  String get documentSearchFieldLabel => 'Текст для пошуку';

  @override
  String get documentSearchFieldHint => 'Слово або фраза для пошуку';

  @override
  String get documentSearchEmptyQuery => 'Введіть текст для пошуку.';

  @override
  String get documentSearchResultsTitle => 'Результати пошуку в документі';

  @override
  String noDocumentSearchResults(String query) {
    return 'Нічого не знайдено для $query.';
  }

  @override
  String documentSearchResultParagraph(int number) {
    return 'Абзац $number';
  }

  @override
  String get edit => 'Редагувати';

  @override
  String get save => 'Зберегти';

  @override
  String get cancel => 'Скасувати';

  @override
  String get settingsReadingEngine => 'Механізм читання';

  @override
  String get settingsEdgeTtsQuality => 'Edge TTS (висока якість онлайн)';

  @override
  String get settingsSystemVoices => 'Системні голоси (VoiceOver / Google)';

  @override
  String get settingsNoSystemVoices => 'Системних голосів немає.';

  @override
  String get settingsDefaultVoiceHint => 'Голос за замовчуванням';

  @override
  String get settingsDefaultVoice => 'За замовчуванням';

  @override
  String get settingsVoiceSpeed => 'Швидкість читання: ';

  @override
  String get settingsVoicePitch => 'Висота тону: ';

  @override
  String get settingsVoiceSpeedLabel => 'Швидкість читання';

  @override
  String get settingsVoicePitchLabel => 'Висота тону';

  @override
  String get settingsTestVoice => 'Перевірити голос';

  @override
  String get settingsTestingVoice => 'Відтворення...';

  @override
  String get settingsVoiceTestText => 'Це перевірка вибраного голосу.';

  @override
  String settingsVoiceTestError(Object error) {
    return 'Помилка перевірки голосу: $error';
  }

  @override
  String settingsVoiceSaveError(Object error) {
    return 'Помилка збереження голосу TTS: $error';
  }

  @override
  String get settingsUnsavedTitle => 'Незбережені зміни';

  @override
  String get settingsUnsavedMessage =>
      'Зберегти зміни перед виходом із налаштувань?';

  @override
  String get settingsExitWithoutSaving => 'Вийти без збереження';

  @override
  String get settingsSystemLanguage => 'Системна мова';

  @override
  String get settingsSystemVoice => 'Системний голос';

  @override
  String get settingsAutoBookmark => 'Автоматична закладка';

  @override
  String get settingsDocumentBookmarkHint =>
      'Продовжуйте читати документи з місця, де зупинилися.';

  @override
  String get manageDocumentBookmarks => 'Керувати закладками документів';

  @override
  String get settingsLandscapeVideoHint =>
      'Показувати відео на весь екран у горизонтальному режимі.';

  @override
  String get settingsPodcastMediaSpeedHint =>
      'Показувати регулятор швидкості відтворення медіафайлів.';

  @override
  String get settingsAutoBookmarkHint =>
      'Продовжуйте документи, подкасти, RaiPlay та аудіодескрипції з місця, де зупинилися.';

  @override
  String get settingsDocumentSliderStep => 'Крок повзунка документа';

  @override
  String get settingsDocumentSliderStepHint =>
      'Налаштуйте, наскільки вперед або назад переміщується позиція документа жестом угору чи вниз.';

  @override
  String get settingsReadingSleepTimer => 'Таймер сну для читання';

  @override
  String get settingsReadingSleepTimerOff => 'Вимкнено';

  @override
  String settingsReadingSleepTimerMinutes(int minutes) {
    return '$minutes хвилин';
  }

  @override
  String get settingsReadingSleepTimerHint =>
      'Автоматично зупиняє читання документа через вибраний час і зберігає позицію. Відлік починається заново щоразу, коли ви запускаєте читання документа.';

  @override
  String get documentReadingSleepTimerStopped =>
      'Таймер сну: читання зупинено, позицію збережено.';

  @override
  String get settingsSeekStep => 'Крок перемотування медіа назад / вперед';

  @override
  String get aiChatIntro => 'Я штучний інтелект Sonarpad. Чим можу допомогти?';

  @override
  String get meteoTitle => 'Погода';

  @override
  String get weatherCity => 'Місто';

  @override
  String get weatherCityHint => 'Наприклад: Київ';

  @override
  String get weatherCityNotFound => 'Місто не знайдено';

  @override
  String get weatherSearchError => 'Помилка під час пошуку';

  @override
  String get weatherToday => 'Сьогодні';

  @override
  String get weatherCurrentSituation => 'Поточні умови';

  @override
  String get weatherTomorrow => 'Завтра';

  @override
  String get weatherChooseDay => 'Виберіть день';

  @override
  String get tvRecordingChooseDay => 'Виберіть день';

  @override
  String get weatherCurrentTemperature => 'Поточна температура';

  @override
  String get weatherMaxTemperature => 'Максимальна температура';

  @override
  String get weatherMinTemperature => 'Мінімальна температура';

  @override
  String get weatherPrecipitation => 'Опади';

  @override
  String get weatherPrecipitationProbability => 'Імовірність опадів';

  @override
  String get weatherWind => 'Вітер';

  @override
  String get weatherRelativeHumidity => 'Відносна вологість';

  @override
  String get settingsSecretCode => 'Код Sonarpad для додаткових функцій';

  @override
  String get settingsRequestCode => 'Запросити код у автора';

  @override
  String get settingsPasteCode => 'Вставити код';

  @override
  String get settingsCancel => 'Скасувати';

  @override
  String get settingsSend => 'Надіслати';

  @override
  String get settingsFillFieldsCode => 'Заповніть усі поля, щоб запросити код.';

  @override
  String get settingsName => 'Ім’я';

  @override
  String get settingsSurname => 'Прізвище';

  @override
  String get settingsEmail => 'Електронна пошта';

  @override
  String get settingsOperatingSystem => 'Операційна система';

  @override
  String settingsCodeRequestBody(
    String name,
    String surname,
    String email,
    String os,
  ) {
    return 'Ім’я: $name; Прізвище: $surname; Email: $email; Операційна система: $os';
  }

  @override
  String get settingsNameOptional => 'Ім’я (необов’язково)';

  @override
  String get settingsMessageOptional => 'Повідомлення (необов’язково)';

  @override
  String get settingsVerifyCodeAndSave => 'Перевірка коду та збереження...';

  @override
  String get settingsViewSysLog => 'Переглянути системний журнал';

  @override
  String settingsMailOpenError(Object error) {
    return 'Помилка відкриття пошти: $error';
  }

  @override
  String get ok => 'OK';

  @override
  String get yes => 'Так';

  @override
  String get no => 'Ні';

  @override
  String get invia => 'Надіслати';

  @override
  String get saveArticle => 'Зберегти статтю';

  @override
  String get shareArticle => 'Поділитися статтею';

  @override
  String get shareArticleAsTxt => 'Поділитися статтею як TXT';

  @override
  String get articleSavedSuccess => 'Статтю збережено в Документах';

  @override
  String get annulla => 'Скасувати';

  @override
  String get compilaTuttiICampiPerRichiedereIlCodice =>
      'Заповніть усі поля, щоб запросити код.';

  @override
  String get selectFolder => 'Вибрати папку';

  @override
  String get shareOriginalFile => 'Поділитися оригінальним файлом';

  @override
  String get exportDocument => 'Експортувати документ';

  @override
  String get exportFolderZip => 'Експортувати папку як ZIP';

  @override
  String get exportFormatPrompt => 'У якому форматі експортувати документ?';

  @override
  String get textFormat => 'Текст (.txt)';

  @override
  String get pdfFormat => 'PDF (.pdf)';

  @override
  String get docxFormat => 'DOCX (.docx)';

  @override
  String get epubFormat => 'EPUB (.epub)';

  @override
  String get exportError => 'Помилка експорту';

  @override
  String get newFolder => 'Нова папка';

  @override
  String get folderNameHint => 'Назва папки';

  @override
  String get create => 'Створити';

  @override
  String get createNewFolder => 'Створити нову папку';

  @override
  String get importExternalSources => 'Імпорт із зовнішніх джерел';

  @override
  String get importExternalSourcesTitle => 'Зовнішні джерела';

  @override
  String get importFromDropbox => 'Імпортувати документи з Dropbox';

  @override
  String get importFromProjectGutenberg => 'Імпортувати з Project Gutenberg';

  @override
  String get projectGutenbergImportUnavailable =>
      'Імпорт із Project Gutenberg поки недоступний.';

  @override
  String get importFromInternetArchive => 'Імпортувати з Internet Archive';

  @override
  String get internetArchiveTitle => 'Internet Archive';

  @override
  String get internetArchiveSearchLabel => 'Пошук аудіо';

  @override
  String get internetArchiveSourceLabel => 'Джерело';

  @override
  String get internetArchiveOldTimeRadio => 'Радіовистави минулих років';

  @override
  String get internetArchiveSpeeches => 'Історичні промови';

  @override
  String get internetArchiveLiveMusic => 'Архів живої музики';

  @override
  String get internetArchiveNoItemsFound => 'Аудіоматеріалів не знайдено.';

  @override
  String get saveAudioInDocuments => 'Зберегти аудіо в Документах';

  @override
  String get audioSavedInDocuments => 'Аудіо збережено в Документах.';

  @override
  String get noAudioTracksAvailable => 'Аудіодоріжок немає.';

  @override
  String get importFromLibriVox => 'Імпортувати з LibriVox';

  @override
  String get gutenbergSearchLabel => 'Пошук книги або автора';

  @override
  String get sourceLanguageLabel => 'Мова';

  @override
  String get noGutenbergBooksFound => 'Книг не знайдено.';

  @override
  String get loadMore => 'Завантажити ще';

  @override
  String sourceLanguageValue(String language) {
    return 'Мова: $language';
  }

  @override
  String get gutenbergImportAndRead => 'Імпортувати й читати';

  @override
  String get gutenbergImporting => 'Імпорт...';

  @override
  String get librivoxSearchLabel => 'Пошук аудіокниги';

  @override
  String get noLibrivoxAudiobooksFound => 'Аудіокниг не знайдено.';

  @override
  String get librivoxAudiobookSaved => 'Аудіокнигу збережено в Документах.';

  @override
  String get librivoxSaveAudiobook => 'Зберегти аудіокнигу в Документах';

  @override
  String get librivoxSaving => 'Збереження...';

  @override
  String get librivoxNoAudioTracks => 'Аудіодоріжок немає.';

  @override
  String get librivoxNotTextExportable =>
      'Аудіокниги LibriVox не можна експортувати як текст.';

  @override
  String sourceDurationValue(String duration) {
    return 'Тривалість: $duration';
  }

  @override
  String get importFromPoetryDb => 'Імпортувати з PoetryDB';

  @override
  String get poetryDbSearchLabel => 'Пошук вірша';

  @override
  String get poetryDbSearchBy => 'Шукати за';

  @override
  String get poetryDbSearchByTitle => 'Назвою';

  @override
  String get poetryDbSearchByAuthor => 'Автором';

  @override
  String get poetryDbNoPoemsFound => 'Віршів не знайдено.';

  @override
  String poetryDbLineCount(int count) {
    return '$count рядків';
  }

  @override
  String get moveDocument => 'Перемістити документ';

  @override
  String get documentMoved => 'Успішно переміщено';

  @override
  String get outOfFolder => 'Поза папкою';

  @override
  String get moveToAnotherFolder => 'Перемістити до іншої папки...';

  @override
  String get ttsError => 'Помилка синтезу мовлення';

  @override
  String get editParagraph => 'Редагувати абзац';

  @override
  String get editParagraphTextField => 'Поле для редагування абзацу';

  @override
  String get editParagraphHint => 'Змініть текст абзацу';

  @override
  String get applyAndSave => 'Застосувати й зберегти';

  @override
  String get textEditedAndSaved =>
      'Текст змінено й збережено в поточному документі.';

  @override
  String get saveError => 'Помилка під час збереження';

  @override
  String get docSavedInLibrary => 'Документ збережено в бібліотеці';

  @override
  String get saveInLibrary => 'Зберегти в бібліотеці';

  @override
  String get documentTextLabel => 'Текст документа';

  @override
  String get modifiedInSonarpad => 'Змінено в Sonarpad';

  @override
  String get noTextAvailableForDocument =>
      'Для цього документа немає доступного тексту.';

  @override
  String bookmarkSet(int index) {
    return 'Закладку встановлено на абзаці $index.';
  }

  @override
  String get bookmarkRemoved => 'Закладку видалено.';

  @override
  String get docEmpty => 'Документ порожній';

  @override
  String get docSavedSuccessfully => 'Документ успішно збережено.';

  @override
  String get writeDocument => 'Створити документ';

  @override
  String get documentTitleOptional => 'Назва (необов’язково)';

  @override
  String get documentTitleHint => 'Наприклад: список покупок';

  @override
  String get documentTextField => 'Текст документа';

  @override
  String get documentTextHint => 'Почніть писати тут...';

  @override
  String get newDocumentDefaultName => 'Новий_Документ';

  @override
  String get saving => 'Збереження...';

  @override
  String get saveDocument => 'Зберегти документ';

  @override
  String get addRssSource => 'Додати RSS-джерело';

  @override
  String get add => 'Додати';

  @override
  String get errorPrefix => 'Помилка';

  @override
  String versionBuild(String version, String buildNumber) {
    return 'Версія $version (збірка $buildNumber)';
  }

  @override
  String get whatIsNew => 'Що нового';

  @override
  String whatIsNewInVersion(String version) {
    return 'Що нового у версії $version';
  }

  @override
  String changelogLoadError(Object error) {
    return 'Помилка завантаження списку змін: $error';
  }

  @override
  String get visitSonarpadSite => 'Відвідати сайт Sonarpad';

  @override
  String visitSonarpadSiteWithUrl(String url) {
    return 'Відвідати сайт Sonarpad: $url';
  }

  @override
  String get nowPlaying => 'Відтворюється';

  @override
  String openImportedDocument(String name) {
    return 'Відкрити «$name»?';
  }

  @override
  String get fileImported => 'Файл імпортовано';

  @override
  String importZipError(Object error) {
    return 'Помилка імпорту ZIP: $error';
  }

  @override
  String get dropboxLoginPrompt =>
      'Увійдіть у Dropbox, щоб імпортувати документи.';

  @override
  String get loginToDropbox => 'Увійти в Dropbox';

  @override
  String get logoutFromDropbox => 'Вийти з Dropbox';

  @override
  String get dropboxLoginFailed => 'Вхід не вдався або його скасовано';

  @override
  String dropboxLoadFolderError(Object error) {
    return 'Помилка завантаження папки: $error';
  }

  @override
  String dropboxImportError(Object error) {
    return 'Помилка імпорту: $error';
  }

  @override
  String get retry => 'Спробувати знову';

  @override
  String get goBack => '.. Назад';

  @override
  String get noSupportedFilesInFolder =>
      'У цій папці немає підтримуваних файлів.';

  @override
  String get articleNotFound => 'Статтю не знайдено.';

  @override
  String get errorOpening => 'Помилка під час відкриття';

  @override
  String get recentSearches => 'Нещодавні пошуки';

  @override
  String get recentArticles => 'Недавні статті';

  @override
  String get clearHistory => 'Очистити історію';

  @override
  String get confirmClearHistory => 'Справді очистити всі недавні пошуки?';

  @override
  String get clear => 'Очистити';

  @override
  String get noRecentSearches => 'Недавніх пошуків немає.';

  @override
  String get logCopiedToClipboard => 'Журнал скопійовано в буфер обміну';

  @override
  String get logCleared => 'Журнал очищено';

  @override
  String get parafarmacoDetailReadyAnnouncement =>
      'Картку товару завантажено. Проведіть пальцем праворуч, щоб вибрати розділи.';

  @override
  String get systemLog => 'Системний журнал';

  @override
  String get clearSystemLog => 'Очистити журнал';

  @override
  String get copySystemLog => 'Копіювати журнал';

  @override
  String get sendLogToDeveloper => 'Надіслати повідомлення про проблему';

  @override
  String get developerLogNameOptional => 'Ім’я (необов’язково)';

  @override
  String get developerLogSend => 'Надіслати';

  @override
  String get developerLogSending => 'Надсилання повідомлення...';

  @override
  String get developerLogSent => 'Повідомлення надіслано розробнику.';

  @override
  String get developerLogSendFailed =>
      'Не вдалося надіслати повідомлення. Спробуйте пізніше.';

  @override
  String get donateWithPaypal => 'Пожертвувати через PayPal';

  @override
  String get bankTransferTitle => 'Банківський переказ';

  @override
  String get enableVideo => 'Увімкнути відео';

  @override
  String get calendar => 'Календар';

  @override
  String get calendarHint =>
      'Відкрити календар зі святими, святами та нагадуваннями';

  @override
  String get saintOfTheDay => 'Святий дня';

  @override
  String get quoteOfTheDay => 'Цитата дня';

  @override
  String get reminders => 'Нагадування';

  @override
  String get addReminder => 'Додати нагадування';

  @override
  String get removeReminder => 'Видалити нагадування';

  @override
  String get noReminders => 'Нагадувань немає';

  @override
  String get writeReminder => 'Напишіть тут своє нагадування...';

  @override
  String get saveReminder => 'Зберегти';

  @override
  String get cancelReminder => 'Скасувати';

  @override
  String get backToToday => 'Повернутися до сьогодні';

  @override
  String get calendarToday => 'Сьогодні';

  @override
  String get calendarTomorrow => 'Завтра';

  @override
  String get calendarYesterday => 'Учора';

  @override
  String get share => 'Поділитися';

  @override
  String get shareCalendarDayOptions => 'Параметри поширення';

  @override
  String get shareCalendarDayOnly => 'Поділитися лише днем';

  @override
  String get shareCalendarDayWithReminder => 'Поділитися днем і нагадуванням';

  @override
  String get listenToAll => 'Прослухати все';

  @override
  String reminderSaved(int count) {
    return 'Нагадувань: $count';
  }

  @override
  String get audiodescriptionTitle => 'Аудіодескрипції Rai';

  @override
  String get audiodescriptionRecent => 'Нещодавні';

  @override
  String get audiodescriptionAll => 'Усі аудіодескрипції';

  @override
  String get audiodescriptionFilm => 'Фільми';

  @override
  String get audiodescriptionSearch => 'Шукати аудіоописи Rai';

  @override
  String get audiodescriptionLoading => 'Завантаження...';

  @override
  String get audiodescriptionError => 'Помилка завантаження каталогу';

  @override
  String get audiodescriptionEmpty => 'Нічого не знайдено';

  @override
  String get radio => 'Радіо';

  @override
  String get radioHint =>
      'Шукайте радіостанції, слухайте трансляції та керуйте вибраними';

  @override
  String get radioTitle => 'Радіо з усього світу';

  @override
  String get radioFavoritesButton => 'Вибрані радіостанції';

  @override
  String get radioNoFavorites => 'Немає вибраних радіостанцій.';

  @override
  String get radioSearchText => 'Пошук радіо';

  @override
  String get radioSearchHint => 'Назва станції або місто...';

  @override
  String get radioLanguage => 'Мова';

  @override
  String get radioBrowseBy => 'Перегляд за';

  @override
  String get radioBrowseByLanguage => 'Перегляд за мовою';

  @override
  String get radioBrowseByCountry => 'Перегляд за країною';

  @override
  String get radioCountry => 'Країна';

  @override
  String get radioGenre => 'Жанр';

  @override
  String get radioActiveFilters => 'Активні фільтри';

  @override
  String get radioResetFilters => 'Скинути фільтри';

  @override
  String get radioFiltersReset => 'Фільтри скинуто.';

  @override
  String get radioCity => 'Місто';

  @override
  String get radioSearch => 'Пошук';

  @override
  String get radioSearching => 'Завантаження радіостанцій...';

  @override
  String get radioSearchResults => 'Результати пошуку радіо';

  @override
  String get radioNoResults => 'Радіостанцій не знайдено.';

  @override
  String radioResultsFound(int count) {
    return 'Знайдено радіостанцій: $count';
  }

  @override
  String radioSearchError(Object error) {
    return 'Помилка пошуку радіо: $error';
  }

  @override
  String radioNowPlaying(String name) {
    return 'Відтворюється $name';
  }

  @override
  String radioPlayError(Object error) {
    return 'Помилка трансляції радіо: $error';
  }

  @override
  String get radioAddFavorite => 'Додати до вибраного';

  @override
  String get radioRemoveFavorite => 'Видалити з вибраного';

  @override
  String radioFavoriteAdded(String name) {
    return '$name додано до вибраного.';
  }

  @override
  String radioFavoriteRemoved(String name) {
    return '$name видалено з вибраного.';
  }

  @override
  String get tvSearchFieldLabel => 'Пошук телеканалів';

  @override
  String get tvSearchFieldHint => 'Назва каналу...';

  @override
  String get tvSearchButton => 'Пошук';

  @override
  String get tvSearchResults => 'Результати пошуку телеканалів';

  @override
  String get tvSearchEmptyQuery => 'Введіть назву телеканалу для пошуку.';

  @override
  String tvSearchNoResults(String query) {
    return 'Не знайдено телеканалів за запитом $query.';
  }

  @override
  String get tvOpenChannelHint => 'Торкніться, щоб відтворити телеканал';

  @override
  String tvNowOnAir(String title) {
    return 'Зараз в ефірі: $title';
  }

  @override
  String get radioAddCommunity => 'Додати радіостанцію до спільноти Sonarpad';

  @override
  String get radioAddName => 'Назва радіостанції';

  @override
  String get radioAddUrl => 'Адреса трансляції';

  @override
  String get radioAddSubmit => 'Перевірити й додати';

  @override
  String get radioAddMissingFields =>
      'Введіть назву радіостанції та адресу трансляції.';

  @override
  String get radioCommunityAdded =>
      'Радіостанцію успішно додано до спільноти Sonarpad.';

  @override
  String radioCommunityAddError(Object error) {
    return 'Помилка додавання радіостанції: $error';
  }

  @override
  String get radioPlay => 'Відтворити';

  @override
  String get tvPreviousChannel => 'Попередній канал';

  @override
  String get tvNextChannel => 'Наступний канал';

  @override
  String get tvPlayLive => 'Відтворити наживо';

  @override
  String get playAndRecord => 'Відтворити й записувати';

  @override
  String get startRecording => 'Почати запис';

  @override
  String get pauseRecording => 'Призупинити запис';

  @override
  String get resumeRecording => 'Продовжити запис';

  @override
  String get stopRecording => 'Зупинити запис';

  @override
  String get recordings => 'Записи';

  @override
  String get recordingInProgressStatus => 'Триває запис';

  @override
  String get scheduledRecordingInProgressStatus => 'Триває запланований запис';

  @override
  String scheduledRecordingPendingStatus(Object dateTime) {
    return 'Заплановано на $dateTime';
  }

  @override
  String recordingCannotOpenBeforeScheduledStart(Object dateTime) {
    return 'Цей запис ще не розпочався. Він почнеться $dateTime.';
  }

  @override
  String get recordingCannotOpenWhileInProgress =>
      'Цей запис неможливо відкрити, оскільки запис ще триває.';

  @override
  String get blindLibrarySearchCatalog => 'Пошук у каталозі';

  @override
  String get selectRecordings => 'Вибрати записи';

  @override
  String get selectAll => 'Вибрати все';

  @override
  String get deselectAll => 'Скасувати вибір усіх';

  @override
  String selectionActionCount(String action, int count) {
    return '$action ($count)';
  }

  @override
  String deleteRecordingsConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Видалити $count записів назавжди?',
      one: 'Видалити один запис назавжди?',
    );
    return '$_temp0';
  }

  @override
  String get recordingDeleted => 'Запис видалено.';

  @override
  String get recordingsDeleted => 'Записи видалено.';

  @override
  String get noRecordings => 'Немає записів.';

  @override
  String get recordingStarted => 'Запис розпочато.';

  @override
  String recordingSaved(Object path) {
    return 'Запис збережено: $path';
  }

  @override
  String recordingError(Object error) {
    return 'Помилка запису: $error';
  }

  @override
  String get routeTitle => 'Маршрути';

  @override
  String get routeFrom => 'Звідки';

  @override
  String get routeTo => 'Куди';

  @override
  String get routeCountry => 'Країна';

  @override
  String get routeCountryItaly => 'Італія';

  @override
  String get routeCountryFrance => 'Франція';

  @override
  String get routeCountrySpain => 'Іспанія';

  @override
  String get routeCountryCzechRepublic => 'Чехія';

  @override
  String get routeVehicle => 'Спосіб пересування';

  @override
  String get routeType => 'Тип';

  @override
  String get routeIncludeMunicipalities =>
      'Включати населені пункти на маршруті';

  @override
  String get routeWalking => 'Пішки';

  @override
  String get routeCycling => 'Велосипедом';

  @override
  String get routeDriving => 'Автомобілем';

  @override
  String get routeWheelchair => 'На кріслі колісному';

  @override
  String get routeFastest => 'Найшвидший';

  @override
  String get routeShortest => 'Найкоротший';

  @override
  String get routeCalculate => 'Розрахувати маршрут';

  @override
  String get routeCalculating => 'Розрахунок маршруту...';

  @override
  String get routeChooseFrom => 'Виберіть пункт відправлення';

  @override
  String get routeChooseTo => 'Виберіть пункт призначення';

  @override
  String get routeCancel => 'Скасувати';

  @override
  String get routeErrorMissingFields =>
      'Введіть пункт відправлення та пункт призначення';

  @override
  String get routeErrorFromNotFound =>
      'Для адреси відправлення нічого не знайдено';

  @override
  String get routeErrorToNotFound =>
      'Для адреси призначення нічого не знайдено';

  @override
  String get routeResultsTitle => 'Доступні маршрути';

  @override
  String get routeDistance => 'Відстань';

  @override
  String get routeDuration => 'Тривалість';

  @override
  String get routeNavigation => 'Деталі навігації';

  @override
  String get routeStartMunicipality => 'Початковий населений пункт';

  @override
  String get routeEnterMunicipality => 'В’їзд до населеного пункту';

  @override
  String routeError(Object error) {
    return 'Помилка: $error';
  }

  @override
  String get radioLanguageIt => 'Італійська';

  @override
  String get radioLanguageEn => 'Англійська';

  @override
  String get radioLanguageDe => 'Німецька';

  @override
  String get radioLanguageCountryCh => 'Швейцарія';

  @override
  String get radioLanguageEs => 'Іспанська';

  @override
  String get radioLanguagePt => 'Португальська';

  @override
  String get radioLanguageSv => 'Шведська';

  @override
  String get radioLanguageVi => 'В’єтнамська';

  @override
  String get radioLanguageCs => 'Чеська';

  @override
  String get radioLanguagePl => 'Польська';

  @override
  String get radioLanguageFr => 'Французька';

  @override
  String get radioLanguageSr => 'Сербська';

  @override
  String get radioLanguageUk => 'Українська';

  @override
  String get radioLanguageHi => 'Гінді';

  @override
  String get radioLanguageLt => 'Литовська';

  @override
  String get radioLanguageRu => 'Російська';

  @override
  String get radioLanguageZh => 'Китайська';

  @override
  String get radioCountryOptionIt => 'Італія';

  @override
  String get radioCountryOptionUs => 'Сполучені Штати';

  @override
  String get radioCountryOptionGb => 'Велика Британія';

  @override
  String get radioCountryOptionFr => 'Франція';

  @override
  String get radioCountryOptionEs => 'Іспанія';

  @override
  String get radioCountryOptionDe => 'Німеччина';

  @override
  String get radioCountryOptionCh => 'Швейцарія';

  @override
  String get radioCountryOptionAt => 'Австрія';

  @override
  String get radioCountryOptionBe => 'Бельгія';

  @override
  String get radioCountryOptionNl => 'Нідерланди';

  @override
  String get radioCountryOptionPt => 'Португалія';

  @override
  String get radioCountryOptionBr => 'Бразилія';

  @override
  String get radioCountryOptionAr => 'Аргентина';

  @override
  String get radioCountryOptionMx => 'Мексика';

  @override
  String get radioCountryOptionCa => 'Канада';

  @override
  String get radioCountryOptionAu => 'Австралія';

  @override
  String get radioCountryOptionIe => 'Ірландія';

  @override
  String get radioCountryOptionSe => 'Швеція';

  @override
  String get radioCountryOptionPl => 'Польща';

  @override
  String get radioCountryOptionJp => 'Японія';

  @override
  String get radioGenreOptionAll => 'Усі жанри';

  @override
  String get radioGenreOptionNews => 'Новини';

  @override
  String get radioGenreOptionMusic => 'Музика';

  @override
  String get radioGenreOptionSport => 'Спорт';

  @override
  String get radioGenreOptionTalk => 'Розмовні програми та аналітика';

  @override
  String get radioGenreOptionPop => 'Поп';

  @override
  String get radioGenreOptionRock => 'Рок';

  @override
  String get radioGenreOptionClassical => 'Класична музика';

  @override
  String get radioGenreOptionJazz => 'Джаз';

  @override
  String get radioGenreOptionDance => 'Танцювальна музика';

  @override
  String get radioGenreOptionBlues => 'Блюз';

  @override
  String get radioGenreOptionCountry => 'Кантрі';

  @override
  String get radioGenreOptionHiphop => 'Хіп-хоп';

  @override
  String get radioGenreOptionElectronic => 'Електронна музика';

  @override
  String get radioGenreOptionLatin => 'Латиноамериканська музика';

  @override
  String get radioGenreOptionReggae => 'Реггі';

  @override
  String get radioGenreOptionMetal => 'Метал';

  @override
  String get radioGenreOptionFolk => 'Фолк';

  @override
  String get radioGenreOptionReligion => 'Релігія';

  @override
  String get radioGenreOptionLocal => 'Місцеве';

  @override
  String get radioGenreOptionCulture => 'Культура';

  @override
  String get radioGenreOptionOldies => '70-ті / 80-ті / 90-ті';

  @override
  String get radioGenreOptionKids => 'Для дітей';

  @override
  String get radioGenreOptionAmbient => 'Ембієнт';

  @override
  String get radioCommunityLanguageItalian => 'Італійська';

  @override
  String get radioCommunityLanguageEnglish => 'Англійська';

  @override
  String get radioCommunityLanguageSpanish => 'Іспанська';

  @override
  String get radioCommunityLanguageFrench => 'Французька';

  @override
  String get radioCommunityLanguageGerman => 'Німецька';

  @override
  String get radioCommunityLanguagePortuguese => 'Португальська';

  @override
  String get radioCommunityLanguageSwedish => 'Шведська';

  @override
  String get radioCommunityLanguageVietnamese => 'В’єтнамська';

  @override
  String get radioCommunityLanguageCzech => 'Чеська';

  @override
  String get radioCommunityLanguagePolish => 'Польська';

  @override
  String get radioCommunityLanguageSerbian => 'Сербська';

  @override
  String get radioCommunityLanguageUkrainian => 'Українська';

  @override
  String get radioCommunityLanguageLithuanian => 'Литовська';

  @override
  String get radioCommunityLanguageRussian => 'Російська';

  @override
  String get radioCommunityLanguageChinese => 'Китайська';

  @override
  String get radioCommunityLanguageHindi => 'Гінді';

  @override
  String routeDistanceMeters(int meters) {
    return '$meters м';
  }

  @override
  String routeDistanceKilometers(String kilometers) {
    return '$kilometers км';
  }

  @override
  String routeDurationMinutes(int minutes) {
    return '$minutes хв';
  }

  @override
  String routeDurationHoursMinutes(int hours, int minutes) {
    return '$hours год $minutes хв';
  }

  @override
  String get cinemaTitle => 'Фільми в кінотеатрах';

  @override
  String get cinemaNoMovies => 'Наразі фільмів не знайдено.';

  @override
  String get cinemaError => 'Помилка завантаження фільмів.';

  @override
  String cinemaReleased(String date) {
    return 'Дата виходу: $date';
  }

  @override
  String get cinemaOverviewLabel => 'Сюжет:';

  @override
  String get cinemaUpcomingReleases => 'Незабаром у кіно';

  @override
  String cinemaWillRelease(String date) {
    return 'Вийде: $date';
  }

  @override
  String get cinemaOpenTrailer => 'Відкрити трейлер';

  @override
  String get concertsArtist => 'Виконавець, команда або подія';

  @override
  String get concertsAllCities => 'Залиште порожнім для всіх міст каталогу';

  @override
  String get concertsDates => 'Фільтрувати за датами';

  @override
  String get concertsFrom => 'Від';

  @override
  String get concertsTo => 'До';

  @override
  String get concertsDay => 'День';

  @override
  String get concertsMonth => 'Місяць';

  @override
  String get concertsYear => 'Рік';

  @override
  String get concertsQueryRequired =>
      'Для пошуку всіх подій цього каталогу введіть місто чи назву або виберіть категорію.';

  @override
  String get concertsCategory => 'Категорія';

  @override
  String get concertsAllEvents => 'Усі події';

  @override
  String get concertsTitle => 'Пошук концертів і подій';

  @override
  String get concertsSearchHint => 'Введіть місто (наприклад, Київ, Львів)';

  @override
  String get concertsSearchLabel => 'Пошук концертів за містом';

  @override
  String get concertsSearchTooltip => 'Пошук';

  @override
  String get concertsInitialText =>
      'Країна вибирає місцевий каталог Eventim/TicketOne, який може містити події за кордоном. Купівля продовжується на сайті продавця; може знадобитися обліковий запис.';

  @override
  String get concertsEmpty => 'Концертів за цими фільтрами немає.';

  @override
  String get concertsVenue => 'Місце проведення:';

  @override
  String get concertsBuyTickets => 'Відкрити сайт продавця';

  @override
  String get podcastPlayedEpisodes => 'Прослухані епізоди';

  @override
  String get podcastSelectDate => 'Вибрати дату';

  @override
  String get podcastNoDatesAvailable => 'Для цих епізодів немає доступних дат.';

  @override
  String get podcastChapters => 'Розділи';

  @override
  String get podcastChaptersUnavailable =>
      'Для цього епізоду розділи недоступні.';

  @override
  String get podcastUnplayed => 'Непрослухані епізоди';

  @override
  String get routeReadAction => 'Прочитати маршрут';

  @override
  String get routeSaveAction => 'Зберегти в документах';

  @override
  String get routeOpenAction => 'Відкрити маршрут';

  @override
  String get routeAppleMapsAction => 'Карти';

  @override
  String get routeGoogleMapsAction => 'Google Maps';

  @override
  String get routeOpenError => 'Не вдалося відкрити навігаційний застосунок.';

  @override
  String get routeSaveSuccess => 'Маршрут збережено в документах';

  @override
  String get deleteItem => 'Видалити';

  @override
  String get audiobookMp3Format => 'Аудіокнига MP3 (.mp3)';

  @override
  String get audiobookM4bFormat => 'Аудіокнига M4B (.m4b)';

  @override
  String get exportCompleteTitle => 'Експорт завершено';

  @override
  String get exportCompleteMessage =>
      'Файл успішно створено. Зберегти його в Sonarpad чи поділитися ним?';

  @override
  String get saveInSonarpad => 'Зберегти в Sonarpad';

  @override
  String get exportSavedInSonarpad => 'Файл збережено в Документах Sonarpad.';

  @override
  String get audiobookResumeTitle => 'Створення аудіокниги перервано';

  @override
  String audiobookResumeMessage(int percent) {
    return 'Уже створено $percent% аудіо. Продовжити з початковими налаштуваннями?';
  }

  @override
  String get audiobookRestart => 'Почати спочатку';

  @override
  String get audiobookAnnouncement => 'Оголошення на початку кожної частини';

  @override
  String get audiobookAnnouncementNone => 'Без оголошення';

  @override
  String get audiobookAnnouncementTitle => 'Назва книги';

  @override
  String get audiobookAnnouncementTitleNumber => 'Назва книги + номер частини';

  @override
  String get audiobookAnnouncementFileName => 'Ім’я файлу';

  @override
  String get audiobookAnnouncementFileNameNumber =>
      'Ім’я файлу + номер частини';

  @override
  String audiobookAnnouncePart(String label, int number) {
    return '$label, частина $number';
  }

  @override
  String get audiobookSplit => 'Розділити аудіокнигу';

  @override
  String audiobookPartCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count частин',
      few: '$count частини',
      one: '1 частина',
      zero: 'Без поділу',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPartsReady =>
      'Усі частини аудіокниги можна зберегти або поширити разом.';

  @override
  String get audiobookExportProgressTitle => 'Створення аудіокниги';

  @override
  String get audiobookExportPreparing => 'Підготовка аудіокниги...';

  @override
  String get audiobookExportGeneratingAudio => 'Створення аудіо';

  @override
  String get audiobookExportConvertingAudio =>
      'Фінальне перетворення аудіофайлу...';

  @override
  String get audiobookExportFinalizing => 'Завершення...';

  @override
  String get routeRecentRoutes => 'Недавні маршрути';

  @override
  String get routeRecentRoutesEmpty => 'Недавніх маршрутів немає';

  @override
  String routeNavigationFromTo(Object from, Object to, Object date) {
    return 'Навігація від $from до $to - $date';
  }

  @override
  String get sortPodcastsAlphabetically => 'Сортувати подкасти за абеткою';

  @override
  String get sortRadioFavoritesAlphabetically =>
      'Сортувати вибрані радіостанції за абеткою';

  @override
  String get podcastsSortedAlphabetically =>
      'Подкасти відсортовано за абеткою.';

  @override
  String get radioFavoritesSortedAlphabetically =>
      'Вибрані радіостанції відсортовано за абеткою.';

  @override
  String get settingsIncludeFootnotesInText => 'Включати примітки до тексту';

  @override
  String get settingsIncludeFootnotesInTextHint =>
      'У підтримуваних EPUB показує текст примітки одразу після абзацу, що на неї посилається.';

  @override
  String get documentFootnoteLabel => 'Примітка';

  @override
  String get settingsMultipleDocumentBookmarks =>
      'Дозволити кілька закладок у документах';

  @override
  String get settingsMultipleDocumentBookmarksHint =>
      'Якщо вимкнено, для кожного документа зберігається одна закладка. Якщо увімкнено, можна зберігати кілька закладок у тому самому документі.';

  @override
  String get documentGoToBookmarkAction => 'Перейти до закладки';

  @override
  String get documentChooseBookmarkTitle => 'Виберіть закладку';

  @override
  String get documentDeleteBookmarkAction => 'Видалити закладку';

  @override
  String get documentKeepBookmarkTitle => 'Яку закладку залишити?';

  @override
  String get documentKeepBookmarkMessage =>
      'Кілька закладок вимкнено. Виберіть одну закладку, яку потрібно залишити; інші буде видалено.';

  @override
  String documentBookmarkChoiceLabel(int order, int paragraph) {
    return 'Закладка $order, абзац $paragraph';
  }

  @override
  String documentBookmarkChoiceLabelWithPreview(
    int order,
    int paragraph,
    String preview,
  ) {
    return 'Закладка $order, абзац $paragraph. $preview';
  }

  @override
  String get settingsSonarTubePlayerActions => 'Кнопки та поведінка SonarTube';

  @override
  String get settingsSonarTubeAutoplay => 'Автоматичне відтворення';

  @override
  String get settingsSonarTubeAutoplayHint =>
      'Коли відео або трек завершується, SonarTube автоматично відтворює наступний, якщо він доступний.';

  @override
  String get settingsVideoLandscapeFullscreen =>
      'Відео на весь екран у горизонтальній орієнтації';

  @override
  String get settingsVideoLandscapeFullscreenHint =>
      'Коли відео ввімкнено, воно показується на весь екран у горизонтальній орієнтації. Радіостанції лише з аудіо не змінюються.';

  @override
  String get settingsPodcastCacheTitle => 'Кеш подкастів';

  @override
  String get settingsPodcastCacheHint =>
      'Видаляє лише тимчасові файли подкастів. Підписки, історія та імпортоване аудіо залишаються без змін.';

  @override
  String settingsPodcastCacheSize(String size) {
    return 'Використано: $size';
  }

  @override
  String get clearPodcastCache => 'Очистити кеш подкастів';

  @override
  String get confirmClearPodcastCacheTitle => 'Очистити кеш подкастів?';

  @override
  String get confirmClearPodcastCacheMessage =>
      'Тимчасові файли подкастів буде видалено. Підписки та історія епізодів залишаться без змін.';

  @override
  String podcastCacheCleared(String size) {
    return 'Кеш подкастів очищено. Звільнено $size.';
  }

  @override
  String get podcastCacheEmpty => 'Кеш подкастів уже порожній.';

  @override
  String get pharmacyFeatureTitle =>
      'Лікарські засоби, парафармацевтичні товари та добавки';

  @override
  String get pharmacyProductsSectionTitle =>
      'Парафармацевтичні товари та добавки';

  @override
  String get pharmacyProductsLoadingTitle =>
      'Пошук парафармацевтичних товарів і добавок...';

  @override
  String get pharmacyProductsErrorTitle =>
      'Помилка пошуку парафармацевтичних товарів і добавок';

  @override
  String get pharmacyProductsNoResultsTitle =>
      'Парафармацевтичних товарів або добавок не знайдено';

  @override
  String get mediaCutterTitle => 'Обрізати медіафайл';

  @override
  String get mediaCutterInstruction1 =>
      'Відкрийте аудіо- або відеофайл, запустіть відтворення та перейдіть до місця, де потрібно зробити розріз.';

  @override
  String get mediaCutterInstruction2 =>
      'Призупиніть відтворення, натисніть «Розділити», потім у розділі частин видаліть непотрібні частини та натисніть «Зберегти».';

  @override
  String get mediaCutterOpenFile => 'Відкрити медіафайл';

  @override
  String mediaCutterSelectedFile(String fileName) {
    return 'Вибрано файл: $fileName';
  }

  @override
  String get mediaCutterPosition => 'Позиція розрізу';

  @override
  String get mediaCutterPositionHint =>
      'Переміщуйтеся вперед або назад по одній секунді.';

  @override
  String get mediaCutterHideVideoPreview => 'Сховати відео';

  @override
  String get mediaCutterVideoRotation => 'Поворот відео';

  @override
  String get mediaCutterVideoRotationNone => 'Без повороту';

  @override
  String get mediaCutterVideoRotationRight => 'Повернути праворуч';

  @override
  String get mediaCutterVideoRotationLeft => 'Повернути ліворуч';

  @override
  String get mediaCutterVideoRotationUpsideDown => 'Повернути на 180 градусів';

  @override
  String get mediaCutterVideoPreview => 'Попередній перегляд відео';

  @override
  String get mediaCutterSplit => 'Розділити';

  @override
  String get mediaCutterPartsTitle => 'Частини для збереження';

  @override
  String get mediaCutterPartsHint =>
      'Торкніться частини, щоб прослухати її. Видалені частини зникають зі списку, пропускаються під час відтворення та не зберігаються. Ефекти застосовуються до всієї частини під час збереження медіафайлу.';

  @override
  String mediaCutterPartLabel(int index) {
    return 'Частина $index';
  }

  @override
  String mediaCutterPartRange(String start, String end) {
    return 'Від $start до $end';
  }

  @override
  String get mediaCutterSave => 'Зберегти';

  @override
  String get mediaCutterReady => 'Готово.';

  @override
  String get mediaCutterUnsavedExitTitle => 'Файл не збережено';

  @override
  String get mediaCutterUnsavedExitMessage =>
      'Файл не було збережено. Справді вийти?';

  @override
  String get mediaCutterNoFile => 'Спочатку відкрийте медіафайл.';

  @override
  String get mediaCutterInvalidSplitPoint =>
      'Виберіть точку всередині файлу, а не на початку чи в кінці.';

  @override
  String get mediaCutterSplitAlreadyExists => 'У цій точці вже є розділення.';

  @override
  String mediaCutterSplitAdded(String position) {
    return 'Розділення додано в позиції $position.';
  }

  @override
  String get mediaCutterSaving => 'Обробка...';

  @override
  String mediaCutterSaved(String fileName) {
    return 'Файл збережено: $fileName';
  }

  @override
  String mediaCutterLoadFailed(Object error) {
    return 'Не вдалося відкрити файл: $error';
  }

  @override
  String mediaCutterSaveFailed(Object error) {
    return 'Не вдалося зберегти файл: $error';
  }

  @override
  String get mediaCutterNoPartsToSave =>
      'Залиште принаймні одну частину для збереження.';

  @override
  String get mediaCutterRestoreDeletedPart => 'Відновити видалену частину';

  @override
  String get mediaCutterNoDeletedParts =>
      'Немає видалених частин для відновлення.';

  @override
  String get mediaCutterPartDeleteAction => 'Видалити';

  @override
  String get mediaCutterPartTapHint =>
      'Торкніться двічі, щоб прослухати цю частину. Використовуйте дії «Редагувати частину», «Видалити» або «Налаштувати ефекти».';

  @override
  String mediaCutterPartDeleted(String start, String end) {
    return 'Видалено частину від $start до $end.';
  }

  @override
  String mediaCutterPartRestored(String start, String end) {
    return 'Відновлено частину від $start до $end.';
  }

  @override
  String get mediaCutterPartEffectsAction => 'Налаштувати ефекти';

  @override
  String get mediaCutterPartEditAction => 'Редагувати частину';

  @override
  String get mediaCutterPartEditDescription =>
      'Перемістіть початок або кінець частини на 1 секунду, а потім прослухайте змінену частину.';

  @override
  String mediaCutterPartAdjusted(String start, String end) {
    return 'Частину змінено: від $start до $end.';
  }

  @override
  String get mediaCutterPartEffectsTitle => 'Ефекти частини';

  @override
  String get mediaCutterPartEffectsDescription =>
      'Налаштуйте гучність і ефект лише для цієї частини.';

  @override
  String get mediaCutterPartVolumeLabel => 'Гучність частини';

  @override
  String mediaCutterPartVolumeValue(int percent) {
    return 'Гучність частини: $percent%';
  }

  @override
  String get mediaCutterPartEffect => 'Аудіоефект';

  @override
  String get mediaCutterPartEffectNone => 'Без ефекту';

  @override
  String get mediaCutterPartEffectEcho => 'Легке ехо';

  @override
  String get mediaCutterPartEffectEchoRoom => 'Ехо кімнати';

  @override
  String get mediaCutterPartEffectEchoChamber => 'Ехо камери';

  @override
  String get mediaCutterPartEffectEchoCathedral => 'Ехо собору';

  @override
  String get mediaCutterPartEffectLargeRoom => 'Велика кімната';

  @override
  String get mediaCutterPartEffectSmallRoom => 'Мала кімната';

  @override
  String get mediaCutterPartEffectBathroom => 'Ефект ванної кімнати';

  @override
  String get mediaCutterPartEffectTunnel => 'Тунель';

  @override
  String get mediaCutterPartEffectRepeatEcho => 'Повторюване ехо слів';

  @override
  String get mediaCutterPartEffectCorridor => 'Коридор';

  @override
  String get mediaCutterPartEffectDelay => 'Затримка';

  @override
  String get mediaCutterPartEffectReverb => 'Легка реверберація';

  @override
  String get mediaCutterPartEffectChorus => 'Хорус';

  @override
  String get mediaCutterPartEffectPitchLow => 'Низький тон';

  @override
  String get mediaCutterPartEffectPitchVeryLow => 'Дуже низький тон';

  @override
  String get mediaCutterPartEffectPitchHigh => 'Високий тон';

  @override
  String get mediaCutterPartEffectPitchVeryHigh => 'Дуже високий тон';

  @override
  String get mediaCutterPartEffectRobot => 'Голос робота';

  @override
  String get mediaCutterPartEffectSuperRobot => 'Суперробот';

  @override
  String get mediaCutterPartEffectHelicopter => 'Гелікоптер';

  @override
  String get mediaCutterPartEffectAlien => 'Інопланетне вібрато';

  @override
  String get mediaCutterPartEffectBrightVoice => 'Світліший голос';

  @override
  String get mediaCutterPartEffectDarkVoice => 'Темніший голос';

  @override
  String get mediaCutterPartEffectGhost => 'Привид';

  @override
  String get mediaCutterPartEffectTelephone => 'Телефон';

  @override
  String get mediaCutterPartEffectOldRadio => 'Старе радіо';

  @override
  String get mediaCutterPartEffectMegaphone => 'Мегафон';

  @override
  String get mediaCutterPartEffectUnderwater => 'Під водою';

  @override
  String get mediaCutterPartEffectMonster => 'Монстр';

  @override
  String get mediaCutterPartEffectChipmunk => 'Бурундук';

  @override
  String get mediaCutterPartEffectDream => 'Сон';

  @override
  String get mediaCutterPartEffectDistortion => 'Спотворення';

  @override
  String get mediaCutterPartEffectLoFi => 'Lo-fi';

  @override
  String get mediaCutterPartEffectReverseEcho => 'Зворотне ехо';

  @override
  String get mediaCutterPartEffectFadeIn => 'Плавне наростання';

  @override
  String get mediaCutterPartEffectFadeOut => 'Плавне згасання';

  @override
  String get mediaCutterPartEffectAmountLabel => 'Інтенсивність ефекту';

  @override
  String mediaCutterPartEffectAmountValue(int percent) {
    return 'Інтенсивність ефекту: $percent%';
  }

  @override
  String get mediaCutterPartPreviewAction => 'Прослухати попередньо';

  @override
  String get mediaCutterPartEffectsSavedOnly =>
      'Попереднє прослуховування використовує вибрану гучність. Аудіоефекти застосовуються під час збереження.';

  @override
  String mediaCutterPartEffectsApplied(String start, String end) {
    return 'Ефекти оновлено для частини від $start до $end.';
  }

  @override
  String mediaCutterPartEffectsSummary(int percent, String effect) {
    return 'Гучність $percent%, ефект $effect';
  }

  @override
  String get mediaCutterGuidedModeTitle => 'Кероване обрізання';

  @override
  String get mediaCutterGuidedModeDescription =>
      'Підходить для початківців. Виберіть початкову й кінцеву точки, прослухайте фрагмент, який буде вирізано, а потім застосуйте обрізання.';

  @override
  String get mediaCutterAdvancedModeTitle => 'Розширене обрізання';

  @override
  String get mediaCutterAdvancedModeDescription =>
      'Дає змогу розділити медіафайл на кілька частин і видалити непотрібні частини.';

  @override
  String get mediaCutterChangeCutMode => 'Змінити режим обрізання';

  @override
  String get mediaCutterGuidedSetStart => 'Початок обрізання';

  @override
  String get mediaCutterGuidedSetEnd => 'Кінець обрізання';

  @override
  String get mediaCutterGuidedApplyCut => 'Застосувати обрізання';

  @override
  String get mediaCutterGuidedListenCut => 'Прослухати фрагмент';

  @override
  String get mediaCutterGuidedModifyCut => 'Змінити обрізання';

  @override
  String get mediaCutterGuidedMoveStartBackOneSecond =>
      'Перемістити початок обрізання назад на 1 секунду';

  @override
  String get mediaCutterGuidedMoveStartForwardOneSecond =>
      'Перемістити початок обрізання вперед на 1 секунду';

  @override
  String get mediaCutterGuidedMoveEndBackOneSecond =>
      'Перемістити кінець обрізання назад на 1 секунду';

  @override
  String get mediaCutterGuidedMoveEndForwardOneSecond =>
      'Перемістити кінець обрізання вперед на 1 секунду';

  @override
  String get mediaCutterCutEditPrecisionLabel =>
      'Точність редагування обрізання';

  @override
  String mediaCutterCutEditPrecisionValue(String value) {
    return 'Точність редагування обрізання: $value';
  }

  @override
  String get mediaCutterCutEditStepOneSecond => '1 секунда';

  @override
  String get mediaCutterCutEditStepHalfSecond => '0,5 секунди';

  @override
  String get mediaCutterCutEditStepQuarterSecond => '0,25 секунди';

  @override
  String get mediaCutterCutEditStepTenthSecond => '0,10 секунди';

  @override
  String mediaCutterMoveStartBackBy(String value) {
    return 'Перемістити початок обрізання назад на $value';
  }

  @override
  String mediaCutterMoveStartForwardBy(String value) {
    return 'Перемістити початок обрізання вперед на $value';
  }

  @override
  String mediaCutterMoveEndBackBy(String value) {
    return 'Перемістити кінець обрізання назад на $value';
  }

  @override
  String mediaCutterMoveEndForwardBy(String value) {
    return 'Перемістити кінець обрізання вперед на $value';
  }

  @override
  String mediaCutterGuidedCutAdjusted(String start, String end) {
    return 'Обрізання змінено: від $start до $end.';
  }

  @override
  String get mediaCutterGuidedNoCut => 'Обрізання не задано';

  @override
  String get mediaCutterGuidedEffectsAction => 'Налаштувати ефекти файлу';

  @override
  String get mediaCutterGuidedEffectsDescription =>
      'Налаштуйте гучність і ефекти для всього підсумкового файлу.';

  @override
  String get mediaCutterGuidedFileTapHint =>
      'Торкніться двічі, щоб відтворити підсумковий файл. Використовуйте дію «Налаштувати ефекти файлу», щоб застосувати ефекти до всього файлу.';

  @override
  String mediaCutterGuidedStartSet(String start) {
    return 'Початок обрізання встановлено на $start.';
  }

  @override
  String mediaCutterGuidedEndSet(String start, String end) {
    return 'Кінець обрізання встановлено на $end. Обрізання від $start до $end.';
  }

  @override
  String mediaCutterGuidedCutApplied(String start, String end) {
    return 'Застосовано обрізання від $start до $end.';
  }

  @override
  String get mediaCutterGuidedNeedStartEnd =>
      'Спочатку встановіть початок і кінець обрізання.';

  @override
  String mediaCutterGuidedCutSummary(String start, String end) {
    return 'Обрізання від $start до $end';
  }

  @override
  String mediaCutterGuidedMultipleCutSummary(int count, String cuts) {
    return 'Обрізань: $count: $cuts';
  }

  @override
  String get mediaCutterGuidedPendingCutExitMessage =>
      'Є незастосоване кероване обрізання. Вийти, не зберігаючи його?';

  @override
  String mediaCutterSplitAddedAnnouncement(int partNumber) {
    return 'Розділення додано. Додано частину $partNumber.';
  }

  @override
  String get newsAddCommunitySource => 'Додати видання до спільноти Sonarpad';

  @override
  String get newsBrowseCommunitySources => 'Джерела спільноти';

  @override
  String get newsAddCommunityInstructions =>
      'Введіть назву видання та URL RSS-стрічки або вебсайту. Sonarpad використає вибрану мову новин, а якщо вказано сайт, спробує автоматично знайти RSS-стрічку.';

  @override
  String get newsCommunitySourceName => 'Назва видання';

  @override
  String get newsCommunitySourceUrl => 'URL RSS-стрічки або вебсайту';

  @override
  String get newsCommunitySubmit => 'Перевірити й додати';

  @override
  String get newsCommunityChecking => 'Перевірка стрічки або сайту...';

  @override
  String get newsCommunityMissingFields =>
      'Введіть назву та URL стрічки або сайту.';

  @override
  String get newsCommunityAdded =>
      'Джерело успішно додано до спільноти Sonarpad.';

  @override
  String newsCommunityAddError(Object error) {
    return 'Помилка додавання джерела: $error';
  }

  @override
  String newsCommunitySelectedLanguage(Object language) {
    return 'Вибрана мова: $language';
  }

  @override
  String get newsCommunitySourcesTitle => 'Джерела спільноти';

  @override
  String get searchDocuments => 'Пошук документів';

  @override
  String get searchSonarpadCommunitySources =>
      'Пошук новинних джерел спільноти Sonarpad';

  @override
  String get newsCommunitySourcesEmpty =>
      'Для цієї мови немає джерел спільноти.';

  @override
  String newsCommunitySourcesError(Object error) {
    return 'Помилка завантаження джерел спільноти: $error';
  }

  @override
  String newsCommunitySourceAddedToLibrary(Object name) {
    return '$name додано до вашої бібліотеки новин.';
  }

  @override
  String newsCommunityAddToLibraryError(Object error) {
    return 'Помилка додавання до бібліотеки: $error';
  }

  @override
  String get newsCommunitySourceTapHint =>
      'Торкніться, щоб додати до своєї бібліотеки новин.';

  @override
  String get developerModeEnabled => 'Режим розробника увімкнено.';

  @override
  String get developerModeDisabled => 'Режим розробника вимкнено.';

  @override
  String get developerSectionTitle => 'Розробник';

  @override
  String get developerUseExperimentalFlutterRenderer =>
      'Використовувати експериментальний рендерер Flutter';

  @override
  String get developerUseExperimentalFlutterRendererHint =>
      'Тимчасово вимикає UIKit, щоб порівняти VoiceOver із чистим Flutter.';

  @override
  String get letterJumpSelectLetter => 'Вибрати літеру';

  @override
  String get letterJumpSelected => 'вибрано';

  @override
  String get settingsToggleOn => 'Увімкнено';

  @override
  String get settingsToggleOff => 'Вимкнено';

  @override
  String get radioDirectoryLoading => 'Оновлення країн і мов радіо...';

  @override
  String get recentRadios => 'Недавні радіостанції';

  @override
  String get radioNextPage => 'Наступні';

  @override
  String radioPageOf(Object current, Object total) {
    return 'Сторінка $current з $total';
  }

  @override
  String radioPageCurrent(Object current) {
    return 'Сторінка $current';
  }

  @override
  String get radioNoResultsWithQuery =>
      'Радіостанцій не знайдено. Спробуйте ввести лише назву станції без жанру або змініть мову чи країну.';

  @override
  String get radioNoResultsGeneric =>
      'Радіостанцій не знайдено. Спробуйте іншу мову, країну або жанр.';

  @override
  String radioSearchRawError(Object error) {
    return 'Помилка пошуку радіо: $error';
  }

  @override
  String get radioBrowserConnectionError =>
      'Помилка з’єднання з Radio Browser. Спробуйте пізніше.';

  @override
  String get documentIndexLoadingMessage => 'Завантаження змісту... Зачекайте.';

  @override
  String get documentIndexUnavailableMessage =>
      'Зміст для цього EPUB недоступний.';

  @override
  String mediaCutterVolumeSummary(Object percent) {
    return 'гучність $percent%';
  }

  @override
  String mediaCutterDurationSummary(Object duration) {
    return 'тривалість $duration';
  }

  @override
  String get mediaCutterDurationHourOne => 'година';

  @override
  String get mediaCutterDurationHourFew => 'години';

  @override
  String get mediaCutterDurationHourMany => 'годин';

  @override
  String get mediaCutterDurationMinuteOne => 'хвилина';

  @override
  String get mediaCutterDurationMinuteFew => 'хвилини';

  @override
  String get mediaCutterDurationMinuteMany => 'хвилин';

  @override
  String get mediaCutterDurationSecondOne => 'секунда';

  @override
  String get mediaCutterDurationSecondFew => 'секунди';

  @override
  String get mediaCutterDurationSecondMany => 'секунд';

  @override
  String get mediaCutterDurationAnd => 'і';

  @override
  String mediaCutterSeekStepButton(Object step) {
    return 'Налаштувати переміщення у медіафайлі: $step';
  }

  @override
  String get mediaCutterSeekStepTitle => 'Переміщення у медіафайлі';

  @override
  String mediaCutterSeekStepSelected(Object step) {
    return 'Крок переміщення у медіафайлі встановлено на $step.';
  }

  @override
  String get mediaCutterPartEffectBackwards => 'Навпаки';

  @override
  String get mediaCutterPartEffectTalkingGuitar => 'Розмовляюча гітара';

  @override
  String get mediaCutterPartEffectMosquito => 'Комар';

  @override
  String get mediaCutterPartEffectOneOfMany => 'Один голос у багато';

  @override
  String get mediaCutterPartEffectOrganVocoder => 'Розмовляючий орган';

  @override
  String get mediaCutterPartEffectWarped => 'Деформований';

  @override
  String get mediaCutterPartEffectSwirling => 'Стереовихор';

  @override
  String get mediaCutterPartEffectVader => 'Темний кінематографічний голос';

  @override
  String get mediaCutterPartEffectMetallic => 'Металевий';

  @override
  String get mediaCutterPartEffectSongbird => 'Пташка';

  @override
  String get mediaCutterPartEffectExterminator => 'Екстермінатор';

  @override
  String get mediaCutterPartEffectRainAndThunder => 'Дощ і грім';

  @override
  String get mediaCutterPartEffectJungle => 'Джунглі';

  @override
  String get mediaCutterPartEffectCrowd => 'Натовп';

  @override
  String get mediaCutterPartEffectSlotMachines => 'Гральні автомати';

  @override
  String get mediaCutterPartEffectTraffic => 'Дорожній рух';

  @override
  String get mediaCutterPartEffectSpaceship => 'Космічний корабель';

  @override
  String get mediaCutterPartEffectCricket => 'Цвіркун';

  @override
  String get mediaCutterPartEffectSiren => 'Сирена';

  @override
  String get mediaCutterPartEffectSleighBells => 'Дзвіночки';

  @override
  String get mediaCutterPartEffectDj => 'DJ і скретч';

  @override
  String get mediaCutterPartEffectApplause => 'Оплески';

  @override
  String get mediaCutterPartEffectBadMelody => 'Фальшива мелодія';

  @override
  String get mediaCutterPartEffectBadHarmony => 'Дисонансна гармонія';

  @override
  String get mediaCutterPartEffectWarmVoice => 'Теплий голос';

  @override
  String get mediaCutterPartEffectTurtle => 'Черепаха';

  @override
  String get mediaCutterPartEffectHaunting => 'Моторошний';

  @override
  String get radioPreviousPage => 'Попередні';

  @override
  String get noRecentRadios => 'Недавніх радіостанцій немає.';

  @override
  String get radioBrowseByCity => 'Перегляд за містом';

  @override
  String get radioCityInputHint => 'Введіть назву міста...';

  @override
  String get openItem => 'Відкрити';

  @override
  String get clearSearch => 'Очистити пошук';

  @override
  String get clearText => 'Очистити текст';

  @override
  String clearedTextAnnouncement(String value) {
    return '$value видалено.';
  }

  @override
  String get textDeletedAnnouncement => 'Текст видалено.';

  @override
  String get fileTypeLabel => 'Файл';

  @override
  String get cinemaTrailerLoading => 'Завантаження трейлера';

  @override
  String get cinemaNoTrailer => 'Для цього фільму немає доступного трейлера';

  @override
  String get radioScheduleHours => 'Години';

  @override
  String get radioScheduleSelectHours => 'Виберіть години';

  @override
  String get radioScheduleMinutes => 'Хвилини';

  @override
  String get radioScheduleSelectMinutes => 'Виберіть хвилини';

  @override
  String radioScheduleLabeledValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String get radioScheduleStopCurrentFirst =>
      'Завершіть поточний запис, перш ніж планувати новий.';

  @override
  String get radioScheduleStartTime => 'Час початку';

  @override
  String get radioScheduleEndTime => 'Час завершення';

  @override
  String get radioScheduleDialogTitle => 'Запланувати запис';

  @override
  String get radioScheduleOpenRequirement =>
      'Запланований запис продовжує працювати, поки ви переходите між іншими екранами Sonarpad. Sonarpad має залишатися відкритим; якщо застосунок закриє або призупинить система, запуск не гарантується.';

  @override
  String radioScheduleStartTimeValue(Object time) {
    return 'Час початку: $time';
  }

  @override
  String radioScheduleEndTimeValue(Object time) {
    return 'Час завершення: $time';
  }

  @override
  String get radioScheduleOptionalTitle => 'Необов’язкова назва';

  @override
  String get radioScheduleTitleHint =>
      'Залиште порожнім, щоб використовувати назву радіо або TV';

  @override
  String get radioScheduleAction => 'Запланувати';

  @override
  String radioScheduledRecordingRange(Object start, Object end) {
    return 'Запис заплановано: $start - $end.';
  }

  @override
  String get radioScheduledRecordingAlreadyActive =>
      'Запланований запис не розпочато: інший запис уже триває.';

  @override
  String get radioScheduledRecordingStarted => 'Запланований запис розпочато.';

  @override
  String radioScheduledRecordingError(Object error) {
    return 'Помилка запланованого запису: $error';
  }

  @override
  String get radioScheduledRecordingSaved => 'Запланований запис збережено.';

  @override
  String radioScheduledRecordingSaveError(Object error) {
    return 'Помилка збереження запланованого запису: $error';
  }

  @override
  String get radioScheduledRecordingCancelled =>
      'Запланований запис скасовано.';

  @override
  String radioScheduledRecordingRangeWithTitle(
    Object start,
    Object end,
    Object title,
  ) {
    return 'Запис заплановано: $start - $end. Назва: $title.';
  }

  @override
  String get radioScheduleCancelAction => 'Скасувати запланований запис';

  @override
  String get radioLanguageTr => 'Турецька';

  @override
  String get radioCountryOptionTr => 'Туреччина';

  @override
  String get radioCommunityLanguageTurkish => 'Турецька';

  @override
  String get simplifiedChineseLanguageName => 'Китайська спрощена';

  @override
  String get chinaCountryName => 'Китай';

  @override
  String get technicalErrorGeneric => 'Технічна помилка. Спробуйте ще раз.';

  @override
  String get onlineVideoPreparationFailed => 'Не вдалося підготувати відео.';

  @override
  String cinemaTrailerTitle(String title) {
    return 'Трейлер: $title';
  }

  @override
  String mediaCutterExportPartProgress(int index, int total) {
    return 'Частина $index з $total';
  }

  @override
  String get mediaCutterExportFinalVerification => 'Фінальна перевірка';

  @override
  String get mediaCutterExportMergeParts => 'Об’єднання частин';

  @override
  String get mediaCutterExportFileCheck => 'Перевірка файлу';

  @override
  String get mediaCutterExportPublishing => 'Публікація';

  @override
  String get mediaCutterExportCompletion => 'Завершення';

  @override
  String get mediaCutterAddTrack => 'Додати нову доріжку';

  @override
  String get mediaCutterChooseAudioTrack => 'Вибрати аудіофайл';

  @override
  String mediaCutterAddedTrackSelected(String name) {
    return 'Вибрано аудіофайл: $name';
  }

  @override
  String get mediaCutterOriginalTrackVolume => 'Гучність оригінальної доріжки';

  @override
  String get mediaCutterNewTrackVolume => 'Гучність нової доріжки';

  @override
  String get mediaCutterLoopNewTrack => 'Повторювати нову доріжку циклічно';

  @override
  String get mediaCutterPreviewNewTrack => 'Прослухати попередньо';

  @override
  String get mediaCutterFinalizeTrack => 'Завершити';

  @override
  String mediaCutterAddedTrackApplied(String name) {
    return 'Нову доріжку додано: $name';
  }

  @override
  String get mediaCutterAddedTrackInvalidAudio =>
      'Вибраний файл не містить дійсної аудіодоріжки.';

  @override
  String get mediaCutterAddedTrackPreviewPreparing =>
      'Підготовка попереднього прослуховування…';

  @override
  String get mediaCutterAddedTrackPreviewFailed =>
      'Не вдалося створити попереднє прослуховування.';

  @override
  String get mediaCutterMixingAddedTrack => 'Змішування нової доріжки';

  @override
  String get podcastImportIntoMediaCutter =>
      'Імпортувати в обрізання медіафайлу';

  @override
  String get preserveMedia => 'Зберегти вміст';

  @override
  String get preserveMediaSaving => 'Збереження вмісту…';

  @override
  String get preserveMediaSaved => 'Вміст збережено в Документах Sonarpad.';

  @override
  String get preserveMediaError => 'Не вдалося зберегти вміст.';

  @override
  String get mediaProcessingCompleted => 'Обробку завершено.';

  @override
  String get saveInSonarpadDocuments => 'Зберегти в Документах Sonarpad';

  @override
  String get mediaCutterProcess => 'Обробити';

  @override
  String get sonarTubeGoToChannel => 'Перейти до каналу';

  @override
  String get sonarTubeViewComments => 'Переглянути коментарі';

  @override
  String get sonarTubeComments => 'Коментарі';

  @override
  String get sonarTubeNoComments => 'Коментарів немає.';

  @override
  String get sonarTubeLoadMoreComments => 'Завантажити більше коментарів';

  @override
  String get sonarTubeTranscribeVideo => 'Транскрибувати відео';

  @override
  String get sonarTubeTranscript => 'Транскрипція';

  @override
  String get sonarTubeNoTranscript =>
      'Для цього відео немає доступної транскрипції.';

  @override
  String get sonarTubeCopyTranscript => 'Копіювати транскрипцію';

  @override
  String get sonarTubeTranscriptCopied =>
      'Транскрипцію скопійовано в буфер обміну';

  @override
  String get sonarTubeTranscriptSavedInDocuments =>
      'Транскрипцію збережено в Документах.';

  @override
  String get copyToClipboard => 'Копіювати в буфер обміну';

  @override
  String get textCopiedToClipboard => 'Текст скопійовано в буфер обміну';

  @override
  String get protectDocumentWithPassword => 'Захистити паролем';

  @override
  String get removeDocumentPasswordProtection => 'Зняти захист паролем';

  @override
  String get documentPassword => 'Пароль';

  @override
  String get confirmDocumentPassword => 'Підтвердити пароль';

  @override
  String get chooseDocumentPassword =>
      'Введіть пароль і підтвердьте його. Пароль буде потрібен перед відкриттям або поширенням цього документа.';

  @override
  String get enterCurrentDocumentPassword =>
      'Введіть поточний пароль, щоб зняти захист.';

  @override
  String get documentPasswordRequired => 'Введіть пароль.';

  @override
  String get documentPasswordsDoNotMatch => 'Паролі не збігаються.';

  @override
  String get incorrectDocumentPassword => 'Неправильний пароль.';

  @override
  String get documentPasswordProtectionEnabled => 'Захист паролем увімкнено.';

  @override
  String get documentPasswordProtectionRemoved => 'Захист паролем знято.';

  @override
  String get documentPasswordRequiredTitle => 'Потрібен пароль';

  @override
  String get enterDocumentPasswordToShare =>
      'Цей документ захищено. Введіть пароль, щоб продовжити поширення.';

  @override
  String get enterDocumentPasswordToOpen =>
      'Цей документ захищено. Введіть пароль, щоб відкрити його.';

  @override
  String get documentPasswordProtectedStatus => 'Захищено паролем';

  @override
  String get rename => 'Перейменувати';

  @override
  String get renameRecording => 'Перейменувати запис';

  @override
  String get newRecordingName => 'Нова назва запису';

  @override
  String get recordingCannotRenameWhileInProgress =>
      'Неможливо перейменувати запис, що триває.';

  @override
  String get recordingNameAlreadyExists => 'Запис із такою назвою вже існує.';

  @override
  String get renameDocument => 'Перейменувати документ';

  @override
  String get newDocumentName => 'Нова назва документа';

  @override
  String get documentNameAlreadyExists => 'Документ із такою назвою вже існує.';

  @override
  String get recordingExitPrompt =>
      'Триває запис. Зупинити його чи продовжити запис?';

  @override
  String get continueRecording => 'Продовжити запис';

  @override
  String get settingsShowOnlyMultilingualEdgeVoices =>
      'Показувати лише багатомовні голоси';

  @override
  String get weatherAirQuality => 'Якість повітря';

  @override
  String get weatherAirQualityGood => 'Добра';

  @override
  String get weatherAirQualityFair => 'Задовільна';

  @override
  String get weatherAirQualityModerate => 'Помірна';

  @override
  String get weatherAirQualityPoor => 'Погана';

  @override
  String get weatherAirQualityVeryPoor => 'Дуже погана';

  @override
  String get weatherAirQualityExtremelyPoor => 'Надзвичайно погана';

  @override
  String get sonarpadAudiodescriptionsTitle => 'Аудіодескрипції Sonarpad';

  @override
  String get sonarpadAudiodescriptionsAll => 'Усі аудіодескрипції Sonarpad';

  @override
  String get sonarpadAudiodescriptionsSearchHint =>
      'Шукати фільм, серіал або епізод';

  @override
  String get sortBy => 'Сортувати за';

  @override
  String get sortAlphabetical => 'За абеткою';

  @override
  String get sortChronological => 'Хронологічно';

  @override
  String get contentUnavailable => 'Вміст недоступний.';

  @override
  String get downloadUnavailable => 'Завантаження недоступне.';

  @override
  String get sonarTubeChannelPlaylists => 'Плейлисти';

  @override
  String get sonarTubeChannelShorts => 'Shorts';

  @override
  String sonarTubeVideoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count відео',
      one: '1 відео',
    );
    return '$_temp0';
  }

  @override
  String get sonarTubeViewDescription => 'Переглянути опис';

  @override
  String get sonarTubeDescription => 'Опис';

  @override
  String get sonarTubeNoDescription =>
      'Для цього відео немає доступного опису.';

  @override
  String get pyannoteTestTitle => 'Мобільний тест pyannote';

  @override
  String get pyannoteTestInstructions =>
      'Цей тест використовує ту саму модель ONNX pyannote, що й Windows. Для першого порівняння використайте швидкий тест перших 2 хвилин.';

  @override
  String get pyannoteQuickTest => 'Швидкий тест pyannote: перші 2 хвилини';

  @override
  String get pyannoteFullTest => 'Повний тест pyannote: увесь файл';

  @override
  String get pyannoteShareArtifacts =>
      'Поділитися канонічним WAV і мобільним результатом JSON';

  @override
  String get pyannoteInitialStatus =>
      'Виберіть аудіо- або відеофайл. Для першого порівняння використайте швидкий тест.';

  @override
  String get pyannotePreparingQuick =>
      'Підготовка швидкого тесту перших 2 хвилин...';

  @override
  String get pyannotePreparingFull => 'Підготовка повного тесту...';

  @override
  String get pyannoteCompletedStatus =>
      'Мобільний тест завершено. Поділіться WAV і JSON та використайте той самий WAV у тесті Windows.';

  @override
  String get pyannoteFilesUnavailable =>
      'Файли останнього тесту більше недоступні.';

  @override
  String get pyannoteFailure => 'Тест pyannote не виконано.';

  @override
  String get pyannoteShareText =>
      'Sonarpad: мобільний тест відповідності pyannote. Використайте вкладений канонічний WAV також у тесті Windows.';

  @override
  String get pyannoteShareSubject => 'Тест pyannote Sonarpad';

  @override
  String get pyannoteBenchmark10Min =>
      'Тест швидкодії pyannote: перші 10 хвилин';

  @override
  String get pyannoteBenchmarkPreparing =>
      'Виконується тест швидкодії pyannote для перших 10 хвилин...';

  @override
  String get pyannoteBenchmarkCompleted =>
      'Тест завершено. Докладні результати записано в журнал Sonarpad.';

  @override
  String get pyannoteCandidateValidation5x10m =>
      'Перевірити крок 2 + відступ 0,35 на п’яти 10-хвилинних фрагментах';

  @override
  String get pyannoteCandidateValidationPreparing =>
      'Виконується перевірка pyannote на п’яти фрагментах фільму...';

  @override
  String get pyannoteCandidateValidationPassed =>
      'Перевірку завершено: крок 2 + відступ 0,35 пройшов критерії безпеки. Подробиці дивіться в журналі.';

  @override
  String get pyannoteCandidateValidationFailed =>
      'Перевірку завершено: крок 2 + відступ 0,35 не пройшов усі критерії безпеки. Подробиці дивіться в журналі.';

  @override
  String get pyannoteXnnpackBenchmark10Min =>
      'Тест CPU проти XNNPACK: перші 10 хвилин';

  @override
  String get pyannoteXnnpackBenchmarkPreparing =>
      'Порівняння CPU та XNNPACK на перших 10 хвилинах...';

  @override
  String get pyannoteXnnpackBenchmarkCompleted =>
      'Тест CPU проти XNNPACK завершено. Перевірте журнал щодо паритету та швидкості.';

  @override
  String get audioDescriptionCreateAiTitle =>
      'Створити аудіоопис за допомогою ШІ';

  @override
  String get audioDescriptionChooseVideo => 'Вибрати відео';

  @override
  String get audioDescriptionAiService => 'Служба ШІ';

  @override
  String get audioDescriptionUseGeminiKey => 'Використовувати ключ API Gemini';

  @override
  String get audioDescriptionUseSonarpadAi =>
      'Використовувати службу Sonarpad AI';

  @override
  String get audioDescriptionGeminiApiKey => 'Ключ API Gemini';

  @override
  String get audioDescriptionGeminiModel => 'Модель Gemini';

  @override
  String get audioDescriptionRefreshModels => 'Оновити список моделей';

  @override
  String get audioDescriptionRefreshingModels => 'Оновлення моделей...';

  @override
  String get audioDescriptionSonarpadCode => 'Особистий код Sonarpad AI';

  @override
  String get audioDescriptionActivateSonarpad =>
      'Активувати / перевірити Sonarpad AI';

  @override
  String get audioDescriptionActivatingSonarpad => 'Активація Sonarpad AI...';

  @override
  String get audioDescriptionServerManagedModel =>
      'Керується службою Sonarpad AI';

  @override
  String get audioDescriptionLanguage => 'Мова аудіоопису';

  @override
  String get audioDescriptionCustomInstructions =>
      'Вказівки для Gemini (необов’язково). Наприклад, зосередься на одязі або використовуй простішу мову.';

  @override
  String get audioDescriptionDetailLevel => 'Рівень деталізації';

  @override
  String get audioDescriptionDetailConcise => 'Короткий';

  @override
  String get audioDescriptionDetailNormal => 'Звичайний';

  @override
  String get audioDescriptionDetailDetailed => 'Детальний';

  @override
  String get audioDescriptionDetailIntensive => 'Інтенсивний';

  @override
  String get audioDescriptionExtendedPauses =>
      'Дозволити подовжені паузи, якщо опис не вміщується в тишу';

  @override
  String get audioDescriptionRecognizeCharacters =>
      'Намагатися розпізнавати персонажів і використовувати їхні імена';

  @override
  String get audioDescriptionMp3Bitrate => 'Бітрейт MP3';

  @override
  String get audioDescriptionSourceVolume => 'Гучність фільму';

  @override
  String get audioDescriptionSourceVolumeHint =>
      'Налаштуйте базову гучність фільму. Під час аудіоопису вона автоматично додатково знижується.';

  @override
  String get audioDescriptionAudioNormal => 'Звичайний';

  @override
  String get audioDescriptionMixPreview =>
      'Прослухати пробу з фільмом і голосом';

  @override
  String get audioDescriptionMixPreviewPreparing => 'Підготовка звукової проби';

  @override
  String get audioDescriptionMixPreviewStop => 'Зупинити звукову пробу';

  @override
  String get audioDescriptionMixPreviewPhrase =>
      'Проба аудіоопису з автоматичним приглушенням звуку.';

  @override
  String get audioDescriptionMixPreviewHint =>
      'Після зміни гучності запускається коротка проба з уривком фільму, вибраним голосом і автоматичним приглушенням звуку фільму.';

  @override
  String get audioDescriptionSaveProject =>
      'Також зберегти проєкт для подальшого редагування';

  @override
  String get audioDescriptionCreate => 'Створити аудіоопис';

  @override
  String get audioDescriptionVoiceTesting => 'Перевірка голосу...';

  @override
  String get audioDescriptionApiKeyRequired => 'Введіть ключ API Gemini.';

  @override
  String get audioDescriptionModelsUpdated => 'Список моделей Gemini оновлено.';

  @override
  String get audioDescriptionModelsError =>
      'Не вдалося оновити список моделей Gemini.';

  @override
  String get audioDescriptionSonarpadCodeRequired =>
      'Введіть особистий код Sonarpad AI.';

  @override
  String get audioDescriptionSonarpadActivated =>
      'Sonarpad AI активний на цьому пристрої.';

  @override
  String get audioDescriptionSonarpadActivationError =>
      'Не вдалося активувати або перевірити Sonarpad AI.';

  @override
  String get audioDescriptionSonarpadDeviceLimitReached =>
      'Досягнуто максимальної кількості пристроїв, пов’язаних із цим кодом Sonarpad AI. Видаліть один із уже пов’язаних пристроїв або зверніться до служби підтримки.';

  @override
  String get audioDescriptionSonarpadBalance => 'Кредит Sonarpad AI';

  @override
  String get audioDescriptionSonarpadBalanceUnavailable =>
      'Кредит недоступний.';

  @override
  String get audioDescriptionSonarpadInsufficientCredit =>
      'Недостатньо кредиту. Поповніть свій API-ключ, щоб продовжити створювати аудіоописи для свого контенту.';

  @override
  String get audioDescriptionEdgeVoiceReady => 'Вибраний голос Edge доступний.';

  @override
  String get audioDescriptionChooseVideoFirst => 'Спочатку виберіть відеофайл.';

  @override
  String get audioDescriptionStagePreparing => 'Підготовка відео...';

  @override
  String get audioDescriptionStageDialogue =>
      'Виявлення діалогів за допомогою pyannote...';

  @override
  String get audioDescriptionStageVideo => 'Підготовка сегментів відео...';

  @override
  String get audioDescriptionStageGemini =>
      'Створення аудіоописів за допомогою ШІ...';

  @override
  String get audioDescriptionStageTts => 'Створення голосів...';

  @override
  String get audioDescriptionStageMixing => 'Створення MP3 з аудіоописом...';

  @override
  String get audioDescriptionCompleted => 'Аудіоопис завершено.';

  @override
  String get audioDescriptionCancelled => 'Створення аудіоопису скасовано.';

  @override
  String get audioDescriptionCancelling => 'Скасування...';

  @override
  String get audioDescriptionGenerationFailed =>
      'Не вдалося створити аудіоопис.';

  @override
  String get audioDescriptionGetGeminiKey => 'Отримати ключ API Gemini';

  @override
  String get audioDescriptionKeepCharacterCatalog =>
      'Зберігати й оновлювати каталог персонажів: корисно для серіалу';

  @override
  String get audioDescriptionCharacterCatalogChoose =>
      'Вибрати збережений каталог персонажів';

  @override
  String get audioDescriptionCharacterCatalogNew => 'Новий каталог';

  @override
  String get audioDescriptionCharacterCatalogNameTitle => 'Каталог персонажів';

  @override
  String get audioDescriptionCharacterCatalogNamePrompt =>
      'Як назвати каталог персонажів?';

  @override
  String get audioDescriptionCharacterCatalogNameError =>
      'Введіть назву каталогу персонажів.';

  @override
  String get audioDescriptionCharacterCatalogSaved =>
      'Каталог персонажів оновлено.';

  @override
  String get audioDescriptionCharacterCatalogSaveWarning =>
      'Аудіоопис створено, але каталог персонажів не вдалося зберегти:';

  @override
  String get audioDescriptionRecognizeScreenText =>
      'Розпізнавати важливий текст на екрані та включати його в аудіоопис';

  @override
  String get audioDescriptionHighDemandTitle => 'Сервіс ШІ дуже завантажений';

  @override
  String get audioDescriptionHighDemandMessage =>
      'Сервіс ШІ досі недоступний після кількох спроб. Продовжувати чекати й повторювати?';

  @override
  String get audioDescriptionContinueWaiting => 'Продовжити очікування';

  @override
  String get audioDescriptionStopGeneration => 'Зупинити';

  @override
  String get audioDescriptionQuotaTitle => 'Квоту Gemini вичерпано';

  @override
  String get audioDescriptionQuotaMessage =>
      'Поточна модель Gemini вичерпала квоту. Можна вибрати іншу модель, продовжити очікування або зупинити.';

  @override
  String get audioDescriptionSwitchModel => 'Вибрати іншу модель';

  @override
  String get audioDescriptionOverlapTitle => 'Останній резервний варіант';

  @override
  String get audioDescriptionOverlapMessage =>
      'Жоден створений опис не вміщується безпечно в паузах без діалогу. Використати останній резервний режим, який може накласти озвучення на діалог? Він ніколи не вмикається автоматично.';

  @override
  String get audioDescriptionAllowOverlap => 'Використати резервний режим';

  @override
  String get audioDescriptionResumeTitle =>
      'Знайдено попередню роботу з аудіодескрипції';

  @override
  String get audioDescriptionResumeMessage =>
      'Sonarpad знайшов сумісну контрольну точку. Продовжити з останнього завершеного фрагмента чи почати спочатку?';

  @override
  String get audioDescriptionResume => 'Продовжити';

  @override
  String get audioDescriptionRestart => 'Почати спочатку';

  @override
  String get audioDescriptionStageBriefRetry =>
      'Повторний аналіз із короткими описами...';

  @override
  String get audioDescriptionBriefRetryTitle => 'Повторити з короткими описами';

  @override
  String get audioDescriptionBriefRetryMessage =>
      'Жоден створений опис не вміщується безпечно в проміжках без діалогу. Перш ніж дозволити озвучення поверх діалогів, повторити аналіз один раз із дуже короткими описами?';

  @override
  String get audioDescriptionRetryBrief => 'Повторити в режимі «Коротко»';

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
  String get audioDescriptionCancelConfirmation =>
      'Ви впевнені, що хочете скасувати створення аудіодескрипції?';

  @override
  String get audioDescriptionEditProject => 'Редагувати наявний проєкт';

  @override
  String get audioDescriptionFindProject => 'Шукати в Документах Sonarpad';

  @override
  String get audioDescriptionBrowseProject => 'Огляд…';

  @override
  String get audioDescriptionNoSavedProjects =>
      'У Документах Sonarpad не знайдено проєктів.';

  @override
  String get audioDescriptionContinueAi => 'Продовжити аудіодескрипцію зі ШІ';

  @override
  String get audioDescriptionNoCheckpoint =>
      'Для цього відео не знайдено перерваної аудіодескрипції. Виберіть оригінальне відео, використане раніше.';

  @override
  String get sonarTubeSaveFormatPrompt => 'Виберіть формат збереження';

  @override
  String get sonarTubeSaveAsMp4 => 'Зберегти як MP4';

  @override
  String get sonarTubeSaveAsMp3 => 'Зберегти як MP3';

  @override
  String get developerReportText => 'Опис проблеми';

  @override
  String get audioDescriptionCreateVideoOutput => 'Зберегти аудіоопис у відео';

  @override
  String get audioDescriptionLoadCharacterCatalog =>
      'Завантажити каталог персонажів';

  @override
  String get audioDescriptionImportCharacterCatalog =>
      'Імпортувати каталог із файлу';

  @override
  String get audioDescriptionCharacterCatalogLoaded =>
      'Каталог персонажів завантажено.';

  @override
  String get audioDescriptionCreateWithAi =>
      'Створити аудіоопис за допомогою ШІ';

  @override
  String get settingsHomeCustomization => 'Налаштувати головний екран';

  @override
  String get settingsHomeCustomizationHint =>
      'Виберіть видимі елементи, а без категорій також їх порядок.';

  @override
  String get homeCategories => 'Категорії';

  @override
  String get homeCategoriesHint =>
      'Групувати елементи головного екрана за категоріями.';

  @override
  String get homeVisibleItems => 'Видимі елементи';

  @override
  String get homeReorderItems => 'Змінити порядок елементів';

  @override
  String get homeResetDefaults => 'Відновити типові налаштування';

  @override
  String get homeResetDefaultsConfirmTitle => 'Відновити головний екран?';

  @override
  String get homeResetDefaultsConfirmMessage =>
      'Усі доступні функції знову відображатимуться, категорії буде ввімкнено, а власний порядок буде скинуто.';

  @override
  String get homeResetDefaultsDone =>
      'Головний екран відновлено до типових налаштувань.';

  @override
  String get homeReorderTitle => 'Змінити порядок головного екрана';

  @override
  String get homeMoveItem => 'Перемістити елемент';

  @override
  String get homeDigitalLibrary => 'Цифрова бібліотека';

  @override
  String get homeTv => 'TV';

  @override
  String get homeRaiPlay => 'RaiPlay';

  @override
  String get homeLa7Play => 'LA7 Play';

  @override
  String get homeRaiPlaySound => 'RaiPlay Sound';

  @override
  String get homeOpeningHours => 'Години роботи';

  @override
  String get homeDirectory => 'Пошук місць і підприємств';

  @override
  String get treccaniTitle => 'Енциклопедія Treccani';

  @override
  String get treccaniSearchLabel => 'Пошук в енциклопедії Treccani';

  @override
  String get treccaniNoResults => 'Статей Treccani не знайдено';

  @override
  String get treccaniWholeEntry => 'Уся стаття';

  @override
  String get joinMediaTitle => 'Об’єднати медіафайли';

  @override
  String get joinMediaDescription =>
      'Додайте два або більше аудіо- чи відеофайлів, виберіть порядок і формат виводу та об’єднайте їх в один файл.';

  @override
  String get joinMediaAddFiles => 'Додати медіафайли';

  @override
  String get joinMediaLoadingFiles => 'Перевірка вибраних файлів…';

  @override
  String get joinMediaFilesTitle => 'Файли для об’єднання';

  @override
  String get joinMediaNoFiles => 'Файли ще не додано.';

  @override
  String get joinMediaVideoLabel => 'Відео';

  @override
  String get joinMediaAudioLabel => 'Аудіо';

  @override
  String get joinMediaActionsHint =>
      'Доступні дії: Перемістити вгору, Перемістити вниз, Видалити.';

  @override
  String get joinMediaRemove => 'Видалити';

  @override
  String get joinMediaOutputMp4 =>
      'Формат виходу: MP4. Для аудіофайлів буде використано чорний екран; до відео без звуку буде додано тишу.';

  @override
  String get joinMediaOutputMp3 => 'Формат виходу: MP3.';

  @override
  String get joinMediaJoin => 'Об’єднати';

  @override
  String get joinMediaFileSkipped =>
      'Файл пропущено, бо він недоступний або не містить придатного аудіо чи відео.';

  @override
  String get joinMediaFilesAdded => 'Медіафайли додано.';

  @override
  String get joinMediaRemoved => 'Елемент видалено.';

  @override
  String get joinMediaNeedTwoFiles =>
      'Додайте щонайменше два файли для об’єднання.';

  @override
  String get joinMediaProcessing => 'Об’єднання медіафайлів';

  @override
  String get joinMediaCancelled => 'Об’єднання скасовано.';

  @override
  String get joinMediaFailed => 'Не вдалося об’єднати медіафайли.';

  @override
  String get joinMediaPreparing => 'Підготовка';

  @override
  String get joinMediaNormalizing => 'Підготовка файлу';

  @override
  String get joinMediaMerging => 'Об’єднання файлів';

  @override
  String get joinMediaVerifying => 'Фінальна перевірка';

  @override
  String get joinMediaCompleting => 'Завершення';

  @override
  String get joinMediaCompleted =>
      'Об’єднання завершено. Виберіть, де зберегти файл.';

  @override
  String get joinMediaFormat => 'Формат об’єднання';

  @override
  String get joinMediaChooseFormat => 'Вибрати формат об’єднання';

  @override
  String get joinMediaAudioFormatHint =>
      'Для лише аудіофайлів можна вибрати MP3, M4A, WAV, FLAC, OGG, OPUS, AAC, WMA або AIFF. Типово: MP3.';

  @override
  String get joinMediaVideoFormatHint =>
      'Для відео або змішаних файлів можна вибрати MP4, MKV, MOV, AVI, WMV, MPEG/MPG, FLV, 3GP або TS. Типово: MP4.';

  @override
  String get joinMediaCancelConfirmTitle => 'Скасувати об’єднання?';

  @override
  String get joinMediaCancelConfirmMessage =>
      'Справді скасувати? Поточний процес FFmpeg буде зупинено.';

  @override
  String get joinMediaKeepWorking => 'Продовжити';

  @override
  String get joinMediaConfirmCancel => 'Скасувати об’єднання';

  @override
  String get joinMediaCancelling => 'Скасування…';

  @override
  String get selectDocuments => 'Вибрати документи';

  @override
  String get deleteSelectedDocumentsConfirmation =>
      'Назавжди видалити вибрані документи?';

  @override
  String documentsRemovedCount(int count) {
    return 'Видалено документів: $count.';
  }

  @override
  String get streamReconnecting => 'Спроба повторного підключення…';

  @override
  String get streamPlaybackRetryMessage =>
      'Канал не запустився. Натисніть «Спробувати знову», щоб оновити посилання на потік.';

  @override
  String get settingsMediaSpeedControl =>
      'Увімкнути керування швидкістю відтворення медіафайлів';

  @override
  String get settingsMediaSpeedControlHint =>
      'Показує керування швидкістю для Sonartube, подкастів та іншого записаного вмісту. Прямі трансляції виключено.';

  @override
  String get settingsPreferRaiAudioDescription =>
      'Віддавати перевагу аудіодискрипції, коли вона доступна';

  @override
  String get settingsPreferRaiAudioDescriptionHint =>
      'На каналах Rai автоматично використовує доріжку з аудіодискрипцією, коли вона доступна. Вимкніть цю опцію, щоб віддавати перевагу звичайному італійському аудіо.';

  @override
  String get mediaPlaybackSpeed => 'Швидкість відтворення';

  @override
  String get mediaPlaybackSpeedNormal => 'Звичайна';

  @override
  String get mediaPlaybackSpeedUnavailable =>
      'Ця швидкість не підтримується для цього вмісту. Попередню швидкість відновлено.';

  @override
  String get mediaPlaybackSpeedRecoveryFailed =>
      'Не вдалося відновити швидкість. Відкрийте вміст повторно, щоб спробувати ще раз.';

  @override
  String mediaPlaybackSpeedChanged(String speed) {
    return 'Швидкість відтворення: $speed';
  }

  @override
  String get routeServiceInvalidAddress => 'Недійсна адреса';

  @override
  String routeServiceGeocodingNetworkError(int statusCode) {
    return 'Помилка мережі геокодування: HTTP $statusCode';
  }

  @override
  String routeServiceNetworkError(int statusCode) {
    return 'Помилка мережі маршруту: HTTP $statusCode';
  }

  @override
  String get routeServiceServerError => 'Помилка сервера';

  @override
  String get routeServiceCalculationError =>
      'Помилка розрахунку маршруту на сервері';

  @override
  String get routeServiceUnauthorized =>
      'Неавторизований клієнт. Оновіть Sonarpad або перевірте конфігурацію застосунку.';

  @override
  String get routeServiceStartNotFound => 'Адресу відправлення не знайдено';

  @override
  String get routeServiceDestinationNotFound =>
      'Адресу призначення не знайдено';

  @override
  String get radioLanguageRo => 'Румунська';

  @override
  String get radioCountryOptionRo => 'Румунія';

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
  String get listTimestampToday => 'сьогодні';

  @override
  String get listTimestampYesterday => 'вчора';

  @override
  String get listTimestampDayBeforeYesterday => 'позавчора';

  @override
  String get listTimestampTomorrow => 'завтра';

  @override
  String get listTimestampDayAfterTomorrow => 'післязавтра';

  @override
  String get articleTitleNotFound => 'Назву не знайдено';

  @override
  String get articleUnknownTitle => 'Невідома назва';

  @override
  String get articleAuthorPrefix => 'Автор';

  @override
  String get audioDescriptionProjectEditorTitle =>
      'Редагувати проєкт аудіодескрипції';

  @override
  String get audioDescriptionProjectOpen => 'Відкрити проєкт аудіодескрипції';

  @override
  String get audioDescriptionProjectLabel => 'Project';

  @override
  String get audioDescriptionProjectChooseSource => 'Вибрати оригінальне відео';

  @override
  String get audioDescriptionProjectSource => 'Original video';

  @override
  String get audioDescriptionProjectDescription => 'Опис';

  @override
  String get audioDescriptionProjectDescriptionText => 'Текст опису';

  @override
  String get audioDescriptionProjectPreviewDescription => 'Відтворити опис';

  @override
  String get audioDescriptionProjectApplyText => 'Застосувати зміну';

  @override
  String get audioDescriptionProjectDeleteDescription => 'Видалити опис';

  @override
  String get audioDescriptionProjectDeleteConfirmation =>
      'Delete the selected description from the project?';

  @override
  String get audioDescriptionProjectCannotDeleteLast =>
      'The only description in the project cannot be deleted.';

  @override
  String get audioDescriptionProjectApplyVoice =>
      'Застосувати голос до проєкту';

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
  String get audioDescriptionProjectReexportMp3 => 'Повторно експортувати MP3';

  @override
  String get audioDescriptionProjectExportSrt => 'Експортувати як SRT';

  @override
  String get audioDescriptionProjectExportVtt => 'Експортувати як VTT';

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
  String get audioDescriptionProjectWorking => 'Обробка проєкту…';

  @override
  String get audioDescriptionProjectExported => 'Проєкт експортовано.';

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
  String get audioDescriptionProjectShare => 'Поділитися';

  @override
  String get audioDescriptionProjectSaveDocuments =>
      'Зберегти в Документах Sonarpad';

  @override
  String get audioDescriptionProjectSavedDocuments =>
      'Files saved in Sonarpad Documents.';

  @override
  String get audioDescriptionProjectCancel => 'Cancel';

  @override
  String get audioDescriptionProjectChooseFromFiles => 'Вибрати відео з Файлів';

  @override
  String get audioDescriptionProjectImportFromPhotos =>
      'Імпортувати відео з Фото';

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
  String get newsArticleSubscribersOnly =>
      'Ця стаття доступна лише передплатникам.';

  @override
  String wikipediaSearchHttpError(int statusCode) {
    return 'Errore Wikipedia: $statusCode';
  }

  @override
  String wikipediaImportHttpError(int statusCode) {
    return 'Errore importazione Wikipedia: $statusCode';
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
  String get podcastCategoryAll => 'Усі категорії';

  @override
  String get podcastCategoryArts => 'Мистецтво';

  @override
  String get podcastCategoryBusiness => 'Бізнес';

  @override
  String get podcastCategoryComedy => 'Комедія';

  @override
  String get podcastCategoryEducation => 'Освіта';

  @override
  String get podcastCategoryFiction => 'Художня література';

  @override
  String get podcastCategoryGovernment => 'Уряд';

  @override
  String get podcastCategoryHealthAndFitness => 'Здоров’я та фітнес';

  @override
  String get podcastCategoryHistory => 'Історія';

  @override
  String get podcastCategoryKidsAndFamily => 'Діти та сім’я';

  @override
  String get podcastCategoryLeisure => 'Дозвілля';

  @override
  String get podcastCategoryMusic => 'Музика';

  @override
  String get podcastCategoryNews => 'Новини';

  @override
  String get podcastCategoryReligionAndSpirituality => 'Релігія та духовність';

  @override
  String get podcastCategoryScience => 'Наука';

  @override
  String get podcastCategorySocietyAndCulture => 'Суспільство та культура';

  @override
  String get podcastCategorySports => 'Спорт';

  @override
  String get podcastCategoryTechnology => 'Технології';

  @override
  String get podcastCategoryTrueCrime => 'Справжні злочини';

  @override
  String get podcastCategoryTvAndFilm => 'Телебачення та кіно';

  @override
  String get podcastCategoryBooks => 'Книги';

  @override
  String get podcastCategoryDesign => 'Дизайн';

  @override
  String get podcastCategoryFashionAndBeauty => 'Мода та краса';

  @override
  String get podcastCategoryFood => 'Їжа';

  @override
  String get podcastCategoryPerformingArts => 'Виконавські мистецтва';

  @override
  String get podcastCategoryVisualArts => 'Образотворче мистецтво';

  @override
  String get podcastCategoryCareers => 'Кар’єра';

  @override
  String get podcastCategoryEntrepreneurship => 'Підприємництво';

  @override
  String get podcastCategoryInvesting => 'Інвестиції';

  @override
  String get podcastCategoryManagement => 'Менеджмент';

  @override
  String get podcastCategoryMarketing => 'Маркетинг';

  @override
  String get podcastCategoryNonProfit => 'Некомерційні організації';

  @override
  String get podcastCategoryComedyInterviews => 'Комедійні інтерв’ю';

  @override
  String get podcastCategoryImprov => 'Імпровізація';

  @override
  String get podcastCategoryStandUp => 'Стендап';

  @override
  String get podcastCategoryCourses => 'Курси';

  @override
  String get podcastCategoryHowTo => 'Практичні поради';

  @override
  String get podcastCategoryLanguageLearning => 'Вивчення мов';

  @override
  String get podcastCategorySelfImprovement => 'Особистісний розвиток';

  @override
  String get podcastCategoryComedyFiction => 'Комедійна проза';

  @override
  String get podcastCategoryDrama => 'Драма';

  @override
  String get podcastCategoryScienceFiction => 'Наукова фантастика';

  @override
  String get podcastCategoryAlternativeHealth => 'Альтернативне здоров’я';

  @override
  String get podcastCategoryFitness => 'Фітнес';

  @override
  String get podcastCategoryMedicine => 'Медицина';

  @override
  String get podcastCategoryMentalHealth => 'Психічне здоров’я';

  @override
  String get podcastCategoryNutrition => 'Харчування';

  @override
  String get podcastCategorySexuality => 'Сексуальність';

  @override
  String get podcastCategoryEducationForKids => 'Освіта дітей';

  @override
  String get podcastCategoryParenting => 'Батьківство';

  @override
  String get podcastCategoryPetsAndAnimals => 'Домашні тварини';

  @override
  String get podcastCategoryStoriesForKids => 'Історії для дітей';

  @override
  String get podcastCategoryAnimationAndManga => 'Анімація та манґа';

  @override
  String get podcastCategoryAutomotive => 'Автомобілі';

  @override
  String get podcastCategoryAviation => 'Авіація';

  @override
  String get podcastCategoryCrafts => 'Ремесла';

  @override
  String get podcastCategoryGames => 'Ігри';

  @override
  String get podcastCategoryHobbies => 'Хобі';

  @override
  String get podcastCategoryHomeAndGarden => 'Дім і сад';

  @override
  String get podcastCategoryVideoGames => 'Відеоігри';

  @override
  String get podcastCategoryMusicCommentary => 'Музичні коментарі';

  @override
  String get podcastCategoryMusicHistory => 'Історія музики';

  @override
  String get podcastCategoryMusicInterviews => 'Музичні інтерв’ю';

  @override
  String get podcastCategoryBusinessNews => 'Ділові новини';

  @override
  String get podcastCategoryDailyNews => 'Щоденні новини';

  @override
  String get podcastCategoryEntertainmentNews => 'Новини шоу-бізнесу';

  @override
  String get podcastCategoryNewsCommentary => 'Коментарі до новин';

  @override
  String get podcastCategoryPolitics => 'Політика';

  @override
  String get podcastCategorySportsNews => 'Спортивні новини';

  @override
  String get podcastCategoryTechNews => 'Технологічні новини';

  @override
  String get podcastCategoryBuddhism => 'Буддизм';

  @override
  String get podcastCategoryChristianity => 'Християнство';

  @override
  String get podcastCategoryHinduism => 'Індуїзм';

  @override
  String get podcastCategoryIslam => 'Іслам';

  @override
  String get podcastCategoryJudaism => 'Юдаїзм';

  @override
  String get podcastCategoryReligion => 'Релігія';

  @override
  String get podcastCategorySpirituality => 'Духовність';

  @override
  String get podcastCategoryAstronomy => 'Астрономія';

  @override
  String get podcastCategoryChemistry => 'Хімія';

  @override
  String get podcastCategoryEarthSciences => 'Науки про Землю';

  @override
  String get podcastCategoryLifeSciences => 'Науки про життя';

  @override
  String get podcastCategoryMathematics => 'Математика';

  @override
  String get podcastCategoryNaturalSciences => 'Природничі науки';

  @override
  String get podcastCategoryNature => 'Природа';

  @override
  String get podcastCategoryPhysics => 'Фізика';

  @override
  String get podcastCategorySocialSciences => 'Соціальні науки';

  @override
  String get podcastCategoryDocumentary => 'Документалістика';

  @override
  String get podcastCategoryPersonalJournals => 'Особисті щоденники';

  @override
  String get podcastCategoryPhilosophy => 'Філософія';

  @override
  String get podcastCategoryPlacesAndTravel => 'Місця та подорожі';

  @override
  String get podcastCategoryRelationships => 'Стосунки';

  @override
  String get podcastCategoryBaseball => 'Бейсбол';

  @override
  String get podcastCategoryBasketball => 'Баскетбол';

  @override
  String get podcastCategoryCricket => 'Крикет';

  @override
  String get podcastCategoryFantasySports => 'Фентезі-спорт';

  @override
  String get podcastCategoryFootball => 'Американський футбол';

  @override
  String get podcastCategoryGolf => 'Гольф';

  @override
  String get podcastCategoryHockey => 'Хокей';

  @override
  String get podcastCategoryRugby => 'Регбі';

  @override
  String get podcastCategoryRunning => 'Біг';

  @override
  String get podcastCategorySoccer => 'Футбол';

  @override
  String get podcastCategorySwimming => 'Плавання';

  @override
  String get podcastCategoryTennis => 'Теніс';

  @override
  String get podcastCategoryVolleyball => 'Волейбол';

  @override
  String get podcastCategoryWilderness => 'Дика природа';

  @override
  String get podcastCategoryWrestling => 'Боротьба';

  @override
  String get podcastCategoryAfterShows => 'Післяшоу';

  @override
  String get podcastCategoryFilmHistory => 'Історія кіно';

  @override
  String get podcastCategoryFilmInterviews => 'Інтерв’ю про кіно';

  @override
  String get podcastCategoryFilmReviews => 'Рецензії на фільми';

  @override
  String get podcastCategoryTvReviews => 'Рецензії на телебачення';

  @override
  String get weatherConditionClearSky => 'Ясно';

  @override
  String get weatherConditionMainlyClear => 'Переважно ясно';

  @override
  String get weatherConditionPartlyCloudy => 'Мінлива хмарність';

  @override
  String get weatherConditionOvercast => 'Хмарно';

  @override
  String get weatherConditionFog => 'Туман';

  @override
  String get weatherConditionRimeFog => 'Туман з памороззю';

  @override
  String get weatherConditionLightDrizzle => 'Слабка мряка';

  @override
  String get weatherConditionModerateDrizzle => 'Помірна мряка';

  @override
  String get weatherConditionDenseDrizzle => 'Сильна мряка';

  @override
  String get weatherConditionLightFreezingDrizzle => 'Слабка крижана мряка';

  @override
  String get weatherConditionDenseFreezingDrizzle => 'Сильна крижана мряка';

  @override
  String get weatherConditionLightRain => 'Слабкий дощ';

  @override
  String get weatherConditionModerateRain => 'Помірний дощ';

  @override
  String get weatherConditionHeavyRain => 'Сильний дощ';

  @override
  String get weatherConditionLightFreezingRain => 'Слабкий крижаний дощ';

  @override
  String get weatherConditionHeavyFreezingRain => 'Сильний крижаний дощ';

  @override
  String get weatherConditionLightSnowfall => 'Слабкий сніг';

  @override
  String get weatherConditionModerateSnowfall => 'Помірний сніг';

  @override
  String get weatherConditionHeavySnowfall => 'Сильний сніг';

  @override
  String get weatherConditionSnowGrains => 'Снігові зерна';

  @override
  String get weatherConditionLightRainShowers => 'Слабкі зливи';

  @override
  String get weatherConditionModerateRainShowers => 'Помірні зливи';

  @override
  String get weatherConditionViolentRainShowers => 'Сильні зливи';

  @override
  String get weatherConditionLightSnowShowers => 'Слабкі снігові заряди';

  @override
  String get weatherConditionHeavySnowShowers => 'Сильні снігові заряди';

  @override
  String get weatherConditionThunderstorm => 'Гроза';

  @override
  String get weatherConditionThunderstormLightHail => 'Гроза зі слабким градом';

  @override
  String get weatherConditionThunderstormHeavyHail => 'Гроза із сильним градом';

  @override
  String get documentsImportFromFiles => 'Імпортувати з Файлів';

  @override
  String get sonarTubeOpenUrl => 'Відкрити URL';

  @override
  String get sonarTubeUrlPrompt => 'Вставте URL відео YouTube';

  @override
  String get sonarMusicAll => 'Все';

  @override
  String get sonarMusicSong => 'Пісні';

  @override
  String get sonarMusicVideo => 'Музичні відео';

  @override
  String get sonarMusicAlbum => 'Альбоми';

  @override
  String get sonarMusicAllAlbums => 'Усі альбоми';

  @override
  String get sonarMusicArtist => 'Виконавці';

  @override
  String get sonarMusicPlaylist => 'Плейлисти';

  @override
  String get sonarMusicFavorites => 'Улюблене';

  @override
  String get sonarMusicRecent => 'Нещодавні';

  @override
  String get sonarMusicOpen => 'Відкрити URL';

  @override
  String get sonarMusicLoad => 'Більше';

  @override
  String get sonarMusicArtistOpen => 'До виконавця';

  @override
  String get sonarMusicAlbumOpen => 'До альбому';

  @override
  String get sonarMusicPlayAll => 'Відтворити все';

  @override
  String get sonarMusicShare => 'Поділитися';

  @override
  String get sonarMusicAdd => 'Додати в обране';

  @override
  String get sonarMusicRemove => 'Вилучити з обраного';

  @override
  String get sonarMusicEmpty => 'Немає результатів';

  @override
  String get sonarMusicInvalid => 'Не вдалося відкрити';

  @override
  String get sonarMusicDescription => 'Опис';

  @override
  String get sonarMusicShuffle => 'Випадково';

  @override
  String get sonarMusicSave => 'Зберегти медіа';

  @override
  String get sonarMusicSuggest => 'Підказки';

  @override
  String get sonarMusicSearchHint => 'Пісня, виконавець або альбом';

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
  String get cloudFilePickerLoading => 'Завантаження файлу';

  @override
  String get cloudFilePickerPreparing => 'Підготовка файлу з хмари…';

  @override
  String get cloudFilePickerUnknownSize => 'Завантаження…';

  @override
  String get cloudFilePickerCancelling => 'Скасування…';

  @override
  String get audioPlaybackNotificationChannelName => 'Відтворення аудіо';

  @override
  String get documentExportFallbackName => 'Документ';

  @override
  String get documentExportAudiobookSuffix => 'аудіокнига';

  @override
  String get convertMediaWavFloat32 => '32 біти з рухомою комою';

  @override
  String get cloudFilePickerCopying => 'Копіювання файлу до Sonarpad';

  @override
  String get audioDescriptionNonverbalVocals =>
      'Дозволити описи під час невербальних голосових звуків';

  @override
  String get importVideoFromGallery => 'Вибрати з галереї';

  @override
  String get sharedVideoOpen => 'Відкрити відео';

  @override
  String get videoTypeUnavailable => 'Неможливо відкрити відео такого типу.';

  @override
  String get developerReportEmailOptional =>
      'Email (необов’язково, для відповіді)';

  @override
  String get developerReportEmailInvalid =>
      'Введіть коректну адресу електронної пошти або залиште поле порожнім.';

  @override
  String get convertMediaDestination => 'Місце збереження перетворених файлів';

  @override
  String get exportAskEveryTime => 'Запитувати щоразу';

  @override
  String get selectAudioTrack => 'Вибрати звукову доріжку';

  @override
  String get radioSearchSongWithSonarMusic => 'Знайти пісню в SonarMusic';

  @override
  String get radioRecognizeSong => 'Розпізнати пісню';

  @override
  String get radioSongListening => 'Розпізнавання пісні…';

  @override
  String get radioSongNoMatch => 'Пісню не розпізнано.';

  @override
  String get radioSongFailed =>
      'Не вдалося розпізнати пісню. Спробуйте ще раз.';

  @override
  String get castToDevice => 'Транслювати на пристрій';

  @override
  String get castAirPlay => 'Вибрати пристрій AirPlay';

  @override
  String get castFormatRejected => 'Пристрій не підтримує цей формат.';

  @override
  String get castNoDevices =>
      'Пристроїв не знайдено. Перевірте підключення до однієї мережі Wi-Fi та спробуйте знову.';

  @override
  String get castFailure =>
      'Не вдалося транслювати або з’єднання втрачено. Можна продовжити на цьому пристрої.';

  @override
  String get castResumeHere => 'Продовжити на цьому пристрої';

  @override
  String get settingsShowCast =>
      'Показувати «Транслювати на пристрій» у сумісних програвачах';

  @override
  String get castStop => 'Зупинити трансляцію';

  @override
  String get settingsHideCalendarSaints => 'Приховувати святих у календарі';

  @override
  String get markdownFormat => 'Markdown (.md)';

  @override
  String get htmlFormat => 'HTML (.html)';

  @override
  String get recordingNotAdvancing =>
      'Запис не отримує нових даних. Перевірте з’єднання та за потреби перезапустіть запис.';

  @override
  String get sonarTubeChannelCourses => 'Курси';

  @override
  String get sonarTubeChannelPodcasts => 'Подкасти';

  @override
  String get favoriteVideosLatest => 'Найновіші відео';

  @override
  String get favoriteVideosTitle => 'Найновіші відео з обраного';

  @override
  String get favoriteVideosPartial =>
      'Не вдалося завантажити деякі канали. Показано відео з інших каналів.';

  @override
  String get favoritesSortAlphabetically => 'Сортувати за абеткою';

  @override
  String get saveMediaContent => 'Зберегти вміст';

  @override
  String get saveMp4WithAudiodescription => 'MP4 з аудіоописом';

  @override
  String get audioDescriptionProjectSegment => 'Сегмент для повторного аналізу';

  @override
  String get audioDescriptionProjectReanalyze =>
      'Повторно проаналізувати сегмент';

  @override
  String get audioDescriptionProjectReanalyzeConfirm =>
      'Повторно проаналізувати вибраний сегмент? Нові тексти замінять відповідні описи зі збереженням записаних часових позначок. Додаткові описи буде додано лише у вільні проміжки. Файл з аудіоописом потрібно буде експортувати знову.';

  @override
  String get convertMediaDocumentAudiobookHint =>
      'Щоб перетворити документ на аудіокнигу, відкрийте Документи → Імпортувати з Файлів. Після імпорту виберіть Експортувати документ → Аудіокнига MP3 (.mp3).';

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
      'RaiPlay не повернув адресу для відтворення після кількох спроб. Вміст може бути тимчасово недоступним. Спробуйте пізніше.';

  @override
  String get concertsTicketOneLogin => 'Увійти до облікового запису TicketOne';

  @override
  String get concertsTicketOneRegister =>
      'Створити новий обліковий запис TicketOne';

  @override
  String get savePdfWithoutPassword => 'Зберегти PDF без пароля';

  @override
  String get pdfUnprotectedCopyDescription =>
      'Збережіть копію PDF без пароля зі збереженням оформлення та вмісту. Оригінальний PDF залишиться без змін.';

  @override
  String get onlineDictionaryTitle => 'Онлайн-словник';

  @override
  String get onlineDictionaryWord => 'Слово:';

  @override
  String get onlineDictionaryLanguage => 'Мова словника:';

  @override
  String get onlineDictionaryDefinitions => 'Визначення';

  @override
  String get onlineDictionarySynonyms => 'Синоніми';

  @override
  String get onlineDictionaryNotFound => 'Слово не знайдено.';

  @override
  String get onlineDictionaryLimited =>
      'Результат занадто довгий. Уточніть пошук.';

  @override
  String get onlineDictionaryTranslation => 'Мова перекладу словника:';

  @override
  String get onlineDictionaryNone => 'Немає';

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
  String get podcastRecorderTitle => 'Записати подкаст';

  @override
  String get podcastRecorderHint =>
      'Записується лише мікрофон. Необов’язкова фонова музика додається після завершення. Рівні гучності застосовуються до всього запису. Використовуйте навушники, щоб не записувати голос читача екрана з динаміків. Увімкніть фоновий запис, щоб перемикати застосунки або блокувати екран; інакше запис призупиниться. Стерео залежить від мікрофона та пристрою.';

  @override
  String get podcastRecorderMicVolume => 'Гучність мікрофона';

  @override
  String get podcastRecorderMusicVolume => 'Гучність фонової музики';

  @override
  String get podcastRecorderListenToMusic =>
      'Слухати фонову музику під час запису. Використовуйте навушники, щоб мікрофон не записував також і фонову музику.';

  @override
  String get podcastRecorderChooseMusic =>
      'Вибрати фонову музику (необов’язково)';

  @override
  String get podcastRecorderRemoveMusic => 'Прибрати фонову музику';

  @override
  String get podcastRecorderReady =>
      'Запис готовий. Налаштуйте гучність, прослухайте та збережіть.';

  @override
  String get podcastRecorderRecovered =>
      'Попередній запис відновлено. Його можна прослухати та зберегти.';

  @override
  String get podcastRecorderPermission =>
      'Щоб записувати, дозвольте доступ до мікрофона в налаштуваннях пристрою.';

  @override
  String get podcastRecorderLeave =>
      'Вийти? Запис буде зупинено й збережено до наступного відкриття.';

  @override
  String get podcastRecorderDiscard =>
      'Видалити цей запис? Копії, вже збережені в Документах, залишаться доступними.';

  @override
  String get podcastRecorderChooseIntro =>
      'Вибрати вступну заставку (необов’язково)';

  @override
  String get podcastRecorderChooseOutro =>
      'Вибрати кінцеву заставку (необов’язково)';

  @override
  String get podcastRecorderRemoveIntro => 'Видалити вступну заставку';

  @override
  String get podcastRecorderRemoveOutro => 'Видалити кінцеву заставку';

  @override
  String get dutch => 'Нідерландська';

  @override
  String get newsTranslateToInterface => 'Перекласти українською';

  @override
  String get newsTranslationCompleted => 'Переклад завершено';

  @override
  String get newsTranslating => 'Триває переклад';

  @override
  String get newsShowOriginal => 'Показати оригінальну статтю';

  @override
  String get newsTranslationFailed =>
      'Не вдалося перекласти. Спробуйте ще раз; оригінальна стаття залишається доступною.';

  @override
  String get newsTranslationPartial =>
      'Частковий переклад: сталася помилка. Показано лише вже перекладені частини. Можна повернутися до оригінальної статті.';

  @override
  String get translateDocument => 'Перекласти документ';

  @override
  String get translationTargetLanguage => 'Мова перекладу';

  @override
  String get startTranslation => 'Почати переклад';

  @override
  String get documentTranslatedSuffix => 'перекладено';

  @override
  String get documentTranslationPartial =>
      'Частковий переклад: переклад перервано через помилку. Новий документ містить уже перекладені частини. Оригінал не змінено.';

  @override
  String get documentTranslationTextOnly =>
      'Переклад буде збережено як новий текстовий документ (.txt), без оригінального оформлення.';

  @override
  String get translatorTitle => 'Перекладач';

  @override
  String get translationSourceLanguage => 'Мова оригіналу';

  @override
  String get translationDetectLanguage => 'Визначити автоматично';

  @override
  String get translationInputText => 'Текст для перекладу';

  @override
  String get translationChooseFile => 'Вибрати файл';

  @override
  String get translationResult => 'Результат перекладу';

  @override
  String get translationTranslatedText => 'Перекладений текст';

  @override
  String get translationOriginalText => 'Оригінальний текст';

  @override
  String get translationSave => 'Зберегти переклад';

  @override
  String get translationLibraryDocuments => 'Документи · Sonarpad';

  @override
  String get sonarTubeChooseTranscriptLanguage => 'Виберіть мову транскрипції';

  @override
  String get sonarTubeAutomaticCaptions => 'Автоматично створені субтитри';

  @override
  String get mediaCutterSaveScope => 'Що зберегти';

  @override
  String get mediaCutterSaveAll => 'Зберегти весь файл';

  @override
  String mediaCutterSaveOnlyPart(int part) {
    return 'Зберегти лише частину $part';
  }

  @override
  String get mediaCutterExportVideo => 'Експортувати аудіо як відео';

  @override
  String get mediaCutterAudioOnly => 'Лише аудіо';

  @override
  String get mediaCutterBlackVideo => 'Відео з чорним зображенням';

  @override
  String get mediaCutterImageVideo => 'Відео з вибраним зображенням';

  @override
  String get mediaCutterChooseImage => 'Вибрати зображення';

  @override
  String get mediaCutterGoToTime => 'Перейти до часу…';

  @override
  String get mediaCutterTimeHint => 'Секунди, mm:ss або hh:mm:ss';

  @override
  String get mediaCutterInvalidTime =>
      'Введіть дійсний час у межах тривалості файлу.';

  @override
  String get mediaCutterClearMarkers => 'Очистити маркери';

  @override
  String get mediaCutterMarkersCleared =>
      'Маркери очищено. Застосовані вирізання збережено.';

  @override
  String get mediaCutterInsertMedia => 'Вставити інший файл…';

  @override
  String get mediaCutterInsertBefore => 'Вставити перед…';

  @override
  String get mediaCutterAtEnd => 'У кінці';

  @override
  String get mediaCutterMediaInserted =>
      'Файл вставлено. Наявні вирізання та ефекти збережено.';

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
      'SonarPad не вдалося завершити збереження даних синхронізації на цьому пристрої. Спробуйте ще раз.';

  @override
  String get cloudSyncFailed =>
      'Sync failed. Local data is preserved. Check your connection and retry. If this device was revoked, disconnect it and connect again.';

  @override
  String get cloudSyncBadCode =>
      'Invalid or expired code. Generate a new code on the other device.';

  @override
  String get cloudSyncCollections => 'Обране та колекції';

  @override
  String get cloudSyncPreferences => 'Налаштування модулів';

  @override
  String get sonarTubeSearchVideos => 'Відео';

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
  String get clearFavorites => 'Очистити обране';

  @override
  String get confirmClearFavorites =>
      'Ви впевнені, що хочете видалити всі обрані елементи в цьому розділі?';

  @override
  String get clearPodcastSubscriptions => 'Видалити всі підписки';

  @override
  String get confirmClearPodcastSubscriptions =>
      'Ви впевнені, що хочете видалити всі підписки на подкасти? Завантажені файли не буде видалено.';

  @override
  String get podcastRecorderChannels => 'Канали запису';

  @override
  String get podcastRecorderMono => 'Моно';

  @override
  String get podcastRecorderStereo => 'Стерео';

  @override
  String get podcastRecorderBackground => 'Продовжувати запис у фоні';

  @override
  String get alphabeticalSortCompleted => 'Сортування за абеткою завершено.';

  @override
  String get weatherDailySituation => 'Прогноз на день';

  @override
  String get podcastBookmarks => 'Закладки подкастів';

  @override
  String get podcastNoBookmarks => 'Немає закладок подкастів.';

  @override
  String audioDescriptionRepairText(
    String time,
    String actual,
    String available,
  ) {
    return 'Опис о $time триває $actual с; доступний час — $available с. Бажаєте скоротити текст?';
  }

  @override
  String get mediaCutterAudioCutMode => 'Режим обрізання аудіо';

  @override
  String get mediaCutterAudioCutAuto =>
      'Автоматично: без перекодування, якщо можливо';

  @override
  String get mediaCutterAudioCutPrecise => 'Точне обрізання з перекодуванням';

  @override
  String recordingScheduleMissed(String title) {
    return 'Запланований запис «$title» не завершено: Sonarpad знову відкрито після закінчення програми.';
  }

  @override
  String get manageAllBookmarks => 'Керувати всіма закладками';

  @override
  String get noSavedBookmarks => 'Немає збережених закладок.';

  @override
  String get deleteAllBookmarks => 'Видалити всі закладки';

  @override
  String get deleteAllBookmarksConfirmation =>
      'Видалити всі закладки? Документи та мультимедійні файли не буде видалено.';

  @override
  String get splitDocument => 'Розділити документ';

  @override
  String get splitMethod => 'Спосіб поділу';

  @override
  String get splitByParts => 'Розділити на частини';

  @override
  String get splitByCharacters => 'Розділити за кількістю символів';

  @override
  String get splitPartCount => 'Кількість частин';

  @override
  String get splitCharacterCount => 'Символів на частину';

  @override
  String get splitCustom => 'Власне значення';

  @override
  String splitRange(int max) {
    return 'Введіть число від 1 до $max.';
  }

  @override
  String splitSaved(int count) {
    return 'Частин збережено в Документах: $count.';
  }

  @override
  String get splitMediaFile => 'Розділити медіафайл';

  @override
  String get la7ProtectedContentTitle => 'Захищений вміст';

  @override
  String get la7RetryInSafari => 'Повторити спробу в Safari';

  @override
  String get la7OpenProtectedEpisodePrompt =>
      'Відтворити епізод у вбудованому браузері Sonarpad? Якщо LA7 покаже банер щодо файлів cookie, Sonarpad вибере продовження без прийняття.';
}
