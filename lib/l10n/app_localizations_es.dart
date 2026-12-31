// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get common_cancel => 'Cancelar';

  @override
  String get common_confirm => 'Confirmar';

  @override
  String get common_back => 'Volver';

  @override
  String get common_save => 'Guardar';

  @override
  String get common_loading => 'Cargando...';

  @override
  String get common_error => 'Algo salió mal.';

  @override
  String get common_retry => 'Reintentar';

  @override
  String get home_title => 'Ingredient Detective';

  @override
  String get home_scanButton => 'Escanear';

  @override
  String get home_inputButton => 'Entrada manual';

  @override
  String get profile_language => 'Idioma';

  @override
  String get profile_signOut => 'Cerrar sesión';

  @override
  String get profile_healthProfile => 'Perfil de salud';

  @override
  String get profile_editProfile => 'Editar datos de salud';

  @override
  String get profile_subscription => 'Suscripción';

  @override
  String get profile_help => 'Ayuda';

  @override
  String get profile_privacyPolicy => 'Política de privacidad';

  @override
  String get profile_deleteAccount => 'Eliminar cuenta';

  @override
  String get analysis_score => 'Puntuación de salud';

  @override
  String get analysis_compliance => 'Revisión de la etiqueta';

  @override
  String get analysis_complianceNoObviousIssue =>
      'No hay problemas obvios encontrados';

  @override
  String get analysis_complianceCheckLabel => 'Compruebe la etiqueta';

  @override
  String get analysis_complianceInsufficient => 'No hay suficiente información';

  @override
  String get analysis_scoreBasis => 'Desglose de la puntuación';

  @override
  String get analysis_scoreBasisHighRiskAdditive => 'Aditivos de alto riesgo';

  @override
  String get analysis_scoreBasisCautionAdditive => 'Aditivos para ver';

  @override
  String get analysis_scoreBasisAdditiveCount => 'Muchos aditivos';

  @override
  String get analysis_scoreBasisSugarFirst =>
      'Azúcar en los primeros tres ingredientes';

  @override
  String get analysis_scoreBasisSaltFirst =>
      'Sal/sodio en los tres primeros ingredientes';

  @override
  String get analysis_scoreBasisFatFirst =>
      'Aceite/grasa en los tres primeros ingredientes';

  @override
  String get analysis_scoreBasisUltraProcessed =>
      'Contiene aromas, colorantes y espesantes';

  @override
  String get analysis_scoreBasisProcessingHigh => 'Procesamiento elevado';

  @override
  String get analysis_basisVerified => 'Referencia';

  @override
  String get analysis_basisUnverified => 'Juicio modelo';

  @override
  String get analysis_streamWaitingHeader =>
      'Leyendo la lista de ingredientes...';

  @override
  String get analysis_streamGenerating =>
      'Analizando ingredientes uno por uno...';

  @override
  String analysis_quotaRemaining(Object count) {
    return '$count análisis dejados hoy';
  }

  @override
  String get analysis_quotaExceeded =>
      'Límite diario alcanzado. Por favor, intente de nuevo mañana.';

  @override
  String get analysis_rateLimited =>
      'Demasiadas peticiones, por favor intente de nuevo en breve.';

  @override
  String get analysis_cachedHint =>
      'Esta lista de ingredientes se analizó antes; los resultados son reutilizados';

  @override
  String get analysis_retry => 'Reintentar';

  @override
  String get analysis_errorGeneric =>
      'El análisis falló. Por favor, intente de nuevo más tarde.';

  @override
  String get analysis_errorTimeout => 'El análisis ha sido cedido.';

  @override
  String get analysis_errorOutput =>
      'El modelo devolvió un resultado inesperado. Por favor inténtelo de nuevo.';

  @override
  String get analysis_errorNoIngredients =>
      'No se detectaron ingredientes. Retomar la foto o introducirlos manualmente.';

  @override
  String get analysis_errorImageTooLarge =>
      'La imagen es demasiado grande o no soportada. Por favor compruebe y vuelva a entrar.';

  @override
  String get analysis_warnings => 'Advertencias';

  @override
  String get analysis_overallAssessment => 'Evaluación general';

  @override
  String get analysis_personalizedAdvice => 'Consejos para usted';

  @override
  String get analysis_streamAdvice => 'Preparando consejos dietéticos...';

  @override
  String get analysis_recommendations => 'Recomendaciones';

  @override
  String get analysis_ingredients => 'Ingredientes';

  @override
  String get analysis_processing => 'Nivel de procesamiento';

  @override
  String get error_sessionExpired =>
      'Sesion expirada. Por favor, ingrese de nuevo.';

  @override
  String get error_ocrFailed => 'El reconocimiento de OCR falló';

  @override
  String get error_analysisFailed => 'El análisis falló';

  @override
  String get error_networkError =>
      'Error de red. Por favor, revise su conexión.';

  @override
  String get error_unknown => 'Se produjo un error desconocido';

  @override
  String get error_unauthorized => 'Usted no tiene permiso para esta acción';

  @override
  String get error_fetchHistoryFailed => 'No se pudo cargar el historial';

  @override
  String get error_deleteFailed => 'Eliminar falló';

  @override
  String get error_accountDeleteFailed => 'La supresión de la cuenta falló';

  @override
  String get error_subscriptionFailed => 'No se pudo consultar la suscripción';

  @override
  String get error_syncSubscriptionFailed =>
      'No se pudo sincronizar la suscripción';

  @override
  String get error_notConfigured => 'Backend API no configurado';

  @override
  String get error_analysisResultFailed => 'No se pudo obtener el resultado';

  @override
  String get home_startAnalysis => 'Iniciar análisis';

  @override
  String get home_history => 'Historial';

  @override
  String get home_profile => 'Perfil';

  @override
  String get home_tagline =>
      'Escaneo de ingredientes, obtener información sobre salud';

  @override
  String get home_permissionTest => 'Prueba de admisión';

  @override
  String get home_analysisTab => 'Escanear';

  @override
  String get home_historyTab => 'Historial';

  @override
  String get guest_trial =>
      'Prueba un análisis gratis sin cuenta. El resultado no se guarda.';

  @override
  String get guest_mealUpload =>
      'Al confirmar, se enviará la foto de tu comida a Qwen. Evita fotos con datos personales.';

  @override
  String get camera_loginPrompt =>
      'Ya usaste la prueba gratuita. Inicia sesión para continuar.';

  @override
  String get camera_loginRegister => 'Iniciar sesión / Crear cuenta';

  @override
  String get camera_proExclusive => 'Exclusivo';

  @override
  String get camera_proDescription =>
      'El análisis ingrediente es una función Pro, incluyendo el escaneo fotográfico, la subida del álbum y la entrada manual. Todavía puedes usar historia, perfil y otras características.';

  @override
  String get camera_later => 'Más tarde';

  @override
  String get camera_upgradePro => 'Pasar a Pro';

  @override
  String get camera_cropTitle => 'Seleccionar área de ingrediente';

  @override
  String get camera_confirm => 'Confirmar';

  @override
  String get camera_ocrFailedMessage =>
      'No se puede extraer el texto del ingrediente de esta imagen. Pruebe una foto más clara de la lista de ingredientes, o introduzca los ingredientes manualmente.';

  @override
  String get camera_ocrError => 'El reconocimiento de OCR falló';

  @override
  String get camera_manualInputError =>
      'Por favor ingrese al menos un ingrediente';

  @override
  String get camera_manualInputTitle => 'Entrada Ingrediente Manual';

  @override
  String get camera_imagePrefix => 'Imagen:';

  @override
  String get camera_productName => 'Nombre del producto (opcional)';

  @override
  String get camera_ingredientsLabel => 'Ingredientes';

  @override
  String get camera_ingredientsHint =>
      'por ejemplo, harina, azúcar, aceite vegetal, sal, sabor';

  @override
  String get camera_continueAnalysis => 'Análisis de continuidad';

  @override
  String get camera_error => 'Error';

  @override
  String get camera_preparing => 'Preparación del análisis';

  @override
  String get camera_whatYouGet => 'Lo que consigues';

  @override
  String get camera_healthScoreTitle => 'Evaluación de la puntuación de salud';

  @override
  String get camera_healthScoreDesc =>
      'Vea si esta comida vale su atención antes de decidir comprar.';

  @override
  String get camera_ingredientAnalysisTitle => 'Análisis de ingredientes';

  @override
  String get camera_ingredientAnalysisDesc =>
      'No solo identificando nombres, sino explicando el papel real de cada ingrediente.';

  @override
  String get camera_healthReminderTitle => 'Avisos según tu perfil de salud';

  @override
  String get camera_healthReminderDesc =>
      'Consejos más específicos para los usuarios que manejan el azúcar, el peso o las condiciones crónicas.';

  @override
  String get camera_proActive =>
      'Pro es activo. Análisis de fotos y textos desbloqueado.';

  @override
  String get camera_proLocked =>
      'Pro no activado. Las características de análisis están bloqueadas.';

  @override
  String get camera_upgrade => 'Actualización';

  @override
  String get camera_takePhotoDesc =>
      'Abrir cámara previsualización para capturar la lista de ingredientes directamente.';

  @override
  String get camera_recommended => 'Fotografiar ingredientes';

  @override
  String get camera_fromGallery => 'Galería';

  @override
  String get camera_galleryDesc =>
      'Subir imágenes de paquetes existentes para el reconocimiento y análisis.';

  @override
  String get camera_manualInputDesc =>
      'Introduzca el nombre del producto y el texto del ingrediente manualmente cuando no hay imagen clara disponible.';

  @override
  String get camera_manualInputButton => 'Entrada manual';

  @override
  String get camera_photoTipsTitle => 'Cómo obtener una foto más clara';

  @override
  String get camera_mealTips =>
      'Fitar toda la placa en el marco. Puede fotografiar varios platos juntos y ajustar cada porción después.';

  @override
  String get camera_mealNote =>
      'El aceite y los ingredientes ocultos son difíciles de ver. La gama de calorías es una estimación.';

  @override
  String get camera_packageTips =>
      'Aplanar el paquete y enfrentar la cámara directamente en la etiqueta. Evite el brillo e incluya toda la lista de ingredientes.';

  @override
  String get camera_packageNote =>
      'Revisar y editar los ingredientes antes de revisar el procesamiento, notas de etiquetas y consejos dietéticos.';

  @override
  String get login_subtitleSignUp => 'Crear una cuenta para empezar';

  @override
  String get login_subtitleSignIn =>
      'Inicia sesión para guardar y revisar tus análisis.';

  @override
  String get login_emailLogin => 'Inicie sesión con Email';

  @override
  String get login_emailLabel => 'Correo electrónico';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired =>
      'Por favor, introduzca su correo electrónico';

  @override
  String get login_emailInvalid =>
      'Por favor, introduzca un correo electrónico válido';

  @override
  String get login_passwordLabel => 'Contraseña';

  @override
  String get login_passwordHint => 'Al menos 6 caracteres';

  @override
  String get login_passwordRequired => 'Por favor, introduzca su contraseña';

  @override
  String get login_passwordMinLength =>
      'Contraseña debe ser por lo menos 6 caracteres';

  @override
  String get login_confirmPasswordLabel => 'Confirmar contraseña';

  @override
  String get login_confirmPasswordHint => 'Vuelve a introducir tu contraseña';

  @override
  String get login_confirmPasswordRequired =>
      'Por favor, confirme su contraseña';

  @override
  String get login_passwordsNotMatch => 'Las contraseñas no coinciden';

  @override
  String get login_forgotPassword => '¿Olvidó la contraseña?';

  @override
  String get login_forgotPasswordTitle => 'Restablecer contraseña';

  @override
  String get login_forgotPasswordLabel => 'Correo electrónico';

  @override
  String get login_forgotPasswordHint =>
      'Introduzca su correo electrónico registrado';

  @override
  String get login_forgotPasswordSend => 'Enviar correo electrónico';

  @override
  String get login_forgotPasswordInvalidEmail =>
      'Por favor, introduzca una dirección de correo electrónico válida';

  @override
  String get login_signUpButton => 'Crear cuenta';

  @override
  String get login_signInButton => 'Iniciar sesión';

  @override
  String get login_toggleSignUp => '¿No tienes una cuenta?';

  @override
  String get login_toggleSignIn => '¿Ya tiene una cuenta?';

  @override
  String get login_agreementSignUp =>
      'Al registrarse, usted está de acuerdo con nuestro';

  @override
  String get login_agreementSignIn =>
      'Al continuar, usted está de acuerdo con nuestro';

  @override
  String get login_termsOfService => 'Términos del servicio';

  @override
  String get login_privacyPolicy => 'Política de privacidad';

  @override
  String get login_and => 'y';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed =>
      'Firma de Google falló, por favor intente de nuevo';

  @override
  String get login_appleFailed =>
      'Firme de Apple falló, por favor inténtelo de nuevo';

  @override
  String get analysis_scoreExcellent => 'Excelente';

  @override
  String get analysis_scoreGood => 'Bueno';

  @override
  String get analysis_scoreFair => 'Regular';

  @override
  String get analysis_scorePoor => 'Atención';

  @override
  String get analysis_processingLight => 'Poco procesado';

  @override
  String get analysis_processingMedium => 'Moderadamente procesado';

  @override
  String get analysis_processingHigh => 'Muy procesado';

  @override
  String get analysis_processingUnknown => 'Desconocido';

  @override
  String get analysis_ingredientHigh => 'Alto riesgo';

  @override
  String get analysis_ingredientSafe => 'Seguro';

  @override
  String get analysis_ingredientCaution => 'Atención';

  @override
  String get analysis_ingredientAdditive => 'Aditivo';

  @override
  String get analysis_ingredientNormal => 'Normal';

  @override
  String get analysis_unknownFood => 'Comida desconocida';

  @override
  String get analysis_pendingModel => 'Respuesta del modelo pendiente';

  @override
  String get analysis_processingLabel => 'Procesamiento';

  @override
  String get analysis_resultTitle => 'Resultado del análisis';

  @override
  String get analysis_ingredientSection => 'Análisis de ingredientes';

  @override
  String get analysis_fieldFunction => 'Función';

  @override
  String get analysis_fieldNutrition => 'Nutrición';

  @override
  String get analysis_fieldComplianceProcessing => 'Cumplimiento/Procesamiento';

  @override
  String get analysis_fieldRisk => 'Riesgo';

  @override
  String get analysis_fieldAdvice => 'Consejo';

  @override
  String get analysis_expandAll => 'Mostrar todos los ingredientes';

  @override
  String get analysis_collapseAll => 'Ingredientes de colapso';

  @override
  String analysis_itemsRemaining(Object count) {
    return '$count más ingredientes ocultos';
  }

  @override
  String get analysis_generatingDetails =>
      'Se está generando un análisis detallado de ingredientes, por favor espere.';

  @override
  String get analysis_noDetails =>
      'Aún no hay información detallada sobre los ingredientes.';

  @override
  String get analysis_detailFailed => 'El análisis detallado falló';

  @override
  String get analysis_detailGenerating => 'Suplemento de análisis detallado';

  @override
  String get analysis_detailError =>
      'Error de actualización del resultado detallado';

  @override
  String get analysis_detailFailedMessage =>
      'El modelo no devolvió los resultados estructurados utilizables. Por favor vuelva a iniciar el análisis.';

  @override
  String get analysis_detailGeneratingMessage =>
      'Los resultados preliminares están disponibles. Se complementa el análisis detallado. Puede esperar o refrescar manualmente.';

  @override
  String get analysis_detailErrorMessage =>
      'El último refresco fue infructuoso, pero los resultados mostrados no son afectados. Prueba de nuevo más tarde.';

  @override
  String get analysis_generating => 'Generación';

  @override
  String get analysis_refetch => 'Resultados de la restitución';

  @override
  String get analysis_refreshDetails => 'Detalles del refresco';

  @override
  String get analysis_extraInfo => 'Información complementaria';

  @override
  String get analysis_extraDesc =>
      'Análisis de reclamaciones adicionales y estado de actualización mostrado aquí.';

  @override
  String get analysis_disclaimer => 'Descargo';

  @override
  String get analysis_disclaimerContent =>
      'Este análisis es generado por un modelo AI de la lista de ingredientes y fuentes públicas. Es sólo para referencia y no es asesoramiento médico o legal.\nInformación aditiva de alimentos referencias GB 2760-2024 y fuentes públicas.\nEl cumplimiento regulatorio es determinado por los reguladores y la etiqueta del producto.\nConsulte a un médico o dietista para tener problemas de salud específicos.';

  @override
  String get analysis_reportClaimTitle => 'Análisis de las reclamaciones';

  @override
  String get analysis_reportPollTitle => 'Estado de la votación';

  @override
  String get analysis_reportPollError => 'Último error de refresco';

  @override
  String get analysis_reportDetailTitle => 'Análisis detallado';

  @override
  String get analysis_reportDetailError =>
      'Análisis detallado de ingredientes falló';

  @override
  String get analysis_labelCompliance => 'Cumplimiento';

  @override
  String get analysis_labelProcessing => 'Procesamiento';

  @override
  String get history_sourceImage => 'Escáneos de imagen';

  @override
  String get history_sourceManual => 'Entrada manual';

  @override
  String get history_sourceDefault => 'Análisis de Ingredientes';

  @override
  String get history_all => 'Todos';

  @override
  String get history_meals => 'Calorías';

  @override
  String get history_adjusted => 'Porción ajustada';

  @override
  String get history_title => 'Análisis de historia';

  @override
  String get history_description =>
      'Pulse para obtener detalles, tire para refrescar o girar a la izquierda para eliminar.';

  @override
  String history_metricTotal(Object count) {
    return 'Total $count';
  }

  @override
  String history_metricHealthy(Object count) {
    return 'Saludable $count';
  }

  @override
  String history_metricAttention(Object count) {
    return 'Atención $count';
  }

  @override
  String get history_emptyTitle => 'No hay historia de análisis todavía';

  @override
  String get history_emptyDesc =>
      'Tome una foto de comida o ingrediente para guardar su primer resultado.';

  @override
  String get history_deleteTitle => 'Confirmación Borrador';

  @override
  String get history_deleteContent =>
      '¿Estás seguro de que quieres borrar este registro de análisis?';

  @override
  String get history_delete => 'Eliminar';

  @override
  String get history_deleteSuccess => 'Suprimido con éxito';

  @override
  String get history_unnamedProduct => 'Producto sin nombre';

  @override
  String history_ingredientCount(Object count) {
    return '$count ingredientes';
  }

  @override
  String get duel_loginPrompt => 'Inicia sesión para participar en los duelos';

  @override
  String get duel_loginDesc =>
      'Colecciona cartas, reta a otros detectives y consulta tus resultados.';

  @override
  String get camera_ocrUnavailable =>
      'El reconocimiento de texto no está disponible. Pruebe de nuevo más tarde o introduzca los ingredientes manualmente.';

  @override
  String get history_loginPrompt =>
      'Inicie sesión para ver historia del análisis';

  @override
  String get history_loginDesc =>
      'Inicie sesión para revisar calorías, ajustar porciones y revisitar análisis de ingredientes.';

  @override
  String get history_loginButton => 'Iniciar sesión / Crear cuenta';

  @override
  String get history_syncing => 'Historia de sincronización...';

  @override
  String history_previewIngredients(Object count) {
    return 'Detectado $count ingredientes. Pulse para ver el análisis detallado.';
  }

  @override
  String get history_previewDefault =>
      'Ver el análisis completo de ingredientes y consejos personalizados.';

  @override
  String get subscription_purchaseCancelled => 'Compra cancelada';

  @override
  String get subscription_purchaseFailed =>
      'La compra falló, por favor vuelva a intentarlo más tarde';

  @override
  String get subscription_purchaseError => 'La compra falló';

  @override
  String get subscription_restoreSuccess => 'Compras restauradas';

  @override
  String get subscription_restoreNotFound =>
      'No se han encontrado compras para restaurar';

  @override
  String get subscription_restoreFailed =>
      'Restore falló, por favor intente de nuevo más tarde';

  @override
  String get subscription_restoreError => 'Restore falló';

  @override
  String get subscription_planAnnual => 'Anual';

  @override
  String get subscription_planAnnualDesc =>
      'Análisis de fotos ilimitado, carga de álbum y entrada manual para un año completo, con consejos de salud personalizados';

  @override
  String get subscription_planQuarterly => 'Trimestral';

  @override
  String get subscription_planQuarterlyDesc =>
      'Análisis de fotos ilimitado, carga de álbum y entrada manual durante tres meses';

  @override
  String get subscription_planMonthly => 'mensual';

  @override
  String get subscription_planMonthlyDesc =>
      'Análisis de fotos ilimitado, subida de álbumes y entrada manual';

  @override
  String get subscription_planDurationYear => '1 año';

  @override
  String get subscription_planDurationQuarter => '3 meses';

  @override
  String get subscription_planDurationMonth => '1 mes';

  @override
  String get subscription_bestValue => 'El mejor valor';

  @override
  String get subscription_unitDay => 'día';

  @override
  String get subscription_unitWeek => 'semana';

  @override
  String get subscription_unitMonth => 'mes';

  @override
  String get subscription_unitYear => 'año';

  @override
  String get subscription_trialPrefix => 'Juicio libre';

  @override
  String get subscription_title => 'Pasar a Pro';

  @override
  String get subscription_loadError =>
      'No se pueden cargar opciones de suscripción';

  @override
  String get subscription_retryHint => 'Inténtelo de nuevo más tarde.';

  @override
  String get subscription_infoTitle => 'Información de suscripción';

  @override
  String get subscription_infoContent =>
      'Suscríbete para desbloquear: análisis de fotos, análisis de carga de álbumes, entrada manual de ingredientes.\nEl pago se cargará a su cuenta de iTunes. Renovaciones automáticas de suscripción dentro de las 24 horas antes de que finalice el período actual. Gestione o cancele la renovación automática en la configuración de su cuenta iTunes.';

  @override
  String get subscription_termsOfService => 'Términos del servicio';

  @override
  String get subscription_privacyPolicy => 'Política de privacidad';

  @override
  String get subscription_restorePurchases => 'Restaurar las compras';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo, luego se renueva a $price. Cancelar en cualquier momento.';
  }

  @override
  String get subscription_subscribeNow => 'Suscríbase ahora';

  @override
  String get profile_defaultUserName => 'Usuario';

  @override
  String get profile_loggedInUser => 'Firmada';

  @override
  String get profile_emailBound => 'Verificado';

  @override
  String get profile_supabaseAccount => 'Cuenta de Supabase';

  @override
  String get profile_healthProfileEnabled =>
      'Perfil de salud activo. El análisis incluirá consejos personalizados basados en sus datos de salud.';

  @override
  String get profile_healthProfileDisabled =>
      'Complete su perfil de salud para una evaluación más precisa del azúcar, la sal y los aditivos para sus necesidades.';

  @override
  String get profile_editHealthInfo => 'Editar datos de salud';

  @override
  String get profile_addHealthInfo => 'Añadir Información de salud';

  @override
  String get profile_healthInfoTitle => 'Información sobre salud';

  @override
  String get profile_healthInfoSubtitle =>
      'Estos datos impactan directamente las alertas dietéticas y advertencias de riesgo del modelo.';

  @override
  String get profile_statsTitle => 'Estantes de uso';

  @override
  String get profile_statsSubtitle =>
      'Basado en los registros de análisis sincronizados con esta cuenta.';

  @override
  String get profile_analysisCount => 'Análisis';

  @override
  String get profile_healthyFood => 'Salud';

  @override
  String get profile_attentionFood => 'Mira.';

  @override
  String get profile_accountSection => 'Cuenta \" Servicios';

  @override
  String get profile_accountSectionDesc =>
      'Administrar su cuenta, ver guías y entender el uso de datos.';

  @override
  String get profile_helpDesc =>
      'Carga, reconocimiento, análisis y guía de historia';

  @override
  String get profile_privacyPolicyDesc =>
      'Cómo manejamos los datos de salud, las imágenes y los resultados del análisis';

  @override
  String get profile_icpRecord => 'Registro ICP';

  @override
  String get profile_deleteAccountDesc =>
      'Eliminar permanentemente la cuenta y todos los antecedentes de análisis';

  @override
  String get profile_signOutDesc => 'Cerrar sesión y continuar como invitado';

  @override
  String get profile_pro => 'Ingredient Detective Pro';

  @override
  String get profile_upgradePro => 'Pasar a Pro';

  @override
  String get profile_proActive => 'Activo';

  @override
  String get profile_proInactive => 'Inactivo';

  @override
  String get profile_proEnabledDesc =>
      'Active — carga de imagen y análisis de texto desbloqueado';

  @override
  String get profile_proDisabledDesc =>
      'Inactivo — suscríbete para desbloquear la cámara, la galería y el análisis manual de entrada';

  @override
  String get profile_checkingStatus =>
      'Comprobando el estado de suscripción...';

  @override
  String get profile_signOutTitle => 'Cerrar sesión';

  @override
  String get profile_signOutContent =>
      'Tendrás que iniciar sesión de nuevo para ver tu historial. ¿Cerrar sesión?';

  @override
  String get profile_cancel => 'Cancelar';

  @override
  String get profile_signOutConfirm => 'Cerrar sesión';

  @override
  String get profile_deleteAccountTitle => 'Eliminar cuenta';

  @override
  String get profile_deleteAccountContent =>
      'Su cuenta, todo el historial de análisis y la información de salud serán eliminados permanentemente y no se puede recuperar.';

  @override
  String get profile_deleteAccountConfirm => 'Eliminar cuenta';

  @override
  String get profile_finalConfirmTitle => 'Confirmación final';

  @override
  String get profile_finalConfirmContent =>
      'Esta acción es irreversible. Confirmación eliminará inmediatamente su cuenta y todos los datos.';

  @override
  String get profile_thinkAgain => 'Piense de nuevo.';

  @override
  String get profile_accountDeleted => 'Cuenta eliminada';

  @override
  String get profile_deleteFailed => 'Eliminar falló:';

  @override
  String get profile_healthDialogTitle => 'Información personal de salud';

  @override
  String get profile_nickname => 'Apodo';

  @override
  String get profile_gender => 'Género';

  @override
  String get profile_height => 'Altura (cm)';

  @override
  String get profile_weight => 'Peso (kg)';

  @override
  String get profile_healthHistory => 'Historia de la salud';

  @override
  String get profile_healthHistoryHint =>
      'E.g., hipertensión, intolerancia a la glucosa, enfermedad renal (opcional)';

  @override
  String get profile_healthNote =>
      'El análisis utiliza estos datos para consejos personalizados, como alertas de ingredientes de alto nivel o de alta sal.';

  @override
  String get profile_healthConsent =>
      'Acepto que se envíen los datos de salud anteriores a un servicio de IA externo solo para generar este análisis.';

  @override
  String get profile_healthConsentRequired =>
      'Por favor, lea y acceda al aviso de datos sobre salud primero.';

  @override
  String get profile_save => 'Guardar';

  @override
  String get profile_ok => 'Aceptar';

  @override
  String get profile_male => 'Hombre';

  @override
  String get profile_female => 'Mujer';

  @override
  String get profile_otherGender => 'Otro';

  @override
  String get profile_noDisclose => 'Prefiero no decirlo';

  @override
  String profile_heightFormat(Object v) {
    return '$v cm';
  }

  @override
  String profile_weightFormat(Object v) {
    return '$v kg';
  }

  @override
  String profile_conditionsFormat(Object v) {
    return 'Historia: $v';
  }

  @override
  String get profile_noHealthData =>
      'Añadir información sobre salud para las alertas dietéticas personalizadas en los resultados de su análisis.';

  @override
  String get profile_helpTitle => 'Ayuda';

  @override
  String get profile_helpStep1 =>
      '1. Subir una imagen de paquete de alimentos o introducir manualmente ingredientes en la página Análisis.';

  @override
  String get profile_helpStep2 =>
      '2. El sistema extrae texto de ingrediente, luego el modelo realiza análisis de elementos por tema.';

  @override
  String get profile_helpStep3 =>
      '3. Si ha añadido información sobre la salud, los resultados incluirán alertas dietéticas personalizadas.';

  @override
  String get profile_helpStep4 =>
      '4. Cada análisis es auto-salvado a la historia de su cuenta.';

  @override
  String get profile_loginPromptTitle =>
      'Inicie sesión para las características completas';

  @override
  String get profile_loginPromptDesc =>
      'Inicie sesión para ver la historia del análisis, gestionar su perfil de salud y obtener alertas dietéticas personalizadas.';

  @override
  String get profile_loginButton => 'Iniciar sesión / Crear cuenta';

  @override
  String get ocr_review_title => 'Ingredientes de revisión';

  @override
  String ocr_review_description(Object count) {
    return 'A continuación se muestra el resultado OCR. Puede editar o añadir contenido antes de iniciar el análisis.\nOCR identificó $count ingredientes.';
  }

  @override
  String get ocr_review_enterContent =>
      'Por favor ingrese el contenido del ingrediente';

  @override
  String get ocr_review_productName => 'Nombre del producto (opcional)';

  @override
  String get ocr_review_productNameHint => 'por ejemplo, Yogurt Flavored';

  @override
  String get ocr_review_ingredients => 'Ingredientes';

  @override
  String get ocr_review_ingredientsHint =>
      'por ejemplo, harina de trigo, azúcar, aceite vegetal, sal, sabor';

  @override
  String get ocr_review_delimiterHint =>
      'Consejo: Ingredientes separados con comas, ymicolons o roturas de línea. Información nutricional (proteína, grasa, etc.) también se puede mantener para un análisis más completo.';

  @override
  String get ocr_review_proOnly => 'Solo para miembros Pro';

  @override
  String get ocr_review_later => 'Más tarde';

  @override
  String get ocr_review_upgradePro => 'Pasar a Pro';

  @override
  String get ocr_review_back => 'Volver';

  @override
  String get ocr_review_analyzing => 'Analizando...';

  @override
  String get ocr_review_startAnalysis => 'Iniciar análisis';

  @override
  String get ocr_review_analysisFailed => 'El análisis falló:';

  @override
  String get login_forgotPasswordUnavailable =>
      'Todavía no está disponible el restablecimiento de contraseñas de autoservicio. Por favor, póngase en contacto con support@ingredient-detective.com desde su correo electrónico registrado.';

  @override
  String get common_ok => 'Aceptar';

  @override
  String get common_close => 'Cerrar';

  @override
  String get common_view => 'Ver';

  @override
  String get common_remove => 'Quitar';

  @override
  String get common_undo => 'Deshacer';

  @override
  String get common_failed => 'Por favor, inténtelo de nuevo más tarde.';

  @override
  String get common_loadFailed => 'Por favor, intente de nuevo.';

  @override
  String get home_feedback => 'Comentarios';

  @override
  String get home_duels => 'Duelos';

  @override
  String get home_duelTitle => 'Duelos de detectives';

  @override
  String get camera_unavailable => 'Sin cámara disponible.';

  @override
  String get camera_initFailure => 'No podía empezar la cámara.';

  @override
  String get camera_takeFailure => 'No podía tomar una foto.';

  @override
  String get camera_pickFailure => 'No podía seleccionar la foto.';

  @override
  String get camera_frameMeal => 'Coloque toda la comida en el marco.';

  @override
  String get camera_frameLabel =>
      'Fitar la lista de ingredientes completos en el marco.';

  @override
  String get camera_capture => 'Toma una foto.';

  @override
  String get camera_angle =>
      'Fotografía toda la placa desde arriba en un ángulo de buena luz.';

  @override
  String get camera_center =>
      'Centrar la lista de ingredientes y mantener todo el texto en foco.';

  @override
  String get camera_switch => 'Cambiar cámara';

  @override
  String get camera_quotaLoading => 'Comprobando el límite diario...';

  @override
  String get camera_quick => 'Análisis rápido';

  @override
  String get camera_meal => 'Calorías';

  @override
  String get camera_label => 'Ingredientes';

  @override
  String get camera_question => '¿Cuántas calorías tiene?';

  @override
  String get camera_selectLabel => 'Elegir foto de la etiqueta';

  @override
  String get camera_nutrients =>
      'Fotografía el plato entero para estimar calorías, proteínas, grasas y carbohidratos.';

  @override
  String get camera_clearLabel =>
      'Elija una imagen clara de toda la lista de ingredientes.';

  @override
  String get camera_selectPhoto => 'Elegir foto';

  @override
  String get camera_takeMeal => 'Fotografiar comida';

  @override
  String get camera_mealCost =>
      'Si se reconoce la comida, se descontará un análisis.';

  @override
  String get camera_cardRule =>
      'Solo puedes crear cartas para duelos a partir de fotos.';

  @override
  String get meal_breakfast => 'Desayuno';

  @override
  String get meal_lunch => 'Almuerzo';

  @override
  String get meal_dinner => 'Cena';

  @override
  String get meal_snack => 'Merienda';

  @override
  String get meal_energy => 'Calorías';

  @override
  String get meal_carbs => 'Carbohidratos';

  @override
  String get meal_fat => 'Grasas';

  @override
  String get meal_protein => 'Proteínas';

  @override
  String get meal_grams => 'g';

  @override
  String get meal_kcal => 'kcal';

  @override
  String get meal_unchanged => 'Lo mismo que la comida original';

  @override
  String meal_more(Object amount) {
    return '$amount más que en la comida original';
  }

  @override
  String meal_less(Object amount) {
    return '$amount menos que en la comida original';
  }

  @override
  String get meal_recheck =>
      'Compruebe los tamaños de la comida y las porciones.';

  @override
  String meal_tip(Object food, Object nutrient) {
    return 'Para ajustar $nutrient, empieza por la fuente principal, $food.';
  }

  @override
  String meal_summary(
    Object amount,
    Object change,
    Object nutrient,
    Object tip,
  ) {
    return '$nutrient ≈ $amount. $change. $tip';
  }

  @override
  String get meal_editTime => 'Cambiar hora';

  @override
  String get meal_future =>
      'El tiempo de la comida no puede estar en el futuro.';

  @override
  String get meal_timeAuto =>
      'Cambiar el tiempo actualiza el tipo de comida. Aún puedes seleccionarlo manualmente.';

  @override
  String get meal_time => 'Hora de la comida';

  @override
  String get meal_prev => 'Día anterior';

  @override
  String get meal_next => 'Día siguiente';

  @override
  String meal_today(Object count) {
    return 'Hoy · Comidas registradas: $count';
  }

  @override
  String meal_day(Object count) {
    return 'Consumo diario · Comidas: $count';
  }

  @override
  String meal_estimate(Object value) {
    return '≈ $value kcal';
  }

  @override
  String meal_range(Object range) {
    return 'Intervalo estimado: $range kcal';
  }

  @override
  String get meal_selectionTime =>
      'Tiempo de foto no disponible. Usando el tiempo de selección.';

  @override
  String get meal_photoTime => 'Usando el tiempo que se tomó la foto.';

  @override
  String get meal_badPhoto =>
      'No se puede leer la foto. Seleccione una imagen JPEG o PNG.';

  @override
  String get meal_noFood =>
      'No hay comida detectada. Prueba una foto de comida más clara.';

  @override
  String get meal_quota =>
      'Límite diario alcanzado. Prueba mañana o canjea puntos para más análisis.';

  @override
  String get meal_invalid =>
      'No hay estimaciones confiables. Trate de tomar una foto desde otro ángulo.';

  @override
  String get meal_failed =>
      'Estimar no disponible. Revise su conexión e inténtelo de nuevo.';

  @override
  String get meal_confirm => 'Confirmar foto de la comida';

  @override
  String get meal_title => 'Estimación de calorías';

  @override
  String get meal_review => 'Estimar las calorías de esta comida';

  @override
  String get meal_uploadNotice =>
      'Al confirmar, se enviarán a Qwen la foto y los datos de salud que hayas autorizado compartir. Nuestro servidor guarda la estimación, pero no la foto. Evita incluir datos personales en la imagen.';

  @override
  String get meal_cost =>
      'Si se reconoce la comida, se descontará un análisis.';

  @override
  String get meal_busy => 'Identificando alimentos…';

  @override
  String get meal_send => 'Subir y estimar';

  @override
  String get meal_again => 'Volver a estimar';

  @override
  String get meal_reselect => 'Elegir otra foto';

  @override
  String get meal_weight => 'Cantidad consumida';

  @override
  String get meal_weightHint => '0.1–10000 g';

  @override
  String get meal_unsaved => 'Cambios sin guardar';

  @override
  String get meal_discard => 'Descartar cambios';

  @override
  String meal_saved(Object date, Object type) {
    return '✓ $date · $type';
  }

  @override
  String get meal_advice => 'Consejos de alimentación';

  @override
  String get meal_include => 'Incluir en el total diario';

  @override
  String get meal_includeHint =>
      'Cuenta calorías y nutrientes usando porciones actuales.';

  @override
  String get meal_excludeHint =>
      'Guardar la estimación sin añadirla a los totales.';

  @override
  String get meal_scale =>
      'Escala de alimentos restantes de sus porciones originales';

  @override
  String get meal_half => 'Media ración';

  @override
  String get meal_one => 'Una ración';

  @override
  String get meal_two => 'Doble';

  @override
  String get meal_items => 'Detalle de alimentos';

  @override
  String get meal_edit => 'Toca un alimento para cambiar su peso.';

  @override
  String get meal_autoSave =>
      'Toca un alimento para ajustar su peso. Los cambios se guardan automáticamente sin gastar otro análisis.';

  @override
  String get meal_saveFailed => 'No se pudo guardar. Toca para reintentar.';

  @override
  String get meal_restore => 'Restaurar comida original';

  @override
  String get meal_editWeight => 'Editar peso';

  @override
  String meal_removed(Object food) {
    return 'Retirado $food';
  }

  @override
  String get meal_disclaimer =>
      'Las fotos no pueden mostrar partes exactas, aceite o salsas. Calorias y nutrientes son estimaciones, no consejos médicos.';

  @override
  String get meal_back => 'Volver al historial';

  @override
  String get meal_new => 'Otra comida';

  @override
  String get history_today => 'Hoy';

  @override
  String get history_daily => 'Por día';

  @override
  String get history_recent => 'Recientes';

  @override
  String get history_excluded => 'Excluido de la ingesta';

  @override
  String history_counted(Object value) {
    return '✓ ≈ $value kcal';
  }

  @override
  String history_moved(Object date) {
    return 'Movedo a $date';
  }

  @override
  String get history_emptyDay => 'No hay registros coincidentes para este día';

  @override
  String get duel_alreadyMinted => 'Este análisis ya tiene una tarjeta.';

  @override
  String get duel_unverifiedError =>
      'No se pueden enumerar las tarjetas de entrada manual.';

  @override
  String get duel_full =>
      'Sin ranuras gratuitas. Retiro una tarjeta o puntos redimidos para una ranura.';

  @override
  String get duel_alreadyListed => 'Esta tarjeta ya está en el mercado.';

  @override
  String get duel_usedError => 'Esta tarjeta ya ha luchado.';

  @override
  String get duel_defendedError =>
      'Esta tarjeta ya ha sido desafiada y no puede ser listada de nuevo.';

  @override
  String get duel_limit =>
      'No quedan duelos hoy. Vuelve mañana o canjea puntos.';

  @override
  String get duel_own => 'No puedes desafiar tu propia tarjeta.';

  @override
  String get duel_insufficient => 'Puntos insuficientes';

  @override
  String get duel_maxError => 'Nivel máximo alcanzado.';

  @override
  String get duel_closed => 'Listo cerrado, prueba otra tarjeta.';

  @override
  String get duel_missing =>
      'No hay ingredientes disponibles para esta tarjeta.';

  @override
  String get duel_points => 'Puntos de detective';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return 'Victoria $wins · Derrota $losses · Empate $draws';
  }

  @override
  String get duel_redeem => 'Canjear';

  @override
  String get duel_analyses => 'Análisis de hoy';

  @override
  String get duel_today => 'Duelos de hoy';

  @override
  String get duel_slots => 'Espacios';

  @override
  String get duel_cards => 'Mis cartas';

  @override
  String get duel_market => 'Mercado';

  @override
  String get duel_reports => 'Resultados';

  @override
  String get duel_empty => 'Aún no tienes cartas';

  @override
  String get duel_emptyHint =>
      'Elegir foto de la etiqueta › Iniciar análisis › Crear carta';

  @override
  String get duel_listed => 'Publicada';

  @override
  String get duel_unverified => 'Solo colección';

  @override
  String get duel_challenged => 'Ya desafiado';

  @override
  String get duel_list => 'Publicar';

  @override
  String get duel_listings => 'Mis ofertas';

  @override
  String get duel_keep => 'Un defensor ganador se queda en el mercado.';

  @override
  String get duel_flipHint =>
      'Solo verás el reverso hasta que se revelen las cartas.';

  @override
  String get duel_marketEmpty => 'No hay cartas disponibles';

  @override
  String get duel_wait =>
      'Enlista una tarjeta y espera a que otros detectives te denuncien.';

  @override
  String duel_challenges(Object count) {
    return 'Desafíos: $count';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return 'Ingredientes $ingredients · Aditivos $additives';
  }

  @override
  String get duel_yours => 'Tu listado';

  @override
  String get duel_withdraw => 'Retirar';

  @override
  String get duel_challenge => 'Retar';

  @override
  String get duel_noResults => 'Aún no hay resultados';

  @override
  String get duel_start =>
      'Elija una tarjeta del mercado, compare la salud o el daño y voltee para ver el resultado.';

  @override
  String get duel_drawShort => 'Empate';

  @override
  String get duel_win => 'Victoria';

  @override
  String get duel_loss => 'Derrota';

  @override
  String get duel_attacked => 'Ataqué';

  @override
  String get duel_defended => 'Defendí';

  @override
  String get duel_health => 'Salud';

  @override
  String get duel_harm => 'Daño';

  @override
  String duel_earned(Object points) {
    return '+$points puntos';
  }

  @override
  String get duel_listQuestion => '¿Publicar en el mercado?';

  @override
  String duel_listConfirm(Object card) {
    return 'Se publicará $card. Solo se verá el reverso. La carta seguirá si gana y se retirará si pierde o empata. Máximo de 3 retos.';
  }

  @override
  String get duel_publish => 'Publicar';

  @override
  String get duel_waiting => 'Listo y esperando un reto.';

  @override
  String get duel_listFailed => 'No pude listar la tarjeta, intente de nuevo.';

  @override
  String get duel_withdrawn => 'Carta retirada del mercado.';

  @override
  String get duel_withdrawFailed => 'No pude retirar la tarjeta.';

  @override
  String get duel_noVerified =>
      'No hay tarjetas verificadas disponibles para jugar.';

  @override
  String get duel_failed => 'El reto falló, intenta de nuevo.';

  @override
  String get duel_flip => 'Duelo de cartas';

  @override
  String get duel_opponent => 'Rival';

  @override
  String get duel_select => 'Elige tu carta';

  @override
  String get duel_dimension => 'Elige el criterio';

  @override
  String get duel_healthMode => 'Salud';

  @override
  String get duel_harmMode => 'Daño';

  @override
  String get duel_higherHealth => 'Gana la carta más saludable';

  @override
  String get duel_higherHarm => 'Gana la de mayor daño';

  @override
  String get duel_mine => 'Mi valor';

  @override
  String get duel_play => 'Revelar · 1 duelo';

  @override
  String get duel_rules =>
      'La carta rival se oculta hasta que el servidor determina el resultado. Cada carta ataca una sola vez. Si gana al defender, sigue en el mercado.';

  @override
  String get duel_draw => 'Empate';

  @override
  String get duel_attackWin => 'Reto ganado';

  @override
  String get duel_defenseWin => 'Defensa exitosa';

  @override
  String get duel_attackLoss => 'Reto perdido';

  @override
  String get duel_defenseLoss => 'Defensa fallida';

  @override
  String get duel_youAttack => 'Su ataque';

  @override
  String get duel_theyAttack => 'Su ataque';

  @override
  String get duel_youDefend => 'Tu defensa';

  @override
  String get duel_theyDefend => 'Su defensa';

  @override
  String get duel_fixed =>
      'Los puntos se fijan cuando se crean las tarjetas. El servidor decide el resultado.';

  @override
  String duel_redeemTitle(Object item) {
    return '¿Canjear $item?';
  }

  @override
  String duel_price(Object cost) {
    return '$cost puntos';
  }

  @override
  String get duel_accept => 'Confirmar canje';

  @override
  String duel_redeemed(Object item) {
    return 'Canje realizado · $item';
  }

  @override
  String get duel_redeemFailed => 'El intercambio falló, intenta de nuevo.';

  @override
  String get duel_earnMore => 'Gana más duelos para conseguir puntos.';

  @override
  String get duel_expires =>
      'Gana puntos en los duelos. Los extras canjeados caducan al final del día.';

  @override
  String get duel_max => 'Máximo';

  @override
  String get duel_pending => 'Canjeando…';

  @override
  String get duel_ingredientCount => 'Ingredientes';

  @override
  String get duel_additives => 'Aditivos';

  @override
  String get duel_highRisk => 'Alto riesgo';

  @override
  String get duel_caution => 'Atención';

  @override
  String get duel_verification => 'Verificación';

  @override
  String get duel_verified => 'Verificada';

  @override
  String get duel_collection => 'Solo colección';

  @override
  String get duel_attack => 'Ataque';

  @override
  String get duel_used => 'Usada';

  @override
  String get duel_available => '1 uso';

  @override
  String get duel_defense => 'Defensa';

  @override
  String get duel_canList => 'Se puede enumerar una vez';

  @override
  String get duel_ingredients => 'Lista completa de ingredientes';

  @override
  String duel_frozen(Object version) {
    return 'Las puntuaciones de la tarjeta se fijan en la creación (versión $version).';
  }

  @override
  String get duel_legendary => 'Legendaria';

  @override
  String get duel_epic => 'Épica';

  @override
  String get duel_rare => 'Rara';

  @override
  String get duel_common => 'Común';

  @override
  String get duel_detective => 'Detective';

  @override
  String get duel_reset => 'Se restablece mañana';

  @override
  String get duel_simple => 'Muy pocos ingredientes';

  @override
  String get duel_clean => 'Sin riesgos destacados';

  @override
  String get duel_reveal => 'Flip para revelar las puntuaciones.';

  @override
  String get duel_created => 'Añadida a la colección · Duelos › Mis cartas';

  @override
  String get duel_manual =>
      'Utilice una foto en lugar de entrada manual para crear una tarjeta.';

  @override
  String get duel_noData =>
      'No hay ingredientes disponibles para este análisis.';

  @override
  String get duel_mintFailed => 'No podía crear la tarjeta. Prueba de nuevo.';

  @override
  String get duel_manualHint =>
      'Las entradas manuales no pueden convertirse en tarjetas. Analizar una foto y crear una tarjeta en la parte inferior de los resultados.';

  @override
  String get duel_added => 'Añadida a la colección';

  @override
  String get duel_create => 'Convierte el análisis en una carta';

  @override
  String get duel_listHint => 'Duelos › Mis cartas › Publicar';

  @override
  String get duel_canTrade => 'Duelos › Publicar';

  @override
  String get duel_cardHint =>
      'La tarjeta mantiene esta puntuación. Sólo las pistas en su espalda son visibles en el mercado.';

  @override
  String get duel_mint => 'Crear carta';

  @override
  String get auth_invalid => 'Correo electrónico incorrecto o contraseña.';

  @override
  String get auth_registered =>
      'Correo electrónico ya registrado. Inicia sesión en su lugar.';

  @override
  String get auth_unavailable =>
      'Servicio no disponible. Inténtalo de nuevo más tarde.';

  @override
  String get profile_version => 'Versión actual';

  @override
  String get profile_update => 'Comprobación de actualizaciones';

  @override
  String get profile_appStore => 'Actualizar la aplicación desde App Store.';

  @override
  String get profile_upToDate => 'Tu aplicación está actualizada.';

  @override
  String get profile_checking => 'Comprobando las actualizaciones...';

  @override
  String get update_downloadError => 'Descarga fallido';

  @override
  String get update_browser => 'Abra la página de descarga en su navegador.';

  @override
  String get update_retry =>
      'Descarga fallado. Revise su conexión e intente de nuevo.';

  @override
  String get update_open => 'Página de descarga abierta';

  @override
  String get update_permission => 'Permiso de instalación requerido';

  @override
  String get update_installHelp =>
      'Permite que esta aplicación instale actualizaciones en la configuración del sistema e intente de nuevo.';

  @override
  String get update_busy => 'Actualización de descarga';

  @override
  String get update_available => 'Actualización disponible';

  @override
  String get update_changes =>
      'Esta actualización incluye mejoras y correcciones de errores.';

  @override
  String get update_distributor =>
      'Esta actualización de Pgyer reemplaza la versión actual y mantiene su historial de análisis.';

  @override
  String get update_now => 'Actualizar ahora';

  @override
  String get permission_camera => 'Acceso a la cámara requerido';

  @override
  String get permission_photos => 'Acceso fotográfico requerido';

  @override
  String get permission_cameraPurpose =>
      'Usa la cámara para fotografiar comidas o listas de ingredientes y analizarlas.';

  @override
  String get permission_photosPurpose =>
      'Selecciona fotos de comidas o listas de ingredientes para analizarlas.';

  @override
  String get permission_hint =>
      'Permitir el acceso para esta aplicación en la configuración de tu dispositivo, luego volver e intentarlo de nuevo.';

  @override
  String get permission_closeApp => 'Cerrar aplicación';
}

