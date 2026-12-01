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
      'Der Entwickler dieser App ist Japaner. Daher können wir die Qualität der Texte, die die KI auf Deutsch schreibt, nicht garantieren. Sie können die Sprache in den Einstellungen unter „言語 / Language“ ändern.';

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
      'Ein schnelles Modell, das wenige Tokens verbraucht. Ist es vorübergehend nicht verfügbar, etwa bei hoher Auslastung, wartet die App kurz und versucht es automatisch erneut.';

  @override
  String get aiGeminiWriting =>
      'Bleibt meist nah an den Ereignissen im Tagebuch und ergänzt selten etwas, das dort nicht steht. Bei langen Zeiträumen kann der hintere Teil dem ursprünglichen Tagebuchtext ähneln.';

  @override
  String get aiGeminiData =>
      'Die gesendeten Tagebuchinhalte werden nicht zum Training von Googles Modellen verwendet (zur Missbrauchsprüfung können sie eine Zeit lang gespeichert werden).';

  @override
  String get aiGptFeature =>
      'Ein kleines Modell von OpenAI. Verwechselt selten Daten oder Ereignisse und verbraucht voraussichtlich mehr Tokens als Gemini.';

  @override
  String get aiGptWriting =>
      'Schreibt meist flüssige, gut verbundene Texte. Kann eine Bemerkung hinzufügen, die nicht im Tagebuch steht – bitte vor dem Speichern prüfen.';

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
}
