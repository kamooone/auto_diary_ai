// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Sua trajetória';

  @override
  String get languageQualityNoticeTitle => 'Atenção';

  @override
  String get languageQualityNoticeBody =>
      'O desenvolvedor deste app é japonês, por isso não podemos garantir a qualidade dos textos que a IA escreve em português. Você pode mudar o idioma em Configurações, em \"言語 / Language\".';

  @override
  String get languageQualityNoticeOk => 'OK';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonPreviousMonth => 'Mês anterior';

  @override
  String get commonNextMonth => 'Próximo mês';

  @override
  String get commonPreviousYear => 'Ano anterior';

  @override
  String get commonNextYear => 'Próximo ano';

  @override
  String get commonRecorded => 'Registrado';

  @override
  String commonDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get commonLoadFailed => 'Não foi possível carregar';

  @override
  String get tutorialBack => 'Voltar';

  @override
  String get tutorialNext => 'Próximo';

  @override
  String get tutorialDone => 'Concluir';

  @override
  String get tutorialHelpIconTitle => 'Toque em \"?\" para ver como usar';

  @override
  String get privacyPolicyTitle => 'Política de Privacidade';

  @override
  String get homeTutorialWelcomeTitle => 'Obrigado por instalar o app';

  @override
  String get homeTutorialWelcomeBody =>
      'Este app facilita reunir material para o seu diário, como o registro das suas atividades, fotos e anotações, para você escrever um diário sem esforço.\n\nA seguir, vamos explicar rapidamente cada função.';

  @override
  String get homeTutorialCreateTitle => 'Botão de criar';

  @override
  String get homeTutorialCreateBody =>
      'Na aba Diário, abre a tela de criar diário; na aba Notas, abre a tela de criar nota.';

  @override
  String get homeTutorialDiaryTabTitle => 'Aba Diário';

  @override
  String get homeTutorialDiaryTabBody =>
      'Os diários que você criou aparecem aqui.';

  @override
  String get homeTutorialMemoTabTitle => 'Aba Notas';

  @override
  String get homeTutorialMemoTabBody =>
      'Anote o que passar pela sua cabeça. As notas também viram material na hora de escrever o diário.';

  @override
  String get homeCalendar => 'Calendário';

  @override
  String get homeTutorialCalendarBody => 'Veja seus diários em um calendário.';

  @override
  String get homeActivityHistory => 'Histórico de atividades';

  @override
  String get homeTutorialHistoryBody =>
      'Veja o registro das suas atividades em um mapa e em uma linha do tempo.';

  @override
  String get homeMenu => 'Menu';

  @override
  String get homeTutorialMenuBody =>
      'Abre telas como Configurações e Fale conosco.';

  @override
  String get homeMap => 'Mapa';

  @override
  String get homeTabDiary => 'Diário';

  @override
  String get homeTabMemo => 'Notas';

  @override
  String get homeNoDiaries =>
      'Ainda não há diários\nUse o botão no canto inferior direito para criar um';

  @override
  String get homeNoDiariesThisMonth =>
      'Ainda não há diários neste mês\nUse o botão no canto inferior direito para criar um';

  @override
  String get homeTrailMessage =>
      'Cada dia que você escreve\naos poucos vira a sua trajetória';

  @override
  String homeMonthStart(String month) {
    return 'Início de $month';
  }

  @override
  String get homeCreateDiary => 'Criar diário';

  @override
  String get homeWriteDiary => 'Escrever diário';

  @override
  String get homeAddMemo => 'Adicionar nota';

  @override
  String get calendarTutorialBody =>
      'Os dias com diário mostram o título.\nToque para ver o diário do dia.\nQuando há mais de um no mesmo dia, aparece a quantidade, como \"+1\".';

  @override
  String get commonBack => 'Voltar';

  @override
  String get calendarToday => 'Hoje';

  @override
  String calendarDiariesOfDay(String date, int count) {
    return 'Diário de $date ($count)';
  }

  @override
  String calendarMoreCount(int count) {
    return 'Mais $count';
  }

  @override
  String get commonEdit => 'Editar';

  @override
  String get commonDelete => 'Excluir';

  @override
  String get diaryWrittenByAi => 'Escrito pela IA';

  @override
  String get diaryWrittenByMe => 'Escrito por mim';

  @override
  String get diaryDeleteTitle => 'Excluir este diário?';

  @override
  String get diaryDeleteMessage =>
      'Diários excluídos não podem ser recuperados.';

  @override
  String get commonSaveFailed => 'Não foi possível salvar';

  @override
  String get diaryUpdated => 'Diário atualizado';

  @override
  String get diaryEditTitle => 'Editar diário';

  @override
  String diaryOfDate(String date) {
    return 'Diário de $date';
  }

  @override
  String get diaryTitleLabel => 'Título';

  @override
  String get diaryBodyLabel => 'Texto';

  @override
  String get diarySaveChanges => 'Salvar alterações';

  @override
  String get memoEditTitle => 'Editar nota';

  @override
  String get memoHint =>
      'Algumas palavras sobre o seu dia ou como você se sente';

  @override
  String get memoDateTimeLabel => 'Data e hora';

  @override
  String get commonChange => 'Alterar';

  @override
  String get commonSave => 'Salvar';

  @override
  String get memoAdd => 'Adicionar';

  @override
  String get memoEmpty =>
      'Ainda não há notas\nUse o botão no canto inferior direito para adicionar';

  @override
  String get memoSearchHint => 'Pesquisar notas';

  @override
  String get memoNoMatch => 'Nenhuma nota encontrada';

  @override
  String get memoEmptyThisMonth =>
      'Ainda não há notas neste mês\nUse o botão no canto inferior direito para adicionar';

  @override
  String get memoDeleteTitle => 'Excluir esta nota?';

  @override
  String get memoDeleteMessage => 'Notas excluídas não podem ser recuperadas.';

  @override
  String get commonDeleteAction => 'Excluir';

  @override
  String get memoEditAction => 'Editar';

  @override
  String get inquiryCategoryBug => 'Erro';

  @override
  String get inquiryCategoryRequest => 'Sugestão';

  @override
  String get inquiryCategoryOther => 'Outro';

  @override
  String get inquirySent => 'Enviado. Obrigado!';

  @override
  String get inquiryTooMany =>
      'Você atingiu o limite de envios. Tente novamente mais tarde.';

  @override
  String get inquirySendFailed =>
      'Não foi possível enviar. Verifique sua conexão e tente novamente.';

  @override
  String get inquiryTitle => 'Fale conosco';

  @override
  String get inquiryLoadFailed => 'Não foi possível carregar as mensagens';

  @override
  String get inquiryIntro =>
      'Envie relatos de erros e sugestões.\n\nUsamos o que você envia para melhorar o app.\nSe houver resposta, ela aparecerá nesta tela (se você excluir o app, não poderá mais ver as mensagens).\nO desenvolvedor é japonês, então as respostas podem ser em inglês simples ou em japonês.';

  @override
  String get inquiryFromDeveloper => 'Resposta do desenvolvedor';

  @override
  String get inquiryYou => 'Você';

  @override
  String get inquiryHint => 'Escreva sua mensagem';

  @override
  String get inquirySend => 'Enviar';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsPointsGame => 'Pontos e jogos';

  @override
  String get settingsPointsGameSubtitle =>
      'Os pontos ganhos nos jogos podem ser trocados por tokens';

  @override
  String get settingsXSection => 'Posts do X';

  @override
  String get settingsXPostList => 'Lista de posts do X';

  @override
  String get settingsXPostListSubtitle =>
      'Veja, exclua e edite os posts salvos, ou mude a data e a hora';

  @override
  String get settingsXImport => 'Importar arquivo do X';

  @override
  String get settingsXImportSubtitle =>
      'Importe posts antigos do arquivo baixado do X';

  @override
  String get settingsXImported => 'Posts do X importados';

  @override
  String get settingsXImportedSubtitle =>
      'Veja, exclua e edite os posts antigos importados, ou mude a data e a hora';

  @override
  String get settingsXRecall => 'Notificações de posts (tweets) antigos';

  @override
  String get settingsXRecallSubtitle =>
      'Receba todo dia um aviso dos seus posts (tweets) antigos importados';

  @override
  String get settingsLocationPermission => 'Permitir acesso à localização';

  @override
  String get settingsLocationPermissionSubtitle =>
      'Necessário para registrar o histórico de atividades';

  @override
  String get settingsRecord => 'Registrar histórico de atividades';

  @override
  String get settingsRecordSubtitle =>
      'Registra sua localização e atividades só enquanto estiver ativado';

  @override
  String get settingsActivity =>
      'Registrar meio de transporte (atividade física)';

  @override
  String get settingsActivitySubtitle =>
      'Registra se você anda a pé, de bicicleta, de veículo etc.';

  @override
  String get settingsWidget =>
      'Mostrar um botão do histórico de atividades na tela inicial';

  @override
  String get settingsWidgetShown => 'Exibido na tela inicial';

  @override
  String get settingsWidgetSubtitle =>
      'Ative ou desative o registro direto da tela inicial';

  @override
  String get settingsHide => 'Ocultar';

  @override
  String get settingsShow => 'Mostrar';

  @override
  String get settingsSupport => 'Suporte';

  @override
  String get settingsNewReply => 'Você tem uma nova resposta';

  @override
  String get settingsInquirySubtitle => 'Envie relatos de erros e sugestões';

  @override
  String get settingsPrivacySubtitle =>
      'Quais informações coletamos e como as usamos';

  @override
  String get settingsTutorialAgain => 'Ver o guia de novo';

  @override
  String get settingsTutorialAgainSubtitle =>
      'Mostra de novo a explicação de cada tela';

  @override
  String settingsVersion(String version) {
    return 'Versão $version';
  }

  @override
  String get settingsTutorialConfirmTitle => 'Ver o guia\nde novo?';

  @override
  String get settingsTutorialConfirmMessage =>
      'O guia começa quando você voltar à tela inicial.\nOs guias das outras telas também aparecem de novo quando você abri-las.';

  @override
  String get settingsTutorialConfirmButton => 'Ver';

  @override
  String get settingsRecordFailed =>
      'Não foi possível iniciar o registro. Permita o acesso à localização.';

  @override
  String get settingsAllowInDeviceSettings =>
      'Permita nas configurações do aparelho';

  @override
  String get settingsChangeInDeviceSettings =>
      'Altere nas configurações do aparelho';

  @override
  String get settingsLocationAllowHelp =>
      'Não é possível iniciar o registro porque o acesso à localização não foi permitido. Nas configurações do aparelho, abra Permissões → Localização e escolha \"Permitir apenas durante o uso do app\".\n\nCom essa opção, o registro continua mesmo depois que você fecha o app.';

  @override
  String get settingsLocationRevokeHelp =>
      'Desative o acesso à localização nas configurações do aparelho: em Permissões → Localização, escolha \"Não permitir\". Desativado, o histórico de atividades não poderá ser registrado.';

  @override
  String get commonClose => 'Fechar';

  @override
  String get settingsOpenSettings => 'Abrir configurações';

  @override
  String get settingsActivityAllowHelp =>
      'Ative o acesso à atividade física nas configurações do aparelho: em Permissões → Atividade física, escolha \"Permitir\".';

  @override
  String get settingsActivityRevokeHelp =>
      'Desative o acesso à atividade física nas configurações do aparelho: em Permissões → Atividade física, escolha \"Não permitir\". O histórico de atividades continua funcionando; o meio de transporte será estimado pela velocidade.';

  @override
  String get settingsWidgetAddTitle => 'Adicione pela tela inicial';

  @override
  String get settingsWidgetAddHelp =>
      'Toque e segure em um espaço vazio da tela inicial e adicione o botão \"Histórico de atividades\" deste app na lista de widgets.';

  @override
  String get settingsWidgetRemoveTitle => 'Remova pela tela inicial';

  @override
  String get settingsWidgetRemoveHelp =>
      'Toque e segure o botão do histórico de atividades na tela inicial e escolha \"Remover\".';

  @override
  String get planAiUsage => 'Uso da IA';

  @override
  String get usageQuotaUsedUp =>
      'Você usou toda a cota deste mês. Ela volta no início do próximo mês.';

  @override
  String get usageQuotaPointsHint =>
      'Ganhe pontos nos jogos e troque-os por tokens na página de pontos para continuar usando.';

  @override
  String get usageSeePoints => 'Ver pontos e tokens';

  @override
  String get usageNotLoaded => 'Não foi possível obter o uso deste mês';

  @override
  String get usageThisMonth => 'Uso da IA neste mês';

  @override
  String usageTokens(String used, String limit) {
    return '$used / $limit tokens';
  }

  @override
  String usageResetsOn(String date) {
    return 'Reinicia em $date';
  }

  @override
  String usageExchangedTokens(String count) {
    return 'Tokens trocados por pontos: restam $count';
  }

  @override
  String get usageExchangedTokensNote =>
      '(Usados depois que a cota mensal gratuita acabar)';

  @override
  String get aiGeminiFeature =>
      'Um modelo rápido que gasta poucos tokens. Se estiver indisponível por um tempo, por exemplo quando muita gente está usando, o app espera um pouco e tenta de novo automaticamente.';

  @override
  String get aiGeminiWriting =>
      'Tende a ser fiel aos acontecimentos do diário e raramente acrescenta o que não está nele. Em períodos longos, a parte final pode ficar parecida com o texto original do diário.';

  @override
  String get aiGeminiData =>
      'O conteúdo do diário que você envia não é usado para treinar os modelos do Google (pode ser guardado por um período para verificar abusos).';

  @override
  String get aiGptFeature =>
      'Um modelo pequeno da OpenAI. Raramente confunde datas ou acontecimentos e deve gastar mais tokens que o Gemini.';

  @override
  String get aiGptWriting =>
      'Tende a escrever um texto fluido e bem encadeado. Pode acrescentar algum comentário que não está no diário, então confira antes de salvar.';

  @override
  String get aiGptData =>
      'O conteúdo do diário que você envia não é usado para treinar os modelos da OpenAI (pode ser guardado por até 30 dias para verificar abusos).';

  @override
  String aiModelWritesWith(String model) {
    return 'Escreve com $model';
  }

  @override
  String get aiDifferenceTitle => 'Diferenças entre Gemini e GPT';

  @override
  String get aiSeePrivacyPolicy =>
      'Veja a Política de Privacidade para mais detalhes';

  @override
  String get aiFeature => 'Características';

  @override
  String get aiWritingStyle => 'Texto gerado';

  @override
  String get aiDataHandling => 'Como o diário enviado é tratado';

  @override
  String get aiChooseAi => 'IA a usar';

  @override
  String get aiSeeDifference => 'Ver diferenças';

  @override
  String get aiBlockedGeneric =>
      'O que você selecionou pode conter algo que não pode ser enviado à IA (como pedidos de como cometer atos ilegais ou violentos). Revise o que foi selecionado.';

  @override
  String aiBlockedIn(String sources) {
    return '$sources pode conter algo que não pode ser enviado à IA (como pedidos de como cometer atos ilegais ou violentos). Revise o conteúdo.';
  }

  @override
  String get aiBlockedJoin => ' e ';

  @override
  String get aiBlockedNote => '\"Algo mais a acrescentar\"';

  @override
  String get aiBlockedCustom => '\"Instruções de escrita\"';

  @override
  String get aiBlockedMemos => '\"Notas\"';

  @override
  String get aiBlockedPosts => 'os \"posts do X\" selecionados';

  @override
  String get aiBlockedTimeline => 'o \"histórico de atividades\" selecionado';

  @override
  String get aiBlockedDiaries => 'o conteúdo dos \"diários\" selecionados';

  @override
  String get aiBlockedMessage => 'a \"mensagem\" enviada';

  @override
  String get pointsTitle => 'Pontos e jogos';

  @override
  String get pointsTutorialBody =>
      'Os pontos que você ganha jogando podem ser trocados por \"tokens\", que a IA usa para escrever seu diário.\n\nNesta tela, você pode vincular o app à sua conta.';

  @override
  String get pointsTutorialHelp =>
      'Você pode ver os detalhes sobre pontos e tokens a qualquer momento em \"?\" no canto superior direito.';

  @override
  String get pointsHowTo => 'Como funcionam pontos e tokens';

  @override
  String get pointsPlayGames => 'Jogue para ganhar pontos';

  @override
  String get pointsNeedAccount =>
      'Você precisa de uma conta para ganhar pontos.';

  @override
  String get pointsExchangeInfo =>
      'Os pontos podem ser trocados por \"tokens\", que a IA usa para escrever seu diário.';

  @override
  String get pointsEarnByPlaying => 'Você ganha pontos jogando.';

  @override
  String get pointsOpenFailed => 'Não foi possível abrir a página';

  @override
  String get pointsLinked => 'Vinculado à sua conta';

  @override
  String get pointsBalanceNotLoaded =>
      'Não foi possível obter o saldo de tokens';

  @override
  String pointsBalance(String count) {
    return 'Saldo de tokens: $count';
  }

  @override
  String get pointsExchange => 'Trocar pontos';

  @override
  String get pointsUnlinkDevice => 'Desvincular este aparelho';

  @override
  String get pointsUnlinkTitle => 'Desvincular?';

  @override
  String get pointsUnlinkMessage =>
      'Este aparelho não poderá mais usar os tokens da sua conta. O saldo de tokens continua na sua conta. Este aparelho também sairá da lista de aparelhos da página de pontos.';

  @override
  String get pointsCancelAction => 'Cancelar';

  @override
  String get pointsUnlinkConfirm => 'Desvincular';

  @override
  String get pointsLinkAccount => 'Vincular à sua conta';

  @override
  String get pointsCodeExpired => 'O código expirou. Gere um novo.';

  @override
  String get pointsCodeFailed =>
      'Não foi possível gerar o código. Verifique sua conexão e tente novamente.';

  @override
  String get pointsStep1 => 'Gere um código de 6 dígitos com o botão abaixo';

  @override
  String get pointsStep2 =>
      'Entre na página de pontos (crie uma conta se não tiver) e digite o código';

  @override
  String get pointsStep3 =>
      'Na tela de confirmação, verifique se é este aparelho e vincule';

  @override
  String get pointsGetCode => 'Gerar código';

  @override
  String get pointsOpenPage => 'Abrir a página de pontos';

  @override
  String get pointsEnterCode =>
      'Entre na página de pontos e digite este código.';

  @override
  String get pointsCopyCode => 'Copiar código';

  @override
  String get pointsCodeValid => 'O código vale por 10 minutos. ';

  @override
  String get pointsCodeNote =>
      'Esta tela muda sozinha quando a vinculação terminar. Nunca digite um código que não foi você que gerou.';

  @override
  String get pointsOpenAndLink => 'Abrir a página de pontos e vincular';

  @override
  String pointsCodeSemantics(String digits) {
    return 'Código $digits';
  }

  @override
  String get guideStep1Title => 'Crie uma conta na página de pontos';

  @override
  String get guideStep1Body =>
      'Toque em \"Abrir a página de pontos\" para abri-la.\nCrie uma conta lá.';

  @override
  String get guideStep2Title => 'Ganhe pontos nos jogos';

  @override
  String get guideStep2Body =>
      'Jogue os jogos feitos pelo desenvolvedor deste app, vinculados à mesma conta, para ganhar pontos.\nA lista de jogos está na página de pontos.';

  @override
  String get guideStep3Title => 'Troque pontos por tokens';

  @override
  String get guideStep3Body =>
      'Você pode trocar seus pontos por tokens na página de pontos.';

  @override
  String get guideStep4Title => 'Gere um código no app';

  @override
  String get guideStep4Body =>
      'Na tela \"Pontos e jogos\" deste app, toque em \"Gerar código\" para ver um código de 6 dígitos.\nO código vale por 10 minutos.';

  @override
  String get guideStep5Title => 'Digite o código na página de pontos';

  @override
  String get guideStep5Body =>
      'Entre na página de pontos e digite o código para vincular este app à sua conta.';

  @override
  String get guideStep6Title => 'Seus tokens ficam disponíveis';

  @override
  String get guideStep6Body =>
      'Depois de vincular, o saldo de tokens aparece nesta tela.';

  @override
  String get guideIntro =>
      'Você ganha pontos jogando.\nOs pontos podem ser trocados por \"tokens\", que a IA usa para escrever seu diário.\nVocê precisa de uma conta para ganhar pontos.';

  @override
  String get shareSaved => 'Salvo';

  @override
  String get sharePickDateTime => 'Escolha a data e a hora';

  @override
  String get shareConfirmTitle => 'Confira o post';

  @override
  String get shareText => 'Texto';

  @override
  String get shareTextUnavailable => '(Não foi possível obter)';

  @override
  String get sharePickDateTimeButton => 'Escolher data e hora';

  @override
  String get shareEditTitle => 'Editar post';

  @override
  String get sharePostContent => 'Texto do post';

  @override
  String get shareDate => 'Data';

  @override
  String get shareTime => 'Hora';

  @override
  String get commonSaveAction => 'Salvar';

  @override
  String get shareNoFuture => 'Não é possível escolher uma data futura';

  @override
  String get commonCouldNotSave => 'Não foi possível salvar';

  @override
  String get commonCouldNotDelete => 'Não foi possível excluir';

  @override
  String get shareListTutorialBody =>
      'Os posts que você compartilhou do X e salvou aparecem aqui.\n\nVocê também pode editá-los, mudar a data e a hora ou excluí-los.';

  @override
  String get shareListTutorialHelp =>
      'Você pode ver como compartilhar do X a qualquer momento em \"?\" no canto superior direito.';

  @override
  String get shareHowTo => 'Como compartilhar do X';

  @override
  String get shareLoadFailed => 'Não foi possível carregar os posts';

  @override
  String get shareEmpty => 'Nenhum post do X salvo';

  @override
  String get shareNoText => '(Sem texto)';

  @override
  String get shareDeleted => 'Post excluído';

  @override
  String get shareDeleteTitle => 'Excluir este post?';

  @override
  String get shareGuide1Title => 'Abra no app do X o post que quer salvar';

  @override
  String get shareGuide1Body =>
      'Mostre no app do X o post que você quer usar no diário.';

  @override
  String get shareGuide2Title => 'Toque no botão \"Compartilhar\" do post';

  @override
  String get shareGuide2Body =>
      'Dos botões abaixo do post, toque no último à direita, que tem este formato.';

  @override
  String get shareGuide3Title =>
      'Escolha este app na lista de compartilhamento';

  @override
  String shareGuide3Body(String appName) {
    return 'Escolha \"$appName\" na lista.\nSe não encontrar, abra a lista de apps com \"Mais\" ou opção parecida.';
  }

  @override
  String get shareGuide4Title => 'Confira o post';

  @override
  String get shareGuide4Body =>
      'Este app abre e mostra \"Confira o post\".\nVerifique se o texto do post está certo.';

  @override
  String get shareGuide5Title => 'Escolha a data e a hora';

  @override
  String get shareGuide5Body =>
      'Toque em \"Escolher data e hora\" e escolha de quando é este post.\nAo escrever o diário, ele será usado como post dessa data e hora.';

  @override
  String get shareGuide6Title => 'Toque em OK para salvar';

  @override
  String get shareGuide6Body =>
      'Os posts salvos aparecem nesta tela \"Lista de posts do X\".\nAqui você pode excluí-los, editá-los ou mudar a data e a hora.';

  @override
  String get shareGuideIntro =>
      'Salve posts do X neste app e use-os como material para o diário.';

  @override
  String tlDurationHm(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String tlDurationM(int minutes) {
    return '$minutes min';
  }

  @override
  String get tlUnknownPlace => 'Não foi possível obter o nome do lugar';

  @override
  String tlEstimated(String name) {
    return '$name (estimado)';
  }

  @override
  String tlSearchFailed(String name) {
    return '$name (falha na conexão)';
  }

  @override
  String tlNotFound(String name) {
    return '$name (não encontrado; você também pode cadastrar manualmente)';
  }

  @override
  String get tlMove => 'Deslocamento';

  @override
  String tlMoveBy(String mode) {
    return 'Deslocamento: $mode';
  }

  @override
  String tlMoveByEstimated(String mode) {
    return 'Deslocamento: $mode (estimado)';
  }

  @override
  String tlAbout(String distance) {
    return 'cerca de $distance';
  }

  @override
  String get tlRecordingOff => 'Registro de atividades desativado';

  @override
  String get transportWalk => 'a pé';

  @override
  String get transportBicycle => 'bicicleta';

  @override
  String get transportVehicle => 'veículo';

  @override
  String get transportCar => 'carro';

  @override
  String get transportBus => 'ônibus';

  @override
  String get transportTrain => 'trem';

  @override
  String get transportOther => 'outro';

  @override
  String get permLater => 'Depois';

  @override
  String get activityPermTitle => 'Sobre o acesso à atividade física';

  @override
  String get activityPermBody =>
      'Para registrar automaticamente como você se desloca (a pé, de bicicleta, de veículo etc.), o app usa as informações de \"atividade física\" do aparelho.\n\nEscolha \"Permitir\" na confirmação que aparecerá a seguir.\n\nVocê pode usar o histórico de atividades sem permitir. Nesse caso, o meio de transporte será estimado pela velocidade.';

  @override
  String get locationPermTitle => 'Sobre o uso da localização';

  @override
  String get locationPermBody =>
      'Enquanto \"Registrar histórico de atividades\" estiver ativado, o app obtém sua localização em segundo plano, mesmo com o app fechado.\n\nA localização é usada para criar o registro dos lugares onde você esteve e dos seus deslocamentos (histórico de atividades), e fica salva no aparelho. O histórico pode ser usado como material quando você pede para a IA escrever o diário.\n\nO histórico só é enviado ao serviço de IA quando você o escolhe como material e pede para a IA escrever o diário. Se não escolher, nada é enviado.\n\nDurante o registro, uma notificação mostra \"Registrando sua localização\". Você pode desativar a qualquer momento nas Configurações.\n\nPermita o acesso à localização na confirmação que aparecerá a seguir.\n• Escolhendo \"Durante o uso do app\", o registro continua mesmo depois de fechar o app.\n• Se não quiser que a localização seja obtida com o app fechado, escolha \"Apenas esta vez\" (o registro para ao fechar o app).';

  @override
  String get permAgreeContinue => 'Concordar e continuar';

  @override
  String get recordStartTitle => 'Registrar seu histórico de atividades?';

  @override
  String get recordStartBody =>
      'Quando ativado, o registro dos lugares onde você esteve e dos seus deslocamentos (histórico de atividades) é salvo no aparelho. O registro continua mesmo com o app fechado (se você escolheu \"Durante o uso do app\" ao permitir).\n\nDurante o registro, uma notificação mostra \"Registrando sua localização\". Você pode desativar a qualquer momento em \"Registrar histórico de atividades\" nas Configurações.\n\nSe escolher \"Depois\", nada será registrado. Você pode ativar a qualquer momento nas Configurações.';

  @override
  String get recordTurnOn => 'Ativar registro';

  @override
  String get notifRecording => 'Registrando sua localização';

  @override
  String placeFloor(String floors) {
    return '$floorsº andar';
  }

  @override
  String placeBasement(String floors) {
    return 'Subsolo $floors';
  }

  @override
  String get placeCatStation => 'Estação';

  @override
  String get placeCatCafe => 'Café';

  @override
  String get placeCatRestaurant => 'Restaurante';

  @override
  String get placeCatFastFood => 'Fast-food';

  @override
  String get placeCatBar => 'Bar';

  @override
  String get placeCatPub => 'Bar';

  @override
  String get placeCatConvenience => 'Loja de conveniência';

  @override
  String get placeCatSupermarket => 'Supermercado';

  @override
  String get placeCatDepartmentStore => 'Loja de departamentos';

  @override
  String get placeCatMall => 'Shopping';

  @override
  String get placeCatBakery => 'Padaria';

  @override
  String get placeCatBooks => 'Livraria';

  @override
  String get placeCatClothes => 'Loja de roupas';

  @override
  String get placeCatHairdresser => 'Salão de beleza';

  @override
  String get placeCatChemist => 'Drogaria';

  @override
  String get placeCatPharmacy => 'Farmácia';

  @override
  String get placeCatHospital => 'Hospital';

  @override
  String get placeCatClinic => 'Clínica';

  @override
  String get placeCatDentist => 'Dentista';

  @override
  String get placeCatSchool => 'Escola';

  @override
  String get placeCatUniversity => 'Universidade';

  @override
  String get placeCatLibrary => 'Biblioteca';

  @override
  String get placeCatBank => 'Banco';

  @override
  String get placeCatPostOffice => 'Correios';

  @override
  String get placeCatCinema => 'Cinema';

  @override
  String get placeCatWorship => 'Local de culto';

  @override
  String get placeCatFuel => 'Posto de gasolina';

  @override
  String get placeCatHotel => 'Hotel';

  @override
  String get placeCatMuseum => 'Museu';

  @override
  String get placeCatAttraction => 'Ponto turístico';

  @override
  String get placeCatPark => 'Parque';

  @override
  String get placeCatGym => 'Academia';

  @override
  String get placeCatSports => 'Centro esportivo';

  @override
  String get placeCatShop => 'Loja';

  @override
  String get placeCatOffice => 'Escritório';

  @override
  String get mapWidgetAskTitle => 'Mostrar um botão na tela inicial?';

  @override
  String get mapWidgetAskBody =>
      'Você pode mostrar na tela inicial um botão para ativar ou desativar o registro.\nAssim, dá para alternar na hora.\n\nVocê também pode adicioná-lo depois nas Configurações.';

  @override
  String get mapDontShow => 'Não mostrar';

  @override
  String get mapTutorialBody =>
      'O mapa mostra sua localização atual e o trajeto do dia selecionado.\n* É preciso permitir o acesso à localização para registrar o histórico de atividades.';

  @override
  String get mapTimeline => 'Linha do tempo';

  @override
  String get mapTimelineTutorialBody =>
      'Aqui aparecem as paradas e os deslocamentos do dia.\nO histórico nem sempre é preciso, então você pode corrigir nomes de lugares e meios de transporte com o botão de lápis.\nEsta linha do tempo pode ser usada quando você pede para a IA escrever o diário.';

  @override
  String mapStayNumber(int number) {
    return 'Parada $number';
  }

  @override
  String get mapNoHistory => 'Nenhum histórico de atividades neste dia';

  @override
  String get mapDeleteStayTitle => 'Excluir esta parada?';

  @override
  String get mapDeleteMoveTitle => 'Excluir este deslocamento?';

  @override
  String get mapDeleteMessage =>
      'Os dados de localização desse período também serão apagados do aparelho. Não é possível desfazer.';

  @override
  String get mapEditTransport => 'Editar meio de transporte';

  @override
  String get mapEditPlace => 'Editar lugar';

  @override
  String get mapPlacesLoading => 'Buscando os lugares visitados. Aguarde.';

  @override
  String get mapChoosePlace => 'Escolha o lugar visitado';

  @override
  String get mapNotInList => 'Não está na lista';

  @override
  String mapKeepName(String name) {
    return 'Manter \"$name\"';
  }

  @override
  String get mapEnterManually => 'Digitar';

  @override
  String get mapResetAuto => 'Voltar ao automático';

  @override
  String get mapOsmCredit => 'Dados de lugares: © OpenStreetMap contributors';

  @override
  String get mapConnectionFailed => 'Falha na conexão';

  @override
  String get mapPlacesFailedBody =>
      'Não foi possível obter os lugares visitados.\nTente novamente quando estiver conectado.';

  @override
  String get mapRetry => 'Tentar de novo';

  @override
  String get mapRegisterTitle => 'Cadastrar este lugar?';

  @override
  String mapRegisterRenameBody(String name) {
    return 'Se cadastrar, o nome salvo passa a ser \"$name\".\nSe não, só esta parada fica como \"$name\".';
  }

  @override
  String mapRegisterNewBody(String name) {
    return 'Daqui em diante, \"$name\" aparecerá sempre que você visitar este lugar.\nSe não, só esta parada fica como \"$name\" e, nas próximas vezes, o lugar será buscado de novo.';
  }

  @override
  String get commonNo => 'Não';

  @override
  String get commonYes => 'Sim';

  @override
  String get mapChooseTransport => 'Escolha o meio de transporte';

  @override
  String get mapWriteOwnText => 'Escrever uma descrição';

  @override
  String get mapTransportExample => 'Ex.: Fui no carro do João';

  @override
  String get mapResetEstimate => 'Voltar à estimativa automática';

  @override
  String get mapEditMoveText => 'Editar descrição do deslocamento';

  @override
  String get mapEditPlaceName => 'Editar nome do lugar';

  @override
  String get mapPlaceExample => 'Ex.: Casa, Café Central';

  @override
  String get mapPreviousDay => 'Dia anterior';

  @override
  String get mapNextDay => 'Próximo dia';

  @override
  String get mapPlacesFetching => 'Buscando os lugares visitados…';

  @override
  String get mapSomePlacesFailed =>
      'Não foi possível obter alguns lugares visitados';

  @override
  String get xRecallNotifTitle => 'Seus posts (tweets) antigos';

  @override
  String get xRecallNotifBody =>
      'Veja o que você postou (tuitou) no passado. Toque para conferir.';

  @override
  String get xRecallChannel => 'Posts (tweets) antigos';

  @override
  String get xFilterYear => 'Ano';

  @override
  String get xFilterMonth => 'Mês';

  @override
  String get xFilterDay => 'Dia';

  @override
  String get xFilterAll => 'Todos';

  @override
  String xDayNumber(int day) {
    return '$day';
  }

  @override
  String get xSearchHint => 'Pesquisar posts';

  @override
  String get xGuide1Title => 'Solicite seu arquivo no X';

  @override
  String get xGuide1Body =>
      'No X, abra \"Configurações e privacidade\" → \"Sua conta\" → \"Baixar um arquivo com seus dados\".\nConfirme sua identidade e solicite o arquivo.';

  @override
  String get xGuide2Title => 'Aguarde até ficar pronto';

  @override
  String get xGuide2Body =>
      'Preparar o arquivo pode levar um dia ou mais.\nQuando estiver pronto, o X avisa por notificação ou e-mail.';

  @override
  String get xGuide3Title => 'Baixe o arquivo';

  @override
  String get xGuide3Body =>
      'Baixe o arquivo (ZIP) na mesma tela.\nSe você tiver muitos posts, o arquivo pode ser grande. Fique atento ao uso de dados e ao espaço livre.';

  @override
  String get xGuide4Title => 'Extraia só o tweets.js do ZIP';

  @override
  String get xGuide4Body =>
      'Abra o ZIP baixado com o app de arquivos do aparelho e extraia só o \"tweets.js\" da pasta \"data\".\nOs outros arquivos não são usados. Extrair tudo pode demorar bastante, então recomendamos extrair só o \"tweets.js\".';

  @override
  String get xGuide5Title => 'Escolha o tweets.js neste app';

  @override
  String get xGuide5Body =>
      'Na tela \"Importar arquivo do X\", toque em \"Escolher tweets.js\" e selecione o \"tweets.js\" extraído.';

  @override
  String get xGuide6Title => 'Escolha os anos a importar';

  @override
  String get xGuide6Body =>
      'A quantidade de posts encontrados aparece por ano.\nEscolha os anos e toque em \"Importar\".\nImportar o mesmo post de novo não cria duplicatas.';

  @override
  String get xGuideTitle => 'Como importar seu arquivo';

  @override
  String get xGuideIntro =>
      'No X, você pode baixar um arquivo com seus posts antigos.\nImporte-o neste app para usar esses posts como material do diário.';

  @override
  String get xGuideNote => 'Os nomes das telas e os passos do X podem mudar.';

  @override
  String get xImportTutorialBody =>
      'Importe para este app o arquivo com seus posts (tweets) antigos baixado do X.\n\nOs posts importados podem ser usados no diário e nas notificações diárias.';

  @override
  String get xImportTutorialHelp =>
      'Você pode ver como importar o arquivo a qualquer momento em \"?\" no canto superior direito.';

  @override
  String get xNoPostsFound => 'Nenhum post encontrado. Escolha o tweets.js.';

  @override
  String get xBadFormat =>
      'Este não é um arquivo tweets.js. Verifique o arquivo.';

  @override
  String xReadFailed(String error) {
    return 'Não foi possível ler o arquivo: $error';
  }

  @override
  String xImported(int added, int skipped, String date) {
    return '$added posts importados (ignorados por já existirem: $skipped)\nVocê pode escolher períodos do diário a partir de $date';
  }

  @override
  String xImportFailed(String error) {
    return 'Não foi possível importar: $error';
  }

  @override
  String get xChooseIn => 'No arquivo baixado do X, escolha ';

  @override
  String get xChooseAfter => '.';

  @override
  String get xChooseFile => 'Escolher tweets.js';

  @override
  String get xSeeHowTo => 'Ver como importar';

  @override
  String get xLoadingLarge => 'Carregando… (arquivos grandes demoram)';

  @override
  String xFoundPosts(int count) {
    return 'Foram encontrados $count posts. Escolha os anos a importar.';
  }

  @override
  String xCount(int count) {
    return '$count';
  }

  @override
  String xImportCount(int count) {
    return 'Importar $count posts';
  }

  @override
  String xProgress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get xDeletePostTitle => 'Excluir este post?';

  @override
  String get xDeletePostBody =>
      'Só a cópia importada no app é excluída. O post no X continua.';

  @override
  String get xPost => 'Post';

  @override
  String get xNoText => '(Sem texto)';

  @override
  String get xPhotoCandidates =>
      'As fotos são sugestões encontradas pela data e hora do post. Se estiverem erradas, escolha de novo.';

  @override
  String get xPhotosChosen => 'Estas são as fotos que você escolheu.';

  @override
  String get xResetPhotos => 'Voltar às sugestões automáticas';

  @override
  String get xReply => 'Resposta';

  @override
  String xReplyTo(String name) {
    return 'Resposta a @$name';
  }

  @override
  String get xRetweet => 'Repost';

  @override
  String get xQuote => 'Citação';

  @override
  String xImages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count imagens',
      one: '1 imagem',
    );
    return '$_temp0';
  }

  @override
  String get xHasVideo => 'Com vídeo';

  @override
  String get xDeleteAllTitle => 'Excluir todos os posts importados?';

  @override
  String get xDeleteAllBody =>
      'Só as cópias importadas no app são excluídas. Os posts no X e o arquivo continuam.';

  @override
  String get xDeleteAllConfirm => 'Excluir';

  @override
  String get xDeleteAll => 'Excluir tudo';

  @override
  String get xCountUnit => '';

  @override
  String get xNoImported => 'Nenhum post importado';

  @override
  String get xNoMatch => 'Nenhum post encontrado';

  @override
  String get xRecallEmpty =>
      'Não há posts (tweets) para mostrar\nImporte-os em \"Importar arquivo do X\" nas Configurações';

  @override
  String get xRecallNoSameDay =>
      'Nenhum post (tweet) desta mesma data foi encontrado';

  @override
  String get xYearsAgoUnit => 'a';

  @override
  String xYearsAgoToday(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'Hoje, há $years anos',
      one: 'Hoje, há 1 ano',
    );
    return '$_temp0';
  }

  @override
  String get xRecallMore => 'Mais alguns posts';

  @override
  String get xRecallRandom =>
      'Escolhidos aleatoriamente entre seus posts antigos';

  @override
  String get xRecallSettingsIntro =>
      'Receba todo dia um aviso sobre os posts (tweets) importados do arquivo do X.\nToque nele para ver seus posts deste dia há 1 ano, 2 anos… e alguns posts aleatórios.';

  @override
  String get xRecallNotImported =>
      'As notificações não estão disponíveis porque você ainda não importou o arquivo do X.\nDepois de importar, você pode ativar o aviso diário.';

  @override
  String get xNotifyDaily => 'Avisar todo dia';

  @override
  String get xNeedImport => 'Disponível depois de importar o arquivo do X';

  @override
  String get xNotifyTime => 'Horário do aviso';

  @override
  String get xNotifNotReady =>
      'As notificações não estão prontas. Abra o app de novo e tente outra vez.';

  @override
  String get xNotifDenied =>
      'As notificações não estão permitidas. Permita-as nas configurações do aparelho.';

  @override
  String get xNotifFailed =>
      'Não foi possível configurar o aviso. Tente novamente.';
}