/// The translations for Spanish Castilian, as used in Mexico (`es_MX`).
class AppLocalizationsEsMx extends AppLocalizationsEs {
  AppLocalizationsEsMx() : super('es_MX');

  @override
  String get common_cancel => 'Cancelar';

  @override
  String get common_confirm => 'Confirmar';

  @override
  String get common_back => 'Volver';

  @override
  String get common_save => 'Guardar';

  @override
  String get common_loading => 'Cargando...';

  @override
  String get common_error => 'Algo salió mal.';

  @override
  String get common_retry => 'Reintentar';

  @override
  String get home_title => 'Ingredient Detective';

  @override
  String get home_scanButton => 'Escanear';

  @override
  String get home_inputButton => 'Entrada manual';

  @override
  String get profile_language => 'Idioma';

  @override
  String get profile_signOut => 'Cerrar sesión';

  @override
  String get profile_healthProfile => 'Perfil de salud';

  @override
  String get profile_editProfile => 'Editar datos de salud';

  @override
  String get profile_subscription => 'Suscripción';

  @override
  String get profile_help => 'Ayuda';

  @override
  String get profile_privacyPolicy => 'Política de privacidad';

  @override
  String get profile_deleteAccount => 'Eliminar cuenta';

  @override
  String get analysis_score => 'Puntuación de salud';

