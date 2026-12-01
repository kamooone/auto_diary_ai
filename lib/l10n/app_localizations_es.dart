// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Tu trayectoria';

  @override
  String get languageQualityNoticeTitle => 'Aviso';

  @override
  String get languageQualityNoticeBody =>
      'El desarrollador de esta app es japonés, por lo que no podemos garantizar la calidad de los textos que la IA escribe en español. Puedes cambiar el idioma en Ajustes, en \"言語 / Language\".';

  @override
  String get languageQualityNoticeOk => 'Aceptar';
}
