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
}
