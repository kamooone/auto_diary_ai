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
}
