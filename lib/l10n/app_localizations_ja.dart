// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'あなたの軌跡';

  @override
  String get languageQualityNoticeTitle => 'ご注意';

  @override
  String get languageQualityNoticeBody =>
      'このアプリの開発者は日本人のため、日本語以外の言語では、AIが書く文章の品質を保証できません。言語は、設定の「言語 / Language」から変えられます。';

  @override
  String get languageQualityNoticeOk => 'OK';
}
