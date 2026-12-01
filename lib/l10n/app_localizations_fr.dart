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
}
