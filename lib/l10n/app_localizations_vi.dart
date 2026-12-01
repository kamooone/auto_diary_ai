// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Hành trình của bạn';

  @override
  String get languageQualityNoticeTitle => 'Lưu ý';

  @override
  String get languageQualityNoticeBody =>
      'Nhà phát triển ứng dụng này là người Nhật, nên chúng tôi không thể đảm bảo chất lượng văn bản mà AI viết bằng tiếng Việt. Bạn có thể đổi ngôn ngữ trong Cài đặt, mục \"言語 / Language\".';

  @override
  String get languageQualityNoticeOk => 'OK';
}
