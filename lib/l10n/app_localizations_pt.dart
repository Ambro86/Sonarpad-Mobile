// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get libraReadingTest => 'Testar a leitura com Libra TTS';

  @override
  String get libraReadingTestInfo =>
      'A Nina vai ler duas vezes o mesmo breve noticiário em italiano. Pode parar o teste a qualquer momento. Os tempos serão guardados no diagnóstico.';

  @override
  String get libraExportEngine =>
      'Libra TTS. Voz de qualidade gerada inteiramente no dispositivo. A geração pode demorar.';

  @override
  String get libraTtsName => 'Libra TTS';

  @override
  String get libraCpuChoose => 'Quantas threads quer usar na leitura?';

  @override
  String libraCpuResult(int threads, String seconds) {
    return '$threads threads, tempo médio de $seconds segundos';
  }

  @override
  String libraCpuApplied(int threads) {
    return 'O Libra TTS passa a usar $threads threads.';
  }

  @override
  String get libraCpuTest =>
      'Testar a velocidade do Libra TTS com diferentes números de threads';

  @override
  String get libraCpuTestDone =>
      'Teste concluído. Os tempos estão no registo que pode partilhar ao enviar o diagnóstico.';

  @override
  String get libraRemoveModel => 'Remover o modelo Libra TTS do dispositivo';

  @override
  String get libraRemoveConfirmation =>
      'Quer eliminar o modelo Libra TTS? Pode voltar a descarregá-lo quando usar uma voz Libra.';

  @override
  String get libraModelRemoved =>
      'O modelo Libra TTS foi eliminado do dispositivo.';

  @override
  String get libraModelBusy =>
      'O modelo Libra TTS está a ser utilizado. Tente novamente quando a operação terminar.';

  @override
  String get libraDownloadPrompt =>
      'Transferir as vozes Libra TTS para ler sem ligação à Internet? A transferência tem 778 MB. São necessários 3 GB de espaço livre para a instalação.';

  @override
  String get cinemaTrailerRegion =>
      'Este trailer não está disponível no seu país.';

  @override
  String get cinemaNoPlayableFormat =>
      'O YouTube não disponibiliza este trailer num formato que possa ser reproduzido.';

  @override
  String get convertMediaVideoQuality => 'Qualidade do vídeo';

  @override
  String get convertMediaOriginalQuality => 'Qualidade original';

  @override
  String sonarTubeScheduledVideoUnavailable(String schedule) {
    return '$schedule. Este vídeo ainda não está disponível.';
  }

  @override
  String get filterByLetter => 'Filtrar por letra';

  @override
  String get sonarpadAudiodescriptionsSearchLabel =>
      'Pesquisar audiodescrições do Sonarpad';

  @override
  String get goToPreviousFile => 'Ir para o ficheiro anterior';

  @override
  String get goToNextFile => 'Ir para o ficheiro seguinte';

  @override
  String get playEntireFolder => 'Reproduzir toda a pasta';

  @override
  String get resumeFolderPlayback => 'Continuar a reprodução da pasta';

  @override
  String get documentsSortByDateAdded => 'Ordenar por data de adição';

  @override
  String get documentsSortedByDateAdded =>
      'Documentos ordenados por data de adição, do mais recente para o mais antigo.';

  @override
  String get hideVideoControls => 'Ocultar controlos de vídeo';

  @override
  String get showVideoControls => 'Mostrar controlos de vídeo';

  @override
  String get audioDescriptionDialogueOverlap =>
      'Permitir audiodescrições durante diálogos e comentários';

  @override
  String get placesPhoneQuery => 'Introduza o número de telefone';

  @override
  String get placesPhoneInvalid =>
      'Introduza um número de telefone válido com indicativo.';

  @override
  String get routeDeparture => 'Partida';

  @override
  String get routeLeaveNow => 'Partir agora';

  @override
  String get routeLeaveAt => 'Partir às';

  @override
  String get routeDepartureTimeZone => 'Fuso horário da partida';

  @override
  String get placesPeopleSearch => 'Pesquisar pessoas';

  @override
  String get placesPhoneSearch => 'Pesquisar um número de telefone';

  @override
  String get cloudSyncConfirmDeletions => 'Confirmar exclusões';

  @override
  String get cloudSyncDeleteOutgoing =>
      'Excluir estes itens da nuvem e dos outros dispositivos? Escolha Não se não solicitou estas exclusões.';

  @override
  String get cloudSyncDeleteIncoming =>
      'Excluir estes itens deste dispositivo conforme a nuvem? Escolha Não se não solicitou estas exclusões.';

  @override
  String get cloudSyncDeletionPending =>
      'Remoção inesperada bloqueada. Só são propagadas eliminações solicitadas explicitamente.';

  @override
  String get cloudSyncFavoriteArticles => 'Artigos favoritos';

  @override
  String get routeTransit => 'Transportes públicos';

  @override
  String get placesCategory => 'Categoria';

  @override
  String get placesAddress => 'Morada';

  @override
  String get placesPhone => 'Telefone';

  @override
  String get placesWebsite => 'Site';

  @override
  String get placesRating => 'Classificação: %stars% de 5 estrelas';

  @override
  String get placesReviews => ' (%count% avaliações)';

  @override
  String get placesUnavailable => 'não disponível';

  @override
  String get placesStatus => 'Estado de abertura';

  @override
  String get placesHours => 'Horário de funcionamento';

  @override
  String get placesHoursMissing => 'Horário não disponível';

  @override
  String get placesToday => 'Hoje';

  @override
  String get placesTomorrow => 'Amanhã';

  @override
  String get placesRange => 'das %start% às %end%';

  @override
  String get placesNextDay => ' do dia seguinte';

  @override
  String get placesQuery => 'Introduza um local ou empresa';

  @override
  String get placesLocation => 'Cidade / Morada (opcional)';

  @override
  String get appTitle => 'Sonarpad';

  @override
  String get appLanguage => 'Idioma da app';

  @override
  String get settingsTheme => 'Tema da app';

  @override
  String get settingsThemeSystem => 'Sistema';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Escuro';

  @override
  String get settingsWeatherTemperatureUnit =>
      'Unidade de temperatura da meteorologia';

  @override
  String get weatherTemperatureCelsius => 'Celsius (°C)';

  @override
  String get weatherTemperatureFahrenheit => 'Fahrenheit (°F)';

  @override
  String get homeSemanticsLabel => 'Sonarpad, ecrã principal';

  @override
  String get settings => 'Definições';

  @override
  String get settingsHint => 'Abrir definições';

  @override
  String get info => 'Informações';

  @override
  String get infoHint => 'Abrir informações sobre a app';

  @override
  String get categoryReading => 'Leitura e documentos';

  @override
  String get categoryMedia => 'Multimédia e entretenimento';

  @override
  String get sonarTubeTitle => 'SonarTube';

  @override
  String get sonarTubeSearchLabel => 'Pesquisar vídeos, canais ou listas';

  @override
  String get sonarTubeSearchType => 'Tipo de pesquisa';

  @override
  String get sonarTubeSearchAll => 'Tudo';

  @override
  String get sonarTubeSearchPlaylists => 'Listas de reprodução';

  @override
  String get sonarTubeSearchChannels => 'Canais';

  @override
  String get calendarReminderHasTime => 'Definir um horário';

  @override
  String get sonarTubeSearchPrompt =>
      'Introduza uma pesquisa para encontrar vídeos, canais e listas.';

  @override
  String get sonarTubeNoResults => 'Nenhum vídeo encontrado.';

  @override
  String get sonarTubeLoadMore => 'Carregar mais resultados';

  @override
  String get sonarTubeVideo => 'Vídeo';

  @override
  String get sonarTubeChannel => 'Canal';

  @override
  String get sonarTubePlaylist => 'Lista de reprodução';

  @override
  String get sonarTubeLive => 'Em direto';

  @override
  String get sonarTubeResolving => 'A preparar o vídeo…';

  @override
  String get sonarTubeFavorites => 'Favoritos';

  @override
  String get sonarTubeSortVideos => 'Ordenar vídeos';

  @override
  String get sonarTubeSortNewest => 'Mais recentes';

  @override
  String get sonarTubeSortOldest => 'Mais antigos';

  @override
  String get sonarTubeSortPopular => 'Populares';

  @override
  String get sonarTubeVideoFavorites => 'Vídeos favoritos';

  @override
  String get sonarTubeChannelFavorites => 'Canais favoritos';

  @override
  String get sonarTubeNoVideoFavorites =>
      'Nenhum vídeo ou lista de reprodução favorito.';

  @override
  String get sonarTubeNoChannelFavorites => 'Nenhum canal favorito.';

  @override
  String get sonarTubeAddChannelFavorite => 'Adicionar canal aos favoritos';

  @override
  String get sonarTubeRemoveChannelFavorite => 'Remover canal dos favoritos';

  @override
  String get sonarTubeRecentVideos => 'Vídeos recentes';

  @override
  String get sonarTubeDeleteRecentVideo => 'Eliminar vídeo';

  @override
  String get sonarTubeNoRecentVideos => 'Nenhum vídeo recente.';

  @override
  String get sonarTubeConfirmClearHistory =>
      'Pretende mesmo limpar o histórico de vídeos recentes?';

  @override
  String get sonarTubeNoFavorites =>
      'Nenhum vídeo, canal ou lista de reprodução nos favoritos.';

  @override
  String get sonarTubeAddFavorite => 'Adicionar aos favoritos';

  @override
  String get sonarTubeShareVideo => 'Partilhar vídeo';

  @override
  String get sonarTubePreviousTrack => 'Ir para o vídeo anterior';

  @override
  String get sonarTubeNextTrack => 'Ir para o vídeo seguinte';

  @override
  String get sonarTubeShareChannel => 'Partilhar canal';

  @override
  String get sonarTubeSharePlaylist => 'Partilhar lista de reprodução';

  @override
  String get sonarTubeRemoveFavorite => 'Remover dos favoritos';

  @override
  String sonarTubeFavoriteAdded(String name) {
    return '$name foi adicionado aos favoritos.';
  }

  @override
  String sonarTubeFavoriteRemoved(String name) {
    return '$name foi removido dos favoritos.';
  }

  @override
  String get categoryUtilities => 'Pesquisas e utilitários';

  @override
  String get voiceDictionaryTitle => 'Dicionário de voz';

  @override
  String get voiceDictionaryAdd => 'Adicionar entradas ao dicionário';

  @override
  String get voiceDictionaryOriginalWord => 'Palavra original';

  @override
  String get voiceDictionaryReplacementWord => 'Palavra substituta';

  @override
  String get voiceDictionaryMatchCase => 'Distinguir maiúsculas e minúsculas';

  @override
  String get voiceDictionaryIgnoreCase => 'Ignorar maiúsculas e minúsculas';

  @override
  String get voiceDictionaryEntries => 'Entradas do dicionário';

  @override
  String get voiceDictionaryEmpty => 'Nenhuma entrada no dicionário.';

  @override
  String get voiceDictionaryRemove => 'Remover entrada selecionada';

  @override
  String get voiceDictionaryOriginalRequired => 'Introduza a palavra original.';

  @override
  String get convertMediaTitle => 'Converter multimédia';

  @override
  String get convertMediaInput => 'Ficheiro a converter';

  @override
  String get convertMediaOutput => 'Pasta de gravação';

  @override
  String get convertMediaImage => 'Imagem';

  @override
  String get convertMediaBrowse => 'Procurar...';

  @override
  String get convertMediaFormat => 'Formato';

  @override
  String get convertMediaBitrate => 'Bitrate (kbps)';

  @override
  String get convertMediaOggQuality => 'Qualidade (q)';

  @override
  String get convertMediaFlacCompression => 'Nível de compressão';

  @override
  String get convertMediaWavBitDepth => 'Profundidade de bits WAV';

  @override
  String get convertMediaReady => 'Pronto.';

  @override
  String get convertMediaRunning => 'A converter...';

  @override
  String get convertMediaDone => 'Conversão concluída.';

  @override
  String get convertMediaButton => 'Converter';

  @override
  String get convertMediaNoInput => 'Selecione um ficheiro para converter.';

  @override
  String get convertMediaNoOutput => 'Selecione uma pasta de gravação.';

  @override
  String get convertMediaOutputNotWritable =>
      'A pasta escolhida não está diretamente acessível. O ficheiro será guardado na pasta interna do Sonarpad; quando a conversão terminar, poderá partilhá-lo ou guardá-lo na app Ficheiros.';

  @override
  String get convertMediaNoImage => 'Selecione uma imagem para o vídeo.';

  @override
  String get convertMediaSamePath =>
      'O ficheiro convertido deve ser diferente do ficheiro de origem.';

  @override
  String get convertMediaInvalidBitrate =>
      'Introduza um bitrate válido entre 64 e 320 kbps.';

  @override
  String convertMediaFailed(Object error) {
    return 'A conversão falhou: $error';
  }

  @override
  String get donations => 'Donativos';

  @override
  String get donationsHint => 'Apoiar o desenvolvimento do Sonarpad';

  @override
  String get loading => 'A carregar';

  @override
  String get ttsVoiceLanguage => 'Idioma da voz TTS';

  @override
  String get ttsVoice => 'Voz TTS';

  @override
  String get saveSettings => 'Guardar definições';

  @override
  String get settingsSaved => 'Definições guardadas.';

  @override
  String get settingsSavedTitle => 'Definições guardadas';

  @override
  String get sonarpadCodeValidTitle => 'Código válido';

  @override
  String get sonarpadCodeValidMessage =>
      'O código Sonarpad está correto. Definições guardadas.';

  @override
  String get sonarpadCodeInvalidTitle => 'Código inválido';

  @override
  String get sonarpadCodeInvalidMessage =>
      'O código Sonarpad não é válido. Verifique se o copiou sem espaços adicionais.';

  @override
  String get streamingEditionChanges =>
      'Suporte alargado para a reprodução de áudio e vídeo em streaming.';

  @override
  String get audioCatalogChanges =>
      'Ouve audiolivros do LibriVox e conteúdos áudio do Internet Archive em streaming. Identifica músicas na rádio com o Shazam.';

  @override
  String get saveCatalogLink => 'Guardar ligação em Documentos';

  @override
  String get catalogLinkSaved => 'Ligação guardada em Documentos.';

  @override
  String get podcastEditionChanges =>
      'Crie audiodescrições com IA para os seus vídeos, identifique personagens com o TMDB e grave podcasts com o microfone. Pesquise podcasts no Apple Podcasts e no Spreaker e ouça os episódios online sem os guardar no dispositivo.';

  @override
  String get localMediaEditionDescription =>
      'Com o Sonarpad pode ler e editar documentos, ouvir textos e consultar as notícias. Pode reproduzir, converter, cortar e juntar os seus ficheiros de áudio e vídeo e retomar a reprodução a partir dos marcadores.';

  @override
  String get readingEditionDescription =>
      'Esta versão do Sonarpad permite ler e editar documentos, ouvir textos com síntese de voz e consultar notícias. A secção Multimédia e os catálogos de áudio do LibriVox e do Internet Archive ficam de fora.';

  @override
  String get infoDescription =>
      'Sonarpad é uma aplicação simples com muitas funções. Pensada para ser acessível com VoiceOver para pessoas cegas ou com deficiência visual, permite ouvir notícias, pesquisar e subscrever podcasts, importar artigos da Wikipédia, adicionar documentos à biblioteca, guardá-los e editá-los. Sonarpad é atualizado constantemente e cada função foi pensada para facilitar a vida diária.';

  @override
  String get infoAuthor => 'Autor: Ambrogio Riili';

  @override
  String get donationsIntro =>
      'Sonarpad foi criado inicialmente para responder a necessidades pessoais, mas com o tempo tornou-se uma aplicação mais completa. O seu desenvolvimento exige trabalho constante: melhorar funções, corrigir erros, explorar novas ideias e testar cuidadosamente cada função.\n\nSe o Sonarpad lhe for útil e quiser apoiar o seu desenvolvimento, pode fazer um donativo.';

  @override
  String get donationsPaypalDesc =>
      'Pode doar através do PayPal usando este link:\nhttps://www.paypal.me/ambrogio86\nPor favor, se possível, adicione \"Sonarpad\" como nota de pagamento.';

  @override
  String get donationsBankDesc =>
      'Também pode fazer um donativo por transferência bancária para a conta em nome de Ambrogio Riili.\nIBAN: IT77W0306901020100000064149\nSe possível, use uma descrição clara, por exemplo “Sonarpad”.';

  @override
  String get donationsThanks =>
      'Quem apoiar o projeto será mencionado na aplicação e no repositório GitHub, salvo se preferir ficar anónimo ou usar um pseudónimo.\n\nObrigado a Jiri Holzinger e Paola Vagata pela contribuição.\nPela tradução checa, obrigado a Radek Žalud e Jiri Holzinger.\nPela tradução espanhola, obrigado a Arturo Fernandez Rivas.\n\nUm grande agradecimento a Leonardo Graziano, Paolo Marcelli, Tiziano Ferraro e a todo o grupo Tecnologia accessibile por todo o seu apoio para melhorar, a cada dia, este maravilhoso projeto.';

  @override
  String get news => 'Notícias';

  @override
  String get newsHint => 'Abrir notícias do Google News RSS';

  @override
  String get podcasts => 'Podcasts';

  @override
  String get podcastsHint =>
      'Subscreva podcasts, reproduza ou descarregue episódios';

  @override
  String get importFromWikipedia => 'Wikipedia';

  @override
  String get wikipediaHint =>
      'Pesquisar um artigo da Wikipédia e importar o texto';

  @override
  String get newsCategoryTop => 'Destaques';

  @override
  String get settingsHomeGrouping =>
      'Agrupar os ícones da página inicial em categorias';

  @override
  String get settingsHomeGroupingHint =>
      'Se desativado, os ícones principais aparecem numa única lista sem subpastas.';

  @override
  String get newsCategoryMyCity => 'A minha cidade';

  @override
  String get newsLocalCityLabel => 'Introduza a sua cidade';

  @override
  String get newsLocalCityHint => 'Corrige a cidade usada para notícias locais';

  @override
  String get update => 'Atualizar';

  @override
  String get moveUp => 'Mover para cima';

  @override
  String get moveDown => 'Mover para baixo';

  @override
  String get hide => 'Eliminar';

  @override
  String get moveToPosition => 'Mover para a posição';

  @override
  String positionLabel(int position, String targetName) {
    return 'Posição $position: antes de $targetName';
  }

  @override
  String get positionLabelLast => 'Última posição';

  @override
  String get restoreHiddenSources => 'Restaurar fontes eliminadas';

  @override
  String get addCustomNewsSource => 'Adicionar fonte RSS personalizada';

  @override
  String get newsSourceName => 'Nome da fonte ou do site';

  @override
  String get newsSourceUrlOrSearch =>
      'URL do site, feed RSS ou palavra de pesquisa';

  @override
  String get deleteNewsSource => 'Remover';

  @override
  String get importRssSourcesFromOpml => 'Importar fontes RSS de OPML';

  @override
  String get exportRssSourcesToOpml => 'Exportar fontes RSS para OPML';

  @override
  String rssImportComplete(int count) {
    return 'Fontes RSS importadas: $count';
  }

  @override
  String rssImportError(Object error) {
    return 'Erro ao importar RSS: $error';
  }

  @override
  String get rssExportComplete => 'Fontes RSS exportadas';

  @override
  String rssExportError(Object error) {
    return 'Erro ao exportar RSS: $error';
  }

  @override
  String get articleTextSemantics => 'Texto do artigo';

  @override
  String get newsLanguage => 'Idioma das notícias';

  @override
  String get loadingNews => 'A carregar notícias';

  @override
  String error(Object error) {
    return 'Erro: $error';
  }

  @override
  String get noNewsFound => 'Nenhuma notícia encontrada';

  @override
  String get loadingArticle => 'A carregar artigo';

  @override
  String get noFullArticleFound =>
      'Artigo completo indisponível. A mostrar o resumo do feed.';

  @override
  String get italian => 'Italiano';

  @override
  String get english => 'Inglês';

  @override
  String get french => 'Francês';

  @override
  String get spanish => 'Espanhol';

  @override
  String get german => 'Alemão';

  @override
  String get newsSource => 'Fonte de notícias';

  @override
  String get article => 'Artigo';

  @override
  String get articlePreview => 'Pré-visualização do artigo';

  @override
  String get readFullArticle => 'Ler artigo completo';

  @override
  String get extractingReaderArticleText => 'A extrair texto em modo leitor...';

  @override
  String get extractingVisibleArticleText =>
      'A extrair texto visível da página...';

  @override
  String source(String source) {
    return 'Fonte: $source';
  }

  @override
  String get readyStatus => 'Pronto.';

  @override
  String get preparingEdgeTts => 'A preparar leitura Edge TTS em blocos...';

  @override
  String get noTextToRead => 'Não há texto para ler.';

  @override
  String chunkCreated(int index, int total) {
    return 'Bloco $index de $total criado. Leitura em curso...';
  }

  @override
  String playingChunk(int index, int total, int size) {
    return 'A reproduzir bloco $index de $total ($size bytes)...';
  }

  @override
  String readingFinished(int readyChunks, int totalChunks, String libraryPath) {
    return 'Leitura concluída. Blocos criados: $readyChunks/$totalChunks. Biblioteca: $libraryPath';
  }

  @override
  String get libraryNotSpecified => 'não especificada';

  @override
  String get readingStopped => 'Leitura parada.';

  @override
  String edgeTtsError(Object error) {
    return 'Erro de Edge TTS: $error';
  }

  @override
  String audioChunksReady(int readyChunks, int totalChunks) {
    return 'Blocos de áudio prontos: $readyChunks / $totalChunks';
  }

  @override
  String get readingInProgress => 'Leitura em curso...';

  @override
  String get readWithEdgeTts => 'Iniciar leitura';

  @override
  String get stopReading => 'Parar leitura';

  @override
  String get startReading => 'Iniciar leitura';

  @override
  String get resumeReading => 'Retomar leitura';

  @override
  String get pauseReading => 'Pausar leitura';

  @override
  String get openOriginalArticle => 'Abrir artigo original';

  @override
  String get searchPodcasts => 'Pesquisar podcasts';

  @override
  String get podcastName => 'Nome do podcast';

  @override
  String get podcastSearchHint =>
      'Exemplo: tecnologia, história, nome do podcast...';

  @override
  String get searchCountry => 'País da pesquisa';

  @override
  String get browsePodcastCountries => 'Explorar por país';

  @override
  String get podcastCountries => 'Países dos podcasts';

  @override
  String get podcastCategory => 'Categoria de podcast';

  @override
  String get browsePodcastCategories => 'Explorar categorias';

  @override
  String get selectedPodcastCategory => 'Categoria selecionada';

  @override
  String get selectedRecently => 'escolha recente';

  @override
  String get podcastCategories => 'Categorias de podcasts';

  @override
  String get countryItaly => 'Itália';

  @override
  String get countryUnitedStatesEnglish => 'Estados Unidos / Inglês';

  @override
  String get countryUnitedKingdom => 'Reino Unido';

  @override
  String get countrySpain => 'Espanha';

  @override
  String get countryFrance => 'França';

  @override
  String get searchInProgress => 'Pesquisa em curso...';

  @override
  String get newsReadArticles => 'Artigos lidos';

  @override
  String get weatherRecentCities => 'Cidades recentes';

  @override
  String podcastResultsFound(int count) {
    return '$count podcasts encontrados';
  }

  @override
  String podcastSearchError(Object error) {
    return 'Erro na pesquisa de podcasts: $error';
  }

  @override
  String subscribedTo(String title) {
    return 'Subscrito a $title';
  }

  @override
  String subscriptionError(Object error) {
    return 'Erro de subscrição: $error';
  }

  @override
  String podcastSubscriptionError(Object error) {
    return 'Erro de subscrição de podcast: $error';
  }

  @override
  String get searchResults => 'Resultados da pesquisa';

  @override
  String get podcastInfo => 'Informações do podcast';

  @override
  String get podcastQuickSubscribe => 'Subscrição rápida';

  @override
  String get subscribe => 'Subscrever';

  @override
  String get openPodcast => 'Abrir podcast';

  @override
  String get viewEpisodes => 'Ver episódios';

  @override
  String get podcastAuthor => 'Autor';

  @override
  String get noPodcastDescription => 'Nenhuma descrição disponível.';

  @override
  String get noPodcastResults => 'Nenhum podcast encontrado.';

  @override
  String get loadingPodcastInfo => 'A carregar informações do podcast';

  @override
  String get podcastArtwork => 'Imagem do podcast';

  @override
  String get addFeedUrlManually => 'Adicionar URL do feed RSS manualmente';

  @override
  String get podcastFeedUrl => 'URL do feed RSS do podcast';

  @override
  String get subscribeFromUrl => 'Subscrever a partir de URL';

  @override
  String get subscribedPodcasts => 'Podcasts subscritos';

  @override
  String get noSubscribedPodcasts =>
      'Não tem podcasts subscritos. Pesquise um podcast e toque num resultado para subscrever.';

  @override
  String get localAudioFiles => 'Ficheiros de áudio locais';

  @override
  String get noLocalAudioFiles => 'Nenhum ficheiro de áudio local encontrado.';

  @override
  String get importAudioFromITunes => 'Importar ficheiros de áudio locais';

  @override
  String localAudioFilesFound(int count) {
    return 'Ficheiros de áudio locais encontrados: $count';
  }

  @override
  String get importPodcastsFromFile => 'Importar podcasts de ficheiro';

  @override
  String get exportPodcastsToFile => 'Exportar podcasts para ficheiro OPML';

  @override
  String podcastImportComplete(int count) {
    return 'Podcasts importados: $count';
  }

  @override
  String podcastImportError(Object error) {
    return 'Erro ao importar podcasts: $error';
  }

  @override
  String get podcastInvalidOpmlFile =>
      'Ficheiro inválido. Selecione um ficheiro OPML ou XML.';

  @override
  String get podcastExportComplete => 'Podcasts exportados';

  @override
  String podcastExportError(Object error) {
    return 'Erro ao exportar podcasts: $error';
  }

  @override
  String get loadingEpisodes => 'A carregar episódios';

  @override
  String get noAudioEpisodesFound =>
      'Nenhum episódio de áudio encontrado no feed.';

  @override
  String get episodes => 'Episódios';

  @override
  String get episodeActions => 'Ações do episódio';

  @override
  String downloaded(String path) {
    return 'Descarregado: $path';
  }

  @override
  String episodeError(Object error) {
    return 'Erro do episódio: $error';
  }

  @override
  String get play => 'Reproduzir';

  @override
  String get pause => 'Pausar';

  @override
  String get rewind15s => 'Recuar 15s';

  @override
  String get forward15s => 'Avançar 15s';

  @override
  String get stop => 'Parar';

  @override
  String get back => 'Voltar';

  @override
  String get goToHome => 'Ir para o ecrã inicial';

  @override
  String get episodePlayer => 'Leitor de episódios';

  @override
  String nowPlayingTitle(String title) {
    return 'A reproduzir: $title';
  }

  @override
  String get loadingEpisodeAudio => 'A carregar áudio do episódio';

  @override
  String get playbackPosition => 'Posição';

  @override
  String playbackPositionValue(String position, String duration) {
    return '$position de $duration';
  }

  @override
  String get adjustVolume => 'Ajustar volume';

  @override
  String volumeValue(int percentage) {
    return 'Volume: $percentage%';
  }

  @override
  String get download => 'Descarregar';

  @override
  String get searchWikipedia => 'Pesquisar na Wikipédia';

  @override
  String get wikipediaLanguage => 'Idioma da Wikipédia';

  @override
  String get search => 'Pesquisar';

  @override
  String get wikipediaSearch => 'Pesquisa na Wikipédia';

  @override
  String get wikipediaImporting => 'Importação da Wikipédia';

  @override
  String get noWikipediaResults => 'Nenhum resultado encontrado na Wikipédia';

  @override
  String get wikipediaImportMode => 'Modo de importação';

  @override
  String get wikipediaImportWholeArticle => 'Artigo completo';

  @override
  String get documents => 'Documentos';

  @override
  String get documentsHint => 'Abrir biblioteca de documentos';

  @override
  String get documentLibrary => 'Biblioteca de documentos';

  @override
  String get addToLibrary => 'Adicionar à biblioteca';

  @override
  String get documentImportSelectionMode =>
      'Quer selecionar um documento ou vários documentos?';

  @override
  String get documentImportSingle => 'Um documento';

  @override
  String get documentImportMultiple => 'Vários documentos';

  @override
  String get noDocuments => 'Não há documentos. Adicione um ficheiro.';

  @override
  String get noDocumentsInLibrary => 'Não há documentos na biblioteca.';

  @override
  String get documentAdded => 'Documento adicionado';

  @override
  String get documentsAdded => 'Documentos adicionados';

  @override
  String get importDocumentsFromITunes =>
      'Importar documentos do iTunes / Apple Devices';

  @override
  String sharedDocumentsImportComplete(int count) {
    return 'Documentos importados do iTunes / Apple Devices: $count';
  }

  @override
  String libraryLoadError(Object error) {
    return 'Erro ao carregar a biblioteca: $error';
  }

  @override
  String fileOpenError(Object error) {
    return 'Erro ao abrir o ficheiro: $error';
  }

  @override
  String get filePathUnavailable => 'Caminho do ficheiro indisponível.';

  @override
  String fileInaccessible(String name) {
    return 'Ficheiro inacessível: $name';
  }

  @override
  String documentAddError(Object error) {
    return 'Erro ao adicionar o documento: $error';
  }

  @override
  String documentRemoveError(Object error) {
    return 'Erro ao eliminar: $error';
  }

  @override
  String get noExportableTextFound => 'Nenhum texto exportável encontrado.';

  @override
  String get modifiedDocumentNoExportableText =>
      'O documento modificado não contém texto exportável.';

  @override
  String get documentRemoved => 'Documento eliminado';

  @override
  String get folderRemoved => 'Pasta eliminada';

  @override
  String get removeFolder => 'Eliminar pasta';

  @override
  String get removeDocument => 'Eliminar documento';

  @override
  String get writeNewDocument => 'Escrever novo documento';

  @override
  String get addDocumentToLibraryHint =>
      'Adicionar documento à biblioteca. Procura os ficheiros do dispositivo e adiciona-os.';

  @override
  String get documentTypeLabel => 'Documento';

  @override
  String get documentPosition => 'Posição do documento';

  @override
  String get documentRemainingLessThanOneMinute => 'menos de 1 minuto restante';

  @override
  String documentRemainingMinutes(int minutes) {
    return 'cerca de $minutes minutos restantes';
  }

  @override
  String documentRemainingHours(int hours) {
    return 'cerca de $hours horas restantes';
  }

  @override
  String documentRemainingHoursMinutes(int hours, int minutes) {
    return 'cerca de $hours horas e $minutes minutos restantes';
  }

  @override
  String get folderTypeLabel => 'Pasta';

  @override
  String documentAddedOn(String date) {
    return 'adicionado em $date';
  }

  @override
  String documentTypeDescription(String extension) {
    return 'tipo $extension';
  }

  @override
  String get openFolderHint => 'Toque duas vezes para abrir a pasta';

  @override
  String get openDocumentHint =>
      'Toque duas vezes para abrir e ler o documento';

  @override
  String removeItem(String name) {
    return 'Eliminar $name';
  }

  @override
  String get removePodcast => 'Eliminar podcast';

  @override
  String get podcastRemoved => 'Podcast eliminado';

  @override
  String get documentPickerError => 'Erro ao abrir o ficheiro';

  @override
  String get readDocument => 'Ler documento';

  @override
  String get documentReaderTitle => 'Leitor de documentos';

  @override
  String get documentReaderEditHint =>
      'Toque num parágrafo para editá-lo. Deslize para cima ou para baixo para adicionar um marcador.';

  @override
  String get goToDocumentStart => 'Ir para o início do documento';

  @override
  String get goToDocumentEnd => 'Ir para o fim do documento';

  @override
  String get documentParagraphSelectionStartAction =>
      'Iniciar seleção de parágrafos';

  @override
  String get documentParagraphSelectionTapHint =>
      'O modo de seleção está ativo. Toque duas vezes para selecionar ou desmarcar este parágrafo.';

  @override
  String get documentParagraphSelectionStarted =>
      'O modo de seleção está ativo. Parágrafo selecionado. Toque duas vezes nos outros parágrafos para selecioná-los.';

  @override
  String documentParagraphSelectedAnnouncement(int count) {
    return 'Parágrafo selecionado. Total selecionado: $count.';
  }

  @override
  String documentParagraphDeselectedAnnouncement(int count) {
    return 'Parágrafo desmarcado. Total selecionado: $count.';
  }

  @override
  String documentParagraphSelectionCount(int count) {
    return 'Selecionados: $count';
  }

  @override
  String get documentDeleteSelectedParagraphs =>
      'Eliminar parágrafos selecionados';

  @override
  String documentDeleteSelectedParagraphsConfirmation(int count) {
    return 'Eliminar os parágrafos selecionados? Total: $count.';
  }

  @override
  String documentSelectedParagraphsDeleted(int count) {
    return 'Parágrafos eliminados: $count.';
  }

  @override
  String get documentExitParagraphSelection => 'Sair da seleção de parágrafos';

  @override
  String get documentParagraphSelectionExited => 'Modo de seleção desativado.';

  @override
  String get documentBookmarkHintSet =>
      'Deslize para cima ou para baixo para definir um marcador.';

  @override
  String get documentEditParagraphActionHint =>
      'Toque duas vezes para editar este parágrafo. ';

  @override
  String get documentBookmarkHintReplace =>
      'Deslize para cima ou para baixo para eliminar o marcador existente ou substituí-lo por este parágrafo.';

  @override
  String get documentSetBookmarkAction => 'Adicionar novo marcador';

  @override
  String get documentRemoveBookmarkAction => 'Eliminar marcador';

  @override
  String get documentReplaceBookmarkAction =>
      'Eliminar e adicionar um novo marcador';

  @override
  String get searchInDocument => 'Pesquisar no documento';

  @override
  String get documentIndex => 'Índice';

  @override
  String get documentSearchFieldLabel => 'Texto de pesquisa';

  @override
  String get documentSearchFieldHint => 'Palavra ou frase para pesquisar';

  @override
  String get documentSearchEmptyQuery =>
      'Introduza o texto que quer pesquisar.';

  @override
  String get documentSearchResultsTitle =>
      'Resultados da pesquisa no documento';

  @override
  String noDocumentSearchResults(String query) {
    return 'Não foram encontrados resultados para $query.';
  }

  @override
  String documentSearchResultParagraph(int number) {
    return 'Parágrafo $number';
  }

  @override
  String get edit => 'Editar';

  @override
  String get save => 'Guardar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get settingsReadingEngine => 'Motor de leitura';

  @override
  String get settingsEdgeTtsQuality => 'Edge TTS (alta qualidade online)';

  @override
  String get settingsSystemVoices => 'Vozes do sistema (VoiceOver / Google)';

  @override
  String get settingsNoSystemVoices => 'Não há vozes do sistema disponíveis.';

  @override
  String get settingsDefaultVoiceHint => 'Voz predefinida';

  @override
  String get settingsDefaultVoice => 'Predefinida';

  @override
  String get settingsVoiceSpeed => 'Velocidade: ';

  @override
  String get settingsVoicePitch => 'Tom: ';

  @override
  String get settingsVoiceSpeedLabel => 'Velocidade de leitura';

  @override
  String get settingsVoicePitchLabel => 'Tom';

  @override
  String get settingsTestVoice => 'Testar voz';

  @override
  String get settingsTestingVoice => 'A testar...';

  @override
  String get settingsVoiceTestText =>
      'Olá, este é um teste de leitura do Sonarpad.';

  @override
  String settingsVoiceTestError(Object error) {
    return 'Erro no teste da voz: $error';
  }

  @override
  String settingsVoiceSaveError(Object error) {
    return 'Erro ao guardar a voz TTS: $error';
  }

  @override
  String get settingsUnsavedTitle => 'Alterações não guardadas';

  @override
  String get settingsUnsavedMessage =>
      'Tem alterações não guardadas. Quer guardá-las antes de sair?';

  @override
  String get settingsExitWithoutSaving => 'Sair sem guardar';

  @override
  String get settingsSystemLanguage => 'Idioma do sistema';

  @override
  String get settingsSystemVoice => 'Voz do sistema';

  @override
  String get settingsAutoBookmark => 'Ativar marcador automático em multimédia';

  @override
  String get settingsDocumentBookmarkHint =>
      'Retome a leitura dos documentos onde parou.';

  @override
  String get manageDocumentBookmarks => 'Gerir marcadores de documentos';

  @override
  String get settingsLandscapeVideoHint =>
      'Mostrar vídeos em ecrã inteiro na horizontal.';

  @override
  String get settingsPodcastMediaSpeedHint =>
      'Mostrar o controlo de velocidade de reprodução de ficheiros multimédia.';

  @override
  String get settingsAutoBookmarkHint =>
      'O áudio ou vídeo continuará a partir do ponto onde ficou.';

  @override
  String get settingsDocumentSliderStep => 'Passo do controlo dos documentos';

  @override
  String get settingsDocumentSliderStepHint =>
      'Define quanto o controlo da posição do documento avança ou recua ao deslizar para cima ou para baixo.';

  @override
  String get settingsReadingSleepTimer =>
      'Temporizador de suspensão da leitura';

  @override
  String get settingsReadingSleepTimerOff => 'Desativado';

  @override
  String settingsReadingSleepTimerMinutes(int minutes) {
    return '$minutes minutos';
  }

  @override
  String get settingsReadingSleepTimerHint =>
      'Para automaticamente a leitura do documento atual após o tempo escolhido e guarda o ponto de paragem. A contagem recomeça sempre que inicia a leitura de um documento.';

  @override
  String get documentReadingSleepTimerStopped =>
      'Temporizador de suspensão: leitura parada e posição guardada.';

  @override
  String get settingsSeekStep => 'Passo de avanço/recuo';

  @override
  String get aiChatIntro =>
      'Sou a inteligência artificial do Sonarpad. Como posso ajudar?';

  @override
  String get meteoTitle => 'Meteorologia';

  @override
  String get weatherCity => 'Cidade';

  @override
  String get weatherCityHint => 'Exemplo: Roma';

  @override
  String get weatherCityNotFound => 'Cidade não encontrada';

  @override
  String get weatherSearchError => 'Erro durante a pesquisa';

  @override
  String get weatherToday => 'Hoje';

  @override
  String get weatherCurrentSituation => 'Situação atual';

  @override
  String get weatherTomorrow => 'Amanhã';

  @override
  String get weatherChooseDay => 'Escolher dia';

  @override
  String get tvRecordingChooseDay => 'Escolher dia';

  @override
  String get weatherCurrentTemperature => 'Temperatura atual';

  @override
  String get weatherMaxTemperature => 'Temperatura máxima';

  @override
  String get weatherMinTemperature => 'Temperatura mínima';

  @override
  String get weatherPrecipitation => 'Precipitação';

  @override
  String get weatherPrecipitationProbability => 'Probabilidade de precipitação';

  @override
  String get weatherWind => 'Vento';

  @override
  String get weatherRelativeHumidity => 'Humidade relativa';

  @override
  String get settingsSecretCode => 'Código secreto Sonarpad';

  @override
  String get settingsRequestCode => 'Solicitar código';

  @override
  String get settingsPasteCode => 'Colar código';

  @override
  String get settingsCancel => 'Cancelar';

  @override
  String get settingsSend => 'Enviar';

  @override
  String get settingsFillFieldsCode => 'Preencha todos os campos.';

  @override
  String get settingsName => 'Nome';

  @override
  String get settingsSurname => 'Apelido';

  @override
  String get settingsEmail => 'E-mail';

  @override
  String get settingsOperatingSystem => 'Sistema operativo';

  @override
  String settingsCodeRequestBody(
    String name,
    String surname,
    String email,
    String os,
  ) {
    return 'Nome: $name; Apelido: $surname; E-mail: $email; Sistema operativo: $os';
  }

  @override
  String get settingsNameOptional => 'Nome (opcional)';

  @override
  String get settingsMessageOptional => 'Mensagem (opcional)';

  @override
  String get settingsVerifyCodeAndSave => 'A verificar e guardar...';

  @override
  String get settingsViewSysLog => 'Ver registo do sistema';

  @override
  String settingsMailOpenError(Object error) {
    return 'Erro ao abrir o e-mail: $error';
  }

  @override
  String get ok => 'OK';

  @override
  String get yes => 'Sim';

  @override
  String get no => 'Não';

  @override
  String get invia => 'Enviar';

  @override
  String get saveArticle => 'Guardar artigo';

  @override
  String get shareArticle => 'Partilhar artigo';

  @override
  String get shareArticleAsTxt => 'Partilhar artigo como TXT';

  @override
  String get articleSavedSuccess => 'Artigo guardado em Documentos';

  @override
  String get annulla => 'Cancelar';

  @override
  String get compilaTuttiICampiPerRichiedereIlCodice =>
      'Preencha todos os campos para solicitar o código.';

  @override
  String get selectFolder => 'Selecionar pasta';

  @override
  String get shareOriginalFile => 'Partilhar ficheiro original';

  @override
  String get exportDocument => 'Exportar documento';

  @override
  String get exportFolderZip => 'Exportar pasta como ZIP';

  @override
  String get exportFormatPrompt => 'Em que formato quer exportar o documento?';

  @override
  String get textFormat => 'Texto (.txt)';

  @override
  String get pdfFormat => 'PDF (.pdf)';

  @override
  String get docxFormat => 'DOCX (.docx)';

  @override
  String get epubFormat => 'EPUB (.epub)';

  @override
  String get exportError => 'Erro de exportação';

  @override
  String get newFolder => 'Nova pasta';

  @override
  String get folderNameHint => 'Nome da pasta';

  @override
  String get create => 'Criar';

  @override
  String get createNewFolder => 'Criar nova pasta';

  @override
  String get importExternalSources => 'Importar de fontes externas';

  @override
  String get importExternalSourcesTitle => 'Fontes externas';

  @override
  String get importFromDropbox => 'Importar documentos do Dropbox';

  @override
  String get importFromProjectGutenberg => 'Importar do Project Gutenberg';

  @override
  String get projectGutenbergImportUnavailable =>
      'A importação do Project Gutenberg ainda não está disponível.';

  @override
  String get importFromInternetArchive => 'Importar do Internet Archive';

  @override
  String get internetArchiveTitle => 'Internet Archive';

  @override
  String get internetArchiveSearchLabel => 'Pesquisar áudio';

  @override
  String get internetArchiveSourceLabel => 'Fonte';

  @override
  String get internetArchiveOldTimeRadio => 'Rádio antigua';

  @override
  String get internetArchiveSpeeches => 'Discursos históricos';

  @override
  String get internetArchiveLiveMusic => 'Live Music Archive';

  @override
  String get internetArchiveNoItemsFound => 'Nenhum áudio encontrado.';

  @override
  String get saveAudioInDocuments => 'Guardar áudio em Documentos';

  @override
  String get audioSavedInDocuments => 'Áudio guardado em Documentos.';

  @override
  String get noAudioTracksAvailable => 'Não há faixas de áudio disponíveis.';

  @override
  String get importFromLibriVox => 'Importar do LibriVox';

  @override
  String get gutenbergSearchLabel => 'Pesquisar livro ou autor';

  @override
  String get sourceLanguageLabel => 'Idioma';

  @override
  String get noGutenbergBooksFound => 'Nenhum livro encontrado.';

  @override
  String get loadMore => 'Carregar mais';

  @override
  String sourceLanguageValue(String language) {
    return 'Idioma: $language';
  }

  @override
  String get gutenbergImportAndRead => 'Importar e ler';

  @override
  String get gutenbergImporting => 'A importar...';

  @override
  String get librivoxSearchLabel => 'Pesquisar audiolivro';

  @override
  String get noLibrivoxAudiobooksFound => 'Nenhum audiolivro encontrado.';

  @override
  String get librivoxAudiobookSaved => 'Audiolivro guardado em Documentos.';

  @override
  String get librivoxSaveAudiobook => 'Guardar audiolivro em Documentos';

  @override
  String get librivoxSaving => 'A guardar...';

  @override
  String get librivoxNoAudioTracks => 'Não há faixas de áudio disponíveis.';

  @override
  String get librivoxNotTextExportable =>
      'Os audiolivros do LibriVox não podem ser exportados como texto.';

  @override
  String sourceDurationValue(String duration) {
    return 'Duração: $duration';
  }

  @override
  String get importFromPoetryDb => 'Importar do PoetryDB';

  @override
  String get poetryDbSearchLabel => 'Pesquisar poema';

  @override
  String get poetryDbSearchBy => 'Pesquisar por';

  @override
  String get poetryDbSearchByTitle => 'Título';

  @override
  String get poetryDbSearchByAuthor => 'Autor';

  @override
  String get poetryDbNoPoemsFound => 'Nenhum poema encontrado.';

  @override
  String poetryDbLineCount(int count) {
    return '$count versos';
  }

  @override
  String get moveDocument => 'Mover documento';

  @override
  String get documentMoved => 'Movido com sucesso';

  @override
  String get outOfFolder => 'Fora da pasta';

  @override
  String get moveToAnotherFolder => 'Mover para outra pasta...';

  @override
  String get ttsError => 'Erro de síntese de voz';

  @override
  String get editParagraph => 'Editar parágrafo';

  @override
  String get editParagraphTextField => 'Campo de texto para editar o parágrafo';

  @override
  String get editParagraphHint => 'Editar o texto do parágrafo';

  @override
  String get applyAndSave => 'Aplicar e guardar';

  @override
  String get textEditedAndSaved =>
      'Texto editado e guardado no documento atual.';

  @override
  String get saveError => 'Erro ao guardar';

  @override
  String get docSavedInLibrary => 'Documento guardado na biblioteca';

  @override
  String get saveInLibrary => 'Guardar na biblioteca';

  @override
  String get documentTextLabel => 'Texto do documento';

  @override
  String get modifiedInSonarpad => 'Modificado no Sonarpad';

  @override
  String get noTextAvailableForDocument =>
      'Não há texto disponível para este documento.';

  @override
  String bookmarkSet(int index) {
    return 'Marcador definido no parágrafo $index.';
  }

  @override
  String get bookmarkRemoved => 'Marcador eliminado.';

  @override
  String get docEmpty => 'O documento está vazio';

  @override
  String get docSavedSuccessfully => 'Documento guardado com sucesso!';

  @override
  String get writeDocument => 'Escrever documento';

  @override
  String get documentTitleOptional => 'Título (opcional)';

  @override
  String get documentTitleHint => 'Exemplo: Notas de compra';

  @override
  String get documentTextField => 'Texto do documento';

  @override
  String get documentTextHint => 'Comece a escrever aqui...';

  @override
  String get newDocumentDefaultName => 'Novo_Documento';

  @override
  String get saving => 'A guardar...';

  @override
  String get saveDocument => 'Guardar documento';

  @override
  String get addRssSource => 'Adicionar fonte RSS';

  @override
  String get add => 'Adicionar';

  @override
  String get errorPrefix => 'Erro';

  @override
  String versionBuild(String version, String buildNumber) {
    return 'Versão $version (Build $buildNumber)';
  }

  @override
  String get whatIsNew => 'Novidades';

  @override
  String whatIsNewInVersion(String version) {
    return 'Novidades da versão $version';
  }

  @override
  String changelogLoadError(Object error) {
    return 'Erro ao carregar as novidades: $error';
  }

  @override
  String get visitSonarpadSite => 'Visitar o site do Sonarpad';

  @override
  String visitSonarpadSiteWithUrl(String url) {
    return 'Visitar o site do Sonarpad: $url';
  }

  @override
  String get nowPlaying => 'A reproduzir';

  @override
  String openImportedDocument(String name) {
    return 'Quer abrir «$name»?';
  }

  @override
  String get fileImported => 'Ficheiro importado';

  @override
  String importZipError(Object error) {
    return 'Erro ao importar ZIP: $error';
  }

  @override
  String get dropboxLoginPrompt =>
      'Inicie sessão no Dropbox para importar os seus documentos.';

  @override
  String get loginToDropbox => 'Iniciar sessão no Dropbox';

  @override
  String get logoutFromDropbox => 'Terminar sessão';

  @override
  String get dropboxLoginFailed => 'Início de sessão falhado ou cancelado';

  @override
  String dropboxLoadFolderError(Object error) {
    return 'Erro ao carregar a pasta: $error';
  }

  @override
  String dropboxImportError(Object error) {
    return 'Erro de importação: $error';
  }

  @override
  String get retry => 'Tentar novamente';

  @override
  String get goBack => '.. Voltar';

  @override
  String get noSupportedFilesInFolder =>
      'Não há ficheiros compatíveis nesta pasta.';

  @override
  String get articleNotFound => 'Artigo não encontrado.';

  @override
  String get errorOpening => 'Erro ao abrir';

  @override
  String get recentSearches => 'Pesquisas recentes';

  @override
  String get recentArticles => 'Artigos recentes';

  @override
  String get clearHistory => 'Limpar histórico';

  @override
  String get confirmClearHistory =>
      'Quer mesmo limpar todas as pesquisas recentes?';

  @override
  String get clear => 'Limpar';

  @override
  String get noRecentSearches => 'Não há pesquisas recentes.';

  @override
  String get logCopiedToClipboard =>
      'Registo copiado para a área de transferência';

  @override
  String get logCleared => 'Log limpo';

  @override
  String get parafarmacoDetailReadyAnnouncement =>
      'Ficha do produto carregada. Deslize para a direita para escolher as secções.';

  @override
  String get systemLog => 'Registo do sistema';

  @override
  String get clearSystemLog => 'Limpar registo';

  @override
  String get copySystemLog => 'Copiar registo';

  @override
  String get sendLogToDeveloper => 'Enviar relato';

  @override
  String get developerLogNameOptional => 'Nome (opcional)';

  @override
  String get developerLogSend => 'Enviar';

  @override
  String get developerLogSending => 'A enviar o relato...';

  @override
  String get developerLogSent => 'Relato enviado ao programador.';

  @override
  String get developerLogSendFailed =>
      'Não foi possível enviar o relato. Tente novamente mais tarde.';

  @override
  String get donateWithPaypal => 'Doar com PayPal';

  @override
  String get bankTransferTitle => 'Transferência bancária';

  @override
  String get enableVideo => 'Ativar vídeo';

  @override
  String get calendar => 'Calendário';

  @override
  String get calendarHint =>
      'Abrir o calendário com santos, feriados e lembretes';

  @override
  String get saintOfTheDay => 'Santo do dia';

  @override
  String get quoteOfTheDay => 'Citação do dia';

  @override
  String get reminders => 'Lembretes';

  @override
  String get addReminder => 'Adicionar lembrete';

  @override
  String get removeReminder => 'Remover lembrete';

  @override
  String get noReminders => 'Sem lembretes';

  @override
  String get writeReminder => 'Escreva o seu lembrete aqui...';

  @override
  String get saveReminder => 'Guardar';

  @override
  String get cancelReminder => 'Cancelar';

  @override
  String get backToToday => 'Voltar a hoje';

  @override
  String get calendarToday => 'Hoje';

  @override
  String get calendarTomorrow => 'Amanhã';

  @override
  String get calendarYesterday => 'Ontem';

  @override
  String get share => 'Partilhar';

  @override
  String get shareCalendarDayOptions => 'Opções de partilha';

  @override
  String get shareCalendarDayOnly => 'Partilhar apenas o dia';

  @override
  String get shareCalendarDayWithReminder => 'Partilhar dia e lembrete';

  @override
  String get listenToAll => 'Ouvir tudo';

  @override
  String reminderSaved(int count) {
    return '$count lembretes';
  }

  @override
  String get audiodescriptionTitle => 'Audiodescrições';

  @override
  String get audiodescriptionRecent => 'Recentes';

  @override
  String get audiodescriptionAll => 'Todas as audiodescrições';

  @override
  String get audiodescriptionFilm => 'Filmes';

  @override
  String get audiodescriptionSearch => 'Pesquisar audiodescrições da Rai';

  @override
  String get audiodescriptionLoading => 'A carregar...';

  @override
  String get audiodescriptionError => 'Erro ao carregar o catálogo';

  @override
  String get audiodescriptionEmpty => 'Nenhum item encontrado';

  @override
  String get radio => 'Rádio';

  @override
  String get radioHint =>
      'Procura estações de rádio, escuta transmissões e gere favoritos';

  @override
  String get radioTitle => 'Estações de rádio de todo o mundo';

  @override
  String get radioFavoritesButton => 'Estações favoritas';

  @override
  String get radioNoFavorites => 'Não há estações favoritas.';

  @override
  String get radioSearchText => 'Pesquisar estações';

  @override
  String get radioSearchHint => 'Nome da estação ou cidade...';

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
  String get radioActiveFilters => 'Filtros ativos';

  @override
  String get radioResetFilters => 'Repor filtros';

  @override
  String get radioFiltersReset => 'Filtros repostos.';

  @override
  String get radioCity => 'Cidade';

  @override
  String get radioSearch => 'Pesquisar';

  @override
  String get radioSearching => 'A carregar rádios...';

  @override
  String get radioSearchResults => 'Resultados de rádio';

  @override
  String get radioNoResults => 'Nenhuma rádio encontrada.';

  @override
  String radioResultsFound(int count) {
    return '$count estações encontradas';
  }

  @override
  String radioSearchError(Object error) {
    return 'Erro na pesquisa de rádio: $error';
  }

  @override
  String radioNowPlaying(String name) {
    return 'A reproduzir $name';
  }

  @override
  String radioPlayError(Object error) {
    return 'Erro na transmissão de rádio: $error';
  }

  @override
  String get radioAddFavorite => 'Adicionar a favoritos';

  @override
  String get radioRemoveFavorite => 'Remover dos favoritos';

  @override
  String radioFavoriteAdded(String name) {
    return '$name adicionada aos favoritos.';
  }

  @override
  String radioFavoriteRemoved(String name) {
    return '$name removida dos favoritos.';
  }

  @override
  String get tvSearchFieldLabel => 'Pesquisar canais de TV';

  @override
  String get tvSearchFieldHint => 'Nome do canal...';

  @override
  String get tvSearchButton => 'Pesquisar';

  @override
  String get tvSearchResults => 'Resultados de canais de TV';

  @override
  String get tvSearchEmptyQuery =>
      'Introduza o nome de um canal de TV para pesquisar.';

  @override
  String tvSearchNoResults(String query) {
    return 'Nenhum canal de TV encontrado para $query.';
  }

  @override
  String get tvOpenChannelHint => 'Toque para reproduzir o canal de TV';

  @override
  String tvNowOnAir(String title) {
    return 'No ar agora: $title';
  }

  @override
  String get radioAddCommunity => 'Adicionar rádio à comunidade Sonarpad';

  @override
  String get radioAddName => 'Nome da rádio';

  @override
  String get radioAddUrl => 'Endereço da transmissão';

  @override
  String get radioAddSubmit => 'Verificar e adicionar';

  @override
  String get radioAddMissingFields =>
      'Introduza o nome da rádio e o endereço da transmissão.';

  @override
  String get radioCommunityAdded =>
      'Rádio adicionada com sucesso à comunidade Sonarpad.';

  @override
  String radioCommunityAddError(Object error) {
    return 'Erro ao adicionar a rádio: $error';
  }

  @override
  String get radioPlay => 'Reproduzir';

  @override
  String get tvPreviousChannel => 'Canal anterior';

  @override
  String get tvNextChannel => 'Canal seguinte';

  @override
  String get tvPlayLive => 'Reproduzir emissão em direto';

  @override
  String get playAndRecord => 'Reproduzir e gravar';

  @override
  String get startRecording => 'Iniciar gravação';

  @override
  String get pauseRecording => 'Pausar gravação';

  @override
  String get resumeRecording => 'Retomar gravação';

  @override
  String get stopRecording => 'Parar gravação';

  @override
  String get recordings => 'Gravações';

  @override
  String get recordingInProgressStatus => 'Gravação em curso';

  @override
  String get scheduledRecordingInProgressStatus =>
      'Gravação programada em curso';

  @override
  String scheduledRecordingPendingStatus(Object dateTime) {
    return 'Programada para $dateTime';
  }

  @override
  String recordingCannotOpenBeforeScheduledStart(Object dateTime) {
    return 'Esta gravação ainda não começou. Começará em $dateTime.';
  }

  @override
  String get recordingCannotOpenWhileInProgress =>
      'Não é possível abrir esta gravação porque ainda está em curso.';

  @override
  String get blindLibrarySearchCatalog => 'Pesquisar no catálogo';

  @override
  String get selectRecordings => 'Selecionar gravações';

  @override
  String get selectAll => 'Selecionar tudo';

  @override
  String get deselectAll => 'Desmarcar tudo';

  @override
  String selectionActionCount(String action, int count) {
    return '$action ($count)';
  }

  @override
  String deleteRecordingsConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminar permanentemente $count gravações?',
      one: 'Eliminar permanentemente uma gravação?',
    );
    return '$_temp0';
  }

  @override
  String get recordingDeleted => 'Gravação eliminada.';

  @override
  String get recordingsDeleted => 'Gravações eliminadas.';

  @override
  String get noRecordings => 'Nenhuma gravação.';

  @override
  String get recordingStarted => 'Gravação iniciada.';

  @override
  String recordingSaved(Object path) {
    return 'Gravação guardada: $path';
  }

  @override
  String recordingError(Object error) {
    return 'Erro de gravação: $error';
  }

  @override
  String get routeTitle => 'Percursos';

  @override
  String get routeFrom => 'De';

  @override
  String get routeTo => 'A';

  @override
  String get routeCountry => 'País';

  @override
  String get routeCountryItaly => 'Itália';

  @override
  String get routeCountryFrance => 'França';

  @override
  String get routeCountrySpain => 'Espanha';

  @override
  String get routeCountryCzechRepublic => 'Chéquia';

  @override
  String get routeVehicle => 'Meio de transporte';

  @override
  String get routeType => 'Tipo';

  @override
  String get routeIncludeMunicipalities => 'Incluir os municípios atravessados';

  @override
  String get routeWalking => 'A pé';

  @override
  String get routeCycling => 'De bicicleta';

  @override
  String get routeDriving => 'De carro';

  @override
  String get routeWheelchair => 'Em cadeira de rodas';

  @override
  String get routeFastest => 'Mais rápido';

  @override
  String get routeShortest => 'Mais curto';

  @override
  String get routeCalculate => 'Calcular percurso';

  @override
  String get routeCalculating => 'A calcular...';

  @override
  String get routeChooseFrom => 'Escolher ponto de partida';

  @override
  String get routeChooseTo => 'Escolher destino';

  @override
  String get routeCancel => 'Cancelar';

  @override
  String get routeErrorMissingFields =>
      'Introduza o ponto de partida e o destino';

  @override
  String get routeErrorFromNotFound =>
      'Nenhum resultado encontrado para o endereço de partida';

  @override
  String get routeErrorToNotFound =>
      'Nenhum resultado encontrado para o endereço de destino';

  @override
  String get routeResultsTitle => 'Percursos disponíveis';

  @override
  String get routeDistance => 'Distância';

  @override
  String get routeDuration => 'Duração';

  @override
  String get routeNavigation => 'Detalhes de navegação';

  @override
  String get routeStartMunicipality => 'Município de partida';

  @override
  String get routeEnterMunicipality => 'Entra no município de';

  @override
  String routeError(Object error) {
    return 'Erro: $error';
  }

  @override
  String get radioLanguageIt => 'Italiano';

  @override
  String get radioLanguageEn => 'Inglês';

  @override
  String get radioLanguageDe => 'Alemão';

  @override
  String get radioLanguageCountryCh => 'Suíça';

  @override
  String get radioLanguageEs => 'Espanhol';

  @override
  String get radioLanguagePt => 'Português';

  @override
  String get radioLanguageSv => 'Sueco';

  @override
  String get radioLanguageVi => 'Vietnamita';

  @override
  String get radioLanguageCs => 'Checo';

  @override
  String get radioLanguagePl => 'Polaco';

  @override
  String get radioLanguageFr => 'Francês';

  @override
  String get radioLanguageSr => 'Sérvio';

  @override
  String get radioLanguageUk => 'Ucraniano';

  @override
  String get radioLanguageHi => 'Hindi';

  @override
  String get radioLanguageLt => 'Lituano';

  @override
  String get radioLanguageRu => 'Russo';

  @override
  String get radioLanguageZh => 'Chinês';

  @override
  String get radioCountryOptionIt => 'Itália';

  @override
  String get radioCountryOptionUs => 'Estados Unidos';

  @override
  String get radioCountryOptionGb => 'Reino Unido';

  @override
  String get radioCountryOptionFr => 'França';

  @override
  String get radioCountryOptionEs => 'Espanha';

  @override
  String get radioCountryOptionDe => 'Alemanha';

  @override
  String get radioCountryOptionCh => 'Suíça';

  @override
  String get radioCountryOptionAt => 'Áustria';

  @override
  String get radioCountryOptionBe => 'Bélgica';

  @override
  String get radioCountryOptionNl => 'Países Baixos';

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
  String get radioCountryOptionAu => 'Austrália';

  @override
  String get radioCountryOptionIe => 'Irlanda';

  @override
  String get radioCountryOptionSe => 'Suécia';

  @override
  String get radioCountryOptionPl => 'Polónia';

  @override
  String get radioCountryOptionJp => 'Japão';

  @override
  String get radioGenreOptionAll => 'Todos os géneros';

  @override
  String get radioGenreOptionNews => 'Notícias';

  @override
  String get radioGenreOptionMusic => 'Música';

  @override
  String get radioGenreOptionSport => 'Desporto';

  @override
  String get radioGenreOptionTalk => 'Conversas e análises';

  @override
  String get radioGenreOptionPop => 'Pop';

  @override
  String get radioGenreOptionRock => 'Rock';

  @override
  String get radioGenreOptionClassical => 'Clássica';

  @override
  String get radioGenreOptionJazz => 'Jazz';

  @override
  String get radioGenreOptionDance => 'Dance';

  @override
  String get radioGenreOptionBlues => 'Blues';

  @override
  String get radioGenreOptionCountry => 'Country';

  @override
  String get radioGenreOptionHiphop => 'Hip hop';

  @override
  String get radioGenreOptionElectronic => 'Eletrónica';

  @override
  String get radioGenreOptionLatin => 'Latina';

  @override
  String get radioGenreOptionReggae => 'Reggae';

  @override
  String get radioGenreOptionMetal => 'Metal';

  @override
  String get radioGenreOptionFolk => 'Folk';

  @override
  String get radioGenreOptionReligion => 'Religião';

  @override
  String get radioGenreOptionLocal => 'Local';

  @override
  String get radioGenreOptionCulture => 'Cultura';

  @override
  String get radioGenreOptionOldies => 'Anos 70 / 80 / 90';

  @override
  String get radioGenreOptionKids => 'Infantil';

  @override
  String get radioGenreOptionAmbient => 'Ambient';

  @override
  String get radioCommunityLanguageItalian => 'Italiano';

  @override
  String get radioCommunityLanguageEnglish => 'Inglês';

  @override
  String get radioCommunityLanguageSpanish => 'Espanhol';

  @override
  String get radioCommunityLanguageFrench => 'Francês';

  @override
  String get radioCommunityLanguageGerman => 'Alemão';

  @override
  String get radioCommunityLanguagePortuguese => 'Português';

  @override
  String get radioCommunityLanguageSwedish => 'Sueco';

  @override
  String get radioCommunityLanguageVietnamese => 'Vietnamita';

  @override
  String get radioCommunityLanguageCzech => 'Checo';

  @override
  String get radioCommunityLanguagePolish => 'Polaco';

  @override
  String get radioCommunityLanguageSerbian => 'Sérvio';

  @override
  String get radioCommunityLanguageUkrainian => 'Ucraniano';

  @override
  String get radioCommunityLanguageLithuanian => 'Lituano';

  @override
  String get radioCommunityLanguageRussian => 'Russo';

  @override
  String get radioCommunityLanguageChinese => 'Chinês';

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
  String get cinemaTitle => 'Filmes no cinema';

  @override
  String get cinemaNoMovies => 'Nenhum filme encontrado neste momento.';

  @override
  String get cinemaError => 'Erro ao carregar filmes.';

  @override
  String cinemaReleased(String date) {
    return 'Estreia: $date';
  }

  @override
  String get cinemaOverviewLabel => 'Sinopse:';

  @override
  String get cinemaUpcomingReleases => 'Próximas estreias';

  @override
  String cinemaWillRelease(String date) {
    return 'Estreará em: $date';
  }

  @override
  String get cinemaOpenTrailer => 'Abrir trailer';

  @override
  String get concertsArtist => 'Artista, equipa ou evento';

  @override
  String get concertsAllCities =>
      'Deixe vazio para todas as cidades do catálogo';

  @override
  String get concertsDates => 'Filtrar por datas';

  @override
  String get concertsFrom => 'De';

  @override
  String get concertsTo => 'Até';

  @override
  String get concertsDay => 'Dia';

  @override
  String get concertsMonth => 'Mês';

  @override
  String get concertsYear => 'Ano';

  @override
  String get concertsQueryRequired =>
      'Para pesquisar todos os eventos deste catálogo, indique uma cidade ou um nome, ou escolha uma categoria.';

  @override
  String get concertsCategory => 'Categoria';

  @override
  String get concertsAllEvents => 'Todos os eventos';

  @override
  String get concertsTitle => 'Pesquisar concertos e eventos';

  @override
  String get concertsSearchHint => 'Introduza uma cidade (ex.: Lisboa, Porto)';

  @override
  String get concertsSearchLabel => 'Pesquisar concertos por cidade';

  @override
  String get concertsSearchTooltip => 'Pesquisar';

  @override
  String get concertsInitialText =>
      'O país seleciona o catálogo local Eventim/TicketOne, que pode incluir eventos no estrangeiro. A compra continua no site do vendedor; pode ser necessária uma conta.';

  @override
  String get concertsEmpty => 'Nenhum concerto corresponde a estes filtros.';

  @override
  String get concertsVenue => 'Local do concerto:';

  @override
  String get concertsBuyTickets => 'Abrir o site do vendedor';

  @override
  String get podcastPlayedEpisodes => 'Episódios reproduzidos';

  @override
  String get podcastSelectDate => 'Selecionar data';

  @override
  String get podcastNoDatesAvailable =>
      'Nenhuma data disponível para estes episódios.';

  @override
  String get podcastChapters => 'Capítulos';

  @override
  String get podcastChaptersUnavailable =>
      'Não há capítulos disponíveis para este episódio.';

  @override
  String get podcastUnplayed => 'Episódios não reproduzidos';

  @override
  String get routeReadAction => 'Ler percurso';

  @override
  String get routeSaveAction => 'Guardar nos documentos';

  @override
  String get routeOpenAction => 'Abrir percurso';

  @override
  String get routeAppleMapsAction => 'Mapas';

  @override
  String get routeGoogleMapsAction => 'Google Maps';

  @override
  String get routeOpenError =>
      'Não foi possível abrir a aplicação de navegação.';

  @override
  String get routeSaveSuccess => 'Percurso guardado nos documentos';

  @override
  String get deleteItem => 'Eliminar';

  @override
  String get audiobookMp3Format => 'Audiolivro MP3 (.mp3)';

  @override
  String get audiobookM4bFormat => 'Audiolivro M4B (.m4b)';

  @override
  String get exportCompleteTitle => 'Exportação concluída';

  @override
  String get exportCompleteMessage =>
      'O ficheiro foi criado corretamente. Quer guardá-lo no Sonarpad ou partilhá-lo?';

  @override
  String get saveInSonarpad => 'Guardar no Sonarpad';

  @override
  String get exportSavedInSonarpad =>
      'Ficheiro guardado nos Documentos do Sonarpad.';

  @override
  String get audiobookResumeTitle => 'Criação do audiolivro interrompida';

  @override
  String audiobookResumeMessage(int percent) {
    return 'Já foi gerado $percent% do áudio. Quer retomar com as definições originais?';
  }

  @override
  String get audiobookRestart => 'Recomeçar do início';

  @override
  String get audiobookAnnouncement => 'Anúncio no início de cada parte';

  @override
  String get audiobookAnnouncementNone => 'Sem anúncio';

  @override
  String get audiobookAnnouncementTitle => 'Título do livro';

  @override
  String get audiobookAnnouncementTitleNumber =>
      'Título do livro + número da parte';

  @override
  String get audiobookAnnouncementFileName => 'Nome do ficheiro';

  @override
  String get audiobookAnnouncementFileNameNumber =>
      'Nome do ficheiro + número da parte';

  @override
  String audiobookAnnouncePart(String label, int number) {
    return '$label, parte $number';
  }

  @override
  String get audiobookSplit => 'Dividir audiolivro';

  @override
  String audiobookPartCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partes',
      one: '1 parte',
      zero: 'Sem divisão',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPartsReady =>
      'Pode guardar ou partilhar todas as partes do audiolivro de uma só vez.';

  @override
  String get audiobookExportProgressTitle => 'Criação do audiolivro';

  @override
  String get audiobookExportPreparing => 'A preparar o audiolivro...';

  @override
  String get audiobookExportGeneratingAudio => 'A gerar áudio';

  @override
  String get audiobookExportConvertingAudio =>
      'Conversão final do ficheiro de áudio...';

  @override
  String get audiobookExportFinalizing => 'A finalizar...';

  @override
  String get routeRecentRoutes => 'Rotas recentes';

  @override
  String get routeRecentRoutesEmpty => 'Nenhuma rota recente';

  @override
  String routeNavigationFromTo(Object from, Object to, Object date) {
    return 'Detalhes de navegação de $from para $to - $date';
  }

  @override
  String get sortPodcastsAlphabetically => 'Ordenar podcasts alfabeticamente';

  @override
  String get sortRadioFavoritesAlphabetically =>
      'Ordenar favoritas alfabeticamente';

  @override
  String get podcastsSortedAlphabetically =>
      'Podcasts ordenados alfabeticamente.';

  @override
  String get radioFavoritesSortedAlphabetically =>
      'Rádios favoritas ordenadas alfabeticamente.';

  @override
  String get settingsIncludeFootnotesInText =>
      'Incluir notas de rodapé no texto';

  @override
  String get settingsIncludeFootnotesInTextHint =>
      'Nos EPUB compatíveis, mostra a nota logo após o parágrafo que a referencia.';

  @override
  String get documentFootnoteLabel => 'Nota de rodapé';

  @override
  String get settingsMultipleDocumentBookmarks =>
      'Permitir vários marcadores nos documentos';

  @override
  String get settingsMultipleDocumentBookmarksHint =>
      'Se estiver desativado, fica apenas um marcador por documento. Se estiver ativado, pode guardar vários marcadores no mesmo documento.';

  @override
  String get documentGoToBookmarkAction => 'Ir para o marcador';

  @override
  String get documentChooseBookmarkTitle => 'Escolher marcador';

  @override
  String get documentDeleteBookmarkAction => 'Eliminar marcador';

  @override
  String get documentKeepBookmarkTitle => 'Que marcador pretende manter?';

  @override
  String get documentKeepBookmarkMessage =>
      'Os marcadores múltiplos estão desativados. Escolha um marcador para manter: os outros serão eliminados.';

  @override
  String documentBookmarkChoiceLabel(int order, int paragraph) {
    return 'Marcador $order, parágrafo $paragraph';
  }

  @override
  String documentBookmarkChoiceLabelWithPreview(
    int order,
    int paragraph,
    String preview,
  ) {
    return 'Marcador $order, parágrafo $paragraph. $preview';
  }

  @override
  String get settingsSonarTubePlayerActions =>
      'Botões e comportamento do SonarTube';

  @override
  String get settingsSonarTubeAutoplay => 'Reprodução automática';

  @override
  String get settingsSonarTubeAutoplayHint =>
      'Quando um vídeo ou faixa termina, o SonarTube reproduz automaticamente o próximo, se estiver disponível.';

  @override
  String get settingsVideoLandscapeFullscreen =>
      'Vídeo horizontal em ecrã inteiro';

  @override
  String get settingsVideoLandscapeFullscreenHint =>
      'Quando ativa o vídeo, este é mostrado em ecrã inteiro na orientação horizontal. As rádios só de áudio não mudam.';

  @override
  String get settingsPodcastCacheTitle => 'Cache de podcasts';

  @override
  String get settingsPodcastCacheHint =>
      'Limpa apenas ficheiros temporários dos podcasts. Subscrições, histórico e áudio importado ficam intactos.';

  @override
  String settingsPodcastCacheSize(String size) {
    return 'Espaço usado: $size';
  }

  @override
  String get clearPodcastCache => 'Limpar cache de podcasts';

  @override
  String get confirmClearPodcastCacheTitle => 'Limpar a cache de podcasts?';

  @override
  String get confirmClearPodcastCacheMessage =>
      'Os ficheiros temporários dos podcasts serão eliminados. As subscrições e o histórico dos episódios não serão removidos.';

  @override
  String podcastCacheCleared(String size) {
    return 'Cache de podcasts limpa: $size libertados.';
  }

  @override
  String get podcastCacheEmpty => 'A cache de podcasts já está vazia.';

  @override
  String get pharmacyFeatureTitle => 'Medicamentos, parafarmácia e suplementos';

  @override
  String get pharmacyProductsSectionTitle => 'Parafarmácia e suplementos';

  @override
  String get pharmacyProductsLoadingTitle =>
      'A procurar parafarmácia e suplementos...';

  @override
  String get pharmacyProductsErrorTitle =>
      'Erro ao procurar parafarmácia e suplementos';

  @override
  String get pharmacyProductsNoResultsTitle =>
      'Nenhum produto de parafarmácia ou suplemento encontrado';

  @override
  String get mediaCutterTitle => 'Cortar ficheiro multimédia';

  @override
  String get mediaCutterInstruction1 =>
      'Abre um ficheiro de áudio ou vídeo, reproduz e vai até ao ponto onde queres cortar.';

  @override
  String get mediaCutterInstruction2 =>
      'Coloque em pausa, prima Dividir, depois elimine as partes que não quer na secção Partes a guardar e prima Guardar.';

  @override
  String get mediaCutterOpenFile => 'Abrir ficheiro multimédia';

  @override
  String mediaCutterSelectedFile(String fileName) {
    return 'Ficheiro selecionado: $fileName';
  }

  @override
  String get mediaCutterPosition => 'Posição de corte';

  @override
  String get mediaCutterPositionHint =>
      'Avança ou recua um segundo de cada vez.';

  @override
  String get mediaCutterHideVideoPreview => 'Ocultar vídeo';

  @override
  String get mediaCutterVideoRotation => 'Rotação do vídeo';

  @override
  String get mediaCutterVideoRotationNone => 'Sem rotação';

  @override
  String get mediaCutterVideoRotationRight => 'Rodar para a direita';

  @override
  String get mediaCutterVideoRotationLeft => 'Rodar para a esquerda';

  @override
  String get mediaCutterVideoRotationUpsideDown => 'Rodar 180 graus';

  @override
  String get mediaCutterVideoPreview => 'Pré-visualização do vídeo';

  @override
  String get mediaCutterSplit => 'Dividir';

  @override
  String get mediaCutterPartsTitle => 'Partes a guardar';

  @override
  String get mediaCutterPartsHint =>
      'Toque numa parte para a ouvir. As partes eliminadas desaparecem da lista, são ignoradas durante a reprodução e não serão guardadas. Os efeitos são aplicados a toda a parte apenas quando o ficheiro multimédia é guardado.';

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
  String get mediaCutterReady => 'Pronto.';

  @override
  String get mediaCutterUnsavedExitTitle => 'Ficheiro não guardado';

  @override
  String get mediaCutterUnsavedExitMessage =>
      'O ficheiro não foi guardado. Tem a certeza de que quer sair?';

  @override
  String get mediaCutterNoFile => 'Abre primeiro um ficheiro multimédia.';

  @override
  String get mediaCutterInvalidSplitPoint =>
      'Escolhe um ponto dentro do ficheiro, não o início nem o fim.';

  @override
  String get mediaCutterSplitAlreadyExists =>
      'Já existe uma divisão neste ponto.';

  @override
  String mediaCutterSplitAdded(String position) {
    return 'Divisão adicionada em $position.';
  }

  @override
  String get mediaCutterSaving => 'A processar...';

  @override
  String mediaCutterSaved(String fileName) {
    return 'Ficheiro guardado: $fileName';
  }

  @override
  String mediaCutterLoadFailed(Object error) {
    return 'Não foi possível abrir o ficheiro: $error';
  }

  @override
  String mediaCutterSaveFailed(Object error) {
    return 'Falha ao guardar: $error';
  }

  @override
  String get mediaCutterNoPartsToSave =>
      'Mantenha pelo menos uma parte antes de guardar.';

  @override
  String get mediaCutterRestoreDeletedPart => 'Restaurar parte eliminada';

  @override
  String get mediaCutterNoDeletedParts =>
      'Não há partes eliminadas para restaurar.';

  @override
  String get mediaCutterPartDeleteAction => 'Eliminar';

  @override
  String get mediaCutterPartTapHint =>
      'Toque duas vezes para ouvir esta parte. Use as ações Modificar parte, Eliminar ou Ajustar efeitos.';

  @override
  String mediaCutterPartDeleted(String start, String end) {
    return 'Parte eliminada de $start a $end.';
  }

  @override
  String mediaCutterPartRestored(String start, String end) {
    return 'Parte restaurada de $start a $end.';
  }

  @override
  String get mediaCutterPartEffectsAction => 'Ajustar efeitos';

  @override
  String get mediaCutterPartEditAction => 'Modificar parte';

  @override
  String get mediaCutterPartEditDescription =>
      'Desloque o início ou o fim da parte em 1 segundo e depois ouça a parte modificada.';

  @override
  String mediaCutterPartAdjusted(String start, String end) {
    return 'Parte modificada de $start a $end.';
  }

  @override
  String get mediaCutterPartEffectsTitle => 'Efeitos da parte';

  @override
  String get mediaCutterPartEffectsDescription =>
      'Ajuste o volume e o efeito apenas para esta parte.';

  @override
  String get mediaCutterPartVolumeLabel => 'Volume da parte';

  @override
  String mediaCutterPartVolumeValue(int percent) {
    return 'Volume da parte: $percent%';
  }

  @override
  String get mediaCutterPartEffect => 'Efeito de áudio';

  @override
  String get mediaCutterPartEffectNone => 'Sem efeito';

  @override
  String get mediaCutterPartEffectEcho => 'Eco leve';

  @override
  String get mediaCutterPartEffectEchoRoom => 'Eco sala';

  @override
  String get mediaCutterPartEffectEchoChamber => 'Eco câmara';

  @override
  String get mediaCutterPartEffectEchoCathedral => 'Eco catedral';

  @override
  String get mediaCutterPartEffectLargeRoom => 'Sala grande';

  @override
  String get mediaCutterPartEffectSmallRoom => 'Sala pequena';

  @override
  String get mediaCutterPartEffectBathroom => 'Casa de banho';

  @override
  String get mediaCutterPartEffectTunnel => 'Túnel';

  @override
  String get mediaCutterPartEffectRepeatEcho => 'Eco repetido';

  @override
  String get mediaCutterPartEffectCorridor => 'Corredor';

  @override
  String get mediaCutterPartEffectDelay => 'Delay';

  @override
  String get mediaCutterPartEffectReverb => 'Reverberação leve';

  @override
  String get mediaCutterPartEffectChorus => 'Chorus';

  @override
  String get mediaCutterPartEffectPitchLow => 'Tom baixo';

  @override
  String get mediaCutterPartEffectPitchVeryLow => 'Tom muito baixo';

  @override
  String get mediaCutterPartEffectPitchHigh => 'Tom alto';

  @override
  String get mediaCutterPartEffectPitchVeryHigh => 'Tom muito alto';

  @override
  String get mediaCutterPartEffectRobot => 'Voz robô';

  @override
  String get mediaCutterPartEffectSuperRobot => 'Super robô';

  @override
  String get mediaCutterPartEffectHelicopter => 'Helicóptero';

  @override
  String get mediaCutterPartEffectAlien => 'Vibrato alienígena';

  @override
  String get mediaCutterPartEffectBrightVoice => 'Voz mais clara';

  @override
  String get mediaCutterPartEffectDarkVoice => 'Voz mais escura';

  @override
  String get mediaCutterPartEffectGhost => 'Fantasma';

  @override
  String get mediaCutterPartEffectTelephone => 'Telefone';

  @override
  String get mediaCutterPartEffectOldRadio => 'Rádio antiga';

  @override
  String get mediaCutterPartEffectMegaphone => 'Megafone';

  @override
  String get mediaCutterPartEffectUnderwater => 'Debaixo de água';

  @override
  String get mediaCutterPartEffectMonster => 'Monstro';

  @override
  String get mediaCutterPartEffectChipmunk => 'Voz aguda';

  @override
  String get mediaCutterPartEffectDream => 'Sonho';

  @override
  String get mediaCutterPartEffectDistortion => 'Distorção';

  @override
  String get mediaCutterPartEffectLoFi => 'Lo-fi';

  @override
  String get mediaCutterPartEffectReverseEcho => 'Eco reverso';

  @override
  String get mediaCutterPartEffectFadeIn => 'Fade in';

  @override
  String get mediaCutterPartEffectFadeOut => 'Fade out';

  @override
  String get mediaCutterPartEffectAmountLabel => 'Intensidade do efeito';

  @override
  String mediaCutterPartEffectAmountValue(int percent) {
    return 'Intensidade do efeito: $percent%';
  }

  @override
  String get mediaCutterPartPreviewAction => 'Ouvir pré-visualização';

  @override
  String get mediaCutterPartEffectsSavedOnly =>
      'A pré-visualização usa o volume escolhido. Os efeitos de áudio são aplicados ao guardar.';

  @override
  String mediaCutterPartEffectsApplied(String start, String end) {
    return 'Efeitos atualizados para a parte de $start a $end.';
  }

  @override
  String mediaCutterPartEffectsSummary(int percent, String effect) {
    return 'Volume $percent%, efeito $effect';
  }

  @override
  String get mediaCutterGuidedModeTitle => 'Corte guiado';

  @override
  String get mediaCutterGuidedModeDescription =>
      'Adequado para quem está a começar. Selecione um ponto inicial e um ponto final, ouça o corte e depois aplique-o.';

  @override
  String get mediaCutterAdvancedModeTitle => 'Corte avançado';

  @override
  String get mediaCutterAdvancedModeDescription =>
      'Inspirado nos programas de edição multimédia mais conhecidos. Permite dividir um ficheiro em várias partes e eliminar as partes que não quer.';

  @override
  String get mediaCutterChangeCutMode => 'Alterar tipo de corte';

  @override
  String get mediaCutterGuidedSetStart => 'Início do corte';

  @override
  String get mediaCutterGuidedSetEnd => 'Fim do corte';

  @override
  String get mediaCutterGuidedApplyCut => 'Aplicar corte';

  @override
  String get mediaCutterGuidedListenCut => 'Ouvir corte';

  @override
  String get mediaCutterGuidedModifyCut => 'Modificar corte';

  @override
  String get mediaCutterGuidedMoveStartBackOneSecond =>
      'Recuar o início do corte 1 segundo';

  @override
  String get mediaCutterGuidedMoveStartForwardOneSecond =>
      'Avançar o início do corte 1 segundo';

  @override
  String get mediaCutterGuidedMoveEndBackOneSecond =>
      'Recuar o fim do corte 1 segundo';

  @override
  String get mediaCutterGuidedMoveEndForwardOneSecond =>
      'Avançar o fim do corte 1 segundo';

  @override
  String get mediaCutterCutEditPrecisionLabel => 'Precisão da edição do corte';

  @override
  String mediaCutterCutEditPrecisionValue(String value) {
    return 'Precisão da edição do corte: $value';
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
    return 'Mover início do corte para trás em $value';
  }

  @override
  String mediaCutterMoveStartForwardBy(String value) {
    return 'Mover início do corte para a frente em $value';
  }

  @override
  String mediaCutterMoveEndBackBy(String value) {
    return 'Mover fim do corte para trás em $value';
  }

  @override
  String mediaCutterMoveEndForwardBy(String value) {
    return 'Mover fim do corte para a frente em $value';
  }

  @override
  String mediaCutterGuidedCutAdjusted(String start, String end) {
    return 'Corte modificado de $start a $end.';
  }

  @override
  String get mediaCutterGuidedNoCut => 'Nenhum corte';

  @override
  String get mediaCutterGuidedEffectsAction => 'Regular efeitos do ficheiro';

  @override
  String get mediaCutterGuidedEffectsDescription =>
      'Regule o volume e os efeitos para todo o ficheiro resultante.';

  @override
  String get mediaCutterGuidedFileTapHint =>
      'Toque duas vezes para reproduzir o ficheiro resultante. Use Regular efeitos do ficheiro para aplicar efeitos a todo o ficheiro.';

  @override
  String mediaCutterGuidedStartSet(String start) {
    return 'Início do corte definido em $start.';
  }

  @override
  String mediaCutterGuidedEndSet(String start, String end) {
    return 'Fim do corte definido em $end. Corte de $start a $end.';
  }

  @override
  String mediaCutterGuidedCutApplied(String start, String end) {
    return 'Corte aplicado de $start a $end.';
  }

  @override
  String get mediaCutterGuidedNeedStartEnd =>
      'Defina primeiro o início e o fim do corte.';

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
      'Tem um corte guiado que ainda não foi aplicado. Quer sair sem o conservar?';

  @override
  String mediaCutterSplitAddedAnnouncement(int partNumber) {
    return 'Divisão adicionada. Parte $partNumber adicionada.';
  }

  @override
  String get newsAddCommunitySource => 'Adicionar fonte à comunidade Sonarpad';

  @override
  String get newsBrowseCommunitySources => 'Fontes da comunidade';

  @override
  String get newsAddCommunityInstructions =>
      'Introduza o título da fonte e o URL do feed RSS ou do site. O Sonarpad usará o idioma de notícias selecionado e, se introduzir um site, tentará encontrar o feed automaticamente.';

  @override
  String get newsCommunitySourceName => 'Título da fonte';

  @override
  String get newsCommunitySourceUrl => 'URL do feed RSS ou do site';

  @override
  String get newsCommunitySubmit => 'Verificar e adicionar';

  @override
  String get newsCommunityChecking => 'A verificar feed ou site...';

  @override
  String get newsCommunityMissingFields =>
      'Introduza o título e o URL do feed ou do site.';

  @override
  String get newsCommunityAdded =>
      'Fonte adicionada corretamente à comunidade Sonarpad.';

  @override
  String newsCommunityAddError(Object error) {
    return 'Erro ao adicionar a fonte: $error';
  }

  @override
  String newsCommunitySelectedLanguage(Object language) {
    return 'Idioma selecionado: $language';
  }

  @override
  String get newsCommunitySourcesTitle => 'Fontes da comunidade';

  @override
  String get searchDocuments => 'Pesquisar documentos';

  @override
  String get searchSonarpadCommunitySources =>
      'Pesquisar fontes de notícias da comunidade Sonarpad';

  @override
  String get newsCommunitySourcesEmpty =>
      'Não há fontes da comunidade disponíveis para este idioma.';

  @override
  String newsCommunitySourcesError(Object error) {
    return 'Erro ao carregar as fontes da comunidade: $error';
  }

  @override
  String newsCommunitySourceAddedToLibrary(Object name) {
    return '$name adicionada à sua biblioteca de notícias.';
  }

  @override
  String newsCommunityAddToLibraryError(Object error) {
    return 'Erro ao adicionar à biblioteca: $error';
  }

  @override
  String get newsCommunitySourceTapHint =>
      'Toque para adicioná-la à sua biblioteca de notícias.';

  @override
  String get developerModeEnabled => 'Modo de programador ativado.';

  @override
  String get developerModeDisabled => 'Modo de programador desativado.';

  @override
  String get developerSectionTitle => 'Programador';

  @override
  String get developerUseExperimentalFlutterRenderer =>
      'Usar o renderizador Flutter experimental';

  @override
  String get developerUseExperimentalFlutterRendererHint =>
      'Desativa temporariamente o UIKit para comparar o VoiceOver com o Flutter puro.';

  @override
  String get letterJumpSelectLetter => 'Selecionar letra';

  @override
  String get letterJumpSelected => 'selecionada';

  @override
  String get settingsToggleOn => 'Ativado';

  @override
  String get settingsToggleOff => 'Desativado';

  @override
  String get radioDirectoryLoading =>
      'A atualizar países e idiomas de rádio...';

  @override
  String get recentRadios => 'Rádios recentes';

  @override
  String get radioNextPage => 'Seguintes';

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
      'Nenhuma rádio encontrada. Tente apenas o nome da estação, sem género, ou mude o idioma/país.';

  @override
  String get radioNoResultsGeneric =>
      'Nenhuma rádio encontrada. Tente outro idioma, país ou género.';

  @override
  String radioSearchRawError(Object error) {
    return 'Erro na pesquisa de rádio: $error';
  }

  @override
  String get radioBrowserConnectionError =>
      'Erro de ligação ao Radio Browser. Tente novamente mais tarde.';

  @override
  String get documentIndexLoadingMessage => 'A carregar índice... Aguarde.';

  @override
  String get documentIndexUnavailableMessage =>
      'Índice não disponível para este EPUB.';

  @override
  String mediaCutterVolumeSummary(Object percent) {
    return 'volume $percent%';
  }

  @override
  String mediaCutterDurationSummary(Object duration) {
    return 'duração $duration';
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
  String get mediaCutterDurationAnd => 'e';

  @override
  String mediaCutterSeekStepButton(Object step) {
    return 'Regular o deslocamento do ficheiro multimédia: $step';
  }

  @override
  String get mediaCutterSeekStepTitle => 'Deslocamento do ficheiro multimédia';

  @override
  String mediaCutterSeekStepSelected(Object step) {
    return 'Deslocamento do ficheiro multimédia definido para $step.';
  }

  @override
  String get mediaCutterPartEffectBackwards => 'Ao contrário';

  @override
  String get mediaCutterPartEffectTalkingGuitar => 'Guitarra falante';

  @override
  String get mediaCutterPartEffectMosquito => 'Mosquito';

  @override
  String get mediaCutterPartEffectOneOfMany => 'Uma voz, vários cantores';

  @override
  String get mediaCutterPartEffectOrganVocoder => 'Órgão falante';

  @override
  String get mediaCutterPartEffectWarped => 'Deformado';

  @override
  String get mediaCutterPartEffectSwirling => 'Vórtice estéreo';

  @override
  String get mediaCutterPartEffectVader => 'Voz escura cinematográfica';

  @override
  String get mediaCutterPartEffectMetallic => 'Metálico';

  @override
  String get mediaCutterPartEffectSongbird => 'Pássaro cantor';

  @override
  String get mediaCutterPartEffectExterminator => 'Exterminator';

  @override
  String get mediaCutterPartEffectRainAndThunder => 'Chuva e trovões';

  @override
  String get mediaCutterPartEffectJungle => 'Selva';

  @override
  String get mediaCutterPartEffectCrowd => 'Multidão';

  @override
  String get mediaCutterPartEffectSlotMachines => 'Caça-níqueis';

  @override
  String get mediaCutterPartEffectTraffic => 'Trânsito';

  @override
  String get mediaCutterPartEffectSpaceship => 'Nave espacial';

  @override
  String get mediaCutterPartEffectCricket => 'Grilo';

  @override
  String get mediaCutterPartEffectSiren => 'Sirene';

  @override
  String get mediaCutterPartEffectSleighBells => 'Sinos';

  @override
  String get mediaCutterPartEffectDj => 'DJ e scratch';

  @override
  String get mediaCutterPartEffectApplause => 'Aplausos';

  @override
  String get mediaCutterPartEffectBadMelody => 'Melodia desafinada';

  @override
  String get mediaCutterPartEffectBadHarmony => 'Harmonia dissonante';

  @override
  String get mediaCutterPartEffectWarmVoice => 'Voz quente';

  @override
  String get mediaCutterPartEffectTurtle => 'Tartaruga';

  @override
  String get mediaCutterPartEffectHaunting => 'Assombrado';

  @override
  String get radioPreviousPage => 'Anteriores';

  @override
  String get noRecentRadios => 'Não há rádios recentes.';

  @override
  String get radioBrowseByCity => 'Explorar por cidade';

  @override
  String get radioCityInputHint => 'Introduza a cidade...';

  @override
  String get openItem => 'Abrir';

  @override
  String get clearSearch => 'Limpar pesquisa';

  @override
  String get clearText => 'Limpar texto';

  @override
  String clearedTextAnnouncement(String value) {
    return '$value eliminado.';
  }

  @override
  String get textDeletedAnnouncement => 'Texto eliminado.';

  @override
  String get fileTypeLabel => 'Ficheiro';

  @override
  String get cinemaTrailerLoading => 'A carregar trailer';

  @override
  String get cinemaNoTrailer =>
      'Não há nenhum trailer disponível para este filme';

  @override
  String get radioScheduleHours => 'Horas';

  @override
  String get radioScheduleSelectHours => 'Selecionar as horas';

  @override
  String get radioScheduleMinutes => 'Minutos';

  @override
  String get radioScheduleSelectMinutes => 'Selecionar os minutos';

  @override
  String radioScheduleLabeledValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String get radioScheduleStopCurrentFirst =>
      'Termina a gravação em curso antes de programares uma nova.';

  @override
  String get radioScheduleStartTime => 'Hora de início';

  @override
  String get radioScheduleEndTime => 'Hora de fim';

  @override
  String get radioScheduleDialogTitle => 'Programar gravação';

  @override
  String get radioScheduleOpenRequirement =>
      'A gravação programada continua a funcionar enquanto navegas por outros ecrãs do Sonarpad. O Sonarpad tem de permanecer aberto; se a aplicação for fechada ou suspensa pelo sistema, o início da gravação não é garantido.';

  @override
  String radioScheduleStartTimeValue(Object time) {
    return 'Hora de início: $time';
  }

  @override
  String radioScheduleEndTimeValue(Object time) {
    return 'Hora de fim: $time';
  }

  @override
  String get radioScheduleOptionalTitle => 'Título opcional';

  @override
  String get radioScheduleTitleHint =>
      'Deixa em branco para usar o nome da rádio ou TV';

  @override
  String get radioScheduleAction => 'Programar';

  @override
  String radioScheduledRecordingRange(Object start, Object end) {
    return 'Gravação programada: $start - $end.';
  }

  @override
  String get radioScheduledRecordingAlreadyActive =>
      'Gravação programada não iniciada: já existe outra gravação em curso.';

  @override
  String get radioScheduledRecordingStarted => 'Gravação programada iniciada.';

  @override
  String radioScheduledRecordingError(Object error) {
    return 'Erro na gravação programada: $error';
  }

  @override
  String get radioScheduledRecordingSaved => 'Gravação programada guardada.';

  @override
  String radioScheduledRecordingSaveError(Object error) {
    return 'Erro ao guardar a gravação programada: $error';
  }

  @override
  String get radioScheduledRecordingCancelled =>
      'Gravação programada cancelada.';

  @override
  String radioScheduledRecordingRangeWithTitle(
    Object start,
    Object end,
    Object title,
  ) {
    return 'Gravação programada: $start - $end. Título: $title.';
  }

  @override
  String get radioScheduleCancelAction => 'Cancelar gravação programada';

  @override
  String get radioLanguageTr => 'Turco';

  @override
  String get radioCountryOptionTr => 'Turquia';

  @override
  String get radioCommunityLanguageTurkish => 'Turco';

  @override
  String get simplifiedChineseLanguageName => 'Chinês simplificado';

  @override
  String get chinaCountryName => 'China';

  @override
  String get technicalErrorGeneric => 'Erro técnico. Tente novamente.';

  @override
  String get onlineVideoPreparationFailed =>
      'Não foi possível preparar o vídeo.';

  @override
  String cinemaTrailerTitle(String title) {
    return 'Trailer: $title';
  }

  @override
  String mediaCutterExportPartProgress(int index, int total) {
    return 'Parte $index de $total';
  }

  @override
  String get mediaCutterExportFinalVerification => 'Verificação final';

  @override
  String get mediaCutterExportMergeParts => 'União das partes';

  @override
  String get mediaCutterExportFileCheck => 'Verificação do ficheiro';

  @override
  String get mediaCutterExportPublishing => 'Publicação';

  @override
  String get mediaCutterExportCompletion => 'Conclusão';

  @override
  String get mediaCutterAddTrack => 'Adicionar nova faixa';

  @override
  String get mediaCutterChooseAudioTrack => 'Escolher ficheiro de áudio';

  @override
  String mediaCutterAddedTrackSelected(String name) {
    return 'Ficheiro de áudio selecionado: $name';
  }

  @override
  String get mediaCutterOriginalTrackVolume => 'Volume da faixa original';

  @override
  String get mediaCutterNewTrackVolume => 'Volume da nova faixa';

  @override
  String get mediaCutterLoopNewTrack => 'Reproduzir a nova faixa em ciclo';

  @override
  String get mediaCutterPreviewNewTrack => 'Ouvir pré-visualização';

  @override
  String get mediaCutterFinalizeTrack => 'Finalizar';

  @override
  String mediaCutterAddedTrackApplied(String name) {
    return 'Nova faixa adicionada: $name';
  }

  @override
  String get mediaCutterAddedTrackInvalidAudio =>
      'O ficheiro selecionado não contém uma faixa de áudio válida.';

  @override
  String get mediaCutterAddedTrackPreviewPreparing =>
      'A preparar a pré-visualização…';

  @override
  String get mediaCutterAddedTrackPreviewFailed =>
      'Não foi possível criar a pré-visualização.';

  @override
  String get mediaCutterMixingAddedTrack => 'A misturar a nova faixa';

  @override
  String get podcastImportIntoMediaCutter =>
      'Importar para Cortar ficheiro multimédia';

  @override
  String get preserveMedia => 'Conservar conteúdo';

  @override
  String get preserveMediaSaving => 'A guardar o conteúdo…';

  @override
  String get preserveMediaSaved =>
      'Conteúdo guardado nos Documentos do Sonarpad.';

  @override
  String get preserveMediaError => 'Não foi possível conservar o conteúdo.';

  @override
  String get mediaProcessingCompleted => 'Processamento concluído.';

  @override
  String get saveInSonarpadDocuments => 'Guardar nos Documentos do Sonarpad';

  @override
  String get mediaCutterProcess => 'Processar';

  @override
  String get sonarTubeGoToChannel => 'Ir para o canal';

  @override
  String get sonarTubeViewComments => 'Ver comentários';

  @override
  String get sonarTubeComments => 'Comentários';

  @override
  String get sonarTubeNoComments => 'Não há comentários disponíveis.';

  @override
  String get sonarTubeLoadMoreComments => 'Carregar mais comentários';

  @override
  String get sonarTubeTranscribeVideo => 'Transcrever vídeo';

  @override
  String get sonarTubeTranscript => 'Transcrição';

  @override
  String get sonarTubeNoTranscript =>
      'Não existe transcrição disponível para este vídeo.';

  @override
  String get sonarTubeCopyTranscript => 'Copiar transcrição';

  @override
  String get sonarTubeTranscriptCopied =>
      'Transcrição copiada para a área de transferência';

  @override
  String get sonarTubeTranscriptSavedInDocuments =>
      'A transcrição foi guardada nos Documentos.';

  @override
  String get copyToClipboard => 'Copiar para a área de transferência';

  @override
  String get textCopiedToClipboard =>
      'Texto copiado para a área de transferência';

  @override
  String get protectDocumentWithPassword => 'Proteger com palavra-passe';

  @override
  String get removeDocumentPasswordProtection =>
      'Remover proteção por palavra-passe';

  @override
  String get documentPassword => 'Palavra-passe';

  @override
  String get confirmDocumentPassword => 'Confirmar palavra-passe';

  @override
  String get chooseDocumentPassword =>
      'Introduza uma palavra-passe e confirme-a. Será pedida antes de abrir ou partilhar este documento.';

  @override
  String get enterCurrentDocumentPassword =>
      'Introduza a palavra-passe atual para remover a proteção.';

  @override
  String get documentPasswordRequired => 'Introduza uma palavra-passe.';

  @override
  String get documentPasswordsDoNotMatch => 'As palavras-passe não coincidem.';

  @override
  String get incorrectDocumentPassword => 'Palavra-passe incorreta.';

  @override
  String get documentPasswordProtectionEnabled =>
      'Proteção por palavra-passe ativada.';

  @override
  String get documentPasswordProtectionRemoved =>
      'Proteção por palavra-passe removida.';

  @override
  String get documentPasswordRequiredTitle => 'Palavra-passe necessária';

  @override
  String get enterDocumentPasswordToShare =>
      'Este documento está protegido. Introduza a palavra-passe para continuar a partilha.';

  @override
  String get enterDocumentPasswordToOpen =>
      'Este documento está protegido. Introduza a palavra-passe para o abrir.';

  @override
  String get documentPasswordProtectedStatus => 'Protegido por palavra-passe';

  @override
  String get rename => 'Renomear';

  @override
  String get renameRecording => 'Renomear gravação';

  @override
  String get newRecordingName => 'Novo nome da gravação';

  @override
  String get recordingCannotRenameWhileInProgress =>
      'Não é possível renomear uma gravação em curso.';

  @override
  String get recordingNameAlreadyExists =>
      'Já existe uma gravação com este nome.';

  @override
  String get renameDocument => 'Renomear documento';

  @override
  String get newDocumentName => 'Novo nome do documento';

  @override
  String get documentNameAlreadyExists =>
      'Já existe um documento com este nome.';

  @override
  String get recordingExitPrompt =>
      'A gravação está em andamento. Deseja pará-la ou continuar a gravação?';

  @override
  String get continueRecording => 'Continuar gravação';

  @override
  String get settingsShowOnlyMultilingualEdgeVoices =>
      'Mostrar apenas vozes multilingues';

  @override
  String get weatherAirQuality => 'Qualidade do ar';

  @override
  String get weatherAirQualityGood => 'Boa';

  @override
  String get weatherAirQualityFair => 'Razoável';

  @override
  String get weatherAirQualityModerate => 'Moderada';

  @override
  String get weatherAirQualityPoor => 'Má';

  @override
  String get weatherAirQualityVeryPoor => 'Muito má';

  @override
  String get weatherAirQualityExtremelyPoor => 'Extremamente má';

  @override
  String get sonarpadAudiodescriptionsTitle => 'Audiodescrições Sonarpad';

  @override
  String get sonarpadAudiodescriptionsAll =>
      'Todas as audiodescrições Sonarpad';

  @override
  String get sonarpadAudiodescriptionsSearchHint =>
      'Pesquisar um filme, série ou episódio';

  @override
  String get sortBy => 'Ordenar por';

  @override
  String get sortAlphabetical => 'Alfabético';

  @override
  String get sortChronological => 'Cronológico';

  @override
  String get contentUnavailable => 'Conteúdo indisponível.';

  @override
  String get downloadUnavailable => 'Download indisponível.';

  @override
  String get sonarTubeChannelPlaylists => 'Listas de reprodução';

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
  String get sonarTubeViewDescription => 'Ver descrição';

  @override
  String get sonarTubeDescription => 'Descrição';

  @override
  String get sonarTubeNoDescription =>
      'Não está disponível nenhuma descrição para este vídeo.';

  @override
  String get pyannoteTestTitle => 'Teste móvel do pyannote';

  @override
  String get pyannoteTestInstructions =>
      'Este teste utiliza o mesmo modelo ONNX do pyannote que o Windows. Para a primeira comparação, use o teste rápido dos primeiros 2 minutos.';

  @override
  String get pyannoteQuickTest =>
      'Teste rápido do pyannote: primeiros 2 minutos';

  @override
  String get pyannoteFullTest => 'Teste completo do pyannote: ficheiro inteiro';

  @override
  String get pyannoteShareArtifacts =>
      'Partilhar WAV canónico e resultado JSON móvel';

  @override
  String get pyannoteInitialStatus =>
      'Escolha um ficheiro de áudio ou vídeo. Para a primeira comparação, use o teste rápido.';

  @override
  String get pyannotePreparingQuick =>
      'A preparar o teste rápido dos primeiros 2 minutos...';

  @override
  String get pyannotePreparingFull => 'A preparar o teste completo...';

  @override
  String get pyannoteCompletedStatus =>
      'Teste móvel concluído. Partilhe o WAV e o JSON e use o mesmo WAV no teste do Windows.';

  @override
  String get pyannoteFilesUnavailable =>
      'Os ficheiros do último teste já não estão disponíveis.';

  @override
  String get pyannoteFailure => 'O teste do pyannote falhou.';

  @override
  String get pyannoteShareText =>
      'Sonarpad: teste móvel de paridade do pyannote. Use também o WAV canónico anexado no teste do Windows.';

  @override
  String get pyannoteShareSubject => 'Teste pyannote do Sonarpad';

  @override
  String get pyannoteBenchmark10Min =>
      'Benchmark do pyannote: primeiros 10 minutos';

  @override
  String get pyannoteBenchmarkPreparing =>
      'Executando benchmark do pyannote nos primeiros 10 minutos...';

  @override
  String get pyannoteBenchmarkCompleted =>
      'Benchmark concluído. Os resultados detalhados foram registrados no log do Sonarpad.';

  @override
  String get pyannoteCandidateValidation5x10m =>
      'Validar passo 2 + margem 0,35 em cinco trechos de 10 minutos';

  @override
  String get pyannoteCandidateValidationPreparing =>
      'Executando a validação do pyannote em cinco trechos do filme...';

  @override
  String get pyannoteCandidateValidationPassed =>
      'Validação concluída: passo 2 + margem 0,35 passou nos critérios de segurança. Consulte o log para detalhes.';

  @override
  String get pyannoteCandidateValidationFailed =>
      'Validação concluída: passo 2 + margem 0,35 não passou em todos os critérios de segurança. Consulte o log para detalhes.';

  @override
  String get pyannoteXnnpackBenchmark10Min =>
      'Benchmark CPU vs XNNPACK: primeiros 10 minutos';

  @override
  String get pyannoteXnnpackBenchmarkPreparing =>
      'Comparando CPU e XNNPACK nos primeiros 10 minutos...';

  @override
  String get pyannoteXnnpackBenchmarkCompleted =>
      'Benchmark CPU vs XNNPACK concluído. Verifique o registo para paridade e velocidade.';

  @override
  String get audioDescriptionCreateAiTitle => 'Criar audiodescrição com IA';

  @override
  String get audioDescriptionChooseVideo => 'Escolher vídeo';

  @override
  String get audioDescriptionAiService => 'Serviço de IA';

  @override
  String get audioDescriptionUseGeminiKey => 'Usar chave API Gemini';

  @override
  String get audioDescriptionUseSonarpadAi => 'Usar serviço Sonarpad AI';

  @override
  String get audioDescriptionGeminiApiKey => 'Chave API Gemini';

  @override
  String get audioDescriptionGeminiModel => 'Modelo Gemini';

  @override
  String get audioDescriptionRefreshModels => 'Atualizar lista de modelos';

  @override
  String get audioDescriptionRefreshingModels => 'A atualizar modelos...';

  @override
  String get audioDescriptionSonarpadCode => 'Código pessoal Sonarpad AI';

  @override
  String get audioDescriptionActivateSonarpad =>
      'Ativar / verificar Sonarpad AI';

  @override
  String get audioDescriptionActivatingSonarpad => 'A ativar Sonarpad AI...';

  @override
  String get audioDescriptionServerManagedModel =>
      'Gerido pelo serviço Sonarpad AI';

  @override
  String get audioDescriptionLanguage => 'Idioma da audiodescrição';

  @override
  String get audioDescriptionCustomInstructions =>
      'Instruções para o Gemini (opcional). Por exemplo, descreve sobretudo a roupa ou usa uma linguagem mais simples.';

  @override
  String get audioDescriptionDetailLevel => 'Nível de detalhe';

  @override
  String get audioDescriptionDetailConcise => 'Breve';

  @override
  String get audioDescriptionDetailNormal => 'Normal';

  @override
  String get audioDescriptionDetailDetailed => 'Detalhada';

  @override
  String get audioDescriptionDetailIntensive => 'Intensiva';

  @override
  String get audioDescriptionExtendedPauses =>
      'Ativar pausas prolongadas quando uma descrição não cabe num silêncio';

  @override
  String get audioDescriptionRecognizeCharacters =>
      'Tentar reconhecer personagens e usar os seus nomes';

  @override
  String get audioDescriptionMp3Bitrate => 'Taxa de bits MP3';

  @override
  String get audioDescriptionSourceVolume => 'Volume do filme';

  @override
  String get audioDescriptionSourceVolumeHint =>
      'Ajuste o volume de base do filme. Este é reduzido ainda mais automaticamente durante a audiodescrição.';

  @override
  String get audioDescriptionAudioNormal => 'Normal';

  @override
  String get audioDescriptionMixPreview => 'Ouvir teste com filme e voz';

  @override
  String get audioDescriptionMixPreviewPreparing =>
      'A preparar o teste de áudio';

  @override
  String get audioDescriptionMixPreviewStop => 'Parar teste de áudio';

  @override
  String get audioDescriptionMixPreviewPhrase =>
      'Teste de audiodescrição com redução automática do som.';

  @override
  String get audioDescriptionMixPreviewHint =>
      'Depois de ajustar o volume, inicia-se um breve teste com um excerto do filme, a voz escolhida e a redução automática do áudio do filme.';

  @override
  String get audioDescriptionSaveProject =>
      'Guardar também o projeto para edição futura';

  @override
  String get audioDescriptionCreate => 'Criar audiodescrição';

  @override
  String get audioDescriptionVoiceTesting => 'A testar a voz...';

  @override
  String get audioDescriptionApiKeyRequired =>
      'Introduza uma chave API Gemini.';

  @override
  String get audioDescriptionModelsUpdated =>
      'Lista de modelos Gemini atualizada.';

  @override
  String get audioDescriptionModelsError =>
      'Não foi possível atualizar a lista de modelos Gemini.';

  @override
  String get audioDescriptionSonarpadCodeRequired =>
      'Introduza o seu código pessoal Sonarpad AI.';

  @override
  String get audioDescriptionSonarpadActivated =>
      'Sonarpad AI está ativo neste dispositivo.';

  @override
  String get audioDescriptionSonarpadActivationError =>
      'Não foi possível ativar ou verificar Sonarpad AI.';

  @override
  String get audioDescriptionSonarpadDeviceLimitReached =>
      'Foi atingido o número máximo de dispositivos associados a este código Sonarpad AI. Remova um dispositivo já associado ou contacte o suporte.';

  @override
  String get audioDescriptionSonarpadBalance => 'Crédito Sonarpad AI';

  @override
  String get audioDescriptionSonarpadBalanceUnavailable =>
      'Crédito indisponível.';

  @override
  String get audioDescriptionSonarpadInsufficientCredit =>
      'O crédito é insuficiente. Recarregue a sua chave API para continuar a audiodescrever os seus conteúdos.';

  @override
  String get audioDescriptionEdgeVoiceReady =>
      'A voz Edge selecionada está disponível.';

  @override
  String get audioDescriptionChooseVideoFirst =>
      'Escolha primeiro um ficheiro de vídeo.';

  @override
  String get audioDescriptionStagePreparing => 'A preparar o vídeo...';

  @override
  String get audioDescriptionStageDialogue =>
      'A detetar diálogos com pyannote...';

  @override
  String get audioDescriptionStageVideo => 'A preparar segmentos de vídeo...';

  @override
  String get audioDescriptionStageGemini => 'A gerar audiodescrições com IA...';

  @override
  String get audioDescriptionStageTts => 'A criar as vozes...';

  @override
  String get audioDescriptionStageMixing => 'A criar o MP3 audiodescrito...';

  @override
  String get audioDescriptionCompleted => 'Audiodescrição concluída.';

  @override
  String get audioDescriptionCancelled =>
      'Criação da audiodescrição cancelada.';

  @override
  String get audioDescriptionCancelling => 'A cancelar...';

  @override
  String get audioDescriptionGenerationFailed =>
      'Falha ao criar a audiodescrição.';

  @override
  String get audioDescriptionGetGeminiKey => 'Obter uma chave API Gemini';

  @override
  String get audioDescriptionKeepCharacterCatalog =>
      'Guardar e atualizar o catálogo de personagens: útil para uma série';

  @override
  String get audioDescriptionCharacterCatalogChoose =>
      'Escolher um catálogo de personagens guardado';

  @override
  String get audioDescriptionCharacterCatalogNew => 'Novo catálogo';

  @override
  String get audioDescriptionCharacterCatalogNameTitle =>
      'Catálogo de personagens';

  @override
  String get audioDescriptionCharacterCatalogNamePrompt =>
      'Como quer chamar o catálogo de personagens?';

  @override
  String get audioDescriptionCharacterCatalogNameError =>
      'Introduza um nome para o catálogo de personagens.';

  @override
  String get audioDescriptionCharacterCatalogSaved =>
      'Catálogo de personagens atualizado.';

  @override
  String get audioDescriptionCharacterCatalogSaveWarning =>
      'A audiodescrição foi criada, mas não foi possível guardar o catálogo de personagens:';

  @override
  String get audioDescriptionRecognizeScreenText =>
      'Reconhecer texto importante no ecrã e incluí-lo na audiodescrição';

  @override
  String get audioDescriptionHighDemandTitle => 'Serviço de IA muito ocupado';

  @override
  String get audioDescriptionHighDemandMessage =>
      'O serviço de IA continua indisponível após várias tentativas. Continuar a aguardar e tentar novamente?';

  @override
  String get audioDescriptionContinueWaiting => 'Continuar a aguardar';

  @override
  String get audioDescriptionStopGeneration => 'Interromper';

  @override
  String get audioDescriptionQuotaTitle => 'Quota Gemini esgotada';

  @override
  String get audioDescriptionQuotaMessage =>
      'O modelo Gemini atual esgotou a quota. Pode escolher outro modelo, continuar a aguardar ou interromper.';

  @override
  String get audioDescriptionSwitchModel => 'Escolher outro modelo';

  @override
  String get audioDescriptionOverlapTitle => 'Alternativa final';

  @override
  String get audioDescriptionOverlapMessage =>
      'Nenhuma descrição gerada cabe com segurança nos espaços sem diálogo. Quer usar a alternativa final que pode colocar narração sobre o diálogo? Nunca é ativada automaticamente.';

  @override
  String get audioDescriptionAllowOverlap => 'Usar alternativa final';

  @override
  String get audioDescriptionResumeTitle =>
      'Foi encontrado um trabalho de audiodescrição anterior';

  @override
  String get audioDescriptionResumeMessage =>
      'O Sonarpad encontrou um ponto de controlo compatível. Retomar do último segmento concluído ou recomeçar do início?';

  @override
  String get audioDescriptionResume => 'Retomar';

  @override
  String get audioDescriptionRestart => 'Recomeçar';

  @override
  String get audioDescriptionStageBriefRetry =>
      'A repetir a análise com descrições breves...';

  @override
  String get audioDescriptionBriefRetryTitle =>
      'Tentar novamente com descrições breves';

  @override
  String get audioDescriptionBriefRetryMessage =>
      'Nenhuma descrição gerada cabe com segurança nos espaços sem diálogo. Antes de permitir narração sobre os diálogos, pretende repetir uma vez a análise com descrições muito breves?';

  @override
  String get audioDescriptionRetryBrief => 'Tentar novamente no modo Breve';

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
      'Tem a certeza de que pretende cancelar a criação da audiodescrição?';

  @override
  String get audioDescriptionEditProject => 'Modificar projeto existente';

  @override
  String get audioDescriptionFindProject => 'Procurar nos Documentos Sonarpad';

  @override
  String get audioDescriptionBrowseProject => 'Procurar ficheiro…';

  @override
  String get audioDescriptionNoSavedProjects =>
      'Nenhum projeto encontrado nos Documentos Sonarpad.';

  @override
  String get audioDescriptionContinueAi => 'Continuar audiodescrição com IA';

  @override
  String get audioDescriptionNoCheckpoint =>
      'Não foi encontrada uma audiodescrição interrompida para este vídeo. Selecione o vídeo original utilizado anteriormente.';

  @override
  String get sonarTubeSaveFormatPrompt => 'Escolha o formato de gravação';

  @override
  String get sonarTubeSaveAsMp4 => 'Guardar como MP4';

  @override
  String get sonarTubeSaveAsMp3 => 'Guardar como MP3';

  @override
  String get developerReportText => 'Descrição do relato';

  @override
  String get audioDescriptionCreateVideoOutput =>
      'Guardar a audiodescrição no vídeo';

  @override
  String get audioDescriptionLoadCharacterCatalog =>
      'Carregar catálogo de personagens';

  @override
  String get audioDescriptionImportCharacterCatalog =>
      'Importar catálogo de ficheiro';

  @override
  String get audioDescriptionCharacterCatalogLoaded =>
      'Catálogo de personagens carregado.';

  @override
  String get audioDescriptionCreateWithAi => 'Criar audiodescrição com IA';

  @override
  String get settingsHomeCustomization => 'Personalizar ecrã principal';

  @override
  String get settingsHomeCustomizationHint =>
      'Escolha os elementos a mostrar e, sem categorias, a respetiva ordem.';

  @override
  String get homeCategories => 'Categorias';

  @override
  String get homeCategoriesHint =>
      'Agrupar os elementos do ecrã principal em categorias.';

  @override
  String get homeVisibleItems => 'Elementos visíveis';

  @override
  String get homeReorderItems => 'Reordenar elementos';

  @override
  String get homeResetDefaults => 'Repor predefinições';

  @override
  String get homeResetDefaultsConfirmTitle => 'Repor o ecrã principal?';

  @override
  String get homeResetDefaultsConfirmMessage =>
      'Todas as funções disponíveis voltarão a ser apresentadas, as categorias serão ativadas e as ordens personalizadas serão apagadas.';

  @override
  String get homeResetDefaultsDone =>
      'O ecrã principal foi reposto para as predefinições.';

  @override
  String get homeReorderTitle => 'Reordenar ecrã principal';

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
  String get homeOpeningHours => 'Horários de abertura';

  @override
  String get homeDirectory => 'Pesquisar locais e empresas';

  @override
  String get treccaniTitle => 'Enciclopédia Treccani';

  @override
  String get treccaniSearchLabel => 'Pesquisar na Enciclopédia Treccani';

  @override
  String get treccaniNoResults => 'Nenhuma entrada Treccani encontrada';

  @override
  String get treccaniWholeEntry => 'Entrada completa';

  @override
  String get joinMediaTitle => 'Juntar ficheiros multimédia';

  @override
  String get joinMediaDescription =>
      'Adicione dois ou mais ficheiros de áudio ou vídeo, escolha a ordem e o formato de saída e junte-os num único ficheiro.';

  @override
  String get joinMediaAddFiles => 'Adicionar ficheiros multimédia';

  @override
  String get joinMediaLoadingFiles => 'A verificar os ficheiros selecionados…';

  @override
  String get joinMediaFilesTitle => 'Ficheiros a juntar';

  @override
  String get joinMediaNoFiles => 'Ainda não foram adicionados ficheiros.';

  @override
  String get joinMediaVideoLabel => 'Vídeo';

  @override
  String get joinMediaAudioLabel => 'Áudio';

  @override
  String get joinMediaActionsHint =>
      'Ações disponíveis: Mover para cima, Mover para baixo, Remover.';

  @override
  String get joinMediaRemove => 'Remover';

  @override
  String get joinMediaOutputMp4 =>
      'Formato de saída: MP4. Os ficheiros apenas de áudio usam um ecrã preto; os vídeos sem áudio recebem uma faixa de silêncio.';

  @override
  String get joinMediaOutputMp3 => 'Formato de saída: MP3.';

  @override
  String get joinMediaJoin => 'Juntar';

  @override
  String get joinMediaFileSkipped =>
      'Um ficheiro foi ignorado porque está inacessível ou não contém áudio ou vídeo utilizável.';

  @override
  String get joinMediaFilesAdded => 'Ficheiros multimédia adicionados.';

  @override
  String get joinMediaRemoved => 'Item removido.';

  @override
  String get joinMediaNeedTwoFiles =>
      'Adicione pelo menos dois ficheiros para juntar.';

  @override
  String get joinMediaProcessing => 'A juntar ficheiros multimédia';

  @override
  String get joinMediaCancelled => 'Junção cancelada.';

  @override
  String get joinMediaFailed =>
      'Não foi possível juntar os ficheiros multimédia.';

  @override
  String get joinMediaPreparing => 'A preparar';

  @override
  String get joinMediaNormalizing => 'A preparar ficheiro';

  @override
  String get joinMediaMerging => 'A juntar ficheiros';

  @override
  String get joinMediaVerifying => 'Verificação final';

  @override
  String get joinMediaCompleting => 'A concluir';

  @override
  String get joinMediaCompleted =>
      'Junção concluída. Escolha onde guardar o ficheiro.';

  @override
  String get joinMediaFormat => 'Formato de junção';

  @override
  String get joinMediaChooseFormat => 'Escolher formato de junção';

  @override
  String get joinMediaAudioFormatHint =>
      'Com apenas ficheiros de áudio pode escolher MP3, M4A, WAV, FLAC, OGG, OPUS, AAC, WMA ou AIFF. Predefinição: MP3.';

  @override
  String get joinMediaVideoFormatHint =>
      'Com ficheiros de vídeo ou mistos pode escolher MP4, MKV, MOV, AVI, WMV, MPEG/MPG, FLV, 3GP ou TS. Predefinição: MP4.';

  @override
  String get joinMediaCancelConfirmTitle => 'Cancelar a junção?';

  @override
  String get joinMediaCancelConfirmMessage =>
      'Tem a certeza de que pretende cancelar? O processo FFmpeg em execução será interrompido.';

  @override
  String get joinMediaKeepWorking => 'Continuar';

  @override
  String get joinMediaConfirmCancel => 'Cancelar junção';

  @override
  String get joinMediaCancelling => 'A cancelar…';

  @override
  String get selectDocuments => 'Selecionar documentos';

  @override
  String get deleteSelectedDocumentsConfirmation =>
      'Eliminar permanentemente os documentos selecionados?';

  @override
  String documentsRemovedCount(int count) {
    return 'Documentos eliminados: $count.';
  }

  @override
  String get streamReconnecting => 'A tentar restabelecer a ligação…';

  @override
  String get streamPlaybackRetryMessage =>
      'O canal não iniciou. Selecione Tentar novamente para atualizar a ligação.';

  @override
  String get settingsMediaSpeedControl =>
      'Ativar o controlo de velocidade dos ficheiros multimédia';

  @override
  String get settingsMediaSpeedControlHint =>
      'Mostra o controlo de velocidade para Sonartube, podcasts e outros conteúdos gravados. As transmissões em direto estão excluídas.';

  @override
  String get settingsPreferRaiAudioDescription =>
      'Preferir audiodescrição quando disponível';

  @override
  String get settingsPreferRaiAudioDescriptionHint =>
      'Nos canais Rai, utiliza automaticamente a faixa com audiodescrição quando disponível. Desative esta opção para preferir o áudio italiano normal.';

  @override
  String get mediaPlaybackSpeed => 'Velocidade de reprodução';

  @override
  String get mediaPlaybackSpeedNormal => 'Normal';

  @override
  String get mediaPlaybackSpeedUnavailable =>
      'Esta velocidade não é suportada para este conteúdo. A velocidade anterior foi reposta.';

  @override
  String get mediaPlaybackSpeedRecoveryFailed =>
      'Não foi possível repor a velocidade. Volta a abrir o conteúdo para tentar novamente.';

  @override
  String mediaPlaybackSpeedChanged(String speed) {
    return 'Velocidade de reprodução: $speed';
  }

  @override
  String get routeServiceInvalidAddress => 'Endereço inválido';

  @override
  String routeServiceGeocodingNetworkError(int statusCode) {
    return 'Erro de rede de geocodificação: HTTP $statusCode';
  }

  @override
  String routeServiceNetworkError(int statusCode) {
    return 'Erro de rede de rota: HTTP $statusCode';
  }

  @override
  String get routeServiceServerError => 'Erro do servidor';

  @override
  String get routeServiceCalculationError =>
      'Erro de cálculo de rota do servidor';

  @override
  String get routeServiceUnauthorized =>
      'Cliente não autorizado. Atualize o Sonarpad ou verifique a configuração da app.';

  @override
  String get routeServiceStartNotFound => 'Endereço de partida não encontrado';

  @override
  String get routeServiceDestinationNotFound =>
      'Endereço de destino não encontrado';

  @override
  String get radioLanguageRo => 'Romeno';

  @override
  String get radioCountryOptionRo => 'Roménia';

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
  String get listTimestampToday => 'hoje';

  @override
  String get listTimestampYesterday => 'ontem';

  @override
  String get listTimestampDayBeforeYesterday => 'anteontem';

  @override
  String get listTimestampTomorrow => 'amanhã';

  @override
  String get listTimestampDayAfterTomorrow => 'depois de amanhã';

  @override
  String get articleTitleNotFound => 'Título não encontrado';

  @override
  String get articleUnknownTitle => 'Título desconhecido';

  @override
  String get articleAuthorPrefix => 'Por';

  @override
  String get audioDescriptionProjectEditorTitle =>
      'Modificar projeto de audiodescrição';

  @override
  String get audioDescriptionProjectOpen => 'Abrir projeto de audiodescrição';

  @override
  String get audioDescriptionProjectLabel => 'Project';

  @override
  String get audioDescriptionProjectChooseSource => 'Escolher vídeo original';

  @override
  String get audioDescriptionProjectSource => 'Original video';

  @override
  String get audioDescriptionProjectDescription => 'Descrição';

  @override
  String get audioDescriptionProjectDescriptionText => 'Texto da descrição';

  @override
  String get audioDescriptionProjectPreviewDescription =>
      'Reproduzir descrição';

  @override
  String get audioDescriptionProjectApplyText => 'Aplicar alteração';

  @override
  String get audioDescriptionProjectDeleteDescription => 'Eliminar descrição';

  @override
  String get audioDescriptionProjectDeleteConfirmation =>
      'Delete the selected description from the project?';

  @override
  String get audioDescriptionProjectCannotDeleteLast =>
      'The only description in the project cannot be deleted.';

  @override
  String get audioDescriptionProjectApplyVoice => 'Aplicar voz ao projeto';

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
  String get audioDescriptionProjectReexportMp3 => 'Exportar MP3 novamente';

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
  String get audioDescriptionProjectWorking => 'A processar projeto…';

  @override
  String get audioDescriptionProjectExported => 'Projeto exportado.';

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
  String get audioDescriptionProjectShare => 'Partilhar';

  @override
  String get audioDescriptionProjectSaveDocuments =>
      'Guardar em Documentos Sonarpad';

  @override
  String get audioDescriptionProjectSavedDocuments =>
      'Files saved in Sonarpad Documents.';

  @override
  String get audioDescriptionProjectCancel => 'Cancel';

  @override
  String get audioDescriptionProjectChooseFromFiles =>
      'Escolher vídeo dos Arquivos';

  @override
  String get audioDescriptionProjectImportFromPhotos =>
      'Importar vídeo de Fotos';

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
      'Este artigo é reservado a assinantes.';

  @override
  String wikipediaSearchHttpError(int statusCode) {
    return 'Erro da Wikipédia: $statusCode';
  }

  @override
  String wikipediaImportHttpError(int statusCode) {
    return 'Erro ao importar da Wikipédia: $statusCode';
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
  String get podcastCategoryAll => 'Todas as categorias';

  @override
  String get podcastCategoryArts => 'Artes';

  @override
  String get podcastCategoryBusiness => 'Negócios';

  @override
  String get podcastCategoryComedy => 'Comédia';

  @override
  String get podcastCategoryEducation => 'Educação';

  @override
  String get podcastCategoryFiction => 'Ficção';

  @override
  String get podcastCategoryGovernment => 'Governo';

  @override
  String get podcastCategoryHealthAndFitness => 'Saúde e fitness';

  @override
  String get podcastCategoryHistory => 'História';

  @override
  String get podcastCategoryKidsAndFamily => 'Crianças e família';

  @override
  String get podcastCategoryLeisure => 'Lazer';

  @override
  String get podcastCategoryMusic => 'Música';

  @override
  String get podcastCategoryNews => 'Notícias';

  @override
  String get podcastCategoryReligionAndSpirituality =>
      'Religião e espiritualidade';

  @override
  String get podcastCategoryScience => 'Ciência';

  @override
  String get podcastCategorySocietyAndCulture => 'Sociedade e cultura';

  @override
  String get podcastCategorySports => 'Desporto';

  @override
  String get podcastCategoryTechnology => 'Tecnologia';

  @override
  String get podcastCategoryTrueCrime => 'Crime real';

  @override
  String get podcastCategoryTvAndFilm => 'TV e cinema';

  @override
  String get podcastCategoryBooks => 'Livros';

  @override
  String get podcastCategoryDesign => 'Design';

  @override
  String get podcastCategoryFashionAndBeauty => 'Moda e beleza';

  @override
  String get podcastCategoryFood => 'Comida';

  @override
  String get podcastCategoryPerformingArts => 'Artes performativas';

  @override
  String get podcastCategoryVisualArts => 'Artes visuais';

  @override
  String get podcastCategoryCareers => 'Carreiras';

  @override
  String get podcastCategoryEntrepreneurship => 'Empreendedorismo';

  @override
  String get podcastCategoryInvesting => 'Investimentos';

  @override
  String get podcastCategoryManagement => 'Gestão';

  @override
  String get podcastCategoryMarketing => 'Marketing';

  @override
  String get podcastCategoryNonProfit => 'Sem fins lucrativos';

  @override
  String get podcastCategoryComedyInterviews => 'Entrevistas de comédia';

  @override
  String get podcastCategoryImprov => 'Improvisação';

  @override
  String get podcastCategoryStandUp => 'Stand-up';

  @override
  String get podcastCategoryCourses => 'Cursos';

  @override
  String get podcastCategoryHowTo => 'Tutoriais';

  @override
  String get podcastCategoryLanguageLearning => 'Aprendizagem de línguas';

  @override
  String get podcastCategorySelfImprovement => 'Desenvolvimento pessoal';

  @override
  String get podcastCategoryComedyFiction => 'Ficção cómica';

  @override
  String get podcastCategoryDrama => 'Drama';

  @override
  String get podcastCategoryScienceFiction => 'Ficção científica';

  @override
  String get podcastCategoryAlternativeHealth => 'Saúde alternativa';

  @override
  String get podcastCategoryFitness => 'Fitness';

  @override
  String get podcastCategoryMedicine => 'Medicina';

  @override
  String get podcastCategoryMentalHealth => 'Saúde mental';

  @override
  String get podcastCategoryNutrition => 'Nutrição';

  @override
  String get podcastCategorySexuality => 'Sexualidade';

  @override
  String get podcastCategoryEducationForKids => 'Educação para crianças';

  @override
  String get podcastCategoryParenting => 'Parentalidade';

  @override
  String get podcastCategoryPetsAndAnimals => 'Animais de estimação';

  @override
  String get podcastCategoryStoriesForKids => 'Histórias para crianças';

  @override
  String get podcastCategoryAnimationAndManga => 'Animação e manga';

  @override
  String get podcastCategoryAutomotive => 'Automóveis';

  @override
  String get podcastCategoryAviation => 'Aviação';

  @override
  String get podcastCategoryCrafts => 'Artesanato';

  @override
  String get podcastCategoryGames => 'Jogos';

  @override
  String get podcastCategoryHobbies => 'Passatempos';

  @override
  String get podcastCategoryHomeAndGarden => 'Casa e jardim';

  @override
  String get podcastCategoryVideoGames => 'Videojogos';

  @override
  String get podcastCategoryMusicCommentary => 'Comentários musicais';

  @override
  String get podcastCategoryMusicHistory => 'História da música';

  @override
  String get podcastCategoryMusicInterviews => 'Entrevistas musicais';

  @override
  String get podcastCategoryBusinessNews => 'Notícias de economia';

  @override
  String get podcastCategoryDailyNews => 'Notícias diárias';

  @override
  String get podcastCategoryEntertainmentNews => 'Notícias de entretenimento';

  @override
  String get podcastCategoryNewsCommentary => 'Comentários às notícias';

  @override
  String get podcastCategoryPolitics => 'Política';

  @override
  String get podcastCategorySportsNews => 'Notícias de desporto';

  @override
  String get podcastCategoryTechNews => 'Notícias de tecnologia';

  @override
  String get podcastCategoryBuddhism => 'Budismo';

  @override
  String get podcastCategoryChristianity => 'Cristianismo';

  @override
  String get podcastCategoryHinduism => 'Hinduísmo';

  @override
  String get podcastCategoryIslam => 'Islão';

  @override
  String get podcastCategoryJudaism => 'Judaísmo';

  @override
  String get podcastCategoryReligion => 'Religião';

  @override
  String get podcastCategorySpirituality => 'Espiritualidade';

  @override
  String get podcastCategoryAstronomy => 'Astronomia';

  @override
  String get podcastCategoryChemistry => 'Química';

  @override
  String get podcastCategoryEarthSciences => 'Ciências da Terra';

  @override
  String get podcastCategoryLifeSciences => 'Ciências da vida';

  @override
  String get podcastCategoryMathematics => 'Matemática';

  @override
  String get podcastCategoryNaturalSciences => 'Ciências naturais';

  @override
  String get podcastCategoryNature => 'Natureza';

  @override
  String get podcastCategoryPhysics => 'Física';

  @override
  String get podcastCategorySocialSciences => 'Ciências sociais';

  @override
  String get podcastCategoryDocumentary => 'Documentários';

  @override
  String get podcastCategoryPersonalJournals => 'Diários pessoais';

  @override
  String get podcastCategoryPhilosophy => 'Filosofia';

  @override
  String get podcastCategoryPlacesAndTravel => 'Lugares e viagens';

  @override
  String get podcastCategoryRelationships => 'Relações';

  @override
  String get podcastCategoryBaseball => 'Basebol';

  @override
  String get podcastCategoryBasketball => 'Basquetebol';

  @override
  String get podcastCategoryCricket => 'Críquete';

  @override
  String get podcastCategoryFantasySports => 'Desporto fantasy';

  @override
  String get podcastCategoryFootball => 'Futebol americano';

  @override
  String get podcastCategoryGolf => 'Golfe';

  @override
  String get podcastCategoryHockey => 'Hóquei';

  @override
  String get podcastCategoryRugby => 'Râguebi';

  @override
  String get podcastCategoryRunning => 'Corrida';

  @override
  String get podcastCategorySoccer => 'Futebol';

  @override
  String get podcastCategorySwimming => 'Natação';

  @override
  String get podcastCategoryTennis => 'Ténis';

  @override
  String get podcastCategoryVolleyball => 'Voleibol';

  @override
  String get podcastCategoryWilderness => 'Vida selvagem';

  @override
  String get podcastCategoryWrestling => 'Luta';

  @override
  String get podcastCategoryAfterShows => 'Depois do programa';

  @override
  String get podcastCategoryFilmHistory => 'História do cinema';

  @override
  String get podcastCategoryFilmInterviews => 'Entrevistas sobre cinema';

  @override
  String get podcastCategoryFilmReviews => 'Críticas de filmes';

  @override
  String get podcastCategoryTvReviews => 'Críticas de TV';

  @override
  String get weatherConditionClearSky => 'Céu limpo';

  @override
  String get weatherConditionMainlyClear => 'Predominantemente limpo';

  @override
  String get weatherConditionPartlyCloudy => 'Parcialmente nublado';

  @override
  String get weatherConditionOvercast => 'Encoberto';

  @override
  String get weatherConditionFog => 'Nevoeiro';

  @override
  String get weatherConditionRimeFog => 'Nevoeiro com geada';

  @override
  String get weatherConditionLightDrizzle => 'Chuvisco fraco';

  @override
  String get weatherConditionModerateDrizzle => 'Chuvisco moderado';

  @override
  String get weatherConditionDenseDrizzle => 'Chuvisco intenso';

  @override
  String get weatherConditionLightFreezingDrizzle => 'Chuvisco gelado fraco';

  @override
  String get weatherConditionDenseFreezingDrizzle => 'Chuvisco gelado intenso';

  @override
  String get weatherConditionLightRain => 'Chuva fraca';

  @override
  String get weatherConditionModerateRain => 'Chuva moderada';

  @override
  String get weatherConditionHeavyRain => 'Chuva intensa';

  @override
  String get weatherConditionLightFreezingRain => 'Chuva gelada fraca';

  @override
  String get weatherConditionHeavyFreezingRain => 'Chuva gelada intensa';

  @override
  String get weatherConditionLightSnowfall => 'Neve fraca';

  @override
  String get weatherConditionModerateSnowfall => 'Neve moderada';

  @override
  String get weatherConditionHeavySnowfall => 'Neve intensa';

  @override
  String get weatherConditionSnowGrains => 'Grãos de neve';

  @override
  String get weatherConditionLightRainShowers => 'Aguaceiros fracos';

  @override
  String get weatherConditionModerateRainShowers => 'Aguaceiros moderados';

  @override
  String get weatherConditionViolentRainShowers => 'Aguaceiros violentos';

  @override
  String get weatherConditionLightSnowShowers => 'Aguaceiros de neve fracos';

  @override
  String get weatherConditionHeavySnowShowers => 'Aguaceiros de neve intensos';

  @override
  String get weatherConditionThunderstorm => 'Trovoada';

  @override
  String get weatherConditionThunderstormLightHail =>
      'Trovoada com granizo fraco';

  @override
  String get weatherConditionThunderstormHeavyHail =>
      'Trovoada com granizo intenso';

  @override
  String get documentsImportFromFiles => 'Importar de Arquivos';

  @override
  String get sonarTubeOpenUrl => 'Abrir URL';

  @override
  String get sonarTubeUrlPrompt => 'Cole o URL de um vídeo do YouTube';

  @override
  String get sonarMusicAll => 'Tudo';

  @override
  String get sonarMusicSong => 'Músicas';

  @override
  String get sonarMusicVideo => 'Vídeos musicais';

  @override
  String get sonarMusicAlbum => 'Álbuns';

  @override
  String get sonarMusicAllAlbums => 'Todos os álbuns';

  @override
  String get sonarMusicArtist => 'Artistas';

  @override
  String get sonarMusicPlaylist => 'Playlists';

  @override
  String get sonarMusicFavorites => 'Favoritos';

  @override
  String get sonarMusicRecent => 'Ouvidos recentemente';

  @override
  String get sonarMusicOpen => 'Abrir URL';

  @override
  String get sonarMusicLoad => 'Carregar mais';

  @override
  String get sonarMusicArtistOpen => 'Ir para artista';

  @override
  String get sonarMusicAlbumOpen => 'Ir para álbum';

  @override
  String get sonarMusicPlayAll => 'Reproduzir tudo';

  @override
  String get sonarMusicShare => 'Compartilhar';

  @override
  String get sonarMusicAdd => 'Adicionar aos favoritos';

  @override
  String get sonarMusicRemove => 'Remover dos favoritos';

  @override
  String get sonarMusicEmpty => 'Sem resultados';

  @override
  String get sonarMusicInvalid => 'Não é possível abrir';

  @override
  String get sonarMusicDescription => 'Descrição';

  @override
  String get sonarMusicShuffle => 'Aleatório';

  @override
  String get sonarMusicSave => 'Guardar multimédia';

  @override
  String get sonarMusicSuggest => 'Sugestões';

  @override
  String get sonarMusicSearchHint => 'Música, artista ou álbum';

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
  String get cloudFilePickerLoading => 'A carregar ficheiro';

  @override
  String get cloudFilePickerPreparing => 'A preparar ficheiro da nuvem…';

  @override
  String get cloudFilePickerUnknownSize => 'A carregar…';

  @override
  String get cloudFilePickerCancelling => 'Cancelando…';

  @override
  String get audioPlaybackNotificationChannelName => 'Reprodução de áudio';

  @override
  String get documentExportFallbackName => 'Documento';

  @override
  String get documentExportAudiobookSuffix => 'audiolivro';

  @override
  String get convertMediaWavFloat32 => '32 bits de vírgula flutuante';

  @override
  String get cloudFilePickerCopying => 'A copiar o ficheiro para o Sonarpad';

  @override
  String get audioDescriptionNonverbalVocals =>
      'Permitir descrições durante vocalizações não verbais';

  @override
  String get importVideoFromGallery => 'Escolher da galeria';

  @override
  String get sharedVideoOpen => 'Abrir vídeo';

  @override
  String get videoTypeUnavailable => 'Não é possível abrir este tipo de vídeo.';

  @override
  String get developerReportEmailOptional =>
      'Email (opcional, para receber resposta)';

  @override
  String get developerReportEmailInvalid =>
      'Introduza um email válido ou deixe o campo vazio.';

  @override
  String get convertMediaDestination => 'Destino dos ficheiros convertidos';

  @override
  String get exportAskEveryTime => 'Perguntar sempre';

  @override
  String get selectAudioTrack => 'Selecionar faixa de áudio';

  @override
  String get radioSearchSongWithSonarMusic =>
      'Pesquisar a música com o SonarMusic';

  @override
  String get radioRecognizeSong => 'Reconhecer música';

  @override
  String get radioSongListening => 'A reconhecer a música…';

  @override
  String get radioSongNoMatch => 'Música não reconhecida.';

  @override
  String get radioSongFailed =>
      'Não foi possível identificar a música. Tente novamente.';

  @override
  String get castToDevice => 'Transmitir para um dispositivo';

  @override
  String get castAirPlay => 'Escolher um dispositivo AirPlay';

  @override
  String get castFormatRejected => 'Este dispositivo não suporta este formato.';

  @override
  String get castNoDevices =>
      'Nenhum dispositivo encontrado. Verifique se usam a mesma rede Wi-Fi e tente novamente.';

  @override
  String get castFailure =>
      'A transmissão falhou ou a ligação foi perdida. Pode continuar neste dispositivo.';

  @override
  String get castResumeHere => 'Continuar neste dispositivo';

  @override
  String get settingsShowCast =>
      'Mostrar «Transmitir para um dispositivo» nos leitores compatíveis';

  @override
  String get castStop => 'Parar transmissão';

  @override
  String get settingsHideCalendarSaints => 'Ocultar os santos no calendário';

  @override
  String get markdownFormat => 'Markdown (.md)';

  @override
  String get htmlFormat => 'HTML (.html)';

  @override
  String get recordingNotAdvancing =>
      'A gravação não está a receber novos dados. Verifica a ligação e reinicia-a se necessário.';

  @override
  String get sonarTubeChannelCourses => 'Cursos';

  @override
  String get sonarTubeChannelPodcasts => 'Podcasts';

  @override
  String get favoriteVideosLatest => 'Vídeos mais recentes';

  @override
  String get favoriteVideosTitle => 'Vídeos mais recentes dos favoritos';

  @override
  String get favoriteVideosPartial =>
      'Não foi possível carregar alguns canais. São apresentados os vídeos dos outros canais.';

  @override
  String get favoritesSortAlphabetically => 'Ordenar alfabeticamente';

  @override
  String get saveMediaContent => 'Guardar conteúdo';

  @override
  String get saveMp4WithAudiodescription => 'MP4 com audiodescrição';

  @override
  String get audioDescriptionProjectSegment => 'Segmento a analisar novamente';

  @override
  String get audioDescriptionProjectReanalyze =>
      'Analisar novamente o segmento';

  @override
  String get audioDescriptionProjectReanalyzeConfirm =>
      'Analisar novamente o segmento selecionado? Os textos atualizados substituirão as descrições correspondentes, mantendo os tempos guardados. Novas descrições serão adicionadas apenas nos espaços disponíveis. Será necessário voltar a exportar o ficheiro com audiodescrição.';

  @override
  String get convertMediaDocumentAudiobookHint =>
      'Para transformar um documento num audiolivro, vá a Documentos → Importar de Ficheiros. Após a importação, escolha Exportar documento → Audiolivro MP3 (.mp3).';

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
      'O RaiPlay não devolveu um endereço reproduzível após várias tentativas. O conteúdo pode estar temporariamente indisponível. Tente novamente mais tarde.';

  @override
  String get concertsTicketOneLogin => 'Iniciar sessão na sua conta TicketOne';

  @override
  String get concertsTicketOneRegister => 'Criar uma nova conta TicketOne';

  @override
  String get savePdfWithoutPassword => 'Guardar PDF sem palavra-passe';

  @override
  String get pdfUnprotectedCopyDescription =>
      'Guarde uma cópia do PDF sem palavra-passe, preservando a disposição e o conteúdo. O PDF original permanece inalterado.';

  @override
  String get onlineDictionaryTitle => 'Dicionário online';

  @override
  String get onlineDictionaryWord => 'Palavra:';

  @override
  String get onlineDictionaryLanguage => 'Idioma do dicionário:';

  @override
  String get onlineDictionaryDefinitions => 'Definições';

  @override
  String get onlineDictionarySynonyms => 'Sinónimos';

  @override
  String get onlineDictionaryNotFound => 'Palavra não encontrada.';

  @override
  String get onlineDictionaryLimited =>
      'Resultado muito longo. Refine a busca.';

  @override
  String get onlineDictionaryTranslation => 'Idioma da tradução do dicionário:';

  @override
  String get onlineDictionaryNone => 'Nenhuma';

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
  String get podcastRecorderTitle => 'Gravar podcast';

  @override
  String get podcastRecorderHint =>
      'Grave apenas o microfone. A música de fundo opcional é adicionada no fim. Os volumes aplicam-se a toda a gravação. Use auscultadores para não gravar o leitor de ecrã pelos altifalantes. Ative a gravação em segundo plano para mudar de aplicação ou bloquear o ecrã; caso contrário, a gravação fica em pausa. O estéreo depende do microfone e do dispositivo.';

  @override
  String get podcastRecorderMicVolume => 'Volume do microfone';

  @override
  String get podcastRecorderMusicVolume => 'Volume da música de fundo';

  @override
  String get podcastRecorderListenToMusic =>
      'Ouvir a música de fundo durante a gravação. Use auscultadores para evitar que o microfone capte também a música de fundo.';

  @override
  String get podcastRecorderChooseMusic =>
      'Escolher música de fundo (opcional)';

  @override
  String get podcastRecorderRemoveMusic => 'Remover música de fundo';

  @override
  String get podcastRecorderReady =>
      'Gravação pronta. Ajuste os volumes, ouça e guarde.';

  @override
  String get podcastRecorderRecovered =>
      'Gravação anterior recuperada. Pode ouvi-la e guardá-la.';

  @override
  String get podcastRecorderPermission =>
      'Permita o acesso ao microfone nas definições do dispositivo para gravar.';

  @override
  String get podcastRecorderLeave =>
      'Sair? A gravação será parada e conservada para a próxima abertura.';

  @override
  String get podcastRecorderDiscard =>
      'Eliminar esta gravação? Qualquer cópia já guardada em Documentos será mantida.';

  @override
  String get podcastRecorderChooseIntro => 'Escolher abertura (opcional)';

  @override
  String get podcastRecorderChooseOutro => 'Escolher encerramento (opcional)';

  @override
  String get podcastRecorderRemoveIntro => 'Remover abertura';

  @override
  String get podcastRecorderRemoveOutro => 'Remover encerramento';

  @override
  String get dutch => 'Neerlandês';

  @override
  String get newsTranslateToInterface => 'Traduzir para português';

  @override
  String get newsTranslationCompleted => 'Tradução concluída';

  @override
  String get newsTranslating => 'A traduzir';

  @override
  String get newsShowOriginal => 'Mostrar artigo original';

  @override
  String get newsTranslationFailed =>
      'A tradução falhou. Tente novamente; o artigo original continua disponível.';

  @override
  String get newsTranslationPartial =>
      'Tradução parcial: ocorreu um erro. São mostradas apenas as partes já traduzidas. Pode voltar ao artigo original.';

  @override
  String get translateDocument => 'Traduzir documento';

  @override
  String get translationTargetLanguage => 'Idioma de destino';

  @override
  String get startTranslation => 'Iniciar tradução';

  @override
  String get documentTranslatedSuffix => 'traduzido';

  @override
  String get documentTranslationPartial =>
      'Tradução parcial: um erro interrompeu a tradução. O novo documento contém as partes já traduzidas. O original não foi alterado.';

  @override
  String get documentTranslationTextOnly =>
      'A tradução será guardada num novo documento de texto (.txt), sem a formatação original.';

  @override
  String get translatorTitle => 'Tradutor';

  @override
  String get translationSourceLanguage => 'Idioma de origem';

  @override
  String get translationDetectLanguage => 'Detetar automaticamente';

  @override
  String get translationInputText => 'Texto a traduzir';

  @override
  String get translationChooseFile => 'Escolher ficheiro';

  @override
  String get translationResult => 'Resultado da tradução';

  @override
  String get translationTranslatedText => 'Texto traduzido';

  @override
  String get translationOriginalText => 'Texto original';

  @override
  String get translationSave => 'Guardar tradução';

  @override
  String get translationLibraryDocuments => 'Documentos · Sonarpad';

  @override
  String get sonarTubeChooseTranscriptLanguage =>
      'Escolher o idioma da transcrição';

  @override
  String get sonarTubeAutomaticCaptions => 'Legendas geradas automaticamente';

  @override
  String get mediaCutterSaveScope => 'O que guardar';

  @override
  String get mediaCutterSaveAll => 'Guardar todo o ficheiro';

  @override
  String mediaCutterSaveOnlyPart(int part) {
    return 'Guardar apenas a parte $part';
  }

  @override
  String get mediaCutterExportVideo => 'Exportar áudio como vídeo';

  @override
  String get mediaCutterAudioOnly => 'Apenas áudio';

  @override
  String get mediaCutterBlackVideo => 'Vídeo com imagem preta';

  @override
  String get mediaCutterImageVideo => 'Vídeo com imagem escolhida';

  @override
  String get mediaCutterChooseImage => 'Escolher imagem';

  @override
  String get mediaCutterGoToTime => 'Ir para o tempo…';

  @override
  String get mediaCutterTimeHint => 'Segundos, mm:ss ou hh:mm:ss';

  @override
  String get mediaCutterInvalidTime =>
      'Introduza um tempo válido dentro da duração do ficheiro.';

  @override
  String get mediaCutterClearMarkers => 'Limpar marcadores';

  @override
  String get mediaCutterMarkersCleared =>
      'Marcadores limpos. Os cortes aplicados são mantidos.';

  @override
  String get mediaCutterInsertMedia => 'Inserir outro ficheiro…';

  @override
  String get mediaCutterInsertBefore => 'Inserir antes de…';

  @override
  String get mediaCutterAtEnd => 'No fim';

  @override
  String get mediaCutterMediaInserted =>
      'Ficheiro inserido. Os cortes e efeitos existentes são mantidos.';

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
      'O SonarPad não conseguiu terminar de guardar os dados de sincronização neste dispositivo. Tente novamente.';

  @override
  String get cloudSyncFailed =>
      'Sync failed. Local data is preserved. Check your connection and retry. If this device was revoked, disconnect it and connect again.';

  @override
  String get cloudSyncBadCode =>
      'Invalid or expired code. Generate a new code on the other device.';

  @override
  String get cloudSyncCollections => 'Favoritos e coleções';

  @override
  String get cloudSyncPreferences => 'Preferências dos módulos';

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
  String get clearFavorites => 'Limpar favoritos';

  @override
  String get confirmClearFavorites =>
      'Tem a certeza de que pretende remover todos os favoritos desta secção?';

  @override
  String get clearPodcastSubscriptions => 'Remover todas as subscrições';

  @override
  String get confirmClearPodcastSubscriptions =>
      'Tem a certeza de que pretende remover todas as subscrições de podcasts? Os ficheiros transferidos não serão eliminados.';

  @override
  String get podcastRecorderChannels => 'Canais de gravação';

  @override
  String get podcastRecorderMono => 'Mono';

  @override
  String get podcastRecorderStereo => 'Estéreo';

  @override
  String get podcastRecorderBackground => 'Continuar a gravar em segundo plano';

  @override
  String get alphabeticalSortCompleted => 'Ordenação alfabética concluída.';

  @override
  String get weatherDailySituation => 'Previsão do dia';

  @override
  String get podcastBookmarks => 'Marcadores de podcasts';

  @override
  String get podcastNoBookmarks => 'Nenhum marcador de podcast.';

  @override
  String audioDescriptionRepairText(
    String time,
    String actual,
    String available,
  ) {
    return 'A descrição em $time dura $actual s; o espaço disponível é de $available s. Quer encurtar o texto?';
  }

  @override
  String get mediaCutterAudioCutMode => 'Modo de corte de áudio';

  @override
  String get mediaCutterAudioCutAuto =>
      'Automático: sem recodificação quando possível';

  @override
  String get mediaCutterAudioCutPrecise => 'Corte preciso com recodificação';

  @override
  String recordingScheduleMissed(String title) {
    return 'A gravação agendada de «$title» não foi concluída: o Sonarpad foi reaberto após o fim do programa.';
  }

  @override
  String get manageAllBookmarks => 'Gerir todos os marcadores';

  @override
  String get noSavedBookmarks => 'Nenhum marcador guardado.';

  @override
  String get deleteAllBookmarks => 'Eliminar todos os marcadores';

  @override
  String get deleteAllBookmarksConfirmation =>
      'Eliminar todos os marcadores? Os documentos e ficheiros multimédia não serão eliminados.';

  @override
  String get splitDocument => 'Dividir documento';

  @override
  String get splitMethod => 'Método de divisão';

  @override
  String get splitByParts => 'Dividir em partes';

  @override
  String get splitByCharacters => 'Dividir por número de caracteres';

  @override
  String get splitPartCount => 'Número de partes';

  @override
  String get splitCharacterCount => 'Caracteres por parte';

  @override
  String get splitCustom => 'Personalizado';

  @override
  String splitRange(int max) {
    return 'Introduza um número entre 1 e $max.';
  }

  @override
  String splitSaved(int count) {
    return 'Partes guardadas em Documentos: $count.';
  }

  @override
  String get splitMediaFile => 'Dividir ficheiro multimédia';

  @override
  String get la7ProtectedContentTitle => 'Conteúdo protegido';

  @override
  String get la7RetryInSafari => 'Tentar novamente no Safari';

  @override
  String get la7OpenProtectedEpisodePrompt =>
      'Pretende reproduzir o episódio no navegador integrado do Sonarpad? Se a LA7 apresentar um aviso de cookies, o Sonarpad escolherá continuar sem aceitar.';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get libraReadingTest => 'Testar a leitura com Libra TTS';

  @override
  String get libraReadingTestInfo =>
      'Nina lerá duas vezes o mesmo boletim curto em italiano. Você pode parar o teste a qualquer momento. Os tempos serão salvos no diagnóstico.';

  @override
  String get libraExportEngine =>
      'Libra TTS. Voz de qualidade gerada inteiramente no dispositivo. A geração pode demorar.';

  @override
  String get libraTtsName => 'Libra TTS';

  @override
  String get libraCpuChoose => 'Quantas threads você quer usar na leitura?';

  @override
  String libraCpuResult(int threads, String seconds) {
    return '$threads threads, tempo médio de $seconds segundos';
  }

  @override
  String libraCpuApplied(int threads) {
    return 'O Libra TTS agora usará $threads threads.';
  }

  @override
  String get libraCpuTest =>
      'Testar a velocidade do Libra TTS com diferentes números de threads';

  @override
  String get libraCpuTestDone =>
      'Teste concluído. Os tempos estão no registro que você pode compartilhar ao enviar o diagnóstico.';

  @override
  String get libraRemoveModel => 'Remover o modelo do Libra TTS do dispositivo';

  @override
  String get libraRemoveConfirmation =>
      'Quer excluir o modelo do Libra TTS? Você poderá baixá-lo novamente quando usar uma voz do Libra.';

  @override
  String get libraModelRemoved =>
      'O modelo do Libra TTS foi excluído do dispositivo.';

  @override
  String get libraModelBusy =>
      'O modelo do Libra TTS está em uso. Tente novamente quando a operação terminar.';

  @override
  String get libraDownloadPrompt =>
      'Baixar as vozes do Libra TTS para ler sem internet? O download tem 778 MB. Reserve 3 GB de espaço livre para a instalação.';

  @override
  String get cinemaTrailerRegion =>
      'Este trailer não está disponível no seu país.';

  @override
  String get cinemaNoPlayableFormat =>
      'O YouTube não oferece um formato reproduzível para este trailer.';

  @override
  String get convertMediaVideoQuality => 'Qualidade do vídeo';

  @override
  String get convertMediaOriginalQuality => 'Qualidade original';

  @override
  String sonarTubeScheduledVideoUnavailable(String schedule) {
    return '$schedule. O vídeo ainda não está disponível.';
  }

  @override
  String get filterByLetter => 'Filtrar por letra';

  @override
  String get sonarpadAudiodescriptionsSearchLabel =>
      'Pesquisar audiodescrições do Sonarpad';

  @override
  String get goToPreviousFile => 'Ir para o arquivo anterior';

  @override
  String get goToNextFile => 'Ir para o próximo arquivo';

  @override
  String get playEntireFolder => 'Reproduzir toda a pasta';

  @override
  String get resumeFolderPlayback => 'Continuar a reprodução da pasta';

  @override
  String get documentsSortByDateAdded => 'Ordenar por data de adição';

  @override
  String get documentsSortedByDateAdded =>
      'Documentos ordenados por data de adição, do mais recente para o mais antigo.';

  @override
  String get hideVideoControls => 'Ocultar controles de vídeo';

  @override
  String get showVideoControls => 'Mostrar controles de vídeo';

  @override
  String get audioDescriptionDialogueOverlap =>
      'Permitir audiodescrições durante diálogos e comentários';

  @override
  String get placesPhoneQuery => 'Digite o número de telefone';

  @override
  String get placesPhoneInvalid =>
      'Digite um número de telefone válido com DDD ou código do país.';

  @override
  String get routeDeparture => 'Partida';

  @override
  String get routeLeaveNow => 'Partir agora';

  @override
  String get routeLeaveAt => 'Partir às';

  @override
  String get routeDepartureTimeZone => 'Fuso horário da partida';

  @override
  String get placesPeopleSearch => 'Pesquisar pessoas';

  @override
  String get placesPhoneSearch => 'Pesquisar um número de telefone';

  @override
  String get cloudSyncConfirmDeletions => 'Confirmar exclusões';

  @override
  String get cloudSyncDeleteOutgoing =>
      'Excluir estes itens da nuvem e dos outros dispositivos? Escolha Não se não solicitou estas exclusões.';

  @override
  String get cloudSyncDeleteIncoming =>
      'Excluir estes itens deste dispositivo conforme a nuvem? Escolha Não se não solicitou estas exclusões.';

  @override
  String get cloudSyncDeletionPending =>
      'Remoção inesperada bloqueada. Só são propagadas eliminações solicitadas explicitamente.';

  @override
  String get cloudSyncFavoriteArticles => 'Artigos favoritos';

  @override
  String get routeTransit => 'Transporte público';

  @override
  String get placesCategory => 'Categoria';

  @override
  String get placesAddress => 'Endereço';

  @override
  String get placesPhone => 'Telefone';

  @override
  String get placesWebsite => 'Site';

  @override
  String get placesRating => 'Avaliação: %stars% de 5 estrelas';

  @override
  String get placesReviews => ' (%count% avaliações)';

  @override
  String get placesUnavailable => 'não disponível';

  @override
  String get placesStatus => 'Status de funcionamento';

  @override
  String get placesHours => 'Horário de funcionamento';

  @override
  String get placesHoursMissing => 'Horário não disponível';

  @override
  String get placesToday => 'Hoje';

  @override
  String get placesTomorrow => 'Amanhã';

  @override
  String get placesRange => 'das %start% às %end%';

  @override
  String get placesNextDay => ' do dia seguinte';

  @override
  String get placesQuery => 'Digite um lugar ou empresa';

  @override
  String get placesLocation => 'Cidade / Endereço (opcional)';

  @override
  String get appTitle => 'Sonarpad';

  @override
  String get appLanguage => 'Idioma do app';

  @override
  String get settingsTheme => 'Tema do app';

  @override
  String get settingsThemeSystem => 'Sistema';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Escuro';

  @override
  String get settingsWeatherTemperatureUnit =>
      'Unidade de temperatura da meteorologia';

  @override
  String get weatherTemperatureCelsius => 'Celsius (°C)';

  @override
  String get weatherTemperatureFahrenheit => 'Fahrenheit (°F)';

  @override
  String get homeSemanticsLabel => 'Sonarpad, tela principal';

  @override
  String get settings => 'Configurações';

  @override
  String get settingsHint => 'Abrir configurações';

  @override
  String get info => 'Informações';

  @override
  String get infoHint => 'Abrir informações sobre o app';

  @override
  String get categoryReading => 'Leitura e documentos';

  @override
  String get categoryMedia => 'Mídia e entretenimento';

  @override
  String get sonarTubeTitle => 'SonarTube';

  @override
  String get sonarTubeSearchLabel => 'Pesquisar vídeos, canais ou listas';

  @override
  String get sonarTubeSearchType => 'Tipo de pesquisa';

  @override
  String get sonarTubeSearchAll => 'Tudo';

  @override
  String get sonarTubeSearchPlaylists => 'Playlists';

  @override
  String get sonarTubeSearchChannels => 'Canais';

  @override
  String get calendarReminderHasTime => 'Definir um horário';

  @override
  String get sonarTubeSearchPrompt =>
      'Digite uma pesquisa para encontrar vídeos, canais ou playlists.';

  @override
  String get sonarTubeNoResults => 'Nenhum vídeo encontrado.';

  @override
  String get sonarTubeLoadMore => 'Carregar mais resultados';

  @override
  String get sonarTubeVideo => 'Vídeo';

  @override
  String get sonarTubeChannel => 'Canal';

  @override
  String get sonarTubePlaylist => 'Playlist';

  @override
  String get sonarTubeLive => 'Ao vivo';

  @override
  String get sonarTubeResolving => 'Preparando o vídeo…';

  @override
  String get sonarTubeFavorites => 'Favoritos';

  @override
  String get sonarTubeSortVideos => 'Ordenar vídeos';

  @override
  String get sonarTubeSortNewest => 'Mais recentes';

  @override
  String get sonarTubeSortOldest => 'Mais antigos';

  @override
  String get sonarTubeSortPopular => 'Populares';

  @override
  String get sonarTubeVideoFavorites => 'Vídeos favoritos';

  @override
  String get sonarTubeChannelFavorites => 'Canais favoritos';

  @override
  String get sonarTubeNoVideoFavorites => 'Nenhum vídeo ou playlist favorito.';

  @override
  String get sonarTubeNoChannelFavorites => 'Nenhum canal favorito.';

  @override
  String get sonarTubeAddChannelFavorite => 'Adicionar canal aos favoritos';

  @override
  String get sonarTubeRemoveChannelFavorite => 'Remover canal dos favoritos';

  @override
  String get sonarTubeRecentVideos => 'Vídeos recentes';

  @override
  String get sonarTubeDeleteRecentVideo => 'Excluir vídeo';

  @override
  String get sonarTubeNoRecentVideos => 'Nenhum vídeo recente.';

  @override
  String get sonarTubeConfirmClearHistory =>
      'Deseja realmente limpar o histórico de vídeos recentes?';

  @override
  String get sonarTubeNoFavorites =>
      'Nenhum vídeo, canal ou playlist nos favoritos.';

  @override
  String get sonarTubeAddFavorite => 'Adicionar aos favoritos';

  @override
  String get sonarTubeShareVideo => 'Compartilhar vídeo';

  @override
  String get sonarTubePreviousTrack => 'Ir para o vídeo anterior';

  @override
  String get sonarTubeNextTrack => 'Ir para o próximo vídeo';

  @override
  String get sonarTubeShareChannel => 'Compartilhar canal';

  @override
  String get sonarTubeSharePlaylist => 'Compartilhar playlist';

  @override
  String get sonarTubeRemoveFavorite => 'Remover dos favoritos';

  @override
  String sonarTubeFavoriteAdded(String name) {
    return '$name foi adicionado aos favoritos.';
  }

  @override
  String sonarTubeFavoriteRemoved(String name) {
    return '$name foi removido dos favoritos.';
  }

  @override
  String get categoryUtilities => 'Pesquisas e utilitários';

  @override
  String get voiceDictionaryTitle => 'Dicionário de voz';

  @override
  String get voiceDictionaryAdd => 'Adicionar entradas ao dicionário';

  @override
  String get voiceDictionaryOriginalWord => 'Palavra original';

  @override
  String get voiceDictionaryReplacementWord => 'Palavra substituta';

  @override
  String get voiceDictionaryMatchCase => 'Distinguir maiúsculas e minúsculas';

  @override
  String get voiceDictionaryIgnoreCase => 'Ignorar maiúsculas e minúsculas';

  @override
  String get voiceDictionaryEntries => 'Entradas do dicionário';

  @override
  String get voiceDictionaryEmpty => 'Nenhuma entrada no dicionário.';

  @override
  String get voiceDictionaryRemove => 'Remover entrada selecionada';

  @override
  String get voiceDictionaryOriginalRequired => 'Digite a palavra original.';

  @override
  String get convertMediaTitle => 'Converter mídia';

  @override
  String get convertMediaInput => 'Arquivo para converter';

  @override
  String get convertMediaOutput => 'Pasta de destino';

  @override
  String get convertMediaImage => 'Imagem';

  @override
  String get convertMediaBrowse => 'Procurar...';

  @override
  String get convertMediaFormat => 'Formato';

  @override
  String get convertMediaBitrate => 'Bitrate (kbps)';

  @override
  String get convertMediaOggQuality => 'Qualidade (q)';

  @override
  String get convertMediaFlacCompression => 'Nível de compressão';

  @override
  String get convertMediaWavBitDepth => 'Profundidade de bits WAV';

  @override
  String get convertMediaReady => 'Pronto.';

  @override
  String get convertMediaRunning => 'Convertendo...';

  @override
  String get convertMediaDone => 'Conversão concluída.';

  @override
  String get convertMediaButton => 'Converter';

  @override
  String get convertMediaNoInput => 'Selecione um arquivo para converter.';

  @override
  String get convertMediaNoOutput => 'Selecione uma pasta de destino.';

  @override
  String get convertMediaOutputNotWritable =>
      'A pasta escolhida não está diretamente acessível. O arquivo será salvo na pasta interna do Sonarpad; quando a conversão terminar, você poderá compartilhá-lo ou salvá-lo no app Arquivos.';

  @override
  String get convertMediaNoImage => 'Selecione uma imagem para o vídeo.';

  @override
  String get convertMediaSamePath =>
      'O arquivo convertido deve ser diferente do arquivo de origem.';

  @override
  String get convertMediaInvalidBitrate =>
      'Digite um bitrate válido entre 64 e 320 kbps.';

  @override
  String convertMediaFailed(Object error) {
    return 'A conversão falhou: $error';
  }

  @override
  String get donations => 'Doações';

  @override
  String get donationsHint => 'Apoiar o desenvolvimento do Sonarpad';

  @override
  String get loading => 'Carregando';

  @override
  String get ttsVoiceLanguage => 'Idioma da voz TTS';

  @override
  String get ttsVoice => 'Voz TTS';

  @override
  String get saveSettings => 'Salvar configurações';

  @override
  String get settingsSaved => 'Configurações salvas.';

  @override
  String get settingsSavedTitle => 'Configurações salvas';

  @override
  String get sonarpadCodeValidTitle => 'Código válido';

  @override
  String get sonarpadCodeValidMessage =>
      'O código Sonarpad está correto. Configurações salvas.';

  @override
  String get sonarpadCodeInvalidTitle => 'Código inválido';

  @override
  String get sonarpadCodeInvalidMessage =>
      'O código Sonarpad não é válido. Verifique se o copiou sem espaços adicionais.';

  @override
  String get streamingEditionChanges =>
      'Ampliamos o suporte à reprodução de áudio e vídeo por streaming.';

  @override
  String get audioCatalogChanges =>
      'Ouça audiolivros do LibriVox e áudios do Internet Archive por streaming. Identifique músicas no rádio com o Shazam.';

  @override
  String get saveCatalogLink => 'Salvar link em Documentos';

  @override
  String get catalogLinkSaved => 'Link salvo em Documentos.';

  @override
  String get podcastEditionChanges =>
      'Crie audiodescrições com IA para seus vídeos, identifique personagens com o TMDB e grave podcasts com o microfone. Pesquise podcasts no Apple Podcasts e no Spreaker e ouça os episódios online sem salvá-los no dispositivo.';

  @override
  String get localMediaEditionDescription =>
      'Com o Sonarpad, você pode ler e editar documentos, ouvir textos e acompanhar as notícias. Você pode reproduzir, converter, cortar e juntar seus arquivos de áudio e vídeo e retomar a reprodução a partir dos marcadores.';

  @override
  String get readingEditionDescription =>
      'Esta versão do Sonarpad permite ler e editar documentos, ouvir textos com síntese de voz e consultar notícias. A seção Mídia e os catálogos de áudio do LibriVox e do Internet Archive não estão incluídos.';

  @override
  String get infoDescription =>
      'Sonarpad é um aplicativo simples com muitas funções. Pensado para ser acessível com VoiceOver para pessoas cegas ou com deficiência visual, permite ouvir notícias, pesquisar e assinar podcasts, importar artigos da Wikipédia, adicionar documentos à biblioteca, salvá-los e editá-los. Sonarpad é atualizado constantemente e cada função foi pensada para facilitar a vida diária.';

  @override
  String get infoAuthor => 'Autor: Ambrogio Riili';

  @override
  String get donationsIntro =>
      'Sonarpad foi criado inicialmente para atender a necessidades pessoais, mas com o tempo se tornou um aplicativo mais completo. Seu desenvolvimento exige trabalho constante: melhorar funções, corrigir erros, explorar novas ideias e testar cuidadosamente cada função.\n\nSe o Sonarpad for útil para você e quiser apoiar seu desenvolvimento, pode fazer uma doação.';

  @override
  String get donationsPaypalDesc =>
      'Você pode doar pelo PayPal usando este link:\nhttps://www.paypal.me/ambrogio86\nSe possível, adicione “Sonarpad” como observação do pagamento.';

  @override
  String get donationsBankDesc =>
      'Você também pode fazer uma doação por transferência bancária para a conta em nome de Ambrogio Riili.\nIBAN: IT77W0306901020100000064149\nSe possível, use uma descrição clara, por exemplo “Sonarpad”.';

  @override
  String get donationsThanks =>
      'Quem apoiar o projeto será mencionado no aplicativo e no repositório GitHub, a menos que prefira permanecer anônimo ou usar um pseudônimo.\n\nObrigado a Jiri Holzinger e Paola Vagata pela contribuição.\nPela tradução tcheca, obrigado a Radek Žalud e Jiri Holzinger.\nPela tradução espanhola, obrigado a Arturo Fernandez Rivas.\n\nUm grande agradecimento a Leonardo Graziano, Paolo Marcelli, Tiziano Ferraro e a todo o grupo Tecnologia accessibile por todo o apoio para melhorar, a cada dia, este maravilhoso projeto.';

  @override
  String get news => 'Notícias';

  @override
  String get newsHint => 'Abrir notícias do Google News RSS';

  @override
  String get podcasts => 'Podcasts';

  @override
  String get podcastsHint => 'Assine podcasts, reproduza ou baixe episódios';

  @override
  String get importFromWikipedia => 'Wikipedia';

  @override
  String get wikipediaHint =>
      'Pesquisar um artigo da Wikipédia e importar o texto';

  @override
  String get newsCategoryTop => 'Destaques';

  @override
  String get settingsHomeGrouping =>
      'Agrupar os ícones da página inicial em categorias';

  @override
  String get settingsHomeGroupingHint =>
      'Se desativado, os ícones principais aparecem em uma única lista, sem subpastas.';

  @override
  String get newsCategoryMyCity => 'Minha cidade';

  @override
  String get newsLocalCityLabel => 'Digite sua cidade';

  @override
  String get newsLocalCityHint => 'Corrige a cidade usada para notícias locais';

  @override
  String get update => 'Atualizar';

  @override
  String get moveUp => 'Mover para cima';

  @override
  String get moveDown => 'Mover para baixo';

  @override
  String get hide => 'Excluir';

  @override
  String get moveToPosition => 'Mover para a posição';

  @override
  String positionLabel(int position, String targetName) {
    return 'Posição $position: antes de $targetName';
  }

  @override
  String get positionLabelLast => 'Última posição';

  @override
  String get restoreHiddenSources => 'Restaurar fontes excluídas';

  @override
  String get addCustomNewsSource => 'Adicionar fonte RSS personalizada';

  @override
  String get newsSourceName => 'Nome da fonte ou do site';

  @override
  String get newsSourceUrlOrSearch =>
      'URL do site, feed RSS ou palavra de pesquisa';

  @override
  String get deleteNewsSource => 'Remover';

  @override
  String get importRssSourcesFromOpml => 'Importar fontes RSS de OPML';

  @override
  String get exportRssSourcesToOpml => 'Exportar fontes RSS para OPML';

  @override
  String rssImportComplete(int count) {
    return 'Fontes RSS importadas: $count';
  }

  @override
  String rssImportError(Object error) {
    return 'Erro ao importar RSS: $error';
  }

  @override
  String get rssExportComplete => 'Fontes RSS exportadas';

  @override
  String rssExportError(Object error) {
    return 'Erro ao exportar RSS: $error';
  }

  @override
  String get articleTextSemantics => 'Texto do artigo';

  @override
  String get newsLanguage => 'Idioma das notícias';

  @override
  String get loadingNews => 'Carregando notícias';

  @override
  String error(Object error) {
    return 'Erro: $error';
  }

  @override
  String get noNewsFound => 'Nenhuma notícia encontrada';

  @override
  String get loadingArticle => 'Carregando artigo';

  @override
  String get noFullArticleFound =>
      'Artigo completo indisponível. Mostrando o resumo do feed.';

  @override
  String get italian => 'Italiano';

  @override
  String get english => 'Inglês';

  @override
  String get french => 'Francês';

  @override
  String get spanish => 'Espanhol';

  @override
  String get german => 'Alemão';

  @override
  String get newsSource => 'Fonte de notícias';

  @override
  String get article => 'Artigo';

  @override
  String get articlePreview => 'Prévia do artigo';

  @override
  String get readFullArticle => 'Ler artigo completo';

  @override
  String get extractingReaderArticleText => 'Extraindo texto em modo leitor...';

  @override
  String get extractingVisibleArticleText =>
      'Extraindo texto visível da página...';

  @override
  String source(String source) {
    return 'Fonte: $source';
  }

  @override
  String get readyStatus => 'Pronto.';

  @override
  String get preparingEdgeTts => 'Preparando leitura Edge TTS em blocos...';

  @override
  String get noTextToRead => 'Não há texto para ler.';

  @override
  String chunkCreated(int index, int total) {
    return 'Bloco $index de $total criado. Leitura em andamento...';
  }

  @override
  String playingChunk(int index, int total, int size) {
    return 'Reproduzindo bloco $index de $total ($size bytes)...';
  }

  @override
  String readingFinished(int readyChunks, int totalChunks, String libraryPath) {
    return 'Leitura concluída. Blocos criados: $readyChunks/$totalChunks. Biblioteca: $libraryPath';
  }

  @override
  String get libraryNotSpecified => 'não especificada';

  @override
  String get readingStopped => 'Leitura parada.';

  @override
  String edgeTtsError(Object error) {
    return 'Erro de Edge TTS: $error';
  }

  @override
  String audioChunksReady(int readyChunks, int totalChunks) {
    return 'Blocos de áudio prontos: $readyChunks / $totalChunks';
  }

  @override
  String get readingInProgress => 'Leitura em andamento...';

  @override
  String get readWithEdgeTts => 'Iniciar leitura';

  @override
  String get stopReading => 'Parar leitura';

  @override
  String get startReading => 'Iniciar leitura';

  @override
  String get resumeReading => 'Retomar leitura';

  @override
  String get pauseReading => 'Pausar leitura';

  @override
  String get openOriginalArticle => 'Abrir artigo original';

  @override
  String get searchPodcasts => 'Pesquisar podcasts';

  @override
  String get podcastName => 'Nome do podcast';

  @override
  String get podcastSearchHint =>
      'Exemplo: tecnologia, história, nome do podcast...';

  @override
  String get searchCountry => 'País da pesquisa';

  @override
  String get browsePodcastCountries => 'Explorar por país';

  @override
  String get podcastCountries => 'Países dos podcasts';

  @override
  String get podcastCategory => 'Categoria de podcast';

  @override
  String get browsePodcastCategories => 'Explorar categorias';

  @override
  String get selectedPodcastCategory => 'Categoria selecionada';

  @override
  String get selectedRecently => 'escolha recente';

  @override
  String get podcastCategories => 'Categorias de podcasts';

  @override
  String get countryItaly => 'Itália';

  @override
  String get countryUnitedStatesEnglish => 'Estados Unidos / Inglês';

  @override
  String get countryUnitedKingdom => 'Reino Unido';

  @override
  String get countrySpain => 'Espanha';

  @override
  String get countryFrance => 'França';

  @override
  String get searchInProgress => 'Pesquisa em andamento...';

  @override
  String get newsReadArticles => 'Artigos lidos';

  @override
  String get weatherRecentCities => 'Cidades recentes';

  @override
  String podcastResultsFound(int count) {
    return '$count podcasts encontrados';
  }

  @override
  String podcastSearchError(Object error) {
    return 'Erro na pesquisa de podcasts: $error';
  }

  @override
  String subscribedTo(String title) {
    return 'Você assinou $title.';
  }

  @override
  String subscriptionError(Object error) {
    return 'Erro ao assinar: $error';
  }

  @override
  String podcastSubscriptionError(Object error) {
    return 'Erro ao assinar o podcast: $error';
  }

  @override
  String get searchResults => 'Resultados da pesquisa';

  @override
  String get podcastInfo => 'Informações do podcast';

  @override
  String get podcastQuickSubscribe => 'Inscrição rápida';

  @override
  String get subscribe => 'Assinar';

  @override
  String get openPodcast => 'Abrir podcast';

  @override
  String get viewEpisodes => 'Ver episódios';

  @override
  String get podcastAuthor => 'Autor';

  @override
  String get noPodcastDescription => 'Nenhuma descrição disponível.';

  @override
  String get noPodcastResults => 'Nenhum podcast encontrado.';

  @override
  String get loadingPodcastInfo => 'Carregando informações do podcast';

  @override
  String get podcastArtwork => 'Imagem do podcast';

  @override
  String get addFeedUrlManually => 'Adicionar URL do feed RSS manualmente';

  @override
  String get podcastFeedUrl => 'URL do feed RSS do podcast';

  @override
  String get subscribeFromUrl => 'Assinar a partir de uma URL';

  @override
  String get subscribedPodcasts => 'Podcasts assinados';

  @override
  String get noSubscribedPodcasts =>
      'Você ainda não assina nenhum podcast. Pesquise um podcast e toque em um resultado para assinar.';

  @override
  String get localAudioFiles => 'Arquivos de áudio locais';

  @override
  String get noLocalAudioFiles => 'Nenhum arquivo de áudio local encontrado.';

  @override
  String get importAudioFromITunes => 'Importar arquivos de áudio locais';

  @override
  String localAudioFilesFound(int count) {
    return 'Arquivos de áudio locais encontrados: $count';
  }

  @override
  String get importPodcastsFromFile => 'Importar podcasts de arquivo';

  @override
  String get exportPodcastsToFile => 'Exportar podcasts para arquivo OPML';

  @override
  String podcastImportComplete(int count) {
    return 'Podcasts importados: $count';
  }

  @override
  String podcastImportError(Object error) {
    return 'Erro ao importar podcasts: $error';
  }

  @override
  String get podcastInvalidOpmlFile =>
      'Arquivo inválido. Selecione um arquivo OPML ou XML.';

  @override
  String get podcastExportComplete => 'Podcasts exportados';

  @override
  String podcastExportError(Object error) {
    return 'Erro ao exportar podcasts: $error';
  }

  @override
  String get loadingEpisodes => 'Carregando episódios';

  @override
  String get noAudioEpisodesFound =>
      'Nenhum episódio de áudio encontrado no feed.';

  @override
  String get episodes => 'Episódios';

  @override
  String get episodeActions => 'Ações do episódio';

  @override
  String downloaded(String path) {
    return 'Baixado: $path';
  }

  @override
  String episodeError(Object error) {
    return 'Erro do episódio: $error';
  }

  @override
  String get play => 'Reproduzir';

  @override
  String get pause => 'Pausar';

  @override
  String get rewind15s => 'Recuar 15s';

  @override
  String get forward15s => 'Avançar 15s';

  @override
  String get stop => 'Parar';

  @override
  String get back => 'Voltar';

  @override
  String get goToHome => 'Ir para a tela inicial';

  @override
  String get episodePlayer => 'Leitor de episódios';

  @override
  String nowPlayingTitle(String title) {
    return 'Reproduzindo: $title';
  }

  @override
  String get loadingEpisodeAudio => 'Carregando áudio do episódio';

  @override
  String get playbackPosition => 'Posição';

  @override
  String playbackPositionValue(String position, String duration) {
    return '$position de $duration';
  }

  @override
  String get adjustVolume => 'Ajustar volume';

  @override
  String volumeValue(int percentage) {
    return 'Volume: $percentage%';
  }

  @override
  String get download => 'Baixar';

  @override
  String get searchWikipedia => 'Pesquisar na Wikipédia';

  @override
  String get wikipediaLanguage => 'Idioma da Wikipédia';

  @override
  String get search => 'Pesquisar';

  @override
  String get wikipediaSearch => 'Pesquisa na Wikipédia';

  @override
  String get wikipediaImporting => 'Importação da Wikipédia';

  @override
  String get noWikipediaResults => 'Nenhum resultado encontrado na Wikipédia';

  @override
  String get wikipediaImportMode => 'Modo de importação';

  @override
  String get wikipediaImportWholeArticle => 'Artigo completo';

  @override
  String get documents => 'Documentos';

  @override
  String get documentsHint => 'Abrir biblioteca de documentos';

  @override
  String get documentLibrary => 'Biblioteca de documentos';

  @override
  String get addToLibrary => 'Adicionar à biblioteca';

  @override
  String get documentImportSelectionMode =>
      'Quer selecionar um documento ou vários documentos?';

  @override
  String get documentImportSingle => 'Um documento';

  @override
  String get documentImportMultiple => 'Vários documentos';

  @override
  String get noDocuments => 'Não há documentos. Adicione um arquivo.';

  @override
  String get noDocumentsInLibrary => 'Não há documentos na biblioteca.';

  @override
  String get documentAdded => 'Documento adicionado';

  @override
  String get documentsAdded => 'Documentos adicionados';

  @override
  String get importDocumentsFromITunes =>
      'Importar documentos do iTunes / Apple Devices';

  @override
  String sharedDocumentsImportComplete(int count) {
    return 'Documentos importados do iTunes / Apple Devices: $count';
  }

  @override
  String libraryLoadError(Object error) {
    return 'Erro ao carregar a biblioteca: $error';
  }

  @override
  String fileOpenError(Object error) {
    return 'Erro ao abrir o arquivo: $error';
  }

  @override
  String get filePathUnavailable => 'Caminho do arquivo indisponível.';

  @override
  String fileInaccessible(String name) {
    return 'Arquivo inacessível: $name';
  }

  @override
  String documentAddError(Object error) {
    return 'Erro ao adicionar o documento: $error';
  }

  @override
  String documentRemoveError(Object error) {
    return 'Erro ao excluir: $error';
  }

  @override
  String get noExportableTextFound => 'Nenhum texto exportável encontrado.';

  @override
  String get modifiedDocumentNoExportableText =>
      'O documento modificado não contém texto exportável.';

  @override
  String get documentRemoved => 'Documento excluído';

  @override
  String get folderRemoved => 'Pasta excluída';

  @override
  String get removeFolder => 'Excluir pasta';

  @override
  String get removeDocument => 'Excluir documento';

  @override
  String get writeNewDocument => 'Escrever novo documento';

  @override
  String get addDocumentToLibraryHint =>
      'Adicionar documento à biblioteca. Procura os arquivos do dispositivo e adiciona-os.';

  @override
  String get documentTypeLabel => 'Documento';

  @override
  String get documentPosition => 'Posição do documento';

  @override
  String get documentRemainingLessThanOneMinute => 'menos de 1 minuto restante';

  @override
  String documentRemainingMinutes(int minutes) {
    return 'cerca de $minutes minutos restantes';
  }

  @override
  String documentRemainingHours(int hours) {
    return 'cerca de $hours horas restantes';
  }

  @override
  String documentRemainingHoursMinutes(int hours, int minutes) {
    return 'cerca de $hours horas e $minutes minutos restantes';
  }

  @override
  String get folderTypeLabel => 'Pasta';

  @override
  String documentAddedOn(String date) {
    return 'adicionado em $date';
  }

  @override
  String documentTypeDescription(String extension) {
    return 'tipo $extension';
  }

  @override
  String get openFolderHint => 'Toque duas vezes para abrir a pasta';

  @override
  String get openDocumentHint =>
      'Toque duas vezes para abrir e ler o documento';

  @override
  String removeItem(String name) {
    return 'Excluir $name';
  }

  @override
  String get removePodcast => 'Excluir podcast';

  @override
  String get podcastRemoved => 'Podcast excluído';

  @override
  String get documentPickerError => 'Erro ao abrir o arquivo';

  @override
  String get readDocument => 'Ler documento';

  @override
  String get documentReaderTitle => 'Leitor de documentos';

  @override
  String get documentReaderEditHint =>
      'Toque num parágrafo para editá-lo. Deslize para cima ou para baixo para adicionar um marcador.';

  @override
  String get goToDocumentStart => 'Ir para o início do documento';

  @override
  String get goToDocumentEnd => 'Ir para o fim do documento';

  @override
  String get documentParagraphSelectionStartAction =>
      'Iniciar seleção de parágrafos';

  @override
  String get documentParagraphSelectionTapHint =>
      'O modo de seleção está ativo. Toque duas vezes para selecionar ou desmarcar este parágrafo.';

  @override
  String get documentParagraphSelectionStarted =>
      'O modo de seleção está ativo. Parágrafo selecionado. Toque duas vezes nos outros parágrafos para selecioná-los.';

  @override
  String documentParagraphSelectedAnnouncement(int count) {
    return 'Parágrafo selecionado. Total selecionado: $count.';
  }

  @override
  String documentParagraphDeselectedAnnouncement(int count) {
    return 'Parágrafo desmarcado. Total selecionado: $count.';
  }

  @override
  String documentParagraphSelectionCount(int count) {
    return 'Selecionados: $count';
  }

  @override
  String get documentDeleteSelectedParagraphs =>
      'Excluir parágrafos selecionados';

  @override
  String documentDeleteSelectedParagraphsConfirmation(int count) {
    return 'Excluir os parágrafos selecionados? Total: $count.';
  }

  @override
  String documentSelectedParagraphsDeleted(int count) {
    return 'Parágrafos excluídos: $count.';
  }

  @override
  String get documentExitParagraphSelection => 'Sair da seleção de parágrafos';

  @override
  String get documentParagraphSelectionExited => 'Modo de seleção desativado.';

  @override
  String get documentBookmarkHintSet =>
      'Deslize para cima ou para baixo para definir um marcador.';

  @override
  String get documentEditParagraphActionHint =>
      'Toque duas vezes para editar este parágrafo. ';

  @override
  String get documentBookmarkHintReplace =>
      'Deslize para cima ou para baixo para excluir o marcador existente ou substituí-lo por este parágrafo.';

  @override
  String get documentSetBookmarkAction => 'Adicionar novo marcador';

  @override
  String get documentRemoveBookmarkAction => 'Excluir marcador';

  @override
  String get documentReplaceBookmarkAction =>
      'Excluir e adicionar um novo marcador';

  @override
  String get searchInDocument => 'Pesquisar no documento';

  @override
  String get documentIndex => 'Índice';

  @override
  String get documentSearchFieldLabel => 'Texto de pesquisa';

  @override
  String get documentSearchFieldHint => 'Palavra ou frase para pesquisar';

  @override
  String get documentSearchEmptyQuery => 'Digite o texto que quer pesquisar.';

  @override
  String get documentSearchResultsTitle =>
      'Resultados da pesquisa no documento';

  @override
  String noDocumentSearchResults(String query) {
    return 'Não foram encontrados resultados para $query.';
  }

  @override
  String documentSearchResultParagraph(int number) {
    return 'Parágrafo $number';
  }

  @override
  String get edit => 'Editar';

  @override
  String get save => 'Salvar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get settingsReadingEngine => 'Motor de leitura';

  @override
  String get settingsEdgeTtsQuality => 'Edge TTS (alta qualidade online)';

  @override
  String get settingsSystemVoices => 'Vozes do sistema (VoiceOver / Google)';

  @override
  String get settingsNoSystemVoices => 'Não há vozes do sistema disponíveis.';

  @override
  String get settingsDefaultVoiceHint => 'Voz predefinida';

  @override
  String get settingsDefaultVoice => 'Predefinida';

  @override
  String get settingsVoiceSpeed => 'Velocidade: ';

  @override
  String get settingsVoicePitch => 'Tom: ';

  @override
  String get settingsVoiceSpeedLabel => 'Velocidade de leitura';

  @override
  String get settingsVoicePitchLabel => 'Tom';

  @override
  String get settingsTestVoice => 'Testar voz';

  @override
  String get settingsTestingVoice => 'Testando...';

  @override
  String get settingsVoiceTestText =>
      'Olá, este é um teste de leitura do Sonarpad.';

  @override
  String settingsVoiceTestError(Object error) {
    return 'Erro no teste da voz: $error';
  }

  @override
  String settingsVoiceSaveError(Object error) {
    return 'Erro ao salvar a voz TTS: $error';
  }

  @override
  String get settingsUnsavedTitle => 'Alterações não salvas';

  @override
  String get settingsUnsavedMessage =>
      'Você tem alterações não salvas. Deseja salvá-las antes de sair?';

  @override
  String get settingsExitWithoutSaving => 'Sair sem salvar';

  @override
  String get settingsSystemLanguage => 'Idioma do sistema';

  @override
  String get settingsSystemVoice => 'Voz do sistema';

  @override
  String get settingsAutoBookmark => 'Ativar marcador automático em mídia';

  @override
  String get settingsDocumentBookmarkHint =>
      'Retome a leitura dos documentos de onde parou.';

  @override
  String get manageDocumentBookmarks => 'Gerenciar marcadores de documentos';

  @override
  String get settingsLandscapeVideoHint =>
      'Mostrar vídeos em tela cheia na horizontal.';

  @override
  String get settingsPodcastMediaSpeedHint =>
      'Mostrar o controle de velocidade de reprodução de arquivos de mídia.';

  @override
  String get settingsAutoBookmarkHint =>
      'O áudio ou vídeo continuará a partir do ponto onde ficou.';

  @override
  String get settingsDocumentSliderStep => 'Passo do controle dos documentos';

  @override
  String get settingsDocumentSliderStepHint =>
      'Define quanto o controle da posição do documento avança ou recua ao deslizar para cima ou para baixo.';

  @override
  String get settingsReadingSleepTimer =>
      'Temporizador de suspensão da leitura';

  @override
  String get settingsReadingSleepTimerOff => 'Desativado';

  @override
  String settingsReadingSleepTimerMinutes(int minutes) {
    return '$minutes minutos';
  }

  @override
  String get settingsReadingSleepTimerHint =>
      'Interrompe automaticamente a leitura do documento atual após o tempo escolhido e salva o ponto de parada. A contagem recomeça sempre que a leitura de um documento é iniciada.';

  @override
  String get documentReadingSleepTimerStopped =>
      'Temporizador de suspensão: leitura parada e posição salva.';

  @override
  String get settingsSeekStep => 'Passo de avanço/recuo';

  @override
  String get aiChatIntro =>
      'Sou a inteligência artificial do Sonarpad. Como posso ajudar?';

  @override
  String get meteoTitle => 'Meteorologia';

  @override
  String get weatherCity => 'Cidade';

  @override
  String get weatherCityHint => 'Exemplo: Roma';

  @override
  String get weatherCityNotFound => 'Cidade não encontrada';

  @override
  String get weatherSearchError => 'Erro durante a pesquisa';

  @override
  String get weatherToday => 'Hoje';

  @override
  String get weatherCurrentSituation => 'Situação atual';

  @override
  String get weatherTomorrow => 'Amanhã';

  @override
  String get weatherChooseDay => 'Escolher dia';

  @override
  String get tvRecordingChooseDay => 'Escolher dia';

  @override
  String get weatherCurrentTemperature => 'Temperatura atual';

  @override
  String get weatherMaxTemperature => 'Temperatura máxima';

  @override
  String get weatherMinTemperature => 'Temperatura mínima';

  @override
  String get weatherPrecipitation => 'Precipitação';

  @override
  String get weatherPrecipitationProbability => 'Probabilidade de precipitação';

  @override
  String get weatherWind => 'Vento';

  @override
  String get weatherRelativeHumidity => 'Humidade relativa';

  @override
  String get settingsSecretCode => 'Código secreto Sonarpad';

  @override
  String get settingsRequestCode => 'Solicitar código';

  @override
  String get settingsPasteCode => 'Colar código';

  @override
  String get settingsCancel => 'Cancelar';

  @override
  String get settingsSend => 'Enviar';

  @override
  String get settingsFillFieldsCode => 'Preencha todos os campos.';

  @override
  String get settingsName => 'Nome';

  @override
  String get settingsSurname => 'Sobrenome';

  @override
  String get settingsEmail => 'E-mail';

  @override
  String get settingsOperatingSystem => 'Sistema operacional';

  @override
  String settingsCodeRequestBody(
    String name,
    String surname,
    String email,
    String os,
  ) {
    return 'Nome: $name; Sobrenome: $surname; E-mail: $email; Sistema operacional: $os';
  }

  @override
  String get settingsNameOptional => 'Nome (opcional)';

  @override
  String get settingsMessageOptional => 'Mensagem (opcional)';

  @override
  String get settingsVerifyCodeAndSave => 'Verificando e salvando...';

  @override
  String get settingsViewSysLog => 'Ver registro do sistema';

  @override
  String settingsMailOpenError(Object error) {
    return 'Erro ao abrir o e-mail: $error';
  }

  @override
  String get ok => 'OK';

  @override
  String get yes => 'Sim';

  @override
  String get no => 'Não';

  @override
  String get invia => 'Enviar';

  @override
  String get saveArticle => 'Salvar artigo';

  @override
  String get shareArticle => 'Compartilhar artigo';

  @override
  String get shareArticleAsTxt => 'Compartilhar artigo como TXT';

  @override
  String get articleSavedSuccess => 'Artigo salvo em Documentos';

  @override
  String get annulla => 'Cancelar';

  @override
  String get compilaTuttiICampiPerRichiedereIlCodice =>
      'Preencha todos os campos para solicitar o código.';

  @override
  String get selectFolder => 'Selecionar pasta';

  @override
  String get shareOriginalFile => 'Compartilhar arquivo original';

  @override
  String get exportDocument => 'Exportar documento';

  @override
  String get exportFolderZip => 'Exportar pasta como ZIP';

  @override
  String get exportFormatPrompt => 'Em que formato quer exportar o documento?';

  @override
  String get textFormat => 'Texto (.txt)';

  @override
  String get pdfFormat => 'PDF (.pdf)';

  @override
  String get docxFormat => 'DOCX (.docx)';

  @override
  String get epubFormat => 'EPUB (.epub)';

  @override
  String get exportError => 'Erro de exportação';

  @override
  String get newFolder => 'Nova pasta';

  @override
  String get folderNameHint => 'Nome da pasta';

  @override
  String get create => 'Criar';

  @override
  String get createNewFolder => 'Criar nova pasta';

  @override
  String get importExternalSources => 'Importar de fontes externas';

  @override
  String get importExternalSourcesTitle => 'Fontes externas';

  @override
  String get importFromDropbox => 'Importar documentos do Dropbox';

  @override
  String get importFromProjectGutenberg => 'Importar do Project Gutenberg';

  @override
  String get projectGutenbergImportUnavailable =>
      'A importação do Project Gutenberg ainda não está disponível.';

  @override
  String get importFromInternetArchive => 'Importar do Internet Archive';

  @override
  String get internetArchiveTitle => 'Internet Archive';

  @override
  String get internetArchiveSearchLabel => 'Pesquisar áudio';

  @override
  String get internetArchiveSourceLabel => 'Fonte';

  @override
  String get internetArchiveOldTimeRadio => 'Rádio antigua';

  @override
  String get internetArchiveSpeeches => 'Discursos históricos';

  @override
  String get internetArchiveLiveMusic => 'Live Music Archive';

  @override
  String get internetArchiveNoItemsFound => 'Nenhum áudio encontrado.';

  @override
  String get saveAudioInDocuments => 'Salvar áudio em Documentos';

  @override
  String get audioSavedInDocuments => 'Áudio salvo em Documentos.';

  @override
  String get noAudioTracksAvailable => 'Não há faixas de áudio disponíveis.';

  @override
  String get importFromLibriVox => 'Importar do LibriVox';

  @override
  String get gutenbergSearchLabel => 'Pesquisar livro ou autor';

  @override
  String get sourceLanguageLabel => 'Idioma';

  @override
  String get noGutenbergBooksFound => 'Nenhum livro encontrado.';

  @override
  String get loadMore => 'Carregar mais';

  @override
  String sourceLanguageValue(String language) {
    return 'Idioma: $language';
  }

  @override
  String get gutenbergImportAndRead => 'Importar e ler';

  @override
  String get gutenbergImporting => 'Importando...';

  @override
  String get librivoxSearchLabel => 'Pesquisar audiolivro';

  @override
  String get noLibrivoxAudiobooksFound => 'Nenhum audiolivro encontrado.';

  @override
  String get librivoxAudiobookSaved => 'Audiolivro salvo em Documentos.';

  @override
  String get librivoxSaveAudiobook => 'Salvar audiolivro em Documentos';

  @override
  String get librivoxSaving => 'Salvando...';

  @override
  String get librivoxNoAudioTracks => 'Não há faixas de áudio disponíveis.';

  @override
  String get librivoxNotTextExportable =>
      'Os audiolivros do LibriVox não podem ser exportados como texto.';

  @override
  String sourceDurationValue(String duration) {
    return 'Duração: $duration';
  }

  @override
  String get importFromPoetryDb => 'Importar do PoetryDB';

  @override
  String get poetryDbSearchLabel => 'Pesquisar poema';

  @override
  String get poetryDbSearchBy => 'Pesquisar por';

  @override
  String get poetryDbSearchByTitle => 'Título';

  @override
  String get poetryDbSearchByAuthor => 'Autor';

  @override
  String get poetryDbNoPoemsFound => 'Nenhum poema encontrado.';

  @override
  String poetryDbLineCount(int count) {
    return '$count versos';
  }

  @override
  String get moveDocument => 'Mover documento';

  @override
  String get documentMoved => 'Movido com sucesso';

  @override
  String get outOfFolder => 'Fora da pasta';

  @override
  String get moveToAnotherFolder => 'Mover para outra pasta...';

  @override
  String get ttsError => 'Erro de síntese de voz';

  @override
  String get editParagraph => 'Editar parágrafo';

  @override
  String get editParagraphTextField => 'Campo de texto para editar o parágrafo';

  @override
  String get editParagraphHint => 'Editar o texto do parágrafo';

  @override
  String get applyAndSave => 'Aplicar e salvar';

  @override
  String get textEditedAndSaved => 'Texto editado e salvo no documento atual.';

  @override
  String get saveError => 'Erro ao salvar';

  @override
  String get docSavedInLibrary => 'Documento salvo na biblioteca';

  @override
  String get saveInLibrary => 'Salvar na biblioteca';

  @override
  String get documentTextLabel => 'Texto do documento';

  @override
  String get modifiedInSonarpad => 'Modificado no Sonarpad';

  @override
  String get noTextAvailableForDocument =>
      'Não há texto disponível para este documento.';

  @override
  String bookmarkSet(int index) {
    return 'Marcador definido no parágrafo $index.';
  }

  @override
  String get bookmarkRemoved => 'Marcador excluído.';

  @override
  String get docEmpty => 'O documento está vazio';

  @override
  String get docSavedSuccessfully => 'Documento salvo com sucesso!';

  @override
  String get writeDocument => 'Escrever documento';

  @override
  String get documentTitleOptional => 'Título (opcional)';

  @override
  String get documentTitleHint => 'Exemplo: Notas de compra';

  @override
  String get documentTextField => 'Texto do documento';

  @override
  String get documentTextHint => 'Comece a escrever aqui...';

  @override
  String get newDocumentDefaultName => 'Novo_Documento';

  @override
  String get saving => 'Salvando...';

  @override
  String get saveDocument => 'Salvar documento';

  @override
  String get addRssSource => 'Adicionar fonte RSS';

  @override
  String get add => 'Adicionar';

  @override
  String get errorPrefix => 'Erro';

  @override
  String versionBuild(String version, String buildNumber) {
    return 'Versão $version (Build $buildNumber)';
  }

  @override
  String get whatIsNew => 'Novidades';

  @override
  String whatIsNewInVersion(String version) {
    return 'Novidades da versão $version';
  }

  @override
  String changelogLoadError(Object error) {
    return 'Erro ao carregar as novidades: $error';
  }

  @override
  String get visitSonarpadSite => 'Visitar o site do Sonarpad';

  @override
  String visitSonarpadSiteWithUrl(String url) {
    return 'Visitar o site do Sonarpad: $url';
  }

  @override
  String get nowPlaying => 'Reproduzindo';

  @override
  String openImportedDocument(String name) {
    return 'Deseja abrir “$name”?';
  }

  @override
  String get fileImported => 'Arquivo importado';

  @override
  String importZipError(Object error) {
    return 'Erro ao importar ZIP: $error';
  }

  @override
  String get dropboxLoginPrompt =>
      'Faça login no Dropbox para importar seus documentos.';

  @override
  String get loginToDropbox => 'Fazer login no Dropbox';

  @override
  String get logoutFromDropbox => 'Sair do Dropbox';

  @override
  String get dropboxLoginFailed => 'Falha no login ou login cancelado';

  @override
  String dropboxLoadFolderError(Object error) {
    return 'Erro ao carregar a pasta: $error';
  }

  @override
  String dropboxImportError(Object error) {
    return 'Erro de importação: $error';
  }

  @override
  String get retry => 'Tentar novamente';

  @override
  String get goBack => '.. Voltar';

  @override
  String get noSupportedFilesInFolder =>
      'Não há arquivos compatíveis nesta pasta.';

  @override
  String get articleNotFound => 'Artigo não encontrado.';

  @override
  String get errorOpening => 'Erro ao abrir';

  @override
  String get recentSearches => 'Pesquisas recentes';

  @override
  String get recentArticles => 'Artigos recentes';

  @override
  String get clearHistory => 'Limpar histórico';

  @override
  String get confirmClearHistory =>
      'Quer mesmo limpar todas as pesquisas recentes?';

  @override
  String get clear => 'Limpar';

  @override
  String get noRecentSearches => 'Não há pesquisas recentes.';

  @override
  String get logCopiedToClipboard =>
      'Registro copiado para a área de transferência';

  @override
  String get logCleared => 'Log limpo';

  @override
  String get parafarmacoDetailReadyAnnouncement =>
      'Ficha do produto carregada. Deslize para a direita para escolher as secções.';

  @override
  String get systemLog => 'Registro do sistema';

  @override
  String get clearSystemLog => 'Limpar registro';

  @override
  String get copySystemLog => 'Copiar registro';

  @override
  String get sendLogToDeveloper => 'Enviar relato';

  @override
  String get developerLogNameOptional => 'Nome (opcional)';

  @override
  String get developerLogSend => 'Enviar';

  @override
  String get developerLogSending => 'Enviando relato...';

  @override
  String get developerLogSent => 'Relato enviado ao desenvolvedor.';

  @override
  String get developerLogSendFailed =>
      'Não foi possível enviar o relato. Tente novamente mais tarde.';

  @override
  String get donateWithPaypal => 'Doar com PayPal';

  @override
  String get bankTransferTitle => 'Transferência bancária';

  @override
  String get enableVideo => 'Ativar vídeo';

  @override
  String get calendar => 'Calendário';

  @override
  String get calendarHint =>
      'Abrir o calendário com santos, feriados e lembretes';

  @override
  String get saintOfTheDay => 'Santo do dia';

  @override
  String get quoteOfTheDay => 'Citação do dia';

  @override
  String get reminders => 'Lembretes';

  @override
  String get addReminder => 'Adicionar lembrete';

  @override
  String get removeReminder => 'Remover lembrete';

  @override
  String get noReminders => 'Sem lembretes';

  @override
  String get writeReminder => 'Escreva seu lembrete aqui...';

  @override
  String get saveReminder => 'Salvar';

  @override
  String get cancelReminder => 'Cancelar';

  @override
  String get backToToday => 'Voltar a hoje';

  @override
  String get calendarToday => 'Hoje';

  @override
  String get calendarTomorrow => 'Amanhã';

  @override
  String get calendarYesterday => 'Ontem';

  @override
  String get share => 'Compartilhar';

  @override
  String get shareCalendarDayOptions => 'Opções de compartilhamento';

  @override
  String get shareCalendarDayOnly => 'Compartilhar apenas o dia';

  @override
  String get shareCalendarDayWithReminder => 'Compartilhar dia e lembrete';

  @override
  String get listenToAll => 'Ouvir tudo';

  @override
  String reminderSaved(int count) {
    return '$count lembretes';
  }

  @override
  String get audiodescriptionTitle => 'Audiodescrições';

  @override
  String get audiodescriptionRecent => 'Recentes';

  @override
  String get audiodescriptionAll => 'Todas as audiodescrições';

  @override
  String get audiodescriptionFilm => 'Filmes';

  @override
  String get audiodescriptionSearch => 'Pesquisar audiodescrições da Rai';

  @override
  String get audiodescriptionLoading => 'Carregando...';

  @override
  String get audiodescriptionError => 'Erro ao carregar o catálogo';

  @override
  String get audiodescriptionEmpty => 'Nenhum item encontrado';

  @override
  String get radio => 'Rádio';

  @override
  String get radioHint =>
      'Procura estações de rádio, escuta transmissões e gere favoritos';

  @override
  String get radioTitle => 'Estações de rádio de todo o mundo';

  @override
  String get radioFavoritesButton => 'Estações favoritas';

  @override
  String get radioNoFavorites => 'Não há estações favoritas.';

  @override
  String get radioSearchText => 'Pesquisar estações';

  @override
  String get radioSearchHint => 'Nome da estação ou cidade...';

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
  String get radioGenre => 'Gênero';

  @override
  String get radioActiveFilters => 'Filtros ativos';

  @override
  String get radioResetFilters => 'Repor filtros';

  @override
  String get radioFiltersReset => 'Filtros repostos.';

  @override
  String get radioCity => 'Cidade';

  @override
  String get radioSearch => 'Pesquisar';

  @override
  String get radioSearching => 'Carregando rádios...';

  @override
  String get radioSearchResults => 'Resultados de rádio';

  @override
  String get radioNoResults => 'Nenhuma rádio encontrada.';

  @override
  String radioResultsFound(int count) {
    return '$count estações encontradas';
  }

  @override
  String radioSearchError(Object error) {
    return 'Erro na pesquisa de rádio: $error';
  }

  @override
  String radioNowPlaying(String name) {
    return 'Reproduzindo $name';
  }

  @override
  String radioPlayError(Object error) {
    return 'Erro na transmissão de rádio: $error';
  }

  @override
  String get radioAddFavorite => 'Adicionar a favoritos';

  @override
  String get radioRemoveFavorite => 'Remover dos favoritos';

  @override
  String radioFavoriteAdded(String name) {
    return '$name adicionada aos favoritos.';
  }

  @override
  String radioFavoriteRemoved(String name) {
    return '$name removida dos favoritos.';
  }

  @override
  String get tvSearchFieldLabel => 'Pesquisar canais de TV';

  @override
  String get tvSearchFieldHint => 'Nome do canal...';

  @override
  String get tvSearchButton => 'Pesquisar';

  @override
  String get tvSearchResults => 'Resultados de canais de TV';

  @override
  String get tvSearchEmptyQuery =>
      'Digite o nome de um canal de TV para pesquisar.';

  @override
  String tvSearchNoResults(String query) {
    return 'Nenhum canal de TV encontrado para $query.';
  }

  @override
  String get tvOpenChannelHint => 'Toque para reproduzir o canal de TV';

  @override
  String tvNowOnAir(String title) {
    return 'No ar agora: $title';
  }

  @override
  String get radioAddCommunity => 'Adicionar rádio à comunidade Sonarpad';

  @override
  String get radioAddName => 'Nome da rádio';

  @override
  String get radioAddUrl => 'Endereço da transmissão';

  @override
  String get radioAddSubmit => 'Verificar e adicionar';

  @override
  String get radioAddMissingFields =>
      'Digite o nome da rádio e o endereço da transmissão.';

  @override
  String get radioCommunityAdded =>
      'Rádio adicionada com sucesso à comunidade Sonarpad.';

  @override
  String radioCommunityAddError(Object error) {
    return 'Erro ao adicionar a rádio: $error';
  }

  @override
  String get radioPlay => 'Reproduzir';

  @override
  String get tvPreviousChannel => 'Canal anterior';

  @override
  String get tvNextChannel => 'Próximo canal';

  @override
  String get tvPlayLive => 'Reproduzir transmissão ao vivo';

  @override
  String get playAndRecord => 'Reproduzir e gravar';

  @override
  String get startRecording => 'Iniciar gravação';

  @override
  String get pauseRecording => 'Pausar gravação';

  @override
  String get resumeRecording => 'Retomar gravação';

  @override
  String get stopRecording => 'Parar gravação';

  @override
  String get recordings => 'Gravações';

  @override
  String get recordingInProgressStatus => 'Gravação em andamento';

  @override
  String get scheduledRecordingInProgressStatus =>
      'Gravação programada em andamento';

  @override
  String scheduledRecordingPendingStatus(Object dateTime) {
    return 'Programada para $dateTime';
  }

  @override
  String recordingCannotOpenBeforeScheduledStart(Object dateTime) {
    return 'Esta gravação ainda não começou. Ela começará em $dateTime.';
  }

  @override
  String get recordingCannotOpenWhileInProgress =>
      'Não é possível abrir esta gravação porque ela ainda está em andamento.';

  @override
  String get blindLibrarySearchCatalog => 'Pesquisar no catálogo';

  @override
  String get selectRecordings => 'Selecionar gravações';

  @override
  String get selectAll => 'Selecionar tudo';

  @override
  String get deselectAll => 'Desmarcar tudo';

  @override
  String selectionActionCount(String action, int count) {
    return '$action ($count)';
  }

  @override
  String deleteRecordingsConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Excluir permanentemente $count gravações?',
      one: 'Excluir permanentemente uma gravação?',
    );
    return '$_temp0';
  }

  @override
  String get recordingDeleted => 'Gravação excluída.';

  @override
  String get recordingsDeleted => 'Gravações excluídas.';

  @override
  String get noRecordings => 'Nenhuma gravação.';

  @override
  String get recordingStarted => 'Gravação iniciada.';

  @override
  String recordingSaved(Object path) {
    return 'Gravação salva: $path';
  }

  @override
  String recordingError(Object error) {
    return 'Erro de gravação: $error';
  }

  @override
  String get routeTitle => 'Percursos';

  @override
  String get routeFrom => 'De';

  @override
  String get routeTo => 'A';

  @override
  String get routeCountry => 'País';

  @override
  String get routeCountryItaly => 'Itália';

  @override
  String get routeCountryFrance => 'França';

  @override
  String get routeCountrySpain => 'Espanha';

  @override
  String get routeCountryCzechRepublic => 'Chéquia';

  @override
  String get routeVehicle => 'Meio de transporte';

  @override
  String get routeType => 'Tipo';

  @override
  String get routeIncludeMunicipalities => 'Incluir os municípios atravessados';

  @override
  String get routeWalking => 'A pé';

  @override
  String get routeCycling => 'De bicicleta';

  @override
  String get routeDriving => 'De carro';

  @override
  String get routeWheelchair => 'Em cadeira de rodas';

  @override
  String get routeFastest => 'Mais rápido';

  @override
  String get routeShortest => 'Mais curto';

  @override
  String get routeCalculate => 'Calcular percurso';

  @override
  String get routeCalculating => 'Calculando...';

  @override
  String get routeChooseFrom => 'Escolher ponto de partida';

  @override
  String get routeChooseTo => 'Escolher destino';

  @override
  String get routeCancel => 'Cancelar';

  @override
  String get routeErrorMissingFields => 'Digite o ponto de partida e o destino';

  @override
  String get routeErrorFromNotFound =>
      'Nenhum resultado encontrado para o endereço de partida';

  @override
  String get routeErrorToNotFound =>
      'Nenhum resultado encontrado para o endereço de destino';

  @override
  String get routeResultsTitle => 'Percursos disponíveis';

  @override
  String get routeDistance => 'Distância';

  @override
  String get routeDuration => 'Duração';

  @override
  String get routeNavigation => 'Detalhes de navegação';

  @override
  String get routeStartMunicipality => 'Município de partida';

  @override
  String get routeEnterMunicipality => 'Entra no município de';

  @override
  String routeError(Object error) {
    return 'Erro: $error';
  }

  @override
  String get radioLanguageIt => 'Italiano';

  @override
  String get radioLanguageEn => 'Inglês';

  @override
  String get radioLanguageDe => 'Alemão';

  @override
  String get radioLanguageCountryCh => 'Suíça';

  @override
  String get radioLanguageEs => 'Espanhol';

  @override
  String get radioLanguagePt => 'Português';

  @override
  String get radioLanguageSv => 'Sueco';

  @override
  String get radioLanguageVi => 'Vietnamita';

  @override
  String get radioLanguageCs => 'Checo';

  @override
  String get radioLanguagePl => 'Polaco';

  @override
  String get radioLanguageFr => 'Francês';

  @override
  String get radioLanguageSr => 'Sérvio';

  @override
  String get radioLanguageUk => 'Ucraniano';

  @override
  String get radioLanguageHi => 'Hindi';

  @override
  String get radioLanguageLt => 'Lituano';

  @override
  String get radioLanguageRu => 'Russo';

  @override
  String get radioLanguageZh => 'Chinês';

  @override
  String get radioCountryOptionIt => 'Itália';

  @override
  String get radioCountryOptionUs => 'Estados Unidos';

  @override
  String get radioCountryOptionGb => 'Reino Unido';

  @override
  String get radioCountryOptionFr => 'França';

  @override
  String get radioCountryOptionEs => 'Espanha';

  @override
  String get radioCountryOptionDe => 'Alemanha';

  @override
  String get radioCountryOptionCh => 'Suíça';

  @override
  String get radioCountryOptionAt => 'Áustria';

  @override
  String get radioCountryOptionBe => 'Bélgica';

  @override
  String get radioCountryOptionNl => 'Países Baixos';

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
  String get radioCountryOptionAu => 'Austrália';

  @override
  String get radioCountryOptionIe => 'Irlanda';

  @override
  String get radioCountryOptionSe => 'Suécia';

  @override
  String get radioCountryOptionPl => 'Polónia';

  @override
  String get radioCountryOptionJp => 'Japão';

  @override
  String get radioGenreOptionAll => 'Todos os gêneros';

  @override
  String get radioGenreOptionNews => 'Notícias';

  @override
  String get radioGenreOptionMusic => 'Música';

  @override
  String get radioGenreOptionSport => 'Esportes';

  @override
  String get radioGenreOptionTalk => 'Conversas e análises';

  @override
  String get radioGenreOptionPop => 'Pop';

  @override
  String get radioGenreOptionRock => 'Rock';

  @override
  String get radioGenreOptionClassical => 'Clássica';

  @override
  String get radioGenreOptionJazz => 'Jazz';

  @override
  String get radioGenreOptionDance => 'Dance';

  @override
  String get radioGenreOptionBlues => 'Blues';

  @override
  String get radioGenreOptionCountry => 'Country';

  @override
  String get radioGenreOptionHiphop => 'Hip hop';

  @override
  String get radioGenreOptionElectronic => 'Eletrónica';

  @override
  String get radioGenreOptionLatin => 'Latina';

  @override
  String get radioGenreOptionReggae => 'Reggae';

  @override
  String get radioGenreOptionMetal => 'Metal';

  @override
  String get radioGenreOptionFolk => 'Folk';

  @override
  String get radioGenreOptionReligion => 'Religião';

  @override
  String get radioGenreOptionLocal => 'Local';

  @override
  String get radioGenreOptionCulture => 'Cultura';

  @override
  String get radioGenreOptionOldies => 'Anos 70 / 80 / 90';

  @override
  String get radioGenreOptionKids => 'Infantil';

  @override
  String get radioGenreOptionAmbient => 'Ambient';

  @override
  String get radioCommunityLanguageItalian => 'Italiano';

  @override
  String get radioCommunityLanguageEnglish => 'Inglês';

  @override
  String get radioCommunityLanguageSpanish => 'Espanhol';

  @override
  String get radioCommunityLanguageFrench => 'Francês';

  @override
  String get radioCommunityLanguageGerman => 'Alemão';

  @override
  String get radioCommunityLanguagePortuguese => 'Português';

  @override
  String get radioCommunityLanguageSwedish => 'Sueco';

  @override
  String get radioCommunityLanguageVietnamese => 'Vietnamita';

  @override
  String get radioCommunityLanguageCzech => 'Checo';

  @override
  String get radioCommunityLanguagePolish => 'Polaco';

  @override
  String get radioCommunityLanguageSerbian => 'Sérvio';

  @override
  String get radioCommunityLanguageUkrainian => 'Ucraniano';

  @override
  String get radioCommunityLanguageLithuanian => 'Lituano';

  @override
  String get radioCommunityLanguageRussian => 'Russo';

  @override
  String get radioCommunityLanguageChinese => 'Chinês';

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
  String get cinemaTitle => 'Filmes no cinema';

  @override
  String get cinemaNoMovies => 'Nenhum filme encontrado neste momento.';

  @override
  String get cinemaError => 'Erro ao carregar filmes.';

  @override
  String cinemaReleased(String date) {
    return 'Estreia: $date';
  }

  @override
  String get cinemaOverviewLabel => 'Sinopse:';

  @override
  String get cinemaUpcomingReleases => 'Próximas estreias';

  @override
  String cinemaWillRelease(String date) {
    return 'Estreará em: $date';
  }

  @override
  String get cinemaOpenTrailer => 'Abrir trailer';

  @override
  String get concertsArtist => 'Artista, time ou evento';

  @override
  String get concertsAllCities =>
      'Deixe vazio para todas as cidades do catálogo';

  @override
  String get concertsDates => 'Filtrar por datas';

  @override
  String get concertsFrom => 'De';

  @override
  String get concertsTo => 'Até';

  @override
  String get concertsDay => 'Dia';

  @override
  String get concertsMonth => 'Mês';

  @override
  String get concertsYear => 'Ano';

  @override
  String get concertsQueryRequired =>
      'Para buscar todos os eventos deste catálogo, informe uma cidade ou um nome, ou escolha uma categoria.';

  @override
  String get concertsCategory => 'Categoria';

  @override
  String get concertsAllEvents => 'Todos os eventos';

  @override
  String get concertsTitle => 'Buscar shows e eventos';

  @override
  String get concertsSearchHint =>
      'Digite uma cidade (ex.: São Paulo, Rio de Janeiro)';

  @override
  String get concertsSearchLabel => 'Pesquisar shows por cidade';

  @override
  String get concertsSearchTooltip => 'Pesquisar';

  @override
  String get concertsInitialText =>
      'O país seleciona o catálogo local Eventim/TicketOne, que pode incluir eventos no exterior. A compra continua no site do vendedor; uma conta pode ser necessária.';

  @override
  String get concertsEmpty => 'Nenhum show corresponde a estes filtros.';

  @override
  String get concertsVenue => 'Local do show:';

  @override
  String get concertsBuyTickets => 'Abrir o site do vendedor';

  @override
  String get podcastPlayedEpisodes => 'Episódios reproduzidos';

  @override
  String get podcastSelectDate => 'Selecionar data';

  @override
  String get podcastNoDatesAvailable =>
      'Nenhuma data disponível para estes episódios.';

  @override
  String get podcastChapters => 'Capítulos';

  @override
  String get podcastChaptersUnavailable =>
      'Não há capítulos disponíveis para este episódio.';

  @override
  String get podcastUnplayed => 'Episódios não reproduzidos';

  @override
  String get routeReadAction => 'Ler percurso';

  @override
  String get routeSaveAction => 'Salvar nos documentos';

  @override
  String get routeOpenAction => 'Abrir rota';

  @override
  String get routeAppleMapsAction => 'Mapas';

  @override
  String get routeGoogleMapsAction => 'Google Maps';

  @override
  String get routeOpenError =>
      'Não foi possível abrir o aplicativo de navegação.';

  @override
  String get routeSaveSuccess => 'Percurso salvo nos documentos';

  @override
  String get deleteItem => 'Excluir';

  @override
  String get audiobookMp3Format => 'Audiolivro MP3 (.mp3)';

  @override
  String get audiobookM4bFormat => 'Audiolivro M4B (.m4b)';

  @override
  String get exportCompleteTitle => 'Exportação concluída';

  @override
  String get exportCompleteMessage =>
      'O arquivo foi criado corretamente. Deseja salvá-lo no Sonarpad ou compartilhá-lo?';

  @override
  String get saveInSonarpad => 'Salvar no Sonarpad';

  @override
  String get exportSavedInSonarpad =>
      'Arquivo salvo nos Documentos do Sonarpad.';

  @override
  String get audiobookResumeTitle => 'Criação do audiolivro interrompida';

  @override
  String audiobookResumeMessage(int percent) {
    return 'Já foi gerado $percent% do áudio. Quer retomar com as configurações originais?';
  }

  @override
  String get audiobookRestart => 'Recomeçar do início';

  @override
  String get audiobookAnnouncement => 'Anúncio no início de cada parte';

  @override
  String get audiobookAnnouncementNone => 'Sem anúncio';

  @override
  String get audiobookAnnouncementTitle => 'Título do livro';

  @override
  String get audiobookAnnouncementTitleNumber =>
      'Título do livro + número da parte';

  @override
  String get audiobookAnnouncementFileName => 'Nome do arquivo';

  @override
  String get audiobookAnnouncementFileNameNumber =>
      'Nome do arquivo + número da parte';

  @override
  String audiobookAnnouncePart(String label, int number) {
    return '$label, parte $number';
  }

  @override
  String get audiobookSplit => 'Dividir audiolivro';

  @override
  String audiobookPartCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partes',
      one: '1 parte',
      zero: 'Sem divisão',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPartsReady =>
      'Você pode salvar ou compartilhar todas as partes do audiolivro de uma vez.';

  @override
  String get audiobookExportProgressTitle => 'Criação do audiolivro';

  @override
  String get audiobookExportPreparing => 'Preparando o audiolivro...';

  @override
  String get audiobookExportGeneratingAudio => 'Gerando áudio';

  @override
  String get audiobookExportConvertingAudio =>
      'Conversão final do arquivo de áudio...';

  @override
  String get audiobookExportFinalizing => 'Finalizando...';

  @override
  String get routeRecentRoutes => 'Rotas recentes';

  @override
  String get routeRecentRoutesEmpty => 'Nenhuma rota recente';

  @override
  String routeNavigationFromTo(Object from, Object to, Object date) {
    return 'Detalhes de navegação de $from para $to - $date';
  }

  @override
  String get sortPodcastsAlphabetically => 'Ordenar podcasts alfabeticamente';

  @override
  String get sortRadioFavoritesAlphabetically =>
      'Ordenar favoritas alfabeticamente';

  @override
  String get podcastsSortedAlphabetically =>
      'Podcasts ordenados alfabeticamente.';

  @override
  String get radioFavoritesSortedAlphabetically =>
      'Rádios favoritas ordenadas alfabeticamente.';

  @override
  String get settingsIncludeFootnotesInText =>
      'Incluir notas de rodapé no texto';

  @override
  String get settingsIncludeFootnotesInTextHint =>
      'Nos EPUB compatíveis, mostra a nota logo após o parágrafo que a referencia.';

  @override
  String get documentFootnoteLabel => 'Nota de rodapé';

  @override
  String get settingsMultipleDocumentBookmarks =>
      'Permitir vários marcadores nos documentos';

  @override
  String get settingsMultipleDocumentBookmarksHint =>
      'Se estiver desativado, fica apenas um marcador por documento. Se estiver ativado, pode salvar vários marcadores no mesmo documento.';

  @override
  String get documentGoToBookmarkAction => 'Ir para o marcador';

  @override
  String get documentChooseBookmarkTitle => 'Escolher marcador';

  @override
  String get documentDeleteBookmarkAction => 'Excluir marcador';

  @override
  String get documentKeepBookmarkTitle => 'Que marcador pretende manter?';

  @override
  String get documentKeepBookmarkMessage =>
      'Os marcadores múltiplos estão desativados. Escolha um marcador para manter: os outros serão excluídos.';

  @override
  String documentBookmarkChoiceLabel(int order, int paragraph) {
    return 'Marcador $order, parágrafo $paragraph';
  }

  @override
  String documentBookmarkChoiceLabelWithPreview(
    int order,
    int paragraph,
    String preview,
  ) {
    return 'Marcador $order, parágrafo $paragraph. $preview';
  }

  @override
  String get settingsSonarTubePlayerActions =>
      'Botões e comportamento do SonarTube';

  @override
  String get settingsSonarTubeAutoplay => 'Reprodução automática';

  @override
  String get settingsSonarTubeAutoplayHint =>
      'Quando um vídeo ou faixa termina, o SonarTube reproduz automaticamente o próximo, se estiver disponível.';

  @override
  String get settingsVideoLandscapeFullscreen =>
      'Vídeo horizontal em tela cheia';

  @override
  String get settingsVideoLandscapeFullscreenHint =>
      'Quando o vídeo está ativado, ele é exibido em tela cheia na orientação horizontal. As rádios somente de áudio não mudam.';

  @override
  String get settingsPodcastCacheTitle => 'Cache de podcasts';

  @override
  String get settingsPodcastCacheHint =>
      'Limpa apenas arquivos temporários dos podcasts. Assinaturas, histórico e áudio importado ficam intactos.';

  @override
  String settingsPodcastCacheSize(String size) {
    return 'Espaço usado: $size';
  }

  @override
  String get clearPodcastCache => 'Limpar cache de podcasts';

  @override
  String get confirmClearPodcastCacheTitle => 'Limpar a cache de podcasts?';

  @override
  String get confirmClearPodcastCacheMessage =>
      'Os arquivos temporários dos podcasts serão excluídos. As assinaturas e o histórico dos episódios não serão removidos.';

  @override
  String podcastCacheCleared(String size) {
    return 'Cache de podcasts limpa: $size libertados.';
  }

  @override
  String get podcastCacheEmpty => 'A cache de podcasts já está vazia.';

  @override
  String get pharmacyFeatureTitle => 'Medicamentos, parafarmácia e suplementos';

  @override
  String get pharmacyProductsSectionTitle => 'Parafarmácia e suplementos';

  @override
  String get pharmacyProductsLoadingTitle =>
      'Procurando parafarmácia e suplementos...';

  @override
  String get pharmacyProductsErrorTitle =>
      'Erro ao procurar parafarmácia e suplementos';

  @override
  String get pharmacyProductsNoResultsTitle =>
      'Nenhum produto de parafarmácia ou suplemento encontrado';

  @override
  String get mediaCutterTitle => 'Cortar arquivo de mídia';

  @override
  String get mediaCutterInstruction1 =>
      'Abra um arquivo de áudio ou vídeo, reproduza e vá até o ponto em que deseja cortar.';

  @override
  String get mediaCutterInstruction2 =>
      'Pause, toque em Dividir, depois exclua as partes que você não quer na seção Partes a salvar e toque em Salvar.';

  @override
  String get mediaCutterOpenFile => 'Abrir arquivo de mídia';

  @override
  String mediaCutterSelectedFile(String fileName) {
    return 'Arquivo selecionado: $fileName';
  }

  @override
  String get mediaCutterPosition => 'Posição de corte';

  @override
  String get mediaCutterPositionHint =>
      'Avança ou recua um segundo de cada vez.';

  @override
  String get mediaCutterHideVideoPreview => 'Ocultar vídeo';

  @override
  String get mediaCutterVideoRotation => 'Rotação do vídeo';

  @override
  String get mediaCutterVideoRotationNone => 'Sem rotação';

  @override
  String get mediaCutterVideoRotationRight => 'Rodar para a direita';

  @override
  String get mediaCutterVideoRotationLeft => 'Rodar para a esquerda';

  @override
  String get mediaCutterVideoRotationUpsideDown => 'Rodar 180 graus';

  @override
  String get mediaCutterVideoPreview => 'Prévia do vídeo';

  @override
  String get mediaCutterSplit => 'Dividir';

  @override
  String get mediaCutterPartsTitle => 'Partes a salvar';

  @override
  String get mediaCutterPartsHint =>
      'Toque em uma parte para ouvi-la. As partes excluídas desaparecem da lista, são ignoradas durante a reprodução e não serão salvas. Os efeitos são aplicados à parte inteira somente quando o arquivo de mídia é salvo.';

  @override
  String mediaCutterPartLabel(int index) {
    return 'Parte $index';
  }

  @override
  String mediaCutterPartRange(String start, String end) {
    return 'De $start a $end';
  }

  @override
  String get mediaCutterSave => 'Salvar';

  @override
  String get mediaCutterReady => 'Pronto.';

  @override
  String get mediaCutterUnsavedExitTitle => 'Arquivo não salvo';

  @override
  String get mediaCutterUnsavedExitMessage =>
      'O arquivo não foi salvo. Tem certeza de que deseja sair?';

  @override
  String get mediaCutterNoFile => 'Abra primeiro um arquivo de mídia.';

  @override
  String get mediaCutterInvalidSplitPoint =>
      'Escolha um ponto dentro do arquivo, não o início nem o fim.';

  @override
  String get mediaCutterSplitAlreadyExists =>
      'Já existe uma divisão neste ponto.';

  @override
  String mediaCutterSplitAdded(String position) {
    return 'Divisão adicionada em $position.';
  }

  @override
  String get mediaCutterSaving => 'Processando...';

  @override
  String mediaCutterSaved(String fileName) {
    return 'Arquivo salvo: $fileName';
  }

  @override
  String mediaCutterLoadFailed(Object error) {
    return 'Não foi possível abrir o arquivo: $error';
  }

  @override
  String mediaCutterSaveFailed(Object error) {
    return 'Falha ao salvar: $error';
  }

  @override
  String get mediaCutterNoPartsToSave =>
      'Mantenha pelo menos uma parte antes de salvar.';

  @override
  String get mediaCutterRestoreDeletedPart => 'Restaurar parte excluída';

  @override
  String get mediaCutterNoDeletedParts =>
      'Não há partes excluídas para restaurar.';

  @override
  String get mediaCutterPartDeleteAction => 'Excluir';

  @override
  String get mediaCutterPartTapHint =>
      'Toque duas vezes para ouvir esta parte. Use as ações Modificar parte, Excluir ou Ajustar efeitos.';

  @override
  String mediaCutterPartDeleted(String start, String end) {
    return 'Parte excluída de $start a $end.';
  }

  @override
  String mediaCutterPartRestored(String start, String end) {
    return 'Parte restaurada de $start a $end.';
  }

  @override
  String get mediaCutterPartEffectsAction => 'Ajustar efeitos';

  @override
  String get mediaCutterPartEditAction => 'Modificar parte';

  @override
  String get mediaCutterPartEditDescription =>
      'Desloque o início ou o fim da parte em 1 segundo e depois ouça a parte modificada.';

  @override
  String mediaCutterPartAdjusted(String start, String end) {
    return 'Parte modificada de $start a $end.';
  }

  @override
  String get mediaCutterPartEffectsTitle => 'Efeitos da parte';

  @override
  String get mediaCutterPartEffectsDescription =>
      'Ajuste o volume e o efeito apenas para esta parte.';

  @override
  String get mediaCutterPartVolumeLabel => 'Volume da parte';

  @override
  String mediaCutterPartVolumeValue(int percent) {
    return 'Volume da parte: $percent%';
  }

  @override
  String get mediaCutterPartEffect => 'Efeito de áudio';

  @override
  String get mediaCutterPartEffectNone => 'Sem efeito';

  @override
  String get mediaCutterPartEffectEcho => 'Eco leve';

  @override
  String get mediaCutterPartEffectEchoRoom => 'Eco sala';

  @override
  String get mediaCutterPartEffectEchoChamber => 'Eco câmera';

  @override
  String get mediaCutterPartEffectEchoCathedral => 'Eco catedral';

  @override
  String get mediaCutterPartEffectLargeRoom => 'Sala grande';

  @override
  String get mediaCutterPartEffectSmallRoom => 'Sala pequena';

  @override
  String get mediaCutterPartEffectBathroom => 'Banheiro';

  @override
  String get mediaCutterPartEffectTunnel => 'Túnel';

  @override
  String get mediaCutterPartEffectRepeatEcho => 'Eco repetido';

  @override
  String get mediaCutterPartEffectCorridor => 'Corredor';

  @override
  String get mediaCutterPartEffectDelay => 'Delay';

  @override
  String get mediaCutterPartEffectReverb => 'Reverberação leve';

  @override
  String get mediaCutterPartEffectChorus => 'Chorus';

  @override
  String get mediaCutterPartEffectPitchLow => 'Tom baixo';

  @override
  String get mediaCutterPartEffectPitchVeryLow => 'Tom muito baixo';

  @override
  String get mediaCutterPartEffectPitchHigh => 'Tom alto';

  @override
  String get mediaCutterPartEffectPitchVeryHigh => 'Tom muito alto';

  @override
  String get mediaCutterPartEffectRobot => 'Voz robô';

  @override
  String get mediaCutterPartEffectSuperRobot => 'Super robô';

  @override
  String get mediaCutterPartEffectHelicopter => 'Helicóptero';

  @override
  String get mediaCutterPartEffectAlien => 'Vibrato alienígena';

  @override
  String get mediaCutterPartEffectBrightVoice => 'Voz mais clara';

  @override
  String get mediaCutterPartEffectDarkVoice => 'Voz mais escura';

  @override
  String get mediaCutterPartEffectGhost => 'Fantasma';

  @override
  String get mediaCutterPartEffectTelephone => 'Telefone';

  @override
  String get mediaCutterPartEffectOldRadio => 'Rádio antiga';

  @override
  String get mediaCutterPartEffectMegaphone => 'Megafone';

  @override
  String get mediaCutterPartEffectUnderwater => 'Debaixo de água';

  @override
  String get mediaCutterPartEffectMonster => 'Monstro';

  @override
  String get mediaCutterPartEffectChipmunk => 'Voz aguda';

  @override
  String get mediaCutterPartEffectDream => 'Sonho';

  @override
  String get mediaCutterPartEffectDistortion => 'Distorção';

  @override
  String get mediaCutterPartEffectLoFi => 'Lo-fi';

  @override
  String get mediaCutterPartEffectReverseEcho => 'Eco reverso';

  @override
  String get mediaCutterPartEffectFadeIn => 'Fade in';

  @override
  String get mediaCutterPartEffectFadeOut => 'Fade out';

  @override
  String get mediaCutterPartEffectAmountLabel => 'Intensidade do efeito';

  @override
  String mediaCutterPartEffectAmountValue(int percent) {
    return 'Intensidade do efeito: $percent%';
  }

  @override
  String get mediaCutterPartPreviewAction => 'Ouvir prévia';

  @override
  String get mediaCutterPartEffectsSavedOnly =>
      'A prévia usa o volume escolhido. Os efeitos de áudio são aplicados ao salvar.';

  @override
  String mediaCutterPartEffectsApplied(String start, String end) {
    return 'Efeitos atualizados para a parte de $start a $end.';
  }

  @override
  String mediaCutterPartEffectsSummary(int percent, String effect) {
    return 'Volume $percent%, efeito $effect';
  }

  @override
  String get mediaCutterGuidedModeTitle => 'Corte guiado';

  @override
  String get mediaCutterGuidedModeDescription =>
      'Adequado para quem está começando. Selecione um ponto inicial e um ponto final, ouça o corte e depois aplique-o.';

  @override
  String get mediaCutterAdvancedModeTitle => 'Corte avançado';

  @override
  String get mediaCutterAdvancedModeDescription =>
      'Inspirado nos programas de edição de mídia mais conhecidos. Permite dividir um arquivo em várias partes e excluir as partes que você não quer.';

  @override
  String get mediaCutterChangeCutMode => 'Alterar tipo de corte';

  @override
  String get mediaCutterGuidedSetStart => 'Início do corte';

  @override
  String get mediaCutterGuidedSetEnd => 'Fim do corte';

  @override
  String get mediaCutterGuidedApplyCut => 'Aplicar corte';

  @override
  String get mediaCutterGuidedListenCut => 'Ouvir corte';

  @override
  String get mediaCutterGuidedModifyCut => 'Modificar corte';

  @override
  String get mediaCutterGuidedMoveStartBackOneSecond =>
      'Recuar o início do corte 1 segundo';

  @override
  String get mediaCutterGuidedMoveStartForwardOneSecond =>
      'Avançar o início do corte 1 segundo';

  @override
  String get mediaCutterGuidedMoveEndBackOneSecond =>
      'Recuar o fim do corte 1 segundo';

  @override
  String get mediaCutterGuidedMoveEndForwardOneSecond =>
      'Avançar o fim do corte 1 segundo';

  @override
  String get mediaCutterCutEditPrecisionLabel => 'Precisão da edição do corte';

  @override
  String mediaCutterCutEditPrecisionValue(String value) {
    return 'Precisão da edição do corte: $value';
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
    return 'Mover início do corte para trás em $value';
  }

  @override
  String mediaCutterMoveStartForwardBy(String value) {
    return 'Mover início do corte para a frente em $value';
  }

  @override
  String mediaCutterMoveEndBackBy(String value) {
    return 'Mover fim do corte para trás em $value';
  }

  @override
  String mediaCutterMoveEndForwardBy(String value) {
    return 'Mover fim do corte para a frente em $value';
  }

  @override
  String mediaCutterGuidedCutAdjusted(String start, String end) {
    return 'Corte modificado de $start a $end.';
  }

  @override
  String get mediaCutterGuidedNoCut => 'Nenhum corte';

  @override
  String get mediaCutterGuidedEffectsAction => 'Ajustar efeitos do arquivo';

  @override
  String get mediaCutterGuidedEffectsDescription =>
      'Regule o volume e os efeitos para todo o arquivo resultante.';

  @override
  String get mediaCutterGuidedFileTapHint =>
      'Toque duas vezes para reproduzir o arquivo resultante. Use Ajustar efeitos do arquivo para aplicar efeitos a todo o arquivo.';

  @override
  String mediaCutterGuidedStartSet(String start) {
    return 'Início do corte definido em $start.';
  }

  @override
  String mediaCutterGuidedEndSet(String start, String end) {
    return 'Fim do corte definido em $end. Corte de $start a $end.';
  }

  @override
  String mediaCutterGuidedCutApplied(String start, String end) {
    return 'Corte aplicado de $start a $end.';
  }

  @override
  String get mediaCutterGuidedNeedStartEnd =>
      'Defina primeiro o início e o fim do corte.';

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
      'Tem um corte guiado que ainda não foi aplicado. Quer sair sem o conservar?';

  @override
  String mediaCutterSplitAddedAnnouncement(int partNumber) {
    return 'Divisão adicionada. Parte $partNumber adicionada.';
  }

  @override
  String get newsAddCommunitySource => 'Adicionar fonte à comunidade Sonarpad';

  @override
  String get newsBrowseCommunitySources => 'Fontes da comunidade';

  @override
  String get newsAddCommunityInstructions =>
      'Digite o título da fonte e o URL do feed RSS ou do site. O Sonarpad usará o idioma de notícias selecionado e, se digitar um site, tentará encontrar o feed automaticamente.';

  @override
  String get newsCommunitySourceName => 'Título da fonte';

  @override
  String get newsCommunitySourceUrl => 'URL do feed RSS ou do site';

  @override
  String get newsCommunitySubmit => 'Verificar e adicionar';

  @override
  String get newsCommunityChecking => 'Verificando feed ou site...';

  @override
  String get newsCommunityMissingFields =>
      'Digite o título e o URL do feed ou do site.';

  @override
  String get newsCommunityAdded =>
      'Fonte adicionada corretamente à comunidade Sonarpad.';

  @override
  String newsCommunityAddError(Object error) {
    return 'Erro ao adicionar a fonte: $error';
  }

  @override
  String newsCommunitySelectedLanguage(Object language) {
    return 'Idioma selecionado: $language';
  }

  @override
  String get newsCommunitySourcesTitle => 'Fontes da comunidade';

  @override
  String get searchDocuments => 'Pesquisar documentos';

  @override
  String get searchSonarpadCommunitySources =>
      'Pesquisar fontes de notícias da comunidade Sonarpad';

  @override
  String get newsCommunitySourcesEmpty =>
      'Não há fontes da comunidade disponíveis para este idioma.';

  @override
  String newsCommunitySourcesError(Object error) {
    return 'Erro ao carregar as fontes da comunidade: $error';
  }

  @override
  String newsCommunitySourceAddedToLibrary(Object name) {
    return '$name adicionada à sua biblioteca de notícias.';
  }

  @override
  String newsCommunityAddToLibraryError(Object error) {
    return 'Erro ao adicionar à biblioteca: $error';
  }

  @override
  String get newsCommunitySourceTapHint =>
      'Toque para adicioná-la à sua biblioteca de notícias.';

  @override
  String get developerModeEnabled => 'Modo de programador ativado.';

  @override
  String get developerModeDisabled => 'Modo de programador desativado.';

  @override
  String get developerSectionTitle => 'Programador';

  @override
  String get developerUseExperimentalFlutterRenderer =>
      'Usar o renderizador Flutter experimental';

  @override
  String get developerUseExperimentalFlutterRendererHint =>
      'Desativa temporariamente o UIKit para comparar o VoiceOver com o Flutter puro.';

  @override
  String get letterJumpSelectLetter => 'Selecionar letra';

  @override
  String get letterJumpSelected => 'selecionada';

  @override
  String get settingsToggleOn => 'Ativado';

  @override
  String get settingsToggleOff => 'Desativado';

  @override
  String get radioDirectoryLoading =>
      'Atualizando países e idiomas de rádio...';

  @override
  String get recentRadios => 'Rádios recentes';

  @override
  String get radioNextPage => 'Seguintes';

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
      'Nenhuma rádio encontrada. Tente apenas o nome da estação, sem gênero, ou mude o idioma/país.';

  @override
  String get radioNoResultsGeneric =>
      'Nenhuma rádio encontrada. Tente outro idioma, país ou gênero.';

  @override
  String radioSearchRawError(Object error) {
    return 'Erro na pesquisa de rádio: $error';
  }

  @override
  String get radioBrowserConnectionError =>
      'Erro de ligação ao Radio Browser. Tente novamente mais tarde.';

  @override
  String get documentIndexLoadingMessage => 'Carregando índice... Aguarde.';

  @override
  String get documentIndexUnavailableMessage =>
      'Índice não disponível para este EPUB.';

  @override
  String mediaCutterVolumeSummary(Object percent) {
    return 'volume $percent%';
  }

  @override
  String mediaCutterDurationSummary(Object duration) {
    return 'duração $duration';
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
  String get mediaCutterDurationAnd => 'e';

  @override
  String mediaCutterSeekStepButton(Object step) {
    return 'Ajustar o deslocamento do arquivo de mídia: $step';
  }

  @override
  String get mediaCutterSeekStepTitle => 'Deslocamento do arquivo de mídia';

  @override
  String mediaCutterSeekStepSelected(Object step) {
    return 'Deslocamento do arquivo de mídia definido como $step.';
  }

  @override
  String get mediaCutterPartEffectBackwards => 'Ao contrário';

  @override
  String get mediaCutterPartEffectTalkingGuitar => 'Guitarra falante';

  @override
  String get mediaCutterPartEffectMosquito => 'Mosquito';

  @override
  String get mediaCutterPartEffectOneOfMany => 'Uma voz, vários cantores';

  @override
  String get mediaCutterPartEffectOrganVocoder => 'Órgão falante';

  @override
  String get mediaCutterPartEffectWarped => 'Deformado';

  @override
  String get mediaCutterPartEffectSwirling => 'Vórtice estéreo';

  @override
  String get mediaCutterPartEffectVader => 'Voz escura cinematográfica';

  @override
  String get mediaCutterPartEffectMetallic => 'Metálico';

  @override
  String get mediaCutterPartEffectSongbird => 'Pássaro cantor';

  @override
  String get mediaCutterPartEffectExterminator => 'Exterminator';

  @override
  String get mediaCutterPartEffectRainAndThunder => 'Chuva e trovões';

  @override
  String get mediaCutterPartEffectJungle => 'Selva';

  @override
  String get mediaCutterPartEffectCrowd => 'Multidão';

  @override
  String get mediaCutterPartEffectSlotMachines => 'Caça-níqueis';

  @override
  String get mediaCutterPartEffectTraffic => 'Trânsito';

  @override
  String get mediaCutterPartEffectSpaceship => 'Nave espacial';

  @override
  String get mediaCutterPartEffectCricket => 'Grilo';

  @override
  String get mediaCutterPartEffectSiren => 'Sirene';

  @override
  String get mediaCutterPartEffectSleighBells => 'Sinos';

  @override
  String get mediaCutterPartEffectDj => 'DJ e scratch';

  @override
  String get mediaCutterPartEffectApplause => 'Aplausos';

  @override
  String get mediaCutterPartEffectBadMelody => 'Melodia desafinada';

  @override
  String get mediaCutterPartEffectBadHarmony => 'Harmonia dissonante';

  @override
  String get mediaCutterPartEffectWarmVoice => 'Voz quente';

  @override
  String get mediaCutterPartEffectTurtle => 'Tartaruga';

  @override
  String get mediaCutterPartEffectHaunting => 'Assombrado';

  @override
  String get radioPreviousPage => 'Anteriores';

  @override
  String get noRecentRadios => 'Não há rádios recentes.';

  @override
  String get radioBrowseByCity => 'Explorar por cidade';

  @override
  String get radioCityInputHint => 'Digite a cidade...';

  @override
  String get openItem => 'Abrir';

  @override
  String get clearSearch => 'Limpar pesquisa';

  @override
  String get clearText => 'Limpar texto';

  @override
  String clearedTextAnnouncement(String value) {
    return '$value excluído.';
  }

  @override
  String get textDeletedAnnouncement => 'Texto excluído.';

  @override
  String get fileTypeLabel => 'Arquivo';

  @override
  String get cinemaTrailerLoading => 'Carregando trailer';

  @override
  String get cinemaNoTrailer =>
      'Não há nenhum trailer disponível para este filme';

  @override
  String get radioScheduleHours => 'Horas';

  @override
  String get radioScheduleSelectHours => 'Selecionar as horas';

  @override
  String get radioScheduleMinutes => 'Minutos';

  @override
  String get radioScheduleSelectMinutes => 'Selecionar os minutos';

  @override
  String radioScheduleLabeledValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String get radioScheduleStopCurrentFirst =>
      'Termine a gravação em andamento antes de programar uma nova.';

  @override
  String get radioScheduleStartTime => 'Hora de início';

  @override
  String get radioScheduleEndTime => 'Hora de fim';

  @override
  String get radioScheduleDialogTitle => 'Programar gravação';

  @override
  String get radioScheduleOpenRequirement =>
      'A gravação programada continua funcionando enquanto você navega por outras telas do Sonarpad. O Sonarpad precisa permanecer aberto; se o aplicativo for fechado ou suspenso pelo sistema, o início da gravação não é garantido.';

  @override
  String radioScheduleStartTimeValue(Object time) {
    return 'Hora de início: $time';
  }

  @override
  String radioScheduleEndTimeValue(Object time) {
    return 'Hora de fim: $time';
  }

  @override
  String get radioScheduleOptionalTitle => 'Título opcional';

  @override
  String get radioScheduleTitleHint =>
      'Deixa em branco para usar o nome da rádio ou TV';

  @override
  String get radioScheduleAction => 'Programar';

  @override
  String radioScheduledRecordingRange(Object start, Object end) {
    return 'Gravação programada: $start - $end.';
  }

  @override
  String get radioScheduledRecordingAlreadyActive =>
      'Gravação programada não iniciada: já existe outra gravação em andamento.';

  @override
  String get radioScheduledRecordingStarted => 'Gravação programada iniciada.';

  @override
  String radioScheduledRecordingError(Object error) {
    return 'Erro na gravação programada: $error';
  }

  @override
  String get radioScheduledRecordingSaved => 'Gravação programada salva.';

  @override
  String radioScheduledRecordingSaveError(Object error) {
    return 'Erro ao salvar a gravação programada: $error';
  }

  @override
  String get radioScheduledRecordingCancelled =>
      'Gravação programada cancelada.';

  @override
  String radioScheduledRecordingRangeWithTitle(
    Object start,
    Object end,
    Object title,
  ) {
    return 'Gravação programada: $start - $end. Título: $title.';
  }

  @override
  String get radioScheduleCancelAction => 'Cancelar gravação programada';

  @override
  String get radioLanguageTr => 'Turco';

  @override
  String get radioCountryOptionTr => 'Turquia';

  @override
  String get radioCommunityLanguageTurkish => 'Turco';

  @override
  String get simplifiedChineseLanguageName => 'Chinês simplificado';

  @override
  String get chinaCountryName => 'China';

  @override
  String get technicalErrorGeneric => 'Erro técnico. Tente novamente.';

  @override
  String get onlineVideoPreparationFailed =>
      'Não foi possível preparar o vídeo.';

  @override
  String cinemaTrailerTitle(String title) {
    return 'Trailer: $title';
  }

  @override
  String mediaCutterExportPartProgress(int index, int total) {
    return 'Parte $index de $total';
  }

  @override
  String get mediaCutterExportFinalVerification => 'Verificação final';

  @override
  String get mediaCutterExportMergeParts => 'União das partes';

  @override
  String get mediaCutterExportFileCheck => 'Verificação do arquivo';

  @override
  String get mediaCutterExportPublishing => 'Publicação';

  @override
  String get mediaCutterExportCompletion => 'Conclusão';

  @override
  String get mediaCutterAddTrack => 'Adicionar nova faixa';

  @override
  String get mediaCutterChooseAudioTrack => 'Escolher arquivo de áudio';

  @override
  String mediaCutterAddedTrackSelected(String name) {
    return 'Arquivo de áudio selecionado: $name';
  }

  @override
  String get mediaCutterOriginalTrackVolume => 'Volume da faixa original';

  @override
  String get mediaCutterNewTrackVolume => 'Volume da nova faixa';

  @override
  String get mediaCutterLoopNewTrack => 'Reproduzir a nova faixa em loop';

  @override
  String get mediaCutterPreviewNewTrack => 'Ouvir prévia';

  @override
  String get mediaCutterFinalizeTrack => 'Finalizar';

  @override
  String mediaCutterAddedTrackApplied(String name) {
    return 'Nova faixa adicionada: $name';
  }

  @override
  String get mediaCutterAddedTrackInvalidAudio =>
      'O arquivo selecionado não contém uma faixa de áudio válida.';

  @override
  String get mediaCutterAddedTrackPreviewPreparing => 'Preparando a prévia…';

  @override
  String get mediaCutterAddedTrackPreviewFailed =>
      'Não foi possível criar a prévia.';

  @override
  String get mediaCutterMixingAddedTrack => 'Mixando a nova faixa';

  @override
  String get podcastImportIntoMediaCutter =>
      'Importar para Cortar arquivo de mídia';

  @override
  String get preserveMedia => 'Salvar conteúdo';

  @override
  String get preserveMediaSaving => 'Salvando conteúdo…';

  @override
  String get preserveMediaSaved => 'Conteúdo salvo nos Documentos do Sonarpad.';

  @override
  String get preserveMediaError => 'Não foi possível salvar o conteúdo.';

  @override
  String get mediaProcessingCompleted => 'Processamento concluído.';

  @override
  String get saveInSonarpadDocuments => 'Salvar nos Documentos do Sonarpad';

  @override
  String get mediaCutterProcess => 'Processar';

  @override
  String get sonarTubeGoToChannel => 'Ir para o canal';

  @override
  String get sonarTubeViewComments => 'Ver comentários';

  @override
  String get sonarTubeComments => 'Comentários';

  @override
  String get sonarTubeNoComments => 'Nenhum comentário disponível.';

  @override
  String get sonarTubeLoadMoreComments => 'Carregar mais comentários';

  @override
  String get sonarTubeTranscribeVideo => 'Transcrever vídeo';

  @override
  String get sonarTubeTranscript => 'Transcrição';

  @override
  String get sonarTubeNoTranscript =>
      'Nenhuma transcrição disponível para este vídeo.';

  @override
  String get sonarTubeCopyTranscript => 'Copiar transcrição';

  @override
  String get sonarTubeTranscriptCopied =>
      'Transcrição copiada para a área de transferência';

  @override
  String get sonarTubeTranscriptSavedInDocuments =>
      'A transcrição foi salva em Documentos.';

  @override
  String get copyToClipboard => 'Copiar para a área de transferência';

  @override
  String get textCopiedToClipboard =>
      'Texto copiado para a área de transferência';

  @override
  String get protectDocumentWithPassword => 'Proteger com senha';

  @override
  String get removeDocumentPasswordProtection => 'Remover proteção por senha';

  @override
  String get documentPassword => 'Senha';

  @override
  String get confirmDocumentPassword => 'Confirmar senha';

  @override
  String get chooseDocumentPassword =>
      'Digite uma senha e confirme-a. Ela será solicitada antes de abrir ou compartilhar este documento.';

  @override
  String get enterCurrentDocumentPassword =>
      'Digite a senha atual para remover a proteção.';

  @override
  String get documentPasswordRequired => 'Digite uma senha.';

  @override
  String get documentPasswordsDoNotMatch => 'As senhas não coincidem.';

  @override
  String get incorrectDocumentPassword => 'Senha incorreta.';

  @override
  String get documentPasswordProtectionEnabled => 'Proteção por senha ativada.';

  @override
  String get documentPasswordProtectionRemoved =>
      'Proteção por senha removida.';

  @override
  String get documentPasswordRequiredTitle => 'Senha necessária';

  @override
  String get enterDocumentPasswordToShare =>
      'Este documento está protegido. Digite a senha para continuar o compartilhamento.';

  @override
  String get enterDocumentPasswordToOpen =>
      'Este documento está protegido. Digite a senha para abri-lo.';

  @override
  String get documentPasswordProtectedStatus => 'Protegido por senha';

  @override
  String get rename => 'Renomear';

  @override
  String get renameRecording => 'Renomear gravação';

  @override
  String get newRecordingName => 'Novo nome da gravação';

  @override
  String get recordingCannotRenameWhileInProgress =>
      'Não é possível renomear uma gravação em andamento.';

  @override
  String get recordingNameAlreadyExists =>
      'Já existe uma gravação com este nome.';

  @override
  String get renameDocument => 'Renomear documento';

  @override
  String get newDocumentName => 'Novo nome do documento';

  @override
  String get documentNameAlreadyExists =>
      'Já existe um documento com este nome.';

  @override
  String get recordingExitPrompt =>
      'A gravação está em andamento. Deseja pará-la ou continuar a gravação?';

  @override
  String get continueRecording => 'Continuar gravação';

  @override
  String get settingsShowOnlyMultilingualEdgeVoices =>
      'Mostrar apenas vozes multilíngues';

  @override
  String get weatherAirQuality => 'Qualidade do ar';

  @override
  String get weatherAirQualityGood => 'Boa';

  @override
  String get weatherAirQualityFair => 'Razoável';

  @override
  String get weatherAirQualityModerate => 'Moderada';

  @override
  String get weatherAirQualityPoor => 'Ruim';

  @override
  String get weatherAirQualityVeryPoor => 'Muito ruim';

  @override
  String get weatherAirQualityExtremelyPoor => 'Extremamente ruim';

  @override
  String get sonarpadAudiodescriptionsTitle => 'Audiodescrições Sonarpad';

  @override
  String get sonarpadAudiodescriptionsAll =>
      'Todas as audiodescrições Sonarpad';

  @override
  String get sonarpadAudiodescriptionsSearchHint =>
      'Pesquisar um filme, série ou episódio';

  @override
  String get sortBy => 'Ordenar por';

  @override
  String get sortAlphabetical => 'Alfabético';

  @override
  String get sortChronological => 'Cronológico';

  @override
  String get contentUnavailable => 'Conteúdo indisponível.';

  @override
  String get downloadUnavailable => 'Download indisponível.';

  @override
  String get sonarTubeChannelPlaylists => 'Playlists';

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
  String get sonarTubeViewDescription => 'Ver descrição';

  @override
  String get sonarTubeDescription => 'Descrição';

  @override
  String get sonarTubeNoDescription =>
      'Nenhuma descrição disponível para este vídeo.';

  @override
  String get pyannoteTestTitle => 'Teste móvel do pyannote';

  @override
  String get pyannoteTestInstructions =>
      'Este teste usa o mesmo modelo ONNX do pyannote que o Windows. Para a primeira comparação, use o teste rápido dos primeiros 2 minutos.';

  @override
  String get pyannoteQuickTest =>
      'Teste rápido do pyannote: primeiros 2 minutos';

  @override
  String get pyannoteFullTest => 'Teste completo do pyannote: arquivo inteiro';

  @override
  String get pyannoteShareArtifacts =>
      'Compartilhar WAV canônico e resultado JSON móvel';

  @override
  String get pyannoteInitialStatus =>
      'Escolha um arquivo de áudio ou vídeo. Para a primeira comparação, use o teste rápido.';

  @override
  String get pyannotePreparingQuick =>
      'Preparando o teste rápido dos primeiros 2 minutos...';

  @override
  String get pyannotePreparingFull => 'Preparando o teste completo...';

  @override
  String get pyannoteCompletedStatus =>
      'Teste móvel concluído. Compartilhe o WAV e o JSON e use o mesmo WAV no teste do Windows.';

  @override
  String get pyannoteFilesUnavailable =>
      'Os arquivos do último teste não estão mais disponíveis.';

  @override
  String get pyannoteFailure => 'O teste do pyannote falhou.';

  @override
  String get pyannoteShareText =>
      'Sonarpad: teste móvel de paridade do pyannote. Use também o WAV canônico anexado no teste do Windows.';

  @override
  String get pyannoteShareSubject => 'Teste pyannote do Sonarpad';

  @override
  String get pyannoteBenchmark10Min =>
      'Benchmark do pyannote: primeiros 10 minutos';

  @override
  String get pyannoteBenchmarkPreparing =>
      'Executando benchmark do pyannote nos primeiros 10 minutos...';

  @override
  String get pyannoteBenchmarkCompleted =>
      'Benchmark concluído. Os resultados detalhados foram registrados no log do Sonarpad.';

  @override
  String get pyannoteCandidateValidation5x10m =>
      'Validar passo 2 + margem 0,35 em cinco trechos de 10 minutos';

  @override
  String get pyannoteCandidateValidationPreparing =>
      'Executando a validação do pyannote em cinco trechos do filme...';

  @override
  String get pyannoteCandidateValidationPassed =>
      'Validação concluída: passo 2 + margem 0,35 passou nos critérios de segurança. Consulte o log para detalhes.';

  @override
  String get pyannoteCandidateValidationFailed =>
      'Validação concluída: passo 2 + margem 0,35 não passou em todos os critérios de segurança. Consulte o log para detalhes.';

  @override
  String get pyannoteXnnpackBenchmark10Min =>
      'Benchmark CPU vs XNNPACK: primeiros 10 minutos';

  @override
  String get pyannoteXnnpackBenchmarkPreparing =>
      'Comparando CPU e XNNPACK nos primeiros 10 minutos...';

  @override
  String get pyannoteXnnpackBenchmarkCompleted =>
      'Benchmark CPU vs XNNPACK concluído. Verifique o log para paridade e velocidade.';

  @override
  String get audioDescriptionCreateAiTitle => 'Criar audiodescrição com IA';

  @override
  String get audioDescriptionChooseVideo => 'Escolher vídeo';

  @override
  String get audioDescriptionAiService => 'Serviço de IA';

  @override
  String get audioDescriptionUseGeminiKey => 'Usar chave API Gemini';

  @override
  String get audioDescriptionUseSonarpadAi => 'Usar serviço Sonarpad AI';

  @override
  String get audioDescriptionGeminiApiKey => 'Chave API Gemini';

  @override
  String get audioDescriptionGeminiModel => 'Modelo Gemini';

  @override
  String get audioDescriptionRefreshModels => 'Atualizar lista de modelos';

  @override
  String get audioDescriptionRefreshingModels => 'A atualizar modelos...';

  @override
  String get audioDescriptionSonarpadCode => 'Código pessoal Sonarpad AI';

  @override
  String get audioDescriptionActivateSonarpad =>
      'Ativar / verificar Sonarpad AI';

  @override
  String get audioDescriptionActivatingSonarpad => 'A ativar Sonarpad AI...';

  @override
  String get audioDescriptionServerManagedModel =>
      'Gerido pelo serviço Sonarpad AI';

  @override
  String get audioDescriptionLanguage => 'Idioma da audiodescrição';

  @override
  String get audioDescriptionCustomInstructions =>
      'Instruções para o Gemini (opcional). Por exemplo, descreva principalmente as roupas ou use uma linguagem mais simples.';

  @override
  String get audioDescriptionDetailLevel => 'Nível de detalhe';

  @override
  String get audioDescriptionDetailConcise => 'Breve';

  @override
  String get audioDescriptionDetailNormal => 'Normal';

  @override
  String get audioDescriptionDetailDetailed => 'Detalhada';

  @override
  String get audioDescriptionDetailIntensive => 'Intensiva';

  @override
  String get audioDescriptionExtendedPauses =>
      'Ativar pausas prolongadas quando uma descrição não cabe num silêncio';

  @override
  String get audioDescriptionRecognizeCharacters =>
      'Tentar reconhecer personagens e usar os seus nomes';

  @override
  String get audioDescriptionMp3Bitrate => 'Taxa de bits MP3';

  @override
  String get audioDescriptionSourceVolume => 'Volume do filme';

  @override
  String get audioDescriptionSourceVolumeHint =>
      'Ajuste o volume base do filme. Ele é reduzido ainda mais automaticamente durante a audiodescrição.';

  @override
  String get audioDescriptionAudioNormal => 'Normal';

  @override
  String get audioDescriptionMixPreview => 'Ouvir teste com filme e voz';

  @override
  String get audioDescriptionMixPreviewPreparing =>
      'Preparando o teste de áudio';

  @override
  String get audioDescriptionMixPreviewStop => 'Parar teste de áudio';

  @override
  String get audioDescriptionMixPreviewPhrase =>
      'Teste de audiodescrição com redução automática do som.';

  @override
  String get audioDescriptionMixPreviewHint =>
      'Após ajustar o volume, começa um breve teste com um trecho do filme, a voz escolhida e a redução automática do áudio do filme.';

  @override
  String get audioDescriptionSaveProject =>
      'Salvar também o projeto para edição futura';

  @override
  String get audioDescriptionCreate => 'Criar audiodescrição';

  @override
  String get audioDescriptionVoiceTesting => 'A testar a voz...';

  @override
  String get audioDescriptionApiKeyRequired =>
      'Introduza uma chave API Gemini.';

  @override
  String get audioDescriptionModelsUpdated =>
      'Lista de modelos Gemini atualizada.';

  @override
  String get audioDescriptionModelsError =>
      'Não foi possível atualizar a lista de modelos Gemini.';

  @override
  String get audioDescriptionSonarpadCodeRequired =>
      'Digite seu código pessoal Sonarpad AI.';

  @override
  String get audioDescriptionSonarpadActivated =>
      'Sonarpad AI está ativo neste dispositivo.';

  @override
  String get audioDescriptionSonarpadActivationError =>
      'Não foi possível ativar ou verificar Sonarpad AI.';

  @override
  String get audioDescriptionSonarpadDeviceLimitReached =>
      'O número máximo de dispositivos associados a este código Sonarpad AI foi atingido. Remova um dispositivo já associado ou entre em contato com o suporte.';

  @override
  String get audioDescriptionSonarpadBalance => 'Crédito Sonarpad AI';

  @override
  String get audioDescriptionSonarpadBalanceUnavailable =>
      'Crédito indisponível.';

  @override
  String get audioDescriptionSonarpadInsufficientCredit =>
      'O crédito é insuficiente. Recarregue sua chave API para continuar a audiodescrever seus conteúdos.';

  @override
  String get audioDescriptionEdgeVoiceReady =>
      'A voz Edge selecionada está disponível.';

  @override
  String get audioDescriptionChooseVideoFirst =>
      'Escolha primeiro um arquivo de vídeo.';

  @override
  String get audioDescriptionStagePreparing => 'A preparar o vídeo...';

  @override
  String get audioDescriptionStageDialogue =>
      'A detetar diálogos com pyannote...';

  @override
  String get audioDescriptionStageVideo => 'A preparar segmentos de vídeo...';

  @override
  String get audioDescriptionStageGemini => 'A gerar audiodescrições com IA...';

  @override
  String get audioDescriptionStageTts => 'A criar as vozes...';

  @override
  String get audioDescriptionStageMixing => 'A criar o MP3 audiodescrito...';

  @override
  String get audioDescriptionCompleted => 'Audiodescrição concluída.';

  @override
  String get audioDescriptionCancelled =>
      'Criação da audiodescrição cancelada.';

  @override
  String get audioDescriptionCancelling => 'A cancelar...';

  @override
  String get audioDescriptionGenerationFailed =>
      'Falha ao criar a audiodescrição.';

  @override
  String get audioDescriptionGetGeminiKey => 'Obter uma chave API Gemini';

  @override
  String get audioDescriptionKeepCharacterCatalog =>
      'Salvar e atualizar o catálogo de personagens: útil para uma série';

  @override
  String get audioDescriptionCharacterCatalogChoose =>
      'Escolher um catálogo de personagens salvo';

  @override
  String get audioDescriptionCharacterCatalogNew => 'Novo catálogo';

  @override
  String get audioDescriptionCharacterCatalogNameTitle =>
      'Catálogo de personagens';

  @override
  String get audioDescriptionCharacterCatalogNamePrompt =>
      'Como você quer chamar o catálogo de personagens?';

  @override
  String get audioDescriptionCharacterCatalogNameError =>
      'Digite um nome para o catálogo de personagens.';

  @override
  String get audioDescriptionCharacterCatalogSaved =>
      'Catálogo de personagens atualizado.';

  @override
  String get audioDescriptionCharacterCatalogSaveWarning =>
      'A audiodescrição foi criada, mas não foi possível salvar o catálogo de personagens:';

  @override
  String get audioDescriptionRecognizeScreenText =>
      'Reconhecer texto importante na tela e incluí-lo na audiodescrição';

  @override
  String get audioDescriptionHighDemandTitle => 'Serviço de IA muito ocupado';

  @override
  String get audioDescriptionHighDemandMessage =>
      'O serviço de IA continua indisponível após várias tentativas. Continuar aguardando e tentando novamente?';

  @override
  String get audioDescriptionContinueWaiting => 'Continuar aguardando';

  @override
  String get audioDescriptionStopGeneration => 'Interromper';

  @override
  String get audioDescriptionQuotaTitle => 'Cota do Gemini esgotada';

  @override
  String get audioDescriptionQuotaMessage =>
      'O modelo Gemini atual esgotou a cota. Você pode escolher outro modelo, continuar aguardando ou interromper.';

  @override
  String get audioDescriptionSwitchModel => 'Escolher outro modelo';

  @override
  String get audioDescriptionOverlapTitle => 'Alternativa final';

  @override
  String get audioDescriptionOverlapMessage =>
      'Nenhuma descrição gerada cabe com segurança nos espaços sem diálogo. Quer usar a alternativa final que pode colocar narração sobre o diálogo? Ela nunca é ativada automaticamente.';

  @override
  String get audioDescriptionAllowOverlap => 'Usar alternativa final';

  @override
  String get audioDescriptionResumeTitle =>
      'Foi encontrado um trabalho de audiodescrição anterior';

  @override
  String get audioDescriptionResumeMessage =>
      'O Sonarpad encontrou um ponto de controle compatível. Retomar do último trecho concluído ou recomeçar do início?';

  @override
  String get audioDescriptionResume => 'Retomar';

  @override
  String get audioDescriptionRestart => 'Recomeçar';

  @override
  String get audioDescriptionStageBriefRetry =>
      'Repetindo a análise com descrições breves...';

  @override
  String get audioDescriptionBriefRetryTitle =>
      'Tentar novamente com descrições breves';

  @override
  String get audioDescriptionBriefRetryMessage =>
      'Nenhuma descrição gerada cabe com segurança nos espaços sem diálogo. Antes de permitir narração sobre os diálogos, deseja repetir uma vez a análise com descrições bem breves?';

  @override
  String get audioDescriptionRetryBrief => 'Tentar novamente no modo Breve';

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
      'Tem certeza de que deseja cancelar a criação da audiodescrição?';

  @override
  String get audioDescriptionEditProject => 'Editar projeto existente';

  @override
  String get audioDescriptionFindProject => 'Pesquisar nos Documentos Sonarpad';

  @override
  String get audioDescriptionBrowseProject => 'Procurar arquivo…';

  @override
  String get audioDescriptionNoSavedProjects =>
      'Nenhum projeto encontrado nos Documentos Sonarpad.';

  @override
  String get audioDescriptionContinueAi => 'Continuar audiodescrição com IA';

  @override
  String get audioDescriptionNoCheckpoint =>
      'Nenhuma audiodescrição interrompida foi encontrada para este vídeo. Selecione o vídeo original usado anteriormente.';

  @override
  String get sonarTubeSaveFormatPrompt => 'Escolha o formato de salvamento';

  @override
  String get sonarTubeSaveAsMp4 => 'Salvar como MP4';

  @override
  String get sonarTubeSaveAsMp3 => 'Salvar como MP3';

  @override
  String get developerReportText => 'Descrição do relato';

  @override
  String get audioDescriptionCreateVideoOutput =>
      'Salvar a audiodescrição no vídeo';

  @override
  String get audioDescriptionLoadCharacterCatalog =>
      'Carregar catálogo de personagens';

  @override
  String get audioDescriptionImportCharacterCatalog =>
      'Importar catálogo de arquivo';

  @override
  String get audioDescriptionCharacterCatalogLoaded =>
      'Catálogo de personagens carregado.';

  @override
  String get audioDescriptionCreateWithAi => 'Criar audiodescrição com IA';

  @override
  String get settingsHomeCustomization => 'Personalizar tela inicial';

  @override
  String get settingsHomeCustomizationHint =>
      'Escolha quais itens mostrar e, sem categorias, a ordem deles.';

  @override
  String get homeCategories => 'Categorias';

  @override
  String get homeCategoriesHint =>
      'Agrupar os itens da tela inicial em categorias.';

  @override
  String get homeVisibleItems => 'Itens visíveis';

  @override
  String get homeReorderItems => 'Reordenar itens';

  @override
  String get homeResetDefaults => 'Restaurar padrões';

  @override
  String get homeResetDefaultsConfirmTitle => 'Restaurar a tela inicial?';

  @override
  String get homeResetDefaultsConfirmMessage =>
      'Todos os recursos disponíveis voltarão a ser exibidos, as categorias serão ativadas e as ordens personalizadas serão apagadas.';

  @override
  String get homeResetDefaultsDone =>
      'A tela inicial foi restaurada para os padrões.';

  @override
  String get homeReorderTitle => 'Reordenar tela inicial';

  @override
  String get homeMoveItem => 'Mover item';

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
  String get homeOpeningHours => 'Horários de funcionamento';

  @override
  String get homeDirectory => 'Buscar lugares e empresas';

  @override
  String get treccaniTitle => 'Enciclopédia Treccani';

  @override
  String get treccaniSearchLabel => 'Pesquisar na Enciclopédia Treccani';

  @override
  String get treccaniNoResults => 'Nenhuma entrada Treccani encontrada';

  @override
  String get treccaniWholeEntry => 'Entrada completa';

  @override
  String get joinMediaTitle => 'Unir arquivos de mídia';

  @override
  String get joinMediaDescription =>
      'Adicione dois ou mais arquivos de áudio ou vídeo, escolha a ordem e o formato de saída e una tudo em um único arquivo.';

  @override
  String get joinMediaAddFiles => 'Adicionar arquivos de mídia';

  @override
  String get joinMediaLoadingFiles => 'Verificando os arquivos selecionados…';

  @override
  String get joinMediaFilesTitle => 'Arquivos para unir';

  @override
  String get joinMediaNoFiles => 'Nenhum arquivo adicionado ainda.';

  @override
  String get joinMediaVideoLabel => 'Vídeo';

  @override
  String get joinMediaAudioLabel => 'Áudio';

  @override
  String get joinMediaActionsHint =>
      'Ações disponíveis: Mover para cima, Mover para baixo, Remover.';

  @override
  String get joinMediaRemove => 'Remover';

  @override
  String get joinMediaOutputMp4 =>
      'Formato de saída: MP4. Arquivos somente de áudio usam tela preta; vídeos sem áudio recebem uma faixa de silêncio.';

  @override
  String get joinMediaOutputMp3 => 'Formato de saída: MP3.';

  @override
  String get joinMediaJoin => 'Unir';

  @override
  String get joinMediaFileSkipped =>
      'Um arquivo foi ignorado porque está inacessível ou não contém áudio ou vídeo utilizável.';

  @override
  String get joinMediaFilesAdded => 'Arquivos de mídia adicionados.';

  @override
  String get joinMediaRemoved => 'Item removido.';

  @override
  String get joinMediaNeedTwoFiles =>
      'Adicione pelo menos dois arquivos para unir.';

  @override
  String get joinMediaProcessing => 'Unindo arquivos de mídia';

  @override
  String get joinMediaCancelled => 'União cancelada.';

  @override
  String get joinMediaFailed => 'Não foi possível unir os arquivos de mídia.';

  @override
  String get joinMediaPreparing => 'Preparando';

  @override
  String get joinMediaNormalizing => 'Preparando arquivo';

  @override
  String get joinMediaMerging => 'Unindo arquivos';

  @override
  String get joinMediaVerifying => 'Verificação final';

  @override
  String get joinMediaCompleting => 'Finalizando';

  @override
  String get joinMediaCompleted =>
      'União concluída. Escolha onde salvar o arquivo.';

  @override
  String get joinMediaFormat => 'Formato de união';

  @override
  String get joinMediaChooseFormat => 'Escolher formato de união';

  @override
  String get joinMediaAudioFormatHint =>
      'Com apenas arquivos de áudio, você pode escolher MP3, M4A, WAV, FLAC, OGG, OPUS, AAC, WMA ou AIFF. Padrão: MP3.';

  @override
  String get joinMediaVideoFormatHint =>
      'Com arquivos de vídeo ou mistos, você pode escolher MP4, MKV, MOV, AVI, WMV, MPEG/MPG, FLV, 3GP ou TS. Padrão: MP4.';

  @override
  String get joinMediaCancelConfirmTitle => 'Cancelar a união?';

  @override
  String get joinMediaCancelConfirmMessage =>
      'Tem certeza de que deseja cancelar? O processo FFmpeg em execução será interrompido.';

  @override
  String get joinMediaKeepWorking => 'Continuar';

  @override
  String get joinMediaConfirmCancel => 'Cancelar união';

  @override
  String get joinMediaCancelling => 'Cancelando…';

  @override
  String get selectDocuments => 'Selecionar documentos';

  @override
  String get deleteSelectedDocumentsConfirmation =>
      'Excluir permanentemente os documentos selecionados?';

  @override
  String documentsRemovedCount(int count) {
    return 'Documentos excluídos: $count.';
  }

  @override
  String get streamReconnecting => 'Tentando reconectar…';

  @override
  String get streamPlaybackRetryMessage =>
      'O canal não iniciou. Selecione Tentar novamente para atualizar o link.';

  @override
  String get settingsMediaSpeedControl =>
      'Ativar o controle de velocidade dos arquivos de mídia';

  @override
  String get settingsMediaSpeedControlHint =>
      'Mostra o controle de velocidade para Sonartube, podcasts e outros conteúdos gravados. As transmissões ao vivo ficam excluídas.';

  @override
  String get settingsPreferRaiAudioDescription =>
      'Preferir audiodescrição quando disponível';

  @override
  String get settingsPreferRaiAudioDescriptionHint =>
      'Nos canais Rai, usa automaticamente a faixa com audiodescrição quando disponível. Desative esta opção para preferir o áudio italiano normal.';

  @override
  String get mediaPlaybackSpeed => 'Velocidade de reprodução';

  @override
  String get mediaPlaybackSpeedNormal => 'Normal';

  @override
  String get mediaPlaybackSpeedUnavailable =>
      'Esta velocidade não é compatível com o conteúdo. A velocidade anterior foi restaurada.';

  @override
  String get mediaPlaybackSpeedRecoveryFailed =>
      'Não foi possível restaurar a velocidade. Abra o conteúdo novamente para tentar outra vez.';

  @override
  String mediaPlaybackSpeedChanged(String speed) {
    return 'Velocidade de reprodução: $speed';
  }

  @override
  String get routeServiceInvalidAddress => 'Endereço inválido';

  @override
  String routeServiceGeocodingNetworkError(int statusCode) {
    return 'Erro de rede de geocodificação: HTTP $statusCode';
  }

  @override
  String routeServiceNetworkError(int statusCode) {
    return 'Erro de rede de rota: HTTP $statusCode';
  }

  @override
  String get routeServiceServerError => 'Erro do servidor';

  @override
  String get routeServiceCalculationError =>
      'Erro de cálculo de rota do servidor';

  @override
  String get routeServiceUnauthorized =>
      'Cliente não autorizado. Atualize o Sonarpad ou verifique a configuração do aplicativo.';

  @override
  String get routeServiceStartNotFound => 'Endereço de partida não encontrado';

  @override
  String get routeServiceDestinationNotFound =>
      'Endereço de destino não encontrado';

  @override
  String get radioLanguageRo => 'Romeno';

  @override
  String get radioCountryOptionRo => 'Romênia';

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
  String get listTimestampToday => 'hoje';

  @override
  String get listTimestampYesterday => 'ontem';

  @override
  String get listTimestampDayBeforeYesterday => 'anteontem';

  @override
  String get listTimestampTomorrow => 'amanhã';

  @override
  String get listTimestampDayAfterTomorrow => 'depois de amanhã';

  @override
  String get articleTitleNotFound => 'Título não encontrado';

  @override
  String get articleUnknownTitle => 'Título desconhecido';

  @override
  String get articleAuthorPrefix => 'Por';

  @override
  String get audioDescriptionProjectEditorTitle =>
      'Editar projeto de audiodescrição';

  @override
  String get audioDescriptionProjectOpen => 'Abrir projeto de audiodescrição';

  @override
  String get audioDescriptionProjectLabel => 'Project';

  @override
  String get audioDescriptionProjectChooseSource => 'Escolher vídeo original';

  @override
  String get audioDescriptionProjectSource => 'Original video';

  @override
  String get audioDescriptionProjectDescription => 'Descrição';

  @override
  String get audioDescriptionProjectDescriptionText => 'Texto da descrição';

  @override
  String get audioDescriptionProjectPreviewDescription =>
      'Reproduzir descrição';

  @override
  String get audioDescriptionProjectApplyText => 'Aplicar alteração';

  @override
  String get audioDescriptionProjectDeleteDescription => 'Excluir descrição';

  @override
  String get audioDescriptionProjectDeleteConfirmation =>
      'Delete the selected description from the project?';

  @override
  String get audioDescriptionProjectCannotDeleteLast =>
      'The only description in the project cannot be deleted.';

  @override
  String get audioDescriptionProjectApplyVoice => 'Aplicar voz ao projeto';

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
  String get audioDescriptionProjectReexportMp3 => 'Exportar MP3 novamente';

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
  String get audioDescriptionProjectWorking => 'Processando projeto…';

  @override
  String get audioDescriptionProjectExported => 'Projeto exportado.';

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
  String get audioDescriptionProjectShare => 'Compartilhar';

  @override
  String get audioDescriptionProjectSaveDocuments =>
      'Salvar em Documentos Sonarpad';

  @override
  String get audioDescriptionProjectSavedDocuments =>
      'Files saved in Sonarpad Documents.';

  @override
  String get audioDescriptionProjectCancel => 'Cancel';

  @override
  String get audioDescriptionProjectChooseFromFiles =>
      'Escolher vídeo dos Arquivos';

  @override
  String get audioDescriptionProjectImportFromPhotos =>
      'Importar vídeo de Fotos';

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
      'Este artigo é reservado a assinantes.';

  @override
  String wikipediaSearchHttpError(int statusCode) {
    return 'Erro da Wikipédia: $statusCode';
  }

  @override
  String wikipediaImportHttpError(int statusCode) {
    return 'Erro ao importar da Wikipédia: $statusCode';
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
  String get podcastCategoryAll => 'Todas as categorias';

  @override
  String get podcastCategoryArts => 'Artes';

  @override
  String get podcastCategoryBusiness => 'Negócios';

  @override
  String get podcastCategoryComedy => 'Comédia';

  @override
  String get podcastCategoryEducation => 'Educação';

  @override
  String get podcastCategoryFiction => 'Ficção';

  @override
  String get podcastCategoryGovernment => 'Governo';

  @override
  String get podcastCategoryHealthAndFitness => 'Saúde e fitness';

  @override
  String get podcastCategoryHistory => 'História';

  @override
  String get podcastCategoryKidsAndFamily => 'Crianças e família';

  @override
  String get podcastCategoryLeisure => 'Lazer';

  @override
  String get podcastCategoryMusic => 'Música';

  @override
  String get podcastCategoryNews => 'Notícias';

  @override
  String get podcastCategoryReligionAndSpirituality =>
      'Religião e espiritualidade';

  @override
  String get podcastCategoryScience => 'Ciência';

  @override
  String get podcastCategorySocietyAndCulture => 'Sociedade e cultura';

  @override
  String get podcastCategorySports => 'Desporto';

  @override
  String get podcastCategoryTechnology => 'Tecnologia';

  @override
  String get podcastCategoryTrueCrime => 'Crime real';

  @override
  String get podcastCategoryTvAndFilm => 'TV e cinema';

  @override
  String get podcastCategoryBooks => 'Livros';

  @override
  String get podcastCategoryDesign => 'Design';

  @override
  String get podcastCategoryFashionAndBeauty => 'Moda e beleza';

  @override
  String get podcastCategoryFood => 'Comida';

  @override
  String get podcastCategoryPerformingArts => 'Artes performativas';

  @override
  String get podcastCategoryVisualArts => 'Artes visuais';

  @override
  String get podcastCategoryCareers => 'Carreiras';

  @override
  String get podcastCategoryEntrepreneurship => 'Empreendedorismo';

  @override
  String get podcastCategoryInvesting => 'Investimentos';

  @override
  String get podcastCategoryManagement => 'Gestão';

  @override
  String get podcastCategoryMarketing => 'Marketing';

  @override
  String get podcastCategoryNonProfit => 'Sem fins lucrativos';

  @override
  String get podcastCategoryComedyInterviews => 'Entrevistas de comédia';

  @override
  String get podcastCategoryImprov => 'Improvisação';

  @override
  String get podcastCategoryStandUp => 'Stand-up';

  @override
  String get podcastCategoryCourses => 'Cursos';

  @override
  String get podcastCategoryHowTo => 'Tutoriais';

  @override
  String get podcastCategoryLanguageLearning => 'Aprendizagem de línguas';

  @override
  String get podcastCategorySelfImprovement => 'Desenvolvimento pessoal';

  @override
  String get podcastCategoryComedyFiction => 'Ficção cómica';

  @override
  String get podcastCategoryDrama => 'Drama';

  @override
  String get podcastCategoryScienceFiction => 'Ficção científica';

  @override
  String get podcastCategoryAlternativeHealth => 'Saúde alternativa';

  @override
  String get podcastCategoryFitness => 'Fitness';

  @override
  String get podcastCategoryMedicine => 'Medicina';

  @override
  String get podcastCategoryMentalHealth => 'Saúde mental';

  @override
  String get podcastCategoryNutrition => 'Nutrição';

  @override
  String get podcastCategorySexuality => 'Sexualidade';

  @override
  String get podcastCategoryEducationForKids => 'Educação para crianças';

  @override
  String get podcastCategoryParenting => 'Parentalidade';

  @override
  String get podcastCategoryPetsAndAnimals => 'Animais de estimação';

  @override
  String get podcastCategoryStoriesForKids => 'Histórias para crianças';

  @override
  String get podcastCategoryAnimationAndManga => 'Animação e manga';

  @override
  String get podcastCategoryAutomotive => 'Automóveis';

  @override
  String get podcastCategoryAviation => 'Aviação';

  @override
  String get podcastCategoryCrafts => 'Artesanato';

  @override
  String get podcastCategoryGames => 'Jogos';

  @override
  String get podcastCategoryHobbies => 'Passatempos';

  @override
  String get podcastCategoryHomeAndGarden => 'Casa e jardim';

  @override
  String get podcastCategoryVideoGames => 'Videojogos';

  @override
  String get podcastCategoryMusicCommentary => 'Comentários musicais';

  @override
  String get podcastCategoryMusicHistory => 'História da música';

  @override
  String get podcastCategoryMusicInterviews => 'Entrevistas musicais';

  @override
  String get podcastCategoryBusinessNews => 'Notícias de economia';

  @override
  String get podcastCategoryDailyNews => 'Notícias diárias';

  @override
  String get podcastCategoryEntertainmentNews => 'Notícias de entretenimento';

  @override
  String get podcastCategoryNewsCommentary => 'Comentários às notícias';

  @override
  String get podcastCategoryPolitics => 'Política';

  @override
  String get podcastCategorySportsNews => 'Notícias de desporto';

  @override
  String get podcastCategoryTechNews => 'Notícias de tecnologia';

  @override
  String get podcastCategoryBuddhism => 'Budismo';

  @override
  String get podcastCategoryChristianity => 'Cristianismo';

  @override
  String get podcastCategoryHinduism => 'Hinduísmo';

  @override
  String get podcastCategoryIslam => 'Islão';

  @override
  String get podcastCategoryJudaism => 'Judaísmo';

  @override
  String get podcastCategoryReligion => 'Religião';

  @override
  String get podcastCategorySpirituality => 'Espiritualidade';

  @override
  String get podcastCategoryAstronomy => 'Astronomia';

  @override
  String get podcastCategoryChemistry => 'Química';

  @override
  String get podcastCategoryEarthSciences => 'Ciências da Terra';

  @override
  String get podcastCategoryLifeSciences => 'Ciências da vida';

  @override
  String get podcastCategoryMathematics => 'Matemática';

  @override
  String get podcastCategoryNaturalSciences => 'Ciências naturais';

  @override
  String get podcastCategoryNature => 'Natureza';

  @override
  String get podcastCategoryPhysics => 'Física';

  @override
  String get podcastCategorySocialSciences => 'Ciências sociais';

  @override
  String get podcastCategoryDocumentary => 'Documentários';

  @override
  String get podcastCategoryPersonalJournals => 'Diários pessoais';

  @override
  String get podcastCategoryPhilosophy => 'Filosofia';

  @override
  String get podcastCategoryPlacesAndTravel => 'Lugares e viagens';

  @override
  String get podcastCategoryRelationships => 'Relações';

  @override
  String get podcastCategoryBaseball => 'Basebol';

  @override
  String get podcastCategoryBasketball => 'Basquetebol';

  @override
  String get podcastCategoryCricket => 'Críquete';

  @override
  String get podcastCategoryFantasySports => 'Desporto fantasy';

  @override
  String get podcastCategoryFootball => 'Futebol americano';

  @override
  String get podcastCategoryGolf => 'Golfe';

  @override
  String get podcastCategoryHockey => 'Hóquei';

  @override
  String get podcastCategoryRugby => 'Râguebi';

  @override
  String get podcastCategoryRunning => 'Corrida';

  @override
  String get podcastCategorySoccer => 'Futebol';

  @override
  String get podcastCategorySwimming => 'Natação';

  @override
  String get podcastCategoryTennis => 'Ténis';

  @override
  String get podcastCategoryVolleyball => 'Voleibol';

  @override
  String get podcastCategoryWilderness => 'Vida selvagem';

  @override
  String get podcastCategoryWrestling => 'Luta';

  @override
  String get podcastCategoryAfterShows => 'Depois do programa';

  @override
  String get podcastCategoryFilmHistory => 'História do cinema';

  @override
  String get podcastCategoryFilmInterviews => 'Entrevistas sobre cinema';

  @override
  String get podcastCategoryFilmReviews => 'Críticas de filmes';

  @override
  String get podcastCategoryTvReviews => 'Críticas de TV';

  @override
  String get weatherConditionClearSky => 'Céu limpo';

  @override
  String get weatherConditionMainlyClear => 'Predominantemente limpo';

  @override
  String get weatherConditionPartlyCloudy => 'Parcialmente nublado';

  @override
  String get weatherConditionOvercast => 'Encoberto';

  @override
  String get weatherConditionFog => 'Nevoeiro';

  @override
  String get weatherConditionRimeFog => 'Nevoeiro com geada';

  @override
  String get weatherConditionLightDrizzle => 'Chuvisco fraco';

  @override
  String get weatherConditionModerateDrizzle => 'Chuvisco moderado';

  @override
  String get weatherConditionDenseDrizzle => 'Chuvisco intenso';

  @override
  String get weatherConditionLightFreezingDrizzle => 'Chuvisco gelado fraco';

  @override
  String get weatherConditionDenseFreezingDrizzle => 'Chuvisco gelado intenso';

  @override
  String get weatherConditionLightRain => 'Chuva fraca';

  @override
  String get weatherConditionModerateRain => 'Chuva moderada';

  @override
  String get weatherConditionHeavyRain => 'Chuva intensa';

  @override
  String get weatherConditionLightFreezingRain => 'Chuva gelada fraca';

  @override
  String get weatherConditionHeavyFreezingRain => 'Chuva gelada intensa';

  @override
  String get weatherConditionLightSnowfall => 'Neve fraca';

  @override
  String get weatherConditionModerateSnowfall => 'Neve moderada';

  @override
  String get weatherConditionHeavySnowfall => 'Neve intensa';

  @override
  String get weatherConditionSnowGrains => 'Grãos de neve';

  @override
  String get weatherConditionLightRainShowers => 'Aguaceiros fracos';

  @override
  String get weatherConditionModerateRainShowers => 'Aguaceiros moderados';

  @override
  String get weatherConditionViolentRainShowers => 'Aguaceiros violentos';

  @override
  String get weatherConditionLightSnowShowers => 'Aguaceiros de neve fracos';

  @override
  String get weatherConditionHeavySnowShowers => 'Aguaceiros de neve intensos';

  @override
  String get weatherConditionThunderstorm => 'Trovoada';

  @override
  String get weatherConditionThunderstormLightHail =>
      'Trovoada com granizo fraco';

  @override
  String get weatherConditionThunderstormHeavyHail =>
      'Trovoada com granizo intenso';

  @override
  String get documentsImportFromFiles => 'Importar de Arquivos';

  @override
  String get sonarTubeOpenUrl => 'Abrir URL';

  @override
  String get sonarTubeUrlPrompt => 'Cole o URL de um vídeo do YouTube';

  @override
  String get sonarMusicAll => 'Tudo';

  @override
  String get sonarMusicSong => 'Músicas';

  @override
  String get sonarMusicVideo => 'Vídeos musicais';

  @override
  String get sonarMusicAlbum => 'Álbuns';

  @override
  String get sonarMusicAllAlbums => 'Todos os álbuns';

  @override
  String get sonarMusicArtist => 'Artistas';

  @override
  String get sonarMusicPlaylist => 'Playlists';

  @override
  String get sonarMusicFavorites => 'Favoritos';

  @override
  String get sonarMusicRecent => 'Ouvidos recentemente';

  @override
  String get sonarMusicOpen => 'Abrir URL';

  @override
  String get sonarMusicLoad => 'Carregar mais';

  @override
  String get sonarMusicArtistOpen => 'Ir para artista';

  @override
  String get sonarMusicAlbumOpen => 'Ir para álbum';

  @override
  String get sonarMusicPlayAll => 'Reproduzir tudo';

  @override
  String get sonarMusicShare => 'Compartilhar';

  @override
  String get sonarMusicAdd => 'Adicionar aos favoritos';

  @override
  String get sonarMusicRemove => 'Remover dos favoritos';

  @override
  String get sonarMusicEmpty => 'Sem resultados';

  @override
  String get sonarMusicInvalid => 'Não é possível abrir';

  @override
  String get sonarMusicDescription => 'Descrição';

  @override
  String get sonarMusicShuffle => 'Aleatório';

  @override
  String get sonarMusicSave => 'Salvar mídia';

  @override
  String get sonarMusicSuggest => 'Sugestões';

  @override
  String get sonarMusicSearchHint => 'Música, artista ou álbum';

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
  String get cloudFilePickerLoading => 'Carregando arquivo';

  @override
  String get cloudFilePickerPreparing => 'Preparando arquivo da nuvem…';

  @override
  String get cloudFilePickerUnknownSize => 'Carregando…';

  @override
  String get cloudFilePickerCancelling => 'Cancelando…';

  @override
  String get audioPlaybackNotificationChannelName => 'Reprodução de áudio';

  @override
  String get documentExportFallbackName => 'Documento';

  @override
  String get documentExportAudiobookSuffix => 'audiolivro';

  @override
  String get convertMediaWavFloat32 => '32 bits de ponto flutuante';

  @override
  String get cloudFilePickerCopying => 'Copiando o arquivo para o Sonarpad';

  @override
  String get audioDescriptionNonverbalVocals =>
      'Permitir descrições durante vocalizações não verbais';

  @override
  String get importVideoFromGallery => 'Escolher da galeria';

  @override
  String get sharedVideoOpen => 'Abrir vídeo';

  @override
  String get videoTypeUnavailable => 'Não é possível abrir esse tipo de vídeo.';

  @override
  String get developerReportEmailOptional =>
      'Email (opcional, para receber resposta)';

  @override
  String get developerReportEmailInvalid =>
      'Digite um email válido ou deixe o campo vazio.';

  @override
  String get convertMediaDestination => 'Destino dos arquivos convertidos';

  @override
  String get exportAskEveryTime => 'Perguntar sempre';

  @override
  String get selectAudioTrack => 'Selecionar faixa de áudio';

  @override
  String get radioSearchSongWithSonarMusic =>
      'Buscar a música com o SonarMusic';

  @override
  String get radioRecognizeSong => 'Reconhecer música';

  @override
  String get radioSongListening => 'Reconhecendo a música…';

  @override
  String get radioSongNoMatch => 'Música não reconhecida.';

  @override
  String get radioSongFailed =>
      'Não foi possível identificar a música. Tente novamente.';

  @override
  String get castToDevice => 'Transmitir para um dispositivo';

  @override
  String get castAirPlay => 'Escolher um dispositivo AirPlay';

  @override
  String get castFormatRejected =>
      'Este dispositivo não é compatível com este formato.';

  @override
  String get castNoDevices =>
      'Nenhum dispositivo encontrado. Verifique se usam a mesma rede Wi-Fi e tente novamente.';

  @override
  String get castFailure =>
      'A transmissão falhou ou a conexão foi perdida. Você pode continuar neste dispositivo.';

  @override
  String get castResumeHere => 'Continuar neste dispositivo';

  @override
  String get settingsShowCast =>
      'Mostrar «Transmitir para um dispositivo» nos reprodutores compatíveis';

  @override
  String get castStop => 'Parar transmissão';

  @override
  String get settingsHideCalendarSaints => 'Ocultar os santos no calendário';

  @override
  String get markdownFormat => 'Markdown (.md)';

  @override
  String get htmlFormat => 'HTML (.html)';

  @override
  String get recordingNotAdvancing =>
      'A gravação não está recebendo novos dados. Verifique a conexão e reinicie-a se necessário.';

  @override
  String get sonarTubeChannelCourses => 'Cursos';

  @override
  String get sonarTubeChannelPodcasts => 'Podcasts';

  @override
  String get favoriteVideosLatest => 'Vídeos mais recentes';

  @override
  String get favoriteVideosTitle => 'Vídeos mais recentes dos favoritos';

  @override
  String get favoriteVideosPartial =>
      'Não foi possível carregar alguns canais. Os vídeos dos outros canais são exibidos.';

  @override
  String get favoritesSortAlphabetically => 'Ordenar alfabeticamente';

  @override
  String get saveMediaContent => 'Salvar conteúdo';

  @override
  String get saveMp4WithAudiodescription => 'MP4 com audiodescrição';

  @override
  String get audioDescriptionProjectSegment => 'Segmento a analisar novamente';

  @override
  String get audioDescriptionProjectReanalyze =>
      'Analisar novamente o segmento';

  @override
  String get audioDescriptionProjectReanalyzeConfirm =>
      'Analisar novamente o segmento selecionado? Os textos atualizados substituirão as descrições correspondentes, mantendo os tempos salvos. Novas descrições serão adicionadas apenas nos espaços disponíveis. Será necessário exportar novamente o arquivo com audiodescrição.';

  @override
  String get convertMediaDocumentAudiobookHint =>
      'Para transformar um documento em audiolivro, vá a Documentos → Importar de Arquivos. Após a importação, escolha Exportar documento → Audiolivro MP3 (.mp3).';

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
      'O RaiPlay não retornou um endereço reproduzível após várias tentativas. O conteúdo pode estar temporariamente indisponível. Tente novamente mais tarde.';

  @override
  String get concertsTicketOneLogin => 'Entrar com sua conta TicketOne';

  @override
  String get concertsTicketOneRegister => 'Criar uma nova conta TicketOne';

  @override
  String get savePdfWithoutPassword => 'Salvar PDF sem senha';

  @override
  String get pdfUnprotectedCopyDescription =>
      'Salve uma cópia do PDF sem senha, preservando a diagramação e o conteúdo. O PDF original permanece intacto.';

  @override
  String get onlineDictionaryTitle => 'Dicionário online';

  @override
  String get onlineDictionaryWord => 'Palavra:';

  @override
  String get onlineDictionaryLanguage => 'Idioma do dicionário:';

  @override
  String get onlineDictionaryDefinitions => 'Configurações';

  @override
  String get onlineDictionarySynonyms => 'Sinônimos';

  @override
  String get onlineDictionaryNotFound => 'Palavra não encontrada.';

  @override
  String get onlineDictionaryLimited =>
      'Resultado muito longo. Refine a busca.';

  @override
  String get onlineDictionaryTranslation => 'Idioma da tradução do dicionário:';

  @override
  String get onlineDictionaryNone => 'Nenhuma';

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
  String get podcastRecorderTitle => 'Gravar podcast';

  @override
  String get podcastRecorderHint =>
      'Grave apenas o microfone. A música de fundo opcional é adicionada ao terminar. Os volumes se aplicam à gravação inteira. Use fones para não gravar o leitor de tela pelos alto-falantes. Ative a gravação em segundo plano para mudar de aplicativo ou bloquear a tela; caso contrário, a gravação é pausada. O estéreo depende do microfone e do dispositivo.';

  @override
  String get podcastRecorderMicVolume => 'Volume do microfone';

  @override
  String get podcastRecorderMusicVolume => 'Volume da música de fundo';

  @override
  String get podcastRecorderListenToMusic =>
      'Ouvir a música de fundo durante a gravação. Use fones de ouvido para evitar que o microfone capte também a música de fundo.';

  @override
  String get podcastRecorderChooseMusic =>
      'Escolher música de fundo (opcional)';

  @override
  String get podcastRecorderRemoveMusic => 'Remover música de fundo';

  @override
  String get podcastRecorderReady =>
      'Gravação pronta. Ajuste os volumes, ouça e salve.';

  @override
  String get podcastRecorderRecovered =>
      'Gravação anterior recuperada. Você pode ouvi-la e salvá-la.';

  @override
  String get podcastRecorderPermission =>
      'Permita o acesso ao microfone nas configurações do dispositivo para gravar.';

  @override
  String get podcastRecorderLeave =>
      'Sair? A gravação será interrompida e mantida para a próxima abertura.';

  @override
  String get podcastRecorderDiscard =>
      'Excluir esta gravação? Qualquer cópia já salva em Documentos será mantida.';

  @override
  String get podcastRecorderChooseIntro => 'Escolher abertura (opcional)';

  @override
  String get podcastRecorderChooseOutro => 'Escolher encerramento (opcional)';

  @override
  String get podcastRecorderRemoveIntro => 'Remover abertura';

  @override
  String get podcastRecorderRemoveOutro => 'Remover encerramento';

  @override
  String get dutch => 'Neerlandês';

  @override
  String get newsTranslateToInterface => 'Traduzir para português';

  @override
  String get newsTranslationCompleted => 'Tradução concluída';

  @override
  String get newsTranslating => 'Traduzindo';

  @override
  String get newsShowOriginal => 'Mostrar artigo original';

  @override
  String get newsTranslationFailed =>
      'Não foi possível traduzir. Tente novamente; o artigo original continua disponível.';

  @override
  String get newsTranslationPartial =>
      'Tradução parcial: ocorreu um erro. Apenas as partes já traduzidas são exibidas. Você pode voltar ao artigo original.';

  @override
  String get translateDocument => 'Traduzir documento';

  @override
  String get translationTargetLanguage => 'Idioma de destino';

  @override
  String get startTranslation => 'Iniciar tradução';

  @override
  String get documentTranslatedSuffix => 'traduzido';

  @override
  String get documentTranslationPartial =>
      'Tradução parcial: um erro interrompeu a tradução. O novo documento contém as partes já traduzidas. O original não foi alterado.';

  @override
  String get documentTranslationTextOnly =>
      'A tradução será salva em um novo documento de texto (.txt), sem a formatação original.';

  @override
  String get translatorTitle => 'Tradutor';

  @override
  String get translationSourceLanguage => 'Idioma de origem';

  @override
  String get translationDetectLanguage => 'Detectar automaticamente';

  @override
  String get translationInputText => 'Texto para traduzir';

  @override
  String get translationChooseFile => 'Escolher arquivo';

  @override
  String get translationResult => 'Resultado da tradução';

  @override
  String get translationTranslatedText => 'Texto traduzido';

  @override
  String get translationOriginalText => 'Texto original';

  @override
  String get translationSave => 'Salvar tradução';

  @override
  String get translationLibraryDocuments => 'Documentos · Sonarpad';

  @override
  String get sonarTubeChooseTranscriptLanguage =>
      'Escolha o idioma da transcrição';

  @override
  String get sonarTubeAutomaticCaptions => 'Legendas geradas automaticamente';

  @override
  String get mediaCutterSaveScope => 'O que salvar';

  @override
  String get mediaCutterSaveAll => 'Salvar todo o arquivo';

  @override
  String mediaCutterSaveOnlyPart(int part) {
    return 'Salvar apenas a parte $part';
  }

  @override
  String get mediaCutterExportVideo => 'Exportar áudio como vídeo';

  @override
  String get mediaCutterAudioOnly => 'Somente áudio';

  @override
  String get mediaCutterBlackVideo => 'Vídeo com imagem preta';

  @override
  String get mediaCutterImageVideo => 'Vídeo com imagem escolhida';

  @override
  String get mediaCutterChooseImage => 'Escolher imagem';

  @override
  String get mediaCutterGoToTime => 'Ir para o tempo…';

  @override
  String get mediaCutterTimeHint => 'Segundos, mm:ss ou hh:mm:ss';

  @override
  String get mediaCutterInvalidTime =>
      'Digite um tempo válido dentro da duração do arquivo.';

  @override
  String get mediaCutterClearMarkers => 'Limpar marcadores';

  @override
  String get mediaCutterMarkersCleared =>
      'Marcadores limpos. Os cortes aplicados são mantidos.';

  @override
  String get mediaCutterInsertMedia => 'Inserir outro arquivo…';

  @override
  String get mediaCutterInsertBefore => 'Inserir antes de…';

  @override
  String get mediaCutterAtEnd => 'No final';

  @override
  String get mediaCutterMediaInserted =>
      'Arquivo inserido. Os cortes e efeitos existentes são mantidos.';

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
      'O SonarPad não conseguiu terminar de salvar os dados de sincronização neste dispositivo. Tente novamente.';

  @override
  String get cloudSyncFailed =>
      'Sync failed. Local data is preserved. Check your connection and retry. If this device was revoked, disconnect it and connect again.';

  @override
  String get cloudSyncBadCode =>
      'Invalid or expired code. Generate a new code on the other device.';

  @override
  String get cloudSyncCollections => 'Favoritos e coleções';

  @override
  String get cloudSyncPreferences => 'Preferências dos módulos';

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
  String get clearFavorites => 'Limpar favoritos';

  @override
  String get confirmClearFavorites =>
      'Tem certeza de que deseja remover todos os favoritos desta seção?';

  @override
  String get clearPodcastSubscriptions => 'Remover todas as inscrições';

  @override
  String get confirmClearPodcastSubscriptions =>
      'Tem certeza de que deseja remover todas as inscrições em podcasts? Os arquivos baixados não serão excluídos.';

  @override
  String get podcastRecorderChannels => 'Canais de gravação';

  @override
  String get podcastRecorderMono => 'Mono';

  @override
  String get podcastRecorderStereo => 'Estéreo';

  @override
  String get podcastRecorderBackground => 'Continuar gravando em segundo plano';

  @override
  String get alphabeticalSortCompleted => 'Ordenação alfabética concluída.';

  @override
  String get weatherDailySituation => 'Previsão do dia';

  @override
  String get podcastBookmarks => 'Marcadores de podcasts';

  @override
  String get podcastNoBookmarks => 'Nenhum marcador de podcast.';

  @override
  String audioDescriptionRepairText(
    String time,
    String actual,
    String available,
  ) {
    return 'A descrição em $time dura $actual s; o espaço disponível é de $available s. Deseja encurtar o texto?';
  }

  @override
  String get mediaCutterAudioCutMode => 'Modo de corte de áudio';

  @override
  String get mediaCutterAudioCutAuto =>
      'Automático: sem recodificação quando possível';

  @override
  String get mediaCutterAudioCutPrecise => 'Corte preciso com recodificação';

  @override
  String recordingScheduleMissed(String title) {
    return 'A gravação agendada de “$title” não foi concluída: o Sonarpad foi reaberto após o fim do programa.';
  }

  @override
  String get manageAllBookmarks => 'Gerenciar todos os marcadores';

  @override
  String get noSavedBookmarks => 'Nenhum marcador salvo.';

  @override
  String get deleteAllBookmarks => 'Excluir todos os marcadores';

  @override
  String get deleteAllBookmarksConfirmation =>
      'Excluir todos os marcadores? Os documentos e arquivos de mídia não serão excluídos.';

  @override
  String get splitDocument => 'Dividir documento';

  @override
  String get splitMethod => 'Método de divisão';

  @override
  String get splitByParts => 'Dividir em partes';

  @override
  String get splitByCharacters => 'Dividir por número de caracteres';

  @override
  String get splitPartCount => 'Número de partes';

  @override
  String get splitCharacterCount => 'Caracteres por parte';

  @override
  String get splitCustom => 'Personalizado';

  @override
  String splitRange(int max) {
    return 'Insira um número entre 1 e $max.';
  }

  @override
  String splitSaved(int count) {
    return 'Partes salvas em Documentos: $count.';
  }

  @override
  String get splitMediaFile => 'Dividir arquivo de mídia';

  @override
  String get la7ProtectedContentTitle => 'Conteúdo protegido';

  @override
  String get la7RetryInSafari => 'Tentar novamente no Safari';

  @override
  String get la7OpenProtectedEpisodePrompt =>
      'Deseja reproduzir o episódio no navegador integrado do Sonarpad? Se a LA7 exibir um aviso de cookies, o Sonarpad escolherá continuar sem aceitar.';
}
