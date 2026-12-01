// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Your Trail';

  @override
  String get languageQualityNoticeTitle => 'Please note';

  @override
  String get languageQualityNoticeBody =>
      'The developer of this app is Japanese, so we cannot guarantee the quality of the text the AI writes in English. You can change the language in Settings, under \"言語 / Language\".';

  @override
  String get languageQualityNoticeOk => 'OK';
}
