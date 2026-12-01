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

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsPointsGame => 'Puntos y juegos';

  @override
  String get settingsPointsGameSubtitle =>
      'Los puntos de los juegos se pueden canjear por tokens';

  @override
  String get settingsXSection => 'Publicaciones de X';

  @override
  String get settingsXPostList => 'Lista de publicaciones de X';

  @override
  String get settingsXPostListSubtitle =>
      'Consulta, elimina y edita las publicaciones guardadas, o cambia su fecha y hora';

  @override
  String get settingsXImport => 'Importar archivo de X';

  @override
  String get settingsXImportSubtitle =>
      'Importa publicaciones antiguas del archivo que descargaste de X';

  @override
  String get settingsXImported => 'Publicaciones de X importadas';

  @override
  String get settingsXImportedSubtitle =>
      'Consulta, elimina y edita las publicaciones antiguas importadas, o cambia su fecha y hora';

  @override
  String get settingsXRecall => 'Avisos de publicaciones (tuits) antiguas';

  @override
  String get settingsXRecallSubtitle =>
      'Recibe cada día un aviso de tus publicaciones (tuits) antiguas importadas';

  @override
  String get settingsLocationPermission => 'Permitir acceso a la ubicación';

  @override
  String get settingsLocationPermissionSubtitle =>
      'Necesario para registrar el historial de actividad';

  @override
  String get settingsRecord => 'Registrar historial de actividad';

  @override
  String get settingsRecordSubtitle =>
      'Registra tu ubicación y actividad solo mientras está activado';

  @override
  String get settingsActivity =>
      'Registrar el medio de transporte (actividad física)';

  @override
  String get settingsActivitySubtitle =>
      'Registra si vas a pie, en bicicleta, en vehículo, etc.';

  @override
  String get settingsWidget =>
      'Mostrar un botón del historial de actividad en la pantalla de inicio';

  @override
  String get settingsWidgetShown => 'Se muestra en la pantalla de inicio';

  @override
  String get settingsWidgetSubtitle =>
      'Activa o desactiva el registro directamente desde la pantalla de inicio';

  @override
  String get settingsHide => 'Ocultar';

  @override
  String get settingsShow => 'Mostrar';

  @override
  String get settingsSupport => 'Soporte';

  @override
  String get settingsNewReply => 'Tienes una respuesta nueva';

  @override
  String get settingsInquirySubtitle =>
      'Envíanos informes de errores y sugerencias';

  @override
  String get settingsPrivacySubtitle =>
      'Qué información recopilamos y cómo la usamos';

  @override
  String get settingsTutorialAgain => 'Ver la guía de nuevo';

  @override
  String get settingsTutorialAgainSubtitle =>
      'Vuelve a mostrar la explicación de cada pantalla';

  @override
  String settingsVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get settingsTutorialConfirmTitle => '¿Ver la guía\nde nuevo?';

  @override
  String get settingsTutorialConfirmMessage =>
      'La guía empieza al volver a la pantalla de inicio.\nLas guías de las demás pantallas también se mostrarán de nuevo al abrirlas.';

  @override
  String get settingsTutorialConfirmButton => 'Ver';

  @override
  String get settingsRecordFailed =>
      'No se pudo iniciar el registro. Permite el acceso a la ubicación.';

  @override
  String get settingsAllowInDeviceSettings =>
      'Permítelo en los ajustes del dispositivo';

  @override
  String get settingsChangeInDeviceSettings =>
      'Cámbialo en los ajustes del dispositivo';

  @override
  String get settingsLocationAllowHelp =>
      'No se puede iniciar el registro porque no se ha permitido el acceso a la ubicación. En los ajustes del dispositivo, abre Permisos → Ubicación y elige \"Permitir solo mientras se usa la app\".\n\nCon esa opción, el registro continúa aunque cierres la app.';

  @override
  String get settingsLocationRevokeHelp =>
      'Desactiva el acceso a la ubicación en los ajustes del dispositivo: en Permisos → Ubicación, elige \"No permitir\". Si lo desactivas, no se podrá registrar el historial de actividad.';

  @override
  String get commonClose => 'Cerrar';

  @override
  String get settingsOpenSettings => 'Abrir ajustes';

  @override
  String get settingsActivityAllowHelp =>
      'Activa el acceso a la actividad física en los ajustes del dispositivo: en Permisos → Actividad física, elige \"Permitir\".';

  @override
  String get settingsActivityRevokeHelp =>
      'Desactiva el acceso a la actividad física en los ajustes del dispositivo: en Permisos → Actividad física, elige \"No permitir\". El historial de actividad sigue funcionando; el medio de transporte se estimará por la velocidad.';

  @override
  String get settingsWidgetAddTitle => 'Añádelo desde la pantalla de inicio';

  @override
  String get settingsWidgetAddHelp =>
      'Mantén pulsado un espacio vacío de la pantalla de inicio y añade el botón \"Historial de actividad\" de esta app desde la lista de widgets.';

  @override
  String get settingsWidgetRemoveTitle => 'Quítalo desde la pantalla de inicio';

  @override
  String get settingsWidgetRemoveHelp =>
      'Mantén pulsado el botón del historial de actividad en la pantalla de inicio y elige \"Quitar\".';

  @override
  String get planAiUsage => 'Uso de la IA';

  @override
  String get usageQuotaUsedUp =>
      'Has agotado el cupo de este mes. Se restablece a principios del mes que viene.';

  @override
  String get usageQuotaPointsHint =>
      'Gana puntos en los juegos y canjéalos por tokens en la página de puntos para seguir usándola.';

  @override
  String get usageSeePoints => 'Ver puntos y tokens';

  @override
  String get usageNotLoaded => 'No se pudo obtener el uso de este mes';

  @override
  String get usageThisMonth => 'Uso de la IA este mes';

  @override
  String usageTokens(String used, String limit) {
    return '$used / $limit tokens';
  }

  @override
  String usageResetsOn(String date) {
    return 'Se restablece el $date';
  }

  @override
  String usageExchangedTokens(String count) {
    return 'Tokens canjeados con puntos: quedan $count';
  }

  @override
  String get usageExchangedTokensNote =>
      '(Se usan después de agotar el cupo gratuito mensual)';

  @override
  String get aiGeminiFeature =>
      'Un modelo rápido que gasta pocos tokens. Si no está disponible temporalmente, por ejemplo cuando lo usa mucha gente, la app espera un momento y lo reintenta automáticamente.';

  @override
  String get aiGeminiWriting =>
      'Tiende a ser fiel a lo que está en tu diario y rara vez añade cosas que no están. En periodos largos, la parte final puede parecerse al texto original del diario.';

  @override
  String get aiGeminiData =>
      'El contenido del diario que envías no se usa para entrenar los modelos de Google (puede guardarse un tiempo para comprobar abusos).';

  @override
  String get aiGptFeature =>
      'Un modelo pequeño de OpenAI. Rara vez confunde fechas o sucesos y se prevé que gaste más tokens que Gemini.';

  @override
  String get aiGptWriting =>
      'Tiende a escribir textos fluidos y bien hilados. Puede añadir algún comentario que no está en tu diario, así que revísalo antes de guardar.';

  @override
  String get aiGptData =>
      'El contenido del diario que envías no se usa para entrenar los modelos de OpenAI (puede guardarse hasta 30 días para comprobar abusos).';

  @override
  String aiModelWritesWith(String model) {
    return 'Escribe con $model';
  }

  @override
  String get aiDifferenceTitle => 'Diferencias entre Gemini y GPT';

  @override
  String get aiSeePrivacyPolicy =>
      'Consulta la Política de privacidad para más detalles';

  @override
  String get aiFeature => 'Características';

  @override
  String get aiWritingStyle => 'Texto resultante';

  @override
  String get aiDataHandling => 'Cómo se trata el diario enviado';

  @override
  String get aiChooseAi => 'IA que se usará';

  @override
  String get aiSeeDifference => 'Ver diferencias';

  @override
  String get aiBlockedGeneric =>
      'Lo que seleccionaste puede incluir contenido que no se puede enviar a la IA (como pedir cómo cometer actos ilegales o violentos). Revisa lo que seleccionaste.';

  @override
  String aiBlockedIn(String sources) {
    return '$sources puede incluir contenido que no se puede enviar a la IA (como pedir cómo cometer actos ilegales o violentos). Revisa el contenido.';
  }

  @override
  String get aiBlockedJoin => ' y ';

  @override
  String get aiBlockedNote => '\"Algo más que añadir\"';

  @override
  String get aiBlockedCustom => '\"Instrucciones de escritura\"';

  @override
  String get aiBlockedMemos => '\"Notas\"';

  @override
  String get aiBlockedPosts => 'las \"publicaciones de X\" seleccionadas';

  @override
  String get aiBlockedTimeline => 'el \"historial de actividad\" seleccionado';

  @override
  String get aiBlockedDiaries =>
      'el contenido de los \"diarios\" seleccionados';

  @override
  String get aiBlockedMessage => 'el \"mensaje\" enviado';

  @override
  String get pointsTitle => 'Puntos y juegos';

  @override
  String get pointsTutorialBody =>
      'Los puntos que ganas jugando se pueden canjear por \"tokens\", que la IA usa para escribir tu diario.\n\nEn esta pantalla puedes vincular la app con tu cuenta.';

  @override
  String get pointsTutorialHelp =>
      'Puedes consultar los detalles de puntos y tokens en cualquier momento desde \"?\" arriba a la derecha.';

  @override
  String get pointsHowTo => 'Cómo funcionan los puntos y tokens';

  @override
  String get pointsPlayGames => 'Juega para ganar puntos';

  @override
  String get pointsNeedAccount => 'Necesitas una cuenta para ganar puntos.';

  @override
  String get pointsExchangeInfo =>
      'Los puntos se pueden canjear por \"tokens\", que la IA usa para escribir tu diario.';

  @override
  String get pointsEarnByPlaying => 'Ganas puntos jugando.';

  @override
  String get pointsOpenFailed => 'No se pudo abrir la página';

  @override
  String get pointsLinked => 'Vinculado a tu cuenta';

  @override
  String get pointsBalanceNotLoaded => 'No se pudo obtener el saldo de tokens';

  @override
  String pointsBalance(String count) {
    return 'Saldo de tokens: $count';
  }

  @override
  String get pointsExchange => 'Canjear puntos';

  @override
  String get pointsUnlinkDevice => 'Desvincular este dispositivo';

  @override
  String get pointsUnlinkTitle => '¿Desvincular?';

  @override
  String get pointsUnlinkMessage =>
      'Este dispositivo ya no podrá usar los tokens de tu cuenta. El saldo de tokens se queda en tu cuenta. Este dispositivo también desaparecerá de la lista de dispositivos de la página de puntos.';

  @override
  String get pointsCancelAction => 'Cancelar';

  @override
  String get pointsUnlinkConfirm => 'Desvincular';

  @override
  String get pointsLinkAccount => 'Vincular a tu cuenta';

  @override
  String get pointsCodeExpired => 'El código ha caducado. Genera uno nuevo.';

  @override
  String get pointsCodeFailed =>
      'No se pudo generar el código. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get pointsStep1 =>
      'Genera un código de 6 dígitos con el botón de abajo';

  @override
  String get pointsStep2 =>
      'Inicia sesión en la página de puntos (crea una cuenta si no tienes) e introduce el código';

  @override
  String get pointsStep3 =>
      'En la pantalla de confirmación, comprueba que es este dispositivo y vincúlalo';

  @override
  String get pointsGetCode => 'Generar código';

  @override
  String get pointsOpenPage => 'Abrir la página de puntos';

  @override
  String get pointsEnterCode =>
      'Inicia sesión en la página de puntos e introduce este código.';

  @override
  String get pointsCopyCode => 'Copiar código';

  @override
  String get pointsCodeValid => 'El código es válido durante 10 minutos. ';

  @override
  String get pointsCodeNote =>
      'Esta pantalla cambiará sola cuando termine la vinculación. No introduzcas nunca un código que no hayas generado tú.';

  @override
  String get pointsOpenAndLink => 'Abrir la página de puntos y vincular';

  @override
  String pointsCodeSemantics(String digits) {
    return 'Código $digits';
  }

  @override
  String get guideStep1Title => 'Crea una cuenta en la página de puntos';

  @override
  String get guideStep1Body =>
      'Toca \"Abrir la página de puntos\" para abrirla.\nCrea una cuenta allí.';

  @override
  String get guideStep2Title => 'Gana puntos en los juegos';

  @override
  String get guideStep2Body =>
      'Juega a los juegos del desarrollador de esta app, vinculados a la misma cuenta, para ganar puntos.\nLa lista de juegos está en la página de puntos.';

  @override
  String get guideStep3Title => 'Canjea puntos por tokens';

  @override
  String get guideStep3Body =>
      'Puedes canjear tus puntos por tokens en la página de puntos.';

  @override
  String get guideStep4Title => 'Genera un código en la app';

  @override
  String get guideStep4Body =>
      'En la pantalla \"Puntos y juegos\" de esta app, toca \"Generar código\" para ver un código de 6 dígitos.\nEl código es válido durante 10 minutos.';

  @override
  String get guideStep5Title => 'Introduce el código en la página de puntos';

  @override
  String get guideStep5Body =>
      'Inicia sesión en la página de puntos e introduce el código para vincular esta app con tu cuenta.';

  @override
  String get guideStep6Title => 'Tus tokens estarán disponibles';

  @override
  String get guideStep6Body =>
      'Una vez vinculado, tu saldo de tokens aparece en esta pantalla.';

  @override
  String get guideIntro =>
      'Ganas puntos jugando.\nLos puntos se pueden canjear por \"tokens\", que la IA usa para escribir tu diario.\nNecesitas una cuenta para ganar puntos.';

  @override
  String get shareSaved => 'Guardado';

  @override
  String get sharePickDateTime => 'Elige la fecha y la hora';

  @override
  String get shareConfirmTitle => 'Revisa la publicación';

  @override
  String get shareText => 'Texto';

  @override
  String get shareTextUnavailable => '(No se pudo obtener)';

  @override
  String get sharePickDateTimeButton => 'Elegir fecha y hora';

  @override
  String get shareEditTitle => 'Editar publicación';

  @override
  String get sharePostContent => 'Texto de la publicación';

  @override
  String get shareDate => 'Fecha';

  @override
  String get shareTime => 'Hora';

  @override
  String get commonSaveAction => 'Guardar';

  @override
  String get shareNoFuture => 'No se puede elegir una fecha futura';

  @override
  String get commonCouldNotSave => 'No se pudo guardar';

  @override
  String get commonCouldNotDelete => 'No se pudo eliminar';

  @override
  String get shareListTutorialBody =>
      'Aquí aparecen las publicaciones que compartiste desde X y guardaste.\n\nTambién puedes editarlas, cambiar su fecha y hora o eliminarlas.';

  @override
  String get shareListTutorialHelp =>
      'Puedes consultar cómo compartir desde X en cualquier momento desde \"?\" arriba a la derecha.';

  @override
  String get shareHowTo => 'Cómo compartir desde X';

  @override
  String get shareLoadFailed => 'No se pudieron cargar las publicaciones';

  @override
  String get shareEmpty => 'No hay publicaciones de X guardadas';

  @override
  String get shareNoText => '(Sin texto)';

  @override
  String get shareDeleted => 'Publicación eliminada';

  @override
  String get shareDeleteTitle => '¿Eliminar esta publicación?';

  @override
  String get shareGuide1Title =>
      'Abre en la app de X la publicación que quieres guardar';

  @override
  String get shareGuide1Body =>
      'Muestra en la app de X la publicación que quieres usar para tu diario.';

  @override
  String get shareGuide2Title =>
      'Toca el botón \"Compartir\" de la publicación';

  @override
  String get shareGuide2Body =>
      'De los botones bajo la publicación, toca el de más a la derecha, que tiene esta forma.';

  @override
  String get shareGuide3Title => 'Elige esta app en la lista para compartir';

  @override
  String shareGuide3Body(String appName) {
    return 'Elige \"$appName\" en la lista.\nSi no la encuentras, amplía la lista de apps con \"Más\" o una opción similar.';
  }

  @override
  String get shareGuide4Title => 'Revisa la publicación';

  @override
  String get shareGuide4Body =>
      'Se abre esta app y muestra \"Revisa la publicación\".\nComprueba que el texto sea correcto.';

  @override
  String get shareGuide5Title => 'Elige la fecha y la hora';

  @override
  String get shareGuide5Body =>
      'Toca \"Elegir fecha y hora\" y elige de cuándo es esta publicación.\nAl escribir el diario, se usará como publicación de esa fecha y hora.';

  @override
  String get shareGuide6Title => 'Toca OK para guardar';

  @override
  String get shareGuide6Body =>
      'Las publicaciones guardadas aparecen en esta pantalla \"Lista de publicaciones de X\".\nDesde aquí puedes eliminarlas, editarlas o cambiar su fecha y hora.';

  @override
  String get shareGuideIntro =>
      'Guarda publicaciones de X en esta app y úsalas como material para tu diario.';

  @override
  String tlDurationHm(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String tlDurationM(int minutes) {
    return '$minutes min';
  }

  @override
  String get tlUnknownPlace => 'No se pudo obtener el nombre del lugar';

  @override
  String tlEstimated(String name) {
    return '$name (estimado)';
  }

  @override
  String tlSearchFailed(String name) {
    return '$name (falló la conexión)';
  }

  @override
  String tlNotFound(String name) {
    return '$name (no encontrado; también puedes añadirlo a mano)';
  }

  @override
  String get tlMove => 'Desplazamiento';

  @override
  String tlMoveBy(String mode) {
    return 'Desplazamiento: $mode';
  }

  @override
  String tlMoveByEstimated(String mode) {
    return 'Desplazamiento: $mode (estimado)';
  }

  @override
  String tlAbout(String distance) {
    return 'unos $distance';
  }

  @override
  String get tlRecordingOff => 'Registro de actividad desactivado';

  @override
  String get transportWalk => 'a pie';

  @override
  String get transportBicycle => 'bicicleta';

  @override
  String get transportVehicle => 'vehículo';

  @override
  String get transportCar => 'coche';

  @override
  String get transportBus => 'autobús';

  @override
  String get transportTrain => 'tren';

  @override
  String get transportOther => 'otro';

  @override
  String get permLater => 'Más tarde';

  @override
  String get activityPermTitle => 'Sobre el acceso a la actividad física';

  @override
  String get activityPermBody =>
      'Para registrar automáticamente cómo te desplazas (a pie, en bicicleta, en vehículo, etc.), la app usa la información de \"actividad física\" del dispositivo.\n\nElige \"Permitir\" en la confirmación que aparecerá a continuación.\n\nPuedes usar el historial de actividad sin permitirlo. En ese caso, el medio de transporte se estimará por la velocidad.';

  @override
  String get locationPermTitle => 'Sobre el uso de la ubicación';

  @override
  String get locationPermBody =>
      'Mientras \"Registrar historial de actividad\" esté activado, la app obtiene tu ubicación en segundo plano, incluso con la app cerrada.\n\nLa ubicación se usa para crear el registro de los lugares donde estuviste y tus desplazamientos (historial de actividad), y se guarda en el dispositivo. El historial puede usarse como material cuando pides a la IA que escriba tu diario.\n\nEl historial solo se envía al servicio de IA cuando lo eliges como material y pides a la IA que escriba tu diario. Si no lo eliges, no se envía.\n\nDurante el registro, una notificación muestra \"Registrando tu ubicación\". Puedes desactivarlo cuando quieras en Ajustes.\n\nPermite el acceso a la ubicación en la confirmación que aparecerá a continuación.\n• Si eliges \"Mientras se usa la app\", el registro continúa aunque cierres la app.\n• Si no quieres que se obtenga la ubicación con la app cerrada, elige \"Solo esta vez\" (el registro se detiene al cerrar la app).';

  @override
  String get permAgreeContinue => 'Aceptar y continuar';

  @override
  String get recordStartTitle => '¿Registrar tu historial de actividad?';

  @override
  String get recordStartBody =>
      'Al activarlo, el registro de los lugares donde estuviste y tus desplazamientos (historial de actividad) se guarda en el dispositivo. El registro continúa aunque cierres la app (si elegiste \"Mientras se usa la app\" al dar permiso).\n\nDurante el registro, una notificación muestra \"Registrando tu ubicación\". Puedes desactivarlo cuando quieras con \"Registrar historial de actividad\" en Ajustes.\n\nSi eliges \"Más tarde\", no se registra nada. Puedes activarlo cuando quieras en Ajustes.';

  @override
  String get recordTurnOn => 'Activar registro';

  @override
  String get notifRecording => 'Registrando tu ubicación';

  @override
  String placeFloor(String floors) {
    return 'Planta $floors';
  }

  @override
  String placeBasement(String floors) {
    return 'Sótano $floors';
  }

  @override
  String get placeCatStation => 'Estación';

  @override
  String get placeCatCafe => 'Cafetería';

  @override
  String get placeCatRestaurant => 'Restaurante';

  @override
  String get placeCatFastFood => 'Comida rápida';

  @override
  String get placeCatBar => 'Bar';

  @override
  String get placeCatPub => 'Bar de tapas';

  @override
  String get placeCatConvenience => 'Tienda de conveniencia';

  @override
  String get placeCatSupermarket => 'Supermercado';

  @override
  String get placeCatDepartmentStore => 'Grandes almacenes';

  @override
  String get placeCatMall => 'Centro comercial';

  @override
  String get placeCatBakery => 'Panadería';

  @override
  String get placeCatBooks => 'Librería';

  @override
  String get placeCatClothes => 'Tienda de ropa';

  @override
  String get placeCatHairdresser => 'Peluquería';

  @override
  String get placeCatChemist => 'Droguería';

  @override
  String get placeCatPharmacy => 'Farmacia';

  @override
  String get placeCatHospital => 'Hospital';

  @override
  String get placeCatClinic => 'Clínica';

  @override
  String get placeCatDentist => 'Dentista';

  @override
  String get placeCatSchool => 'Escuela';

  @override
  String get placeCatUniversity => 'Universidad';

  @override
  String get placeCatLibrary => 'Biblioteca';

  @override
  String get placeCatBank => 'Banco';

  @override
  String get placeCatPostOffice => 'Oficina de correos';

  @override
  String get placeCatCinema => 'Cine';

  @override
  String get placeCatWorship => 'Lugar de culto';

  @override
  String get placeCatFuel => 'Gasolinera';

  @override
  String get placeCatHotel => 'Hotel';

  @override
  String get placeCatMuseum => 'Museo';

  @override
  String get placeCatAttraction => 'Atracción turística';

  @override
  String get placeCatPark => 'Parque';

  @override
  String get placeCatGym => 'Gimnasio';

  @override
  String get placeCatSports => 'Centro deportivo';

  @override
  String get placeCatShop => 'Tienda';

  @override
  String get placeCatOffice => 'Oficina';

  @override
  String get mapWidgetAskTitle => '¿Mostrar un botón en la pantalla de inicio?';

  @override
  String get mapWidgetAskBody =>
      'Puedes mostrar en la pantalla de inicio un botón para activar o desactivar el registro.\nAsí podrás cambiarlo al instante.\n\nTambién puedes añadirlo más tarde desde Ajustes.';

  @override
  String get mapDontShow => 'No mostrar';

  @override
  String get mapTutorialBody =>
      'El mapa muestra tu ubicación actual y el recorrido del día seleccionado.\n* Se necesita permiso de ubicación para registrar el historial de actividad.';

  @override
  String get mapTimeline => 'Línea de tiempo';

  @override
  String get mapTimelineTutorialBody =>
      'Aquí aparecen las estancias y desplazamientos del día.\nEl historial no siempre es exacto, así que puedes corregir nombres de lugares y medios de transporte con el botón del lápiz.\nEsta línea de tiempo se puede usar cuando pides a la IA que escriba tu diario.';

  @override
  String mapStayNumber(int number) {
    return 'Estancia $number';
  }

  @override
  String get mapNoHistory => 'No hay historial de actividad este día';

  @override
  String get mapDeleteStayTitle => '¿Eliminar esta estancia?';

  @override
  String get mapDeleteMoveTitle => '¿Eliminar este desplazamiento?';

  @override
  String get mapDeleteMessage =>
      'Los datos de ubicación de ese periodo también se borrarán del dispositivo. No se puede deshacer.';

  @override
  String get mapEditTransport => 'Editar medio de transporte';

  @override
  String get mapEditPlace => 'Editar lugar';

  @override
  String get mapPlacesLoading =>
      'Obteniendo los lugares visitados. Espera un momento.';

  @override
  String get mapChoosePlace => 'Elige el lugar visitado';

  @override
  String get mapNotInList => 'No está en la lista';

  @override
  String mapKeepName(String name) {
    return 'Mantener \"$name\"';
  }

  @override
  String get mapEnterManually => 'Escribirlo';

  @override
  String get mapResetAuto => 'Volver a automático';

  @override
  String get mapOsmCredit => 'Datos de lugares: © OpenStreetMap contributors';

  @override
  String get mapConnectionFailed => 'Falló la conexión';

  @override
  String get mapPlacesFailedBody =>
      'No se pudieron obtener los lugares visitados.\nInténtalo de nuevo cuando tengas conexión.';

  @override
  String get mapRetry => 'Reintentar';

  @override
  String get mapRegisterTitle => '¿Registrar este lugar?';

  @override
  String mapRegisterRenameBody(String name) {
    return 'Si lo registras, el nombre guardado cambiará a \"$name\".\nSi no, solo esta estancia será \"$name\".';
  }

  @override
  String mapRegisterNewBody(String name) {
    return 'A partir de ahora se mostrará \"$name\" cada vez que visites este lugar.\nSi no, solo esta estancia será \"$name\" y la próxima vez se buscará el lugar de nuevo.';
  }

  @override
  String get commonNo => 'No';

  @override
  String get commonYes => 'Sí';

  @override
  String get mapChooseTransport => 'Elige el medio de transporte';

  @override
  String get mapWriteOwnText => 'Escribir una descripción';

  @override
  String get mapTransportExample => 'Ej.: Fui en el coche de Ana';

  @override
  String get mapResetEstimate => 'Volver a la estimación automática';

  @override
  String get mapEditMoveText => 'Editar descripción del desplazamiento';

  @override
  String get mapEditPlaceName => 'Editar nombre del lugar';

  @override
  String get mapPlaceExample => 'Ej.: Casa, Café Central';

  @override
  String get mapPreviousDay => 'Día anterior';

  @override
  String get mapNextDay => 'Día siguiente';

  @override
  String get mapPlacesFetching => 'Obteniendo los lugares visitados…';

  @override
  String get mapSomePlacesFailed =>
      'No se pudieron obtener algunos lugares visitados';

  @override
  String get xRecallNotifTitle => 'Tus publicaciones (tuits) antiguas';

  @override
  String get xRecallNotifBody =>
      'Mira lo que publicaste (tuiteaste) en el pasado. Toca para verlo.';

  @override
  String get xRecallChannel => 'Publicaciones (tuits) antiguas';

  @override
  String get xFilterYear => 'Año';

  @override
  String get xFilterMonth => 'Mes';

  @override
  String get xFilterDay => 'Día';

  @override
  String get xFilterAll => 'Todos';

  @override
  String xDayNumber(int day) {
    return '$day';
  }

  @override
  String get xSearchHint => 'Buscar publicaciones';

  @override
  String get xGuide1Title => 'Solicita tu archivo en X';

  @override
  String get xGuide1Body =>
      'En X, abre \"Configuración y privacidad\" → \"Tu cuenta\" → \"Descargar un archivo de tus datos\".\nVerifica tu identidad y solicita el archivo.';

  @override
  String get xGuide2Title => 'Espera a que esté listo';

  @override
  String get xGuide2Body =>
      'Preparar el archivo puede tardar un día o más.\nCuando esté listo, X te avisará con una notificación o un correo.';

  @override
  String get xGuide3Title => 'Descarga el archivo';

  @override
  String get xGuide3Body =>
      'Descarga el archivo (ZIP) desde la misma pantalla.\nSi tienes muchas publicaciones, el archivo puede ser grande. Ten en cuenta los datos y el espacio libre.';

  @override
  String get xGuide4Title => 'Extrae solo tweets.js del ZIP';

  @override
  String get xGuide4Body =>
      'Abre el ZIP descargado con la app de archivos del dispositivo y extrae solo \"tweets.js\" de la carpeta \"data\".\nLos demás archivos no se usan. Descomprimir todo puede tardar bastante, así que recomendamos extraer solo \"tweets.js\".';

  @override
  String get xGuide5Title => 'Elige tweets.js en esta app';

  @override
  String get xGuide5Body =>
      'En la pantalla \"Importar archivo de X\", toca \"Elegir tweets.js\" y selecciona el \"tweets.js\" extraído.';

  @override
  String get xGuide6Title => 'Elige los años que importar';

  @override
  String get xGuide6Body =>
      'Se muestra el número de publicaciones encontradas por año.\nElige los años y toca \"Importar\".\nImportar la misma publicación otra vez no crea duplicados.';

  @override
  String get xGuideTitle => 'Cómo importar tu archivo';

  @override
  String get xGuideIntro =>
      'En X puedes descargar un archivo con tus publicaciones antiguas.\nImpórtalo en esta app para usarlas como material para tu diario.';

  @override
  String get xGuideNote =>
      'Los nombres de las pantallas y los pasos de X pueden cambiar.';

  @override
  String get xImportTutorialBody =>
      'Importa en esta app el archivo con tus publicaciones (tuits) antiguas descargado de X.\n\nLas publicaciones importadas sirven como material del diario y para los avisos diarios.';

  @override
  String get xImportTutorialHelp =>
      'Puedes consultar cómo importar el archivo en cualquier momento desde \"?\" arriba a la derecha.';

  @override
  String get xNoPostsFound =>
      'No se encontraron publicaciones. Elige tweets.js.';

  @override
  String get xBadFormat => 'No es un archivo tweets.js. Revisa el archivo.';

  @override
  String xReadFailed(String error) {
    return 'No se pudo leer el archivo: $error';
  }

  @override
  String xImported(int added, int skipped, String date) {
    return 'Se importaron $added publicaciones (omitidas por estar ya importadas: $skipped)\nPuedes elegir periodos del diario desde el $date';
  }

  @override
  String xImportFailed(String error) {
    return 'No se pudo importar: $error';
  }

  @override
  String get xChooseIn => 'En el archivo descargado de X, elige ';

  @override
  String get xChooseAfter => '.';

  @override
  String get xChooseFile => 'Elegir tweets.js';

  @override
  String get xSeeHowTo => 'Ver cómo importar';

  @override
  String get xLoadingLarge => 'Cargando… (los archivos grandes tardan)';

  @override
  String xFoundPosts(int count) {
    return 'Se encontraron $count publicaciones. Elige los años que importar.';
  }

  @override
  String xCount(int count) {
    return '$count';
  }

  @override
  String xImportCount(int count) {
    return 'Importar $count publicaciones';
  }

  @override
  String xProgress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get xDeletePostTitle => '¿Eliminar esta publicación?';

  @override
  String get xDeletePostBody =>
      'Solo se borra la copia importada en la app. La publicación en X se mantiene.';

  @override
  String get xPost => 'Publicación';

  @override
  String get xNoText => '(Sin texto)';

  @override
  String get xPhotoCandidates =>
      'Las fotos son candidatas encontradas por la fecha y hora de la publicación. Si no son, puedes elegir otras.';

  @override
  String get xPhotosChosen => 'Estas son las fotos que elegiste.';

  @override
  String get xResetPhotos => 'Volver a las sugerencias automáticas';

  @override
  String get xReply => 'Respuesta';

  @override
  String xReplyTo(String name) {
    return 'Respuesta a @$name';
  }

  @override
  String get xRetweet => 'Repost';

  @override
  String get xQuote => 'Cita';

  @override
  String xImages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count imágenes',
      one: '1 imagen',
    );
    return '$_temp0';
  }

  @override
  String get xHasVideo => 'Con vídeo';

  @override
  String get xDeleteAllTitle => '¿Eliminar todas las publicaciones importadas?';

  @override
  String get xDeleteAllBody =>
      'Solo se borran las copias importadas en la app. Las publicaciones en X y el archivo se mantienen.';

  @override
  String get xDeleteAllConfirm => 'Eliminar';

  @override
  String get xDeleteAll => 'Eliminar todo';

  @override
  String get xCountUnit => '';

  @override
  String get xNoImported => 'No hay publicaciones importadas';

  @override
  String get xNoMatch => 'No hay publicaciones que coincidan';

  @override
  String get xRecallEmpty =>
      'No hay publicaciones (tuits) que mostrar\nImpórtalas desde \"Importar archivo de X\" en Ajustes';

  @override
  String get xRecallNoSameDay =>
      'No se encontraron publicaciones (tuits) de esta misma fecha';

  @override
  String get xYearsAgoUnit => 'a';

  @override
  String xYearsAgoToday(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'Hoy hace $years años',
      one: 'Hoy hace 1 año',
    );
    return '$_temp0';
  }

  @override
  String get xRecallMore => 'Más publicaciones';

  @override
  String get xRecallRandom =>
      'Elegidas al azar entre tus publicaciones antiguas';

  @override
  String get xRecallSettingsIntro =>
      'Recibe cada día un aviso sobre las publicaciones (tuits) importadas de tu archivo de X.\nTócalo para ver tus publicaciones de este día hace 1 año, 2 años… y algunas al azar.';

  @override
  String get xRecallNotImported =>
      'Los avisos no están disponibles porque aún no has importado tu archivo de X.\nCuando lo importes, podrás activar el aviso diario.';

  @override
  String get xNotifyDaily => 'Avisar cada día';

  @override
  String get xNeedImport => 'Disponible tras importar tu archivo de X';

  @override
  String get xNotifyTime => 'Hora del aviso';

  @override
  String get xNotifNotReady =>
      'Los avisos no están listos. Vuelve a abrir la app e inténtalo de nuevo.';

  @override
  String get xNotifDenied =>
      'Los avisos no están permitidos. Permítelos en los ajustes del dispositivo.';

  @override
  String get xNotifFailed =>
      'No se pudo configurar el aviso. Inténtalo de nuevo.';
}
