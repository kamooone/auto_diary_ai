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
}