  @override
  String get analysis_compliance => 'Revisión de la etiqueta';

  @override
  String get analysis_complianceNoObviousIssue =>
      'No hay problemas obvios encontrados';

  @override
  String get analysis_complianceCheckLabel => 'Compruebe la etiqueta';

  @override
  String get analysis_complianceInsufficient => 'No hay suficiente información';

  @override
  String get analysis_scoreBasis => 'Desglose de la puntuación';

  @override
  String get analysis_scoreBasisHighRiskAdditive => 'Aditivos de alto riesgo';

  @override
  String get analysis_scoreBasisCautionAdditive => 'Aditivos para ver';

  @override
  String get analysis_scoreBasisAdditiveCount => 'Muchos aditivos';

  @override
  String get analysis_scoreBasisSugarFirst =>
      'Azúcar en los primeros tres ingredientes';

  @override
  String get analysis_scoreBasisSaltFirst =>
      'Sal/sodio en los tres primeros ingredientes';

  @override
  String get analysis_scoreBasisFatFirst =>
      'Aceite/grasa en los tres primeros ingredientes';

  @override
  String get analysis_scoreBasisUltraProcessed =>
      'Contiene aromas, colorantes y espesantes';

  @override
  String get analysis_scoreBasisProcessingHigh => 'Procesamiento elevado';

