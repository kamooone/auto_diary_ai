// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'आपकी यात्रा';

  @override
  String get languageQualityNoticeTitle => 'ध्यान दें';

  @override
  String get languageQualityNoticeBody =>
      'इस ऐप के डेवलपर जापानी हैं, इसलिए हम AI द्वारा हिन्दी में लिखे गए पाठ की गुणवत्ता की गारंटी नहीं दे सकते। आप सेटिंग्स में \"言語 / Language\" से भाषा बदल सकते हैं।';

  @override
  String get languageQualityNoticeOk => 'ठीक है';
}
