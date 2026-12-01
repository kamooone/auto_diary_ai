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
}