  @override
  String get analysis_basisVerified => 'Referencia';

  @override
  String get analysis_basisUnverified => 'Juicio modelo';

  @override
  String get analysis_streamWaitingHeader =>
      'Leyendo la lista de ingredientes...';

  @override
  String get analysis_streamGenerating =>
      'Analizando ingredientes uno por uno...';

  @override
  String analysis_quotaRemaining(Object count) {
    return '$count análisis dejados hoy';
  }

  @override
  String get analysis_quotaExceeded =>
      'Límite diario alcanzado. Por favor, intente de nuevo mañana.';

  @override
  String get analysis_rateLimited =>
      'Demasiadas peticiones, por favor intente de nuevo en breve.';

  @override
  String get analysis_cachedHint =>
      'Esta lista de ingredientes se analizó antes; los resultados son reutilizados';

  @override
  String get analysis_retry => 'Reintentar';

  @override
  String get analysis_errorGeneric =>
      'El análisis falló. Por favor, intente de nuevo más tarde.';

  @override
  String get analysis_errorTimeout => 'El análisis ha sido cedido.';

  @override
  String get analysis_errorOutput =>
      'El modelo devolvió un resultado inesperado. Por favor inténtelo de nuevo.';

  @override
  String get analysis_errorNoIngredients =>
      'No se detectaron ingredientes. Retomar la foto o introducirlos manualmente.';

