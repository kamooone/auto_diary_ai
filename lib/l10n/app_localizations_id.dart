// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Jejakmu';

  @override
  String get languageQualityNoticeTitle => 'Perhatian';

  @override
  String get languageQualityNoticeBody =>
      'Pengembang aplikasi ini adalah orang Jepang, jadi kami tidak dapat menjamin kualitas teks yang ditulis AI dalam bahasa Indonesia. Anda dapat mengubah bahasa di Pengaturan, pada \"言語 / Language\".';

  @override
  String get languageQualityNoticeOk => 'OK';
}
