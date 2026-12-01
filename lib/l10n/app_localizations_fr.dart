// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Ton parcours';

  @override
  String get languageQualityNoticeTitle => 'Remarque';

  @override
  String get languageQualityNoticeBody =>
      'Le développeur de cette application est japonais : nous ne pouvons donc pas garantir la qualité des textes que l\'IA écrit en français. Vous pouvez changer de langue dans les Réglages, sous « 言語 / Language ».';

  @override
  String get languageQualityNoticeOk => 'OK';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonPreviousMonth => 'Mois précédent';

  @override
  String get commonNextMonth => 'Mois suivant';

  @override
  String get commonPreviousYear => 'Année précédente';

  @override
  String get commonNextYear => 'Année suivante';

  @override
  String get commonRecorded => 'Enregistré';

  @override
  String commonDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String get commonLoadFailed => 'Impossible de charger';

  @override
  String get tutorialBack => 'Retour';

  @override
  String get tutorialNext => 'Suivant';

  @override
  String get tutorialDone => 'Terminé';

  @override
  String get tutorialHelpIconTitle =>
      'Touchez « ? » pour voir comment l\'utiliser';

  @override
  String get privacyPolicyTitle => 'Politique de confidentialité';

  @override
  String get homeTutorialWelcomeTitle =>
      'Merci d\'avoir installé l\'application';

  @override
  String get homeTutorialWelcomeBody =>
      'Cette application vous permet de rassembler facilement de quoi écrire votre journal (historique de vos activités, photos, notes…), pour l\'écrire sans effort.\n\nNous allons maintenant présenter brièvement chaque fonction.';

  @override
  String get homeTutorialCreateTitle => 'Bouton de création';

  @override
  String get homeTutorialCreateBody =>
      'Dans l\'onglet Journal, il ouvre l\'écran de création du journal ; dans l\'onglet Notes, celui de création d\'une note.';

  @override
  String get homeTutorialDiaryTabTitle => 'Onglet Journal';

  @override
  String get homeTutorialDiaryTabBody =>
      'Vos entrées de journal s\'affichent ici.';

  @override
  String get homeTutorialMemoTabTitle => 'Onglet Notes';

  @override
  String get homeTutorialMemoTabBody =>
      'Notez librement ce qui vous passe par la tête. Ces notes servent aussi de matière pour votre journal.';

  @override
  String get homeCalendar => 'Calendrier';

  @override
  String get homeTutorialCalendarBody =>
      'Consultez vos entrées dans un calendrier.';

  @override
  String get homeActivityHistory => 'Historique des activités';

  @override
  String get homeTutorialHistoryBody =>
      'Consultez vos activités sur une carte et une chronologie.';

  @override
  String get homeMenu => 'Menu';

  @override
  String get homeTutorialMenuBody =>
      'Ouvre des écrans comme Réglages et Nous contacter.';

  @override
  String get homeMap => 'Carte';

  @override
  String get homeTabDiary => 'Journal';

  @override
  String get homeTabMemo => 'Notes';

  @override
  String get homeNoDiaries =>
      'Aucune entrée pour l\'instant\nUtilisez le bouton en bas à droite pour en écrire une';

  @override
  String get homeNoDiariesThisMonth =>
      'Aucune entrée ce mois-ci\nUtilisez le bouton en bas à droite pour en écrire une';

  @override
  String get homeTrailMessage =>
      'Chaque jour que vous écrivez\ndevient peu à peu votre parcours';

  @override
  String homeMonthStart(String month) {
    return 'Début de $month';
  }

  @override
  String get homeCreateDiary => 'Créer une entrée';

  @override
  String get homeWriteDiary => 'Écrire';

  @override
  String get homeAddMemo => 'Ajouter une note';

  @override
  String get calendarTutorialBody =>
      'Les jours avec une entrée affichent son titre.\nTouchez un jour pour voir ses entrées.\nS\'il y en a plusieurs, leur nombre s\'affiche, par exemple « +1 ».';

  @override
  String get commonBack => 'Retour';

  @override
  String get calendarToday => 'Aujourd\'hui';

  @override
  String calendarDiariesOfDay(String date, int count) {
    return 'Journal du $date ($count)';
  }

  @override
  String calendarMoreCount(int count) {
    return '$count de plus';
  }

  @override
  String get commonEdit => 'Modifier';

  @override
  String get commonDelete => 'Supprimer';

  @override
  String get diaryWrittenByAi => 'Écrit par l\'IA';

  @override
  String get diaryWrittenByMe => 'Écrit par moi';

  @override
  String get diaryDeleteTitle => 'Supprimer cette entrée ?';

  @override
  String get diaryDeleteMessage =>
      'Les entrées supprimées ne peuvent pas être récupérées.';

  @override
  String get commonSaveFailed => 'Échec de l\'enregistrement';

  @override
  String get diaryUpdated => 'Entrée mise à jour';

  @override
  String get diaryEditTitle => 'Modifier l\'entrée';

  @override
  String diaryOfDate(String date) {
    return 'Journal du $date';
  }

  @override
  String get diaryTitleLabel => 'Titre';

  @override
  String get diaryBodyLabel => 'Texte';

  @override
  String get diarySaveChanges => 'Enregistrer les modifications';

  @override
  String get memoEditTitle => 'Modifier la note';

  @override
  String get memoHint =>
      'Quelques mots sur votre journée ou ce que vous ressentez';

  @override
  String get memoDateTimeLabel => 'Date et heure';

  @override
  String get commonChange => 'Modifier';

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get memoAdd => 'Ajouter';

  @override
  String get memoEmpty =>
      'Aucune note pour l\'instant\nUtilisez le bouton en bas à droite pour en ajouter une';

  @override
  String get memoSearchHint => 'Rechercher des notes';

  @override
  String get memoNoMatch => 'Aucune note correspondante';

  @override
  String get memoEmptyThisMonth =>
      'Aucune note ce mois-ci\nUtilisez le bouton en bas à droite pour en ajouter une';

  @override
  String get memoDeleteTitle => 'Supprimer cette note ?';

  @override
  String get memoDeleteMessage =>
      'Les notes supprimées ne peuvent pas être récupérées.';

  @override
  String get commonDeleteAction => 'Supprimer';

  @override
  String get memoEditAction => 'Modifier';

  @override
  String get inquiryCategoryBug => 'Bug';

  @override
  String get inquiryCategoryRequest => 'Suggestion';

  @override
  String get inquiryCategoryOther => 'Autre';

  @override
  String get inquirySent => 'Envoyé. Merci !';

  @override
  String get inquiryTooMany =>
      'Vous avez atteint la limite d\'envoi. Veuillez réessayer plus tard.';

  @override
  String get inquirySendFailed =>
      'Échec de l\'envoi. Vérifiez votre connexion et réessayez.';

  @override
  String get inquiryTitle => 'Nous contacter';

  @override
  String get inquiryLoadFailed => 'Impossible de charger les messages';

  @override
  String get inquiryIntro =>
      'Envoyez-nous vos signalements de bugs et vos suggestions.\n\nVos messages nous aident à améliorer l\'application.\nSi nous répondons, la réponse apparaîtra sur cet écran (si vous supprimez l\'application, vous ne pourrez plus voir les messages).\nLe développeur est japonais : les réponses peuvent être en anglais simple ou en japonais.';

  @override
  String get inquiryFromDeveloper => 'Réponse du développeur';

  @override
  String get inquiryYou => 'Vous';

  @override
  String get inquiryHint => 'Écrivez votre message';

  @override
  String get inquirySend => 'Envoyer';
}