  @override
  String get analysis_errorImageTooLarge =>
      'La imagen es demasiado grande o no soportada. Por favor compruebe y vuelva a entrar.';

  @override
  String get analysis_warnings => 'Advertencias';

  @override
  String get analysis_overallAssessment => 'Evaluación general';

  @override
  String get analysis_personalizedAdvice => 'Consejos para usted';

  @override
  String get analysis_streamAdvice => 'Preparando consejos dietéticos...';

  @override
  String get analysis_recommendations => 'Recomendaciones';

  @override
  String get analysis_ingredients => 'Ingredientes';

  @override
  String get analysis_processing => 'Nivel de procesamiento';

  @override
  String get error_sessionExpired =>
      'Sesion expirada. Por favor, ingrese de nuevo.';

  @override
  String get error_ocrFailed => 'El reconocimiento de OCR falló';

  @override
  String get error_analysisFailed => 'El análisis falló';

  @override
  String get error_networkError =>
      'Error de red. Por favor, revise su conexión.';

  @override
  String get error_unknown => 'Se produjo un error desconocido';

  @override
  String get error_unauthorized => 'Usted no tiene permiso para esta acción';

  @override
  String get error_fetchHistoryFailed => 'No se pudo cargar el historial';

  @override
  String get error_deleteFailed => 'Eliminar falló';

  @override
  String get error_accountDeleteFailed => 'La supresión de la cuenta falló';

  @override
  String get error_subscriptionFailed => 'No se pudo consultar la suscripción';

  @override
  String get error_syncSubscriptionFailed =>
      'No se pudo sincronizar la suscripción';

  @override
  String get error_notConfigured => 'Backend API no configurado';

  @override
  String get error_analysisResultFailed => 'No se pudo obtener el resultado';

  @override
  String get home_startAnalysis => 'Iniciar análisis';

  @override
  String get home_history => 'Historial';

  @override
  String get home_profile => 'Perfil';

  @override
  String get home_tagline =>
      'Escaneo de ingredientes, obtener información sobre salud';

  @override
  String get home_permissionTest => 'Prueba de admisión';

  @override
  String get home_analysisTab => 'Escanear';

  @override
  String get home_historyTab => 'Historial';

  @override
  String get guest_trial =>
      'Prueba un análisis gratis sin cuenta. El resultado no se guarda.';

  @override
  String get guest_mealUpload =>
      'Al confirmar, se enviará la foto de tu comida a Qwen. Evita fotos con datos personales.';

  @override
  String get camera_loginPrompt =>
      'Ya usaste la prueba gratuita. Inicia sesión para continuar.';

  @override
  String get camera_loginRegister => 'Iniciar sesión / Crear cuenta';

  @override
  String get camera_proExclusive => 'Exclusivo';

  @override
  String get camera_proDescription =>
      'El análisis ingrediente es una función Pro, incluyendo el escaneo fotográfico, la subida del álbum y la entrada manual. Todavía puedes usar historia, perfil y otras características.';

  @override
  String get camera_later => 'Más tarde';

  @override
  String get camera_upgradePro => 'Pasar a Pro';

  @override
  String get camera_cropTitle => 'Seleccionar área de ingrediente';

  @override
  String get camera_confirm => 'Confirmar';

  @override
  String get camera_ocrFailedMessage =>
      'No se puede extraer el texto del ingrediente de esta imagen. Pruebe una foto más clara de la lista de ingredientes, o introduzca los ingredientes manualmente.';

  @override
  String get camera_ocrError => 'El reconocimiento de OCR falló';

  @override
  String get camera_manualInputError =>
      'Por favor ingrese al menos un ingrediente';

  @override
  String get camera_manualInputTitle => 'Entrada Ingrediente Manual';

  @override
  String get camera_imagePrefix => 'Imagen:';

  @override
  String get camera_productName => 'Nombre del producto (opcional)';

  @override
  String get camera_ingredientsLabel => 'Ingredientes';

  @override
  String get camera_ingredientsHint =>
      'por ejemplo, harina, azúcar, aceite vegetal, sal, sabor';

  @override
  String get camera_continueAnalysis => 'Análisis de continuidad';

  @override
  String get camera_error => 'Error';

  @override
  String get camera_preparing => 'Prepaporción del análisis';

  @override
  String get camera_whatYouGet => 'Lo que consigues';

  @override
  String get camera_healthScoreTitle => 'Evaluación de la puntuación de salud';

  @override
  String get camera_healthScoreDesc =>
      'Vea si esta comida vale su atención antes de decidir comprar.';

  @override
  String get camera_ingredientAnalysisTitle => 'Análisis de ingredientes';

  @override
  String get camera_ingredientAnalysisDesc =>
      'No solo identificando nombres, sino explicando el papel real de cada ingrediente.';

  @override
  String get camera_healthReminderTitle => 'Avisos según tu perfil de salud';

  @override
  String get camera_healthReminderDesc =>
      'Consejos más específicos para los usuarios que manejan el azúcar, el peso o las condiciones crónicas.';

  @override
  String get camera_proActive =>
      'Pro es activo. Análisis de fotos y textos desbloqueado.';

  @override
  String get camera_proLocked =>
      'Pro no activado. Las características de análisis están bloqueadas.';

  @override
  String get camera_upgrade => 'Actualización';

  @override
  String get camera_takePhotoDesc =>
      'Abrir cámara previsualización para capturar la lista de ingredientes directamente.';

  @override
  String get camera_recommended => 'Fotografiar ingredientes';

  @override
  String get camera_fromGallery => 'Fotos';

  @override
  String get camera_galleryDesc =>
      'Subir imágenes de paquetes existentes para el reconocimiento y análisis.';

  @override
  String get camera_manualInputDesc =>
      'Introduzca el nombre del producto y el texto del ingrediente manualmente cuando no hay imagen clara disponible.';

  @override
  String get camera_manualInputButton => 'Entrada manual';

  @override
  String get camera_photoTipsTitle => 'Cómo obtener una foto más clara';

  @override
  String get camera_mealTips =>
      'Fitar toda la placa en el marco. Puede fotografiar varios platos juntos y ajustar cada porción después.';

  @override
  String get camera_mealNote =>
      'El aceite y los ingredientes ocultos son difíciles de ver. La gama de calorías es una estimación.';

  @override
  String get camera_packageTips =>
      'Aplanar el paquete y enfrentar la cámara directamente en la etiqueta. Evite el brillo e incluya toda la lista de ingredientes.';

  @override
  String get camera_packageNote =>
      'Revisar y editar los ingredientes antes de revisar el procesamiento, notas de etiquetas y consejos dietéticos.';

  @override
  String get login_subtitleSignUp => 'Crear una cuenta para empezar';

  @override
  String get login_subtitleSignIn =>
      'Inicia sesión para guardar y revisar tus análisis.';

  @override
  String get login_emailLogin => 'Inicie sesión con Email';

  @override
  String get login_emailLabel => 'Correo electrónico';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired =>
      'Por favor, introduzca su correo electrónico';

  @override
  String get login_emailInvalid =>
      'Por favor, introduzca un correo electrónico válido';

  @override
  String get login_passwordLabel => 'Contraseña';

  @override
  String get login_passwordHint => 'Al menos 6 caracteres';

  @override
  String get login_passwordRequired => 'Por favor, introduzca su contraseña';

  @override
  String get login_passwordMinLength =>
      'Contraseña debe ser por lo menos 6 caracteres';

  @override
  String get login_confirmPasswordLabel => 'Confirmar contraseña';

  @override
  String get login_confirmPasswordHint => 'Vuelve a introducir tu contraseña';

  @override
  String get login_confirmPasswordRequired =>
      'Por favor, confirme su contraseña';

  @override
  String get login_passwordsNotMatch => 'Las contraseñas no coinciden';

  @override
  String get login_forgotPassword => '¿Olvidó la contraseña?';

  @override
  String get login_forgotPasswordTitle => 'Restablecer contraseña';

  @override
  String get login_forgotPasswordLabel => 'Correo electrónico';

  @override
  String get login_forgotPasswordHint =>
      'Introduzca su correo electrónico registrado';

  @override
  String get login_forgotPasswordSend => 'Enviar correo electrónico';

  @override
  String get login_forgotPasswordInvalidEmail =>
      'Por favor, introduzca una dirección de correo electrónico válida';

  @override
  String get login_signUpButton => 'Registrarse';

  @override
  String get login_signInButton => 'Iniciar sesión';

  @override
  String get login_toggleSignUp => '¿No tienes una cuenta?';

  @override
  String get login_toggleSignIn => '¿Ya tiene una cuenta?';

  @override
  String get login_agreementSignUp =>
      'Al registrarse, usted está de acuerdo con nuestro';

  @override
  String get login_agreementSignIn =>
      'Al continuar, usted está de acuerdo con nuestro';

