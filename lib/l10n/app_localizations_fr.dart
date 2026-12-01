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

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get settingsPointsGame => 'Points et jeux';

  @override
  String get settingsPointsGameSubtitle =>
      'Les points gagnés dans les jeux peuvent être échangés contre des jetons';

  @override
  String get settingsXSection => 'Publications X';

  @override
  String get settingsXPostList => 'Liste des publications X';

  @override
  String get settingsXPostListSubtitle =>
      'Consultez, supprimez et modifiez les publications enregistrées, ou changez leur date et heure';

  @override
  String get settingsXImport => 'Importer l\'archive X';

  @override
  String get settingsXImportSubtitle =>
      'Importez vos anciennes publications depuis l\'archive téléchargée sur X';

  @override
  String get settingsXImported => 'Publications X importées';

  @override
  String get settingsXImportedSubtitle =>
      'Consultez, supprimez et modifiez les anciennes publications importées, ou changez leur date et heure';

  @override
  String get settingsXRecall =>
      'Notifications d\'anciennes publications (tweets)';

  @override
  String get settingsXRecallSubtitle =>
      'Recevez chaque jour une notification de vos anciennes publications (tweets) importées';

  @override
  String get settingsLocationPermission => 'Autoriser l\'accès à la position';

  @override
  String get settingsLocationPermissionSubtitle =>
      'Nécessaire pour enregistrer l\'historique des activités';

  @override
  String get settingsRecord => 'Enregistrer l\'historique des activités';

  @override
  String get settingsRecordSubtitle =>
      'Enregistre votre position et vos activités uniquement lorsque c\'est activé';

  @override
  String get settingsActivity =>
      'Enregistrer le moyen de transport (activité physique)';

  @override
  String get settingsActivitySubtitle =>
      'Enregistre si vous marchez, faites du vélo, prenez un véhicule, etc.';

  @override
  String get settingsWidget =>
      'Afficher un bouton d\'historique des activités sur l\'écran d\'accueil';

  @override
  String get settingsWidgetShown => 'Affiché sur l\'écran d\'accueil';

  @override
  String get settingsWidgetSubtitle =>
      'Activez ou désactivez l\'enregistrement directement depuis l\'écran d\'accueil';

  @override
  String get settingsHide => 'Masquer';

  @override
  String get settingsShow => 'Afficher';

  @override
  String get settingsSupport => 'Assistance';

  @override
  String get settingsNewReply => 'Vous avez une nouvelle réponse';

  @override
  String get settingsInquirySubtitle =>
      'Envoyez-nous vos signalements et suggestions';

  @override
  String get settingsPrivacySubtitle =>
      'Les informations collectées et leur utilisation';

  @override
  String get settingsTutorialAgain => 'Revoir le guide';

  @override
  String get settingsTutorialAgainSubtitle =>
      'Affiche à nouveau l\'explication de chaque écran';

  @override
  String settingsVersion(String version) {
    return 'Version $version';
  }

  @override
  String get settingsTutorialConfirmTitle => 'Revoir\nle guide ?';

  @override
  String get settingsTutorialConfirmMessage =>
      'Le guide démarre lorsque vous revenez à l\'accueil.\nLes guides des autres écrans s\'afficheront aussi à nouveau lorsque vous les ouvrirez.';

  @override
  String get settingsTutorialConfirmButton => 'Voir';

  @override
  String get settingsRecordFailed =>
      'Impossible de démarrer l\'enregistrement. Veuillez autoriser l\'accès à la position.';

  @override
  String get settingsAllowInDeviceSettings =>
      'Autorisez-le dans les réglages de l\'appareil';

  @override
  String get settingsChangeInDeviceSettings =>
      'Modifiez-le dans les réglages de l\'appareil';

  @override
  String get settingsLocationAllowHelp =>
      'L\'enregistrement ne peut pas démarrer car l\'accès à la position n\'est pas autorisé. Dans les réglages de l\'appareil, ouvrez Autorisations → Position et choisissez « Autoriser seulement si l\'appli est en cours d\'utilisation ».\n\nAvec cette option, l\'enregistrement continue même après la fermeture de l\'application.';

  @override
  String get settingsLocationRevokeHelp =>
      'Désactivez l\'accès à la position dans les réglages de l\'appareil : réglez Autorisations → Position sur « Ne pas autoriser ». Une fois désactivé, l\'historique des activités ne peut plus être enregistré.';

  @override
  String get commonClose => 'Fermer';

  @override
  String get settingsOpenSettings => 'Ouvrir les réglages';

  @override
  String get settingsActivityAllowHelp =>
      'Activez l\'accès à l\'activité physique dans les réglages de l\'appareil : réglez Autorisations → Activité physique sur « Autoriser ».';

  @override
  String get settingsActivityRevokeHelp =>
      'Désactivez l\'accès à l\'activité physique dans les réglages de l\'appareil : réglez Autorisations → Activité physique sur « Ne pas autoriser ». L\'historique des activités reste disponible ; le moyen de transport sera estimé à partir de la vitesse.';

  @override
  String get settingsWidgetAddTitle => 'Ajoutez-le depuis l\'écran d\'accueil';

  @override
  String get settingsWidgetAddHelp =>
      'Appuyez longuement sur un espace vide de l\'écran d\'accueil, puis ajoutez le bouton « Historique des activités » de cette application depuis la liste des widgets.';

  @override
  String get settingsWidgetRemoveTitle => 'Retirez-le de l\'écran d\'accueil';

  @override
  String get settingsWidgetRemoveHelp =>
      'Appuyez longuement sur le bouton d\'historique des activités de l\'écran d\'accueil et choisissez « Supprimer ».';

  @override
  String get planAiUsage => 'Utilisation de l\'IA';

  @override
  String get usageQuotaUsedUp =>
      'Vous avez épuisé votre quota de ce mois. Il sera rétabli au début du mois prochain.';

  @override
  String get usageQuotaPointsHint =>
      'Gagnez des points dans les jeux et échangez-les contre des jetons sur la page des points pour continuer.';

  @override
  String get usageSeePoints => 'Voir les points et jetons';

  @override
  String get usageNotLoaded =>
      'Impossible d\'obtenir l\'utilisation de ce mois';

  @override
  String get usageThisMonth => 'Utilisation de l\'IA ce mois-ci';

  @override
  String usageTokens(String used, String limit) {
    return '$used / $limit jetons';
  }

  @override
  String usageResetsOn(String date) {
    return 'Réinitialisé le $date';
  }

  @override
  String usageExchangedTokens(String count) {
    return 'Jetons échangés contre des points : il en reste $count';
  }

  @override
  String get usageExchangedTokensNote =>
      '(Utilisés une fois le quota mensuel gratuit épuisé)';

  @override
  String get aiGeminiFeature =>
      'Un modèle rapide qui consomme peu de jetons. S\'il est temporairement indisponible, par exemple en cas d\'affluence, l\'application patiente un instant et réessaie automatiquement.';

  @override
  String get aiGeminiWriting =>
      'Reste généralement fidèle aux événements de votre journal et ajoute rarement ce qui n\'y figure pas. Sur de longues périodes, la fin peut ressembler au texte d\'origine.';

  @override
  String get aiGeminiData =>
      'Le contenu envoyé n\'est pas utilisé pour entraîner les modèles de Google (il peut être conservé un certain temps pour détecter les abus).';

  @override
  String get aiGptFeature =>
      'Un petit modèle d\'OpenAI. Il confond rarement les dates ou les événements et devrait consommer plus de jetons que Gemini.';

  @override
  String get aiGptWriting =>
      'Écrit généralement un texte fluide et bien enchaîné. Il peut ajouter une remarque absente de votre journal : vérifiez avant d\'enregistrer.';

  @override
  String get aiGptData =>
      'Le contenu envoyé n\'est pas utilisé pour entraîner les modèles d\'OpenAI (il peut être conservé jusqu\'à 30 jours pour détecter les abus).';

  @override
  String aiModelWritesWith(String model) {
    return 'Écrit avec $model';
  }

  @override
  String get aiDifferenceTitle => 'Gemini ou GPT : les différences';

  @override
  String get aiSeePrivacyPolicy =>
      'Consultez la Politique de confidentialité pour plus de détails';

  @override
  String get aiFeature => 'Caractéristiques';

  @override
  String get aiWritingStyle => 'Texte obtenu';

  @override
  String get aiDataHandling => 'Traitement du journal envoyé';

  @override
  String get aiChooseAi => 'IA utilisée';

  @override
  String get aiSeeDifference => 'Comparer';

  @override
  String get aiBlockedGeneric =>
      'Votre sélection contient peut-être un contenu qui ne peut pas être envoyé à l\'IA (par exemple une demande de méthode pour un acte illégal ou violent). Veuillez vérifier votre sélection.';

  @override
  String aiBlockedIn(String sources) {
    return '$sources contient peut-être un contenu qui ne peut pas être envoyé à l\'IA (par exemple une demande de méthode pour un acte illégal ou violent). Veuillez le vérifier.';
  }

  @override
  String get aiBlockedJoin => ' et ';

  @override
  String get aiBlockedNote => '« Autre chose à ajouter »';

  @override
  String get aiBlockedCustom => '« Consignes d\'écriture »';

  @override
  String get aiBlockedMemos => '« Notes »';

  @override
  String get aiBlockedPosts => 'les « publications X » sélectionnées';

  @override
  String get aiBlockedTimeline => 'l\'« historique des activités » sélectionné';

  @override
  String get aiBlockedDiaries => 'le contenu des « entrées » sélectionnées';

  @override
  String get aiBlockedMessage => 'le « message » envoyé';

  @override
  String get pointsTitle => 'Points et jeux';

  @override
  String get pointsTutorialBody =>
      'Les points gagnés en jouant peuvent être échangés contre des « jetons », que l\'IA utilise pour écrire votre journal.\n\nSur cet écran, vous pouvez associer l\'application à votre compte.';

  @override
  String get pointsTutorialHelp =>
      'Vous pouvez consulter le détail des points et jetons à tout moment via « ? » en haut à droite.';

  @override
  String get pointsHowTo => 'Fonctionnement des points et jetons';

  @override
  String get pointsPlayGames => 'Jouer pour gagner des points';

  @override
  String get pointsNeedAccount =>
      'Un compte est nécessaire pour gagner des points.';

  @override
  String get pointsExchangeInfo =>
      'Les points peuvent être échangés contre des « jetons », que l\'IA utilise pour écrire votre journal.';

  @override
  String get pointsEarnByPlaying => 'On gagne des points en jouant.';

  @override
  String get pointsOpenFailed => 'Impossible d\'ouvrir la page';

  @override
  String get pointsLinked => 'Associé à votre compte';

  @override
  String get pointsBalanceNotLoaded =>
      'Impossible d\'obtenir le solde de jetons';

  @override
  String pointsBalance(String count) {
    return 'Solde de jetons : $count';
  }

  @override
  String get pointsExchange => 'Échanger des points';

  @override
  String get pointsUnlinkDevice => 'Dissocier cet appareil';

  @override
  String get pointsUnlinkTitle => 'Dissocier ?';

  @override
  String get pointsUnlinkMessage =>
      'Cet appareil ne pourra plus utiliser les jetons de votre compte. Votre solde reste sur votre compte. Cet appareil disparaîtra aussi de la liste des appareils de la page des points.';

  @override
  String get pointsCancelAction => 'Annuler';

  @override
  String get pointsUnlinkConfirm => 'Dissocier';

  @override
  String get pointsLinkAccount => 'Associer à votre compte';

  @override
  String get pointsCodeExpired =>
      'Le code a expiré. Veuillez en générer un nouveau.';

  @override
  String get pointsCodeFailed =>
      'Impossible de générer le code. Vérifiez votre connexion et réessayez.';

  @override
  String get pointsStep1 =>
      'Générez un code à 6 chiffres avec le bouton ci-dessous';

  @override
  String get pointsStep2 =>
      'Connectez-vous à la page des points (créez un compte si besoin) et saisissez le code';

  @override
  String get pointsStep3 =>
      'Sur l\'écran de confirmation, vérifiez qu\'il s\'agit de cet appareil et associez-le';

  @override
  String get pointsGetCode => 'Générer un code';

  @override
  String get pointsOpenPage => 'Ouvrir la page des points';

  @override
  String get pointsEnterCode =>
      'Connectez-vous à la page des points et saisissez ce code.';

  @override
  String get pointsCopyCode => 'Copier le code';

  @override
  String get pointsCodeValid => 'Le code est valable 10 minutes. ';

  @override
  String get pointsCodeNote =>
      'Cet écran changera automatiquement une fois l\'association effectuée. Ne saisissez jamais un code que vous n\'avez pas généré vous-même.';

  @override
  String get pointsOpenAndLink => 'Ouvrir la page des points et associer';

  @override
  String pointsCodeSemantics(String digits) {
    return 'Code $digits';
  }

  @override
  String get guideStep1Title => 'Créez un compte sur la page des points';

  @override
  String get guideStep1Body =>
      'Touchez « Ouvrir la page des points » pour l\'ouvrir.\nCréez-y un compte.';

  @override
  String get guideStep2Title => 'Gagnez des points dans les jeux';

  @override
  String get guideStep2Body =>
      'Jouez aux jeux créés par le développeur de cette application, associés au même compte, pour gagner des points.\nLa liste des jeux se trouve sur la page des points.';

  @override
  String get guideStep3Title => 'Échangez des points contre des jetons';

  @override
  String get guideStep3Body =>
      'Vous pouvez échanger vos points contre des jetons sur la page des points.';

  @override
  String get guideStep4Title => 'Générez un code dans l\'application';

  @override
  String get guideStep4Body =>
      'Sur l\'écran « Points et jeux » de cette application, touchez « Générer un code » pour afficher un code à 6 chiffres.\nLe code est valable 10 minutes.';

  @override
  String get guideStep5Title => 'Saisissez le code sur la page des points';

  @override
  String get guideStep5Body =>
      'Connectez-vous à la page des points et saisissez le code pour associer cette application à votre compte.';

  @override
  String get guideStep6Title => 'Vos jetons sont disponibles';

  @override
  String get guideStep6Body =>
      'Une fois l\'association faite, votre solde de jetons s\'affiche sur cet écran.';

  @override
  String get guideIntro =>
      'On gagne des points en jouant.\nLes points peuvent être échangés contre des « jetons », que l\'IA utilise pour écrire votre journal.\nUn compte est nécessaire pour gagner des points.';
}
