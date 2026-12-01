// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => '당신의 발자취';

  @override
  String get languageQualityNoticeTitle => '안내';

  @override
  String get languageQualityNoticeBody =>
      '이 앱의 개발자는 일본인이므로, AI가 한국어로 쓰는 문장의 품질을 보장할 수 없습니다. 언어는 설정의 「言語 / Language」에서 바꿀 수 있습니다.';

  @override
  String get languageQualityNoticeOk => '확인';
}
