// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Sua trajetória';

  @override
  String get languageQualityNoticeTitle => 'Atenção';

  @override
  String get languageQualityNoticeBody =>
      'O desenvolvedor deste app é japonês, por isso não podemos garantir a qualidade dos textos que a IA escreve em português. Você pode mudar o idioma em Configurações, em \"言語 / Language\".';

  @override
  String get languageQualityNoticeOk => 'OK';
}
