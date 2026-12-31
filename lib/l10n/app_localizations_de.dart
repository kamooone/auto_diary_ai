// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Deine Spur';

  @override
  String get languageQualityNoticeTitle => 'Hinweis';

  @override
  String get languageQualityNoticeBody =>
      'Der Entwickler dieser App ist Japaner. Daher können wir die Qualität der Texte, die die KI auf Deutsch schreibt, nicht garantieren. Sie können die Sprache in den Einstellungen unter „Sprache“ ändern.';

  @override
  String get languageQualityNoticeOk => 'OK';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonPreviousMonth => 'Vorheriger Monat';

  @override
  String get commonNextMonth => 'Nächster Monat';

  @override
  String get commonPreviousYear => 'Vorheriges Jahr';

  @override
  String get commonNextYear => 'Nächstes Jahr';

  @override
  String get commonRecorded => 'Aufgezeichnet';

  @override
  String commonDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get commonLoadFailed => 'Konnte nicht geladen werden';

  @override
  String get tutorialBack => 'Zurück';

  @override
  String get tutorialNext => 'Weiter';

  @override
  String get tutorialDone => 'Fertig';

  @override
  String get tutorialSkip => 'Überspringen';

  @override
  String get tutorialHelpIconTitle =>
      'Tippe auf „?“, um die Bedienung zu sehen';

  @override
  String get privacyPolicyTitle => 'Datenschutzerklärung';

  @override
  String get homeTutorialWelcomeTitle =>
      'Danke, dass Sie die App installiert haben';

  @override
  String get homeTutorialWelcomeBody =>
      'Mit dieser App sammeln Sie ganz einfach Material für Ihr Tagebuch, etwa Ihre Aktivitäten, Fotos und Notizen, und schreiben so mühelos Tagebuch.\n\nIm Folgenden erklären wir kurz die einzelnen Funktionen.';

  @override
  String get homeTutorialCreateTitle => 'Erstellen-Taste';

  @override
  String get homeTutorialCreateBody =>
      'Im Tab „Tagebuch“ öffnet sie die Tagebuch-Erstellung, im Tab „Notizen“ die Notiz-Erstellung.';

  @override
  String get homeTutorialDiaryTabTitle => 'Tab „Tagebuch“';

  @override
  String get homeTutorialDiaryTabBody =>
      'Hier erscheinen Ihre Tagebucheinträge.';

  @override
  String get homeTutorialMemoTabTitle => 'Tab „Notizen“';

  @override
  String get homeTutorialMemoTabBody =>
      'Halten Sie spontane Gedanken fest. Sie dienen auch als Material für Ihr Tagebuch.';

  @override
  String get homeCalendar => 'Kalender';

  @override
  String get homeTutorialCalendarBody => 'Sehen Sie Ihre Einträge im Kalender.';

  @override
  String get homeActivityHistory => 'Aktivitätsverlauf';

  @override
  String get homeTutorialHistoryBody =>
      'Sehen Sie Ihre Aktivitäten auf einer Karte und einer Zeitleiste.';

  @override
  String get homeMenu => 'Menü';

  @override
  String get homeTutorialMenuBody =>
      'Öffnet Bildschirme wie Einstellungen und Kontakt.';

  @override
  String get homeMap => 'Karte';

  @override
  String get homeTabDiary => 'Tagebuch';

  @override
  String get homeTabMemo => 'Notizen';

  @override
  String get homeNoDiaries =>
      'Noch keine Einträge\nMit der Taste unten rechts können Sie einen schreiben';

  @override
  String get homeNoDiariesThisMonth =>
      'Diesen Monat noch keine Einträge\nMit der Taste unten rechts können Sie einen schreiben';

  @override
  String get homeTrailMessage =>
      'Jeder Tag, den Sie festhalten,\nwird nach und nach zu Ihrer Spur';

  @override
  String homeMonthStart(String month) {
    return 'Beginn des $month';
  }

  @override
  String get homeCreateDiary => 'Tagebuch erstellen';

  @override
  String get homeWriteDiary => 'Tagebuch schreiben';

  @override
  String get homeAddMemo => 'Notiz hinzufügen';

  @override
  String get calendarTutorialBody =>
      'An Tagen mit Eintrag wird dessen Titel angezeigt.\nTippen Sie darauf, um die Einträge des Tages zu sehen.\nGibt es mehrere, wird die Anzahl angezeigt, z. B. „+1“.';

  @override
  String get commonBack => 'Zurück';

  @override
  String get calendarToday => 'Heute';

  @override
  String calendarDiariesOfDay(String date, int count) {
    return 'Einträge vom $date ($count)';
  }

  @override
  String calendarMoreCount(int count) {
    return '$count weitere';
  }

  @override
  String get commonEdit => 'Bearbeiten';

  @override
  String get commonDelete => 'Löschen';

  @override
  String get diaryWrittenByAi => 'Von der KI geschrieben';

  @override
  String get diaryWrittenByMe => 'Selbst geschrieben';

  @override
  String get diaryDeleteTitle => 'Diesen Eintrag löschen?';

  @override
  String get diaryDeleteMessage =>
      'Gelöschte Einträge können nicht wiederhergestellt werden.';

  @override
  String get commonSaveFailed => 'Speichern fehlgeschlagen';

  @override
  String get diaryUpdated => 'Eintrag aktualisiert';

  @override
  String get diaryEditTitle => 'Eintrag bearbeiten';

  @override
  String diaryOfDate(String date) {
    return 'Eintrag vom $date';
  }

  @override
  String get diaryTitleLabel => 'Titel';

  @override
  String get diaryBodyLabel => 'Text';

  @override
  String get diarySaveChanges => 'Änderungen speichern';

  @override
  String get memoEditTitle => 'Notiz bearbeiten';

  @override
  String get memoHint => 'Ein paar Worte zu heute oder zu Ihren Gefühlen';

  @override
  String get memoDateTimeLabel => 'Datum und Uhrzeit';

  @override
  String get commonChange => 'Ändern';

  @override
  String get commonSave => 'Speichern';

  @override
  String get memoAdd => 'Hinzufügen';

  @override
  String get memoEmpty =>
      'Noch keine Notizen\nMit der Taste unten rechts können Sie eine hinzufügen';

  @override
  String get memoSearchHint => 'Notizen durchsuchen';

  @override
  String get memoNoMatch => 'Keine passenden Notizen';

  @override
  String get memoEmptyThisMonth =>
      'Diesen Monat noch keine Notizen\nMit der Taste unten rechts können Sie eine hinzufügen';

  @override
  String get memoDeleteTitle => 'Diese Notiz löschen?';

  @override
  String get memoDeleteMessage =>
      'Gelöschte Notizen können nicht wiederhergestellt werden.';

  @override
  String get commonDeleteAction => 'Löschen';

  @override
  String get memoEditAction => 'Bearbeiten';

  @override
  String get inquiryCategoryBug => 'Fehler';

  @override
  String get inquiryCategoryRequest => 'Wunsch';

  @override
  String get inquiryCategoryOther => 'Sonstiges';

  @override
  String get inquirySent => 'Gesendet. Vielen Dank!';

  @override
  String get inquiryTooMany =>
      'Sie haben das Sendelimit erreicht. Bitte versuchen Sie es später erneut.';

  @override
  String get inquirySendFailed =>
      'Senden fehlgeschlagen. Prüfen Sie Ihre Verbindung und versuchen Sie es erneut.';

  @override
  String get inquiryTitle => 'Kontakt';

  @override
  String get inquiryLoadFailed => 'Nachrichten konnten nicht geladen werden';

  @override
  String get inquiryIntro =>
      'Senden Sie uns Fehlerberichte und Wünsche.\n\nIhre Nachrichten helfen uns, die App zu verbessern.\nAntworten erscheinen auf diesem Bildschirm (wenn Sie die App löschen, können Sie die Nachrichten nicht mehr sehen).\nDer Entwickler ist Japaner, daher antworten wir eventuell in einfachem Englisch oder auf Japanisch.';

  @override
  String get inquiryFromDeveloper => 'Antwort des Entwicklers';

  @override
  String get inquiryYou => 'Sie';

  @override
  String get inquiryHint => 'Nachricht eingeben';

  @override
  String get inquirySend => 'Senden';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsPointsGame => 'Punkte & Spiele';

  @override
  String get settingsPointsGameSubtitle =>
      'In Spielen gesammelte Punkte lassen sich gegen Tokens eintauschen';

  @override
  String get settingsXSection => 'X-Beiträge';

  @override
  String get settingsXPostList => 'X-Beiträge';

  @override
  String get settingsXPostListSubtitle =>
      'Gespeicherte Beiträge ansehen, löschen, bearbeiten oder Datum und Uhrzeit ändern';

  @override
  String get settingsXImport => 'X-Archiv importieren';

  @override
  String get settingsXImportSubtitle =>
      'Frühere Beiträge aus dem von X heruntergeladenen Archiv importieren';

  @override
  String get settingsXImported => 'Importierte X-Beiträge';

  @override
  String get settingsXImportedSubtitle =>
      'Importierte frühere Beiträge ansehen, löschen, bearbeiten oder Datum und Uhrzeit ändern';

  @override
  String get settingsXRecall =>
      'Benachrichtigungen zu früheren Beiträgen (Tweets)';

  @override
  String get settingsXRecallSubtitle =>
      'Täglich an importierte frühere Beiträge (Tweets) erinnert werden';

  @override
  String get settingsLocationPermission => 'Standortzugriff erlauben';

  @override
  String get settingsLocationPermissionSubtitle =>
      'Erforderlich, um den Aktivitätsverlauf aufzuzeichnen';

  @override
  String get settingsRecord => 'Aktivitätsverlauf aufzeichnen';

  @override
  String get settingsRecordSubtitle =>
      'Zeichnet Standort und Aktivitäten nur auf, solange dies aktiviert ist';

  @override
  String get settingsActivity =>
      'Fortbewegungsart aufzeichnen (körperliche Aktivität)';

  @override
  String get settingsActivitySubtitle =>
      'Zeichnet auf, ob Sie zu Fuß, mit dem Rad oder mit einem Fahrzeug unterwegs sind';

  @override
  String get settingsWidget =>
      'Schalter für den Aktivitätsverlauf auf dem Startbildschirm anzeigen';

  @override
  String get settingsWidgetShown => 'Wird auf dem Startbildschirm angezeigt';

  @override
  String get settingsWidgetSubtitle =>
      'Aufzeichnung direkt vom Startbildschirm ein- oder ausschalten';

  @override
  String get settingsHide => 'Ausblenden';

  @override
  String get settingsShow => 'Anzeigen';

  @override
  String get settingsSupport => 'Support';

  @override
  String get settingsNewReply => 'Sie haben eine neue Antwort';

  @override
  String get settingsInquirySubtitle => 'Fehlerberichte und Wünsche senden';

  @override
  String get settingsAdPrivacy => 'Datenschutz für Werbung';

  @override
  String get settingsAdPrivacySubtitle => 'Einwilligung für Werbung ändern';

  @override
  String get settingsPrivacySubtitle =>
      'Welche Daten wir erheben und wofür wir sie nutzen';

  @override
  String get settingsTutorialAgain => 'Anleitung erneut ansehen';

  @override
  String get settingsTutorialAgainSubtitle =>
      'Zeigt die Erklärungen der einzelnen Bildschirme erneut an';

  @override
  String settingsVersion(String version) {
    return 'Version $version';
  }

  @override
  String get settingsTutorialConfirmTitle => 'Anleitung\nerneut ansehen?';

  @override
  String get settingsTutorialConfirmMessage =>
      'Die Anleitung startet, wenn Sie zum Startbildschirm zurückkehren.\nDie Anleitungen anderer Bildschirme erscheinen ebenfalls erneut, wenn Sie sie öffnen.';

  @override
  String get settingsTutorialConfirmButton => 'Ansehen';

  @override
  String get settingsRecordFailed =>
      'Aufzeichnung konnte nicht gestartet werden. Bitte erlauben Sie den Standortzugriff.';

  @override
  String get settingsAllowInDeviceSettings =>
      'Bitte in den Geräteeinstellungen erlauben';

  @override
  String get settingsChangeInDeviceSettings =>
      'In den Geräteeinstellungen ändern';

  @override
  String get settingsLocationAllowHelp =>
      'Die Aufzeichnung kann nicht starten, weil der Standortzugriff nicht erlaubt ist. Öffnen Sie in den Geräteeinstellungen „Berechtigungen“ → „Standort“ und wählen Sie „Nur während der Nutzung der App zulassen“.\n\nMit dieser Option läuft die Aufzeichnung auch weiter, wenn Sie die App schließen.';

  @override
  String get settingsLocationRevokeHelp =>
      'Schalten Sie den Standortzugriff in den Geräteeinstellungen aus: „Berechtigungen“ → „Standort“ auf „Nicht zulassen“. Danach kann der Aktivitätsverlauf nicht mehr aufgezeichnet werden.';

  @override
  String get settingsLocationAllowHelpIos =>
      'Die Aufzeichnung ist nicht möglich, weil der Standortzugriff nicht erlaubt ist. Tippen Sie auf „Einstellungen öffnen“ und wählen Sie auf dem angezeigten Bildschirm unter „Standort“, dass der Zugriff beim Verwenden der App oder immer erlaubt ist.\n\nWenn Sie den Zugriff immer erlauben, läuft die Aufzeichnung auch weiter, nachdem die App vollständig beendet wurde.';

  @override
  String get settingsLocationRevokeHelpIos =>
      'Schalten Sie den Standortzugriff in den Einstellungen des Geräts aus. Tippen Sie auf „Einstellungen öffnen“ und wählen Sie auf dem angezeigten Bildschirm unter „Standort“, dass der Zugriff nicht erlaubt ist. Danach kann kein Aktivitätsverlauf aufgezeichnet werden.';

  @override
  String get commonClose => 'Schließen';

  @override
  String get settingsOpenSettings => 'Einstellungen öffnen';

  @override
  String get settingsActivityAllowHelp =>
      'Schalten Sie den Zugriff auf körperliche Aktivität in den Geräteeinstellungen ein: „Berechtigungen“ → „Körperliche Aktivität“ auf „Zulassen“.';

  @override
  String get settingsActivityRevokeHelp =>
      'Schalten Sie den Zugriff auf körperliche Aktivität in den Geräteeinstellungen aus: „Berechtigungen“ → „Körperliche Aktivität“ auf „Nicht zulassen“. Der Aktivitätsverlauf funktioniert weiterhin; die Fortbewegungsart wird dann anhand der Geschwindigkeit geschätzt.';

  @override
  String get settingsWidgetAddTitle =>
      'Bitte über den Startbildschirm hinzufügen';

  @override
  String get settingsWidgetAddHelp =>
      'Drücken Sie lange auf eine freie Stelle des Startbildschirms und fügen Sie aus der Widget-Liste die Taste „Aktivitätsverlauf“ dieser App hinzu.';

  @override
  String get settingsWidgetRemoveTitle => 'Bitte vom Startbildschirm entfernen';

  @override
  String get settingsWidgetRemoveHelp =>
      'Drücken Sie lange auf die Taste für den Aktivitätsverlauf auf dem Startbildschirm und wählen Sie „Entfernen“.';

  @override
  String get planAiUsage => 'KI-Nutzung';

  @override
  String get usageQuotaUsedUp =>
      'Ihr Kontingent für diesen Monat ist aufgebraucht. Es wird zu Beginn des nächsten Monats zurückgesetzt.';

  @override
  String get usageQuotaPointsHint =>
      'Sammeln Sie Punkte in Spielen und tauschen Sie sie auf der Punkteseite gegen Tokens ein, um weiterzumachen.';

  @override
  String get usageSeePoints => 'Punkte & Tokens ansehen';

  @override
  String get usageNotLoaded =>
      'Die Nutzung dieses Monats konnte nicht abgerufen werden';

  @override
  String get usageThisMonth => 'KI-Nutzung diesen Monat';

  @override
  String usageTokens(String used, String limit) {
    return '$used / $limit Tokens';
  }

  @override
  String usageResetsOn(String date) {
    return 'Zurückgesetzt am $date';
  }

  @override
  String usageExchangedTokens(String count) {
    return 'Gegen Punkte getauschte Tokens: noch $count';
  }

  @override
  String get usageExchangedTokensNote =>
      '(Werden verwendet, nachdem das kostenlose Monatskontingent aufgebraucht ist)';

  @override
  String get aiGeminiFeature =>
      'Ein schnelles Modell, das bei wenigen Fotos wenige Tokens verbraucht. Bei vielen Fotos verbraucht GPT unter Umständen weniger. Ist es vorübergehend nicht verfügbar, etwa bei hoher Auslastung, wartet die App kurz und versucht es automatisch erneut.';

  @override
  String get aiGeminiWriting =>
      'Bleibt meist nah an den Ereignissen im Tagebuch und ergänzt selten etwas, das dort nicht steht. Bei langen Zeiträumen kann der hintere Teil dem ursprünglichen Tagebuchtext ähneln.';

  @override
  String get aiGeminiData =>
      'Die gesendeten Tagebuchinhalte werden nicht zum Training von Googles Modellen verwendet (zur Missbrauchsprüfung können sie eine Zeit lang gespeichert werden).';

  @override
  String get aiGptFeature =>
      'Ein Modell von OpenAI. Eine KI eines anderen Unternehmens als Gemini, die auch anders schreibt. Bei vielen Fotos verbraucht es unter Umständen weniger Tokens als Gemini.';

  @override
  String get aiGptWriting =>
      'Schreibt in einem anderen Stil als Gemini. Kann eine Bemerkung hinzufügen, die nicht im Tagebuch steht – bitte vor dem Speichern prüfen.';

  @override
  String get aiGptData =>
      'Die gesendeten Tagebuchinhalte werden nicht zum Training von OpenAIs Modellen verwendet (zur Missbrauchsprüfung können sie bis zu 30 Tage gespeichert werden).';

  @override
  String aiModelWritesWith(String model) {
    return 'Schreibt mit $model';
  }

  @override
  String get aiDifferenceTitle => 'Gemini und GPT im Vergleich';

  @override
  String get aiSeePrivacyPolicy =>
      'Einzelheiten finden Sie in der Datenschutzerklärung';

  @override
  String get aiFeature => 'Merkmale';

  @override
  String get aiWritingStyle => 'Ergebnis';

  @override
  String get aiDataHandling => 'Umgang mit gesendeten Einträgen';

  @override
  String get aiChooseAi => 'Verwendete KI';

  @override
  String get aiSeeDifference => 'Vergleichen';

  @override
  String get aiBlockedGeneric =>
      'Ihre Auswahl enthält möglicherweise Inhalte, die nicht an die KI gesendet werden dürfen (z. B. Anleitungen zu illegalen oder gewalttätigen Handlungen). Bitte prüfen Sie Ihre Auswahl.';

  @override
  String aiBlockedIn(String sources) {
    return '$sources enthält möglicherweise Inhalte, die nicht an die KI gesendet werden dürfen (z. B. Anleitungen zu illegalen oder gewalttätigen Handlungen). Bitte prüfen Sie den Inhalt.';
  }

  @override
  String get aiBlockedJoin => ' und ';

  @override
  String get aiBlockedNote => '„Weitere Hinweise“';

  @override
  String get aiBlockedCustom => '„Schreibanweisungen“';

  @override
  String get aiBlockedMemos => '„Notizen“';

  @override
  String get aiBlockedPosts => 'die ausgewählten „X-Beiträge“';

  @override
  String get aiBlockedTimeline => 'der ausgewählte „Aktivitätsverlauf“';

  @override
  String get aiBlockedDiaries => 'der Inhalt der ausgewählten „Einträge“';

  @override
  String get aiBlockedMessage => 'die gesendete „Nachricht“';

  @override
  String get pointsTitle => 'Punkte & Spiele';

  @override
  String get pointsTutorialBody =>
      'Punkte, die Sie in Spielen sammeln, lassen sich gegen „Tokens“ tauschen, die die KI zum Schreiben Ihres Tagebuchs nutzt.\n\nAuf diesem Bildschirm können Sie die App mit Ihrem Konto verknüpfen.';

  @override
  String get pointsTutorialHelp =>
      'Details zu Punkten und Tokens finden Sie jederzeit über „?“ oben rechts.';

  @override
  String get pointsHowTo => 'So funktionieren Punkte und Tokens';

  @override
  String get pointsPlayGames => 'Spielen und Punkte sammeln';

  @override
  String get pointsNeedAccount => 'Zum Punktesammeln brauchen Sie ein Konto.';

  @override
  String get pointsExchangeInfo =>
      'Punkte lassen sich gegen „Tokens“ tauschen, die die KI zum Schreiben Ihres Tagebuchs nutzt.';

  @override
  String get pointsEarnByPlaying => 'Punkte sammeln Sie durch Spielen.';

  @override
  String get pointsOpenFailed => 'Seite konnte nicht geöffnet werden';

  @override
  String get pointsLinked => 'Mit Ihrem Konto verknüpft';

  @override
  String get pointsBalanceNotLoaded =>
      'Token-Guthaben konnte nicht abgerufen werden';

  @override
  String pointsBalance(String count) {
    return 'Token-Guthaben: $count';
  }

  @override
  String get pointsExchange => 'Punkte eintauschen';

  @override
  String get pointsUnlinkDevice => 'Dieses Gerät trennen';

  @override
  String get pointsUnlinkTitle => 'Verknüpfung aufheben?';

  @override
  String get pointsUnlinkMessage =>
      'Dieses Gerät kann die Tokens Ihres Kontos dann nicht mehr verwenden. Ihr Token-Guthaben bleibt im Konto. Das Gerät verschwindet auch aus der Geräteliste auf der Punkteseite.';

  @override
  String get pointsCancelAction => 'Abbrechen';

  @override
  String get pointsUnlinkConfirm => 'Trennen';

  @override
  String get pointsLinkAccount => 'Mit Konto verknüpfen';

  @override
  String get pointsCodeExpired =>
      'Der Code ist abgelaufen. Bitte erstellen Sie einen neuen.';

  @override
  String get pointsCodeFailed =>
      'Code konnte nicht erstellt werden. Prüfen Sie Ihre Verbindung und versuchen Sie es erneut.';

  @override
  String get pointsStep1 =>
      'Erstellen Sie mit der Taste unten einen 6-stelligen Code';

  @override
  String get pointsStep2 =>
      'Melden Sie sich auf der Punkteseite an (erstellen Sie ggf. ein Konto) und geben Sie den Code ein';

  @override
  String get pointsStep3 =>
      'Prüfen Sie auf dem Bestätigungsbildschirm, dass es dieses Gerät ist, und verknüpfen Sie es';

  @override
  String get pointsGetCode => 'Code erstellen';

  @override
  String get pointsOpenPage => 'Punkteseite öffnen';

  @override
  String get pointsEnterCode =>
      'Melden Sie sich auf der Punkteseite an und geben Sie diesen Code ein.';

  @override
  String get pointsCopyCode => 'Code kopieren';

  @override
  String get pointsCodeValid => 'Der Code ist 10 Minuten gültig. ';

  @override
  String get pointsCodeNote =>
      'Nach der Verknüpfung wechselt dieser Bildschirm automatisch. Geben Sie niemals einen Code ein, den Sie nicht selbst erstellt haben.';

  @override
  String get pointsOpenAndLink => 'Punkteseite öffnen und verknüpfen';

  @override
  String pointsCodeSemantics(String digits) {
    return 'Code $digits';
  }

  @override
  String get guideStep1Title => 'Auf der Punkteseite ein Konto erstellen';

  @override
  String get guideStep1Body =>
      'Tippen Sie auf „Punkteseite öffnen“.\nErstellen Sie dort ein Konto.';

  @override
  String get guideStep2Title => 'In Spielen Punkte sammeln';

  @override
  String get guideStep2Body =>
      'Spielen Sie Spiele des Entwicklers dieser App mit demselben Konto, um Punkte zu sammeln.\nDie Spieleliste finden Sie auf der Punkteseite.';

  @override
  String get guideStep3Title => 'Punkte gegen Tokens tauschen';

  @override
  String get guideStep3Body =>
      'Punkte können Sie auf der Punkteseite gegen Tokens tauschen.';

  @override
  String get guideStep4Title => 'In der App einen Code erstellen';

  @override
  String get guideStep4Body =>
      'Tippen Sie im Bildschirm „Punkte & Spiele“ dieser App auf „Code erstellen“, um einen 6-stelligen Code anzuzeigen.\nDer Code ist 10 Minuten gültig.';

  @override
  String get guideStep5Title => 'Code auf der Punkteseite eingeben';

  @override
  String get guideStep5Body =>
      'Melden Sie sich auf der Punkteseite an und geben Sie den Code ein, um diese App mit Ihrem Konto zu verknüpfen.';

  @override
  String get guideStep6Title => 'Ihre Tokens sind verfügbar';

  @override
  String get guideStep6Body =>
      'Nach der Verknüpfung wird hier Ihr Token-Guthaben angezeigt.';

  @override
  String get guideIntro =>
      'Durch Spielen sammeln Sie Punkte.\nPunkte lassen sich gegen „Tokens“ tauschen, die die KI zum Schreiben Ihres Tagebuchs nutzt.\nZum Punktesammeln brauchen Sie ein Konto.';

  @override
  String get shareSaved => 'Gespeichert';

  @override
  String get sharePickDateTime => 'Bitte Datum und Uhrzeit wählen';

  @override
  String get shareConfirmTitle => 'Beitrag prüfen';

  @override
  String get shareText => 'Text';

  @override
  String get shareTextUnavailable => '(Konnte nicht abgerufen werden)';

  @override
  String get sharePickDateTimeButton => 'Datum und Uhrzeit wählen';

  @override
  String get shareEditTitle => 'Beitrag bearbeiten';

  @override
  String get sharePostContent => 'Beitragstext';

  @override
  String get shareDate => 'Datum';

  @override
  String get shareTime => 'Uhrzeit';

  @override
  String get commonSaveAction => 'Speichern';

  @override
  String get shareNoFuture => 'Ein Zeitpunkt in der Zukunft ist nicht möglich';

  @override
  String get commonCouldNotSave => 'Konnte nicht gespeichert werden';

  @override
  String get commonCouldNotDelete => 'Konnte nicht gelöscht werden';

  @override
  String get shareListTutorialBody =>
      'Hier sehen Sie Beiträge, die Sie aus X geteilt und gespeichert haben.\n\nSie können sie auch bearbeiten, Datum und Uhrzeit ändern oder löschen.';

  @override
  String get shareListTutorialHelp =>
      'Wie Sie aus X teilen, sehen Sie jederzeit über „?“ oben rechts.';

  @override
  String get shareHowTo => 'So teilen Sie aus X';

  @override
  String get shareLoadFailed => 'Beiträge konnten nicht geladen werden';

  @override
  String get shareEmpty => 'Keine gespeicherten X-Beiträge';

  @override
  String get shareNoText => '(Kein Text)';

  @override
  String get shareDeleted => 'Beitrag gelöscht';

  @override
  String get shareDeleteTitle => 'Diesen Beitrag löschen?';

  @override
  String get shareGuide1Title =>
      'Öffnen Sie in der X-App den Beitrag, den Sie speichern möchten';

  @override
  String get shareGuide1Body =>
      'Zeigen Sie in der X-App den Beitrag an, den Sie fürs Tagebuch nutzen möchten.';

  @override
  String get shareGuide2Title => 'Tippen Sie beim Beitrag auf „Teilen“';

  @override
  String get shareGuide2Body =>
      'Tippen Sie unter dem Beitrag auf die Taste ganz rechts, die so aussieht.';

  @override
  String get shareGuide3Title => 'Wählen Sie diese App in der Teilen-Liste';

  @override
  String shareGuide3Body(String appName) {
    return 'Wählen Sie „$appName“ in der Teilen-Liste.\nWenn Sie die App nicht finden, erweitern Sie die Liste z. B. über „Mehr“.';
  }

  @override
  String get shareGuide4Title => 'Beitrag prüfen';

  @override
  String get shareGuide4Body =>
      'Diese App öffnet sich und zeigt „Beitrag prüfen“.\nPrüfen Sie, ob der Text stimmt.';

  @override
  String get shareGuide5Title => 'Datum und Uhrzeit wählen';

  @override
  String get shareGuide5Body =>
      'Tippen Sie auf „Datum und Uhrzeit wählen“ und legen Sie fest, wann der Beitrag gespeichert wird.\nBeim Tagebuchschreiben wird er als Beitrag dieses Zeitpunkts verwendet.';

  @override
  String get shareGuide6Title => 'Zum Speichern auf OK tippen';

  @override
  String get shareGuide6Body =>
      'Gespeicherte Beiträge erscheinen auf diesem Bildschirm „X-Beiträge“.\nHier können Sie sie löschen, bearbeiten oder Datum und Uhrzeit ändern.';

  @override
  String get shareGuideIntro =>
      'Speichern Sie X-Beiträge in dieser App und nutzen Sie sie als Material für Ihr Tagebuch.';

  @override
  String tlDurationHm(int hours, int minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String tlDurationM(int minutes) {
    return '$minutes Min.';
  }

  @override
  String get tlUnknownPlace => 'Ortsname konnte nicht abgerufen werden';

  @override
  String tlEstimated(String name) {
    return '$name (geschätzt)';
  }

  @override
  String tlSearchFailed(String name) {
    return '$name (Verbindung fehlgeschlagen)';
  }

  @override
  String tlNotFound(String name) {
    return '$name (nicht gefunden; Sie können ihn auch selbst eintragen)';
  }

  @override
  String get tlMove => 'Fortbewegung';

  @override
  String tlMoveBy(String mode) {
    return 'Fortbewegung: $mode';
  }

  @override
  String tlMoveByEstimated(String mode) {
    return 'Fortbewegung: $mode (geschätzt)';
  }

  @override
  String tlAbout(String distance) {
    return 'etwa $distance';
  }

  @override
  String get tlRecordingOff => 'Aufzeichnung aus';

  @override
  String get transportWalk => 'zu Fuß';

  @override
  String get transportBicycle => 'Fahrrad';

  @override
  String get transportVehicle => 'Fahrzeug';

  @override
  String get transportCar => 'Auto';

  @override
  String get transportBus => 'Bus';

  @override
  String get transportTrain => 'Zug';

  @override
  String get transportOther => 'Sonstiges';

  @override
  String get permLater => 'Später';

  @override
  String get activityPermTitle => 'Zugriff auf körperliche Aktivität';

  @override
  String get activityPermBody =>
      'Um automatisch aufzuzeichnen, wie Sie unterwegs sind (zu Fuß, mit dem Rad, mit einem Fahrzeug usw.), nutzt die App die Informationen zur „körperlichen Aktivität“ Ihres Geräts.\n\nBitte wählen Sie in der folgenden Abfrage „Zulassen“.\n\nDer Aktivitätsverlauf funktioniert auch ohne diese Berechtigung. Die Fortbewegungsart wird dann anhand der Geschwindigkeit geschätzt.';

  @override
  String get locationPermTitle => 'Zur Nutzung des Standorts';

  @override
  String get locationPermBody =>
      'Solange „Aktivitätsverlauf aufzeichnen“ aktiviert ist, ermittelt die App Ihren Standort im Hintergrund, auch wenn die App geschlossen ist.\n\nDer Standort wird verwendet, um aufzuzeichnen, wo Sie sich aufgehalten haben und wie Sie sich bewegt haben (Aktivitätsverlauf), und wird auf Ihrem Gerät gespeichert. Den Verlauf können Sie als Material verwenden, wenn die KI Ihr Tagebuch schreibt.\n\nDer Verlauf wird nur an den KI-Dienst gesendet, wenn Sie ihn als Material auswählen und die KI Ihr Tagebuch schreiben lassen. Ohne Auswahl wird nichts gesendet.\n\nWährend der Aufzeichnung zeigt eine Benachrichtigung „Standort wird aufgezeichnet“. Sie können dies jederzeit in den Einstellungen ausschalten.\n\nBitte erlauben Sie in der folgenden Abfrage den Standortzugriff.\n• Mit „Während der Nutzung der App“ läuft die Aufzeichnung auch nach dem Schließen der App weiter.\n• Wenn Ihr Standort nicht ermittelt werden soll, während die App nicht geöffnet ist, wählen Sie „Nur dieses Mal“ (die Aufzeichnung stoppt beim Schließen der App).';

  @override
  String get locationPermBodyIos =>
      'Solange Sie den Standortzugriff erlauben, ermittelt die App Ihren Standort im Hintergrund, auch wenn die App geschlossen ist.\n\nDer Standort wird verwendet, um aufzuzeichnen, wo Sie sich aufgehalten haben und wie Sie sich bewegt haben (Aktivitätsverlauf), und wird auf Ihrem Gerät gespeichert. Den Verlauf können Sie als Material verwenden, wenn die KI Ihr Tagebuch schreibt.\n\nDer Verlauf wird nur an den KI-Dienst gesendet, wenn Sie ihn als Material auswählen und die KI Ihr Tagebuch schreiben lassen. Ohne Auswahl wird nichts gesendet.\n\nWährend der Aufzeichnung zeigt ein Symbol oben auf dem Bildschirm, dass Ihr Standort verwendet wird. Um die Aufzeichnung zu beenden, erlauben Sie dieser App in den Einstellungen Ihres Geräts keinen Standortzugriff mehr.\n\nBitte erlauben Sie in der folgenden Abfrage den Standortzugriff.\n• Mit „Beim Verwenden der App erlauben“ läuft die Aufzeichnung auch nach dem Schließen der App weiter.\n• Danach werden Sie eventuell gefragt, ob Sie zu „Immer erlauben“ wechseln möchten. Mit „Immer erlauben“ läuft die Aufzeichnung auch weiter, nachdem die App vollständig beendet wurde.\n• Wenn Ihr Standort nicht ermittelt werden soll, während die App nicht geöffnet ist, wählen Sie „Einmal erlauben“ (die Aufzeichnung stoppt beim Schließen der App).';

  @override
  String get permAgreeContinue => 'Zustimmen und fortfahren';

  @override
  String get recordStartTitle => 'Aktivitätsverlauf aufzeichnen?';

  @override
  String get recordStartBody =>
      'Wenn aktiviert, wird aufgezeichnet, wo Sie sich aufgehalten und wie Sie sich bewegt haben (Aktivitätsverlauf), und auf Ihrem Gerät gespeichert. Die Aufzeichnung läuft auch bei geschlossener App weiter (wenn Sie beim Zulassen „Während der Nutzung der App“ gewählt haben).\n\nWährend der Aufzeichnung zeigt eine Benachrichtigung „Standort wird aufgezeichnet“. Sie können dies jederzeit unter „Aktivitätsverlauf aufzeichnen“ in den Einstellungen ausschalten.\n\nMit „Später“ wird nichts aufgezeichnet. Sie können es jederzeit in den Einstellungen einschalten.';

  @override
  String get recordTurnOn => 'Aufzeichnung einschalten';

  @override
  String get notifRecording => 'Standort wird aufgezeichnet';

  @override
  String placeFloor(String floors) {
    return '$floors. OG';
  }

  @override
  String placeBasement(String floors) {
    return '$floors. UG';
  }

  @override
  String get placeCatStation => 'Bahnhof';

  @override
  String get placeCatCafe => 'Café';

  @override
  String get placeCatRestaurant => 'Restaurant';

  @override
  String get placeCatFastFood => 'Schnellimbiss';

  @override
  String get placeCatBar => 'Bar';

  @override
  String get placeCatPub => 'Kneipe';

  @override
  String get placeCatConvenience => 'Späti';

  @override
  String get placeCatSupermarket => 'Supermarkt';

  @override
  String get placeCatDepartmentStore => 'Kaufhaus';

  @override
  String get placeCatMall => 'Einkaufszentrum';

  @override
  String get placeCatBakery => 'Bäckerei';

  @override
  String get placeCatBooks => 'Buchhandlung';

  @override
  String get placeCatClothes => 'Bekleidungsgeschäft';

  @override
  String get placeCatHairdresser => 'Friseur';

  @override
  String get placeCatChemist => 'Drogerie';

  @override
  String get placeCatPharmacy => 'Apotheke';

  @override
  String get placeCatHospital => 'Krankenhaus';

  @override
  String get placeCatClinic => 'Arztpraxis';

  @override
  String get placeCatDentist => 'Zahnarzt';

  @override
  String get placeCatSchool => 'Schule';

  @override
  String get placeCatUniversity => 'Universität';

  @override
  String get placeCatLibrary => 'Bibliothek';

  @override
  String get placeCatBank => 'Bank';

  @override
  String get placeCatPostOffice => 'Post';

  @override
  String get placeCatCinema => 'Kino';

  @override
  String get placeCatWorship => 'Gotteshaus';

  @override
  String get placeCatFuel => 'Tankstelle';

  @override
  String get placeCatHotel => 'Hotel';

  @override
  String get placeCatMuseum => 'Museum';

  @override
  String get placeCatAttraction => 'Sehenswürdigkeit';

  @override
  String get placeCatPark => 'Park';

  @override
  String get placeCatGym => 'Fitnessstudio';

  @override
  String get placeCatSports => 'Sportzentrum';

  @override
  String get placeCatShop => 'Geschäft';

  @override
  String get placeCatOffice => 'Büro';

  @override
  String get mapWidgetAskTitle => 'Taste auf dem Startbildschirm anzeigen?';

  @override
  String get mapWidgetAskBody =>
      'Sie können auf dem Startbildschirm eine Taste zum Ein- und Ausschalten der Aufzeichnung anzeigen.\nDamit schalten Sie sofort um.\n\nSie können sie auch später in den Einstellungen hinzufügen.';

  @override
  String get mapDontShow => 'Nicht anzeigen';

  @override
  String get mapTutorialBody =>
      'Die Karte zeigt Ihren aktuellen Standort und Ihre Route am gewählten Tag.\n* Zum Aufzeichnen des Aktivitätsverlaufs ist der Standortzugriff erforderlich.';

  @override
  String get mapTimeline => 'Zeitleiste';

  @override
  String get mapTimelineTutorialBody =>
      'Hier werden die Aufenthalte und Wege des Tages aufgelistet.\nDer Verlauf ist nicht immer genau, daher können Sie Ortsnamen und Fortbewegungsart mit der Stift-Taste korrigieren.\nDiese Zeitleiste können Sie verwenden, wenn die KI Ihr Tagebuch schreibt.';

  @override
  String mapStayNumber(int number) {
    return 'Aufenthalt $number';
  }

  @override
  String get mapNoHistory => 'Kein Aktivitätsverlauf für diesen Tag';

  @override
  String get mapDeleteStayTitle => 'Diesen Aufenthalt löschen?';

  @override
  String get mapDeleteMoveTitle => 'Diesen Weg löschen?';

  @override
  String get mapDeleteMessage =>
      'Die Standortdaten dieses Zeitraums werden ebenfalls vom Gerät gelöscht. Das kann nicht rückgängig gemacht werden.';

  @override
  String get mapEditTransport => 'Fortbewegungsart bearbeiten';

  @override
  String get mapEditPlace => 'Ort bearbeiten';

  @override
  String get mapPlacesLoading =>
      'Besuchte Orte werden abgerufen. Bitte warten.';

  @override
  String get mapChoosePlace => 'Besuchten Ort wählen';

  @override
  String get mapNotInList => 'Nicht in der Liste';

  @override
  String mapKeepName(String name) {
    return '„$name“ beibehalten';
  }

  @override
  String get mapEnterManually => 'Selbst eingeben';

  @override
  String get mapResetAuto => 'Zurück zu automatisch';

  @override
  String get mapOsmCredit => 'Ortsdaten: © OpenStreetMap contributors';

  @override
  String get mapConnectionFailed => 'Verbindung fehlgeschlagen';

  @override
  String get mapPlacesFailedBody =>
      'Besuchte Orte konnten nicht abgerufen werden.\nBitte versuchen Sie es mit Internetverbindung erneut.';

  @override
  String get mapRetry => 'Erneut abrufen';

  @override
  String get mapRegisterTitle => 'Diesen Ort eintragen?';

  @override
  String mapRegisterRenameBody(String name) {
    return 'Wenn Sie ihn eintragen, wird der gespeicherte Name zu „$name“.\nSonst heißt nur dieser Aufenthalt „$name“.';
  }

  @override
  String mapRegisterNewBody(String name) {
    return 'Ab jetzt wird bei jedem Besuch dieses Ortes „$name“ angezeigt.\nSonst heißt nur dieser Aufenthalt „$name“, und beim nächsten Mal wird der Ort neu ermittelt.';
  }

  @override
  String get commonNo => 'Nein';

  @override
  String get commonYes => 'Ja';

  @override
  String get mapChooseTransport => 'Fortbewegungsart wählen';

  @override
  String get mapWriteOwnText => 'Eigene Beschreibung schreiben';

  @override
  String get mapTransportExample => 'z. B. Mit Annas Auto gefahren';

  @override
  String get mapResetEstimate => 'Zurück zur automatischen Schätzung';

  @override
  String get mapEditMoveText => 'Wegbeschreibung bearbeiten';

  @override
  String get mapEditPlaceName => 'Ortsnamen bearbeiten';

  @override
  String get mapPlaceExample => 'z. B. Zuhause, Café Blau';

  @override
  String get mapPreviousDay => 'Vorheriger Tag';

  @override
  String get mapNextDay => 'Nächster Tag';

  @override
  String get mapPlacesFetching => 'Besuchte Orte werden abgerufen…';

  @override
  String get mapSomePlacesFailed =>
      'Einige besuchte Orte konnten nicht abgerufen werden';

  @override
  String get xRecallNotifTitle => 'Ihre früheren Beiträge (Tweets)';

  @override
  String get xRecallNotifBody =>
      'Das haben Sie früher gepostet (getwittert). Tippen Sie zum Ansehen.';

  @override
  String get xRecallChannel => 'Frühere Beiträge (Tweets)';

  @override
  String get xFilterYear => 'Jahr';

  @override
  String get xFilterMonth => 'Monat';

  @override
  String get xFilterDay => 'Tag';

  @override
  String get xFilterAll => 'Alle';

  @override
  String xDayNumber(int day) {
    return '$day.';
  }

  @override
  String get xSearchHint => 'Beiträge durchsuchen';

  @override
  String get xGuide1Title => 'Archiv bei X anfordern';

  @override
  String get xGuide1Body =>
      'Öffnen Sie bei X „Einstellungen und Datenschutz“ → „Dein Account“ → „Archiv deiner Daten herunterladen“.\nBestätigen Sie Ihre Identität und fordern Sie das Archiv an.';

  @override
  String get xGuide2Title => 'Warten, bis es bereit ist';

  @override
  String get xGuide2Body =>
      'Die Vorbereitung kann einen Tag oder länger dauern.\nX benachrichtigt Sie oder schickt eine E-Mail, sobald es bereit ist.';

  @override
  String get xGuide3Title => 'Archiv herunterladen';

  @override
  String get xGuide3Body =>
      'Laden Sie das Archiv (eine ZIP-Datei) auf demselben Bildschirm herunter.\nBei vielen Beiträgen kann die Datei groß sein. Achten Sie auf Datenvolumen und freien Speicher.';

  @override
  String get xGuide4Title => 'Nur tweets.js aus der ZIP-Datei entpacken';

  @override
  String get xGuide4Body =>
      'Öffnen Sie die ZIP-Datei z. B. mit der Dateien-App und entpacken Sie nur „tweets.js“ aus dem Ordner „data“.\nAndere Dateien werden nicht verwendet. Alles zu entpacken kann lange dauern, daher empfehlen wir, nur „tweets.js“ zu entpacken.';

  @override
  String get xGuide5Title => 'tweets.js in dieser App auswählen';

  @override
  String get xGuide5Body =>
      'Tippen Sie im Bildschirm „X-Archiv importieren“ auf „tweets.js auswählen“ und wählen Sie die entpackte „tweets.js“.';

  @override
  String get xGuide6Title => 'Jahre zum Importieren wählen';

  @override
  String get xGuide6Body =>
      'Die Anzahl der gefundenen Beiträge wird pro Jahr angezeigt.\nWählen Sie die Jahre und tippen Sie auf „Importieren“.\nDerselbe Beitrag wird auch bei erneutem Import nicht doppelt angelegt.';

  @override
  String get xGuideTitle => 'So importieren Sie Ihr Archiv';

  @override
  String get xGuideIntro =>
      'Bei X können Sie eine Datei (Archiv) mit Ihren früheren Beiträgen herunterladen.\nImportieren Sie sie in diese App, um frühere Beiträge als Tagebuchmaterial zu nutzen.';

  @override
  String get xGuideNote =>
      'Bildschirmnamen und Schritte bei X können sich ändern.';

  @override
  String get xImportTutorialBody =>
      'Importieren Sie die von X heruntergeladene Datei mit Ihren früheren Beiträgen (Tweets) in diese App.\n\nImportierte Beiträge dienen als Tagebuchmaterial und für tägliche Benachrichtigungen.';

  @override
  String get xImportTutorialHelp =>
      'Wie Sie Ihr Archiv importieren, sehen Sie jederzeit über „?“ oben rechts.';

  @override
  String get xNoPostsFound =>
      'Keine Beiträge gefunden. Bitte wählen Sie tweets.js.';

  @override
  String get xBadFormat =>
      'Das ist keine tweets.js-Datei. Bitte prüfen Sie die Datei.';

  @override
  String xReadFailed(String error) {
    return 'Datei konnte nicht gelesen werden: $error';
  }

  @override
  String xImported(int added, int skipped, String date) {
    return '$added Beiträge importiert (übersprungen, da bereits vorhanden: $skipped)\nTagebuchzeiträume können ab $date gewählt werden';
  }

  @override
  String xImportFailed(String error) {
    return 'Import fehlgeschlagen: $error';
  }

  @override
  String get xChooseIn => 'Wählen Sie im von X heruntergeladenen Archiv ';

  @override
  String get xChooseAfter => ' aus.';

  @override
  String get xChooseFile => 'tweets.js auswählen';

  @override
  String get xSeeHowTo => 'So wird importiert';

  @override
  String get xLoadingLarge => 'Wird geladen … (große Dateien dauern länger)';

  @override
  String xFoundPosts(int count) {
    return '$count Beiträge gefunden. Wählen Sie die Jahre zum Importieren.';
  }

  @override
  String xCount(int count) {
    return '$count';
  }

  @override
  String xImportCount(int count) {
    return '$count Beiträge importieren';
  }

  @override
  String xProgress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get xDeletePostTitle => 'Diesen Beitrag löschen?';

  @override
  String get xDeletePostBody =>
      'Nur die in die App importierte Kopie wird gelöscht. Ihr Beitrag bei X bleibt.';

  @override
  String get xPost => 'Beitrag';

  @override
  String get xNoText => '(Kein Text)';

  @override
  String get xPhotoCandidates =>
      'Die Fotos sind Vorschläge anhand von Datum und Uhrzeit des Beitrags. Falls sie nicht passen, können Sie neu wählen.';

  @override
  String get xPhotosChosen => 'Das sind die von Ihnen gewählten Fotos.';

  @override
  String get xResetPhotos => 'Zurück zu automatischen Vorschlägen';

  @override
  String get xReply => 'Antwort';

  @override
  String xReplyTo(String name) {
    return 'Antwort an @$name';
  }

  @override
  String get xRetweet => 'Repost';

  @override
  String get xQuote => 'Zitat';

  @override
  String xImages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bilder',
      one: '1 Bild',
    );
    return '$_temp0';
  }

  @override
  String get xHasVideo => 'Mit Video';

  @override
  String get xDeleteAllTitle => 'Alle importierten Beiträge löschen?';

  @override
  String get xDeleteAllBody =>
      'Nur die in die App importierten Kopien werden gelöscht. Ihre Beiträge bei X und die Archivdatei bleiben.';

  @override
  String get xDeleteAllConfirm => 'Löschen';

  @override
  String get xDeleteAll => 'Alle löschen';

  @override
  String get xCountUnit => '';

  @override
  String get xNoImported => 'Keine importierten Beiträge';

  @override
  String get xNoMatch => 'Keine passenden Beiträge';

  @override
  String get xRecallEmpty =>
      'Keine Beiträge (Tweets) zum Anzeigen\nImportieren Sie sie über „X-Archiv importieren“ in den Einstellungen';

  @override
  String get xRecallNoSameDay =>
      'Keine Beiträge (Tweets) vom selben Datum gefunden';

  @override
  String get xYearsAgoUnit => 'J';

  @override
  String xYearsAgoToday(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'Heute vor $years Jahren',
      one: 'Heute vor 1 Jahr',
    );
    return '$_temp0';
  }

  @override
  String get xRecallMore => 'Weitere Beiträge';

  @override
  String get xRecallRandom =>
      'Zufällig aus Ihren früheren Beiträgen ausgewählt';

  @override
  String get xRecallSettingsIntro =>
      'Erhalten Sie täglich eine Benachrichtigung zu Beiträgen (Tweets) aus Ihrem X-Archiv.\nTippen Sie darauf, um Ihre Beiträge von heute vor 1 Jahr, 2 Jahren … und einige zufällige Beiträge zu sehen.';

  @override
  String get xRecallNotImported =>
      'Benachrichtigungen sind nicht verfügbar, da Sie Ihr X-Archiv noch nicht importiert haben.\nNach dem Import können Sie die tägliche Benachrichtigung einschalten.';

  @override
  String get xNotifyDaily => 'Täglich benachrichtigen';

  @override
  String get xNeedImport => 'Verfügbar nach dem Import Ihres X-Archivs';

  @override
  String get xNotifyTime => 'Uhrzeit der Benachrichtigung';

  @override
  String get xNotifNotReady =>
      'Benachrichtigungen sind nicht bereit. Bitte öffnen Sie die App erneut und versuchen Sie es noch einmal.';

  @override
  String get xNotifDenied =>
      'Benachrichtigungen sind nicht erlaubt. Bitte erlauben Sie sie in den Geräteeinstellungen.';

  @override
  String get xNotifFailed =>
      'Benachrichtigung konnte nicht eingerichtet werden. Bitte erneut versuchen.';

  @override
  String get dcDiaryDate => 'Datum des Eintrags';

  @override
  String get dcDiaryDateBody => 'Wählen Sie das Datum des Eintrags.';

  @override
  String get dcPeriod => 'Zeitraum';

  @override
  String get dcPeriodBody => 'Wählen Sie, welcher Zeitraum ins Tagebuch soll.';

  @override
  String get dcModelTitle => 'Verwendete KI';

  @override
  String get dcModelBody =>
      'Wählen Sie die KI, die Ihr Tagebuch schreibt.\nTippen Sie auf „Vergleichen“ für Details.';

  @override
  String get dcUsageTitle => 'Token-Nutzung';

  @override
  String get dcUsageBody =>
      'Zeigt die Nutzung dieses Monats und Ihr Limit.\nIst das kostenlose Monatskontingent aufgebraucht, finden Sie unter „Punkte & Spiele“ in den Einstellungen, wie es weitergeht.';

  @override
  String get dcPhotos => 'Fotos';

  @override
  String get dcPhotosBody =>
      'Wählen Sie Fotos für die KI. Sie schreibt Ihr Tagebuch auf dieser Grundlage.\nDie gewählten Fotos werden an den KI-Dienst gesendet.\nWählen Sie keine Fotos mit persönlichen Daten wie Adressen oder Dokumenten.\nEinzelheiten finden Sie in der Datenschutzerklärung.';

  @override
  String get dcSourcesTitle => 'X-Beiträge, Notizen und Aktivitätsverlauf';

  @override
  String get dcSourcesBody =>
      'Wählen Sie die Daten, die die KI zum Schreiben erhält.\nIhre Auswahl wird an den KI-Dienst gesendet.\nDer Aktivitätsverlauf enthält Ortsangaben, etwa Ihr Zuhause.\nWählen Sie nichts mit persönlichen Daten.';

  @override
  String get dcStyle => 'Schreibstil';

  @override
  String get dcStyleBody =>
      'Wählen Sie, wie die KI Ihr Tagebuch schreibt.\nNeben Blogstil oder Stichpunkten können Sie auch eigene Vorgaben machen.';

  @override
  String get dcLengthTitle => 'Ungefähre Länge';

  @override
  String get dcLengthBody =>
      'Sie können eine ungefähre Länge angeben. Sie können es auch leer lassen.';

  @override
  String get dcNoteTitle => 'Weitere Hinweise an die KI';

  @override
  String get dcNoteBody =>
      'Sie können der KI mehr über den Tag oder Ihre Wünsche zum Stil mitteilen.';

  @override
  String get dcGenerateTitle => 'Von der KI schreiben lassen';

  @override
  String get dcGenerateBody =>
      'Die KI beginnt mit dem Schreiben.\nÜbersteigen die geschätzten Tokens Ihre verbleibenden Tokens, ist das nicht möglich.';

  @override
  String dcWriteWith(String model) {
    return 'Mit $model schreiben';
  }

  @override
  String get dcWhichDay => 'Welcher Tag?';

  @override
  String get dcMaterials => 'Material';

  @override
  String get dcMaterialsNote => 'Nur nutzbares Material wird verwendet';

  @override
  String get dcNoPosts => 'Keine Beiträge an diesem Tag';

  @override
  String get dcMemos => 'Notizen';

  @override
  String get dcNoMemos => 'Keine Notizen an diesem Tag';

  @override
  String dcAddressCount(int count) {
    return 'Adresse mitsenden: $count';
  }

  @override
  String get dcCustomLabel => 'Wie es geschrieben werden soll';

  @override
  String get dcCustomHint =>
      'z. B. Schwerpunkt auf dem Essen, höflicher Ton, etwa 120 Wörter';

  @override
  String dcNoteLabel(String model) {
    return 'Weitere Hinweise an $model';
  }

  @override
  String get dcNoteHint =>
      'z. B. Schwerpunkt auf der Freude. Mit Inhaltsverzeichnis';

  @override
  String dcGenerateWith(String model) {
    return '$model das Tagebuch schreiben lassen';
  }

  @override
  String dcEstimate(String estimate, String remaining) {
    return 'Geschätzte Tokens: etwa $estimate (noch $remaining)';
  }

  @override
  String get commonLoading => 'Wird geladen …';

  @override
  String dcSelectedOf(int total, int selected) {
    return '$selected von $total ausgewählt';
  }

  @override
  String get dcWriteSelfTitle => 'Selbst schreiben';

  @override
  String get dcWriteSelfBody =>
      'Datum wählen, Titel und Text schreiben, Fotos hinzufügen und speichern.';

  @override
  String get dcAiTitle => 'Tagebuch von der KI schreiben lassen';

  @override
  String get dcAiBody =>
      'Öffnet den Bildschirm, auf dem die KI Ihr Tagebuch schreibt. Wählen Sie Aktivitätsverlauf, Fotos, X-Beiträge, Notizen usw., und die KI schreibt den Eintrag.';

  @override
  String get dcReviewTitle => 'Rückblick erstellen';

  @override
  String get dcReviewBody =>
      'Öffnet den Rückblick-Bildschirm. Erstellen Sie aus mehreren Einträgen einen Rückblick, etwa im Blogstil oder als Ereignisliste.';

  @override
  String get dcCreateTitle => 'Tagebuch erstellen';

  @override
  String get dcTitleHint => 'Der Tag in wenigen Worten';

  @override
  String get dcBodyHint =>
      'Schreiben Sie frei, was passiert ist und wie es Ihnen ging';

  @override
  String get dcSaved => 'Eintrag gespeichert';

  @override
  String get dcAiHelp => 'Mit KI-Unterstützung';

  @override
  String get styleDiary => 'Tagebuch';

  @override
  String get styleDiaryDesc =>
      'Macht aus den Ereignissen des Tages einen Tagebucheintrag';

  @override
  String get styleBlog => 'Blogstil';

  @override
  String get styleBlogDesc =>
      'Wie ein Artikel mit Zwischenüberschriften (gut für Reisen oder mehrere Tage)';

  @override
  String get styleRecord => 'Zeitlicher Ablauf';

  @override
  String get styleRecordDesc =>
      'Listet die Ereignisse sachlich in zeitlicher Reihenfolge';

  @override
  String get styleBullets => 'Stichpunkte';

  @override
  String get styleBulletsDesc => 'Listet die Ereignisse als Stichpunkte';

  @override
  String get styleCustom => 'Eigene Vorgabe';

  @override
  String get styleCustomDesc =>
      'Beschreiben Sie selbst, wie geschrieben werden soll';

  @override
  String get summaryChronicle => 'Einträge zusammenfügen';

  @override
  String get summaryChronicleDesc =>
      'Fügt die Einträge ohne KI nach Datum aneinander (verbraucht keine Tokens)';

  @override
  String get summaryList => 'Ereignisliste';

  @override
  String get summaryListDesc =>
      'Listet die Ereignisse jedes Tages als Stichpunkte';

  @override
  String get summaryBrief => 'Text (kurzer Blogstil)';

  @override
  String get summaryBriefDesc =>
      'Kürzerer Blogstil mit den einprägsamsten Ereignissen samt Datum';

  @override
  String get summaryReading => 'Text (Blogstil)';

  @override
  String get summaryReadingDesc =>
      'Ausführlich wie ein Blog, nach Themen gegliedert, ohne etwas auszulassen';

  @override
  String get lengthLabel => 'Ungefähre Länge in Wörtern (optional)';

  @override
  String lengthHint(int example) {
    return 'z. B. $example';
  }

  @override
  String get lengthHelper => 'Nur ein Richtwert. Das Ergebnis kann abweichen.';

  @override
  String photosSelected(int count) {
    return '$count ausgewählt';
  }

  @override
  String periodDays(String start, String end, int days) {
    return '$start – $end ($days Tage)';
  }

  @override
  String get sdDiaries => 'Verwendete Einträge';

  @override
  String get sdDiariesBody =>
      'Wählen Sie vorhandene Einträge für den Rückblick.\nMindestens 2 sind nötig. Sie können auch einen ganzen Monat oder ein Jahr wählen.\nDer Inhalt wird an den KI-Dienst gesendet („Einträge zusammenfügen“ nutzt keine KI und sendet nichts).';

  @override
  String get sdModelBody =>
      'Wählen Sie die KI, die den Rückblick schreibt.\nTippen Sie auf „Vergleichen“ für Details.';

  @override
  String get sdStyleBody =>
      'Wählen Sie, wie der Rückblick geschrieben wird.\nNeben Blogstil oder Stichpunkten können Sie eigene Vorgaben machen.\n„Einträge zusammenfügen“ arbeitet ohne KI und verbraucht keine Tokens.';

  @override
  String get sdConsult => 'Zum Aufbau beraten lassen';

  @override
  String get sdConsultBody =>
      'Fragen Sie die KI, welcher Stil zu den gewählten Einträgen passt.';

  @override
  String get sdLengthBody =>
      'Sie können eine ungefähre Länge angeben oder es leer lassen.';

  @override
  String get sdNoteBody =>
      'Sie können der KI sagen, welchen Rückblick Sie möchten und wie er geschrieben sein soll.';

  @override
  String get sdGenerateBody =>
      'Die KI beginnt mit dem Rückblick.\nÜbersteigen die geschätzten Tokens Ihre verbleibenden Tokens, ist das nicht möglich.';

  @override
  String get sdTitle => 'Rückblick erstellen';

  @override
  String get sdChosen => 'Gewählte Einträge';

  @override
  String get sdNoDiaries => 'Noch keine Einträge';

  @override
  String get sdCustomHint =>
      'z. B. Nur über die Arbeit, höflicher Ton, etwa 300 Wörter';

  @override
  String sdConsultWith(String model) {
    return '$model zum Aufbau befragen';
  }

  @override
  String get sdNoteHint =>
      'z. B. Veränderungen dieses Jahres zeigen. Mit Inhaltsverzeichnis';

  @override
  String sdGenerateWith(String model) {
    return '$model den Rückblick schreiben lassen';
  }

  @override
  String sdMinCount(int count) {
    return 'Bitte wählen Sie mindestens $count Einträge';
  }

  @override
  String get sdNeedCustom =>
      'Bei „Eigene Vorgabe“ beschreiben Sie bitte, wie geschrieben werden soll';

  @override
  String get sdNoTokens => 'Ohne KI, daher keine Tokens';

  @override
  String get rsBackTitle => 'Wirklich zurück?';

  @override
  String get rsBackMessage =>
      'Es wurde nicht gespeichert, daher geht der Text der KI verloren.\nVerbrauchte Tokens werden nicht erstattet.';

  @override
  String get rsStay => 'Hierbleiben';

  @override
  String get rsCheckAi => 'KI-Eintrag prüfen';

  @override
  String get rsCheck => 'Eintrag prüfen';

  @override
  String get rsCopy => 'Kopieren';

  @override
  String get rsSave => 'So speichern';

  @override
  String get rsCopied => 'Titel und Text kopiert';

  @override
  String get rsBackToInput => 'Zurück zur Eingabe';

  @override
  String get rsAiNote =>
      'Von der KI geschrieben. Bei Bedarf bearbeiten und dann speichern.';

  @override
  String get rsJoinNote =>
      'Die gewählten Einträge nach Datum zusammengefügt. Bei Bedarf bearbeiten und speichern.';

  @override
  String rsCharCount(int count) {
    return '$count Zeichen';
  }

  @override
  String rsWordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wörter',
      one: '1 Wort',
    );
    return '$_temp0';
  }

  @override
  String csTitle(String model) {
    return 'Aufbau mit $model';
  }

  @override
  String csUsage(String used, String limit, String remaining) {
    return 'Diesen Monat: $used / $limit Tokens (noch $remaining)';
  }

  @override
  String csThisConsult(String tokens) {
    return 'Etwa $tokens Tokens für diese Beratung';
  }

  @override
  String csThisMessage(String tokens) {
    return 'Etwa $tokens Tokens für diesen Austausch';
  }

  @override
  String get csProposal => 'Vorgeschlagener Stil';

  @override
  String get csUseThis => 'Diesen Stil verwenden';

  @override
  String csThinking(String model) {
    return '$model denkt nach …';
  }

  @override
  String get csResend => 'Erneut senden';

  @override
  String get csLimitReached =>
      'Das KI-Limit dieses Monats ist erreicht, Senden nicht möglich';

  @override
  String csHint(String model) {
    return 'Nachricht an $model (z. B. kürzer)';
  }

  @override
  String get gfAdTitle => 'Werbung ansehen?';

  @override
  String get gfAdBody =>
      'Damit die KI Ihr Tagebuch schreibt, müssen Sie eine Werbung (Video) bis zum Ende ansehen.';

  @override
  String gfAdHeavyNote(String tokens) {
    return 'Wenn mehr als $tokens Tokens verbraucht werden, wird nach dem Speichern des Tagebuchs möglicherweise noch eine Werbung gezeigt.';
  }

  @override
  String get gfWatchAd => 'Werbung ansehen';

  @override
  String get gfAdIncomplete =>
      'Sehen Sie die Werbung bis zum Ende, damit die KI schreibt';

  @override
  String gfRemaining(String tokens) {
    return ' (noch $tokens diesen Monat)';
  }

  @override
  String get gfConsultTitle => 'Die KI zum Aufbau befragen?';

  @override
  String gfConsultBody(String estimate, String remaining) {
    return 'Der Inhalt der gewählten Einträge wird an die KI gesendet. Geschätzte Tokens: etwa $estimate$remaining.\nFolgenachrichten senden nicht den ganzen Text und verbrauchen weniger, aber wenn die Tokens unterwegs ausgehen, können Sie nicht weiter senden.\nVor Beginn des Gesprächs wird möglicherweise eine Werbeanzeige gezeigt.';
  }

  @override
  String get gfConsult => 'Fragen';

  @override
  String get tsTitle => 'Nicht genug Tokens';

  @override
  String tsBody(String estimated, String remaining, String photo) {
    return 'Für diesen Eintrag werden voraussichtlich etwa $estimated Tokens benötigt (Schätzung). Diesen Monat haben Sie noch $remaining.\n\nWeniger Fotos oder ein kürzerer Zeitraum verringern den Bedarf. Jedes Foto braucht etwa $photo Tokens.\n\nDas kostenlose Monatskontingent wird am 1. des nächsten Monats zurückgesetzt. Warten Sie bis dahin oder sammeln Sie Punkte in Spielen und tauschen Sie sie gegen Tokens.';
  }

  @override
  String get gpWriting => 'Tagebuch wird geschrieben …';

  @override
  String get gpProcessing => 'Wird verarbeitet …';

  @override
  String get gpBusy => 'Die KI ist ausgelastet, das kann dauern. Bitte warten.';

  @override
  String get gpGauge =>
      'Der Balken ist nur ein Richtwert. Mehr Fotos oder Einträge dauern länger.';

  @override
  String get joinDiary => 'Tagebuch';

  @override
  String joinMonth(String month) {
    return 'Tagebuch $month';
  }

  @override
  String joinRange(String start, String end) {
    return 'Tagebuch $start – $end';
  }

  @override
  String csFallbackBrief(int count, String titles) {
    return '$count Einträge. Liste der Titel:\n$titles';
  }

  @override
  String selDiaries(int selected, int total) {
    return 'Einträge ($selected/$total)';
  }

  @override
  String selMemos(int selected, int total) {
    return 'Notizen ($selected/$total)';
  }

  @override
  String selPosts(int selected, int total) {
    return 'X-Beiträge ($selected/$total)';
  }

  @override
  String selTimeline(int selected, int total) {
    return 'Aktivitätsverlauf ($selected/$total)';
  }

  @override
  String get selDeselectShown => 'Angezeigte abwählen';

  @override
  String get selSelectShown => 'Angezeigte auswählen';

  @override
  String get selDeselectAll => 'Alle abwählen';

  @override
  String get selSelectAll => 'Alle auswählen';

  @override
  String selTooLong(String chars, String limit) {
    return 'Die gewählten Einträge sind zu lang ($chars/$limit Zeichen). Bitte weniger wählen.';
  }

  @override
  String selConfirmCount(int count) {
    return 'Fertig ($count)';
  }

  @override
  String get selNoTitle => '(Kein Titel)';

  @override
  String get selPhotosLoadFailed =>
      'Fotos konnten nicht geladen werden. Bitte erlauben Sie den Zugriff auf Fotos.';

  @override
  String selPhotosTitle(int count) {
    return 'Fotos auswählen ($count)';
  }

  @override
  String get selNoPhotos => 'Keine Fotos';

  @override
  String get selNoPhotosPeriod => 'Keine Fotos aus diesem Zeitraum';

  @override
  String get selSendAddress => 'Adresse mitsenden';

  @override
  String selSendContent(String address) {
    return 'Wird gesendet: $address';
  }

  @override
  String get selNoSendFacility =>
      'Nicht senden (nur der Ortsname wird gesendet)';

  @override
  String get selNoSendPlace => 'Nicht senden (die KI kennt den Ort nicht)';

  @override
  String get selAddressHelp =>
      'Schalten Sie „Adresse mitsenden“ (erscheint nach der Auswahl) nur für Aufenthalte ein, bei denen es nötig ist.\nBei Reisen hilft die Adresse der KI, ausführlicher zu schreiben.\nSenden Sie keine Adressen mit persönlichen Daten wie Zuhause, Arbeitsplatz oder Schule.';

  @override
  String get selSendAllAddresses =>
      'Adressen aller angezeigten Aufenthalte senden';

  @override
  String get selDeselectDay => 'Diesen Tag abwählen';

  @override
  String get selSelectDay => 'Ganzen Tag auswählen';

  @override
  String get selDeselectMonth => 'Diesen Monat abwählen';

  @override
  String get selSelectMonth => 'Ganzen Monat auswählen';

  @override
  String get photoLoadFailed => 'Foto konnte nicht geladen werden';

  @override
  String get errLimitReached => 'Das KI-Limit dieses Monats ist erreicht';

  @override
  String get errTimeoutGenerate =>
      'Es hat zu lange gedauert. Verringern Sie die Länge oder versuchen Sie es später erneut.';

  @override
  String get errEmptyMaybeUsed =>
      'Die Antwort der KI war leer. Bitte erneut versuchen (Tokens wurden eventuell verbraucht).';

  @override
  String get errEmptyNotUsed =>
      'Die Antwort der KI war leer. Es wurden keine Tokens verbraucht. Bitte erneut versuchen.';

  @override
  String get errBusy =>
      'Die KI scheint ausgelastet. Es wurden keine Tokens verbraucht. Bitte später erneut versuchen.';

  @override
  String get errUpload => 'Fotos konnten nicht hochgeladen werden';

  @override
  String get errGenerate => 'Erstellen fehlgeschlagen';

  @override
  String get errTimeoutSend =>
      'Es hat zu lange gedauert. Bitte später erneut versuchen.';

  @override
  String get errSend => 'Senden fehlgeschlagen';

  @override
  String get settingsNotificationSection => 'Benachrichtigungen';

  @override
  String get settingsNotificationAllow => 'Benachrichtigungen erlauben';

  @override
  String get settingsNotificationAllowSubtitle =>
      'Erhalte Hinweise zu Antworten auf deine Anfragen und mehr';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get aiConsentTitle => 'Vor dem Senden an die KI';

  @override
  String get aiConsentBody =>
      'Damit die KI für dich schreiben kann, wird Folgendes an einen externen KI-Dienst gesendet.\n\n■ Was gesendet wird\n• Von dir gewählte Fotos (Bild sowie Datum und Uhrzeit der Aufnahme; der Aufnahmeort wird nicht gesendet)\n• Von dir gewählte Notizen und X-Beiträge\n• Von dir gewählter Aktivitätsverlauf (Ortsnamen, Zeiten und Wege; Adressen, wenn du sie mitsenden lässt)\n• Tagebücher für einen Rückblick oder eine Beratung\n• Deine Anweisungen an die KI, z. B. der Schreibstil\n\n■ An wen gesendet wird\nÜber den Server des Entwicklers (Amazon Web Services) an die von dir gewählte KI:\n• Gemini: Google\n• GPT: OpenAI\nText wird außerdem an den Moderation-Dienst von OpenAI gesendet, um unangemessene Inhalte zu prüfen.\n\nDie Inhalte werden nicht zum Training von KI-Modellen verwendet. Sie können zur Erkennung von Missbrauch eine Zeit lang gespeichert werden.\nWenn du nicht zustimmst, wird nichts gesendet.';

  @override
  String aiConsentRecipient(String recipient) {
    return 'Diesmal gesendet an: $recipient';
  }

  @override
  String get aiConsentAgree => 'Zustimmen und senden';

  @override
  String get aiConsentAgreeAlways => 'Zustimmen und senden (nicht mehr fragen)';

  @override
  String get aiConsentDecline => 'Nicht zustimmen';

  @override
  String get aiRecipientGemini => 'Google (Gemini)';

  @override
  String get aiRecipientGpt => 'OpenAI (GPT)';

  @override
  String aiSendNotice(String recipient) {
    return 'Deine Auswahl wird an $recipient gesendet';
  }

  @override
  String get settingsAiConfirm => 'Vor dem Senden an die KI bestätigen';

  @override
  String get settingsAiConfirmSubtitle =>
      'Jedes Mal prüfen, was an wen gesendet wird';

  @override
  String get ageBlockedTitle => 'Nutzung nicht möglich';

  @override
  String get ageBlockedBody =>
      'Diese App ist für Personen ab 13 Jahren. Aufgrund der Altersangaben Ihres Kontos können Sie sie nicht nutzen. Vielen Dank für Ihr Verständnis.';
}