  @override
  String get login_termsOfService => 'Términos del servicio';

  @override
  String get login_privacyPolicy => 'Política de privacidad';

  @override
  String get login_and => 'y';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed =>
      'Firma de Google falló, por favor intente de nuevo';

  @override
  String get login_appleFailed =>
      'Firme de Apple falló, por favor inténtelo de nuevo';

  @override
  String get analysis_scoreExcellent => 'Excelente';

  @override
  String get analysis_scoreGood => 'Bueno';

  @override
  String get analysis_scoreFair => 'Regular';

  @override
  String get analysis_scorePoor => 'Atención';

  @override
  String get analysis_processingLight => 'Poco procesado';

  @override
  String get analysis_processingMedium => 'Moderadamente procesado';

  @override
  String get analysis_processingHigh => 'Muy procesado';

  @override
  String get analysis_processingUnknown => 'Desconocido';

  @override
  String get analysis_ingredientHigh => 'Alto riesgo';

  @override
  String get analysis_ingredientSafe => 'Seguro';

  @override
  String get analysis_ingredientCaution => 'Atención';

  @override
  String get analysis_ingredientAdditive => 'Aditivo';

  @override
  String get analysis_ingredientNormal => 'Normal';

  @override
  String get analysis_unknownFood => 'Comida desconocida';

  @override
  String get analysis_pendingModel => 'Respuesta del modelo pendiente';

  @override
  String get analysis_processingLabel => 'Procesamiento';

  @override
  String get analysis_resultTitle => 'Resultado del análisis';

  @override
  String get analysis_ingredientSection => 'Análisis de ingredientes';

  @override
  String get analysis_fieldFunction => 'Función';

  @override
  String get analysis_fieldNutrition => 'Nutrición';

  @override
  String get analysis_fieldComplianceProcessing => 'Cumplimiento/Procesamiento';

  @override
  String get analysis_fieldRisk => 'Riesgo';

  @override
  String get analysis_fieldAdvice => 'Consejo';

  @override
  String get analysis_expandAll => 'Mostrar todos los ingredientes';

  @override
  String get analysis_collapseAll => 'Ingredientes de colapso';

  @override
  String analysis_itemsRemaining(Object count) {
    return '$count más ingredientes ocultos';
  }

  @override
  String get analysis_generatingDetails =>
      'Se está generando un análisis detallado de ingredientes, por favor espere.';

  @override
  String get analysis_noDetails =>
      'Aún no hay información detallada sobre los ingredientes.';

  @override
  String get analysis_detailFailed => 'El análisis detallado falló';

  @override
  String get analysis_detailGenerating => 'Suplemento de análisis detallado';

  @override
  String get analysis_detailError =>
      'Error de actualización del resultado detallado';

  @override
  String get analysis_detailFailedMessage =>
      'El modelo no devolvió los resultados estructurados utilizables. Por favor vuelva a iniciar el análisis.';

  @override
  String get analysis_detailGeneratingMessage =>
      'Los resultados preliminares están disponibles. Se complementa el análisis detallado. Puede esperar o refrescar manualmente.';

  @override
  String get analysis_detailErrorMessage =>
      'El último refresco fue infructuoso, pero los resultados mostrados no son afectados. Prueba de nuevo más tarde.';

  @override
  String get analysis_generating => 'Geneporción';

  @override
  String get analysis_refetch => 'Resultados de la restitución';

  @override
  String get analysis_refreshDetails => 'Detalles del refresco';

  @override
  String get analysis_extraInfo => 'Información complementaria';

  @override
  String get analysis_extraDesc =>
      'Análisis de reclamaciones adicionales y estado de actualización mostrado aquí.';

  @override
  String get analysis_disclaimer => 'Descargo';

  @override
  String get analysis_disclaimerContent =>
      'Este análisis es generado por un modelo AI de la lista de ingredientes y fuentes públicas. Es sólo para referencia y no es asesoramiento médico o legal.\nInformación aditiva de alimentos referencias GB 2760-2024 y fuentes públicas.\nEl cumplimiento regulatorio es determinado por los reguladores y la etiqueta del producto.\nConsulte a un médico o dietista para tener problemas de salud específicos.';

  @override
  String get analysis_reportClaimTitle => 'Análisis de las reclamaciones';

  @override
  String get analysis_reportPollTitle => 'Estado de la votación';

  @override
  String get analysis_reportPollError => 'Último error de refresco';

  @override
  String get analysis_reportDetailTitle => 'Análisis detallado';

  @override
  String get analysis_reportDetailError =>
      'Análisis detallado de ingredientes falló';

  @override
  String get analysis_labelCompliance => 'Cumplimiento';

  @override
  String get analysis_labelProcessing => 'Procesamiento';

  @override
  String get history_sourceImage => 'Escáneos de imagen';

  @override
  String get history_sourceManual => 'Entrada manual';

  @override
  String get history_sourceDefault => 'Análisis de Ingredientes';

  @override
  String get history_all => 'Todos';

  @override
  String get history_meals => 'Calorías';

  @override
  String get history_adjusted => 'Porción ajustada';

  @override
  String get history_title => 'Análisis de historia';

  @override
  String get history_description =>
      'Pulse para obtener detalles, tire para refrescar o girar a la izquierda para eliminar.';

  @override
  String history_metricTotal(Object count) {
    return 'Total $count';
  }

  @override
  String history_metricHealthy(Object count) {
    return 'Saludable $count';
  }

  @override
  String history_metricAttention(Object count) {
    return 'Atención $count';
  }

  @override
  String get history_emptyTitle => 'No hay historia de análisis todavía';

  @override
  String get history_emptyDesc =>
      'Tome una foto de comida o ingrediente para guardar su primer resultado.';

  @override
  String get history_deleteTitle => 'Confirmación Borrador';

  @override
  String get history_deleteContent =>
      '¿Estás seguro de que quieres borrar este registro de análisis?';

  @override
  String get history_delete => 'Eliminar';

  @override
  String get history_deleteSuccess => 'Suprimido con éxito';

  @override
  String get history_unnamedProduct => 'Producto sin nombre';

  @override
  String history_ingredientCount(Object count) {
    return '$count ingredientes';
  }

  @override
  String get duel_loginPrompt => 'Inicia sesión para participar en los duelos';

  @override
  String get duel_loginDesc =>
      'Colecciona cartas, reta a otros detectives y consulta tus resultados.';

  @override
  String get camera_ocrUnavailable =>
      'El reconocimiento de texto no está disponible. Pruebe de nuevo más tarde o introduzca los ingredientes manualmente.';

  @override
  String get history_loginPrompt =>
      'Inicie sesión para ver historia del análisis';

  @override
  String get history_loginDesc =>
      'Inicie sesión para revisar calorías, ajustar porciones y revisitar análisis de ingredientes.';

  @override
  String get history_loginButton => 'Iniciar sesión / Crear cuenta';

  @override
  String get history_syncing => 'Historia de sincronización...';

  @override
  String history_previewIngredients(Object count) {
    return 'Detectado $count ingredientes. Pulse para ver el análisis detallado.';
  }

  @override
  String get history_previewDefault =>
      'Ver el análisis completo de ingredientes y consejos personalizados.';

  @override
  String get subscription_purchaseCancelled => 'Compra cancelada';

  @override
  String get subscription_purchaseFailed =>
      'La compra falló, por favor vuelva a intentarlo más tarde';

  @override
  String get subscription_purchaseError => 'La compra falló';

  @override
  String get subscription_restoreSuccess => 'Compras restauradas';

  @override
  String get subscription_restoreNotFound =>
      'No se han encontrado compras para restaurar';

  @override
  String get subscription_restoreFailed =>
      'Restore falló, por favor intente de nuevo más tarde';

  @override
  String get subscription_restoreError => 'Restore falló';

  @override
  String get subscription_planAnnual => 'Anual';

  @override
  String get subscription_planAnnualDesc =>
      'Análisis de fotos ilimitado, carga de álbum y entrada manual para un año completo, con consejos de salud personalizados';

  @override
  String get subscription_planQuarterly => 'Trimestral';

  @override
  String get subscription_planQuarterlyDesc =>
      'Análisis de fotos ilimitado, carga de álbum y entrada manual durante tres meses';

  @override
  String get subscription_planMonthly => 'mensual';

  @override
  String get subscription_planMonthlyDesc =>
      'Análisis de fotos ilimitado, subida de álbumes y entrada manual';

  @override
  String get subscription_planDurationYear => '1 año';

  @override
  String get subscription_planDurationQuarter => '3 meses';

  @override
  String get subscription_planDurationMonth => '1 mes';

  @override
  String get subscription_bestValue => 'El mejor valor';

  @override
  String get subscription_unitDay => 'día';

  @override
  String get subscription_unitWeek => 'semana';

  @override
  String get subscription_unitMonth => 'mes';

  @override
  String get subscription_unitYear => 'año';

  @override
  String get subscription_trialPrefix => 'Juicio libre';

  @override
  String get subscription_title => 'Pasar a Pro';

  @override
  String get subscription_loadError =>
      'No se pueden cargar opciones de suscripción';

  @override
  String get subscription_retryHint => 'Inténtelo de nuevo más tarde.';

  @override
  String get subscription_infoTitle => 'Información de suscripción';

  @override
  String get subscription_infoContent =>
      'Suscríbete para desbloquear: análisis de fotos, análisis de carga de álbumes, entrada manual de ingredientes.\nEl pago se cargará a su cuenta de iTunes. Renovaciones automáticas de suscripción dentro de las 24 horas antes de que finalice el período actual. Gestione o cancele la renovación automática en la configuporción de su cuenta iTunes.';

  @override
  String get subscription_termsOfService => 'Términos del servicio';

  @override
  String get subscription_privacyPolicy => 'Política de privacidad';

