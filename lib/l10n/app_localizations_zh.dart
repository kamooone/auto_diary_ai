// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => '你的轨迹';

  @override
  String get languageQualityNoticeTitle => '请注意';

  @override
  String get languageQualityNoticeBody =>
      '本应用的开发者是日本人，因此无法保证 AI 用简体中文写出的文字质量。您可以在设置的“言語 / Language”中更改语言。';

  @override
  String get languageQualityNoticeOk => '好';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appTitle => '你的軌跡';

  @override
  String get languageQualityNoticeTitle => '請注意';

  @override
  String get languageQualityNoticeBody =>
      '本應用程式的開發者是日本人，因此無法保證 AI 以繁體中文寫出的文字品質。您可以在設定的「言語 / Language」中變更語言。';

  @override
  String get languageQualityNoticeOk => '好';
}
