// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get common_cancel => 'Отмена';

  @override
  String get common_confirm => 'Подтвердить';

  @override
  String get common_back => 'Назад';

  @override
  String get common_save => 'Сохранить';

  @override
  String get common_loading => 'Загрузка...';

  @override
  String get common_error => 'Что-то пошло не так';

  @override
  String get common_retry => 'Повторить';

  @override
  String get home_title => 'Ingredient Detective';

  @override
  String get home_scanButton => 'Сканер';

  @override
  String get home_inputButton => 'Ввести вручную';

  @override
  String get profile_language => 'Язык';

  @override
  String get profile_signOut => 'Выйти';

  @override
  String get profile_healthProfile => 'Профиль здоровья';

  @override
  String get profile_editProfile => 'Изменить данные о здоровье';

  @override
  String get profile_subscription => 'Подписка';

  @override
  String get profile_help => 'Помощь';

  @override
  String get profile_privacyPolicy => 'Политика конфиденциальности';

  @override
  String get profile_deleteAccount => 'Удалить аккаунт';

  @override
  String get analysis_score => 'Оценка состава';

  @override
  String get analysis_compliance => 'Проверка этикетки';

  @override
  String get analysis_complianceNoObviousIssue =>
      'Не найдено очевидных проблем';

  @override
  String get analysis_complianceCheckLabel => 'Проверьте этикетку';

  @override
  String get analysis_complianceInsufficient => 'Недостаточно информации';

  @override
  String get analysis_scoreBasis => 'Как рассчитана оценка';

  @override
  String get analysis_scoreBasisHighRiskAdditive => 'Добавки высокого риска';

  @override
  String get analysis_scoreBasisCautionAdditive => 'Добавки для просмотра';

  @override
  String get analysis_scoreBasisAdditiveCount => 'Многие добавки';

  @override
  String get analysis_scoreBasisSugarFirst =>
      'Сахар в первых трех ингредиентах';

  @override
  String get analysis_scoreBasisSaltFirst =>
      'Соль/натрий в первых трех ингредиентах';

  @override
  String get analysis_scoreBasisFatFirst =>
      'Масло/жир в первых трех ингредиентах';

  @override
  String get analysis_scoreBasisUltraProcessed =>
      'Содержит ароматизаторы, красители и загустители';

  @override
  String get analysis_scoreBasisProcessingHigh => 'Высокообработанный';

  @override
  String get analysis_basisVerified => 'Основы';

  @override
  String get analysis_basisUnverified => 'Типовое суждение';

  @override
  String get analysis_streamWaitingHeader => 'Читать список ингредиентов...';

  @override
  String get analysis_streamGenerating =>
      'Анализ ингредиентов один за другим...';

  @override
  String analysis_quotaRemaining(Object count) {
    return '$count анализов, оставленных сегодня';
  }

  @override
  String get analysis_quotaExceeded =>
      'Достигнут дневной лимит.Пожалуйста, попробуйте завтра.';

  @override
  String get analysis_rateLimited =>
      'Слишком много просьб, пожалуйста, попробуй еще раз.';

  @override
  String get analysis_cachedHint =>
      'Этот список ингредиентов был проанализирован ранее; результаты повторно используются.';

  @override
  String get analysis_retry => 'Повторить';

  @override
  String get analysis_errorGeneric => 'Анализ провалился, попробуй еще раз.';

  @override
  String get analysis_errorTimeout =>
      'Анализ отсрочен. Пожалуйста, попробуйте еще раз.';

  @override
  String get analysis_errorOutput =>
      'Модель вернула неожиданный результат. Пожалуйста, попробуйте еще раз.';

  @override
  String get analysis_errorNoIngredients =>
      'Ингредиенты не были обнаружены. Сфотографируйтесь или введите их вручную.';

  @override
  String get analysis_errorImageTooLarge =>
      'Изображение слишком большое или неподдерживаемое. Пожалуйста, сожми его и повтори.';

  @override
  String get analysis_warnings => 'Предупреждения';

  @override
  String get analysis_overallAssessment => 'Общая оценка';

  @override
  String get analysis_personalizedAdvice => 'Советы для вас';

  @override
  String get analysis_streamAdvice => 'Приготовление диетических советов...';

  @override
  String get analysis_recommendations => 'Рекомендации';

  @override
  String get analysis_ingredients => 'ингредиенты';

  @override
  String get analysis_processing => 'Уровень обработки';

  @override
  String get error_sessionExpired =>
      'Сессия закончилась, пожалуйста, зарегистрируйтесь снова.';

  @override
  String get error_ocrFailed => 'Распознавание CR провалилось';

  @override
  String get error_analysisFailed => 'Анализ провалился';

  @override
  String get error_networkError =>
      'Ошибка в сети. Пожалуйста, проверьте ваше соединение.';

  @override
  String get error_unknown => 'Произошла неизвестная ошибка';

  @override
  String get error_unauthorized => 'У вас нет разрешения на это действие';

  @override
  String get error_fetchHistoryFailed => 'Не удалось загрузить историю';

  @override
  String get error_deleteFailed => 'Исключить не удалось';

  @override
  String get error_accountDeleteFailed => 'Удаление счета не удалось';

  @override
  String get error_subscriptionFailed => 'Не удалось получить статус подписки';

  @override
  String get error_syncSubscriptionFailed =>
      'Не удалось синхронизировать статус подписки';

  @override
  String get error_notConfigured => 'Backend API не настроен';

  @override
  String get error_analysisResultFailed =>
      'Не удалось получить результат анализа';

  @override
  String get home_startAnalysis => 'Начать анализ';

  @override
  String get home_history => 'История';

  @override
  String get home_profile => 'Профиль';

  @override
  String get home_tagline =>
      'Сканировать ингредиенты, получить информацию о здоровье';

  @override
  String get home_permissionTest => 'Разрешительный тест';

  @override
  String get home_analysisTab => 'Сканер';

  @override
  String get home_historyTab => 'История';

  @override
  String get guest_trial =>
      'Один бесплатный анализ без входа. Результат не сохранится.';

  @override
  String get guest_mealUpload =>
      'После подтверждения фото блюда будет отправлено в Qwen. Не загружайте фото с личными данными.';

  @override
  String get camera_loginPrompt =>
      'Бесплатный анализ использован. Войдите, чтобы продолжить.';

  @override
  String get camera_loginRegister => 'Войти / Создать аккаунт';

  @override
  String get camera_proExclusive => 'Эксклюзивный Pro';

  @override
  String get camera_proDescription =>
      'Анализ ингредиентов - это функция Pro, включая сканирование фотографий, загрузку альбома и ручной ввод. Вы все еще можете использовать историю, профиль и другие функции.';

  @override
  String get camera_later => 'Позже';

  @override
  String get camera_upgradePro => 'Перейти на Pro';

  @override
  String get camera_cropTitle => 'Выберите ингредиентную зону';

  @override
  String get camera_confirm => 'Подтвердить';

  @override
  String get camera_ocrFailedMessage =>
      'Не удалось извлечь текст ингредиента из этого изображения. Попробуйте более четкое фото списка ингредиентов или введите ингредиенты вручную.';

  @override
  String get camera_ocrError => 'Распознавание CR провалилось';

  @override
  String get camera_manualInputError =>
      'Пожалуйста, введите хотя бы один ингредиент';

  @override
  String get camera_manualInputTitle => 'Ввод ручных ингредиентов';

  @override
  String get camera_imagePrefix => 'Изображение:';

  @override
  String get camera_productName => 'Название продукта (факультативно)';

  @override
  String get camera_ingredientsLabel => 'Ингредиенты';

  @override
  String get camera_ingredientsHint =>
      'например, мука, сахар, растительное масло, соль, ароматизатор';

  @override
  String get camera_continueAnalysis => 'Продолжить анализ';

  @override
  String get camera_error => 'Ошибка';

  @override
  String get camera_preparing => 'Подготовка анализа';

  @override
  String get camera_whatYouGet => 'Что ты получаешь';

  @override
  String get camera_healthScoreTitle => 'Оценка здоровья и оценка';

  @override
  String get camera_healthScoreDesc =>
      'Проверьте, стоит ли эта еда вашего внимания, прежде чем принимать решение о покупке.';

  @override
  String get camera_ingredientAnalysisTitle => 'Анализ состава';

  @override
  String get camera_ingredientAnalysisDesc =>
      'Не просто идентифицируя названия, но объясняя фактическую роль каждого ингредиента.';

  @override
  String get camera_healthReminderTitle =>
      'Интегрированные в здоровье предупреждения';

  @override
  String get camera_healthReminderDesc =>
      'Более целенаправленные советы для пользователей, управляющих сахаром, весом или хроническими заболеваниями.';

  @override
  String get camera_proActive =>
      'Pro активен. Анализ фотографий и текста разблокирован.';

  @override
  String get camera_proLocked =>
      'Pro не активирован. Функции анализа заблокированы.';

  @override
  String get camera_upgrade => 'модернизировать';

  @override
  String get camera_takePhotoDesc =>
      'Откройте предварительный просмотр камеры, чтобы захватить список ингредиентов напрямую.';

  @override
  String get camera_recommended => 'Сфотографировать состав';

  @override
  String get camera_fromGallery => 'Галерея';

  @override
  String get camera_galleryDesc =>
      'Загрузите существующие изображения пакетов для распознавания и анализа.';

  @override
  String get camera_manualInputDesc =>
      'Введите название продукта и текст ингредиента вручную, когда нет четкого изображения.';

  @override
  String get camera_manualInputButton => 'Ввести вручную';

  @override
  String get camera_photoTipsTitle => 'Как сделать более четкое фото';

  @override
  String get camera_mealTips =>
      'Подобрать всю тарелку в рамке. Можно сфотографировать несколько блюд вместе и потом отрегулировать каждую порцию.';

  @override
  String get camera_mealNote =>
      'Масло и скрытые ингредиенты трудно увидеть. Диапазон калорий - это оценка.';

  @override
  String get camera_packageTips =>
      'Расплющи упаковку и повернись лицом к камере прямо на этикетке. Избегайте бликов и включите весь список ингредиентов.';

  @override
  String get camera_packageNote =>
      'Проверьте и отредактируйте ингредиенты, прежде чем просматривать обработку, этикетки и рекомендации по питанию.';

  @override
  String get login_subtitleSignUp => 'Создайте аккаунт, чтобы начать';

  @override
  String get login_subtitleSignIn =>
      'Войдите, чтобы сохранять и просматривать результаты анализов.';

  @override
  String get login_emailLogin => 'Зарегистрируйтесь с Email';

  @override
  String get login_emailLabel => 'Эл. почта';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired => 'Пожалуйста, введите свой e-mail';

  @override
  String get login_emailInvalid =>
      'Пожалуйста, введите действительное электронное письмо';

  @override
  String get login_passwordLabel => 'Пароль';

  @override
  String get login_passwordHint => 'Не менее 6 символов';

  @override
  String get login_passwordRequired => 'Пожалуйста, введите свой пароль';

  @override
  String get login_passwordMinLength =>
      'Пароль должен быть не менее 6 символов';

  @override
  String get login_confirmPasswordLabel => 'Подтвердить пароль';

  @override
  String get login_confirmPasswordHint => 'Повторно ввести пароль';

  @override
  String get login_confirmPasswordRequired =>
      'Пожалуйста, подтвердите свой пароль';

  @override
  String get login_passwordsNotMatch => 'Пароли не совпадают';

  @override
  String get login_forgotPassword => 'Забыли пароль?';

  @override
  String get login_forgotPasswordTitle => 'Сбросить пароль';

  @override
  String get login_forgotPasswordLabel => 'Эл. почта';

  @override
  String get login_forgotPasswordHint =>
      'Введите свою зарегистрированную электронную почту';

  @override
  String get login_forgotPasswordSend => 'Отправить Reset Email';

  @override
  String get login_forgotPasswordInvalidEmail =>
      'Пожалуйста, введите действительный адрес электронной почты';

  @override
  String get login_signUpButton => 'Создать аккаунт';

  @override
  String get login_signInButton => 'Войти';

  @override
  String get login_toggleSignUp => 'У тебя нет аккаунта?';

  @override
  String get login_toggleSignIn => 'У вас уже есть счет?';

  @override
  String get login_agreementSignUp =>
      'Зарегистрировавшись, вы соглашаетесь с нашей';

  @override
  String get login_agreementSignIn => 'Продолжая, вы соглашаетесь с нашим';

  @override
  String get login_termsOfService => 'Условия использования';

  @override
  String get login_privacyPolicy => 'Политика конфиденциальности';

  @override
  String get login_and => 'и';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed => 'Google не удалось, попробуйте еще раз';

  @override
  String get login_appleFailed =>
      'Подпись Apple не удалась, попробуйте еще раз';

  @override
  String get analysis_scoreExcellent => 'Отлично';

  @override
  String get analysis_scoreGood => 'Хорошо';

  @override
  String get analysis_scoreFair => 'Средне';

  @override
  String get analysis_scorePoor => 'Требует внимания';

  @override
  String get analysis_processingLight => 'Минимальная обработка';

  @override
  String get analysis_processingMedium => 'Умеренная обработка';

  @override
  String get analysis_processingHigh => 'Сильная обработка';

  @override
  String get analysis_processingUnknown => 'неизвестный';

  @override
  String get analysis_ingredientHigh => 'Высокий риск';

  @override
  String get analysis_ingredientSafe => 'Безопасно';

  @override
  String get analysis_ingredientCaution => 'Внимание';

  @override
  String get analysis_ingredientAdditive => 'Пищевая добавка';

  @override
  String get analysis_ingredientNormal => 'Обычно';

  @override
  String get analysis_unknownFood => 'Неизвестная еда';

  @override
  String get analysis_pendingModel => 'Ожидаемый ответ модели';

  @override
  String get analysis_processingLabel => 'обработка';

  @override
  String get analysis_resultTitle => 'Результат анализа';

  @override
  String get analysis_ingredientSection => 'Анализ состава';

  @override
  String get analysis_fieldFunction => 'Назначение';

  @override
  String get analysis_fieldNutrition => 'Питание';

  @override
  String get analysis_fieldComplianceProcessing => 'Соблюдение/обработка';

  @override
  String get analysis_fieldRisk => 'Риск';

  @override
  String get analysis_fieldAdvice => 'Совет';

  @override
  String get analysis_expandAll => 'Показать все ингредиенты';

  @override
  String get analysis_collapseAll => 'Ингредиенты Collapse';

  @override
  String analysis_itemsRemaining(Object count) {
    return 'Еще $count ингредиента спрятаны';
  }

  @override
  String get analysis_generatingDetails =>
      'Проводится детальный анализ ингредиентов, пожалуйста, подождите.';

  @override
  String get analysis_noDetails =>
      'Подробной информации об ингредиентах пока нет.';

  @override
  String get analysis_detailFailed => 'Подробный анализ провалился';

  @override
  String get analysis_detailGenerating => 'Дополнительный подробный анализ';

  @override
  String get analysis_detailError => 'Подробный результат ошибки обновления';

  @override
  String get analysis_detailFailedMessage =>
      'Модель не вернула полезные структурированные результаты. Пожалуйста, повторите анализ.';

  @override
  String get analysis_detailGeneratingMessage =>
      'Предварительные результаты доступны. Детальный анализ дополняется. Вы можете подождать или обновить вручную.';

  @override
  String get analysis_detailErrorMessage =>
      'Последнее обновление было неудачным, но отображаемые результаты не пострадали. Попробуйте еще раз позже.';

  @override
  String get analysis_generating => 'генерировать';

  @override
  String get analysis_refetch => 'Повторно получить результаты';

  @override
  String get analysis_refreshDetails => 'Обновить детали';

  @override
  String get analysis_extraInfo => 'Дополнительная информация';

  @override
  String get analysis_extraDesc =>
      'Дополнительный анализ претензий и статус обновления показаны здесь.';

  @override
  String get analysis_disclaimer => 'отказ от ответственности';

  @override
  String get analysis_disclaimerContent =>
      'Этот анализ генерируется моделью искусственного интеллекта из списка ингредиентов и общедоступных источников. Он предназначен только для справки и не является медицинской или юридической консультацией.\nИнформация о пищевых добавках GB 2760-2024 и общедоступные источники.\nРегуляторное соответствие определяется регулирующими органами и этикеткой продукта.\nПроконсультируйтесь с врачом или диетологом для конкретных проблем со здоровьем.';

  @override
  String get analysis_reportClaimTitle => 'Анализ претензий';

  @override
  String get analysis_reportPollTitle => 'Статус голосования';

  @override
  String get analysis_reportPollError => 'Последняя ошибка обновления';

  @override
  String get analysis_reportDetailTitle => 'Подробный анализ состояния';

  @override
  String get analysis_reportDetailError =>
      'Подробный анализ ингредиентов провалился';

  @override
  String get analysis_labelCompliance => 'Соблюдение';

  @override
  String get analysis_labelProcessing => 'обработка';

  @override
  String get history_sourceImage => 'Изображение: Scan';

  @override
  String get history_sourceManual => 'Ввести вручную';

  @override
  String get history_sourceDefault => 'Ингредиентный анализ';

  @override
  String get history_all => 'Все';

  @override
  String get history_meals => 'Калории';

  @override
  String get history_adjusted => 'Порция изменена';

  @override
  String get history_title => 'Анализ истории';

  @override
  String get history_description =>
      'Нажмите на детали, потяните, чтобы обновить или проведите слева, чтобы удалить.';

  @override
  String history_metricTotal(Object count) {
    return 'Всего $count';
  }

  @override
  String history_metricHealthy(Object count) {
    return 'Здоровый $count';
  }

  @override
  String history_metricAttention(Object count) {
    return 'Внимание $count';
  }

  @override
  String get history_emptyTitle => 'Никакого анализа истории пока нет';

  @override
  String get history_emptyDesc =>
      'Сфотографируйте еду или ингредиент, чтобы сохранить свой первый результат.';

  @override
  String get history_deleteTitle => 'Подтвердить удаление';

  @override
  String get history_deleteContent =>
      'Вы уверены, что хотите удалить эту аналитическую запись?';

  @override
  String get history_delete => 'Удалить';

  @override
  String get history_deleteSuccess => 'Удаленный успешно';

  @override
  String get history_unnamedProduct => 'Неназванный продукт';

  @override
  String history_ingredientCount(Object count) {
    return '$count ингредиента';
  }

  @override
  String get duel_loginPrompt => 'Войдите для участия в дуэлях';

  @override
  String get duel_loginDesc =>
      'Собирайте карты, вызывайте других детективов на дуэль и смотрите результаты.';

  @override
  String get camera_ocrUnavailable =>
      'Распознавание текста недоступно. Попробуйте позже или введите ингредиенты вручную.';

  @override
  String get history_loginPrompt => 'Войти, чтобы посмотреть историю анализа';

  @override
  String get history_loginDesc =>
      'Войдите, чтобы просмотреть калории, отрегулировать порции и пересмотреть анализ ингредиентов.';

  @override
  String get history_loginButton => 'Войти / Создать аккаунт';

  @override
  String get history_syncing => 'Синхронизация истории...';

  @override
  String history_previewIngredients(Object count) {
    return 'Обнаружено $count ингредиента. Нажмите, чтобы увидеть подробный анализ.';
  }

  @override
  String get history_previewDefault =>
      'Просмотреть полный анализ ингредиентов и персонализированные советы.';

  @override
  String get subscription_purchaseCancelled => 'Покупка отменена';

  @override
  String get subscription_purchaseFailed =>
      'Покупка не удалась, пожалуйста, попробуйте еще раз позже.';

  @override
  String get subscription_purchaseError => 'Покупка провалилась';

  @override
  String get subscription_restoreSuccess => 'Покупки восстановлены';

  @override
  String get subscription_restoreNotFound =>
      'Никаких покупок не найдено, чтобы восстановить';

  @override
  String get subscription_restoreFailed =>
      'Восстановление не удалось, пожалуйста, попробуйте еще раз позже';

  @override
  String get subscription_restoreError => 'Восстановление провалилось';

  @override
  String get subscription_planAnnual => 'Годовой';

  @override
  String get subscription_planAnnualDesc =>
      'Неограниченный анализ фотографий, загрузка альбома и ручной ввод в течение всего года с персонализированными советами по здоровью';

  @override
  String get subscription_planQuarterly => 'квартальный';

  @override
  String get subscription_planQuarterlyDesc =>
      'Неограниченный анализ фотографий, загрузка альбома и ручной ввод в течение трех месяцев';

  @override
  String get subscription_planMonthly => 'ежемесячно';

  @override
  String get subscription_planMonthlyDesc =>
      'Неограниченный анализ фотографий, загрузка альбома и ручной ввод';

  @override
  String get subscription_planDurationYear => '1 год';

  @override
  String get subscription_planDurationQuarter => '3 месяца';

  @override
  String get subscription_planDurationMonth => '1 месяц';

  @override
  String get subscription_bestValue => 'Лучшая ценность';

  @override
  String get subscription_unitDay => 'день';

  @override
  String get subscription_unitWeek => 'неделя';

  @override
  String get subscription_unitMonth => 'месяц';

  @override
  String get subscription_unitYear => 'год';

  @override
  String get subscription_trialPrefix => 'Бесплатная пробная версия';

  @override
  String get subscription_title => 'Перейти на Pro';

  @override
  String get subscription_loadError => 'Невозможно загрузить опции подписки';

  @override
  String get subscription_retryHint => 'Попробуйте позже';

  @override
  String get subscription_infoTitle => 'Подписка Info';

  @override
  String get subscription_infoContent =>
      'Подпишитесь на разблокировку: анализ фотографий, анализ загрузки альбома, ручной ввод ингредиентов.\nОплата будет взиматься с вашей учетной записи iTunes. Автообновление подписки в течение 24 часов до окончания текущего периода. Управление или отмена автоматического продления в настройках учетной записи ITunes.';

  @override
  String get subscription_termsOfService => 'Условия использования';

  @override
  String get subscription_privacyPolicy => 'Политика конфиденциальности';

  @override
  String get subscription_restorePurchases => 'Восстановить покупки';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo, затем возобновляется в $price. Отменить в любое время.';
  }

  @override
  String get subscription_subscribeNow => 'Подписаться сейчас';

  @override
  String get profile_defaultUserName => 'Пользователь';

  @override
  String get profile_loggedInUser => 'Подписано';

  @override
  String get profile_emailBound => 'проверенный';

  @override
  String get profile_supabaseAccount => 'Учетная запись Supabase';

  @override
  String get profile_healthProfileEnabled =>
      'Анализ будет включать персонализированные советы на основе ваших данных о здоровье.';

  @override
  String get profile_healthProfileDisabled =>
      'Заполните свой профиль здоровья для более точной оценки сахара, соли и добавок для ваших нужд.';

  @override
  String get profile_editHealthInfo => 'Изменить данные о здоровье';

  @override
  String get profile_addHealthInfo => 'Добавить информацию о здоровье';

  @override
  String get profile_healthInfoTitle => 'Информация о здоровье';

  @override
  String get profile_healthInfoSubtitle =>
      'Эти данные напрямую влияют на диетические оповещения и предупреждения о рисках.';

  @override
  String get profile_statsTitle => 'Статистика использования';

  @override
  String get profile_statsSubtitle =>
      'На основе аналитических записей, синхронизированных с этим счетом.';

  @override
  String get profile_analysisCount => 'анализ';

  @override
  String get profile_healthyFood => 'Здоровый';

  @override
  String get profile_attentionFood => 'Смотри.';

  @override
  String get profile_accountSection => 'Учетные записи и услуги';

  @override
  String get profile_accountSectionDesc =>
      'Управляйте своей учетной записью, просматривайте руководства и понимайте использование данных.';

  @override
  String get profile_helpDesc =>
      'Загрузка, распознавание, анализ и руководство по истории';

  @override
  String get profile_privacyPolicyDesc =>
      'Как мы обрабатываем данные о здоровье, изображения и результаты анализа';

  @override
  String get profile_icpRecord => 'Запись ICP';

  @override
  String get profile_deleteAccountDesc =>
      'Удалить аккаунт и всю историю анализа';

  @override
  String get profile_signOutDesc => 'Выйти и продолжить как гость';

  @override
  String get profile_pro => 'Ingredient Detective Pro';

  @override
  String get profile_upgradePro => 'Перейти на Pro';

  @override
  String get profile_proActive => 'Активный';

  @override
  String get profile_proInactive => 'неактивный';

  @override
  String get profile_proEnabledDesc =>
      'Active — загрузка изображений и анализ текста разблокированы';

  @override
  String get profile_proDisabledDesc =>
      'Неактивный — подписка на разблокировку камеры, галереи и ручного анализа ввода';

  @override
  String get profile_checkingStatus => 'Проверка статуса подписки...';

  @override
  String get profile_signOutTitle => 'Выйти';

  @override
  String get profile_signOutContent =>
      'Для просмотра истории придётся войти снова. Выйти?';

  @override
  String get profile_cancel => 'Отмена';

  @override
  String get profile_signOutConfirm => 'Выйти';

  @override
  String get profile_deleteAccountTitle => 'Удалить аккаунт';

  @override
  String get profile_deleteAccountContent =>
      'Ваша учетная запись, вся история анализа и информация о здоровье будут навсегда удалены и не могут быть восстановлены.';

  @override
  String get profile_deleteAccountConfirm => 'Удалить аккаунт';

  @override
  String get profile_finalConfirmTitle => 'Окончательное подтверждение';

  @override
  String get profile_finalConfirmContent =>
      'Это действие является необратимым.Подтверждение немедленно удалит вашу учетную запись и все данные.';

  @override
  String get profile_thinkAgain => 'Подумайте еще раз';

  @override
  String get profile_accountDeleted => 'Учетная запись удалена';

  @override
  String get profile_deleteFailed => 'Исключить не удалось:';

  @override
  String get profile_healthDialogTitle =>
      'Персональная и медицинская информация';

  @override
  String get profile_nickname => 'Прозвище';

  @override
  String get profile_gender => 'Пол';

  @override
  String get profile_height => 'Высота (см)';

  @override
  String get profile_weight => 'Вес (кг)';

  @override
  String get profile_healthHistory => 'История здравоохранения';

  @override
  String get profile_healthHistoryHint =>
      'Например, гипертония, непереносимость глюкозы, заболевания почек (факультативно)';

  @override
  String get profile_healthNote =>
      'Анализ использует эти данные для персонализированных советов, таких как оповещения об ингредиентах с высоким содержанием сахара или соли.';

  @override
  String get profile_healthConsent =>
      'Я даю согласие на передачу указанных выше данных о здоровье стороннему сервису ИИ только для этого анализа.';

  @override
  String get profile_healthConsentRequired =>
      'Пожалуйста, сначала прочитайте и согласитесь с уведомлением о данных о здоровье.';

  @override
  String get profile_save => 'Сохранить';

  @override
  String get profile_ok => 'ОК';

  @override
  String get profile_male => 'Мужской';

  @override
  String get profile_female => 'Женский';

  @override
  String get profile_otherGender => 'Другой';

  @override
  String get profile_noDisclose => 'Не указывать';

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
    return 'История: $v';
  }

  @override
  String get profile_noHealthData =>
      'Добавьте информацию о здоровье для персонализированных диетических оповещений в результатах анализа.';

  @override
  String get profile_helpTitle => 'Помогите';

  @override
  String get profile_helpStep1 =>
      '1.Загрузите изображение пищевой упаковки или вручную введите ингредиенты на странице Анализа.';

  @override
  String get profile_helpStep2 =>
      '2.Система извлекает текст ингредиента, затем модель выполняет анализ по пунктам.';

  @override
  String get profile_helpStep3 =>
      '3.Если вы добавили информацию о здоровье, результаты будут включать персонализированные диетические оповещения.';

  @override
  String get profile_helpStep4 =>
      '4.Каждый анализ автоматически сохраняется в истории вашей учетной записи.';

  @override
  String get profile_loginPromptTitle => 'Войти в Full Features';

  @override
  String get profile_loginPromptDesc =>
      'Войдите, чтобы просмотреть историю анализа, управлять своим профилем здоровья и получать персонализированные диетические оповещения.';

  @override
  String get profile_loginButton => 'Войти / Создать аккаунт';

  @override
  String get ocr_review_title => 'Обзор ингредиентов';

  @override
  String ocr_review_description(Object count) {
    return 'Ниже приведен результат OCR. Вы можете редактировать или добавлять контент перед началом анализа.\nOCR определил $count ингредиента.';
  }

  @override
  String get ocr_review_enterContent =>
      'Пожалуйста, введите содержание ингредиентов';

  @override
  String get ocr_review_productName => 'Название продукта (факультативно)';

  @override
  String get ocr_review_productNameHint => 'Например, ароматизированный йогурт';

  @override
  String get ocr_review_ingredients => 'Ингредиенты';

  @override
  String get ocr_review_ingredientsHint =>
      'например, пшеничная мука, сахар, растительное масло, соль, ароматизатор';

  @override
  String get ocr_review_delimiterHint =>
      'Совет: Отдельные ингредиенты с запятыми, полуколонами или разрывами линий. Информация о питании (белок, жир и т. д.) также может быть сохранена для более полного анализа.';

  @override
  String get ocr_review_proOnly => 'Только про депутаты';

  @override
  String get ocr_review_later => 'Позже';

  @override
  String get ocr_review_upgradePro => 'Перейти на Pro';

  @override
  String get ocr_review_back => 'Назад';

  @override
  String get ocr_review_analyzing => 'Анализируя...';

  @override
  String get ocr_review_startAnalysis => 'Начать анализ';

  @override
  String get ocr_review_analysisFailed => 'Анализ провалился:';

  @override
  String get login_forgotPasswordUnavailable =>
      'Сброс пароля самообслуживания пока недоступен.Пожалуйста, свяжитесь с support@ingredient-detective.com по электронной почте.';

  @override
  String get common_ok => 'ОК';

  @override
  String get common_close => 'Закрыть';

  @override
  String get common_view => 'Открыть';

  @override
  String get common_remove => 'Убрать';

  @override
  String get common_undo => 'Отменить';

  @override
  String get common_failed => 'Пожалуйста, попробуйте еще раз позже.';

  @override
  String get common_loadFailed =>
      'Не могу загрузить, пожалуйста, попробуйте еще раз.';

  @override
  String get home_feedback => 'Обратная связь';

  @override
  String get home_duels => 'Дуэли';

  @override
  String get home_duelTitle => 'Дуэли детективов';

  @override
  String get camera_unavailable => 'Камеры нет в наличии.';

  @override
  String get camera_initFailure => 'Не удалось запустить камеру.';

  @override
  String get camera_takeFailure => 'Не смог сделать фото.';

  @override
  String get camera_pickFailure => 'Не удалось выбрать фотографию.';

  @override
  String get camera_frameMeal => 'Приготовьте всю еду в рамке.';

  @override
  String get camera_frameLabel =>
      'Составьте полный список ингредиентов в рамке.';

  @override
  String get camera_capture => 'Сделай фото';

  @override
  String get camera_angle =>
      'Сфотографируйте всю пластину сверху под углом в хорошем свете.';

  @override
  String get camera_center =>
      'Сосредоточьте список ингредиентов и держите весь текст в фокусе.';

  @override
  String get camera_switch => 'Сменить камеру';

  @override
  String get camera_quotaLoading => 'Проверка ежедневного лимита...';

  @override
  String get camera_quick => 'Быстрый анализ';

  @override
  String get camera_meal => 'Калории';

  @override
  String get camera_label => 'Состав';

  @override
  String get camera_question => 'Сколько калорий?';

  @override
  String get camera_selectLabel => 'Выбрать фото этикетки';

  @override
  String get camera_nutrients =>
      'Сфотографируйте всю тарелку, чтобы оценить калорийность, белки, жиры и углеводы.';

  @override
  String get camera_clearLabel =>
      'Выберите четкое изображение всего списка ингредиентов.';

  @override
  String get camera_selectPhoto => 'Выбрать фото';

  @override
  String get camera_takeMeal => 'Снять блюдо';

  @override
  String get camera_mealCost => 'Если блюдо распознано, спишется один анализ.';

  @override
  String get camera_cardRule =>
      'Карты для дуэлей можно создать только по результатам анализа фото.';

  @override
  String get meal_breakfast => 'Завтрак';

  @override
  String get meal_lunch => 'Обед';

  @override
  String get meal_dinner => 'Ужин';

  @override
  String get meal_snack => 'Перекус';

  @override
  String get meal_energy => 'Калории';

  @override
  String get meal_carbs => 'Углеводы';

  @override
  String get meal_fat => 'Жиры';

  @override
  String get meal_protein => 'Белки';

  @override
  String get meal_grams => 'g';

  @override
  String get meal_kcal => 'kcal';

  @override
  String get meal_unchanged => 'Примерно так же, как оригинальная еда.';

  @override
  String meal_more(Object amount) {
    return 'На $amount больше, чем изначально';
  }

  @override
  String meal_less(Object amount) {
    return 'На $amount меньше, чем изначально';
  }

  @override
  String get meal_recheck => 'Проверьте размеры продуктов и порций.';

  @override
  String meal_tip(Object food, Object nutrient) {
    return 'Чтобы изменить показатель «$nutrient», начните с основного источника — $food.';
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
  String get meal_editTime => 'Изменить время';

  @override
  String get meal_future => 'Время еды не может быть в будущем.';

  @override
  String get meal_timeAuto =>
      'Изменение времени обновляет тип еды. Вы все еще можете выбрать его вручную.';

  @override
  String get meal_time => 'Время приёма пищи';

  @override
  String get meal_prev => 'Предыдущий день';

  @override
  String get meal_next => 'Следующий день';

  @override
  String meal_today(Object count) {
    return 'Сегодня · Приёмов пищи: $count';
  }

  @override
  String meal_day(Object count) {
    return 'За день · Приёмов пищи: $count';
  }

  @override
  String meal_estimate(Object value) {
    return '≈ $value kcal';
  }

  @override
  String meal_range(Object range) {
    return 'Примерный диапазон: $range kcal';
  }

  @override
  String get meal_selectionTime =>
      'Время фото недоступно. Используя время выбора.';

  @override
  String get meal_photoTime =>
      'Используя время, когда была сделана фотография.';

  @override
  String get meal_badPhoto =>
      'Не могу прочитать фото. Выберите изображение JPEG или PNG.';

  @override
  String get meal_noFood =>
      'Ни одной еды не обнаружено. Попробуй более четкую фотографию еды.';

  @override
  String get meal_quota =>
      'Достигнут дневной лимит. Попробуйте завтра или выкупите баллы за дополнительные анализы.';

  @override
  String get meal_invalid =>
      'Нет надежной оценки. Попробуйте сделать фото под другим углом.';

  @override
  String get meal_failed =>
      'Оцените недоступность, проверьте связь и попробуйте еще раз.';

  @override
  String get meal_confirm => 'Подтвердите фото блюда';

  @override
  String get meal_title => 'Оценка калорийности';

  @override
  String get meal_review => 'Оценить калорийность блюда';

  @override
  String get meal_uploadNotice =>
      'После подтверждения фотография блюда и данные о здоровье, которыми вы разрешили поделиться, будут отправлены в Qwen. Наш сервер сохраняет оценку, но не фотографию. Не используйте фото с личными данными.';

  @override
  String get meal_cost => 'Если блюдо распознано, спишется один анализ.';

  @override
  String get meal_busy => 'Распознаём продукты…';

  @override
  String get meal_send => 'Загрузить и оценить';

  @override
  String get meal_again => 'Оценить снова';

  @override
  String get meal_reselect => 'Выбрать другое фото';

  @override
  String get meal_weight => 'Съедено';

  @override
  String get meal_weightHint => '0.1–10000 g';

  @override
  String get meal_unsaved => 'Есть несохранённые изменения';

  @override
  String get meal_discard => 'Отменить изменения';

  @override
  String meal_saved(Object date, Object type) {
    return '✓ $date · $type';
  }

  @override
  String get meal_advice => 'Советы по питанию';

  @override
  String get meal_include => 'Учесть в итоге за день';

  @override
  String get meal_includeHint =>
      'Подсчитайте калории и питательные вещества, используя текущие порции.';

  @override
  String get meal_excludeHint => 'Сохраните смету, не добавляя ее к суммам.';

  @override
  String get meal_scale =>
      'Шкала оставшихся продуктов из их оригинальных порций';

  @override
  String get meal_half => 'Половина';

  @override
  String get meal_one => 'Порция';

  @override
  String get meal_two => 'Две порции';

  @override
  String get meal_items => 'Состав блюда';

  @override
  String get meal_edit => 'Нажмите на продукт, чтобы изменить его вес.';

  @override
  String get meal_autoSave =>
      'Нажмите на продукт, чтобы изменить вес. Изменения сохраняются автоматически без списания ещё одного анализа.';

  @override
  String get meal_saveFailed =>
      'Не удалось сохранить. Нажмите, чтобы повторить.';

  @override
  String get meal_restore => 'Вернуть исходные порции';

  @override
  String get meal_editWeight => 'Изменить вес';

  @override
  String meal_removed(Object food) {
    return 'Удалено $food';
  }

  @override
  String get meal_disclaimer =>
      'Фотографии не могут показать точные порции, масло или соусы. Калории и питательные вещества - это оценки, а не медицинские рекомендации.';

  @override
  String get meal_back => 'К истории';

  @override
  String get meal_new => 'Ещё одно блюдо';

  @override
  String get history_today => 'Сегодня';

  @override
  String get history_daily => 'По дням';

  @override
  String get history_recent => 'Недавние';

  @override
  String get history_excluded => 'Исключено из приема';

  @override
  String history_counted(Object value) {
    return '✓ ≈ $value kcal';
  }

  @override
  String history_moved(Object date) {
    return 'Перенесён в $date год';
  }

  @override
  String get history_emptyDay => 'Никаких рекордов по этому дню';

  @override
  String get duel_alreadyMinted => 'У этого анализа уже есть карточка.';

  @override
  String get duel_unverifiedError =>
      'Карты из ручных записей не могут быть перечислены.';

  @override
  String get duel_full =>
      'Никаких бесплатных слотов. Снимите карту или выкупите очки за слот.';

  @override
  String get duel_alreadyListed => 'Эта карта уже есть на рынке.';

  @override
  String get duel_usedError => 'Эта карта уже поборолась.';

  @override
  String get duel_defendedError =>
      'Эта карта уже была оспорена и не может быть перечислена снова.';

  @override
  String get duel_limit =>
      'На сегодня дуэли закончились. Вернитесь завтра или обменяйте очки.';

  @override
  String get duel_own => 'Вы не можете оспорить свою собственную карту.';

  @override
  String get duel_insufficient => 'Недостаточно очков';

  @override
  String get duel_maxError => 'Максимальный уровень достигнут.';

  @override
  String get duel_closed => 'Перечень закрыт, попробуй другую карту.';

  @override
  String get duel_missing => 'Ингредиентов для этой карты нет.';

  @override
  String get duel_points => 'Очки детектива';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return 'Победа $wins · Поражение $losses · Ничья $draws';
  }

  @override
  String get duel_redeem => 'Обменять';

  @override
  String get duel_analyses => 'Анализы за день';

  @override
  String get duel_today => 'Дуэли за день';

  @override
  String get duel_slots => 'Места';

  @override
  String get duel_cards => 'Мои карты';

  @override
  String get duel_market => 'Рынок';

  @override
  String get duel_reports => 'Итоги';

  @override
  String get duel_empty => 'Пока нет карт';

  @override
  String get duel_emptyHint =>
      'Выбрать фото этикетки › Начать анализ › Создать';

  @override
  String get duel_listed => 'На рынке';

  @override
  String get duel_unverified => 'Только для коллекции';

  @override
  String get duel_challenged => 'Уже брошенный вызов';

  @override
  String get duel_list => 'Выставить';

  @override
  String get duel_listings => 'Мои карты на рынке';

  @override
  String get duel_keep => 'Победивший защитник остается на рынке.';

  @override
  String get duel_flipHint => 'До раскрытия видны только рубашки карт.';

  @override
  String get duel_marketEmpty => 'Нет доступных карт';

  @override
  String get duel_wait =>
      'Перечислите карту и ждите, пока другие детективы вызовут вас.';

  @override
  String duel_challenges(Object count) {
    return 'Вызовы: $count';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return 'Ингредиенты $ingredients · Добавки $additives';
  }

  @override
  String get duel_yours => 'Ваш список';

  @override
  String get duel_withdraw => 'Снять';

  @override
  String get duel_challenge => 'Вызвать';

  @override
  String get duel_noResults => 'Нет результатов';

  @override
  String get duel_start =>
      'Выберите карту с рынка, сравните здоровье или вред и переверните, чтобы увидеть результат.';

  @override
  String get duel_drawShort => 'Ничья';

  @override
  String get duel_win => 'Победа';

  @override
  String get duel_loss => 'Поражение';

  @override
  String get duel_attacked => 'Моя атака';

  @override
  String get duel_defended => 'Моя защита';

  @override
  String get duel_health => 'Польза';

  @override
  String get duel_harm => 'Вред';

  @override
  String duel_earned(Object points) {
    return '+$points очк.';
  }

  @override
  String get duel_listQuestion => 'Выставить на рынок?';

  @override
  String duel_listConfirm(Object card) {
    return 'Карта $card будет видна только рубашкой вверх. После победы она остаётся, после поражения или ничьей снимается. Не более 3 дуэлей.';
  }

  @override
  String get duel_publish => 'Выставить';

  @override
  String get duel_waiting => 'Перечислены и ждут вызова.';

  @override
  String get duel_listFailed => 'Не могу перечислить карту.';

  @override
  String get duel_withdrawn => 'Список отозван.';

  @override
  String get duel_withdrawFailed =>
      'Я не могу снять карту, попробуйте еще раз.';

  @override
  String get duel_noVerified => 'Нет проверенных карт, доступных для игры.';

  @override
  String get duel_failed => 'Вызов провалился, попробуй еще раз.';

  @override
  String get duel_flip => 'Дуэль карт';

  @override
  String get duel_opponent => 'Соперник';

  @override
  String get duel_select => 'Выберите карту';

  @override
  String get duel_dimension => 'Выберите критерий';

  @override
  String get duel_healthMode => 'Польза';

  @override
  String get duel_harmMode => 'Вред';

  @override
  String get duel_higherHealth => 'Выигрывает большая польза';

  @override
  String get duel_higherHarm => 'Выигрывает больший вред';

  @override
  String get duel_mine => 'У меня';

  @override
  String get duel_play => 'Открыть карты · 1 дуэль';

  @override
  String get duel_rules =>
      'Карта соперника скрыта до решения сервера. Каждая карта атакует один раз. При успешной защите карта остаётся на рынке.';

  @override
  String get duel_draw => 'Ничья';

  @override
  String get duel_attackWin => 'Атака удалась';

  @override
  String get duel_defenseWin => 'Защита удалась';

  @override
  String get duel_attackLoss => 'Атака отбита';

  @override
  String get duel_defenseLoss => 'Защита не удалась';

  @override
  String get duel_youAttack => 'Ваша атака';

  @override
  String get duel_theyAttack => 'Их атака';

  @override
  String get duel_youDefend => 'Ваша защита';

  @override
  String get duel_theyDefend => 'Их защита';

  @override
  String get duel_fixed =>
      'Показатели фиксируются при создании карт. Сервер решает результат.';

  @override
  String duel_redeemTitle(Object item) {
    return 'Обменять на $item?';
  }

  @override
  String duel_price(Object cost) {
    return '$cost очк.';
  }

  @override
  String get duel_accept => 'Подтвердить обмен';

  @override
  String duel_redeemed(Object item) {
    return 'Получено · $item';
  }

  @override
  String get duel_redeemFailed => 'Обмен провалился. Попробуй еще раз.';

  @override
  String get duel_earnMore =>
      'Побеждайте в дуэлях, чтобы получить больше очков.';

  @override
  String get duel_expires =>
      'Получайте очки в дуэлях. Бонусы за очки действуют до конца дня.';

  @override
  String get duel_max => 'максимальный';

  @override
  String get duel_pending => 'Обмен…';

  @override
  String get duel_ingredientCount => 'Ингредиенты';

  @override
  String get duel_additives => 'Добавки';

  @override
  String get duel_highRisk => 'Высокий риск';

  @override
  String get duel_caution => 'Внимание';

  @override
  String get duel_verification => 'проверка';

  @override
  String get duel_verified => 'Проверена';

  @override
  String get duel_collection => 'Только для коллекции';

  @override
  String get duel_attack => 'Атака';

  @override
  String get duel_used => 'Использована';

  @override
  String get duel_available => '1 ход';

  @override
  String get duel_defense => 'Защита';

  @override
  String get duel_canList => 'Может быть перечислен один раз';

  @override
  String get duel_ingredients => 'Полный список ингредиентов';

  @override
  String duel_frozen(Object version) {
    return 'Оценки по картам фиксируются при создании (версия $version). Новые правила не изменят эту карту.';
  }

  @override
  String get duel_legendary => 'Легендарная';

  @override
  String get duel_epic => 'Эпическая';

  @override
  String get duel_rare => 'Редкая';

  @override
  String get duel_common => 'Обычная';

  @override
  String get duel_detective => 'Детектив';

  @override
  String get duel_reset => 'Сброс завтра';

  @override
  String get duel_simple => 'Очень мало ингредиентов';

  @override
  String get duel_clean => 'Явных рисков нет';

  @override
  String get duel_reveal => 'Флип, чтобы раскрыть счеты.';

  @override
  String get duel_created => 'Добавлено в коллекцию · Дуэли › Мои карты';

  @override
  String get duel_manual =>
      'Используйте фотографию вместо ручного ввода для создания карты.';

  @override
  String get duel_noData => 'Ингредиентов для этого анализа нет.';

  @override
  String get duel_mintFailed => 'Не смог создать карту. Попробуй еще раз.';

  @override
  String get duel_manualHint =>
      'Ручные записи не могут стать картами. Проанализируйте фотографию и создайте карту в нижней части результатов.';

  @override
  String get duel_added => 'Добавлено в коллекцию';

  @override
  String get duel_create => 'Создать карту по результатам анализа';

  @override
  String get duel_listHint => 'Дуэли › Мои карты › Выставить';

  @override
  String get duel_canTrade => 'Дуэли › Выставить';

  @override
  String get duel_cardHint =>
      'Карта сохраняет этот счет. На рынке видны только подсказки на ее спине.';

  @override
  String get duel_mint => 'Создать';

  @override
  String get auth_invalid => 'Неправильная электронная почта или пароль.';

  @override
  String get auth_registered => 'Электронная почта уже зарегистрирована.';

  @override
  String get auth_unavailable => 'Служба недоступна, попробуй позже.';

  @override
  String get profile_version => 'Текущая версия';

  @override
  String get profile_update => 'Проверка обновлений';

  @override
  String get profile_appStore => 'Обновите приложение из App Store.';

  @override
  String get profile_upToDate => 'Ваше приложение обновлено.';

  @override
  String get profile_checking => 'Проверка обновлений...';

  @override
  String get update_downloadError => 'Скачать Неудачный';

  @override
  String get update_browser =>
      'Откройте страницу загрузки в вашем браузере вместо этого.';

  @override
  String get update_retry =>
      'Загрузка не удалась, проверьте соединение и попробуйте еще раз.';

  @override
  String get update_open => 'Открытая страница загрузки';

  @override
  String get update_permission => 'Требуется разрешение на установку';

  @override
  String get update_installHelp =>
      'Позвольте этому приложению установить обновления в настройках системы и попробовать еще раз.';

  @override
  String get update_busy => 'Скачать обновление';

  @override
  String get update_available => 'Обновление доступно';

  @override
  String get update_changes =>
      'Это обновление включает в себя улучшения и исправления ошибок.';

  @override
  String get update_distributor =>
      'Это обновление от Pgyer заменяет текущую версию и сохраняет историю анализа.';

  @override
  String get update_now => 'Обновление сейчас';

  @override
  String get permission_camera => 'Доступ к камере необходим';

  @override
  String get permission_photos => 'Требуется доступ к фотографии';

  @override
  String get permission_cameraPurpose =>
      'Камера нужна, чтобы фотографировать блюда и списки ингредиентов для анализа.';

  @override
  String get permission_photosPurpose =>
      'Выберите фотографии блюд или списков ингредиентов для анализа.';

  @override
  String get permission_hint =>
      'Разрешите доступ к этому приложению в настройках вашего устройства, затем вернитесь и попробуйте снова.';

  @override
  String get permission_closeApp => 'Закрыть приложение';
}