  @override
  String get subscription_restorePurchases => 'Restaurar las compras';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo, luego se renueva a $price. Cancelar en cualquier momento.';
  }

  @override
  String get subscription_subscribeNow => 'Suscríbase ahora';

  @override
  String get profile_defaultUserName => 'Usuario';

  @override
  String get profile_loggedInUser => 'Firmada';

  @override
  String get profile_emailBound => 'Verificado';

  @override
  String get profile_supabaseAccount => 'Cuenta de Supabase';

  @override
  String get profile_healthProfileEnabled =>
      'Perfil de salud activo. El análisis incluirá consejos personalizados basados en sus datos de salud.';

  @override
  String get profile_healthProfileDisabled =>
      'Complete su perfil de salud para una evaluación más precisa del azúcar, la sal y los aditivos para sus necesidades.';

  @override
  String get profile_editHealthInfo => 'Editar datos de salud';

  @override
  String get profile_addHealthInfo => 'Añadir Información de salud';

  @override
  String get profile_healthInfoTitle => 'Información sobre salud';

  @override
  String get profile_healthInfoSubtitle =>
      'Estos datos impactan directamente las alertas dietéticas y advertencias de riesgo del modelo.';

  @override
  String get profile_statsTitle => 'Estantes de uso';

  @override
  String get profile_statsSubtitle =>
      'Basado en los registros de análisis sincronizados con esta cuenta.';

  @override
  String get profile_analysisCount => 'Análisis';

  @override
  String get profile_healthyFood => 'Salud';

  @override
  String get profile_attentionFood => 'Mira.';

  @override
  String get profile_accountSection => 'Cuenta \" Servicios';

  @override
  String get profile_accountSectionDesc =>
      'Administrar su cuenta, ver guías y entender el uso de datos.';

  @override
  String get profile_helpDesc =>
      'Carga, reconocimiento, análisis y guía de historia';

  @override
  String get profile_privacyPolicyDesc =>
      'Cómo manejamos los datos de salud, las imágenes y los resultados del análisis';

  @override
  String get profile_icpRecord => 'Registro ICP';

  @override
  String get profile_deleteAccountDesc =>
      'Eliminar permanentemente la cuenta y todos los antecedentes de análisis';

  @override
  String get profile_signOutDesc => 'Cerrar sesión y continuar como invitado';

  @override
  String get profile_pro => 'Ingredient Detective Pro';

  @override
  String get profile_upgradePro => 'Pasar a Pro';

  @override
  String get profile_proActive => 'Activo';

  @override
  String get profile_proInactive => 'Inactivo';

  @override
  String get profile_proEnabledDesc =>
      'Active — carga de imagen y análisis de texto desbloqueado';

  @override
  String get profile_proDisabledDesc =>
      'Inactivo — suscríbete para desbloquear la cámara, la galería y el análisis manual de entrada';

  @override
  String get profile_checkingStatus =>
      'Comprobando el estado de suscripción...';

  @override
  String get profile_signOutTitle => 'Cerrar sesión';

  @override
  String get profile_signOutContent =>
      'Tendrás que iniciar sesión de nuevo para ver tu historial. ¿Cerrar sesión?';

  @override
  String get profile_cancel => 'Cancelar';

  @override
  String get profile_signOutConfirm => 'Cerrar sesión';

  @override
  String get profile_deleteAccountTitle => 'Eliminar cuenta';

  @override
  String get profile_deleteAccountContent =>
      'Su cuenta, todo el historial de análisis y la información de salud serán eliminados permanentemente y no se puede recuperar.';

  @override
  String get profile_deleteAccountConfirm => 'Eliminar cuenta';

  @override
  String get profile_finalConfirmTitle => 'Confirmación final';

  @override
  String get profile_finalConfirmContent =>
      'Esta acción es irreversible. Confirmación eliminará inmediatamente su cuenta y todos los datos.';

  @override
  String get profile_thinkAgain => 'Piense de nuevo.';

  @override
  String get profile_accountDeleted => 'Cuenta eliminada';

  @override
  String get profile_deleteFailed => 'Eliminar falló:';

  @override
  String get profile_healthDialogTitle => 'Información personal de salud';

  @override
  String get profile_nickname => 'Apodo';

  @override
  String get profile_gender => 'Género';

  @override
  String get profile_height => 'Altura (cm)';

  @override
  String get profile_weight => 'Peso (kg)';

  @override
  String get profile_healthHistory => 'Historia de la salud';

  @override
  String get profile_healthHistoryHint =>
      'E.g., hipertensión, intolerancia a la glucosa, enfermedad renal (opcional)';

  @override
  String get profile_healthNote =>
      'El análisis utiliza estos datos para consejos personalizados, como alertas de ingredientes de alto nivel o de alta sal.';

  @override
  String get profile_healthConsent =>
      'Acepto que se envíen los datos de salud anteriores a un servicio de IA externo solo para generar este análisis.';

  @override
  String get profile_healthConsentRequired =>
      'Por favor, lea y acceda al aviso de datos sobre salud primero.';

  @override
  String get profile_save => 'Guardar';

  @override
  String get profile_ok => 'Aceptar';

  @override
  String get profile_male => 'Hombre';

  @override
  String get profile_female => 'Mujer';

  @override
  String get profile_otherGender => 'Otro';

  @override
  String get profile_noDisclose => 'Prefiero no decirlo';

  @override
  String profile_heightFormat(Object v) {
    return '$v cm';
  }

  @override
  String profile_weightFormat(Object v) {
    return '$v kg';
  }

  @override
  String profile_conditionsFormat(Object v) {
    return 'Historia: $v';
  }

  @override
  String get profile_noHealthData =>
      'Añadir información sobre salud para las alertas dietéticas personalizadas en los resultados de su análisis.';

  @override
  String get profile_helpTitle => 'Ayuda';

  @override
  String get profile_helpStep1 =>
      '1. Subir una imagen de paquete de alimentos o introducir manualmente ingredientes en la página Análisis.';

  @override
  String get profile_helpStep2 =>
      '2. El sistema extrae texto de ingrediente, luego el modelo realiza análisis de elementos por tema.';

  @override
  String get profile_helpStep3 =>
      '3. Si ha añadido información sobre la salud, los resultados incluirán alertas dietéticas personalizadas.';

  @override
  String get profile_helpStep4 =>
      '4. Cada análisis es auto-salvado a la historia de su cuenta.';

  @override
  String get profile_loginPromptTitle =>
      'Inicie sesión para las características completas';

  @override
  String get profile_loginPromptDesc =>
      'Inicie sesión para ver la historia del análisis, gestionar su perfil de salud y obtener alertas dietéticas personalizadas.';

  @override
  String get profile_loginButton => 'Iniciar sesión / Crear cuenta';

  @override
  String get ocr_review_title => 'Ingredientes de revisión';

  @override
  String ocr_review_description(Object count) {
    return 'A continuación se muestra el resultado OCR. Puede editar o añadir contenido antes de iniciar el análisis.\nOCR identificó $count ingredientes.';
  }

  @override
  String get ocr_review_enterContent =>
      'Por favor ingrese el contenido del ingrediente';

  @override
  String get ocr_review_productName => 'Nombre del producto (opcional)';

  @override
  String get ocr_review_productNameHint => 'por ejemplo, Yogurt Flavored';

  @override
  String get ocr_review_ingredients => 'Ingredientes';

  @override
  String get ocr_review_ingredientsHint =>
      'por ejemplo, harina de trigo, azúcar, aceite vegetal, sal, sabor';

  @override
  String get ocr_review_delimiterHint =>
      'Consejo: Ingredientes separados con comas, ymicolons o roturas de línea. Información nutricional (proteína, grasa, etc.) también se puede mantener para un análisis más completo.';

  @override
  String get ocr_review_proOnly => 'Solo para miembros Pro';

  @override
  String get ocr_review_later => 'Más tarde';

  @override
  String get ocr_review_upgradePro => 'Pasar a Pro';

  @override
  String get ocr_review_back => 'Volver';

  @override
  String get ocr_review_analyzing => 'Analizando...';

  @override
  String get ocr_review_startAnalysis => 'Iniciar análisis';

  @override
  String get ocr_review_analysisFailed => 'El análisis falló:';

  @override
  String get login_forgotPasswordUnavailable =>
      'Todavía no está disponible el restablecimiento de contraseñas de autoservicio. Por favor, póngase en contacto con support@ingredient-detective.com desde su correo electrónico registrado.';

  @override
  String get common_ok => 'Aceptar';

  @override
  String get common_close => 'Cerrar';

  @override
  String get common_view => 'Ver';

  @override
  String get common_remove => 'Quitar';

  @override
  String get common_undo => 'Deshacer';

  @override
  String get common_failed => 'Por favor, inténtelo de nuevo más tarde.';

  @override
  String get common_loadFailed => 'Por favor, intente de nuevo.';

  @override
  String get home_feedback => 'Comentarios';

  @override
  String get home_duels => 'Duelos';

  @override
  String get home_duelTitle => 'Duelos de detectives';

  @override
  String get camera_unavailable => 'Sin cámara disponible.';

  @override
  String get camera_initFailure => 'No podía empezar la cámara.';

  @override
  String get camera_takeFailure => 'No podía tomar una foto.';

  @override
  String get camera_pickFailure => 'No podía seleccionar la foto.';

  @override
  String get camera_frameMeal => 'Coloque toda la comida en el marco.';

  @override
  String get camera_frameLabel =>
      'Fitar la lista de ingredientes completos en el marco.';

  @override
  String get camera_capture => 'Toma una foto.';

  @override
  String get camera_angle =>
      'Fotografía toda la placa desde arriba en un ángulo de buena luz.';

  @override
  String get camera_center =>
      'Centrar la lista de ingredientes y mantener todo el texto en foco.';

  @override
  String get camera_switch => 'Cambiar cámara';

  @override
  String get camera_quotaLoading => 'Comprobando el límite diario...';

  @override
  String get camera_quick => 'Análisis rápido';

  @override
  String get camera_meal => 'Calorías';

  @override
  String get camera_label => 'Ingredientes';

  @override
  String get camera_question => '¿Cuántas calorías tiene?';

  @override
  String get camera_selectLabel => 'Elegir foto de la etiqueta';

  @override
  String get camera_nutrients =>
      'Fotografía el plato entero para estimar calorías, proteínas, grasas y carbohidratos.';

  @override
  String get camera_clearLabel =>
      'Elija una imagen clara de toda la lista de ingredientes.';

  @override
  String get camera_selectPhoto => 'Elegir foto';

  @override
  String get camera_takeMeal => 'Fotografiar comida';

  @override
  String get camera_mealCost =>
      'Si se reconoce la comida, se descontará un análisis.';

  @override
  String get camera_cardRule =>
      'Solo puedes crear cartas para duelos a partir de fotos.';

  @override
  String get meal_breakfast => 'Desayuno';

  @override
  String get meal_lunch => 'Comida';

  @override
  String get meal_dinner => 'Cena';

  @override
  String get meal_snack => 'Colación';

  @override
  String get meal_energy => 'Calorías';

  @override
  String get meal_carbs => 'Carbohidratos';

  @override
  String get meal_fat => 'Grasas';

  @override
  String get meal_protein => 'Proteínas';

  @override
  String get meal_grams => 'g';

  @override
  String get meal_kcal => 'kcal';

  @override
  String get meal_unchanged => 'Lo mismo que la comida original';

  @override
  String meal_more(Object amount) {
    return '$amount más que en la comida original';
  }

  @override
  String meal_less(Object amount) {
    return '$amount menos que en la comida original';
  }

  @override
  String get meal_recheck =>
      'Compruebe los tamaños de la comida y las porciones.';

  @override
  String meal_tip(Object food, Object nutrient) {
    return 'Para ajustar $nutrient, empieza por la fuente principal, $food.';
  }

  @override
  String meal_summary(
    Object amount,
    Object change,
    Object nutrient,
    Object tip,
  ) {
    return '$nutrient ≈ $amount. $change. $tip';
  }

  @override
  String get meal_editTime => 'Cambiar hora';

  @override
  String get meal_future =>
      'El tiempo de la comida no puede estar en el futuro.';

  @override
  String get meal_timeAuto =>
      'Cambiar el tiempo actualiza el tipo de comida. Aún puedes seleccionarlo manualmente.';

  @override
  String get meal_time => 'Hora de la comida';

  @override
  String get meal_prev => 'Día anterior';

  @override
  String get meal_next => 'Día siguiente';

  @override
  String meal_today(Object count) {
    return 'Hoy · Comidas registradas: $count';
  }

  @override
  String meal_day(Object count) {
    return 'Consumo diario · Comidas: $count';
  }

  @override
  String meal_estimate(Object value) {
    return '≈ $value kcal';
  }

  @override
  String meal_range(Object range) {
    return 'Intervalo estimado: $range kcal';
  }

  @override
  String get meal_selectionTime =>
      'Tiempo de foto no disponible. Usando el tiempo de selección.';

  @override
  String get meal_photoTime => 'Usando el tiempo que se tomó la foto.';

  @override
  String get meal_badPhoto =>
      'No se puede leer la foto. Seleccione una imagen JPEG o PNG.';

  @override
  String get meal_noFood =>
      'No hay comida detectada. Prueba una foto de comida más clara.';

  @override
  String get meal_quota =>
      'Límite diario alcanzado. Prueba mañana o canjea puntos para más análisis.';

  @override
  String get meal_invalid =>
      'No hay estimaciones confiables. Trate de tomar una foto desde otro ángulo.';

  @override
  String get meal_failed =>
      'Estimar no disponible. Revise su conexión e inténtelo de nuevo.';

  @override
  String get meal_confirm => 'Confirmar foto de la comida';

  @override
  String get meal_title => 'Estimación de calorías';

  @override
  String get meal_review => 'Estimar las calorías de esta comida';

  @override
  String get meal_uploadNotice =>
      'Al confirmar, se enviarán a Qwen la foto y los datos de salud que hayas autorizado compartir. Nuestro servidor guarda la estimación, pero no la foto. Evita incluir datos personales en la imagen.';

  @override
  String get meal_cost =>
      'Si se reconoce la comida, se descontará un análisis.';

  @override
  String get meal_busy => 'Identificando alimentos…';

  @override
  String get meal_send => 'Subir y estimar';

  @override
  String get meal_again => 'Volver a estimar';

  @override
  String get meal_reselect => 'Elegir otra foto';

  @override
  String get meal_weight => 'Cantidad consumida';

  @override
  String get meal_weightHint => '0.1–10000 g';

  @override
  String get meal_unsaved => 'Cambios sin guardar';

  @override
  String get meal_discard => 'Descartar cambios';

  @override
  String meal_saved(Object date, Object type) {
    return '✓ $date · $type';
  }

  @override
  String get meal_advice => 'Consejos de alimentación';

  @override
  String get meal_include => 'Incluir en el total diario';

  @override
  String get meal_includeHint =>
      'Cuenta calorías y nutrientes usando porciones actuales.';

  @override
  String get meal_excludeHint =>
      'Guardar la estimación sin añadirla a los totales.';

  @override
  String get meal_scale =>
      'Escala de alimentos restantes de sus porciones originales';

  @override
  String get meal_half => 'Media porción';

  @override
  String get meal_one => 'Una porción';

  @override
  String get meal_two => 'Doble';

  @override
  String get meal_items => 'Detalle de alimentos';

  @override
  String get meal_edit => 'Toca un alimento para cambiar su peso.';

  @override
  String get meal_autoSave =>
      'Toca un alimento para ajustar su peso. Los cambios se guardan automáticamente sin gastar otro análisis.';

  @override
  String get meal_saveFailed => 'No se pudo guardar. Toca para reintentar.';

  @override
  String get meal_restore => 'Restaurar comida original';

  @override
  String get meal_editWeight => 'Editar peso';

  @override
  String meal_removed(Object food) {
    return 'Retirado $food';
  }

  @override
  String get meal_disclaimer =>
      'Las fotos no pueden mostrar partes exactas, aceite o salsas. Calorias y nutrientes son estimaciones, no consejos médicos.';

  @override
  String get meal_back => 'Volver al historial';

  @override
  String get meal_new => 'Otra comida';

  @override
  String get history_today => 'Hoy';

  @override
  String get history_daily => 'Por día';

  @override
  String get history_recent => 'Recientes';

  @override
  String get history_excluded => 'Excluido de la ingesta';

  @override
  String history_counted(Object value) {
    return '✓ ≈ $value kcal';
  }

  @override
  String history_moved(Object date) {
    return 'Movedo a $date';
  }

  @override
  String get history_emptyDay => 'No hay registros coincidentes para este día';

  @override
  String get duel_alreadyMinted => 'Este análisis ya tiene una tarjeta.';

  @override
  String get duel_unverifiedError =>
      'No se pueden enumerar las tarjetas de entrada manual.';

  @override
  String get duel_full =>
      'Sin ranuras gratuitas. Retiro una tarjeta o puntos redimidos para una ranura.';

  @override
  String get duel_alreadyListed => 'Esta tarjeta ya está en el mercado.';

  @override
  String get duel_usedError => 'Esta tarjeta ya ha luchado.';

  @override
  String get duel_defendedError =>
      'Esta tarjeta ya ha sido desafiada y no puede ser listada de nuevo.';

  @override
  String get duel_limit =>
      'No quedan duelos hoy. Vuelve mañana o canjea puntos.';

  @override
  String get duel_own => 'No puedes desafiar tu propia tarjeta.';

  @override
  String get duel_insufficient => 'Puntos insuficientes';

  @override
  String get duel_maxError => 'Nivel máximo alcanzado.';

  @override
  String get duel_closed => 'Listo cerrado, prueba otra tarjeta.';

  @override
  String get duel_missing =>
      'No hay ingredientes disponibles para esta tarjeta.';

  @override
  String get duel_points => 'Puntos de detective';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return 'Victoria $wins · Derrota $losses · Empate $draws';
  }

  @override
  String get duel_redeem => 'Canjear';

  @override
  String get duel_analyses => 'Análisis de hoy';

  @override
  String get duel_today => 'Duelos de hoy';

  @override
  String get duel_slots => 'Espacios';

  @override
  String get duel_cards => 'Mis cartas';

  @override
  String get duel_market => 'Mercado';

  @override
  String get duel_reports => 'Resultados';

  @override
  String get duel_empty => 'Aún no tienes cartas';

  @override
  String get duel_emptyHint =>
      'Elegir foto de la etiqueta › Iniciar análisis › Crear carta';

  @override
  String get duel_listed => 'Publicada';

  @override
  String get duel_unverified => 'Solo colección';

  @override
  String get duel_challenged => 'Ya desafiado';

  @override
  String get duel_list => 'Publicar';

  @override
  String get duel_listings => 'Mis ofertas';

  @override
  String get duel_keep => 'Un defensor ganador se queda en el mercado.';

  @override
  String get duel_flipHint =>
      'Solo verás el reverso hasta que se revelen las cartas.';

  @override
  String get duel_marketEmpty => 'No hay cartas disponibles';

  @override
  String get duel_wait =>
      'Enlista una tarjeta y espera a que otros detectives te denuncien.';

  @override
  String duel_challenges(Object count) {
    return 'Desafíos: $count';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return 'Ingredientes $ingredients · Aditivos $additives';
  }

  @override
  String get duel_yours => 'Tu listado';

  @override
  String get duel_withdraw => 'Retirar';

  @override
  String get duel_challenge => 'Retar';

  @override
  String get duel_noResults => 'Aún no hay resultados';

  @override
  String get duel_start =>
      'Elija una tarjeta del mercado, compare la salud o el daño y voltee para ver el resultado.';

  @override
  String get duel_drawShort => 'Empate';

  @override
  String get duel_win => 'Victoria';

  @override
  String get duel_loss => 'Derrota';

  @override
  String get duel_attacked => 'Ataqué';

  @override
  String get duel_defended => 'Defendí';

  @override
  String get duel_health => 'Salud';

  @override
  String get duel_harm => 'Daño';

  @override
  String duel_earned(Object points) {
    return '+$points puntos';
  }

  @override
  String get duel_listQuestion => '¿Publicar en el mercado?';

  @override
  String duel_listConfirm(Object card) {
    return 'Se publicará $card. Solo se verá el reverso. La carta seguirá si gana y se retirará si pierde o empata. Máximo de 3 retos.';
  }

  @override
  String get duel_publish => 'Publicar';

  @override
  String get duel_waiting => 'Listo y esperando un reto.';

  @override
  String get duel_listFailed => 'No pude listar la tarjeta, intente de nuevo.';

  @override
  String get duel_withdrawn => 'Carta retirada del mercado.';

  @override
  String get duel_withdrawFailed => 'No pude retirar la tarjeta.';

  @override
  String get duel_noVerified =>
      'No hay tarjetas verificadas disponibles para jugar.';

  @override
  String get duel_failed => 'El reto falló, intenta de nuevo.';

  @override
  String get duel_flip => 'Duelo de cartas';

  @override
  String get duel_opponent => 'Rival';

  @override
  String get duel_select => 'Selecciona tu carta';

  @override
  String get duel_dimension => 'Selecciona el criterio';

  @override
  String get duel_healthMode => 'Salud';

  @override
  String get duel_harmMode => 'Daño';

  @override
  String get duel_higherHealth => 'Gana la carta más saludable';

  @override
  String get duel_higherHarm => 'Gana la de mayor daño';

  @override
  String get duel_mine => 'Mi valor';

  @override
  String get duel_play => 'Revelar · 1 duelo';

  @override
  String get duel_rules =>
      'La carta rival se oculta hasta que el servidor determina el resultado. Cada carta ataca una sola vez. Si gana al defender, sigue en el mercado.';

  @override
  String get duel_draw => 'Empate';

  @override
  String get duel_attackWin => 'Reto ganado';

  @override
  String get duel_defenseWin => 'Defensa exitosa';

  @override
  String get duel_attackLoss => 'Reto perdido';

  @override
  String get duel_defenseLoss => 'Defensa fallida';

  @override
  String get duel_youAttack => 'Su ataque';

  @override
  String get duel_theyAttack => 'Su ataque';

  @override
  String get duel_youDefend => 'Tu defensa';

  @override
  String get duel_theyDefend => 'Su defensa';

  @override
  String get duel_fixed =>
      'Los puntos se fijan cuando se crean las tarjetas. El servidor decide el resultado.';

  @override
  String duel_redeemTitle(Object item) {
    return '¿Canjear $item?';
  }

  @override
  String duel_price(Object cost) {
    return '$cost puntos';
  }

  @override
  String get duel_accept => 'Confirmar canje';

  @override
  String duel_redeemed(Object item) {
    return 'Canje realizado · $item';
  }

  @override
  String get duel_redeemFailed => 'El intercambio falló, intenta de nuevo.';

  @override
  String get duel_earnMore => 'Gana más duelos para conseguir puntos.';

  @override
  String get duel_expires =>
      'Gana puntos en los duelos. Los extras canjeados caducan al final del día.';

  @override
  String get duel_max => 'Máximo';

  @override
  String get duel_pending => 'Canjeando…';

  @override
  String get duel_ingredientCount => 'Ingredientes';

  @override
  String get duel_additives => 'Aditivos';

  @override
  String get duel_highRisk => 'Alto riesgo';

  @override
  String get duel_caution => 'Atención';

  @override
  String get duel_verification => 'Verificación';

  @override
  String get duel_verified => 'Verificada';

  @override
  String get duel_collection => 'Solo colección';

  @override
  String get duel_attack => 'Ataque';

  @override
  String get duel_used => 'Usada';

  @override
  String get duel_available => '1 uso';

  @override
  String get duel_defense => 'Defensa';

  @override
  String get duel_canList => 'Se puede enumerar una vez';

  @override
  String get duel_ingredients => 'Lista completa de ingredientes';

  @override
  String duel_frozen(Object version) {
    return 'Las puntuaciones de la tarjeta se fijan en la creación (versión $version).';
  }

  @override
  String get duel_legendary => 'Legendaria';

  @override
  String get duel_epic => 'Épica';

  @override
  String get duel_rare => 'Rara';

  @override
  String get duel_common => 'Común';

  @override
  String get duel_detective => 'Detective';

  @override
  String get duel_reset => 'Se restablece mañana';

  @override
  String get duel_simple => 'Muy pocos ingredientes';

  @override
  String get duel_clean => 'Sin riesgos destacados';

  @override
  String get duel_reveal => 'Flip para revelar las puntuaciones.';

  @override
  String get duel_created => 'Añadida a la colección · Duelos › Mis cartas';

  @override
  String get duel_manual =>
      'Utilice una foto en lugar de entrada manual para crear una tarjeta.';

  @override
  String get duel_noData =>
      'No hay ingredientes disponibles para este análisis.';

  @override
  String get duel_mintFailed => 'No podía crear la tarjeta. Prueba de nuevo.';

  @override
  String get duel_manualHint =>
      'Las entradas manuales no pueden convertirse en tarjetas. Analizar una foto y crear una tarjeta en la parte inferior de los resultados.';

  @override
  String get duel_added => 'Añadida a la colección';

  @override
  String get duel_create => 'Convierte el análisis en una carta';

  @override
  String get duel_listHint => 'Duelos › Mis cartas › Publicar';

  @override
  String get duel_canTrade => 'Duelos › Publicar';

  @override
  String get duel_cardHint =>
      'La tarjeta mantiene esta puntuación. Sólo las pistas en su espalda son visibles en el mercado.';

  @override
  String get duel_mint => 'Crear carta';

  @override
  String get auth_invalid => 'Correo electrónico incorrecto o contraseña.';

  @override
  String get auth_registered =>
      'Correo electrónico ya registrado. Inicia sesión en su lugar.';

  @override
  String get auth_unavailable =>
      'Servicio no disponible. Inténtalo de nuevo más tarde.';

  @override
  String get profile_version => 'Versión actual';

  @override
  String get profile_update => 'Comprobación de actualizaciones';

  @override
  String get profile_appStore => 'Actualizar la aplicación desde App Store.';

  @override
  String get profile_upToDate => 'Tu aplicación está actualizada.';

  @override
  String get profile_checking => 'Comprobando las actualizaciones...';

  @override
  String get update_downloadError => 'Descarga fallido';

  @override
  String get update_browser => 'Abra la página de descarga en su navegador.';

  @override
  String get update_retry =>
      'Descarga fallado. Revise su conexión e intente de nuevo.';

  @override
  String get update_open => 'Página de descarga abierta';

  @override
  String get update_permission => 'Permiso de instalación requerido';

  @override
  String get update_installHelp =>
      'Permite que esta aplicación instale actualizaciones en la configuporción del sistema e intente de nuevo.';

  @override
  String get update_busy => 'Actualización de descarga';

  @override
  String get update_available => 'Actualización disponible';

  @override
  String get update_changes =>
      'Esta actualización incluye mejoras y correcciones de errores.';

  @override
  String get update_distributor =>
      'Esta actualización de Pgyer reemplaza la versión actual y mantiene su historial de análisis.';

  @override
  String get update_now => 'Actualizar ahora';

  @override
  String get permission_camera => 'Acceso a la cámara requerido';

  @override
  String get permission_photos => 'Acceso fotográfico requerido';

  @override
  String get permission_cameraPurpose =>
      'Usa la cámara para tomar fotos de comidas o listas de ingredientes y analizarlas.';

  @override
  String get permission_photosPurpose =>
      'Elige fotos de comidas o listas de ingredientes para analizarlas.';

  @override
  String get permission_hint =>
      'Permitir el acceso para esta aplicación en la configuporción de tu dispositivo, luego volver e intentarlo de nuevo.';

  @override
  String get permission_closeApp => 'Cerrar app';
}
