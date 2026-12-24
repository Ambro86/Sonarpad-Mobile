// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get libraReadingTest => 'Probar la lectura con Libra TTS';

  @override
  String get libraReadingTestInfo =>
      'Nina leerá dos veces el mismo boletín breve en italiano. Puedes detener la prueba en cualquier momento. Los tiempos se guardarán en el diagnóstico.';

  @override
  String get libraExportEngine =>
      'Libra TTS. Voz de calidad generada por completo en el dispositivo. La generación puede tardar.';

  @override
  String get libraTtsName => 'Libra TTS';

  @override
  String get libraCpuChoose => '¿Cuántos hilos quieres usar para la lectura?';

  @override
  String libraCpuResult(int threads, String seconds) {
    return '$threads hilos, tiempo medio de $seconds segundos';
  }

  @override
  String libraCpuApplied(int threads) {
    return 'Libra TTS usará $threads hilos a partir de ahora.';
  }

  @override
  String get libraCpuTest =>
      'Probar la velocidad de Libra TTS con distintos números de hilos';

  @override
  String get libraCpuTestDone =>
      'Prueba finalizada. Los tiempos están en el registro que puedes compartir con «Enviar informe».';

  @override
  String get libraRemoveModel =>
      'Eliminar el modelo de Libra TTS del dispositivo';

  @override
  String get libraRemoveConfirmation =>
      '¿Quieres eliminar el modelo de Libra TTS? Puedes volver a descargarlo cuando uses una voz de Libra.';

  @override
  String get libraModelRemoved =>
      'Se ha eliminado el modelo de Libra TTS del dispositivo.';

  @override
  String get libraModelBusy =>
      'El modelo de Libra TTS está en uso. Inténtalo de nuevo cuando termine la operación.';

  @override
  String get libraDownloadPrompt =>
      '¿Descargar las voces de Libra TTS para leer sin conexión? La descarga ocupa 778 MB. Se necesitan 3 GB libres para la instalación.';

  @override
  String get cinemaTrailerRegion =>
      'Este tráiler no está disponible en tu país.';

  @override
  String get cinemaNoPlayableFormat =>
      'YouTube no ofrece un formato reproducible para este tráiler.';

  @override
  String get convertMediaVideoQuality => 'Calidad de vídeo';

  @override
  String get convertMediaOriginalQuality => 'Calidad original';

  @override
  String sonarTubeScheduledVideoUnavailable(String schedule) {
    return '$schedule. El vídeo no está disponible en este momento.';
  }

  @override
  String get filterByLetter => 'Filtrar por letra';

  @override
  String get sonarpadAudiodescriptionsSearchLabel =>
      'Buscar audiodescripciones de Sonarpad';

  @override
  String get goToPreviousFile => 'Ir al archivo anterior';

  @override
  String get goToNextFile => 'Ir al archivo siguiente';

  @override
  String get playEntireFolder => 'Reproducir toda la carpeta';

  @override
  String get resumeFolderPlayback => 'Continuar la reproducción de la carpeta';

  @override
  String get documentsSortByDateAdded => 'Ordenar por fecha de incorporación';

  @override
  String get documentsSortedByDateAdded =>
      'Documentos ordenados por fecha de incorporación, del más reciente al más antiguo.';

  @override
  String get hideVideoControls => 'Ocultar controles de vídeo';

  @override
  String get showVideoControls => 'Mostrar controles de vídeo';

  @override
  String get audioDescriptionDialogueOverlap =>
      'Permitir audiodescripciones durante los diálogos y los comentarios';

  @override
  String get placesPhoneQuery => 'Introduce el número de teléfono';

  @override
  String get placesPhoneInvalid =>
      'Introduce un número de teléfono válido con su prefijo.';

  @override
  String get routeDeparture => 'Salida';

  @override
  String get routeLeaveNow => 'Salir ahora';

  @override
  String get routeLeaveAt => 'Salir a las';

  @override
  String get routeDepartureTimeZone => 'Zona horaria de salida';

  @override
  String get placesPeopleSearch => 'Buscar personas';

  @override
  String get placesPhoneSearch => 'Buscar un número de teléfono';

  @override
  String get cloudSyncConfirmDeletions => 'Confirmar eliminaciones';

  @override
  String get cloudSyncDeleteOutgoing =>
      '¿Eliminar estos elementos de la nube y de otros dispositivos? Elige No si no solicitaste estas eliminaciones.';

  @override
  String get cloudSyncDeleteIncoming =>
      '¿Eliminar estos elementos de este dispositivo según la nube? Elige No si no solicitaste estas eliminaciones.';

  @override
  String get cloudSyncDeletionPending =>
      'Eliminación inesperada bloqueada. Solo se propagan eliminaciones solicitadas explícitamente.';

  @override
  String get cloudSyncFavoriteArticles => 'Artículos favoritos';

  @override
  String get routeTransit => 'Transporte público';

  @override
  String get placesCategory => 'Categoría';

  @override
  String get placesAddress => 'Dirección';

  @override
  String get placesPhone => 'Teléfono';

  @override
  String get placesWebsite => 'Sitio web';

  @override
  String get placesRating => 'Valoración: %stars% de 5 estrellas';

  @override
  String get placesReviews => ' (%count% reseñas)';

  @override
  String get placesUnavailable => 'no disponible';

  @override
  String get placesStatus => 'Estado de apertura';

  @override
  String get placesHours => 'Horario de apertura';

  @override
  String get placesHoursMissing => 'Horario no disponible';

  @override
  String get placesToday => 'Hoy';

  @override
  String get placesTomorrow => 'Mañana';

  @override
  String get placesRange => 'de %start% a %end%';

  @override
  String get placesNextDay => ' del día siguiente';

  @override
  String get placesQuery => 'Introduce un lugar o negocio';

  @override
  String get placesLocation => 'Ciudad / Dirección (opcional)';

  @override
  String get appTitle => 'Sonarpad';

  @override
  String get appLanguage => 'Idioma de la aplicación';

  @override
  String get settingsTheme => 'Tema de la aplicación';

  @override
  String get settingsThemeSystem => 'Sistema';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsWeatherTemperatureUnit =>
      'Unidad de temperatura del tiempo';

  @override
  String get weatherTemperatureCelsius => 'Celsius (°C)';

  @override
  String get weatherTemperatureFahrenheit => 'Fahrenheit (°F)';

  @override
  String get homeSemanticsLabel => 'Sonarpad, pantalla principal';

  @override
  String get settings => 'Ajustes';

  @override
  String get settingsHint => 'Abrir ajustes';

  @override
  String get info => 'Acerca de';

  @override
  String get infoHint => 'Abrir información de la aplicación';

  @override
  String get categoryReading => 'Lectura y documentos';

  @override
  String get categoryMedia => 'Medios y entretenimiento';

  @override
  String get sonarTubeTitle => 'SonarTube';

  @override
  String get sonarTubeSearchLabel => 'Buscar vídeos, canales o listas';

  @override
  String get sonarTubeSearchType => 'Tipo de búsqueda';

  @override
  String get sonarTubeSearchAll => 'Todo';

  @override
  String get sonarTubeSearchPlaylists => 'Listas de reproducción';

  @override
  String get sonarTubeSearchChannels => 'Canales';

  @override
  String get calendarReminderHasTime => 'Establecer una hora';

  @override
  String get sonarTubeSearchPrompt =>
      'Introduce una búsqueda para encontrar vídeos, canales y listas.';

  @override
  String get sonarTubeNoResults => 'No se encontraron vídeos.';

  @override
  String get sonarTubeLoadMore => 'Cargar más resultados';

  @override
  String get sonarTubeVideo => 'Vídeo';

  @override
  String get sonarTubeChannel => 'Canal';

  @override
  String get sonarTubePlaylist => 'Lista de reproducción';

  @override
  String get sonarTubeLive => 'En directo';

  @override
  String get sonarTubeResolving => 'Preparando el vídeo…';

  @override
  String get sonarTubeFavorites => 'Favoritos';

  @override
  String get sonarTubeSortVideos => 'Ordenar vídeos';

  @override
  String get sonarTubeSortNewest => 'Más recientes';

  @override
  String get sonarTubeSortOldest => 'Más antiguos';

  @override
  String get sonarTubeSortPopular => 'Populares';

  @override
  String get sonarTubeVideoFavorites => 'Vídeos favoritos';

  @override
  String get sonarTubeChannelFavorites => 'Canales favoritos';

  @override
  String get sonarTubeNoVideoFavorites =>
      'No hay vídeos ni listas de reproducción favoritos.';

  @override
  String get sonarTubeNoChannelFavorites => 'No hay canales favoritos.';

  @override
  String get sonarTubeAddChannelFavorite => 'Añadir canal a favoritos';

  @override
  String get sonarTubeRemoveChannelFavorite => 'Eliminar canal de favoritos';

  @override
  String get sonarTubeRecentVideos => 'Videos recientes';

  @override
  String get sonarTubeDeleteRecentVideo => 'Eliminar video';

  @override
  String get sonarTubeNoRecentVideos => 'No hay videos recientes.';

  @override
  String get sonarTubeConfirmClearHistory =>
      '¿Quieres borrar todo el historial de videos recientes?';

  @override
  String get sonarTubeNoFavorites =>
      'No hay vídeos, canales ni listas de reproducción favoritos.';

  @override
  String get sonarTubeAddFavorite => 'Añadir a favoritos';

  @override
  String get sonarTubeShareVideo => 'Compartir video';

  @override
  String get sonarTubePreviousTrack => 'Ir al video anterior';

  @override
  String get sonarTubeNextTrack => 'Ir al video siguiente';

  @override
  String get sonarTubeShareChannel => 'Compartir canal';

  @override
  String get sonarTubeSharePlaylist => 'Compartir lista de reproducción';

  @override
  String get sonarTubeRemoveFavorite => 'Eliminar de favoritos';

  @override
  String sonarTubeFavoriteAdded(String name) {
    return '$name se añadió a favoritos.';
  }

  @override
  String sonarTubeFavoriteRemoved(String name) {
    return '$name se eliminó de favoritos.';
  }

  @override
  String get categoryUtilities => 'Búsquedas y utilidades';

  @override
  String get voiceDictionaryTitle => 'Diccionario y voz';

  @override
  String get voiceDictionaryAdd => 'Agregar entradas al diccionario';

  @override
  String get voiceDictionaryOriginalWord => 'Palabra original';

  @override
  String get voiceDictionaryReplacementWord => 'Palabra de reemplazo';

  @override
  String get voiceDictionaryMatchCase => 'Distinguir mayúsculas y minúsculas';

  @override
  String get voiceDictionaryIgnoreCase => 'Ignorar mayúsculas y minúsculas';

  @override
  String get voiceDictionaryEntries => 'Entradas del diccionario';

  @override
  String get voiceDictionaryEmpty => 'No hay entradas en el diccionario.';

  @override
  String get voiceDictionaryRemove => 'Eliminar entrada seleccionada';

  @override
  String get voiceDictionaryOriginalRequired =>
      'Introduce la palabra original.';

  @override
  String get convertMediaTitle => 'Convertir medios';

  @override
  String get convertMediaInput => 'Archivo para convertir';

  @override
  String get convertMediaOutput => 'Carpeta de guardado';

  @override
  String get convertMediaImage => 'Imagen';

  @override
  String get convertMediaBrowse => 'Examinar...';

  @override
  String get convertMediaFormat => 'Formato';

  @override
  String get convertMediaBitrate => 'Bitrate (kbps)';

  @override
  String get convertMediaOggQuality => 'Calidad (q)';

  @override
  String get convertMediaFlacCompression => 'Nivel de compresión';

  @override
  String get convertMediaWavBitDepth => 'Profundidad de bits WAV';

  @override
  String get convertMediaReady => 'Listo.';

  @override
  String get convertMediaRunning => 'Convirtiendo...';

  @override
  String get convertMediaDone => 'Conversión completada.';

  @override
  String get convertMediaButton => 'Convertir';

  @override
  String get convertMediaNoInput => 'Selecciona un archivo para convertir.';

  @override
  String get convertMediaNoOutput => 'Selecciona una carpeta de guardado.';

  @override
  String get convertMediaOutputNotWritable =>
      'La carpeta elegida no es accesible directamente. El archivo se guardará en la carpeta interna de Sonarpad; cuando termine la conversión, podrás compartirlo o guardarlo en la app Archivos.';

  @override
  String get convertMediaNoImage => 'Selecciona una imagen para el vídeo.';

  @override
  String get convertMediaSamePath =>
      'El archivo convertido debe ser diferente del archivo de origen.';

  @override
  String get convertMediaInvalidBitrate =>
      'Introduce un bitrate válido entre 64 y 320 kbps.';

  @override
  String convertMediaFailed(Object error) {
    return 'La conversión falló: $error';
  }

  @override
  String get donations => 'Donaciones';

  @override
  String get donationsHint => 'Apoya el desarrollo de Sonarpad';

  @override
  String get loading => 'Cargando';

  @override
  String get ttsVoiceLanguage => 'Idioma de la voz TTS';

  @override
  String get ttsVoice => 'Voz TTS';

  @override
  String get saveSettings => 'Guardar ajustes';

  @override
  String get settingsSaved => 'Ajustes guardados.';

  @override
  String get settingsSavedTitle => 'Ajustes guardados';

  @override
  String get sonarpadCodeValidTitle => 'Código válido';

  @override
  String get sonarpadCodeValidMessage =>
      'El código Sonarpad es correcto. Ajustes guardados.';

  @override
  String get sonarpadCodeInvalidTitle => 'Código no válido';

  @override
  String get sonarpadCodeInvalidMessage =>
      'El código Sonarpad no es válido. Comprueba que lo hayas copiado sin espacios adicionales.';

  @override
  String get streamingEditionChanges =>
      'Se ha ampliado la compatibilidad con la reproducción de audio y vídeo en streaming.';

  @override
  String get audioCatalogChanges =>
      'Escucha en línea audiolibros de LibriVox y audios de Internet Archive. Identifica canciones en la radio con Shazam.';

  @override
  String get saveCatalogLink => 'Guardar enlace en Documentos';

  @override
  String get catalogLinkSaved => 'Enlace guardado en Documentos.';

  @override
  String get podcastEditionChanges =>
      'Crea audiodescripciones con IA para tus vídeos, identifica personajes con TMDB y graba podcasts con el micrófono. Busca podcasts en Apple Podcasts y Spreaker y escucha los episodios en línea sin guardarlos en el dispositivo.';

  @override
  String get localMediaEditionDescription =>
      'Con Sonarpad puedes leer y editar documentos, escuchar textos y consultar las noticias. Puedes reproducir, convertir, recortar y unir tus archivos de audio y vídeo y reanudar la reproducción desde los marcadores.';

  @override
  String get readingEditionDescription =>
      'Esta versión de Sonarpad permite leer y editar documentos, escuchar textos mediante síntesis de voz y consultar noticias. Se excluyen la sección Multimedia y los catálogos de audio de LibriVox e Internet Archive.';

  @override
  String get infoDescription =>
      'Sonarpad es una aplicación sencilla con muchas funciones. Diseñada para ser accesible con VoiceOver para personas ciegas o con discapacidad visual, permite escuchar noticias, buscar podcasts y suscribirse a ellos, importar artículos de Wikipedia, añadir documentos a la biblioteca, guardarlos y editarlos. Sonarpad se actualiza constantemente y cada función está pensada para facilitar la vida diaria.';

  @override
  String get infoAuthor => 'Autor: Ambrogio Riili';

  @override
  String get donationsIntro =>
      'Sonarpad se creó inicialmente para responder a necesidades personales, pero con el tiempo se ha convertido en una aplicación más completa. Su desarrollo requiere un trabajo constante: mejorar funciones, corregir errores, explorar nuevas ideas y probar cuidadosamente cada función.\n\nSi Sonarpad te resulta útil y quieres apoyar su desarrollo, puedes hacer una donación.';

  @override
  String get donationsPaypalDesc =>
      'Puedes donar a través de PayPal usando este enlace:\nhttps://www.paypal.me/ambrogio86\nPor favor, si es posible, añade \"Sonarpad\" como nota de pago.';

  @override
  String get donationsBankDesc =>
      'También puedes hacer una donación por transferencia bancaria a la cuenta a nombre de Ambrogio Riili.\nIBAN: IT77W0306901020100000064149\nPor favor, si es posible, usa un motivo de pago claro, por ejemplo, \"Sonarpad\".';

  @override
  String get donationsThanks =>
      'Toda persona que apoye el proyecto será mencionada en la aplicación y en el repositorio de GitHub, salvo que prefiera permanecer en el anonimato o usar un seudónimo.\n\nGracias a Jiri Holzinger y Paola Vagata por su contribución.\nPor la traducción al checo, gracias a Radek Žalud y Jiri Holzinger.\nPor la traducción al español, gracias a Arturo Fernandez Rivas.\n\nUn enorme agradecimiento a Leonardo Graziano, Paolo Marcelli, Tiziano Ferraro y a todo el grupo Tecnologia accessibile por todo su apoyo para mejorar cada día este maravilloso proyecto.';

  @override
  String get news => 'Noticias';

  @override
  String get newsHint => 'Abrir noticias del RSS de Google News';

  @override
  String get podcasts => 'Podcasts';

  @override
  String get podcastsHint =>
      'Suscríbete a podcasts, reproduce o descarga episodios';

  @override
  String get importFromWikipedia => 'Wikipedia';

  @override
  String get wikipediaHint =>
      'Busca un artículo de Wikipedia e importa el texto';

  @override
  String get newsCategoryTop => 'Titulares';

  @override
  String get settingsHomeGrouping =>
      'Habilitar la agrupación de iconos de inicio en categorías';

  @override
  String get settingsHomeGroupingHint =>
      'Si está deshabilitado, los iconos principales se mostrarán como una lista única sin subcarpetas';

  @override
  String get newsCategoryMyCity => 'Mi ciudad';

  @override
  String get newsLocalCityLabel => 'Introduce tu ciudad';

  @override
  String get newsLocalCityHint =>
      'Corrige la ciudad usada para las noticias locales';

  @override
  String get update => 'Actualizar';

  @override
  String get moveUp => 'Mover hacia arriba';

  @override
  String get moveDown => 'Mover hacia abajo';

  @override
  String get hide => 'Eliminar';

  @override
  String get moveToPosition => 'Mover a la posición';

  @override
  String positionLabel(int position, String targetName) {
    return 'Posición $position: antes de $targetName';
  }

  @override
  String get positionLabelLast => 'Última posición';

  @override
  String get restoreHiddenSources => 'Restaurar fuentes eliminadas';

  @override
  String get addCustomNewsSource => 'Añadir fuente RSS personalizada';

  @override
  String get newsSourceName => 'Nombre de la fuente o del sitio';

  @override
  String get newsSourceUrlOrSearch =>
      'URL del sitio, feed RSS o palabra de búsqueda';

  @override
  String get deleteNewsSource => 'Quitar';

  @override
  String get importRssSourcesFromOpml => 'Importar fuentes RSS desde OPML';

  @override
  String get exportRssSourcesToOpml => 'Exportar fuentes RSS a OPML';

  @override
  String rssImportComplete(int count) {
    return 'Fuentes RSS importadas: $count';
  }

  @override
  String rssImportError(Object error) {
    return 'Error al importar RSS: $error';
  }

  @override
  String get rssExportComplete => 'Fuentes RSS exportadas';

  @override
  String rssExportError(Object error) {
    return 'Error al exportar RSS: $error';
  }

  @override
  String get articleTextSemantics => 'Texto del artículo';

  @override
  String get newsLanguage => 'Idioma de las noticias';

  @override
  String get loadingNews => 'Cargando noticias';

  @override
  String error(Object error) {
    return 'Error: $error';
  }

  @override
  String get noNewsFound => 'No se encontraron noticias';

  @override
  String get loadingArticle => 'Cargando artículo';

  @override
  String get noFullArticleFound =>
      'Artículo completo no disponible. Mostrando el resumen del feed.';

  @override
  String get italian => 'Italiano';

  @override
  String get english => 'Inglés';

  @override
  String get french => 'Francés';

  @override
  String get spanish => 'Español';

  @override
  String get german => 'Alemán';

  @override
  String get newsSource => 'Fuente de noticias';

  @override
  String get article => 'Artículo';

  @override
  String get articlePreview => 'Vista previa del artículo';

  @override
  String get readFullArticle => 'Leer artículo completo';

  @override
  String get extractingReaderArticleText =>
      'Extrayendo texto en modo lectura...';

  @override
  String get extractingVisibleArticleText =>
      'Extrayendo texto visible de la página...';

  @override
  String source(String source) {
    return 'Fuente: $source';
  }

  @override
  String get readyStatus => 'Listo.';

  @override
  String get preparingEdgeTts => 'Preparando lectura Edge TTS en bloques...';

  @override
  String get noTextToRead => 'No hay texto para leer.';

  @override
  String chunkCreated(int index, int total) {
    return 'Bloque $index de $total creado. Lectura en curso...';
  }

  @override
  String playingChunk(int index, int total, int size) {
    return 'Reproduciendo bloque $index de $total ($size bytes)...';
  }

  @override
  String readingFinished(int readyChunks, int totalChunks, String libraryPath) {
    return 'Lectura finalizada. Bloques creados: $readyChunks/$totalChunks. Biblioteca: $libraryPath';
  }

  @override
  String get libraryNotSpecified => 'no especificada';

  @override
  String get readingStopped => 'Lectura detenida.';

  @override
  String edgeTtsError(Object error) {
    return 'Error de Edge TTS: $error';
  }

  @override
  String audioChunksReady(int readyChunks, int totalChunks) {
    return 'Bloques de audio listos: $readyChunks / $totalChunks';
  }

  @override
  String get readingInProgress => 'Lectura en curso...';

  @override
  String get readWithEdgeTts => 'Iniciar lectura';

  @override
  String get stopReading => 'Detener lectura';

  @override
  String get startReading => 'Iniciar lectura';

  @override
  String get resumeReading => 'Reanudar lectura';

  @override
  String get pauseReading => 'Pausar lectura';

  @override
  String get openOriginalArticle => 'Abrir artículo original';

  @override
  String get searchPodcasts => 'Buscar podcasts';

  @override
  String get podcastName => 'Nombre del podcast';

  @override
  String get podcastSearchHint =>
      'Ejemplo: tecnología, historia, el nombre del podcast...';

  @override
  String get searchCountry => 'País de búsqueda';

  @override
  String get browsePodcastCountries => 'Explorar por país';

  @override
  String get podcastCountries => 'Países de podcasts';

  @override
  String get podcastCategory => 'Categoría de podcast';

  @override
  String get browsePodcastCategories => 'Explorar categorías';

  @override
  String get selectedPodcastCategory => 'Categoría seleccionada';

  @override
  String get selectedRecently => 'selección reciente';

  @override
  String get podcastCategories => 'Categorías de podcasts';

  @override
  String get countryItaly => 'Italia';

  @override
  String get countryUnitedStatesEnglish => 'Estados Unidos / Inglés';

  @override
  String get countryUnitedKingdom => 'Reino Unido';

  @override
  String get countrySpain => 'España';

  @override
  String get countryFrance => 'Francia';

  @override
  String get searchInProgress => 'Búsqueda en curso...';

  @override
  String get newsReadArticles => 'Artículos leídos';

  @override
  String get weatherRecentCities => 'Ciudades recientes';

  @override
  String podcastResultsFound(int count) {
    return '$count podcasts encontrados';
  }

  @override
  String podcastSearchError(Object error) {
    return 'Error en la búsqueda de podcasts: $error';
  }

  @override
  String subscribedTo(String title) {
    return 'Suscrito a $title';
  }

  @override
  String subscriptionError(Object error) {
    return 'Error de suscripción: $error';
  }

  @override
  String podcastSubscriptionError(Object error) {
    return 'Error de suscripción de podcast: $error';
  }

  @override
  String get searchResults => 'Resultados de la búsqueda';

  @override
  String get podcastInfo => 'Información del podcast';

  @override
  String get podcastQuickSubscribe => 'Suscripción rápida';

  @override
  String get subscribe => 'Suscribirse';

  @override
  String get openPodcast => 'Abrir podcast';

  @override
  String get viewEpisodes => 'Ver episodios';

  @override
  String get podcastAuthor => 'Autor';

  @override
  String get noPodcastDescription => 'No hay descripción disponible.';

  @override
  String get noPodcastResults => 'No se encontraron podcasts.';

  @override
  String get loadingPodcastInfo => 'Cargando información del podcast';

  @override
  String get podcastArtwork => 'Portada del podcast';

  @override
  String get addFeedUrlManually => 'Añadir URL del feed RSS manualmente';

  @override
  String get podcastFeedUrl => 'URL del feed RSS del podcast';

  @override
  String get subscribeFromUrl => 'Suscribirse desde URL';

  @override
  String get subscribedPodcasts => 'Podcasts suscritos';

  @override
  String get noSubscribedPodcasts =>
      'No tienes podcasts suscritos. Busca un podcast y toca un resultado para suscribirte.';

  @override
  String get localAudioFiles => 'Archivos de audio locales';

  @override
  String get noLocalAudioFiles =>
      'No se encontraron archivos de audio locales.';

  @override
  String get importAudioFromITunes => 'Importar archivos de audio locales';

  @override
  String localAudioFilesFound(int count) {
    return 'Archivos de audio locales encontrados: $count';
  }

  @override
  String get importPodcastsFromFile => 'Importar podcasts desde archivo';

  @override
  String get exportPodcastsToFile => 'Exportar podcasts a archivo OPML';

  @override
  String podcastImportComplete(int count) {
    return 'Podcasts importados: $count';
  }

  @override
  String podcastImportError(Object error) {
    return 'Error al importar podcasts: $error';
  }

  @override
  String get podcastInvalidOpmlFile =>
      'Archivo no válido. Selecciona un archivo OPML o XML.';

  @override
  String get podcastExportComplete => 'Podcasts exportados';

  @override
  String podcastExportError(Object error) {
    return 'Error al exportar podcasts: $error';
  }

  @override
  String get loadingEpisodes => 'Cargando episodios';

  @override
  String get noAudioEpisodesFound =>
      'No se encontraron episodios de audio en el feed.';

  @override
  String get episodes => 'Episodios';

  @override
  String get episodeActions => 'Acciones del episodio';

  @override
  String downloaded(String path) {
    return 'Descargado: $path';
  }

  @override
  String episodeError(Object error) {
    return 'Error del episodio: $error';
  }

  @override
  String get play => 'Reproducir';

  @override
  String get pause => 'Pausar';

  @override
  String get rewind15s => 'Retroceder 15s';

  @override
  String get forward15s => 'Avanzar 15s';

  @override
  String get stop => 'Detener';

  @override
  String get back => 'Atrás';

  @override
  String get goToHome => 'Ir a Inicio';

  @override
  String get episodePlayer => 'Reproductor de episodios';

  @override
  String nowPlayingTitle(String title) {
    return 'Reproduciendo: $title';
  }

  @override
  String get loadingEpisodeAudio => 'Cargando audio del episodio';

  @override
  String get playbackPosition => 'Posición';

  @override
  String playbackPositionValue(String position, String duration) {
    return '$position de $duration';
  }

  @override
  String get adjustVolume => 'Ajustar volumen';

  @override
  String volumeValue(int percentage) {
    return 'Volumen: $percentage%';
  }

  @override
  String get download => 'Descargar';

  @override
  String get searchWikipedia => 'Buscar en Wikipedia';

  @override
  String get wikipediaLanguage => 'Idioma de Wikipedia';

  @override
  String get search => 'Buscar';

  @override
  String get wikipediaSearch => 'Búsqueda en Wikipedia';

  @override
  String get wikipediaImporting => 'Importación de Wikipedia';

  @override
  String get noWikipediaResults => 'No se encontraron resultados en Wikipedia';

  @override
  String get wikipediaImportMode => 'Modo de importación';

  @override
  String get wikipediaImportWholeArticle => 'Artículo completo';

  @override
  String get documents => 'Documentos';

  @override
  String get documentsHint => 'Abrir biblioteca de documentos';

  @override
  String get documentLibrary => 'Biblioteca de documentos';

  @override
  String get addToLibrary => 'Añadir a la biblioteca';

  @override
  String get documentImportSelectionMode =>
      '¿Quieres seleccionar un documento o varios documentos?';

  @override
  String get documentImportSingle => 'Un documento';

  @override
  String get documentImportMultiple => 'Varios documentos';

  @override
  String get noDocuments => 'No hay documentos. Añade un archivo.';

  @override
  String get noDocumentsInLibrary => 'No hay documentos en la biblioteca.';

  @override
  String get documentAdded => 'Documento añadido';

  @override
  String get documentsAdded => 'Documentos añadidos';

  @override
  String get importDocumentsFromITunes =>
      'Importar documentos desde iTunes / Apple Devices';

  @override
  String sharedDocumentsImportComplete(int count) {
    return 'Documentos importados desde iTunes / Apple Devices: $count';
  }

  @override
  String libraryLoadError(Object error) {
    return 'Error al cargar la biblioteca: $error';
  }

  @override
  String fileOpenError(Object error) {
    return 'Error al abrir el archivo: $error';
  }

  @override
  String get filePathUnavailable => 'Ruta del archivo no disponible.';

  @override
  String fileInaccessible(String name) {
    return 'Archivo inaccesible: $name';
  }

  @override
  String documentAddError(Object error) {
    return 'Error al añadir el documento: $error';
  }

  @override
  String documentRemoveError(Object error) {
    return 'Error al eliminar: $error';
  }

  @override
  String get noExportableTextFound => 'No se encontró texto exportable.';

  @override
  String get modifiedDocumentNoExportableText =>
      'El documento modificado no contiene texto exportable.';

  @override
  String get documentRemoved => 'Documento eliminado';

  @override
  String get folderRemoved => 'Carpeta eliminada';

  @override
  String get removeFolder => 'Eliminar carpeta';

  @override
  String get removeDocument => 'Eliminar documento';

  @override
  String get writeNewDocument => 'Escribir nuevo documento';

  @override
  String get addDocumentToLibraryHint =>
      'Añadir documento a la biblioteca. Explora los archivos del dispositivo y añádelos.';

  @override
  String get documentTypeLabel => 'Documento';

  @override
  String get documentPosition => 'Posición del documento';

  @override
  String get documentRemainingLessThanOneMinute => 'menos de 1 minuto restante';

  @override
  String documentRemainingMinutes(int minutes) {
    return 'aproximadamente $minutes minutos restantes';
  }

  @override
  String documentRemainingHours(int hours) {
    return 'aproximadamente $hours horas restantes';
  }

  @override
  String documentRemainingHoursMinutes(int hours, int minutes) {
    return 'aproximadamente $hours horas y $minutes minutos restantes';
  }

  @override
  String get folderTypeLabel => 'Carpeta';

  @override
  String documentAddedOn(String date) {
    return 'añadido el $date';
  }

  @override
  String documentTypeDescription(String extension) {
    return 'tipo $extension';
  }

  @override
  String get openFolderHint => 'Toca dos veces para abrir la carpeta';

  @override
  String get openDocumentHint =>
      'Toca dos veces para abrir y leer el documento';

  @override
  String removeItem(String name) {
    return 'Eliminar $name';
  }

  @override
  String get removePodcast => 'Eliminar podcast';

  @override
  String get podcastRemoved => 'Podcast eliminado';

  @override
  String get documentPickerError => 'Error al abrir el archivo';

  @override
  String get readDocument => 'Leer documento';

  @override
  String get documentReaderTitle => 'Lector de documentos';

  @override
  String get documentReaderEditHint =>
      'Toca un párrafo para editarlo. Desliza hacia arriba o hacia abajo para añadir un marcador.';

  @override
  String get goToDocumentStart => 'Ir al inicio del documento';

  @override
  String get goToDocumentEnd => 'Ir al final del documento';

  @override
  String get documentParagraphSelectionStartAction =>
      'Iniciar selección de párrafos';

  @override
  String get documentParagraphSelectionTapHint =>
      'El modo de selección está activo. Toca dos veces para seleccionar o deseleccionar este párrafo.';

  @override
  String get documentParagraphSelectionStarted =>
      'El modo de selección está activo. Párrafo seleccionado. Toca dos veces otros párrafos para seleccionarlos.';

  @override
  String documentParagraphSelectedAnnouncement(int count) {
    return 'Párrafo seleccionado. Total seleccionado: $count.';
  }

  @override
  String documentParagraphDeselectedAnnouncement(int count) {
    return 'Párrafo deseleccionado. Total seleccionado: $count.';
  }

  @override
  String documentParagraphSelectionCount(int count) {
    return 'Seleccionados: $count';
  }

  @override
  String get documentDeleteSelectedParagraphs =>
      'Eliminar párrafos seleccionados';

  @override
  String documentDeleteSelectedParagraphsConfirmation(int count) {
    return '¿Eliminar los párrafos seleccionados? Total: $count.';
  }

  @override
  String documentSelectedParagraphsDeleted(int count) {
    return 'Párrafos eliminados: $count.';
  }

  @override
  String get documentExitParagraphSelection =>
      'Salir de la selección de párrafos';

  @override
  String get documentParagraphSelectionExited =>
      'Modo de selección desactivado.';

  @override
  String get documentBookmarkHintSet =>
      'Desliza hacia arriba o hacia abajo para establecer un marcador.';

  @override
  String get documentEditParagraphActionHint =>
      'Toca dos veces para editar este párrafo. ';

  @override
  String get documentBookmarkHintReplace =>
      'Desliza hacia arriba o hacia abajo para eliminar el marcador existente o reemplazarlo por este párrafo.';

  @override
  String get documentSetBookmarkAction => 'Añadir nuevo marcador';

  @override
  String get documentRemoveBookmarkAction => 'Eliminar marcador';

  @override
  String get documentReplaceBookmarkAction =>
      'Eliminar y añadir un nuevo marcador';

  @override
  String get searchInDocument => 'Buscar en el documento';

  @override
  String get documentIndex => 'Índice';

  @override
  String get documentSearchFieldLabel => 'Texto de búsqueda';

  @override
  String get documentSearchFieldHint => 'Palabra o frase para buscar';

  @override
  String get documentSearchEmptyQuery =>
      'Introduce el texto que quieres buscar.';

  @override
  String get documentSearchResultsTitle =>
      'Resultados de búsqueda del documento';

  @override
  String noDocumentSearchResults(String query) {
    return 'No se encontraron resultados para $query.';
  }

  @override
  String documentSearchResultParagraph(int number) {
    return 'Párrafo $number';
  }

  @override
  String get edit => 'Editar';

  @override
  String get save => 'Guardar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get settingsReadingEngine => 'Motor de lectura';

  @override
  String get settingsEdgeTtsQuality => 'Edge TTS (alta calidad en línea)';

  @override
  String get settingsSystemVoices => 'Voces del sistema (VoiceOver / Google)';

  @override
  String get settingsNoSystemVoices => 'No hay voces del sistema disponibles.';

  @override
  String get settingsDefaultVoiceHint => 'Voz predeterminada';

  @override
  String get settingsDefaultVoice => 'Predeterminada';

  @override
  String get settingsVoiceSpeed => 'Velocidad: ';

  @override
  String get settingsVoicePitch => 'Tono: ';

  @override
  String get settingsVoiceSpeedLabel => 'Velocidad de lectura';

  @override
  String get settingsVoicePitchLabel => 'Tono';

  @override
  String get settingsTestVoice => 'Probar voz';

  @override
  String get settingsTestingVoice => 'Reproduciendo...';

  @override
  String get settingsVoiceTestText =>
      'Esta es una prueba de la voz seleccionada.';

  @override
  String settingsVoiceTestError(Object error) {
    return 'Error de prueba de voz: $error';
  }

  @override
  String settingsVoiceSaveError(Object error) {
    return 'Error al guardar la voz TTS: $error';
  }

  @override
  String get settingsUnsavedTitle => 'Cambios sin guardar';

  @override
  String get settingsUnsavedMessage =>
      '¿Quieres guardar los cambios antes de salir de ajustes?';

  @override
  String get settingsExitWithoutSaving => 'Salir sin guardar';

  @override
  String get settingsSystemLanguage => 'Idioma del sistema';

  @override
  String get settingsSystemVoice => 'Voz del sistema';

  @override
  String get settingsAutoBookmark => 'Reanudación automática';

  @override
  String get settingsDocumentBookmarkHint =>
      'Retoma la lectura de los documentos donde la dejaste.';

  @override
  String get manageDocumentBookmarks => 'Gestionar marcadores de documentos';

  @override
  String get settingsLandscapeVideoHint =>
      'Mostrar vídeos a pantalla completa en horizontal.';

  @override
  String get settingsPodcastMediaSpeedHint =>
      'Mostrar el control de velocidad de reproducción para archivos multimedia.';

  @override
  String get settingsAutoBookmarkHint =>
      'Reanuda documentos, podcasts y contenido multimedia desde donde lo dejaste.';

  @override
  String get settingsDocumentSliderStep =>
      'Intervalo del deslizador de documentos';

  @override
  String get settingsDocumentSliderStepHint =>
      'Controla cuánto avanza o retrocede el deslizador de posición del documento al deslizar hacia arriba o hacia abajo.';

  @override
  String get settingsReadingSleepTimer => 'Temporizador de apagado de lectura';

  @override
  String get settingsReadingSleepTimerOff => 'Desactivado';

  @override
  String settingsReadingSleepTimerMinutes(int minutes) {
    return '$minutes minutos';
  }

  @override
  String get settingsReadingSleepTimerHint =>
      'Detiene automáticamente la lectura del documento actual tras el tiempo elegido y guarda el punto de parada. La cuenta atrás se reinicia cada vez que empiezas a leer un documento.';

  @override
  String get documentReadingSleepTimerStopped =>
      'Temporizador de apagado: lectura detenida y posición guardada.';

  @override
  String get settingsSeekStep =>
      'Intervalo de retroceso / avance rápido para multimedia';

  @override
  String get aiChatIntro =>
      'Soy la inteligencia artificial de Sonarpad. ¿Cómo puedo ayudarte?';

  @override
  String get meteoTitle => 'Tiempo';

  @override
  String get weatherCity => 'Ciudad';

  @override
  String get weatherCityHint => 'Ejemplo: Roma';

  @override
  String get weatherCityNotFound => 'Ciudad no encontrada';

  @override
  String get weatherSearchError => 'Error durante la búsqueda';

  @override
  String get weatherToday => 'Hoy';

  @override
  String get weatherCurrentSituation => 'Situación actual';

  @override
  String get weatherTomorrow => 'Mañana';

  @override
  String get weatherChooseDay => 'Elegir día';

  @override
  String get tvRecordingChooseDay => 'Elegir día';

  @override
  String get weatherCurrentTemperature => 'Temperatura actual';

  @override
  String get weatherMaxTemperature => 'Temperatura máxima';

  @override
  String get weatherMinTemperature => 'Temperatura mínima';

  @override
  String get weatherPrecipitation => 'Precipitaciones';

  @override
  String get weatherPrecipitationProbability => 'Probabilidad de precipitación';

  @override
  String get weatherWind => 'Viento';

  @override
  String get weatherRelativeHumidity => 'Humedad relativa';

  @override
  String get settingsSecretCode => 'Código Sonarpad para funciones extra';

  @override
  String get settingsRequestCode => 'Solicitar código al autor';

  @override
  String get settingsPasteCode => 'Pegar código';

  @override
  String get settingsCancel => 'Cancelar';

  @override
  String get settingsSend => 'Enviar';

  @override
  String get settingsFillFieldsCode =>
      'Rellena todos los campos para solicitar el código.';

  @override
  String get settingsName => 'Nombre';

  @override
  String get settingsSurname => 'Apellido';

  @override
  String get settingsEmail => 'Correo electrónico';

  @override
  String get settingsOperatingSystem => 'Sistema operativo';

  @override
  String settingsCodeRequestBody(
    String name,
    String surname,
    String email,
    String os,
  ) {
    return 'Nombre: $name; Apellido: $surname; Correo electrónico: $email; Sistema operativo: $os';
  }

  @override
  String get settingsNameOptional => 'Nombre (opcional)';

  @override
  String get settingsMessageOptional => 'Mensaje (opcional)';

  @override
  String get settingsVerifyCodeAndSave => 'Verificando y guardando...';

  @override
  String get settingsViewSysLog => 'Ver registro del sistema';

  @override
  String settingsMailOpenError(Object error) {
    return 'Error al abrir el correo: $error';
  }

  @override
  String get ok => 'OK';

  @override
  String get yes => 'Sí';

  @override
  String get no => 'No';

  @override
  String get invia => 'Enviar';

  @override
  String get saveArticle => 'Guardar artículo';

  @override
  String get shareArticle => 'Compartir artículo';

  @override
  String get shareArticleAsTxt => 'Compartir artículo como TXT';

  @override
  String get articleSavedSuccess => 'Artículo guardado en Documentos';

  @override
  String get annulla => 'Cancelar';

  @override
  String get compilaTuttiICampiPerRichiedereIlCodice =>
      'Rellena todos los campos para solicitar el código.';

  @override
  String get selectFolder => 'Seleccionar carpeta';

  @override
  String get shareOriginalFile => 'Compartir archivo original';

  @override
  String get exportDocument => 'Exportar documento';

  @override
  String get exportFolderZip => 'Exportar carpeta como ZIP';

  @override
  String get exportFormatPrompt =>
      '¿En qué formato deseas exportar el documento?';

  @override
  String get textFormat => 'Texto (.txt)';

  @override
  String get pdfFormat => 'PDF (.pdf)';

  @override
  String get docxFormat => 'DOCX (.docx)';

  @override
  String get epubFormat => 'EPUB (.epub)';

  @override
  String get exportError => 'Error de exportación';

  @override
  String get newFolder => 'Nueva carpeta';

  @override
  String get folderNameHint => 'Nombre de la carpeta';

  @override
  String get create => 'Crear';

  @override
  String get createNewFolder => 'Crear nueva carpeta';

  @override
  String get importExternalSources => 'Importar desde fuentes externas';

  @override
  String get importExternalSourcesTitle => 'Fuentes externas';

  @override
  String get importFromDropbox => 'Importar documentos desde Dropbox';

  @override
  String get importFromProjectGutenberg => 'Importar desde Project Gutenberg';

  @override
  String get projectGutenbergImportUnavailable =>
      'La importación desde Project Gutenberg aún no está disponible.';

  @override
  String get importFromInternetArchive => 'Importar desde Internet Archive';

  @override
  String get internetArchiveTitle => 'Internet Archive';

  @override
  String get internetArchiveSearchLabel => 'Buscar audio';

  @override
  String get internetArchiveSourceLabel => 'Fuente';

  @override
  String get internetArchiveOldTimeRadio => 'Radio antigua';

  @override
  String get internetArchiveSpeeches => 'Discursos históricos';

  @override
  String get internetArchiveLiveMusic => 'Live Music Archive';

  @override
  String get internetArchiveNoItemsFound => 'No se encontraron audios.';

  @override
  String get saveAudioInDocuments => 'Guardar audio en Documentos';

  @override
  String get audioSavedInDocuments => 'Audio guardado en Documentos.';

  @override
  String get noAudioTracksAvailable => 'No hay pistas de audio disponibles.';

  @override
  String get importFromLibriVox => 'Importar desde LibriVox';

  @override
  String get gutenbergSearchLabel => 'Buscar libro o autor';

  @override
  String get sourceLanguageLabel => 'Idioma';

  @override
  String get noGutenbergBooksFound => 'No se encontraron libros.';

  @override
  String get loadMore => 'Cargar más';

  @override
  String sourceLanguageValue(String language) {
    return 'Idioma: $language';
  }

  @override
  String get gutenbergImportAndRead => 'Importar y leer';

  @override
  String get gutenbergImporting => 'Importando...';

  @override
  String get librivoxSearchLabel => 'Buscar audiolibro';

  @override
  String get noLibrivoxAudiobooksFound => 'No se encontraron audiolibros.';

  @override
  String get librivoxAudiobookSaved => 'Audiolibro guardado en Documentos.';

  @override
  String get librivoxSaveAudiobook => 'Guardar audiolibro en Documentos';

  @override
  String get librivoxSaving => 'Guardando...';

  @override
  String get librivoxNoAudioTracks => 'No hay pistas de audio disponibles.';

  @override
  String get librivoxNotTextExportable =>
      'Los audiolibros de LibriVox no se pueden exportar como texto.';

  @override
  String sourceDurationValue(String duration) {
    return 'Duración: $duration';
  }

  @override
  String get importFromPoetryDb => 'Importar desde PoetryDB';

  @override
  String get poetryDbSearchLabel => 'Buscar poema';

  @override
  String get poetryDbSearchBy => 'Buscar por';

  @override
  String get poetryDbSearchByTitle => 'Título';

  @override
  String get poetryDbSearchByAuthor => 'Autor';

  @override
  String get poetryDbNoPoemsFound => 'No se encontraron poemas.';

  @override
  String poetryDbLineCount(int count) {
    return '$count versos';
  }

  @override
  String get moveDocument => 'Mover documento';

  @override
  String get documentMoved => 'Movido correctamente';

  @override
  String get outOfFolder => 'Fuera de la carpeta';

  @override
  String get moveToAnotherFolder => 'Mover a otra carpeta...';

  @override
  String get ttsError => 'Error de síntesis de voz';

  @override
  String get editParagraph => 'Editar párrafo';

  @override
  String get editParagraphTextField => 'Campo de texto para editar el párrafo';

  @override
  String get editParagraphHint => 'Editar el texto del párrafo';

  @override
  String get applyAndSave => 'Aplicar y guardar';

  @override
  String get textEditedAndSaved =>
      'Texto editado y guardado en el documento actual.';

  @override
  String get saveError => 'Error al guardar';

  @override
  String get docSavedInLibrary => 'Documento guardado en la biblioteca';

  @override
  String get saveInLibrary => 'Guardar en la biblioteca';

  @override
  String get documentTextLabel => 'Texto del documento';

  @override
  String get modifiedInSonarpad => 'Modificado en Sonarpad';

  @override
  String get noTextAvailableForDocument =>
      'No hay texto disponible para este documento.';

  @override
  String bookmarkSet(int index) {
    return 'Marcador establecido en el párrafo $index.';
  }

  @override
  String get bookmarkRemoved => 'Marcador eliminado.';

  @override
  String get docEmpty => 'El documento está vacío';

  @override
  String get docSavedSuccessfully => '¡Documento guardado con éxito!';

  @override
  String get writeDocument => 'Escribir documento';

  @override
  String get documentTitleOptional => 'Título (opcional)';

  @override
  String get documentTitleHint => 'Ejemplo: Notas de compra';

  @override
  String get documentTextField => 'Texto del documento';

  @override
  String get documentTextHint => 'Empieza a escribir aquí...';

  @override
  String get newDocumentDefaultName => 'Nuevo_Documento';

  @override
  String get saving => 'Guardando...';

  @override
  String get saveDocument => 'Guardar documento';

  @override
  String get addRssSource => 'Agregar fuente RSS';

  @override
  String get add => 'Agregar';

  @override
  String get errorPrefix => 'Error';

  @override
  String versionBuild(String version, String buildNumber) {
    return 'Versión $version (Build $buildNumber)';
  }

  @override
  String get whatIsNew => 'Novedades';

  @override
  String whatIsNewInVersion(String version) {
    return 'Novedades de la versión $version';
  }

  @override
  String changelogLoadError(Object error) {
    return 'Error al cargar las novedades: $error';
  }

  @override
  String get visitSonarpadSite => 'Visitar el sitio de Sonarpad';

  @override
  String visitSonarpadSiteWithUrl(String url) {
    return 'Visitar el sitio de Sonarpad: $url';
  }

  @override
  String get nowPlaying => 'Reproduciendo';

  @override
  String openImportedDocument(String name) {
    return '¿Quieres abrir «$name»?';
  }

  @override
  String get fileImported => 'Archivo importado';

  @override
  String importZipError(Object error) {
    return 'Error al importar ZIP: $error';
  }

  @override
  String get dropboxLoginPrompt =>
      'Inicia sesión en Dropbox para importar tus documentos.';

  @override
  String get loginToDropbox => 'Iniciar sesión en Dropbox';

  @override
  String get logoutFromDropbox => 'Cerrar sesión';

  @override
  String get dropboxLoginFailed => 'Inicio de sesión fallido o cancelado';

  @override
  String dropboxLoadFolderError(Object error) {
    return 'Error al cargar la carpeta: $error';
  }

  @override
  String dropboxImportError(Object error) {
    return 'Error de importación: $error';
  }

  @override
  String get retry => 'Reintentar';

  @override
  String get goBack => '.. Volver';

  @override
  String get noSupportedFilesInFolder =>
      'No hay archivos compatibles en esta carpeta.';

  @override
  String get articleNotFound => 'Artículo no encontrado.';

  @override
  String get errorOpening => 'Error al abrir';

  @override
  String get recentSearches => 'Búsquedas recientes';

  @override
  String get recentArticles => 'Artículos recientes';

  @override
  String get clearHistory => 'Borrar historial';

  @override
  String get confirmClearHistory =>
      '¿Realmente deseas borrar todas las búsquedas recientes?';

  @override
  String get clear => 'Borrar';

  @override
  String get noRecentSearches => 'No hay búsquedas recientes.';

  @override
  String get logCopiedToClipboard => 'Registro copiado al portapapeles';

  @override
  String get logCleared => 'Registro vaciado';

  @override
  String get parafarmacoDetailReadyAnnouncement =>
      'Ficha de producto cargada. Desliza hacia la derecha para elegir las secciones.';

  @override
  String get systemLog => 'Registro del sistema';

  @override
  String get clearSystemLog => 'Vaciar registro';

  @override
  String get copySystemLog => 'Copiar registro';

  @override
  String get sendLogToDeveloper => 'Enviar informe';

  @override
  String get developerLogNameOptional => 'Nombre (opcional)';

  @override
  String get developerLogSend => 'Enviar';

  @override
  String get developerLogSending => 'Enviando informe...';

  @override
  String get developerLogSent => 'Informe enviado al desarrollador.';

  @override
  String get developerLogSendFailed =>
      'No se pudo enviar el informe. Inténtalo de nuevo más tarde.';

  @override
  String get donateWithPaypal => 'Donar con PayPal';

  @override
  String get bankTransferTitle => 'Transferencia bancaria';

  @override
  String get enableVideo => 'Activar vídeo';

  @override
  String get calendar => 'Calendario';

  @override
  String get calendarHint =>
      'Ver calendario, festivos, santo del día y tus recordatorios';

  @override
  String get saintOfTheDay => 'Santo del día';

  @override
  String get quoteOfTheDay => 'Cita del día';

  @override
  String get reminders => 'Recordatorios';

  @override
  String get addReminder => 'Añadir recordatorio';

  @override
  String get removeReminder => 'Eliminar recordatorio';

  @override
  String get noReminders => 'Sin recordatorios';

  @override
  String get writeReminder => 'Escribe aquí tu recordatorio...';

  @override
  String get saveReminder => 'Guardar';

  @override
  String get cancelReminder => 'Cancelar';

  @override
  String get backToToday => 'Volver a hoy';

  @override
  String get calendarToday => 'Hoy';

  @override
  String get calendarTomorrow => 'Mañana';

  @override
  String get calendarYesterday => 'Ayer';

  @override
  String get share => 'Compartir';

  @override
  String get shareCalendarDayOptions => 'Opciones para compartir';

  @override
  String get shareCalendarDayOnly => 'Compartir solo el día';

  @override
  String get shareCalendarDayWithReminder => 'Compartir día y recordatorio';

  @override
  String get listenToAll => 'Escuchar todo';

  @override
  String reminderSaved(int count) {
    return '$count recordatorios';
  }

  @override
  String get audiodescriptionTitle => 'Audiodescripciones';

  @override
  String get audiodescriptionRecent => 'Recientes';

  @override
  String get audiodescriptionAll => 'Todas las audiodescripciones';

  @override
  String get audiodescriptionFilm => 'Películas';

  @override
  String get audiodescriptionSearch => 'Buscar audiodescripciones de Rai';

  @override
  String get audiodescriptionLoading => 'Cargando...';

  @override
  String get audiodescriptionError => 'Error al cargar el catálogo';

  @override
  String get audiodescriptionEmpty => 'No se encontraron elementos';

  @override
  String get radio => 'Radio';

  @override
  String get radioHint =>
      'Busca emisoras de radio, escucha transmisiones y gestiona favoritos';

  @override
  String get radioTitle => 'Emisoras de radio de todo el mundo';

  @override
  String get radioFavoritesButton => 'Emisoras favoritas';

  @override
  String get radioNoFavorites => 'No hay emisoras favoritas.';

  @override
  String get radioSearchText => 'Buscar emisoras';

  @override
  String get radioSearchHint => 'Nombre de la emisora o ciudad...';

  @override
  String get radioLanguage => 'Idioma';

  @override
  String get radioBrowseBy => 'Explorar por';

  @override
  String get radioBrowseByLanguage => 'Explorar por idioma';

  @override
  String get radioBrowseByCountry => 'Explorar por país';

  @override
  String get radioCountry => 'País';

  @override
  String get radioGenre => 'Género';

  @override
  String get radioActiveFilters => 'Filtros activos';

  @override
  String get radioResetFilters => 'Restablecer filtros';

  @override
  String get radioFiltersReset => 'Filtros restablecidos.';

  @override
  String get radioCity => 'Ciudad';

  @override
  String get radioSearch => 'Buscar';

  @override
  String get radioSearching => 'Cargando radios...';

  @override
  String get radioSearchResults => 'Resultados de radio';

  @override
  String get radioNoResults => 'No se encontraron radios.';

  @override
  String radioResultsFound(int count) {
    return '$count emisoras encontradas';
  }

  @override
  String radioSearchError(Object error) {
    return 'Error en la búsqueda de radio: $error';
  }

  @override
  String radioNowPlaying(String name) {
    return 'Reproduciendo $name';
  }

  @override
  String radioPlayError(Object error) {
    return 'Error en la transmisión de radio: $error';
  }

  @override
  String get radioAddFavorite => 'Añadir a favoritos';

  @override
  String get radioRemoveFavorite => 'Eliminar de favoritos';

  @override
  String radioFavoriteAdded(String name) {
    return '$name añadida a favoritos.';
  }

  @override
  String radioFavoriteRemoved(String name) {
    return '$name eliminada de favoritos.';
  }

  @override
  String get tvSearchFieldLabel => 'Buscar canales de TV';

  @override
  String get tvSearchFieldHint => 'Nombre del canal...';

  @override
  String get tvSearchButton => 'Buscar';

  @override
  String get tvSearchResults => 'Resultados de canales de TV';

  @override
  String get tvSearchEmptyQuery =>
      'Introduce el nombre de un canal de TV para buscarlo.';

  @override
  String tvSearchNoResults(String query) {
    return 'No se encontraron canales de TV para $query.';
  }

  @override
  String get tvOpenChannelHint => 'Toca para reproducir el canal de TV';

  @override
  String tvNowOnAir(String title) {
    return 'Ahora en emisión: $title';
  }

  @override
  String get radioAddCommunity => 'Añadir radio a la comunidad Sonarpad';

  @override
  String get radioAddName => 'Nombre de la radio';

  @override
  String get radioAddUrl => 'Dirección de la transmisión';

  @override
  String get radioAddSubmit => 'Verificar y añadir';

  @override
  String get radioAddMissingFields =>
      'Por favor ingresa el nombre de la radio y la dirección de la transmisión.';

  @override
  String get radioCommunityAdded =>
      'Radio añadida con éxito a la comunidad Sonarpad.';

  @override
  String radioCommunityAddError(Object error) {
    return 'Error al añadir la radio: $error';
  }

  @override
  String get radioPlay => 'Reproducir';

  @override
  String get tvPreviousChannel => 'Canal anterior';

  @override
  String get tvNextChannel => 'Canal siguiente';

  @override
  String get tvPlayLive => 'Reproducir en directo';

  @override
  String get playAndRecord => 'Reproducir y grabar';

  @override
  String get startRecording => 'Iniciar grabación';

  @override
  String get pauseRecording => 'Pausar grabación';

  @override
  String get resumeRecording => 'Reanudar grabación';

  @override
  String get stopRecording => 'Detener grabación';

  @override
  String get recordings => 'Grabaciones';

  @override
  String get recordingInProgressStatus => 'Grabación en curso';

  @override
  String get scheduledRecordingInProgressStatus =>
      'Grabación programada en curso';

  @override
  String scheduledRecordingPendingStatus(Object dateTime) {
    return 'Programada para el $dateTime';
  }

  @override
  String recordingCannotOpenBeforeScheduledStart(Object dateTime) {
    return 'Esta grabación aún no ha comenzado. Comenzará el $dateTime.';
  }

  @override
  String get recordingCannotOpenWhileInProgress =>
      'No se puede abrir esta grabación porque todavía está en curso.';

  @override
  String get blindLibrarySearchCatalog => 'Buscar en el catálogo';

  @override
  String get selectRecordings => 'Seleccionar grabaciones';

  @override
  String get selectAll => 'Seleccionar todo';

  @override
  String get deselectAll => 'Deseleccionar todo';

  @override
  String selectionActionCount(String action, int count) {
    return '$action ($count)';
  }

  @override
  String deleteRecordingsConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Eliminar definitivamente $count grabaciones?',
      one: '¿Eliminar definitivamente una grabación?',
    );
    return '$_temp0';
  }

  @override
  String get recordingDeleted => 'Grabación eliminada.';

  @override
  String get recordingsDeleted => 'Grabaciones eliminadas.';

  @override
  String get noRecordings => 'No hay grabaciones.';

  @override
  String get recordingStarted => 'Grabación iniciada.';

  @override
  String recordingSaved(Object path) {
    return 'Grabación guardada: $path';
  }

  @override
  String recordingError(Object error) {
    return 'Error de grabación: $error';
  }

  @override
  String get routeTitle => 'Rutas';

  @override
  String get routeFrom => 'De';

  @override
  String get routeTo => 'A';

  @override
  String get routeCountry => 'País';

  @override
  String get routeCountryItaly => 'Italia';

  @override
  String get routeCountryFrance => 'Francia';

  @override
  String get routeCountrySpain => 'España';

  @override
  String get routeCountryCzechRepublic => 'República Checa';

  @override
  String get routeVehicle => 'Medio de transporte';

  @override
  String get routeType => 'Tipo';

  @override
  String get routeIncludeMunicipalities => 'Incluir los municipios atravesados';

  @override
  String get routeWalking => 'Caminando';

  @override
  String get routeCycling => 'En bicicleta';

  @override
  String get routeDriving => 'En coche';

  @override
  String get routeWheelchair => 'En silla de ruedas';

  @override
  String get routeFastest => 'Más rápido';

  @override
  String get routeShortest => 'Más corto';

  @override
  String get routeCalculate => 'Calcular ruta';

  @override
  String get routeCalculating => 'Calculando...';

  @override
  String get routeChooseFrom => 'Elige el punto de partida';

  @override
  String get routeChooseTo => 'Elige el destino';

  @override
  String get routeCancel => 'Cancelar';

  @override
  String get routeErrorMissingFields =>
      'Introduce el punto de partida y el destino';

  @override
  String get routeErrorFromNotFound =>
      'No se encontró ningún resultado para la dirección de salida';

  @override
  String get routeErrorToNotFound =>
      'No se encontró ningún resultado para la dirección de llegada';

  @override
  String get routeResultsTitle => 'Rutas disponibles';

  @override
  String get routeDistance => 'Distancia';

  @override
  String get routeDuration => 'Duración';

  @override
  String get routeNavigation => 'Detalles de navegación';

  @override
  String get routeStartMunicipality => 'Municipio de salida';

  @override
  String get routeEnterMunicipality => 'Entras en el municipio de';

  @override
  String routeError(Object error) {
    return 'Error: $error';
  }

  @override
  String get radioLanguageIt => 'Italiano';

  @override
  String get radioLanguageEn => 'Inglés';

  @override
  String get radioLanguageDe => 'Alemán';

  @override
  String get radioLanguageCountryCh => 'Suiza';

  @override
  String get radioLanguageEs => 'Español';

  @override
  String get radioLanguagePt => 'Portugués';

  @override
  String get radioLanguageSv => 'Sueco';

  @override
  String get radioLanguageVi => 'Vietnamita';

  @override
  String get radioLanguageCs => 'Checo';

  @override
  String get radioLanguagePl => 'Polaco';

  @override
  String get radioLanguageFr => 'Francés';

  @override
  String get radioLanguageSr => 'Serbio';

  @override
  String get radioLanguageUk => 'Ucraniano';

  @override
  String get radioLanguageHi => 'Hindi';

  @override
  String get radioLanguageLt => 'Lituano';

  @override
  String get radioLanguageRu => 'Ruso';

  @override
  String get radioLanguageZh => 'Chino';

  @override
  String get radioCountryOptionIt => 'Italia';

  @override
  String get radioCountryOptionUs => 'Estados Unidos';

  @override
  String get radioCountryOptionGb => 'Reino Unido';

  @override
  String get radioCountryOptionFr => 'Francia';

  @override
  String get radioCountryOptionEs => 'España';

  @override
  String get radioCountryOptionDe => 'Alemania';

  @override
  String get radioCountryOptionCh => 'Suiza';

  @override
  String get radioCountryOptionAt => 'Austria';

  @override
  String get radioCountryOptionBe => 'Bélgica';

  @override
  String get radioCountryOptionNl => 'Países Bajos';

  @override
  String get radioCountryOptionPt => 'Portugal';

  @override
  String get radioCountryOptionBr => 'Brasil';

  @override
  String get radioCountryOptionAr => 'Argentina';

  @override
  String get radioCountryOptionMx => 'México';

  @override
  String get radioCountryOptionCa => 'Canadá';

  @override
  String get radioCountryOptionAu => 'Australia';

  @override
  String get radioCountryOptionIe => 'Irlanda';

  @override
  String get radioCountryOptionSe => 'Suecia';

  @override
  String get radioCountryOptionPl => 'Polonia';

  @override
  String get radioCountryOptionJp => 'Japón';

  @override
  String get radioGenreOptionAll => 'Todos los géneros';

  @override
  String get radioGenreOptionNews => 'Noticias';

  @override
  String get radioGenreOptionMusic => 'Música';

  @override
  String get radioGenreOptionSport => 'Deporte';

  @override
  String get radioGenreOptionTalk => 'Charlas y análisis';

  @override
  String get radioGenreOptionPop => 'Pop';

  @override
  String get radioGenreOptionRock => 'Rock';

  @override
  String get radioGenreOptionClassical => 'Clásica';

  @override
  String get radioGenreOptionJazz => 'Jazz';

  @override
  String get radioGenreOptionDance => 'Dance / electrónica';

  @override
  String get radioGenreOptionBlues => 'Blues';

  @override
  String get radioGenreOptionCountry => 'Country';

  @override
  String get radioGenreOptionHiphop => 'Hip hop';

  @override
  String get radioGenreOptionElectronic => 'Electrónica';

  @override
  String get radioGenreOptionLatin => 'Latina';

  @override
  String get radioGenreOptionReggae => 'Reggae';

  @override
  String get radioGenreOptionMetal => 'Metal';

  @override
  String get radioGenreOptionFolk => 'Folk';

  @override
  String get radioGenreOptionReligion => 'Religión';

  @override
  String get radioGenreOptionLocal => 'Local';

  @override
  String get radioGenreOptionCulture => 'Cultura';

  @override
  String get radioGenreOptionOldies => 'Años 70 / 80 / 90';

  @override
  String get radioGenreOptionKids => 'Infantil';

  @override
  String get radioGenreOptionAmbient => 'Ambient / relajación';

  @override
  String get radioCommunityLanguageItalian => 'Italiano';

  @override
  String get radioCommunityLanguageEnglish => 'Inglés';

  @override
  String get radioCommunityLanguageSpanish => 'Español';

  @override
  String get radioCommunityLanguageFrench => 'Francés';

  @override
  String get radioCommunityLanguageGerman => 'Alemán';

  @override
  String get radioCommunityLanguagePortuguese => 'Portugués';

  @override
  String get radioCommunityLanguageSwedish => 'Sueco';

  @override
  String get radioCommunityLanguageVietnamese => 'Vietnamita';

  @override
  String get radioCommunityLanguageCzech => 'Checo';

  @override
  String get radioCommunityLanguagePolish => 'Polaco';

  @override
  String get radioCommunityLanguageSerbian => 'Serbio';

  @override
  String get radioCommunityLanguageUkrainian => 'Ucraniano';

  @override
  String get radioCommunityLanguageLithuanian => 'Lituano';

  @override
  String get radioCommunityLanguageRussian => 'Ruso';

  @override
  String get radioCommunityLanguageChinese => 'Chino';

  @override
  String get radioCommunityLanguageHindi => 'Hindi';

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
    return '$minutes min';
  }

  @override
  String routeDurationHoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get cinemaTitle => 'Películas en cines';

  @override
  String get cinemaNoMovies => 'No se encontraron películas en este momento.';

  @override
  String get cinemaError => 'Error al cargar las películas.';

  @override
  String cinemaReleased(String date) {
    return 'Estreno: $date';
  }

  @override
  String get cinemaOverviewLabel => 'Trama:';

  @override
  String get cinemaUpcomingReleases => 'Próximos estrenos';

  @override
  String cinemaWillRelease(String date) {
    return 'Se estrenará el: $date';
  }

  @override
  String get cinemaOpenTrailer => 'Ver tráiler';

  @override
  String get concertsArtist => 'Artista, equipo o evento';

  @override
  String get concertsAllCities =>
      'Deja vacío para todas las ciudades del catálogo';

  @override
  String get concertsDates => 'Filtrar por fechas';

  @override
  String get concertsFrom => 'Desde';

  @override
  String get concertsTo => 'Hasta';

  @override
  String get concertsDay => 'Día';

  @override
  String get concertsMonth => 'Mes';

  @override
  String get concertsYear => 'Año';

  @override
  String get concertsQueryRequired =>
      'Para buscar todos los eventos de este catálogo, introduce una ciudad o un nombre, o elige una categoría.';

  @override
  String get concertsCategory => 'Categoría';

  @override
  String get concertsAllEvents => 'Todos los eventos';

  @override
  String get concertsTitle => 'Buscar conciertos y eventos';

  @override
  String get concertsSearchHint =>
      'Introduce una ciudad (ej. Madrid, Barcelona)';

  @override
  String get concertsSearchLabel => 'Buscar conciertos por ciudad';

  @override
  String get concertsSearchTooltip => 'Buscar';

  @override
  String get concertsInitialText =>
      'El país selecciona el catálogo local de Eventim/TicketOne, que puede incluir eventos en el extranjero. La compra continúa en la web del vendedor; puede requerir una cuenta.';

  @override
  String get concertsEmpty => 'No hay conciertos con estos filtros.';

  @override
  String get concertsVenue => 'Lugar del concierto:';

  @override
  String get concertsBuyTickets => 'Abrir la web del vendedor';

  @override
  String get podcastPlayedEpisodes => 'Episodios reproducidos';

  @override
  String get podcastSelectDate => 'Seleccionar fecha';

  @override
  String get podcastNoDatesAvailable =>
      'No hay fechas disponibles para estos episodios.';

  @override
  String get podcastChapters => 'Capítulos';

  @override
  String get podcastChaptersUnavailable =>
      'No hay capítulos disponibles para este episodio.';

  @override
  String get podcastUnplayed => 'Episodios no reproducidos';

  @override
  String get routeReadAction => 'Leer ruta';

  @override
  String get routeSaveAction => 'Guardar en Documentos';

  @override
  String get routeOpenAction => 'Abrir ruta';

  @override
  String get routeAppleMapsAction => 'Mapas';

  @override
  String get routeGoogleMapsAction => 'Google Maps';

  @override
  String get routeOpenError => 'No se puede abrir la aplicación de navegación.';

  @override
  String get routeSaveSuccess => 'Ruta guardada en Documentos';

  @override
  String get deleteItem => 'Eliminar';

  @override
  String get audiobookMp3Format => 'Audiolibro MP3 (.mp3)';

  @override
  String get audiobookM4bFormat => 'Audiolibro M4B (.m4b)';

  @override
  String get exportCompleteTitle => 'Exportación completada';

  @override
  String get exportCompleteMessage =>
      'El archivo se creó correctamente. ¿Quieres guardarlo en Sonarpad o compartirlo?';

  @override
  String get saveInSonarpad => 'Guardar en Sonarpad';

  @override
  String get exportSavedInSonarpad =>
      'Archivo guardado en Documentos de Sonarpad.';

  @override
  String get audiobookResumeTitle => 'Creación del audiolibro interrumpida';

  @override
  String audiobookResumeMessage(int percent) {
    return 'Ya se ha generado el $percent % del audio. ¿Quieres reanudar la creación con los ajustes originales?';
  }

  @override
  String get audiobookRestart => 'Empezar de nuevo';

  @override
  String get audiobookAnnouncement => 'Anuncio al inicio de cada parte';

  @override
  String get audiobookAnnouncementNone => 'Sin anuncio';

  @override
  String get audiobookAnnouncementTitle => 'Título del libro';

  @override
  String get audiobookAnnouncementTitleNumber =>
      'Título del libro + número de parte';

  @override
  String get audiobookAnnouncementFileName => 'Nombre del archivo';

  @override
  String get audiobookAnnouncementFileNameNumber =>
      'Nombre del archivo + número de parte';

  @override
  String audiobookAnnouncePart(String label, int number) {
    return '$label, parte $number';
  }

  @override
  String get audiobookSplit => 'Dividir audiolibro';

  @override
  String audiobookPartCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partes',
      one: '1 parte',
      zero: 'Sin división',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPartsReady =>
      'Puedes guardar o compartir todas las partes del audiolibro a la vez.';

  @override
  String get audiobookExportProgressTitle => 'Creación del audiolibro';

  @override
  String get audiobookExportPreparing => 'Preparando el audiolibro...';

  @override
  String get audiobookExportGeneratingAudio => 'Generando audio';

  @override
  String get audiobookExportConvertingAudio =>
      'Conversión final del archivo de audio...';

  @override
  String get audiobookExportFinalizing => 'Finalizando...';

  @override
  String get routeRecentRoutes => 'Rutas recientes';

  @override
  String get routeRecentRoutesEmpty => 'No hay rutas recientes';

  @override
  String routeNavigationFromTo(Object from, Object to, Object date) {
    return 'Detalles de navegación de $from a $to - $date';
  }

  @override
  String get sortPodcastsAlphabetically => 'Ordenar podcasts alfabéticamente';

  @override
  String get sortRadioFavoritesAlphabetically =>
      'Ordenar favoritas alfabéticamente';

  @override
  String get podcastsSortedAlphabetically =>
      'Podcasts ordenados alfabéticamente.';

  @override
  String get radioFavoritesSortedAlphabetically =>
      'Radios favoritas ordenadas alfabéticamente.';

  @override
  String get settingsIncludeFootnotesInText =>
      'Incluir las notas a pie de página en el texto';

  @override
  String get settingsIncludeFootnotesInTextHint =>
      'En los EPUB compatibles, muestra la nota justo después del párrafo que la referencia.';

  @override
  String get documentFootnoteLabel => 'Nota a pie de página';

  @override
  String get settingsMultipleDocumentBookmarks =>
      'Permitir varios marcadores en los documentos';

  @override
  String get settingsMultipleDocumentBookmarksHint =>
      'Si está desactivado, queda un solo marcador por documento. Si está activado, puedes guardar varios marcadores en el mismo documento.';

  @override
  String get documentGoToBookmarkAction => 'Ir al marcador';

  @override
  String get documentChooseBookmarkTitle => 'Elegir marcador';

  @override
  String get documentDeleteBookmarkAction => 'Eliminar marcador';

  @override
  String get documentKeepBookmarkTitle => '¿Qué marcador quieres conservar?';

  @override
  String get documentKeepBookmarkMessage =>
      'Los marcadores múltiples están desactivados. Elige un marcador para conservar: los demás se eliminarán.';

  @override
  String documentBookmarkChoiceLabel(int order, int paragraph) {
    return 'Marcador $order, párrafo $paragraph';
  }

  @override
  String documentBookmarkChoiceLabelWithPreview(
    int order,
    int paragraph,
    String preview,
  ) {
    return 'Marcador $order, párrafo $paragraph. $preview';
  }

  @override
  String get settingsSonarTubePlayerActions =>
      'Botones y comportamiento de SonarTube';

  @override
  String get settingsSonarTubeAutoplay => 'Reproducción automática';

  @override
  String get settingsSonarTubeAutoplayHint =>
      'Cuando termina un vídeo o una pista, SonarTube reproduce automáticamente el siguiente, si está disponible.';

  @override
  String get settingsVideoLandscapeFullscreen =>
      'Vídeo horizontal a pantalla completa';

  @override
  String get settingsVideoLandscapeFullscreenHint =>
      'Cuando activas el vídeo, se muestra a pantalla completa en orientación horizontal. Las radios solo audio no cambian.';

  @override
  String get settingsPodcastCacheTitle => 'Caché de podcasts';

  @override
  String get settingsPodcastCacheHint =>
      'Borra solo los archivos temporales de podcasts. Las suscripciones, el historial y el audio importado se conservan.';

  @override
  String settingsPodcastCacheSize(String size) {
    return 'Espacio usado: $size';
  }

  @override
  String get clearPodcastCache => 'Vaciar caché de podcasts';

  @override
  String get confirmClearPodcastCacheTitle => '¿Vaciar la caché de podcasts?';

  @override
  String get confirmClearPodcastCacheMessage =>
      'Se eliminarán los archivos temporales de podcasts. Las suscripciones y el historial de episodios no se eliminarán.';

  @override
  String podcastCacheCleared(String size) {
    return 'Caché de podcasts vaciada: $size liberados.';
  }

  @override
  String get podcastCacheEmpty => 'La caché de podcasts ya está vacía.';

  @override
  String get pharmacyFeatureTitle => 'Medicamentos, parafarmacia y suplementos';

  @override
  String get pharmacyProductsSectionTitle => 'Parafarmacia y suplementos';

  @override
  String get pharmacyProductsLoadingTitle =>
      'Buscando parafarmacia y suplementos...';

  @override
  String get pharmacyProductsErrorTitle =>
      'Error al buscar parafarmacia y suplementos';

  @override
  String get pharmacyProductsNoResultsTitle =>
      'No se encontró ningún producto de parafarmacia ni suplemento';

  @override
  String get mediaCutterTitle => 'Cortar archivo multimedia';

  @override
  String get mediaCutterInstruction1 =>
      'Abre un archivo de audio o vídeo, reprodúcelo y ve al punto donde quieres cortar.';

  @override
  String get mediaCutterInstruction2 =>
      'Pausa, pulsa Dividir, luego elimina las partes que no quieras en la sección Partes para guardar y pulsa Guardar.';

  @override
  String get mediaCutterOpenFile => 'Abrir archivo multimedia';

  @override
  String mediaCutterSelectedFile(String fileName) {
    return 'Archivo seleccionado: $fileName';
  }

  @override
  String get mediaCutterPosition => 'Posición de corte';

  @override
  String get mediaCutterPositionHint =>
      'Avanza o retrocede un segundo cada vez.';

  @override
  String get mediaCutterHideVideoPreview => 'Ocultar vídeo';

  @override
  String get mediaCutterVideoRotation => 'Rotación de vídeo';

  @override
  String get mediaCutterVideoRotationNone => 'Sin rotación';

  @override
  String get mediaCutterVideoRotationRight => 'Girar a la derecha';

  @override
  String get mediaCutterVideoRotationLeft => 'Girar a la izquierda';

  @override
  String get mediaCutterVideoRotationUpsideDown => 'Girar 180 grados';

  @override
  String get mediaCutterVideoPreview => 'Vista previa del vídeo';

  @override
  String get mediaCutterSplit => 'Dividir';

  @override
  String get mediaCutterPartsTitle => 'Partes para guardar';

  @override
  String get mediaCutterPartsHint =>
      'Toca una parte para escucharla. Las partes eliminadas desaparecen de la lista, se saltan durante la reproducción y no se guardarán. Los efectos se aplican a toda la parte solo cuando se guarda el medio.';

  @override
  String mediaCutterPartLabel(int index) {
    return 'Parte $index';
  }

  @override
  String mediaCutterPartRange(String start, String end) {
    return 'De $start a $end';
  }

  @override
  String get mediaCutterSave => 'Guardar';

  @override
  String get mediaCutterReady => 'Listo.';

  @override
  String get mediaCutterUnsavedExitTitle => 'Archivo no guardado';

  @override
  String get mediaCutterUnsavedExitMessage =>
      'El archivo no se ha guardado. ¿Seguro que quieres salir?';

  @override
  String get mediaCutterNoFile => 'Abre primero un archivo multimedia.';

  @override
  String get mediaCutterInvalidSplitPoint =>
      'Elige un punto dentro del archivo, no el inicio ni el final.';

  @override
  String get mediaCutterSplitAlreadyExists =>
      'Ya hay una división en este punto.';

  @override
  String mediaCutterSplitAdded(String position) {
    return 'División añadida en $position.';
  }

  @override
  String get mediaCutterSaving => 'Procesando...';

  @override
  String mediaCutterSaved(String fileName) {
    return 'Archivo guardado: $fileName';
  }

  @override
  String mediaCutterLoadFailed(Object error) {
    return 'No se pudo abrir el archivo: $error';
  }

  @override
  String mediaCutterSaveFailed(Object error) {
    return 'Error al guardar: $error';
  }

  @override
  String get mediaCutterNoPartsToSave =>
      'Conserva al menos una parte antes de guardar.';

  @override
  String get mediaCutterRestoreDeletedPart => 'Restaurar parte eliminada';

  @override
  String get mediaCutterNoDeletedParts =>
      'No hay partes eliminadas para restaurar.';

  @override
  String get mediaCutterPartDeleteAction => 'Eliminar';

  @override
  String get mediaCutterPartTapHint =>
      'Toca dos veces para escuchar esta parte. Usa las acciones Modificar parte, Eliminar o Ajustar efectos.';

  @override
  String mediaCutterPartDeleted(String start, String end) {
    return 'Parte eliminada de $start a $end.';
  }

  @override
  String mediaCutterPartRestored(String start, String end) {
    return 'Parte restaurada de $start a $end.';
  }

  @override
  String get mediaCutterPartEffectsAction => 'Ajustar efectos';

  @override
  String get mediaCutterPartEditAction => 'Modificar parte';

  @override
  String get mediaCutterPartEditDescription =>
      'Mueve el inicio o el final de la parte 1 segundo y luego escucha la parte modificada.';

  @override
  String mediaCutterPartAdjusted(String start, String end) {
    return 'Parte modificada de $start a $end.';
  }

  @override
  String get mediaCutterPartEffectsTitle => 'Efectos de la parte';

  @override
  String get mediaCutterPartEffectsDescription =>
      'Ajusta el volumen y el efecto solo para esta parte.';

  @override
  String get mediaCutterPartVolumeLabel => 'Volumen de la parte';

  @override
  String mediaCutterPartVolumeValue(int percent) {
    return 'Volumen de la parte: $percent %';
  }

  @override
  String get mediaCutterPartEffect => 'Efecto de audio';

  @override
  String get mediaCutterPartEffectNone => 'Sin efecto';

  @override
  String get mediaCutterPartEffectEcho => 'Eco ligero';

  @override
  String get mediaCutterPartEffectEchoRoom => 'Eco sala';

  @override
  String get mediaCutterPartEffectEchoChamber => 'Eco cámara';

  @override
  String get mediaCutterPartEffectEchoCathedral => 'Eco catedral';

  @override
  String get mediaCutterPartEffectLargeRoom => 'Sala grande';

  @override
  String get mediaCutterPartEffectSmallRoom => 'Sala pequeña';

  @override
  String get mediaCutterPartEffectBathroom => 'Baño';

  @override
  String get mediaCutterPartEffectTunnel => 'Túnel';

  @override
  String get mediaCutterPartEffectRepeatEcho => 'Eco repetido';

  @override
  String get mediaCutterPartEffectCorridor => 'Pasillo';

  @override
  String get mediaCutterPartEffectDelay => 'Delay';

  @override
  String get mediaCutterPartEffectReverb => 'Reverberación ligera';

  @override
  String get mediaCutterPartEffectChorus => 'Coro';

  @override
  String get mediaCutterPartEffectPitchLow => 'Tono bajo';

  @override
  String get mediaCutterPartEffectPitchVeryLow => 'Tono muy bajo';

  @override
  String get mediaCutterPartEffectPitchHigh => 'Tono alto';

  @override
  String get mediaCutterPartEffectPitchVeryHigh => 'Tono muy alto';

  @override
  String get mediaCutterPartEffectRobot => 'Voz robot';

  @override
  String get mediaCutterPartEffectSuperRobot => 'Súper robot';

  @override
  String get mediaCutterPartEffectHelicopter => 'Helicóptero';

  @override
  String get mediaCutterPartEffectAlien => 'Vibrato alienígena';

  @override
  String get mediaCutterPartEffectBrightVoice => 'Voz más clara';

  @override
  String get mediaCutterPartEffectDarkVoice => 'Voz más oscura';

  @override
  String get mediaCutterPartEffectGhost => 'Fantasma';

  @override
  String get mediaCutterPartEffectTelephone => 'Teléfono';

  @override
  String get mediaCutterPartEffectOldRadio => 'Radio antigua';

  @override
  String get mediaCutterPartEffectMegaphone => 'Megáfono';

  @override
  String get mediaCutterPartEffectUnderwater => 'Bajo el agua';

  @override
  String get mediaCutterPartEffectMonster => 'Monstruo';

  @override
  String get mediaCutterPartEffectChipmunk => 'Voz aguda';

  @override
  String get mediaCutterPartEffectDream => 'Sueño';

  @override
  String get mediaCutterPartEffectDistortion => 'Distorsión';

  @override
  String get mediaCutterPartEffectLoFi => 'Lo-fi';

  @override
  String get mediaCutterPartEffectReverseEcho => 'Eco inverso';

  @override
  String get mediaCutterPartEffectFadeIn => 'Fundido de entrada';

  @override
  String get mediaCutterPartEffectFadeOut => 'Fundido de salida';

  @override
  String get mediaCutterPartEffectAmountLabel => 'Intensidad del efecto';

  @override
  String mediaCutterPartEffectAmountValue(int percent) {
    return 'Intensidad del efecto: $percent %';
  }

  @override
  String get mediaCutterPartPreviewAction => 'Escuchar vista previa';

  @override
  String get mediaCutterPartEffectsSavedOnly =>
      'La vista previa usa el volumen elegido. Los efectos de audio se aplican al guardar.';

  @override
  String mediaCutterPartEffectsApplied(String start, String end) {
    return 'Efectos actualizados para la parte de $start a $end.';
  }

  @override
  String mediaCutterPartEffectsSummary(int percent, String effect) {
    return 'Volumen $percent %, efecto $effect';
  }

  @override
  String get mediaCutterGuidedModeTitle => 'Corte guiado';

  @override
  String get mediaCutterGuidedModeDescription =>
      'Adecuado para principiantes. Selecciona un punto inicial y uno final, escucha el corte y luego aplícalo.';

  @override
  String get mediaCutterAdvancedModeTitle => 'Corte avanzado';

  @override
  String get mediaCutterAdvancedModeDescription =>
      'Inspirado en los programas de edición multimedia más conocidos. Permite dividir un archivo multimedia en varias partes y eliminar las partes que no quieras.';

  @override
  String get mediaCutterChangeCutMode => 'Cambiar tipo de corte';

  @override
  String get mediaCutterGuidedSetStart => 'Inicio del corte';

  @override
  String get mediaCutterGuidedSetEnd => 'Fin del corte';

  @override
  String get mediaCutterGuidedApplyCut => 'Aplicar corte';

  @override
  String get mediaCutterGuidedListenCut => 'Escuchar corte';

  @override
  String get mediaCutterGuidedModifyCut => 'Modificar corte';

  @override
  String get mediaCutterGuidedMoveStartBackOneSecond =>
      'Mover el inicio del corte 1 segundo hacia atrás';

  @override
  String get mediaCutterGuidedMoveStartForwardOneSecond =>
      'Mover el inicio del corte 1 segundo hacia adelante';

  @override
  String get mediaCutterGuidedMoveEndBackOneSecond =>
      'Mover el final del corte 1 segundo hacia atrás';

  @override
  String get mediaCutterGuidedMoveEndForwardOneSecond =>
      'Mover el final del corte 1 segundo hacia adelante';

  @override
  String get mediaCutterCutEditPrecisionLabel =>
      'Precisión de edición del corte';

  @override
  String mediaCutterCutEditPrecisionValue(String value) {
    return 'Precisión de edición del corte: $value';
  }

  @override
  String get mediaCutterCutEditStepOneSecond => '1 segundo';

  @override
  String get mediaCutterCutEditStepHalfSecond => '0,5 segundos';

  @override
  String get mediaCutterCutEditStepQuarterSecond => '0,25 segundos';

  @override
  String get mediaCutterCutEditStepTenthSecond => '0,10 segundos';

  @override
  String mediaCutterMoveStartBackBy(String value) {
    return 'Mover inicio del corte hacia atrás $value';
  }

  @override
  String mediaCutterMoveStartForwardBy(String value) {
    return 'Mover inicio del corte hacia adelante $value';
  }

  @override
  String mediaCutterMoveEndBackBy(String value) {
    return 'Mover fin del corte hacia atrás $value';
  }

  @override
  String mediaCutterMoveEndForwardBy(String value) {
    return 'Mover fin del corte hacia adelante $value';
  }

  @override
  String mediaCutterGuidedCutAdjusted(String start, String end) {
    return 'Corte modificado de $start a $end.';
  }

  @override
  String get mediaCutterGuidedNoCut => 'Ningún corte';

  @override
  String get mediaCutterGuidedEffectsAction => 'Ajustar efectos del archivo';

  @override
  String get mediaCutterGuidedEffectsDescription =>
      'Ajusta el volumen y los efectos para todo el archivo resultante.';

  @override
  String get mediaCutterGuidedFileTapHint =>
      'Toca dos veces para reproducir el archivo resultante. Usa Ajustar efectos del archivo para aplicar efectos a todo el archivo.';

  @override
  String mediaCutterGuidedStartSet(String start) {
    return 'Inicio del corte establecido en $start.';
  }

  @override
  String mediaCutterGuidedEndSet(String start, String end) {
    return 'Fin del corte establecido en $end. Corte de $start a $end.';
  }

  @override
  String mediaCutterGuidedCutApplied(String start, String end) {
    return 'Corte aplicado de $start a $end.';
  }

  @override
  String get mediaCutterGuidedNeedStartEnd =>
      'Configura primero el inicio y el fin del corte.';

  @override
  String mediaCutterGuidedCutSummary(String start, String end) {
    return 'Corte de $start a $end';
  }

  @override
  String mediaCutterGuidedMultipleCutSummary(int count, String cuts) {
    return '$count cortes: $cuts';
  }

  @override
  String get mediaCutterGuidedPendingCutExitMessage =>
      'Tienes un corte guiado sin aplicar. ¿Quieres salir sin conservarlo?';

  @override
  String mediaCutterSplitAddedAnnouncement(int partNumber) {
    return 'División añadida. Parte $partNumber añadida.';
  }

  @override
  String get newsAddCommunitySource =>
      'Añadir fuente a la comunidad de Sonarpad';

  @override
  String get newsBrowseCommunitySources => 'Fuentes de la comunidad';

  @override
  String get newsAddCommunityInstructions =>
      'Introduce el título de la fuente y la URL del feed RSS o del sitio web. Sonarpad usará el idioma de noticias seleccionado y, si introduces un sitio, intentará encontrar el feed automáticamente.';

  @override
  String get newsCommunitySourceName => 'Título de la fuente';

  @override
  String get newsCommunitySourceUrl => 'URL del feed RSS o del sitio web';

  @override
  String get newsCommunitySubmit => 'Comprobar y añadir';

  @override
  String get newsCommunityChecking => 'Comprobando feed o sitio...';

  @override
  String get newsCommunityMissingFields =>
      'Introduce el título y la URL del feed o del sitio.';

  @override
  String get newsCommunityAdded =>
      'Fuente añadida correctamente a la comunidad de Sonarpad.';

  @override
  String newsCommunityAddError(Object error) {
    return 'Error al añadir la fuente: $error';
  }

  @override
  String newsCommunitySelectedLanguage(Object language) {
    return 'Idioma seleccionado: $language';
  }

  @override
  String get newsCommunitySourcesTitle => 'Fuentes de la comunidad';

  @override
  String get searchDocuments => 'Buscar documentos';

  @override
  String get searchSonarpadCommunitySources =>
      'Buscar fuentes de noticias de la comunidad de Sonarpad';

  @override
  String get newsCommunitySourcesEmpty =>
      'No hay fuentes de la comunidad disponibles para este idioma.';

  @override
  String newsCommunitySourcesError(Object error) {
    return 'Error al cargar las fuentes de la comunidad: $error';
  }

  @override
  String newsCommunitySourceAddedToLibrary(Object name) {
    return '$name añadida a tu biblioteca de noticias.';
  }

  @override
  String newsCommunityAddToLibraryError(Object error) {
    return 'Error al añadir a la biblioteca: $error';
  }

  @override
  String get newsCommunitySourceTapHint =>
      'Toca para añadirla a tu biblioteca de noticias.';

  @override
  String get developerModeEnabled => 'Modo desarrollador activado.';

  @override
  String get developerModeDisabled => 'Modo desarrollador desactivado.';

  @override
  String get developerSectionTitle => 'Desarrollador';

  @override
  String get developerUseExperimentalFlutterRenderer =>
      'Usar el renderizador experimental de Flutter';

  @override
  String get developerUseExperimentalFlutterRendererHint =>
      'Desactiva temporalmente UIKit para comparar VoiceOver con Flutter puro.';

  @override
  String get letterJumpSelectLetter => 'Seleccionar letra';

  @override
  String get letterJumpSelected => 'seleccionada';

  @override
  String get settingsToggleOn => 'Activado';

  @override
  String get settingsToggleOff => 'Desactivado';

  @override
  String get radioDirectoryLoading =>
      'Actualizando países e idiomas de radio...';

  @override
  String get recentRadios => 'Radios recientes';

  @override
  String get radioNextPage => 'Siguiente';

  @override
  String radioPageOf(Object current, Object total) {
    return 'Página $current de $total';
  }

  @override
  String radioPageCurrent(Object current) {
    return 'Página $current';
  }

  @override
  String get radioNoResultsWithQuery =>
      'No se encontraron radios. Prueba solo con el nombre de la emisora, sin género, o cambia idioma/país.';

  @override
  String get radioNoResultsGeneric =>
      'No se encontraron radios. Prueba con otro idioma, país o género.';

  @override
  String radioSearchRawError(Object error) {
    return 'Error en la búsqueda de radio: $error';
  }

  @override
  String get radioBrowserConnectionError =>
      'Error de conexión con Radio Browser. Inténtalo de nuevo más tarde.';

  @override
  String get documentIndexLoadingMessage =>
      'Cargando índice... Espera, por favor.';

  @override
  String get documentIndexUnavailableMessage =>
      'Índice no disponible para este EPUB.';

  @override
  String mediaCutterVolumeSummary(Object percent) {
    return 'volumen $percent%';
  }

  @override
  String mediaCutterDurationSummary(Object duration) {
    return 'duración $duration';
  }

  @override
  String get mediaCutterDurationHourOne => 'hora';

  @override
  String get mediaCutterDurationHourFew => 'horas';

  @override
  String get mediaCutterDurationHourMany => 'horas';

  @override
  String get mediaCutterDurationMinuteOne => 'minuto';

  @override
  String get mediaCutterDurationMinuteFew => 'minutos';

  @override
  String get mediaCutterDurationMinuteMany => 'minutos';

  @override
  String get mediaCutterDurationSecondOne => 'segundo';

  @override
  String get mediaCutterDurationSecondFew => 'segundos';

  @override
  String get mediaCutterDurationSecondMany => 'segundos';

  @override
  String get mediaCutterDurationAnd => 'y';

  @override
  String mediaCutterSeekStepButton(Object step) {
    return 'Ajustar el desplazamiento del archivo multimedia: $step';
  }

  @override
  String get mediaCutterSeekStepTitle =>
      'Desplazamiento del archivo multimedia';

  @override
  String mediaCutterSeekStepSelected(Object step) {
    return 'Desplazamiento del archivo multimedia ajustado a $step.';
  }

  @override
  String get mediaCutterPartEffectBackwards => 'Al revés';

  @override
  String get mediaCutterPartEffectTalkingGuitar => 'Guitarra parlante';

  @override
  String get mediaCutterPartEffectMosquito => 'Mosquito';

  @override
  String get mediaCutterPartEffectOneOfMany => 'Una voz, muchos cantantes';

  @override
  String get mediaCutterPartEffectOrganVocoder => 'Órgano parlante';

  @override
  String get mediaCutterPartEffectWarped => 'Deformado';

  @override
  String get mediaCutterPartEffectSwirling => 'Vórtice estéreo';

  @override
  String get mediaCutterPartEffectVader => 'Voz oscura cinematográfica';

  @override
  String get mediaCutterPartEffectMetallic => 'Metálico';

  @override
  String get mediaCutterPartEffectSongbird => 'Pájaro cantor';

  @override
  String get mediaCutterPartEffectExterminator => 'Exterminator';

  @override
  String get mediaCutterPartEffectRainAndThunder => 'Lluvia y truenos';

  @override
  String get mediaCutterPartEffectJungle => 'Selva';

  @override
  String get mediaCutterPartEffectCrowd => 'Multitud';

  @override
  String get mediaCutterPartEffectSlotMachines => 'Máquinas tragamonedas';

  @override
  String get mediaCutterPartEffectTraffic => 'Tráfico';

  @override
  String get mediaCutterPartEffectSpaceship => 'Nave espacial';

  @override
  String get mediaCutterPartEffectCricket => 'Grillo';

  @override
  String get mediaCutterPartEffectSiren => 'Sirena';

  @override
  String get mediaCutterPartEffectSleighBells => 'Cascabeles';

  @override
  String get mediaCutterPartEffectDj => 'DJ y scratch';

  @override
  String get mediaCutterPartEffectApplause => 'Aplausos';

  @override
  String get mediaCutterPartEffectBadMelody => 'Melodía desafinada';

  @override
  String get mediaCutterPartEffectBadHarmony => 'Armonía disonante';

  @override
  String get mediaCutterPartEffectWarmVoice => 'Voz cálida';

  @override
  String get mediaCutterPartEffectTurtle => 'Tortuga';

  @override
  String get mediaCutterPartEffectHaunting => 'Embrujado';

  @override
  String get radioPreviousPage => 'Anterior';

  @override
  String get noRecentRadios => 'No hay radios recientes.';

  @override
  String get radioBrowseByCity => 'Explorar por ciudad';

  @override
  String get radioCityInputHint => 'Introduce la ciudad...';

  @override
  String get openItem => 'Abrir';

  @override
  String get clearSearch => 'Borrar búsqueda';

  @override
  String get clearText => 'Borrar texto';

  @override
  String clearedTextAnnouncement(String value) {
    return '$value eliminado.';
  }

  @override
  String get textDeletedAnnouncement => 'Texto eliminado.';

  @override
  String get fileTypeLabel => 'Archivo';

  @override
  String get cinemaTrailerLoading => 'Cargando tráiler';

  @override
  String get cinemaNoTrailer =>
      'No hay ningún tráiler disponible para esta película';

  @override
  String get radioScheduleHours => 'Horas';

  @override
  String get radioScheduleSelectHours => 'Seleccionar las horas';

  @override
  String get radioScheduleMinutes => 'Minutos';

  @override
  String get radioScheduleSelectMinutes => 'Seleccionar los minutos';

  @override
  String radioScheduleLabeledValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String get radioScheduleStopCurrentFirst =>
      'Detén la grabación en curso antes de programar una nueva.';

  @override
  String get radioScheduleStartTime => 'Hora de inicio';

  @override
  String get radioScheduleEndTime => 'Hora de fin';

  @override
  String get radioScheduleDialogTitle => 'Programar grabación';

  @override
  String get radioScheduleOpenRequirement =>
      'La grabación programada sigue funcionando mientras navegas por otras pantallas de Sonarpad. Sonarpad debe permanecer abierto; si la aplicación se cierra o el sistema la suspende, no se garantiza el inicio de la grabación.';

  @override
  String radioScheduleStartTimeValue(Object time) {
    return 'Hora de inicio: $time';
  }

  @override
  String radioScheduleEndTimeValue(Object time) {
    return 'Hora de fin: $time';
  }

  @override
  String get radioScheduleOptionalTitle => 'Título opcional';

  @override
  String get radioScheduleTitleHint =>
      'Déjalo vacío para usar el nombre de la radio o TV';

  @override
  String get radioScheduleAction => 'Programar';

  @override
  String radioScheduledRecordingRange(Object start, Object end) {
    return 'Grabación programada: $start - $end.';
  }

  @override
  String get radioScheduledRecordingAlreadyActive =>
      'Grabación programada no iniciada: ya hay otra grabación en curso.';

  @override
  String get radioScheduledRecordingStarted => 'Grabación programada iniciada.';

  @override
  String radioScheduledRecordingError(Object error) {
    return 'Error de grabación programada: $error';
  }

  @override
  String get radioScheduledRecordingSaved => 'Grabación programada guardada.';

  @override
  String radioScheduledRecordingSaveError(Object error) {
    return 'Error al guardar la grabación programada: $error';
  }

  @override
  String get radioScheduledRecordingCancelled =>
      'Grabación programada cancelada.';

  @override
  String radioScheduledRecordingRangeWithTitle(
    Object start,
    Object end,
    Object title,
  ) {
    return 'Grabación programada: $start - $end. Título: $title.';
  }

  @override
  String get radioScheduleCancelAction => 'Cancelar grabación programada';

  @override
  String get radioLanguageTr => 'Turco';

  @override
  String get radioCountryOptionTr => 'Turquía';

  @override
  String get radioCommunityLanguageTurkish => 'Turco';

  @override
  String get simplifiedChineseLanguageName => 'Chino simplificado';

  @override
  String get chinaCountryName => 'China';

  @override
  String get technicalErrorGeneric => 'Error técnico. Inténtalo de nuevo.';

  @override
  String get onlineVideoPreparationFailed => 'No se pudo preparar el vídeo.';

  @override
  String cinemaTrailerTitle(String title) {
    return 'Tráiler: $title';
  }

  @override
  String mediaCutterExportPartProgress(int index, int total) {
    return 'Parte $index de $total';
  }

  @override
  String get mediaCutterExportFinalVerification => 'Verificación final';

  @override
  String get mediaCutterExportMergeParts => 'Unión de las partes';

  @override
  String get mediaCutterExportFileCheck => 'Comprobación del archivo';

  @override
  String get mediaCutterExportPublishing => 'Publicación';

  @override
  String get mediaCutterExportCompletion => 'Finalización';

  @override
  String get mediaCutterAddTrack => 'Añadir nueva pista';

  @override
  String get mediaCutterChooseAudioTrack => 'Elegir archivo de audio';

  @override
  String mediaCutterAddedTrackSelected(String name) {
    return 'Archivo de audio seleccionado: $name';
  }

  @override
  String get mediaCutterOriginalTrackVolume => 'Volumen de la pista original';

  @override
  String get mediaCutterNewTrackVolume => 'Volumen de la nueva pista';

  @override
  String get mediaCutterLoopNewTrack => 'Reproducir la nueva pista en bucle';

  @override
  String get mediaCutterPreviewNewTrack => 'Escuchar vista previa';

  @override
  String get mediaCutterFinalizeTrack => 'Finalizar';

  @override
  String mediaCutterAddedTrackApplied(String name) {
    return 'Nueva pista añadida: $name';
  }

  @override
  String get mediaCutterAddedTrackInvalidAudio =>
      'El archivo seleccionado no contiene una pista de audio válida.';

  @override
  String get mediaCutterAddedTrackPreviewPreparing =>
      'Preparando vista previa…';

  @override
  String get mediaCutterAddedTrackPreviewFailed =>
      'No se puede crear la vista previa.';

  @override
  String get mediaCutterMixingAddedTrack => 'Mezclando la nueva pista';

  @override
  String get podcastImportIntoMediaCutter =>
      'Importar en Cortar archivo multimedia';

  @override
  String get preserveMedia => 'Conservar contenido';

  @override
  String get preserveMediaSaving => 'Guardando el contenido…';

  @override
  String get preserveMediaSaved =>
      'Contenido guardado en Documentos de Sonarpad.';

  @override
  String get preserveMediaError => 'No se pudo conservar el contenido.';

  @override
  String get mediaProcessingCompleted => 'Procesamiento completado.';

  @override
  String get saveInSonarpadDocuments => 'Guardar en Documentos de Sonarpad';

  @override
  String get mediaCutterProcess => 'Procesar';

  @override
  String get sonarTubeGoToChannel => 'Ir al canal';

  @override
  String get sonarTubeViewComments => 'Ver comentarios';

  @override
  String get sonarTubeComments => 'Comentarios';

  @override
  String get sonarTubeNoComments => 'No hay comentarios disponibles.';

  @override
  String get sonarTubeLoadMoreComments => 'Cargar más comentarios';

  @override
  String get sonarTubeTranscribeVideo => 'Transcribir video';

  @override
  String get sonarTubeTranscript => 'Transcripción';

  @override
  String get sonarTubeNoTranscript =>
      'No hay ninguna transcripción disponible para este video.';

  @override
  String get sonarTubeCopyTranscript => 'Copiar transcripción';

  @override
  String get sonarTubeTranscriptCopied =>
      'Transcripción copiada al portapapeles';

  @override
  String get sonarTubeTranscriptSavedInDocuments =>
      'La transcripción se ha guardado en Documentos.';

  @override
  String get copyToClipboard => 'Copiar al portapapeles';

  @override
  String get textCopiedToClipboard => 'Texto copiado al portapapeles';

  @override
  String get protectDocumentWithPassword => 'Proteger con contraseña';

  @override
  String get removeDocumentPasswordProtection =>
      'Quitar protección con contraseña';

  @override
  String get documentPassword => 'Contraseña';

  @override
  String get confirmDocumentPassword => 'Confirmar contraseña';

  @override
  String get chooseDocumentPassword =>
      'Introduce una contraseña y confírmala. Se solicitará antes de abrir o compartir este documento.';

  @override
  String get enterCurrentDocumentPassword =>
      'Introduce la contraseña actual para quitar la protección.';

  @override
  String get documentPasswordRequired => 'Introduce una contraseña.';

  @override
  String get documentPasswordsDoNotMatch => 'Las contraseñas no coinciden.';

  @override
  String get incorrectDocumentPassword => 'Contraseña incorrecta.';

  @override
  String get documentPasswordProtectionEnabled =>
      'Protección con contraseña activada.';

  @override
  String get documentPasswordProtectionRemoved =>
      'Protección con contraseña eliminada.';

  @override
  String get documentPasswordRequiredTitle => 'Contraseña requerida';

  @override
  String get enterDocumentPasswordToShare =>
      'Este documento está protegido. Introduce la contraseña para continuar con la compartición.';

  @override
  String get enterDocumentPasswordToOpen =>
      'Este documento está protegido. Introduce la contraseña para abrirlo.';

  @override
  String get documentPasswordProtectedStatus => 'Protegido con contraseña';

  @override
  String get rename => 'Renombrar';

  @override
  String get renameRecording => 'Renombrar grabación';

  @override
  String get newRecordingName => 'Nuevo nombre de la grabación';

  @override
  String get recordingCannotRenameWhileInProgress =>
      'No se puede renombrar una grabación en curso.';

  @override
  String get recordingNameAlreadyExists =>
      'Ya existe una grabación con este nombre.';

  @override
  String get renameDocument => 'Renombrar documento';

  @override
  String get newDocumentName => 'Nuevo nombre del documento';

  @override
  String get documentNameAlreadyExists =>
      'Ya existe un documento con este nombre.';

  @override
  String get recordingExitPrompt =>
      'La grabación está en curso. ¿Quieres detenerla o continuar grabando?';

  @override
  String get continueRecording => 'Continuar grabando';

  @override
  String get settingsShowOnlyMultilingualEdgeVoices =>
      'Mostrar solo las voces multilingües';

  @override
  String get weatherAirQuality => 'Calidad del aire';

  @override
  String get weatherAirQualityGood => 'Buena';

  @override
  String get weatherAirQualityFair => 'Aceptable';

  @override
  String get weatherAirQualityModerate => 'Moderada';

  @override
  String get weatherAirQualityPoor => 'Mala';

  @override
  String get weatherAirQualityVeryPoor => 'Muy mala';

  @override
  String get weatherAirQualityExtremelyPoor => 'Extremadamente mala';

  @override
  String get sonarpadAudiodescriptionsTitle => 'Audiodescripciones Sonarpad';

  @override
  String get sonarpadAudiodescriptionsAll =>
      'Todas las audiodescripciones Sonarpad';

  @override
  String get sonarpadAudiodescriptionsSearchHint =>
      'Buscar una película, serie o episodio';

  @override
  String get sortBy => 'Ordenar por';

  @override
  String get sortAlphabetical => 'Alfabético';

  @override
  String get sortChronological => 'Cronológico';

  @override
  String get contentUnavailable => 'Contenido no disponible.';

  @override
  String get downloadUnavailable => 'Descarga no disponible.';

  @override
  String get sonarTubeChannelPlaylists => 'Listas de reproducción';

  @override
  String get sonarTubeChannelShorts => 'Shorts';

  @override
  String sonarTubeVideoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vídeos',
      one: '1 vídeo',
    );
    return '$_temp0';
  }

  @override
  String get sonarTubeViewDescription => 'Ver descripción';

  @override
  String get sonarTubeDescription => 'Descripción';

  @override
  String get sonarTubeNoDescription =>
      'No hay ninguna descripción disponible para este vídeo.';

  @override
  String get pyannoteTestTitle => 'Prueba móvil de pyannote';

  @override
  String get pyannoteTestInstructions =>
      'Esta prueba usa el mismo modelo ONNX de pyannote que Windows. Para la primera comparación, usa la prueba rápida de los primeros 2 minutos.';

  @override
  String get pyannoteQuickTest =>
      'Prueba rápida de pyannote: primeros 2 minutos';

  @override
  String get pyannoteFullTest => 'Prueba completa de pyannote: archivo entero';

  @override
  String get pyannoteShareArtifacts =>
      'Compartir WAV canónico y resultado JSON móvil';

  @override
  String get pyannoteInitialStatus =>
      'Elige un archivo de audio o vídeo. Para la primera comparación, usa la prueba rápida.';

  @override
  String get pyannotePreparingQuick =>
      'Preparando la prueba rápida de los primeros 2 minutos...';

  @override
  String get pyannotePreparingFull => 'Preparando la prueba completa...';

  @override
  String get pyannoteCompletedStatus =>
      'Prueba móvil completada. Comparte el WAV y el JSON y usa el mismo WAV en la prueba de Windows.';

  @override
  String get pyannoteFilesUnavailable =>
      'Los archivos de la última prueba ya no están disponibles.';

  @override
  String get pyannoteFailure => 'La prueba de pyannote ha fallado.';

  @override
  String get pyannoteShareText =>
      'Sonarpad: prueba de paridad móvil de pyannote. Usa también el WAV canónico adjunto en la prueba de Windows.';

  @override
  String get pyannoteShareSubject => 'Prueba pyannote de Sonarpad';

  @override
  String get pyannoteBenchmark10Min =>
      'Benchmark de pyannote: primeros 10 minutos';

  @override
  String get pyannoteBenchmarkPreparing =>
      'Ejecutando el benchmark de pyannote en los primeros 10 minutos...';

  @override
  String get pyannoteBenchmarkCompleted =>
      'Benchmark completado. Los resultados detallados se registraron en el log de Sonarpad.';

  @override
  String get pyannoteCandidateValidation5x10m =>
      'Validar paso 2 + margen 0,35 en cinco fragmentos de 10 minutos';

  @override
  String get pyannoteCandidateValidationPreparing =>
      'Ejecutando la validación de pyannote en cinco fragmentos de la película...';

  @override
  String get pyannoteCandidateValidationPassed =>
      'Validación completada: paso 2 + margen 0,35 superó los criterios de seguridad. Consulta el registro para más detalles.';

  @override
  String get pyannoteCandidateValidationFailed =>
      'Validación completada: paso 2 + margen 0,35 no superó todos los criterios de seguridad. Consulta el registro para más detalles.';

  @override
  String get pyannoteXnnpackBenchmark10Min =>
      'Benchmark CPU vs XNNPACK: primeros 10 minutos';

  @override
  String get pyannoteXnnpackBenchmarkPreparing =>
      'Comparando CPU y XNNPACK en los primeros 10 minutos...';

  @override
  String get pyannoteXnnpackBenchmarkCompleted =>
      'Benchmark CPU vs XNNPACK completado. Revisa el registro para ver paridad y velocidad.';

  @override
  String get audioDescriptionCreateAiTitle => 'Crear audiodescripción con IA';

  @override
  String get audioDescriptionChooseVideo => 'Elegir vídeo';

  @override
  String get audioDescriptionAiService => 'Servicio de IA';

  @override
  String get audioDescriptionUseGeminiKey => 'Usar clave API de Gemini';

  @override
  String get audioDescriptionUseSonarpadAi => 'Usar servicio Sonarpad AI';

  @override
  String get audioDescriptionGeminiApiKey => 'Clave API de Gemini';

  @override
  String get audioDescriptionGeminiModel => 'Modelo Gemini';

  @override
  String get audioDescriptionRefreshModels => 'Actualizar lista de modelos';

  @override
  String get audioDescriptionRefreshingModels => 'Actualizando modelos...';

  @override
  String get audioDescriptionSonarpadCode => 'Código personal de Sonarpad AI';

  @override
  String get audioDescriptionActivateSonarpad =>
      'Activar / verificar Sonarpad AI';

  @override
  String get audioDescriptionActivatingSonarpad => 'Activando Sonarpad AI...';

  @override
  String get audioDescriptionServerManagedModel =>
      'Gestionado por el servicio Sonarpad AI';

  @override
  String get audioDescriptionLanguage => 'Idioma de la audiodescripción';

  @override
  String get audioDescriptionCustomInstructions =>
      'Instrucciones para Gemini (opcional). Por ejemplo, describe sobre todo la ropa o utiliza un lenguaje más sencillo.';

  @override
  String get audioDescriptionDetailLevel => 'Nivel de detalle';

  @override
  String get audioDescriptionDetailConcise => 'Breve';

  @override
  String get audioDescriptionDetailNormal => 'Normal';

  @override
  String get audioDescriptionDetailDetailed => 'Detallada';

  @override
  String get audioDescriptionDetailIntensive => 'Intensiva';

  @override
  String get audioDescriptionExtendedPauses =>
      'Activar pausas extendidas cuando una descripción no cabe en un silencio';

  @override
  String get audioDescriptionRecognizeCharacters =>
      'Intentar reconocer a los personajes y usar sus nombres';

  @override
  String get audioDescriptionMp3Bitrate => 'Tasa de bits MP3';

  @override
  String get audioDescriptionSourceVolume => 'Volumen de la película';

  @override
  String get audioDescriptionSourceVolumeHint =>
      'Ajusta el volumen base de la película. Se reduce aún más de forma automática durante la audiodescripción.';

  @override
  String get audioDescriptionAudioNormal => 'Normal';

  @override
  String get audioDescriptionMixPreview => 'Escuchar prueba con película y voz';

  @override
  String get audioDescriptionMixPreviewPreparing =>
      'Preparando la prueba de audio';

  @override
  String get audioDescriptionMixPreviewStop => 'Detener prueba de audio';

  @override
  String get audioDescriptionMixPreviewPhrase =>
      'Prueba de audiodescripción con reducción automática del sonido.';

  @override
  String get audioDescriptionMixPreviewHint =>
      'Después de ajustar el volumen, comienza una breve prueba con un fragmento de la película, la voz elegida y la reducción automática del audio de la película.';

  @override
  String get audioDescriptionSaveProject =>
      'Guardar también el proyecto para editarlo más adelante';

  @override
  String get audioDescriptionCreate => 'Crear audiodescripción';

  @override
  String get audioDescriptionVoiceTesting => 'Probando voz...';

  @override
  String get audioDescriptionApiKeyRequired =>
      'Introduce una clave API de Gemini.';

  @override
  String get audioDescriptionModelsUpdated =>
      'Lista de modelos Gemini actualizada.';

  @override
  String get audioDescriptionModelsError =>
      'No se pudo actualizar la lista de modelos Gemini.';

  @override
  String get audioDescriptionSonarpadCodeRequired =>
      'Introduce tu código personal de Sonarpad AI.';

  @override
  String get audioDescriptionSonarpadActivated =>
      'Sonarpad AI está activo en este dispositivo.';

  @override
  String get audioDescriptionSonarpadActivationError =>
      'No se pudo activar o verificar Sonarpad AI.';

  @override
  String get audioDescriptionSonarpadDeviceLimitReached =>
      'Se ha alcanzado el número máximo de dispositivos asociados a este código de Sonarpad AI. Elimina un dispositivo ya asociado o contacta con el soporte.';

  @override
  String get audioDescriptionSonarpadBalance => 'Crédito de Sonarpad AI';

  @override
  String get audioDescriptionSonarpadBalanceUnavailable =>
      'Crédito no disponible.';

  @override
  String get audioDescriptionSonarpadInsufficientCredit =>
      'El crédito es insuficiente. Recarga tu clave API para seguir audiodescribiendo tus contenidos.';

  @override
  String get audioDescriptionEdgeVoiceReady =>
      'La voz Edge seleccionada está disponible.';

  @override
  String get audioDescriptionChooseVideoFirst =>
      'Primero elige un archivo de vídeo.';

  @override
  String get audioDescriptionStagePreparing => 'Preparando el vídeo...';

  @override
  String get audioDescriptionStageDialogue =>
      'Detectando diálogos con pyannote...';

  @override
  String get audioDescriptionStageVideo => 'Preparando segmentos de vídeo...';

  @override
  String get audioDescriptionStageGemini =>
      'Generando audiodescripciones con IA...';

  @override
  String get audioDescriptionStageTts => 'Creando las voces...';

  @override
  String get audioDescriptionStageMixing => 'Creando el MP3 audiodescrito...';

  @override
  String get audioDescriptionCompleted => 'Audiodescripción completada.';

  @override
  String get audioDescriptionCancelled =>
      'Creación de audiodescripción cancelada.';

  @override
  String get audioDescriptionCancelling => 'Cancelando...';

  @override
  String get audioDescriptionGenerationFailed =>
      'No se pudo crear la audiodescripción.';

  @override
  String get audioDescriptionGetGeminiKey => 'Obtener una clave API de Gemini';

  @override
  String get audioDescriptionKeepCharacterCatalog =>
      'Guardar y actualizar el catálogo de personajes: útil para una serie';

  @override
  String get audioDescriptionCharacterCatalogChoose =>
      'Elegir un catálogo de personajes guardado';

  @override
  String get audioDescriptionCharacterCatalogNew => 'Nuevo catálogo';

  @override
  String get audioDescriptionCharacterCatalogNameTitle =>
      'Catálogo de personajes';

  @override
  String get audioDescriptionCharacterCatalogNamePrompt =>
      '¿Cómo quieres llamar al catálogo de personajes?';

  @override
  String get audioDescriptionCharacterCatalogNameError =>
      'Introduce un nombre para el catálogo de personajes.';

  @override
  String get audioDescriptionCharacterCatalogSaved =>
      'Catálogo de personajes actualizado.';

  @override
  String get audioDescriptionCharacterCatalogSaveWarning =>
      'La audiodescripción se creó, pero no se pudo guardar el catálogo de personajes:';

  @override
  String get audioDescriptionRecognizeScreenText =>
      'Reconocer el texto importante en pantalla e incluirlo en la audiodescripción';

  @override
  String get audioDescriptionHighDemandTitle => 'Servicio de IA muy ocupado';

  @override
  String get audioDescriptionHighDemandMessage =>
      'El servicio de IA sigue sin estar disponible tras varios intentos. ¿Seguir esperando y reintentando?';

  @override
  String get audioDescriptionContinueWaiting => 'Seguir esperando';

  @override
  String get audioDescriptionStopGeneration => 'Detener';

  @override
  String get audioDescriptionQuotaTitle => 'Cuota de Gemini agotada';

  @override
  String get audioDescriptionQuotaMessage =>
      'El modelo Gemini actual ha agotado su cuota. Puedes elegir otro modelo, seguir esperando o detenerte.';

  @override
  String get audioDescriptionSwitchModel => 'Elegir otro modelo';

  @override
  String get audioDescriptionOverlapTitle => 'Alternativa final';

  @override
  String get audioDescriptionOverlapMessage =>
      'Ninguna descripción generada cabe de forma segura en espacios sin diálogo. ¿Quieres usar la alternativa final que puede colocar narración sobre el diálogo? Nunca se activa automáticamente.';

  @override
  String get audioDescriptionAllowOverlap => 'Usar alternativa final';

  @override
  String get audioDescriptionResumeTitle =>
      'Se encontró un trabajo de audiodescripción anterior';

  @override
  String get audioDescriptionResumeMessage =>
      'Sonarpad encontró un punto de control compatible. ¿Continuar desde el último bloque completado o reiniciar desde el principio?';

  @override
  String get audioDescriptionResume => 'Reanudar';

  @override
  String get audioDescriptionRestart => 'Reiniciar';

  @override
  String get audioDescriptionStageBriefRetry =>
      'Repitiendo el análisis con descripciones breves...';

  @override
  String get audioDescriptionBriefRetryTitle =>
      'Reintentar con descripciones breves';

  @override
  String get audioDescriptionBriefRetryMessage =>
      'Ninguna descripción generada cabe de forma segura en los espacios sin diálogo. Antes de permitir narración sobre los diálogos, ¿quieres repetir una vez el análisis con descripciones muy breves?';

  @override
  String get audioDescriptionRetryBrief => 'Reintentar en modo Breve';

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
      '¿Seguro que quieres cancelar la creación de la audiodescripción?';

  @override
  String get audioDescriptionEditProject => 'Editar proyecto existente';

  @override
  String get audioDescriptionFindProject => 'Buscar en Documentos de Sonarpad';

  @override
  String get audioDescriptionBrowseProject => 'Explorar…';

  @override
  String get audioDescriptionNoSavedProjects =>
      'No se encontraron proyectos en Documentos de Sonarpad.';

  @override
  String get audioDescriptionContinueAi => 'Continuar audiodescripción con IA';

  @override
  String get audioDescriptionNoCheckpoint =>
      'No se encontró una audiodescripción interrumpida para este vídeo. Selecciona el vídeo original utilizado anteriormente.';

  @override
  String get sonarTubeSaveFormatPrompt => 'Elige el formato de guardado';

  @override
  String get sonarTubeSaveAsMp4 => 'Guardar como MP4';

  @override
  String get sonarTubeSaveAsMp3 => 'Guardar como MP3';

  @override
  String get developerReportText => 'Texto del informe';

  @override
  String get audioDescriptionCreateVideoOutput =>
      'Guardar la audiodescripción en el vídeo';

  @override
  String get audioDescriptionLoadCharacterCatalog =>
      'Cargar catálogo de personajes';

  @override
  String get audioDescriptionImportCharacterCatalog =>
      'Importar catálogo desde un archivo';

  @override
  String get audioDescriptionCharacterCatalogLoaded =>
      'Catálogo de personajes cargado.';

  @override
  String get audioDescriptionCreateWithAi => 'Crear audiodescripción con IA';

  @override
  String get settingsHomeCustomization => 'Personalizar pantalla de inicio';

  @override
  String get settingsHomeCustomizationHint =>
      'Elige qué elementos mostrar y, sin categorías, su orden.';

  @override
  String get homeCategories => 'Categorías';

  @override
  String get homeCategoriesHint =>
      'Agrupa los elementos de la pantalla de inicio en categorías.';

  @override
  String get homeVisibleItems => 'Elementos visibles';

  @override
  String get homeReorderItems => 'Reordenar elementos';

  @override
  String get homeResetDefaults => 'Restablecer valores predeterminados';

  @override
  String get homeResetDefaultsConfirmTitle =>
      '¿Restablecer la pantalla de inicio?';

  @override
  String get homeResetDefaultsConfirmMessage =>
      'Todas las funciones disponibles volverán a mostrarse, se activarán las categorías y se eliminarán los órdenes personalizados.';

  @override
  String get homeResetDefaultsDone =>
      'La pantalla de inicio se ha restablecido a los valores predeterminados.';

  @override
  String get homeReorderTitle => 'Reordenar pantalla de inicio';

  @override
  String get homeMoveItem => 'Mover elemento';

  @override
  String get homeDigitalLibrary => 'Biblioteca digital';

  @override
  String get homeTv => 'TV';

  @override
  String get homeRaiPlay => 'RaiPlay';

  @override
  String get homeLa7Play => 'LA7 Play';

  @override
  String get homeRaiPlaySound => 'RaiPlay Sound';

  @override
  String get homeOpeningHours => 'Horarios de apertura';

  @override
  String get homeDirectory => 'Buscar lugares y negocios';

  @override
  String get treccaniTitle => 'Enciclopedia Treccani';

  @override
  String get treccaniSearchLabel => 'Buscar en la Enciclopedia Treccani';

  @override
  String get treccaniNoResults => 'No se encontraron entradas de Treccani';

  @override
  String get treccaniWholeEntry => 'Entrada completa';

  @override
  String get joinMediaTitle => 'Unir archivos multimedia';

  @override
  String get joinMediaDescription =>
      'Añade dos o más archivos de audio o vídeo, elige el orden y el formato de salida y únelos en un solo archivo.';

  @override
  String get joinMediaAddFiles => 'Añadir archivos multimedia';

  @override
  String get joinMediaLoadingFiles => 'Comprobando los archivos seleccionados…';

  @override
  String get joinMediaFilesTitle => 'Archivos para unir';

  @override
  String get joinMediaNoFiles => 'Aún no se ha añadido ningún archivo.';

  @override
  String get joinMediaVideoLabel => 'Vídeo';

  @override
  String get joinMediaAudioLabel => 'Audio';

  @override
  String get joinMediaActionsHint =>
      'Acciones disponibles: Subir, Bajar, Eliminar.';

  @override
  String get joinMediaRemove => 'Eliminar';

  @override
  String get joinMediaOutputMp4 =>
      'Formato de salida: MP4. Los archivos solo de audio usarán una pantalla negra; a los vídeos sin audio se les añadirá silencio.';

  @override
  String get joinMediaOutputMp3 => 'Formato de salida: MP3.';

  @override
  String get joinMediaJoin => 'Unir';

  @override
  String get joinMediaFileSkipped =>
      'Se omitió un archivo porque no es accesible o no contiene audio o vídeo utilizable.';

  @override
  String get joinMediaFilesAdded => 'Archivos multimedia añadidos.';

  @override
  String get joinMediaRemoved => 'Elemento eliminado.';

  @override
  String get joinMediaNeedTwoFiles => 'Añade al menos dos archivos para unir.';

  @override
  String get joinMediaProcessing => 'Uniendo archivos multimedia';

  @override
  String get joinMediaCancelled => 'Unión cancelada.';

  @override
  String get joinMediaFailed => 'No se pudieron unir los archivos multimedia.';

  @override
  String get joinMediaPreparing => 'Preparando';

  @override
  String get joinMediaNormalizing => 'Preparando archivo';

  @override
  String get joinMediaMerging => 'Uniendo archivos';

  @override
  String get joinMediaVerifying => 'Verificación final';

  @override
  String get joinMediaCompleting => 'Finalizando';

  @override
  String get joinMediaCompleted =>
      'Unión completada. Elige dónde guardar el archivo.';

  @override
  String get joinMediaFormat => 'Formato de unión';

  @override
  String get joinMediaChooseFormat => 'Elegir formato de unión';

  @override
  String get joinMediaAudioFormatHint =>
      'Con archivos solo de audio puedes elegir MP3, M4A, WAV, FLAC, OGG, OPUS, AAC, WMA o AIFF. Predeterminado: MP3.';

  @override
  String get joinMediaVideoFormatHint =>
      'Con archivos de vídeo o mixtos puedes elegir MP4, MKV, MOV, AVI, WMV, MPEG/MPG, FLV, 3GP o TS. Predeterminado: MP4.';

  @override
  String get joinMediaCancelConfirmTitle => '¿Cancelar la unión?';

  @override
  String get joinMediaCancelConfirmMessage =>
      '¿Seguro que quieres cancelar? Se detendrá el proceso FFmpeg en curso.';

  @override
  String get joinMediaKeepWorking => 'Continuar';

  @override
  String get joinMediaConfirmCancel => 'Cancelar unión';

  @override
  String get joinMediaCancelling => 'Cancelando…';

  @override
  String get selectDocuments => 'Seleccionar documentos';

  @override
  String get deleteSelectedDocumentsConfirmation =>
      '¿Eliminar definitivamente los documentos seleccionados?';

  @override
  String documentsRemovedCount(int count) {
    return 'Documentos eliminados: $count.';
  }

  @override
  String get streamReconnecting => 'Intentando reconectar…';

  @override
  String get streamPlaybackRetryMessage =>
      'El canal no se ha iniciado. Pulsa Reintentar para actualizar el enlace.';

  @override
  String get settingsMediaSpeedControl =>
      'Activar el control de velocidad de los archivos multimedia';

  @override
  String get settingsMediaSpeedControlHint =>
      'Muestra el control de velocidad para Sonartube, pódcasts y otros contenidos grabados. No se aplica a las emisiones en directo.';

  @override
  String get settingsPreferRaiAudioDescription =>
      'Preferir la audiodescripción cuando esté disponible';

  @override
  String get settingsPreferRaiAudioDescriptionHint =>
      'En los canales Rai, usa automáticamente la pista con audiodescripción cuando esté disponible. Desactiva esta opción para preferir el audio italiano normal.';

  @override
  String get mediaPlaybackSpeed => 'Velocidad de reproducción';

  @override
  String get mediaPlaybackSpeedNormal => 'Normal';

  @override
  String get mediaPlaybackSpeedUnavailable =>
      'Esta velocidad no es compatible con el contenido. Se ha restablecido la velocidad anterior.';

  @override
  String get mediaPlaybackSpeedRecoveryFailed =>
      'No se ha podido restablecer la velocidad. Vuelve a abrir el contenido para intentarlo de nuevo.';

  @override
  String mediaPlaybackSpeedChanged(String speed) {
    return 'Velocidad de reproducción: $speed';
  }

  @override
  String get routeServiceInvalidAddress => 'Dirección no válida';

  @override
  String routeServiceGeocodingNetworkError(int statusCode) {
    return 'Error de red de geocodificación: HTTP $statusCode';
  }

  @override
  String routeServiceNetworkError(int statusCode) {
    return 'Error de red de ruta: HTTP $statusCode';
  }

  @override
  String get routeServiceServerError => 'Error del servidor';

  @override
  String get routeServiceCalculationError =>
      'Error de cálculo de ruta del servidor';

  @override
  String get routeServiceUnauthorized =>
      'Cliente no autorizado. Actualiza Sonarpad o comprueba la configuración de la app.';

  @override
  String get routeServiceStartNotFound => 'Dirección de salida no encontrada';

  @override
  String get routeServiceDestinationNotFound =>
      'Dirección de llegada no encontrada';

  @override
  String get radioLanguageRo => 'Rumano';

  @override
  String get radioCountryOptionRo => 'Rumanía';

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
  String get listTimestampToday => 'hoy';

  @override
  String get listTimestampYesterday => 'ayer';

  @override
  String get listTimestampDayBeforeYesterday => 'anteayer';

  @override
  String get listTimestampTomorrow => 'mañana';

  @override
  String get listTimestampDayAfterTomorrow => 'pasado mañana';

  @override
  String get articleTitleNotFound => 'Título no encontrado';

  @override
  String get articleUnknownTitle => 'Título desconocido';

  @override
  String get articleAuthorPrefix => 'Por';

  @override
  String get audioDescriptionProjectEditorTitle =>
      'Modificar proyecto de audiodescripción';

  @override
  String get audioDescriptionProjectOpen =>
      'Abrir proyecto de audiodescripción';

  @override
  String get audioDescriptionProjectLabel => 'Project';

  @override
  String get audioDescriptionProjectChooseSource => 'Elegir vídeo original';

  @override
  String get audioDescriptionProjectSource => 'Original video';

  @override
  String get audioDescriptionProjectDescription => 'Descripción';

  @override
  String get audioDescriptionProjectDescriptionText =>
      'Texto de la descripción';

  @override
  String get audioDescriptionProjectPreviewDescription =>
      'Reproducir descripción';

  @override
  String get audioDescriptionProjectApplyText => 'Aplicar modificación';

  @override
  String get audioDescriptionProjectDeleteDescription => 'Eliminar descripción';

  @override
  String get audioDescriptionProjectDeleteConfirmation =>
      'Delete the selected description from the project?';

  @override
  String get audioDescriptionProjectCannotDeleteLast =>
      'The only description in the project cannot be deleted.';

  @override
  String get audioDescriptionProjectApplyVoice => 'Aplicar voz al proyecto';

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
  String get audioDescriptionProjectReexportMp3 => 'Volver a exportar MP3';

  @override
  String get audioDescriptionProjectExportSrt => 'Exportar como SRT';

  @override
  String get audioDescriptionProjectExportVtt => 'Exportar como VTT';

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
  String get audioDescriptionProjectWorking => 'Procesando proyecto…';

  @override
  String get audioDescriptionProjectExported => 'Proyecto exportado.';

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
  String get audioDescriptionProjectShare => 'Compartir';

  @override
  String get audioDescriptionProjectSaveDocuments =>
      'Guardar en Documentos de Sonarpad';

  @override
  String get audioDescriptionProjectSavedDocuments =>
      'Files saved in Sonarpad Documents.';

  @override
  String get audioDescriptionProjectCancel => 'Cancel';

  @override
  String get audioDescriptionProjectChooseFromFiles =>
      'Elegir vídeo desde Archivos';

  @override
  String get audioDescriptionProjectImportFromPhotos =>
      'Importar vídeo desde Fotos';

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
      'Este artículo está reservado para suscriptores.';

  @override
  String wikipediaSearchHttpError(int statusCode) {
    return 'Error de Wikipedia: $statusCode';
  }

  @override
  String wikipediaImportHttpError(int statusCode) {
    return 'Error de importación de Wikipedia: $statusCode';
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
  String get podcastCategoryAll => 'Todas las categorías';

  @override
  String get podcastCategoryArts => 'Arte';

  @override
  String get podcastCategoryBusiness => 'Negocios';

  @override
  String get podcastCategoryComedy => 'Comedia';

  @override
  String get podcastCategoryEducation => 'Educación';

  @override
  String get podcastCategoryFiction => 'Ficción';

  @override
  String get podcastCategoryGovernment => 'Gobierno';

  @override
  String get podcastCategoryHealthAndFitness => 'Salud y fitness';

  @override
  String get podcastCategoryHistory => 'Historia';

  @override
  String get podcastCategoryKidsAndFamily => 'Niños y familia';

  @override
  String get podcastCategoryLeisure => 'Ocio';

  @override
  String get podcastCategoryMusic => 'Música';

  @override
  String get podcastCategoryNews => 'Noticias';

  @override
  String get podcastCategoryReligionAndSpirituality =>
      'Religión y espiritualidad';

  @override
  String get podcastCategoryScience => 'Ciencia';

  @override
  String get podcastCategorySocietyAndCulture => 'Sociedad y cultura';

  @override
  String get podcastCategorySports => 'Deportes';

  @override
  String get podcastCategoryTechnology => 'Tecnología';

  @override
  String get podcastCategoryTrueCrime => 'True crime';

  @override
  String get podcastCategoryTvAndFilm => 'TV y cine';

  @override
  String get podcastCategoryBooks => 'Libros';

  @override
  String get podcastCategoryDesign => 'Diseño';

  @override
  String get podcastCategoryFashionAndBeauty => 'Moda y belleza';

  @override
  String get podcastCategoryFood => 'Comida';

  @override
  String get podcastCategoryPerformingArts => 'Artes escénicas';

  @override
  String get podcastCategoryVisualArts => 'Artes visuales';

  @override
  String get podcastCategoryCareers => 'Carreras';

  @override
  String get podcastCategoryEntrepreneurship => 'Emprendimiento';

  @override
  String get podcastCategoryInvesting => 'Inversión';

  @override
  String get podcastCategoryManagement => 'Gestión';

  @override
  String get podcastCategoryMarketing => 'Marketing';

  @override
  String get podcastCategoryNonProfit => 'Sin fines de lucro';

  @override
  String get podcastCategoryComedyInterviews => 'Entrevistas de comedia';

  @override
  String get podcastCategoryImprov => 'Improvisación';

  @override
  String get podcastCategoryStandUp => 'Stand-up';

  @override
  String get podcastCategoryCourses => 'Cursos';

  @override
  String get podcastCategoryHowTo => 'Cómo hacer';

  @override
  String get podcastCategoryLanguageLearning => 'Aprendizaje de idiomas';

  @override
  String get podcastCategorySelfImprovement => 'Desarrollo personal';

  @override
  String get podcastCategoryComedyFiction => 'Ficción cómica';

  @override
  String get podcastCategoryDrama => 'Drama';

  @override
  String get podcastCategoryScienceFiction => 'Ciencia ficción';

  @override
  String get podcastCategoryAlternativeHealth => 'Salud alternativa';

  @override
  String get podcastCategoryFitness => 'Fitness';

  @override
  String get podcastCategoryMedicine => 'Medicina';

  @override
  String get podcastCategoryMentalHealth => 'Salud mental';

  @override
  String get podcastCategoryNutrition => 'Nutrición';

  @override
  String get podcastCategorySexuality => 'Sexualidad';

  @override
  String get podcastCategoryEducationForKids => 'Educación para niños';

  @override
  String get podcastCategoryParenting => 'Crianza';

  @override
  String get podcastCategoryPetsAndAnimals => 'Mascotas y animales';

  @override
  String get podcastCategoryStoriesForKids => 'Cuentos para niños';

  @override
  String get podcastCategoryAnimationAndManga => 'Animación y manga';

  @override
  String get podcastCategoryAutomotive => 'Automoción';

  @override
  String get podcastCategoryAviation => 'Aviación';

  @override
  String get podcastCategoryCrafts => 'Manualidades';

  @override
  String get podcastCategoryGames => 'Juegos';

  @override
  String get podcastCategoryHobbies => 'Pasatiempos';

  @override
  String get podcastCategoryHomeAndGarden => 'Hogar y jardín';

  @override
  String get podcastCategoryVideoGames => 'Videojuegos';

  @override
  String get podcastCategoryMusicCommentary => 'Comentarios musicales';

  @override
  String get podcastCategoryMusicHistory => 'Historia de la música';

  @override
  String get podcastCategoryMusicInterviews => 'Entrevistas musicales';

  @override
  String get podcastCategoryBusinessNews => 'Noticias de negocios';

  @override
  String get podcastCategoryDailyNews => 'Noticias diarias';

  @override
  String get podcastCategoryEntertainmentNews => 'Noticias de entretenimiento';

  @override
  String get podcastCategoryNewsCommentary => 'Comentario de noticias';

  @override
  String get podcastCategoryPolitics => 'Política';

  @override
  String get podcastCategorySportsNews => 'Noticias deportivas';

  @override
  String get podcastCategoryTechNews => 'Noticias de tecnología';

  @override
  String get podcastCategoryBuddhism => 'Budismo';

  @override
  String get podcastCategoryChristianity => 'Cristianismo';

  @override
  String get podcastCategoryHinduism => 'Hinduismo';

  @override
  String get podcastCategoryIslam => 'Islam';

  @override
  String get podcastCategoryJudaism => 'Judaísmo';

  @override
  String get podcastCategoryReligion => 'Religión';

  @override
  String get podcastCategorySpirituality => 'Espiritualidad';

  @override
  String get podcastCategoryAstronomy => 'Astronomía';

  @override
  String get podcastCategoryChemistry => 'Química';

  @override
  String get podcastCategoryEarthSciences => 'Ciencias de la tierra';

  @override
  String get podcastCategoryLifeSciences => 'Ciencias de la vida';

  @override
  String get podcastCategoryMathematics => 'Matemáticas';

  @override
  String get podcastCategoryNaturalSciences => 'Ciencias naturales';

  @override
  String get podcastCategoryNature => 'Naturaleza';

  @override
  String get podcastCategoryPhysics => 'Física';

  @override
  String get podcastCategorySocialSciences => 'Ciencias sociales';

  @override
  String get podcastCategoryDocumentary => 'Documentales';

  @override
  String get podcastCategoryPersonalJournals => 'Diarios personales';

  @override
  String get podcastCategoryPhilosophy => 'Filosofía';

  @override
  String get podcastCategoryPlacesAndTravel => 'Lugares y viajes';

  @override
  String get podcastCategoryRelationships => 'Relaciones';

  @override
  String get podcastCategoryBaseball => 'Béisbol';

  @override
  String get podcastCategoryBasketball => 'Baloncesto';

  @override
  String get podcastCategoryCricket => 'Cricket';

  @override
  String get podcastCategoryFantasySports => 'Deportes fantasy';

  @override
  String get podcastCategoryFootball => 'Fútbol americano';

  @override
  String get podcastCategoryGolf => 'Golf';

  @override
  String get podcastCategoryHockey => 'Hockey';

  @override
  String get podcastCategoryRugby => 'Rugby';

  @override
  String get podcastCategoryRunning => 'Correr';

  @override
  String get podcastCategorySoccer => 'Fútbol';

  @override
  String get podcastCategorySwimming => 'Natación';

  @override
  String get podcastCategoryTennis => 'Tenis';

  @override
  String get podcastCategoryVolleyball => 'Voleibol';

  @override
  String get podcastCategoryWilderness => 'Naturaleza salvaje';

  @override
  String get podcastCategoryWrestling => 'Lucha';

  @override
  String get podcastCategoryAfterShows => 'After show';

  @override
  String get podcastCategoryFilmHistory => 'Historia del cine';

  @override
  String get podcastCategoryFilmInterviews => 'Entrevistas de cine';

  @override
  String get podcastCategoryFilmReviews => 'Críticas de cine';

  @override
  String get podcastCategoryTvReviews => 'Críticas de TV';

  @override
  String get weatherConditionClearSky => 'Cielo despejado';

  @override
  String get weatherConditionMainlyClear => 'Principalmente despejado';

  @override
  String get weatherConditionPartlyCloudy => 'Parcialmente nublado';

  @override
  String get weatherConditionOvercast => 'Cubierto';

  @override
  String get weatherConditionFog => 'Niebla';

  @override
  String get weatherConditionRimeFog => 'Niebla con escarcha';

  @override
  String get weatherConditionLightDrizzle => 'Llovizna ligera';

  @override
  String get weatherConditionModerateDrizzle => 'Llovizna moderada';

  @override
  String get weatherConditionDenseDrizzle => 'Llovizna intensa';

  @override
  String get weatherConditionLightFreezingDrizzle => 'Llovizna helada ligera';

  @override
  String get weatherConditionDenseFreezingDrizzle => 'Llovizna helada intensa';

  @override
  String get weatherConditionLightRain => 'Lluvia ligera';

  @override
  String get weatherConditionModerateRain => 'Lluvia moderada';

  @override
  String get weatherConditionHeavyRain => 'Lluvia intensa';

  @override
  String get weatherConditionLightFreezingRain => 'Lluvia helada ligera';

  @override
  String get weatherConditionHeavyFreezingRain => 'Lluvia helada intensa';

  @override
  String get weatherConditionLightSnowfall => 'Nevada ligera';

  @override
  String get weatherConditionModerateSnowfall => 'Nevada moderada';

  @override
  String get weatherConditionHeavySnowfall => 'Nevada intensa';

  @override
  String get weatherConditionSnowGrains => 'Granulos de nieve';

  @override
  String get weatherConditionLightRainShowers => 'Chubascos ligeros';

  @override
  String get weatherConditionModerateRainShowers => 'Chubascos moderados';

  @override
  String get weatherConditionViolentRainShowers => 'Chubascos violentos';

  @override
  String get weatherConditionLightSnowShowers => 'Chubascos de nieve ligeros';

  @override
  String get weatherConditionHeavySnowShowers => 'Chubascos de nieve intensos';

  @override
  String get weatherConditionThunderstorm => 'Tormenta';

  @override
  String get weatherConditionThunderstormLightHail =>
      'Tormenta con granizo ligero';

  @override
  String get weatherConditionThunderstormHeavyHail =>
      'Tormenta con granizo intenso';

  @override
  String get documentsImportFromFiles => 'Importar desde Archivos';

  @override
  String get sonarTubeOpenUrl => 'Abrir URL';

  @override
  String get sonarTubeUrlPrompt => 'Pega la URL de un vídeo de YouTube';

  @override
  String get sonarMusicAll => 'Todo';

  @override
  String get sonarMusicSong => 'Canciones';

  @override
  String get sonarMusicVideo => 'Vídeos musicales';

  @override
  String get sonarMusicAlbum => 'Álbumes';

  @override
  String get sonarMusicAllAlbums => 'Todos los álbumes';

  @override
  String get sonarMusicArtist => 'Artistas';

  @override
  String get sonarMusicPlaylist => 'Listas';

  @override
  String get sonarMusicFavorites => 'Favoritos';

  @override
  String get sonarMusicRecent => 'Recientes';

  @override
  String get sonarMusicOpen => 'Abrir URL';

  @override
  String get sonarMusicLoad => 'Cargar más';

  @override
  String get sonarMusicArtistOpen => 'Ir al artista';

  @override
  String get sonarMusicAlbumOpen => 'Ir al álbum';

  @override
  String get sonarMusicPlayAll => 'Reproducir todo';

  @override
  String get sonarMusicShare => 'Compartir';

  @override
  String get sonarMusicAdd => 'Añadir a favoritos';

  @override
  String get sonarMusicRemove => 'Quitar de favoritos';

  @override
  String get sonarMusicEmpty => 'Sin resultados';

  @override
  String get sonarMusicInvalid => 'No se puede abrir';

  @override
  String get sonarMusicDescription => 'Descripción';

  @override
  String get sonarMusicShuffle => 'Aleatorio';

  @override
  String get sonarMusicSave => 'Guardar medio';

  @override
  String get sonarMusicSuggest => 'Sugerencias';

  @override
  String get sonarMusicSearchHint => 'Canción, artista o álbum';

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
  String get cloudFilePickerLoading => 'Cargando archivo';

  @override
  String get cloudFilePickerPreparing => 'Preparando archivo de la nube…';

  @override
  String get cloudFilePickerUnknownSize => 'Cargando…';

  @override
  String get cloudFilePickerCancelling => 'Cancelando…';

  @override
  String get audioPlaybackNotificationChannelName => 'Reproducción de audio';

  @override
  String get documentExportFallbackName => 'Documento';

  @override
  String get documentExportAudiobookSuffix => 'audiolibro';

  @override
  String get convertMediaWavFloat32 => '32 bits en coma flotante';

  @override
  String get cloudFilePickerCopying => 'Copiando el archivo a Sonarpad';

  @override
  String get audioDescriptionNonverbalVocals =>
      'Permitir descripciones durante sonidos vocales no verbales';

  @override
  String get importVideoFromGallery => 'Elegir de la galería';

  @override
  String get sharedVideoOpen => 'Abrir vídeo';

  @override
  String get videoTypeUnavailable => 'No se puede abrir este tipo de vídeo.';

  @override
  String get developerReportEmailOptional =>
      'Email (opcional, para recibir respuesta)';

  @override
  String get developerReportEmailInvalid =>
      'Introduce un email válido o deja el campo vacío.';

  @override
  String get convertMediaDestination => 'Destino de los archivos convertidos';

  @override
  String get exportAskEveryTime => 'Preguntar cada vez';

  @override
  String get selectAudioTrack => 'Seleccionar pista de audio';

  @override
  String get radioSearchSongWithSonarMusic =>
      'Buscar la canción con SonarMusic';

  @override
  String get radioRecognizeSong => 'Reconocer canción';

  @override
  String get radioSongListening => 'Reconociendo la canción…';

  @override
  String get radioSongNoMatch => 'Canción no reconocida.';

  @override
  String get radioSongFailed =>
      'No se pudo identificar la canción. Inténtalo de nuevo.';

  @override
  String get castToDevice => 'Transmitir a un dispositivo';

  @override
  String get castAirPlay => 'Elegir un dispositivo AirPlay';

  @override
  String get castFormatRejected => 'Este dispositivo no admite este formato.';

  @override
  String get castNoDevices =>
      'No se encontraron dispositivos. Comprueba que usen la misma red Wi-Fi e inténtalo de nuevo.';

  @override
  String get castFailure =>
      'La transmisión falló o se perdió la conexión. Puedes continuar en este dispositivo.';

  @override
  String get castResumeHere => 'Continuar en este dispositivo';

  @override
  String get settingsShowCast =>
      'Mostrar «Transmitir a un dispositivo» en reproductores compatibles';

  @override
  String get castStop => 'Detener transmisión';

  @override
  String get settingsHideCalendarSaints =>
      'Ocultar los santos en el calendario';

  @override
  String get markdownFormat => 'Markdown (.md)';

  @override
  String get htmlFormat => 'HTML (.html)';

  @override
  String get recordingNotAdvancing =>
      'La grabación no está recibiendo datos nuevos. Comprueba la conexión y reiníciala si es necesario.';

  @override
  String get sonarTubeChannelCourses => 'Cursos';

  @override
  String get sonarTubeChannelPodcasts => 'Pódcasts';

  @override
  String get favoriteVideosLatest => 'Últimos vídeos';

  @override
  String get favoriteVideosTitle => 'Últimos vídeos de favoritos';

  @override
  String get favoriteVideosPartial =>
      'No se pudieron cargar algunos canales. Se muestran los vídeos de los demás canales.';

  @override
  String get favoritesSortAlphabetically => 'Ordenar alfabéticamente';

  @override
  String get saveMediaContent => 'Guardar contenido';

  @override
  String get saveMp4WithAudiodescription => 'MP4 con audiodescripción';

  @override
  String get audioDescriptionProjectSegment =>
      'Segmento que se volverá a analizar';

  @override
  String get audioDescriptionProjectReanalyze =>
      'Volver a analizar el segmento';

  @override
  String get audioDescriptionProjectReanalyzeConfirm =>
      '¿Volver a analizar el segmento seleccionado? Los textos actualizados sustituirán las descripciones correspondientes, conservando los tiempos guardados. Solo se añadirán nuevas descripciones en los espacios disponibles. Será necesario volver a exportar el archivo audiodescrito.';

  @override
  String get convertMediaDocumentAudiobookHint =>
      'Para convertir un documento en audiolibro, ve a Documentos → Importar desde Archivos. Después de importarlo, elige Exportar documento → Audiolibro MP3 (.mp3).';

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
      'RaiPlay no ha devuelto una dirección reproducible tras varios intentos. Es posible que el contenido no esté disponible temporalmente. Inténtalo de nuevo más tarde.';

  @override
  String get concertsTicketOneLogin =>
      'Inicia sesión con tu cuenta de TicketOne';

  @override
  String get concertsTicketOneRegister => 'Crea una nueva cuenta de TicketOne';

  @override
  String get savePdfWithoutPassword => 'Guardar PDF sin contraseña';

  @override
  String get pdfUnprotectedCopyDescription =>
      'Guarda una copia del PDF sin contraseña conservando el diseño y el contenido. El PDF original no se modifica.';

  @override
  String get onlineDictionaryTitle => 'Diccionario en línea';

  @override
  String get onlineDictionaryWord => 'Palabra:';

  @override
  String get onlineDictionaryLanguage => 'Idioma del diccionario:';

  @override
  String get onlineDictionaryDefinitions => 'Definiciones';

  @override
  String get onlineDictionarySynonyms => 'Sinónimos';

  @override
  String get onlineDictionaryNotFound => 'Palabra no encontrada.';

  @override
  String get onlineDictionaryLimited =>
      'Resultado demasiado largo. Refina la búsqueda.';

  @override
  String get onlineDictionaryTranslation =>
      'Idioma de traducción del diccionario:';

  @override
  String get onlineDictionaryNone => 'Ninguna';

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
  String get podcastRecorderTitle => 'Grabar podcast';

  @override
  String get podcastRecorderHint =>
      'Graba solo el micrófono. La música de fondo opcional se añade al terminar. Los volúmenes se aplican a toda la grabación. Usa auriculares para no grabar el lector de pantalla desde los altavoces. Activa la grabación en segundo plano para cambiar de aplicación o bloquear la pantalla; de lo contrario, se pausa. El estéreo depende del micrófono y del dispositivo.';

  @override
  String get podcastRecorderMicVolume => 'Volumen del micrófono';

  @override
  String get podcastRecorderMusicVolume => 'Volumen de la música de fondo';

  @override
  String get podcastRecorderListenToMusic =>
      'Escuchar la música de fondo durante la grabación. Usa auriculares para evitar que el micrófono capte también la música de fondo.';

  @override
  String get podcastRecorderChooseMusic => 'Elegir música de fondo (opcional)';

  @override
  String get podcastRecorderRemoveMusic => 'Quitar música de fondo';

  @override
  String get podcastRecorderReady =>
      'Grabación lista. Ajusta los volúmenes, escucha y guarda.';

  @override
  String get podcastRecorderRecovered =>
      'Grabación anterior recuperada. Puedes escucharla y guardarla.';

  @override
  String get podcastRecorderPermission =>
      'Permite el acceso al micrófono en los ajustes del dispositivo para grabar.';

  @override
  String get podcastRecorderLeave =>
      '¿Salir? La grabación se detendrá y se conservará para la próxima apertura.';

  @override
  String get podcastRecorderDiscard =>
      '¿Eliminar esta grabación? Las copias ya guardadas en Documentos se conservarán.';

  @override
  String get podcastRecorderChooseIntro => 'Elegir sintonía inicial (opcional)';

  @override
  String get podcastRecorderChooseOutro => 'Elegir sintonía final (opcional)';

  @override
  String get podcastRecorderRemoveIntro => 'Quitar sintonía inicial';

  @override
  String get podcastRecorderRemoveOutro => 'Quitar sintonía final';

  @override
  String get dutch => 'Neerlandés';

  @override
  String get newsTranslateToInterface => 'Traducir al español';

  @override
  String get newsTranslationCompleted => 'Traducción completada';

  @override
  String get newsTranslating => 'Traduciendo';

  @override
  String get newsShowOriginal => 'Mostrar artículo original';

  @override
  String get newsTranslationFailed =>
      'No se pudo traducir. Inténtalo de nuevo; el artículo original sigue disponible.';

  @override
  String get newsTranslationPartial =>
      'Traducción parcial: se produjo un error. Solo se muestran las partes ya traducidas. Puedes volver al artículo original.';

  @override
  String get translateDocument => 'Traducir documento';

  @override
  String get translationTargetLanguage => 'Idioma de destino';

  @override
  String get startTranslation => 'Iniciar traducción';

  @override
  String get documentTranslatedSuffix => 'traducido';

  @override
  String get documentTranslationPartial =>
      'Traducción parcial: un error interrumpió la traducción. El nuevo documento contiene las partes ya traducidas. El original no se ha modificado.';

  @override
  String get documentTranslationTextOnly =>
      'La traducción se guardará como un nuevo documento de texto (.txt), sin el diseño original.';

  @override
  String get translatorTitle => 'Traductor';

  @override
  String get translationSourceLanguage => 'Idioma de origen';

  @override
  String get translationDetectLanguage => 'Detectar automáticamente';

  @override
  String get translationInputText => 'Texto para traducir';

  @override
  String get translationChooseFile => 'Elegir archivo';

  @override
  String get translationResult => 'Resultado de la traducción';

  @override
  String get translationTranslatedText => 'Texto traducido';

  @override
  String get translationOriginalText => 'Texto original';

  @override
  String get translationSave => 'Guardar traducción';

  @override
  String get translationLibraryDocuments => 'Documentos · Sonarpad';

  @override
  String get sonarTubeChooseTranscriptLanguage =>
      'Elige el idioma de transcripción';

  @override
  String get sonarTubeAutomaticCaptions =>
      'Subtítulos generados automáticamente';

  @override
  String get mediaCutterSaveScope => 'Qué guardar';

  @override
  String get mediaCutterSaveAll => 'Guardar todo el archivo';

  @override
  String mediaCutterSaveOnlyPart(int part) {
    return 'Guardar solo la parte $part';
  }

  @override
  String get mediaCutterExportVideo => 'Exportar audio como vídeo';

  @override
  String get mediaCutterAudioOnly => 'Solo audio';

  @override
  String get mediaCutterBlackVideo => 'Vídeo con imagen negra';

  @override
  String get mediaCutterImageVideo => 'Vídeo con imagen elegida';

  @override
  String get mediaCutterChooseImage => 'Elegir imagen';

  @override
  String get mediaCutterGoToTime => 'Ir al tiempo…';

  @override
  String get mediaCutterTimeHint => 'Segundos, mm:ss o hh:mm:ss';

  @override
  String get mediaCutterInvalidTime =>
      'Introduce un tiempo válido dentro de la duración del archivo.';

  @override
  String get mediaCutterClearMarkers => 'Borrar marcadores';

  @override
  String get mediaCutterMarkersCleared =>
      'Marcadores borrados. Se conservan los cortes aplicados.';

  @override
  String get mediaCutterInsertMedia => 'Insertar otro archivo…';

  @override
  String get mediaCutterInsertBefore => 'Insertar antes de…';

  @override
  String get mediaCutterAtEnd => 'Al final';

  @override
  String get mediaCutterMediaInserted =>
      'Archivo insertado. Se conservan los cortes y efectos existentes.';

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
      'SonarPad no ha podido terminar de guardar los datos de sincronización en este dispositivo. Vuelve a intentarlo.';

  @override
  String get cloudSyncFailed =>
      'Sync failed. Local data is preserved. Check your connection and retry. If this device was revoked, disconnect it and connect again.';

  @override
  String get cloudSyncBadCode =>
      'Invalid or expired code. Generate a new code on the other device.';

  @override
  String get cloudSyncCollections => 'Favoritos y colecciones';

  @override
  String get cloudSyncPreferences => 'Preferencias de los módulos';

  @override
  String get sonarTubeSearchVideos => 'Vídeos';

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
  String get clearFavorites => 'Vaciar favoritos';

  @override
  String get confirmClearFavorites =>
      '¿Seguro que quieres eliminar todos los favoritos de esta sección?';

  @override
  String get clearPodcastSubscriptions => 'Eliminar todas las suscripciones';

  @override
  String get confirmClearPodcastSubscriptions =>
      '¿Seguro que quieres eliminar todas las suscripciones a podcasts? Los archivos descargados no se eliminarán.';

  @override
  String get podcastRecorderChannels => 'Canales de grabación';

  @override
  String get podcastRecorderMono => 'Mono';

  @override
  String get podcastRecorderStereo => 'Estéreo';

  @override
  String get podcastRecorderBackground => 'Seguir grabando en segundo plano';

  @override
  String get alphabeticalSortCompleted => 'Ordenación alfabética completada.';

  @override
  String get weatherDailySituation => 'Previsión del día';

  @override
  String get podcastBookmarks => 'Marcadores de podcasts';

  @override
  String get podcastNoBookmarks => 'No hay marcadores de podcasts.';

  @override
  String audioDescriptionRepairText(
    String time,
    String actual,
    String available,
  ) {
    return 'La descripción en $time dura $actual s; el espacio disponible es de $available s. ¿Quieres acortar el texto?';
  }

  @override
  String get mediaCutterAudioCutMode => 'Modo de corte de audio';

  @override
  String get mediaCutterAudioCutAuto =>
      'Automático: sin recodificar cuando sea posible';

  @override
  String get mediaCutterAudioCutPrecise => 'Corte preciso con recodificación';

  @override
  String recordingScheduleMissed(String title) {
    return 'La grabación programada de «$title» no se completó: Sonarpad se volvió a abrir después de finalizar el programa.';
  }

  @override
  String get manageAllBookmarks => 'Gestionar todos los marcadores';

  @override
  String get noSavedBookmarks => 'No hay marcadores guardados.';

  @override
  String get deleteAllBookmarks => 'Eliminar todos los marcadores';

  @override
  String get deleteAllBookmarksConfirmation =>
      '¿Eliminar todos los marcadores? No se eliminarán los documentos ni los archivos multimedia.';

  @override
  String get splitDocument => 'Dividir documento';

  @override
  String get splitMethod => 'Método de división';

  @override
  String get splitByParts => 'Dividir en partes';

  @override
  String get splitByCharacters => 'Dividir por caracteres';

  @override
  String get splitPartCount => 'Número de partes';

  @override
  String get splitCharacterCount => 'Caracteres por parte';

  @override
  String get splitCustom => 'Personalizado';

  @override
  String splitRange(int max) {
    return 'Introduce un número entre 1 y $max.';
  }

  @override
  String splitSaved(int count) {
    return 'Partes guardadas en Documentos: $count.';
  }

  @override
  String get splitMediaFile => 'Dividir archivo multimedia';

  @override
  String get la7ProtectedContentTitle => 'Contenido protegido';

  @override
  String get la7RetryInSafari => 'Volver a intentarlo en Safari';

  @override
  String get la7OpenProtectedEpisodePrompt =>
      '¿Quieres reproducir el episodio en el navegador integrado de Sonarpad? Si LA7 muestra un aviso de cookies, Sonarpad elegirá continuar sin aceptar.';
}
