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

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonPreviousMonth => 'Mes anterior';

  @override
  String get commonNextMonth => 'Mes siguiente';

  @override
  String get commonPreviousYear => 'Año anterior';

  @override
  String get commonNextYear => 'Año siguiente';

  @override
  String get commonRecorded => 'Registrado';

  @override
  String commonDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get commonLoadFailed => 'No se pudo cargar';

  @override
  String get tutorialBack => 'Atrás';

  @override
  String get tutorialNext => 'Siguiente';

  @override
  String get tutorialDone => 'Listo';

  @override
  String get tutorialHelpIconTitle => 'Toca \"?\" para ver cómo se usa';

  @override
  String get privacyPolicyTitle => 'Política de privacidad';

  @override
  String get homeTutorialWelcomeTitle => 'Gracias por instalar la app';

  @override
  String get homeTutorialWelcomeBody =>
      'Esta app te permite reunir fácilmente material para tu diario, como el registro de tus actividades, fotos y notas, para que escribas un diario sin esfuerzo.\n\nA continuación te explicamos brevemente cada función.';

  @override
  String get homeTutorialCreateTitle => 'Botón de crear';

  @override
  String get homeTutorialCreateBody =>
      'En la pestaña Diario abre la pantalla para crear un diario; en la pestaña Notas, la de crear una nota.';

  @override
  String get homeTutorialDiaryTabTitle => 'Pestaña Diario';

  @override
  String get homeTutorialDiaryTabBody =>
      'Aquí aparecen los diarios que has creado.';

  @override
  String get homeTutorialMemoTabTitle => 'Pestaña Notas';

  @override
  String get homeTutorialMemoTabBody =>
      'Apunta cualquier cosa que se te ocurra. Las notas también sirven de material para tu diario.';

  @override
  String get homeCalendar => 'Calendario';

  @override
  String get homeTutorialCalendarBody =>
      'Consulta tus diarios en un calendario.';

  @override
  String get homeActivityHistory => 'Historial de actividad';

  @override
  String get homeTutorialHistoryBody =>
      'Consulta el registro de tu actividad en un mapa y una línea de tiempo.';

  @override
  String get homeMenu => 'Menú';

  @override
  String get homeTutorialMenuBody => 'Abre pantallas como Ajustes y Contacto.';

  @override
  String get homeMap => 'Mapa';

  @override
  String get homeTabDiary => 'Diario';

  @override
  String get homeTabMemo => 'Notas';

  @override
  String get homeNoDiaries =>
      'Aún no hay diarios\nUsa el botón de abajo a la derecha para crear uno';

  @override
  String get homeNoDiariesThisMonth =>
      'Aún no hay diarios este mes\nUsa el botón de abajo a la derecha para crear uno';

  @override
  String get homeTrailMessage =>
      'Cada día que escribes\npoco a poco se convierte en tu trayectoria';

  @override
  String homeMonthStart(String month) {
    return 'Inicio de $month';
  }

  @override
  String get homeCreateDiary => 'Crear diario';

  @override
  String get homeWriteDiary => 'Escribir diario';

  @override
  String get homeAddMemo => 'Añadir nota';

  @override
  String get calendarTutorialBody =>
      'Los días con diario muestran su título.\nToca un día para ver su diario.\nSi hay varios en el mismo día, se muestra la cantidad, como \"+1\".';

  @override
  String get commonBack => 'Volver';

  @override
  String get calendarToday => 'Hoy';

  @override
  String calendarDiariesOfDay(String date, int count) {
    return 'Diario del $date ($count)';
  }

  @override
  String calendarMoreCount(int count) {
    return '$count más';
  }

  @override
  String get commonEdit => 'Editar';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get diaryWrittenByAi => 'Escrito por la IA';

  @override
  String get diaryWrittenByMe => 'Escrito por mí';

  @override
  String get diaryDeleteTitle => '¿Eliminar este diario?';

  @override
  String get diaryDeleteMessage =>
      'Los diarios eliminados no se pueden recuperar.';

  @override
  String get commonSaveFailed => 'No se pudo guardar';

  @override
  String get diaryUpdated => 'Diario actualizado';

  @override
  String get diaryEditTitle => 'Editar diario';

  @override
  String diaryOfDate(String date) {
    return 'Diario del $date';
  }

  @override
  String get diaryTitleLabel => 'Título';

  @override
  String get diaryBodyLabel => 'Texto';

  @override
  String get diarySaveChanges => 'Guardar cambios';

  @override
  String get memoEditTitle => 'Editar nota';

  @override
  String get memoHint =>
      'Unas palabras sobre lo que pasó hoy o cómo te sientes';

  @override
  String get memoDateTimeLabel => 'Fecha y hora';

  @override
  String get commonChange => 'Cambiar';

  @override
  String get commonSave => 'Guardar';

  @override
  String get memoAdd => 'Añadir';

  @override
  String get memoEmpty =>
      'Aún no hay notas\nUsa el botón de abajo a la derecha para añadir una';

  @override
  String get memoSearchHint => 'Buscar notas';

  @override
  String get memoNoMatch => 'No hay notas que coincidan';

  @override
  String get memoEmptyThisMonth =>
      'Aún no hay notas este mes\nUsa el botón de abajo a la derecha para añadir una';

  @override
  String get memoDeleteTitle => '¿Eliminar esta nota?';

  @override
  String get memoDeleteMessage =>
      'Las notas eliminadas no se pueden recuperar.';

  @override
  String get commonDeleteAction => 'Eliminar';

  @override
  String get memoEditAction => 'Editar';

  @override
  String get inquiryCategoryBug => 'Error';

  @override
  String get inquiryCategoryRequest => 'Sugerencia';

  @override
  String get inquiryCategoryOther => 'Otro';

  @override
  String get inquirySent => 'Enviado. ¡Gracias!';

  @override
  String get inquiryTooMany =>
      'Has alcanzado el límite de envíos. Inténtalo de nuevo más tarde.';

  @override
  String get inquirySendFailed =>
      'No se pudo enviar. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get inquiryTitle => 'Contacto';

  @override
  String get inquiryLoadFailed => 'No se pudieron cargar los mensajes';

  @override
  String get inquiryIntro =>
      'Envíanos informes de errores y sugerencias.\n\nUsamos lo que nos envías para mejorar la app.\nSi respondemos, la respuesta aparecerá en esta pantalla (si eliminas la app, ya no podrás ver los mensajes).\nEl desarrollador es japonés, así que las respuestas pueden estar en inglés sencillo o en japonés.';

  @override
  String get inquiryFromDeveloper => 'Respuesta del desarrollador';

  @override
  String get inquiryYou => 'Tú';

  @override
  String get inquiryHint => 'Escribe tu mensaje';

  @override
  String get inquirySend => 'Enviar';
}
