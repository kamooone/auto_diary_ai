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
      'Le développeur de cette application est japonais : nous ne pouvons donc pas garantir la qualité des textes que l\'IA écrit en français. Vous pouvez changer de langue dans les Réglages, sous « Langue ».';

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
  String get tutorialSkip => 'Passer';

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
  String get settingsAdPrivacy => 'Confidentialité des pubs';

  @override
  String get settingsAdPrivacySubtitle =>
      'Modifier ton consentement publicitaire';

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
  String get settingsLocationAllowHelpIos =>
      'L\'enregistrement est impossible, car l\'accès à la position n\'est pas autorisé. Touchez « Ouvrir les réglages », puis, dans « Position » sur l\'écran qui s\'affiche, choisissez d\'autoriser l\'accès pendant l\'utilisation de l\'app ou toujours.\n\nSi vous l\'autorisez toujours, l\'enregistrement continue même après avoir complètement quitté l\'application.';

  @override
  String get settingsLocationRevokeHelpIos =>
      'Désactivez l\'accès à la position dans les Réglages de l\'appareil. Touchez « Ouvrir les réglages », puis, dans « Position » sur l\'écran qui s\'affiche, choisissez de ne pas autoriser l\'accès. Une fois désactivé, l\'historique des activités ne peut plus être enregistré.';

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
      'Un modèle rapide qui consomme peu de jetons quand il y a peu de photos. Avec beaucoup de photos, GPT peut en consommer moins. S\'il est temporairement indisponible, par exemple en cas d\'affluence, l\'application patiente un instant et réessaie automatiquement.';

  @override
  String get aiGeminiWriting =>
      'Reste généralement fidèle aux événements de votre journal et ajoute rarement ce qui n\'y figure pas. Sur de longues périodes, la fin peut ressembler au texte d\'origine.';

  @override
  String get aiGeminiData =>
      'Le contenu envoyé n\'est pas utilisé pour entraîner les modèles de Google (il peut être conservé un certain temps pour détecter les abus).';

  @override
  String get aiGptFeature =>
      'Un modèle d\'OpenAI. C\'est une IA d\'une autre entreprise que Gemini, qui écrit différemment. Avec beaucoup de photos, il peut consommer moins de jetons que Gemini.';

  @override
  String get aiGptWriting =>
      'Écrit dans un style différent de Gemini. Il peut ajouter une remarque absente de votre journal : vérifiez avant d\'enregistrer.';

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

  @override
  String get shareSaved => 'Enregistré';

  @override
  String get sharePickDateTime => 'Veuillez choisir la date et l\'heure';

  @override
  String get shareConfirmTitle => 'Vérifier la publication';

  @override
  String get shareText => 'Texte';

  @override
  String get shareTextUnavailable => '(Impossible de récupérer le texte)';

  @override
  String get sharePickDateTimeButton => 'Choisir la date et l\'heure';

  @override
  String get shareEditTitle => 'Modifier la publication';

  @override
  String get sharePostContent => 'Texte de la publication';

  @override
  String get shareDate => 'Date';

  @override
  String get shareTime => 'Heure';

  @override
  String get commonSaveAction => 'Enregistrer';

  @override
  String get shareNoFuture => 'Impossible de choisir une date future';

  @override
  String get commonCouldNotSave => 'Impossible d\'enregistrer';

  @override
  String get commonCouldNotDelete => 'Impossible de supprimer';

  @override
  String get shareListTutorialBody =>
      'Les publications partagées depuis X et enregistrées apparaissent ici.\n\nVous pouvez aussi les modifier, changer leur date et heure ou les supprimer.';

  @override
  String get shareListTutorialHelp =>
      'Vous pouvez voir comment partager depuis X à tout moment via « ? » en haut à droite.';

  @override
  String get shareHowTo => 'Comment partager depuis X';

  @override
  String get shareLoadFailed => 'Impossible de charger les publications';

  @override
  String get shareEmpty => 'Aucune publication X enregistrée';

  @override
  String get shareNoText => '(Pas de texte)';

  @override
  String get shareDeleted => 'Publication supprimée';

  @override
  String get shareDeleteTitle => 'Supprimer cette publication ?';

  @override
  String get shareGuide1Title =>
      'Ouvrez dans l\'application X la publication à enregistrer';

  @override
  String get shareGuide1Body =>
      'Affichez dans l\'application X la publication à utiliser pour votre journal.';

  @override
  String get shareGuide2Title =>
      'Touchez le bouton « Partager » de la publication';

  @override
  String get shareGuide2Body =>
      'Parmi les boutons sous la publication, touchez celui tout à droite, qui ressemble à ceci.';

  @override
  String get shareGuide3Title =>
      'Choisissez cette application dans la liste de partage';

  @override
  String shareGuide3Body(String appName) {
    return 'Choisissez « $appName » dans la liste de partage.\nSi vous ne la trouvez pas, développez la liste des applications avec « Plus » ou une option similaire.';
  }

  @override
  String get shareGuide4Title => 'Vérifiez la publication';

  @override
  String get shareGuide4Body =>
      'Cette application s\'ouvre et affiche « Vérifier la publication ».\nVérifiez que le texte est correct.';

  @override
  String get shareGuide5Title => 'Choisissez la date et l\'heure';

  @override
  String get shareGuide5Body =>
      'Touchez « Choisir la date et l\'heure » et indiquez à quel moment rattacher cette publication.\nPour le journal, elle sera utilisée comme publication de ce moment.';

  @override
  String get shareGuide6Title => 'Touchez OK pour enregistrer';

  @override
  String get shareGuide6Body =>
      'Les publications enregistrées s\'affichent sur cet écran « Liste des publications X ».\nVous pouvez les supprimer, les modifier ou changer leur date et heure.';

  @override
  String get shareGuideIntro =>
      'Enregistrez des publications X dans cette application et utilisez-les pour votre journal.';

  @override
  String tlDurationHm(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String tlDurationM(int minutes) {
    return '$minutes min';
  }

  @override
  String get tlUnknownPlace => 'Impossible d\'obtenir le nom du lieu';

  @override
  String tlEstimated(String name) {
    return '$name (estimé)';
  }

  @override
  String tlSearchFailed(String name) {
    return '$name (échec de connexion)';
  }

  @override
  String tlNotFound(String name) {
    return '$name (introuvable ; vous pouvez aussi l\'ajouter vous-même)';
  }

  @override
  String get tlMove => 'Déplacement';

  @override
  String tlMoveBy(String mode) {
    return 'Déplacement : $mode';
  }

  @override
  String tlMoveByEstimated(String mode) {
    return 'Déplacement : $mode (estimé)';
  }

  @override
  String tlAbout(String distance) {
    return 'environ $distance';
  }

  @override
  String get tlRecordingOff => 'Enregistrement désactivé';

  @override
  String get transportWalk => 'à pied';

  @override
  String get transportBicycle => 'vélo';

  @override
  String get transportVehicle => 'véhicule';

  @override
  String get transportCar => 'voiture';

  @override
  String get transportBus => 'bus';

  @override
  String get transportTrain => 'train';

  @override
  String get transportOther => 'autre';

  @override
  String get permLater => 'Plus tard';

  @override
  String get activityPermTitle => 'À propos de l\'accès à l\'activité physique';

  @override
  String get activityPermBody =>
      'Pour enregistrer automatiquement votre moyen de déplacement (à pied, à vélo, en véhicule…), l\'application utilise les informations d\'« activité physique » de l\'appareil.\n\nChoisissez « Autoriser » dans la demande qui va s\'afficher.\n\nVous pouvez utiliser l\'historique sans l\'autoriser. Le moyen de transport sera alors estimé à partir de la vitesse.';

  @override
  String get locationPermTitle => 'À propos de l\'utilisation de la position';

  @override
  String get locationPermBody =>
      'Tant que « Enregistrer l\'historique des activités » est activé, l\'application obtient votre position en arrière-plan, même lorsqu\'elle est fermée.\n\nVotre position sert à créer l\'historique des lieux où vous êtes resté et de vos déplacements (historique des activités), enregistré sur votre appareil. Cet historique peut servir de matière lorsque vous demandez à l\'IA d\'écrire votre journal.\n\nL\'historique n\'est envoyé au service d\'IA que si vous le choisissez comme matière pour faire écrire votre journal par l\'IA. Sinon, il n\'est pas envoyé.\n\nPendant l\'enregistrement, une notification affiche « Enregistrement de votre position ». Vous pouvez le désactiver à tout moment dans les Réglages.\n\nAutorisez l\'accès à la position dans la demande qui va s\'afficher.\n• Avec « Pendant l\'utilisation de l\'appli », l\'enregistrement continue même après la fermeture de l\'application.\n• Si vous ne voulez pas que votre position soit obtenue lorsque l\'application n\'est pas ouverte, choisissez « Uniquement cette fois-ci » (l\'enregistrement s\'arrête à la fermeture de l\'application).';

  @override
  String get locationPermBodyIos =>
      'Tant que vous autorisez l\'accès à la position, l\'application obtient votre position en arrière-plan, même lorsqu\'elle est fermée.\n\nVotre position sert à créer l\'historique des lieux où vous êtes resté et de vos déplacements (historique des activités), enregistré sur votre appareil. Cet historique peut servir de matière lorsque vous demandez à l\'IA d\'écrire votre journal.\n\nL\'historique n\'est envoyé au service d\'IA que si vous le choisissez comme matière pour faire écrire votre journal par l\'IA. Sinon, il n\'est pas envoyé.\n\nPendant l\'enregistrement, un indicateur en haut de l\'écran montre que votre position est utilisée. Pour arrêter l\'enregistrement, n\'autorisez plus l\'accès à la position pour cette application dans les Réglages de l\'appareil.\n\nAutorisez l\'accès à la position dans la demande qui va s\'afficher.\n• Si vous autorisez l\'accès pendant l\'utilisation de l\'app, l\'enregistrement continue même après la fermeture de l\'application.\n• Ensuite, il peut vous être demandé si vous souhaitez toujours autoriser l\'accès. Dans ce cas, l\'enregistrement continue même après avoir complètement quitté l\'application.\n• Si vous ne voulez pas que votre position soit obtenue lorsque l\'application n\'est pas ouverte, choisissez d\'autoriser l\'accès une seule fois (l\'enregistrement s\'arrête à la fermeture de l\'application).';

  @override
  String get permAgreeContinue => 'Accepter et continuer';

  @override
  String get recordStartTitle => 'Enregistrer l\'historique des activités ?';

  @override
  String get recordStartBody =>
      'Une fois activé, l\'historique des lieux où vous êtes resté et de vos déplacements (historique des activités) est enregistré sur votre appareil. L\'enregistrement continue même lorsque l\'application est fermée (si vous avez choisi « Pendant l\'utilisation de l\'appli » lors de l\'autorisation).\n\nPendant l\'enregistrement, une notification affiche « Enregistrement de votre position ». Vous pouvez le désactiver à tout moment via « Enregistrer l\'historique des activités » dans les Réglages.\n\nSi vous choisissez « Plus tard », rien n\'est enregistré. Vous pouvez l\'activer à tout moment dans les Réglages.';

  @override
  String get recordTurnOn => 'Activer l\'enregistrement';

  @override
  String get notifRecording => 'Enregistrement de votre position';

  @override
  String placeFloor(String floors) {
    return '${floors}e étage';
  }

  @override
  String placeBasement(String floors) {
    return 'Sous-sol $floors';
  }

  @override
  String get placeCatStation => 'Gare';

  @override
  String get placeCatCafe => 'Café';

  @override
  String get placeCatRestaurant => 'Restaurant';

  @override
  String get placeCatFastFood => 'Restauration rapide';

  @override
  String get placeCatBar => 'Bar';

  @override
  String get placeCatPub => 'Pub';

  @override
  String get placeCatConvenience => 'Supérette';

  @override
  String get placeCatSupermarket => 'Supermarché';

  @override
  String get placeCatDepartmentStore => 'Grand magasin';

  @override
  String get placeCatMall => 'Centre commercial';

  @override
  String get placeCatBakery => 'Boulangerie';

  @override
  String get placeCatBooks => 'Librairie';

  @override
  String get placeCatClothes => 'Magasin de vêtements';

  @override
  String get placeCatHairdresser => 'Salon de coiffure';

  @override
  String get placeCatChemist => 'Droguerie';

  @override
  String get placeCatPharmacy => 'Pharmacie';

  @override
  String get placeCatHospital => 'Hôpital';

  @override
  String get placeCatClinic => 'Cabinet médical';

  @override
  String get placeCatDentist => 'Dentiste';

  @override
  String get placeCatSchool => 'École';

  @override
  String get placeCatUniversity => 'Université';

  @override
  String get placeCatLibrary => 'Bibliothèque';

  @override
  String get placeCatBank => 'Banque';

  @override
  String get placeCatPostOffice => 'Bureau de poste';

  @override
  String get placeCatCinema => 'Cinéma';

  @override
  String get placeCatWorship => 'Lieu de culte';

  @override
  String get placeCatFuel => 'Station-service';

  @override
  String get placeCatHotel => 'Hôtel';

  @override
  String get placeCatMuseum => 'Musée';

  @override
  String get placeCatAttraction => 'Site touristique';

  @override
  String get placeCatPark => 'Parc';

  @override
  String get placeCatGym => 'Salle de sport';

  @override
  String get placeCatSports => 'Centre sportif';

  @override
  String get placeCatShop => 'Magasin';

  @override
  String get placeCatOffice => 'Bureau';

  @override
  String get mapWidgetAskTitle =>
      'Afficher un bouton sur l\'écran d\'accueil ?';

  @override
  String get mapWidgetAskBody =>
      'Vous pouvez afficher sur l\'écran d\'accueil un bouton pour activer ou désactiver l\'enregistrement.\nVous pourrez ainsi basculer immédiatement.\n\nVous pouvez aussi l\'ajouter plus tard depuis les Réglages.';

  @override
  String get mapDontShow => 'Ne pas afficher';

  @override
  String get mapTutorialBody =>
      'La carte affiche votre position actuelle et votre trajet du jour choisi.\n* L\'accès à la position est nécessaire pour enregistrer l\'historique des activités.';

  @override
  String get mapTimeline => 'Chronologie';

  @override
  String get mapTimelineTutorialBody =>
      'Les séjours et déplacements de la journée sont listés ici.\nL\'historique n\'est pas toujours exact : vous pouvez corriger les noms de lieux et les moyens de transport avec le bouton crayon.\nCette chronologie peut servir lorsque vous demandez à l\'IA d\'écrire votre journal.';

  @override
  String mapStayNumber(int number) {
    return 'Séjour $number';
  }

  @override
  String get mapNoHistory => 'Aucun historique pour ce jour';

  @override
  String get mapDeleteStayTitle => 'Supprimer ce séjour ?';

  @override
  String get mapDeleteMoveTitle => 'Supprimer ce déplacement ?';

  @override
  String get mapDeleteMessage =>
      'Les données de position de cette période seront aussi supprimées de l\'appareil. Action irréversible.';

  @override
  String get mapEditTransport => 'Modifier le moyen de transport';

  @override
  String get mapEditPlace => 'Modifier le lieu';

  @override
  String get mapPlacesLoading =>
      'Récupération des lieux visités. Veuillez patienter.';

  @override
  String get mapChoosePlace => 'Choisissez le lieu visité';

  @override
  String get mapNotInList => 'Pas dans la liste';

  @override
  String mapKeepName(String name) {
    return 'Garder « $name »';
  }

  @override
  String get mapEnterManually => 'Saisir soi-même';

  @override
  String get mapResetAuto => 'Revenir à l\'automatique';

  @override
  String get mapOsmCredit => 'Données des lieux : © OpenStreetMap contributors';

  @override
  String get mapConnectionFailed => 'Échec de la connexion';

  @override
  String get mapPlacesFailedBody =>
      'Impossible d\'obtenir les lieux visités.\nRéessayez une fois connecté.';

  @override
  String get mapRetry => 'Réessayer';

  @override
  String get mapRegisterTitle => 'Enregistrer ce lieu ?';

  @override
  String mapRegisterRenameBody(String name) {
    return 'Si vous l\'enregistrez, le nom enregistré deviendra « $name ».\nSinon, seul ce séjour s\'appellera « $name ».';
  }

  @override
  String mapRegisterNewBody(String name) {
    return 'Désormais, « $name » s\'affichera à chaque visite de ce lieu.\nSinon, seul ce séjour s\'appellera « $name », et le lieu sera recherché à nouveau la prochaine fois.';
  }

  @override
  String get commonNo => 'Non';

  @override
  String get commonYes => 'Oui';

  @override
  String get mapChooseTransport => 'Choisissez le moyen de transport';

  @override
  String get mapWriteOwnText => 'Écrire sa propre description';

  @override
  String get mapTransportExample => 'Ex. : Dans la voiture de Paul';

  @override
  String get mapResetEstimate => 'Revenir à l\'estimation automatique';

  @override
  String get mapEditMoveText => 'Modifier la description du déplacement';

  @override
  String get mapEditPlaceName => 'Modifier le nom du lieu';

  @override
  String get mapPlaceExample => 'Ex. : Maison, Café Bleu';

  @override
  String get mapPreviousDay => 'Jour précédent';

  @override
  String get mapNextDay => 'Jour suivant';

  @override
  String get mapPlacesFetching => 'Récupération des lieux visités…';

  @override
  String get mapSomePlacesFailed =>
      'Certains lieux visités n\'ont pas pu être récupérés';

  @override
  String get xRecallNotifTitle => 'Vos anciennes publications (tweets)';

  @override
  String get xRecallNotifBody =>
      'Voici ce que vous avez publié (tweeté) autrefois. Touchez pour voir.';

  @override
  String get xRecallChannel => 'Anciennes publications (tweets)';

  @override
  String get xFilterYear => 'Année';

  @override
  String get xFilterMonth => 'Mois';

  @override
  String get xFilterDay => 'Jour';

  @override
  String get xFilterAll => 'Tous';

  @override
  String xDayNumber(int day) {
    return '$day';
  }

  @override
  String get xSearchHint => 'Rechercher des publications';

  @override
  String get xGuide1Title => 'Demandez votre archive sur X';

  @override
  String get xGuide1Body =>
      'Sur X, ouvrez « Paramètres et confidentialité » → « Votre compte » → « Télécharger une archive de vos données ».\nConfirmez votre identité et demandez l\'archive.';

  @override
  String get xGuide2Title => 'Attendez qu\'elle soit prête';

  @override
  String get xGuide2Body =>
      'La préparation peut prendre un jour ou plus.\nX vous préviendra par notification ou e-mail quand elle sera prête.';

  @override
  String get xGuide3Title => 'Téléchargez l\'archive';

  @override
  String get xGuide3Body =>
      'Téléchargez l\'archive (un fichier ZIP) depuis le même écran.\nAvec beaucoup de publications, le fichier peut être volumineux. Attention aux données mobiles et à l\'espace libre.';

  @override
  String get xGuide4Title => 'Extrayez uniquement tweets.js du fichier ZIP';

  @override
  String get xGuide4Body =>
      'Ouvrez le fichier ZIP téléchargé avec l\'application Fichiers de l\'appareil et extrayez uniquement « tweets.js » du dossier « data ».\nLes autres fichiers ne servent pas. Tout extraire peut prendre du temps : nous vous conseillons d\'extraire seulement « tweets.js ».';

  @override
  String get xGuide5Title => 'Choisissez tweets.js dans cette application';

  @override
  String get xGuide5Body =>
      'Sur l\'écran « Importer l\'archive X », touchez « Choisir tweets.js » et sélectionnez le « tweets.js » extrait.';

  @override
  String get xGuide6Title => 'Choisissez les années à importer';

  @override
  String get xGuide6Body =>
      'Le nombre de publications trouvées s\'affiche par année.\nChoisissez les années puis touchez « Importer ».\nImporter à nouveau la même publication ne crée pas de doublon.';

  @override
  String get xGuideTitle => 'Comment importer votre archive';

  @override
  String get xGuideIntro =>
      'Sur X, vous pouvez télécharger un fichier (archive) contenant vos anciennes publications.\nImportez-le dans cette application pour les utiliser dans votre journal.';

  @override
  String get xGuideNote =>
      'Les noms d\'écrans et les étapes de X peuvent changer.';

  @override
  String get xImportTutorialBody =>
      'Importez dans cette application le fichier de vos anciennes publications (tweets) téléchargé sur X.\n\nLes publications importées servent pour votre journal et les notifications quotidiennes.';

  @override
  String get xImportTutorialHelp =>
      'Vous pouvez voir comment importer l\'archive à tout moment via « ? » en haut à droite.';

  @override
  String get xNoPostsFound =>
      'Aucune publication trouvée. Choisissez tweets.js.';

  @override
  String get xBadFormat =>
      'Ce n\'est pas un fichier tweets.js. Vérifiez le fichier.';

  @override
  String xReadFailed(String error) {
    return 'Impossible de lire le fichier : $error';
  }

  @override
  String xImported(int added, int skipped, String date) {
    return '$added publications importées (ignorées car déjà importées : $skipped)\nVous pouvez choisir des périodes à partir du $date';
  }

  @override
  String xImportFailed(String error) {
    return 'Importation impossible : $error';
  }

  @override
  String get xChooseIn => 'Dans l\'archive téléchargée sur X, choisissez ';

  @override
  String get xChooseAfter => '.';

  @override
  String get xChooseFile => 'Choisir tweets.js';

  @override
  String get xSeeHowTo => 'Voir comment importer';

  @override
  String get xLoadingLarge =>
      'Chargement… (les gros fichiers prennent du temps)';

  @override
  String xFoundPosts(int count) {
    return '$count publications trouvées. Choisissez les années à importer.';
  }

  @override
  String xCount(int count) {
    return '$count';
  }

  @override
  String xImportCount(int count) {
    return 'Importer $count publications';
  }

  @override
  String xProgress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get xDeletePostTitle => 'Supprimer cette publication ?';

  @override
  String get xDeletePostBody =>
      'Seule la copie importée dans l\'application est supprimée. La publication sur X reste.';

  @override
  String get xPost => 'Publication';

  @override
  String get xNoText => '(Pas de texte)';

  @override
  String get xPhotoCandidates =>
      'Ces photos sont des suggestions trouvées d\'après la date et l\'heure de la publication. Si elles ne conviennent pas, choisissez-en d\'autres.';

  @override
  String get xPhotosChosen => 'Ce sont les photos que vous avez choisies.';

  @override
  String get xResetPhotos => 'Revenir aux suggestions automatiques';

  @override
  String get xReply => 'Réponse';

  @override
  String xReplyTo(String name) {
    return 'Réponse à @$name';
  }

  @override
  String get xRetweet => 'Repost';

  @override
  String get xQuote => 'Citation';

  @override
  String xImages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count images',
      one: '1 image',
    );
    return '$_temp0';
  }

  @override
  String get xHasVideo => 'Avec vidéo';

  @override
  String get xDeleteAllTitle => 'Supprimer toutes les publications importées ?';

  @override
  String get xDeleteAllBody =>
      'Seules les copies importées dans l\'application sont supprimées. Vos publications sur X et le fichier d\'archive restent.';

  @override
  String get xDeleteAllConfirm => 'Supprimer';

  @override
  String get xDeleteAll => 'Tout supprimer';

  @override
  String get xCountUnit => '';

  @override
  String get xNoImported => 'Aucune publication importée';

  @override
  String get xNoMatch => 'Aucune publication correspondante';

  @override
  String get xRecallEmpty =>
      'Aucune publication (tweet) à afficher\nImportez-les via « Importer l\'archive X » dans les Réglages';

  @override
  String get xRecallNoSameDay => 'Aucune publication (tweet) à cette même date';

  @override
  String get xYearsAgoUnit => 'a';

  @override
  String xYearsAgoToday(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'Il y a $years ans aujourd\'hui',
      one: 'Il y a 1 an aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get xRecallMore => 'D\'autres publications';

  @override
  String get xRecallRandom =>
      'Choisies au hasard parmi vos anciennes publications';

  @override
  String get xRecallSettingsIntro =>
      'Recevez chaque jour une notification sur les publications (tweets) importées de votre archive X.\nTouchez-la pour voir vos publications de ce jour il y a 1 an, 2 ans… et quelques-unes au hasard.';

  @override
  String get xRecallNotImported =>
      'Les notifications ne sont pas disponibles car vous n\'avez pas encore importé votre archive X.\nUne fois importée, vous pourrez activer la notification quotidienne.';

  @override
  String get xNotifyDaily => 'Me notifier chaque jour';

  @override
  String get xNeedImport =>
      'Disponible après l\'importation de votre archive X';

  @override
  String get xNotifyTime => 'Heure de notification';

  @override
  String get xNotifNotReady =>
      'Les notifications ne sont pas prêtes. Rouvrez l\'application et réessayez.';

  @override
  String get xNotifDenied =>
      'Les notifications ne sont pas autorisées. Autorisez-les dans les réglages de l\'appareil.';

  @override
  String get xNotifFailed =>
      'Impossible de configurer la notification. Veuillez réessayer.';

  @override
  String get dcDiaryDate => 'Date de l\'entrée';

  @override
  String get dcDiaryDateBody => 'Choisissez la date de l\'entrée.';

  @override
  String get dcPeriod => 'Période couverte';

  @override
  String get dcPeriodBody => 'Choisissez la période des événements à inclure.';

  @override
  String get dcModelTitle => 'IA utilisée';

  @override
  String get dcModelBody =>
      'Choisissez l\'IA qui écrira votre journal.\nTouchez « Comparer » pour voir les détails.';

  @override
  String get dcUsageTitle => 'Utilisation des jetons';

  @override
  String get dcUsageBody =>
      'Affiche l\'utilisation du mois et votre limite.\nSi le quota gratuit mensuel est épuisé, consultez « Points et jeux » dans les Réglages pour continuer.';

  @override
  String get dcPhotos => 'Photos';

  @override
  String get dcPhotosBody =>
      'Choisissez les photos à donner à l\'IA. Elle écrit votre journal à partir d\'elles.\nLes photos choisies sont envoyées au service d\'IA.\nNe choisissez pas de photos montrant des informations personnelles (adresses, documents…).\nConsultez la Politique de confidentialité pour plus de détails.';

  @override
  String get dcSourcesTitle => 'Publications X, notes et historique';

  @override
  String get dcSourcesBody =>
      'Choisissez les données à fournir à l\'IA pour écrire votre journal.\nCe que vous choisissez est envoyé au service d\'IA.\nL\'historique des activités contient des informations de lieu, comme votre domicile.\nNe choisissez rien contenant des informations personnelles.';

  @override
  String get dcStyle => 'Style d\'écriture';

  @override
  String get dcStyleBody =>
      'Choisissez comment l\'IA écrit votre journal.\nEn plus du style blog ou des puces, vous pouvez décrire le vôtre.';

  @override
  String get dcLengthTitle => 'Longueur approximative';

  @override
  String get dcLengthBody =>
      'Vous pouvez indiquer une longueur approximative. Vous pouvez aussi laisser vide.';

  @override
  String get dcNoteTitle => 'Autre chose à dire à l\'IA';

  @override
  String get dcNoteBody =>
      'Vous pouvez en dire plus à l\'IA sur la journée ou sur la façon d\'écrire.';

  @override
  String get dcGenerateTitle => 'Faire écrire par l\'IA';

  @override
  String get dcGenerateBody =>
      'L\'IA commence à écrire votre journal.\nSi l\'estimation de jetons dépasse ceux qui vous restent, l\'écriture est impossible.';

  @override
  String dcWriteWith(String model) {
    return 'Écrire avec $model';
  }

  @override
  String get dcWhichDay => 'Quel jour ?';

  @override
  String get dcMaterials => 'Matière du journal';

  @override
  String get dcMaterialsNote =>
      'Seule la matière utilisable est prise en compte';

  @override
  String get dcNoPosts => 'Aucune publication ce jour-là';

  @override
  String get dcMemos => 'Notes';

  @override
  String get dcNoMemos => 'Aucune note ce jour-là';

  @override
  String dcAddressCount(int count) {
    return 'Envoyer aussi l\'adresse : $count';
  }

  @override
  String get dcCustomLabel => 'Comment vous souhaitez le texte';

  @override
  String get dcCustomHint =>
      'Ex. : Centré sur ce que j\'ai mangé, ton poli, environ 120 mots';

  @override
  String dcNoteLabel(String model) {
    return 'Autre chose à dire à $model';
  }

  @override
  String get dcNoteHint =>
      'Ex. : Mettre l\'accent sur le plaisir. Ajouter un sommaire';

  @override
  String dcGenerateWith(String model) {
    return 'Faire écrire le journal par $model';
  }

  @override
  String dcEstimate(String estimate, String remaining) {
    return 'Jetons estimés : environ $estimate (reste $remaining)';
  }

  @override
  String get commonLoading => 'Chargement…';

  @override
  String dcSelectedOf(int total, int selected) {
    return '$selected sur $total sélectionnés';
  }

  @override
  String get dcWriteSelfTitle => 'L\'écrire soi-même';

  @override
  String get dcWriteSelfBody =>
      'Choisissez la date, écrivez un titre et un texte, ajoutez des photos et enregistrez.';

  @override
  String get dcAiTitle => 'Faire écrire votre journal par l\'IA';

  @override
  String get dcAiBody =>
      'Ouvre l\'écran pour faire écrire votre journal par l\'IA. Choisissez historique, photos, publications X, notes…, et l\'IA rédige l\'entrée.';

  @override
  String get dcReviewTitle => 'Créer une rétrospective';

  @override
  String get dcReviewBody =>
      'Ouvre l\'écran de rétrospective. Créez-en une à partir de plusieurs entrées, en style blog, liste d\'événements, etc.';

  @override
  String get dcCreateTitle => 'Créer une entrée';

  @override
  String get dcTitleHint => 'Votre journée en quelques mots';

  @override
  String get dcBodyHint =>
      'Écrivez librement ce qui s\'est passé et ce que vous avez ressenti';

  @override
  String get dcSaved => 'Entrée enregistrée';

  @override
  String get dcAiHelp => 'Avec l\'aide de l\'IA';

  @override
  String get styleDiary => 'Journal';

  @override
  String get styleDiaryDesc =>
      'Fait des événements de la journée une seule entrée';

  @override
  String get styleBlog => 'Style blog';

  @override
  String get styleBlogDesc =>
      'Rédigé comme un article, avec intertitres (idéal pour un voyage ou plusieurs jours)';

  @override
  String get styleRecord => 'Chronologie';

  @override
  String get styleRecordDesc =>
      'Liste sobrement les événements dans l\'ordre chronologique';

  @override
  String get styleBullets => 'Liste à puces';

  @override
  String get styleBulletsDesc => 'Liste les événements à puces';

  @override
  String get styleCustom => 'Personnalisé';

  @override
  String get styleCustomDesc => 'Décrivez vous-même la façon d\'écrire';

  @override
  String get summaryChronicle => 'Assembler les entrées';

  @override
  String get summaryChronicleDesc =>
      'Assemble les entrées telles quelles par date, sans IA (sans jetons)';

  @override
  String get summaryList => 'Liste d\'événements';

  @override
  String get summaryListDesc => 'Liste à puces les événements de chaque jour';

  @override
  String get summaryBrief => 'Article (blog court)';

  @override
  String get summaryBriefDesc =>
      'Style blog plus court, avec les événements marquants et leurs dates';

  @override
  String get summaryReading => 'Article (style blog)';

  @override
  String get summaryReadingDesc =>
      'Détaillé comme un blog, en chapitres par thème, sans rien omettre';

  @override
  String get lengthLabel => 'Longueur approximative en mots (facultatif)';

  @override
  String lengthHint(int example) {
    return 'Ex. : $example';
  }

  @override
  String get lengthHelper =>
      'Ce n\'est qu\'une indication. Le résultat peut différer.';

  @override
  String photosSelected(int count) {
    return '$count sélectionnée(s)';
  }

  @override
  String periodDays(String start, String end, int days) {
    return '$start – $end ($days jours)';
  }

  @override
  String get sdDiaries => 'Entrées utilisées';

  @override
  String get sdDiariesBody =>
      'Choisissez les entrées à utiliser pour la rétrospective.\nIl en faut au moins 2. Vous pouvez choisir un mois ou une année entière.\nLe contenu des entrées choisies est envoyé au service d\'IA (« Assembler les entrées » n\'utilise pas l\'IA et n\'envoie rien).';

  @override
  String get sdModelBody =>
      'Choisissez l\'IA qui écrira la rétrospective.\nTouchez « Comparer » pour voir les détails.';

  @override
  String get sdStyleBody =>
      'Choisissez comment la rétrospective est rédigée.\nEn plus du style blog ou des puces, vous pouvez décrire le vôtre.\n« Assembler les entrées » fonctionne sans IA et ne consomme pas de jetons.';

  @override
  String get sdConsult => 'Demander conseil sur la structure';

  @override
  String get sdConsultBody =>
      'Demandez à l\'IA quel style convient aux entrées choisies.';

  @override
  String get sdLengthBody =>
      'Vous pouvez indiquer une longueur approximative ou laisser vide.';

  @override
  String get sdNoteBody =>
      'Vous pouvez dire à l\'IA quel type de rétrospective vous souhaitez et comment l\'écrire.';

  @override
  String get sdGenerateBody =>
      'L\'IA commence la rétrospective.\nSi l\'estimation de jetons dépasse ceux qui vous restent, c\'est impossible.';

  @override
  String get sdTitle => 'Créer une rétrospective';

  @override
  String get sdChosen => 'Entrées choisies';

  @override
  String get sdNoDiaries => 'Aucune entrée pour l\'instant';

  @override
  String get sdCustomHint =>
      'Ex. : Uniquement le travail, ton poli, environ 300 mots';

  @override
  String sdConsultWith(String model) {
    return 'Demander conseil à $model sur la structure';
  }

  @override
  String get sdNoteHint =>
      'Ex. : Montrer l\'évolution de l\'année. Ajouter un sommaire';

  @override
  String sdGenerateWith(String model) {
    return 'Faire écrire la rétrospective par $model';
  }

  @override
  String sdMinCount(int count) {
    return 'Choisissez au moins $count entrées';
  }

  @override
  String get sdNeedCustom =>
      'Avec « Personnalisé », décrivez la façon d\'écrire';

  @override
  String get sdNoTokens => 'Sans IA, aucun jeton n\'est consommé';

  @override
  String get rsBackTitle => 'Revenir en arrière ?';

  @override
  String get rsBackMessage =>
      'Rien n\'a été enregistré : le texte de l\'IA sera perdu.\nLes jetons utilisés ne sont pas rendus.';

  @override
  String get rsStay => 'Rester ici';

  @override
  String get rsCheckAi => 'Vérifier l\'entrée de l\'IA';

  @override
  String get rsCheck => 'Vérifier l\'entrée';

  @override
  String get rsCopy => 'Copier';

  @override
  String get rsSave => 'Enregistrer ainsi';

  @override
  String get rsCopied => 'Titre et texte copiés';

  @override
  String get rsBackToInput => 'Retour à la saisie';

  @override
  String get rsAiNote =>
      'Texte écrit par l\'IA. Modifiez-le si besoin, puis enregistrez.';

  @override
  String get rsJoinNote =>
      'Les entrées choisies assemblées par date. Modifiez si besoin, puis enregistrez.';

  @override
  String rsCharCount(int count) {
    return '$count caractères';
  }

  @override
  String rsWordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mots',
      one: '1 mot',
    );
    return '$_temp0';
  }

  @override
  String csTitle(String model) {
    return 'Structure avec $model';
  }

  @override
  String csUsage(String used, String limit, String remaining) {
    return 'Ce mois-ci : $used / $limit jetons (reste $remaining)';
  }

  @override
  String csThisConsult(String tokens) {
    return 'Environ $tokens jetons pour cette consultation';
  }

  @override
  String csThisMessage(String tokens) {
    return 'Environ $tokens jetons pour cet échange';
  }

  @override
  String get csProposal => 'Style proposé';

  @override
  String get csUseThis => 'Utiliser ce style';

  @override
  String csThinking(String model) {
    return '$model réfléchit…';
  }

  @override
  String get csResend => 'Renvoyer';

  @override
  String get csLimitReached =>
      'Limite d\'utilisation de l\'IA atteinte ce mois-ci : envoi impossible';

  @override
  String csHint(String model) {
    return 'Message pour $model (ex. : plus court)';
  }

  @override
  String get gfAdTitle => 'Regarder une publicité ?';

  @override
  String get gfAdBody =>
      'Pour que l\'IA écrive votre journal, regardez une publicité (vidéo) jusqu\'au bout.';

  @override
  String gfAdHeavyNote(String tokens) {
    return 'Si plus de $tokens jetons sont consommés, une publicité peut aussi s\'afficher après l\'enregistrement du journal.';
  }

  @override
  String get gfWatchAd => 'Regarder';

  @override
  String get gfAdIncomplete =>
      'Regardez la publicité jusqu\'au bout pour que l\'IA écrive';

  @override
  String gfRemaining(String tokens) {
    return ' (reste $tokens ce mois-ci)';
  }

  @override
  String get gfConsultTitle => 'Demander conseil à l\'IA sur la structure ?';

  @override
  String gfConsultBody(String estimate, String remaining) {
    return 'Le contenu des entrées choisies sera envoyé à l\'IA. Jetons estimés : environ $estimate$remaining.\nLes messages suivants ne renvoient pas tout le texte et consomment moins, mais si vous manquez de jetons en cours de route, vous ne pourrez plus envoyer.\nUne publicité peut s\'afficher avant le début de la discussion.';
  }

  @override
  String get gfConsult => 'Demander';

  @override
  String get tsTitle => 'Jetons insuffisants';

  @override
  String tsBody(String estimated, String remaining, String photo) {
    return 'Cette entrée devrait nécessiter environ $estimated jetons (estimation). Il vous en reste $remaining ce mois-ci.\n\nMoins de photos ou une période plus courte réduisent le besoin. Chaque photo utilise environ $photo jetons.\n\nLe quota gratuit mensuel est rétabli le 1er du mois prochain. Attendez jusque-là ou gagnez des points dans les jeux pour les échanger contre des jetons.';
  }

  @override
  String get gpWriting => 'Rédaction de l\'entrée…';

  @override
  String get gpProcessing => 'Traitement…';

  @override
  String get gpBusy =>
      'L\'IA est très sollicitée, cela peut prendre du temps. Patientez.';

  @override
  String get gpGauge =>
      'La barre est indicative. Plus de photos ou d\'entrées prennent plus de temps.';

  @override
  String get joinDiary => 'Journal';

  @override
  String joinMonth(String month) {
    return 'Journal de $month';
  }

  @override
  String joinRange(String start, String end) {
    return 'Journal de $start à $end';
  }

  @override
  String csFallbackBrief(int count, String titles) {
    return '$count entrées. Liste des titres :\n$titles';
  }

  @override
  String selDiaries(int selected, int total) {
    return 'Entrées ($selected/$total)';
  }

  @override
  String selMemos(int selected, int total) {
    return 'Notes ($selected/$total)';
  }

  @override
  String selPosts(int selected, int total) {
    return 'Publications X ($selected/$total)';
  }

  @override
  String selTimeline(int selected, int total) {
    return 'Historique ($selected/$total)';
  }

  @override
  String get selDeselectShown => 'Désélectionner l\'affichage';

  @override
  String get selSelectShown => 'Sélectionner l\'affichage';

  @override
  String get selDeselectAll => 'Tout désélectionner';

  @override
  String get selSelectAll => 'Tout sélectionner';

  @override
  String selTooLong(String chars, String limit) {
    return 'Les entrées choisies sont trop longues ($chars/$limit caractères). Choisissez-en moins.';
  }

  @override
  String selConfirmCount(int count) {
    return 'Valider ($count)';
  }

  @override
  String get selNoTitle => '(Sans titre)';

  @override
  String get selPhotosLoadFailed =>
      'Impossible de charger les photos. Autorisez l\'accès aux photos.';

  @override
  String selPhotosTitle(int count) {
    return 'Choisir des photos ($count)';
  }

  @override
  String get selNoPhotos => 'Aucune photo';

  @override
  String get selNoPhotosPeriod => 'Aucune photo prise sur cette période';

  @override
  String get selSendAddress => 'Envoyer aussi l\'adresse';

  @override
  String selSendContent(String address) {
    return 'Sera envoyé : $address';
  }

  @override
  String get selNoSendFacility =>
      'Non envoyée (seul le nom du lieu est envoyé)';

  @override
  String get selNoSendPlace => 'Non envoyée (l\'IA ne connaîtra pas le lieu)';

  @override
  String get selAddressHelp =>
      'Activez « Envoyer aussi l\'adresse » (affiché après la sélection) seulement pour les séjours qui en ont besoin.\nEn voyage, l\'adresse aide l\'IA à écrire une entrée plus détaillée.\nN\'envoyez pas d\'adresses personnelles comme votre domicile, travail ou école.';

  @override
  String get selSendAllAddresses =>
      'Envoyer les adresses de tous les séjours affichés';

  @override
  String get selDeselectDay => 'Désélectionner ce jour';

  @override
  String get selSelectDay => 'Sélectionner toute la journée';

  @override
  String get selDeselectMonth => 'Désélectionner ce mois';

  @override
  String get selSelectMonth => 'Sélectionner tout le mois';

  @override
  String get photoLoadFailed => 'Impossible de charger la photo';

  @override
  String get errLimitReached =>
      'Limite d\'utilisation de l\'IA atteinte ce mois-ci';

  @override
  String get errTimeoutGenerate =>
      'Cela a pris trop de temps. Réduisez la longueur ou réessayez un peu plus tard.';

  @override
  String get errEmptyMaybeUsed =>
      'La réponse de l\'IA était vide. Réessayez (des jetons ont pu être utilisés).';

  @override
  String get errEmptyNotUsed =>
      'La réponse de l\'IA était vide. Aucun jeton n\'a été utilisé. Réessayez.';

  @override
  String get errBusy =>
      'L\'IA semble très sollicitée. Aucun jeton n\'a été utilisé. Réessayez un peu plus tard.';

  @override
  String get errUpload => 'Échec de l\'envoi des photos';

  @override
  String get errGenerate => 'Échec de la rédaction';

  @override
  String get errTimeoutSend =>
      'Cela a pris trop de temps. Réessayez un peu plus tard.';

  @override
  String get errSend => 'Échec de l\'envoi';

  @override
  String get settingsNotificationSection => 'Notifications';

  @override
  String get settingsNotificationAllow => 'Autoriser les notifications';

  @override
  String get settingsNotificationAllowSubtitle =>
      'Recevez des alertes pour les réponses à vos demandes et plus encore';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get aiConsentTitle => 'Avant l\'envoi à l\'IA';

  @override
  String get aiConsentBody =>
      'Pour que l\'IA écrive pour toi, les éléments suivants sont envoyés à un service d\'IA externe.\n\n■ Ce qui est envoyé\n• Les photos choisies (l\'image ainsi que la date et l\'heure de prise de vue ; le lieu n\'est pas envoyé)\n• Les notes et publications X choisies\n• L\'historique des activités choisi (noms de lieux, heures et trajets ; les adresses si tu choisis de les envoyer)\n• Les journaux utilisés pour une rétrospective ou une consultation\n• Tes instructions pour l\'IA, comme le style d\'écriture\n\n■ À qui c\'est envoyé\nVia le serveur du développeur (Amazon Web Services), à l\'IA que tu as choisie :\n• Gemini : Google\n• GPT : OpenAI\nLe texte est aussi envoyé au service Moderation d\'OpenAI pour vérifier l\'absence de contenu inapproprié.\n\nLe contenu n\'est pas utilisé pour entraîner des modèles d\'IA. Il peut être conservé un certain temps pour détecter les abus.\nSi tu refuses, rien n\'est envoyé.';

  @override
  String aiConsentRecipient(String recipient) {
    return 'Cette fois, envoyé à : $recipient';
  }

  @override
  String get aiConsentAgree => 'Accepter et envoyer';

  @override
  String get aiConsentAgreeAlways => 'Accepter et envoyer (ne plus demander)';

  @override
  String get aiConsentDecline => 'Refuser';

  @override
  String get aiRecipientGemini => 'Google (Gemini)';

  @override
  String get aiRecipientGpt => 'OpenAI (GPT)';

  @override
  String aiSendNotice(String recipient) {
    return 'Ta sélection sera envoyée à $recipient';
  }

  @override
  String get settingsAiConfirm => 'Confirmer avant l\'envoi à l\'IA';

  @override
  String get settingsAiConfirmSubtitle =>
      'Vérifier à chaque fois ce qui est envoyé et à qui';

  @override
  String get ageBlockedTitle => 'Utilisation impossible';

  @override
  String get ageBlockedBody =>
      'Cette application est destinée aux personnes de 13 ans et plus. D\'après l\'âge indiqué pour votre compte, vous ne pouvez pas l\'utiliser. Merci de votre compréhension.';
}
