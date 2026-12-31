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
      'El desarrollador de esta app es japonés, por lo que no podemos garantizar la calidad de los textos que la IA escribe en español. Puedes cambiar el idioma en Ajustes, en \"Idioma\".';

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
  String get tutorialSkip => 'Omitir';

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
  String get settingsAdPrivacy => 'Privacidad de los anuncios';

  @override
  String get settingsAdPrivacySubtitle =>
      'Cambia tu consentimiento para anuncios';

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
  String get settingsLocationAllowHelpIos =>
      'No se puede registrar porque el acceso a la ubicación no está permitido. Toca \"Abrir ajustes\" y, en \"Ubicación\" de la pantalla que aparece, elige permitirlo al usar la app o siempre.\n\nSi lo permites siempre, el registro continúa incluso después de cerrar la app por completo.';

  @override
  String get settingsLocationRevokeHelpIos =>
      'Desactiva el acceso a la ubicación en los Ajustes del dispositivo. Toca \"Abrir ajustes\" y, en \"Ubicación\" de la pantalla que aparece, elige no permitirlo. Si lo desactivas, no se podrá registrar el historial de actividad.';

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
      'Un modelo rápido que gasta pocos tokens cuando hay pocas fotos. Con muchas fotos, GPT puede gastar menos. Si no está disponible temporalmente, por ejemplo cuando lo usa mucha gente, la app espera un momento y lo reintenta automáticamente.';

  @override
  String get aiGeminiWriting =>
      'Tiende a ser fiel a lo que está en tu diario y rara vez añade cosas que no están. En periodos largos, la parte final puede parecerse al texto original del diario.';

  @override
  String get aiGeminiData =>
      'El contenido del diario que envías no se usa para entrenar los modelos de Google (puede guardarse un tiempo para comprobar abusos).';

  @override
  String get aiGptFeature =>
      'Un modelo de OpenAI. Es una IA de otra empresa distinta de Gemini y escribe de otra manera. Con muchas fotos, puede gastar menos tokens que Gemini.';

  @override
  String get aiGptWriting =>
      'Escribe con un estilo distinto al de Gemini. Puede añadir algún comentario que no está en tu diario, así que revísalo antes de guardar.';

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
  String get locationPermBodyIos =>
      'Mientras permitas el acceso a la ubicación, la app obtiene tu ubicación en segundo plano, incluso con la app cerrada.\n\nLa ubicación se usa para crear el registro de los lugares donde estuviste y tus desplazamientos (historial de actividad), y se guarda en el dispositivo. El historial puede usarse como material cuando pides a la IA que escriba tu diario.\n\nEl historial solo se envía al servicio de IA cuando lo eliges como material y pides a la IA que escriba tu diario. Si no lo eliges, no se envía.\n\nDurante el registro, un indicador en la parte superior de la pantalla muestra que se está usando tu ubicación. Para detener el registro, cambia en los Ajustes del dispositivo el acceso a la ubicación de esta app para no permitirlo.\n\nPermite el acceso a la ubicación en la confirmación que aparecerá a continuación.\n• Si eliges \"Permitir al usar la app\", el registro continúa aunque cierres la app.\n• Después, es posible que se te pregunte si quieres cambiar a \"Permitir siempre\". Con \"Permitir siempre\", el registro continúa incluso después de cerrar la app por completo.\n• Si no quieres que se obtenga la ubicación con la app cerrada, elige \"Permitir una vez\" (el registro se detiene al cerrar la app).';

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

  @override
  String get dcDiaryDate => 'Fecha del diario';

  @override
  String get dcDiaryDateBody => 'Elige la fecha del diario.';

  @override
  String get dcPeriod => 'Periodo del diario';

  @override
  String get dcPeriodBody =>
      'Elige el periodo de los sucesos que se incluirán en el diario.';

  @override
  String get dcModelTitle => 'IA que se usará';

  @override
  String get dcModelBody =>
      'Elige la IA que escribirá tu diario.\nToca \"Ver diferencias\" para ver los detalles.';

  @override
  String get dcUsageTitle => 'Uso de tokens';

  @override
  String get dcUsageBody =>
      'Muestra el uso de este mes y el límite.\nSi se agota el cupo gratuito mensual, consulta en \"Puntos y juegos\" de Ajustes cómo seguir usándola.';

  @override
  String get dcPhotos => 'Fotos';

  @override
  String get dcPhotosBody =>
      'Elige las fotos para la IA. La IA escribe el diario a partir de ellas.\nLas fotos elegidas se envían al servicio de IA.\nNo elijas fotos con datos personales, como direcciones o documentos.\nConsulta la Política de privacidad para más detalles.';

  @override
  String get dcSourcesTitle => 'Publicaciones de X, notas e historial';

  @override
  String get dcSourcesBody =>
      'Elige los datos que recibirá la IA para escribir tu diario.\nLo que elijas se envía al servicio de IA.\nEl historial de actividad incluye información de lugares, como tu casa.\nNo elijas nada que contenga datos personales.';

  @override
  String get dcStyle => 'Estilo';

  @override
  String get dcStyleBody =>
      'Elige cómo escribirá la IA tu diario.\nAdemás del estilo blog o las viñetas, puedes indicar el tuyo.';

  @override
  String get dcLengthTitle => 'Extensión aproximada';

  @override
  String get dcLengthBody =>
      'Puedes indicar una extensión aproximada. También puedes dejarlo en blanco.';

  @override
  String get dcNoteTitle => 'Algo más que decir a la IA';

  @override
  String get dcNoteBody =>
      'Puedes contarle a la IA más sobre el día o cómo prefieres que escriba.';

  @override
  String get dcGenerateTitle => 'Pedir a la IA que escriba';

  @override
  String get dcGenerateBody =>
      'La IA empieza a escribir tu diario.\nSi la estimación de tokens supera los que te quedan, no se podrá escribir.';

  @override
  String dcWriteWith(String model) {
    return 'Escribir con $model';
  }

  @override
  String get dcWhichDay => '¿De qué día?';

  @override
  String get dcMaterials => 'Material del diario';

  @override
  String get dcMaterialsNote => 'Solo se incluye el material utilizable';

  @override
  String get dcNoPosts => 'No hay publicaciones este día';

  @override
  String get dcMemos => 'Notas';

  @override
  String get dcNoMemos => 'No hay notas este día';

  @override
  String dcAddressCount(int count) {
    return 'Enviar también la dirección: $count';
  }

  @override
  String get dcCustomLabel => 'Cómo quieres que se escriba';

  @override
  String get dcCustomHint =>
      'Ej.: Céntrate en lo que comí, en tono cortés, unas 120 palabras';

  @override
  String dcNoteLabel(String model) {
    return 'Algo más que decir a $model';
  }

  @override
  String get dcNoteHint =>
      'Ej.: Céntrate en lo bien que lo pasé. Añade un índice';

  @override
  String dcGenerateWith(String model) {
    return 'Pedir a $model que escriba el diario';
  }

  @override
  String dcEstimate(String estimate, String remaining) {
    return 'Tokens estimados: unos $estimate (quedan $remaining)';
  }

  @override
  String get commonLoading => 'Cargando…';

  @override
  String dcSelectedOf(int total, int selected) {
    return '$selected de $total seleccionados';
  }

  @override
  String get dcWriteSelfTitle => 'Escribirlo tú';

  @override
  String get dcWriteSelfBody =>
      'Elige la fecha, escribe el título y el texto, añade fotos y guarda.';

  @override
  String get dcAiTitle => 'Pedir a la IA que escriba tu diario';

  @override
  String get dcAiBody =>
      'Abre la pantalla para que la IA escriba tu diario. Elige historial de actividad, fotos, publicaciones de X, notas y más, y la IA lo escribe.';

  @override
  String get dcReviewTitle => 'Crear un resumen';

  @override
  String get dcReviewBody =>
      'Abre la pantalla de resúmenes. Crea uno a partir de varios diarios, en estilo blog, lista de sucesos, etc.';

  @override
  String get dcCreateTitle => 'Crear diario';

  @override
  String get dcTitleHint => 'Tu día en pocas palabras';

  @override
  String get dcBodyHint => 'Escribe libremente lo que pasó y lo que sentiste';

  @override
  String get dcSaved => 'Diario guardado';

  @override
  String get dcAiHelp => 'Ayuda de la IA';

  @override
  String get styleDiary => 'Diario';

  @override
  String get styleDiaryDesc =>
      'Convierte lo que pasó en el día en una entrada de diario';

  @override
  String get styleBlog => 'Estilo blog';

  @override
  String get styleBlogDesc =>
      'Escrito como un artículo, con subtítulos (ideal para viajes o varios días)';

  @override
  String get styleRecord => 'Cronología';

  @override
  String get styleRecordDesc =>
      'Enumera los sucesos por orden de hora, sin adornos';

  @override
  String get styleBullets => 'Viñetas';

  @override
  String get styleBulletsDesc => 'Enumera los sucesos en viñetas';

  @override
  String get styleCustom => 'Personalizado';

  @override
  String get styleCustomDesc => 'Describe cómo quieres que se escriba';

  @override
  String get summaryChronicle => 'Unir los diarios';

  @override
  String get summaryChronicleDesc =>
      'Une los diarios tal cual por fecha, sin IA (no gasta tokens)';

  @override
  String get summaryList => 'Lista de sucesos';

  @override
  String get summaryListDesc => 'Enumera los sucesos de cada día en viñetas';

  @override
  String get summaryBrief => 'Artículo (blog breve)';

  @override
  String get summaryBriefDesc =>
      'Estilo blog más breve, con los sucesos más memorables y sus fechas';

  @override
  String get summaryReading => 'Artículo (estilo blog)';

  @override
  String get summaryReadingDesc =>
      'Dividido en capítulos por tema, detallado como un blog, sin omitir nada';

  @override
  String get lengthLabel => 'Extensión aproximada en palabras (opcional)';

  @override
  String lengthHint(int example) {
    return 'Ej.: $example';
  }

  @override
  String get lengthHelper =>
      'Es solo orientativo. El resultado puede no coincidir.';

  @override
  String photosSelected(int count) {
    return '$count seleccionadas';
  }

  @override
  String periodDays(String start, String end, int days) {
    return '$start – $end ($days días)';
  }

  @override
  String get sdDiaries => 'Diarios que se usarán';

  @override
  String get sdDiariesBody =>
      'Elige los diarios que usará el resumen.\nSe necesitan al menos 2. Puedes elegir un mes o un año entero.\nEl contenido de los diarios elegidos se envía al servicio de IA (\"Unir los diarios\" no usa IA, así que no se envía nada).';

  @override
  String get sdModelBody =>
      'Elige la IA que escribirá el resumen.\nToca \"Ver diferencias\" para ver los detalles.';

  @override
  String get sdStyleBody =>
      'Elige cómo se escribirá el resumen.\nAdemás del estilo blog o las viñetas, puedes indicar el tuyo.\n\"Unir los diarios\" los une sin IA, así que no gasta tokens.';

  @override
  String get sdConsult => 'Consultar la estructura';

  @override
  String get sdConsultBody =>
      'Pregunta a la IA qué estilo encaja con los diarios elegidos.';

  @override
  String get sdLengthBody =>
      'Puedes indicar una extensión aproximada. También puedes dejarlo en blanco.';

  @override
  String get sdNoteBody =>
      'Puedes decirle a la IA qué tipo de resumen quieres o cómo prefieres que se escriba.';

  @override
  String get sdGenerateBody =>
      'La IA empieza a escribir el resumen.\nSi la estimación de tokens supera los que te quedan, no se podrá.';

  @override
  String get sdTitle => 'Crear resumen';

  @override
  String get sdChosen => 'Diarios elegidos';

  @override
  String get sdNoDiaries => 'Aún no hay diarios';

  @override
  String get sdCustomHint =>
      'Ej.: Solo sobre el trabajo, en tono cortés, unas 300 palabras';

  @override
  String sdConsultWith(String model) {
    return 'Consultar la estructura con $model';
  }

  @override
  String get sdNoteHint =>
      'Ej.: Que se note cómo cambió todo este año. Añade un índice';

  @override
  String sdGenerateWith(String model) {
    return 'Pedir a $model que escriba el resumen';
  }

  @override
  String sdMinCount(int count) {
    return 'Elige al menos $count diarios';
  }

  @override
  String get sdNeedCustom =>
      'Si eliges \"Personalizado\", describe cómo quieres que se escriba';

  @override
  String get sdNoTokens => 'No usa IA, así que no gasta tokens';

  @override
  String get rsBackTitle => '¿Seguro que quieres volver?';

  @override
  String get rsBackMessage =>
      'No se ha guardado, así que el diario de la IA se perderá.\nLos tokens usados no se devuelven.';

  @override
  String get rsStay => 'Quedarme aquí';

  @override
  String get rsCheckAi => 'Revisar el diario de la IA';

  @override
  String get rsCheck => 'Revisar el diario';

  @override
  String get rsCopy => 'Copiar';

  @override
  String get rsSave => 'Guardar así';

  @override
  String get rsCopied => 'Título y texto copiados';

  @override
  String get rsBackToInput => 'Volver a la pantalla anterior';

  @override
  String get rsAiNote =>
      'Lo ha escrito la IA. Edítalo si hace falta y luego guárdalo.';

  @override
  String get rsJoinNote =>
      'Los diarios elegidos unidos por fecha. Edítalo si hace falta y guárdalo.';

  @override
  String rsCharCount(int count) {
    return '$count caracteres';
  }

  @override
  String rsWordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count palabras',
      one: '1 palabra',
    );
    return '$_temp0';
  }

  @override
  String csTitle(String model) {
    return 'Estructura con $model';
  }

  @override
  String csUsage(String used, String limit, String remaining) {
    return 'Este mes: $used / $limit tokens (quedan $remaining)';
  }

  @override
  String csThisConsult(String tokens) {
    return 'Unos $tokens tokens en esta consulta';
  }

  @override
  String csThisMessage(String tokens) {
    return 'Unos $tokens tokens en este intercambio';
  }

  @override
  String get csProposal => 'Estilo sugerido';

  @override
  String get csUseThis => 'Usar este estilo';

  @override
  String csThinking(String model) {
    return '$model está pensando…';
  }

  @override
  String get csResend => 'Volver a enviar';

  @override
  String get csLimitReached =>
      'Has alcanzado el límite de uso de IA de este mes y no puedes enviar';

  @override
  String csHint(String model) {
    return 'Mensaje para $model (ej.: más corto)';
  }

  @override
  String get gfAdTitle => '¿Ver un anuncio?';

  @override
  String get gfAdBody =>
      'Para que la IA escriba tu diario, tienes que ver un anuncio (vídeo) hasta el final.';

  @override
  String gfAdHeavyNote(String tokens) {
    return 'Si se gastan más de $tokens tokens, es posible que también se muestre un anuncio después de guardar el diario.';
  }

  @override
  String get gfWatchAd => 'Ver anuncio';

  @override
  String get gfAdIncomplete =>
      'Ve el anuncio hasta el final para que la IA escriba tu diario';

  @override
  String gfRemaining(String tokens) {
    return ' (quedan $tokens este mes)';
  }

  @override
  String get gfConsultTitle => '¿Consultar la estructura con la IA?';

  @override
  String gfConsultBody(String estimate, String remaining) {
    return 'Se enviará a la IA el contenido de los diarios elegidos. Tokens estimados: unos $estimate$remaining.\nEn los siguientes mensajes no se reenvía todo el texto, así que se gasta menos, pero si te quedas sin tokens a mitad, no podrás enviar más.\nEs posible que se muestre un anuncio antes de empezar la consulta.';
  }

  @override
  String get gfConsult => 'Consultar';

  @override
  String get tsTitle => 'No hay suficientes tokens';

  @override
  String tsBody(String estimated, String remaining, String photo) {
    return 'Se calcula que este diario necesitará unos $estimated tokens (estimación). Te quedan $remaining este mes.\n\nCon menos fotos o un periodo más corto se necesita menos. Cada foto gasta unos $photo tokens.\n\nEl cupo gratuito mensual se restablece el día 1 del mes que viene. Espera hasta entonces o gana puntos en los juegos y canjéalos por tokens.';
  }

  @override
  String get gpWriting => 'Escribiendo el diario…';

  @override
  String get gpProcessing => 'Procesando…';

  @override
  String get gpBusy => 'La IA está ocupada y puede tardar. Espera, por favor.';

  @override
  String get gpGauge =>
      'La barra es orientativa. Más fotos o diarios tardan más.';

  @override
  String get joinDiary => 'Diario';

  @override
  String joinMonth(String month) {
    return 'Diario de $month';
  }

  @override
  String joinRange(String start, String end) {
    return 'Diario de $start a $end';
  }

  @override
  String csFallbackBrief(int count, String titles) {
    return '$count diarios. Lista de títulos:\n$titles';
  }

  @override
  String selDiaries(int selected, int total) {
    return 'Diario ($selected/$total)';
  }

  @override
  String selMemos(int selected, int total) {
    return 'Notas ($selected/$total)';
  }

  @override
  String selPosts(int selected, int total) {
    return 'Publicaciones de X ($selected/$total)';
  }

  @override
  String selTimeline(int selected, int total) {
    return 'Historial ($selected/$total)';
  }

  @override
  String get selDeselectShown => 'Desmarcar los mostrados';

  @override
  String get selSelectShown => 'Seleccionar los mostrados';

  @override
  String get selDeselectAll => 'Desmarcar todo';

  @override
  String get selSelectAll => 'Seleccionar todo';

  @override
  String selTooLong(String chars, String limit) {
    return 'Los diarios elegidos son demasiado largos ($chars/$limit caracteres). Elige menos.';
  }

  @override
  String selConfirmCount(int count) {
    return 'Listo ($count)';
  }

  @override
  String get selNoTitle => '(Sin título)';

  @override
  String get selPhotosLoadFailed =>
      'No se pudieron cargar las fotos. Permite el acceso a las fotos.';

  @override
  String selPhotosTitle(int count) {
    return 'Elegir fotos ($count)';
  }

  @override
  String get selNoPhotos => 'No hay fotos';

  @override
  String get selNoPhotosPeriod => 'No hay fotos tomadas en este periodo';

  @override
  String get selSendAddress => 'Enviar también la dirección';

  @override
  String selSendContent(String address) {
    return 'Se enviará: $address';
  }

  @override
  String get selNoSendFacility =>
      'No se envía (solo se envía el nombre del lugar)';

  @override
  String get selNoSendPlace => 'No se envía (la IA no sabrá el lugar)';

  @override
  String get selAddressHelp =>
      'Activa \"Enviar también la dirección\" (aparece al seleccionar) solo en las estancias que lo necesiten.\nEn viajes, enviar la dirección ayuda a la IA a escribir un diario más detallado.\nNo envíes direcciones que sean datos personales, como tu casa, trabajo o escuela.';

  @override
  String get selSendAllAddresses =>
      'Enviar las direcciones de todas las estancias mostradas';

  @override
  String get selDeselectDay => 'Desmarcar este día';

  @override
  String get selSelectDay => 'Seleccionar todo el día';

  @override
  String get selDeselectMonth => 'Desmarcar este mes';

  @override
  String get selSelectMonth => 'Seleccionar todo el mes';

  @override
  String get photoLoadFailed => 'No se pudo cargar la foto';

  @override
  String get errLimitReached =>
      'Has alcanzado el límite de uso de IA de este mes';

  @override
  String get errTimeoutGenerate =>
      'Tardó demasiado y no se pudo crear. Reduce la extensión o espera un poco e inténtalo de nuevo.';

  @override
  String get errEmptyMaybeUsed =>
      'La respuesta de la IA llegó vacía y no se creó nada. Inténtalo de nuevo (puede que se hayan usado tokens).';

  @override
  String get errEmptyNotUsed =>
      'La respuesta de la IA llegó vacía y no se creó nada. No se usaron tokens. Inténtalo de nuevo.';

  @override
  String get errBusy =>
      'La IA parece ocupada. No se usaron tokens. Espera un poco e inténtalo de nuevo.';

  @override
  String get errUpload => 'No se pudieron subir las fotos';

  @override
  String get errGenerate => 'No se pudo crear';

  @override
  String get errTimeoutSend =>
      'Tardó demasiado y no se pudo enviar. Espera un poco e inténtalo de nuevo.';

  @override
  String get errSend => 'No se pudo enviar';

  @override
  String get settingsNotificationSection => 'Notificaciones';

  @override
  String get settingsNotificationAllow => 'Permitir notificaciones';

  @override
  String get settingsNotificationAllowSubtitle =>
      'Recibe avisos sobre las respuestas a tus consultas y más';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get aiConsentTitle => 'Antes de enviar a la IA';

  @override
  String get aiConsentBody =>
      'Para que la IA escriba por ti, se envía lo siguiente a un servicio de IA externo.\n\n■ Qué se envía\n• Las fotos que elegiste (la imagen y la fecha y hora; no se envía el lugar)\n• Las notas y publicaciones de X que elegiste\n• El historial de actividad que elegiste (nombres de lugares, horas y trayectos; direcciones si eliges enviarlas)\n• Los diarios usados para el resumen o la consulta\n• Tus instrucciones para la IA, como el estilo de escritura\n\n■ A quién se envía\nSe envía a través del servidor del desarrollador (Amazon Web Services) a la IA que elegiste:\n• Gemini: Google\n• GPT: OpenAI\nEl texto también se envía al servicio Moderation de OpenAI para comprobar si hay contenido inapropiado.\n\nEl contenido no se usa para entrenar modelos de IA. Puede guardarse durante un tiempo para detectar abusos.\nSi no aceptas, no se envía nada.';

  @override
  String aiConsentRecipient(String recipient) {
    return 'Esta vez se envía a: $recipient';
  }

  @override
  String get aiConsentAgree => 'Aceptar y enviar';

  @override
  String get aiConsentAgreeAlways => 'Aceptar y enviar (no volver a preguntar)';

  @override
  String get aiConsentDecline => 'No acepto';

  @override
  String get aiRecipientGemini => 'Google (Gemini)';

  @override
  String get aiRecipientGpt => 'OpenAI (GPT)';

  @override
  String aiSendNotice(String recipient) {
    return 'Lo que elegiste se enviará a $recipient';
  }

  @override
  String get settingsAiConfirm => 'Confirmar antes de enviar a la IA';

  @override
  String get settingsAiConfirmSubtitle =>
      'Revisa cada vez qué se envía y a quién';

  @override
  String get ageBlockedTitle => 'No puedes usar esta app';

  @override
  String get ageBlockedBody =>
      'Esta app es para personas de 13 años o más. Según la información de edad de tu cuenta, no puedes usarla. Gracias por tu comprensión.';
}
