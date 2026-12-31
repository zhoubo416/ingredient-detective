// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get common_cancel => 'إلغاء';

  @override
  String get common_confirm => 'تأكيد';

  @override
  String get common_back => 'رجوع';

  @override
  String get common_save => 'حفظ';

  @override
  String get common_loading => 'التعبئة...';

  @override
  String get common_error => 'شيء ما حدث خطأ';

  @override
  String get common_retry => 'إعادة المحاولة';

  @override
  String get home_title => 'Ingredient Detective';

  @override
  String get home_scanButton => 'مسح';

  @override
  String get home_inputButton => 'إدخال يدوي';

  @override
  String get profile_language => 'اللغة';

  @override
  String get profile_signOut => 'تسجيل الخروج';

  @override
  String get profile_healthProfile => 'الملف الصحي';

  @override
  String get profile_editProfile => 'تعديل المعلومات الصحية';

  @override
  String get profile_subscription => 'الاشتراك';

  @override
  String get profile_help => 'مساعدة';

  @override
  String get profile_privacyPolicy => 'سياسة الخصوصية';

  @override
  String get profile_deleteAccount => 'حذف الحساب';

  @override
  String get analysis_score => 'درجة الصحة';

  @override
  String get analysis_compliance => 'Label check';

  @override
  String get analysis_complianceNoObviousIssue => 'لا توجد مسائل واضحة';

  @override
  String get analysis_complianceCheckLabel => 'تحقق من العلامة';

  @override
  String get analysis_complianceInsufficient => 'معلومات غير كافية';

  @override
  String get analysis_scoreBasis => 'تفاصيل التقييم';

  @override
  String get analysis_scoreBasisHighRiskAdditive => 'مضافات عالية المخاطر';

  @override
  String get analysis_scoreBasisCautionAdditive => 'مضافات لمشاهدة';

  @override
  String get analysis_scoreBasisAdditiveCount => 'العديد من الإضافات';

  @override
  String get analysis_scoreBasisSugarFirst =>
      'السكر في المكونات الثلاثة الأولى';

  @override
  String get analysis_scoreBasisSaltFirst =>
      'الملح/السوديوم في المكونات الثلاثة الأولى';

  @override
  String get analysis_scoreBasisFatFirst =>
      'النفط/الفراش في المكونات الثلاثة الأولى';

  @override
  String get analysis_scoreBasisUltraProcessed =>
      'يحتوي على منكّهات وملوّنات ومكثّفات معًا';

  @override
  String get analysis_scoreBasisProcessingHigh => 'تجهيزات عالية';

  @override
  String get analysis_basisVerified => 'المرجع';

  @override
  String get analysis_basisUnverified => 'الحكم النموذجي';

  @override
  String get analysis_streamWaitingHeader => 'قراءة قائمة المكونات...';

  @override
  String get analysis_streamGenerating => 'تحليل المكونات واحد تلو الآخر';

  @override
  String analysis_quotaRemaining(Object count) {
    return '$count تحليلات تُركت اليوم';
  }

  @override
  String get analysis_quotaExceeded =>
      'تم الوصول إلى الحد اليومي، حاولي مجدداً غداً';

  @override
  String get analysis_rateLimited => 'الكثير من الطلبات، حاول مرة أخرى قريباً';

  @override
  String get analysis_cachedHint =>
      'تم تحليل قائمة المكونات هذه قبل ذلك؛ وأعيد استخدام النتائج';

  @override
  String get analysis_retry => 'إعادة المحاولة';

  @override
  String get analysis_errorGeneric => 'فشل التحليل، حاول مرة أخرى لاحقاً';

  @override
  String get analysis_errorTimeout => 'التحليل موقوت من فضلك حاول مرة أخرى';

  @override
  String get analysis_errorOutput =>
      'لقد عاد النموذج إلى نتيجة غير متوقعة أرجوك حاول مرة أخرى';

  @override
  String get analysis_errorNoIngredients =>
      'لم يتم الكشف عن أي مكونات، استلم الصورة أو أدخلها يدوياً.';

  @override
  String get analysis_errorImageTooLarge =>
      'الصورة كبيرة جداً أو غير مدعومة من فضلك اضغطها و أعيديها';

  @override
  String get analysis_warnings => 'التحذيرات';

  @override
  String get analysis_overallAssessment => 'التقييم الإجمالي';

  @override
  String get analysis_personalizedAdvice => 'نصيحة لك';

  @override
  String get analysis_streamAdvice => 'إعداد نصائح غذائية';

  @override
  String get analysis_recommendations => 'التوصيات';

  @override
  String get analysis_ingredients => 'المكونات';

  @override
  String get analysis_processing => 'مستوى التجهيز';

  @override
  String get error_sessionExpired => 'إنتهت الجلسة، يرجى التوقيع مرة أخرى.';

  @override
  String get error_ocrFailed => 'فشل اعتراف مكتب مراجعة الحسابات والتحقيقات';

  @override
  String get error_analysisFailed => 'باء - التحليل الفاشل';

  @override
  String get error_networkError => 'خطأ الشبكة من فضلك تحقق من اتصالك';

  @override
  String get error_unknown => 'وقع خطأ غير معروف';

  @override
  String get error_unauthorized => 'ليس لديك إذن لهذا العمل';

  @override
  String get error_fetchHistoryFailed => 'فشل في تحميل التاريخ';

  @override
  String get error_deleteFailed => 'تُحذف عبارة \" فشلت \"';

  @override
  String get error_accountDeleteFailed => 'فشل حذف الحساب';

  @override
  String get error_subscriptionFailed => 'فشل في الحصول على مركز الاشتراك';

  @override
  String get error_syncSubscriptionFailed => 'عدم التزامن في حالة الاشتراك';

  @override
  String get error_notConfigured => 'Poundend API لم يتم تشكيلها';

  @override
  String get error_analysisResultFailed => 'فشل في الحصول على نتائج التحليل';

  @override
  String get home_startAnalysis => 'بدء التحليل';

  @override
  String get home_history => 'السجل';

  @override
  String get home_profile => 'حسابي';

  @override
  String get home_tagline => 'المكونات الكشافية، الحصول على الرؤى الصحية';

  @override
  String get home_permissionTest => 'اختبار الإذن';

  @override
  String get home_analysisTab => 'مسح';

  @override
  String get home_historyTab => 'السجل';

  @override
  String get guest_trial =>
      'جرّب تحليلاً مجانيًا واحدًا كضيف. لن تُحفظ النتيجة.';

  @override
  String get guest_mealUpload =>
      'بعد التأكيد، ستُرسل صورة الوجبة إلى Qwen. تجنّب الصور التي تحتوي على معلومات شخصية.';

  @override
  String get camera_loginPrompt =>
      'استخدمت التجربة المجانية. سجّل الدخول للمتابعة.';

  @override
  String get camera_loginRegister => 'تسجيل الدخول / إنشاء حساب';

  @override
  String get camera_proExclusive => 'استثناءات';

  @override
  String get camera_proDescription =>
      'تحليل المكوّنات هو سمة برو، بما في ذلك فحص الصور، وحمولة الألبوم، والمدخلات اليدوية، ما زال بإمكانك استخدام التاريخ والصورة وغيرها من السمات.';

  @override
  String get camera_later => 'لاحقاً';

  @override
  String get camera_upgradePro => 'الترقية إلى Pro';

  @override
  String get camera_cropTitle => 'منطقة المكوّنات المختارة';

  @override
  String get camera_confirm => 'تأكيد';

  @override
  String get camera_ocrFailedMessage =>
      'لا يمكن استخلاص نص مكوّن من هذه الصورة جرب صورة أوضح لقائمة المكونات أو إدخال المكونات يدوياً';

  @override
  String get camera_ocrError => 'فشل اعتراف مكتب مراجعة الحسابات والتحقيقات';

  @override
  String get camera_manualInputError => 'يرجى الدخول على الأقل إلى عنصر واحد';

  @override
  String get camera_manualInputTitle => 'المكوّن الدليلي';

  @override
  String get camera_imagePrefix => 'الصورة:';

  @override
  String get camera_productName => 'اسم المنتج (اختياري)';

  @override
  String get camera_ingredientsLabel => 'مكونات';

  @override
  String get camera_ingredientsHint => 'مثال: دقيق، سكر، زيت نباتي، ملح، نكهات';

  @override
  String get camera_continueAnalysis => 'مواصلة التحليل';

  @override
  String get camera_error => 'الرعب';

  @override
  String get camera_preparing => 'تحليل الإعداد';

  @override
  String get camera_whatYouGet => 'ما تحصل عليه';

  @override
  String get camera_healthScoreTitle => 'تقييم الطبقة الصحية';

  @override
  String get camera_healthScoreDesc =>
      'لنرى إن كان هذا الطعام يستحق اهتمامك قبل أن تقرر شراءه';

  @override
  String get camera_ingredientAnalysisTitle => 'تحليل المكونات';

  @override
  String get camera_ingredientAnalysisDesc =>
      'ليس فقط تحديد الأسماء، ولكن شرح دور كل عنصر حقيقي.';

  @override
  String get camera_healthReminderTitle => 'التحذيرات المدمجة للصحة';

  @override
  String get camera_healthReminderDesc =>
      'تقديم معلومات أكثر استهدافاً للمستعملين الذين يديرون السكر أو الوزن أو الظروف المزمنة.';

  @override
  String get camera_proActive => '(برو) نشط، تم فتح تحليل الصور والنص';

  @override
  String get camera_proLocked => 'مواصفات التحليل مغلقة';

  @override
  String get camera_upgrade => 'أعلى';

  @override
  String get camera_takePhotoDesc =>
      'فتح الكاميرا التمهيدية لالتقاط قائمة المكونات مباشرة.';

  @override
  String get camera_recommended => 'تصوير قائمة المكونات';

  @override
  String get camera_fromGallery => 'المعرض';

  @override
  String get camera_galleryDesc => 'رفع الصور الموجودة للتعرف عليها وتحليلها.';

  @override
  String get camera_manualInputDesc =>
      'إدخال اسم المنتج والنص المكون يدويا عندما لا تكون هناك صورة واضحة.';

  @override
  String get camera_manualInputButton => 'إدخال يدوي';

  @override
  String get camera_photoTipsTitle => 'كيف تحصل على صورة أوضح';

  @override
  String get camera_mealTips =>
      'املأ اللوحة بأكملها في الإطار يمكنك تصوير عدة أطباق معاً وتعديل كل جزء بعد ذلك';

  @override
  String get camera_mealNote =>
      'النفط والمكونات الخفية من الصعب رؤيتها مدى السعرات الحرارية هو تقدير';

  @override
  String get camera_packageTips =>
      'أشعل الحزمة وواجه الكاميرا مباشرة عند العلامة';

  @override
  String get camera_packageNote =>
      'تحقق من المكونات وتحريرها قبل استعراض التجهيز، ومذكرات الوسم والمشورة الغذائية.';

  @override
  String get login_subtitleSignUp => 'إنشاء حساب للبدء';

  @override
  String get login_subtitleSignIn => 'سجّل الدخول لحفظ تحليلاتك ومراجعتها.';

  @override
  String get login_emailLogin => 'وقع مع البريد الإلكتروني';

  @override
  String get login_emailLabel => 'البريد الإلكتروني';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired => 'رجاءً إدخلْ بريدك الإلكتروني';

  @override
  String get login_emailInvalid => 'يرجى الدخول إلى البريد الإلكتروني الصحيح';

  @override
  String get login_passwordLabel => 'كلمة المرور';

  @override
  String get login_passwordHint => 'على الأقل 6 شخصيات';

  @override
  String get login_passwordRequired => 'من فضلك أدخل كلمة المرور';

  @override
  String get login_passwordMinLength =>
      'كلمة السر يجب أن تكون على الأقل 6 شخصيات';

  @override
  String get login_confirmPasswordLabel => 'كلمة السر';

  @override
  String get login_confirmPasswordHint => 'ارجع كلمة المرور الخاصة بك';

  @override
  String get login_confirmPasswordRequired => 'من فضلك تأكد من كلمة المرور';

  @override
  String get login_passwordsNotMatch => 'كلمات السر لا تتطابق';

  @override
  String get login_forgotPassword => 'نسيت كلمة السر؟';

  @override
  String get login_forgotPasswordTitle => 'إعادة تعيين كلمة المرور';

  @override
  String get login_forgotPasswordLabel => 'البريد الإلكتروني';

  @override
  String get login_forgotPasswordHint => 'أدخل بريدك الإلكتروني المسجل';

  @override
  String get login_forgotPasswordSend => 'إرسال البريد الإلكتروني Reset';

  @override
  String get login_forgotPasswordInvalidEmail =>
      'يرجى الدخول إلى عنوان بريد إلكتروني صحيح';

  @override
  String get login_signUpButton => 'إنشاء حساب';

  @override
  String get login_signInButton => 'تسجيل الدخول';

  @override
  String get login_toggleSignUp => 'أليس لديك حساب؟';

  @override
  String get login_toggleSignIn => 'هل لديك حساب بالفعل؟';

  @override
  String get login_agreementSignUp => 'بالتوقيع، أنت توافق على توقيعنا';

  @override
  String get login_agreementSignIn => 'بالإستمرار، أنت توافقنا على';

  @override
  String get login_termsOfService => 'شروط الاستخدام';

  @override
  String get login_privacyPolicy => 'سياسة الخصوصية';

  @override
  String get login_and => 'و';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed => 'إشارة غوغل في فشل، من فضلك حاول مرة أخرى';

  @override
  String get login_appleFailed => 'علامة التفاح في فشل، يرجى محاولة مرة أخرى';

  @override
  String get analysis_scoreExcellent => 'ممتاز';

  @override
  String get analysis_scoreGood => 'جيد';

  @override
  String get analysis_scoreFair => 'متوسط';

  @override
  String get analysis_scorePoor => 'يستدعي الانتباه';

  @override
  String get analysis_processingLight => 'تصنيع خفيف';

  @override
  String get analysis_processingMedium => 'تصنيع متوسط';

  @override
  String get analysis_processingHigh => 'تصنيع مكثّف';

  @override
  String get analysis_processingUnknown => 'غير معروف';

  @override
  String get analysis_ingredientHigh => 'خطر مرتفع';

  @override
  String get analysis_ingredientSafe => 'آمن';

  @override
  String get analysis_ingredientCaution => 'تنبيه';

  @override
  String get analysis_ingredientAdditive => 'مادة مضافة';

  @override
  String get analysis_ingredientNormal => 'عادي';

  @override
  String get analysis_unknownFood => 'غذاء غير معروف';

  @override
  String get analysis_pendingModel => 'الرد النموذجي ريثما يتم';

  @override
  String get analysis_processingLabel => 'المعالجة';

  @override
  String get analysis_resultTitle => 'نتيجة التحليل';

  @override
  String get analysis_ingredientSection => 'تحليل المكونات';

  @override
  String get analysis_fieldFunction => 'الوظيفة';

  @override
  String get analysis_fieldNutrition => 'التغذية';

  @override
  String get analysis_fieldComplianceProcessing => 'الامتثال/العمليات';

  @override
  String get analysis_fieldRisk => 'المخاطر';

  @override
  String get analysis_fieldAdvice => 'نصيحة';

  @override
  String get analysis_expandAll => 'إظهار جميع المكونات';

  @override
  String get analysis_collapseAll => 'عناصر الانهيار';

  @override
  String analysis_itemsRemaining(Object count) {
    return '$count مكوناً آخر مخبأ';
  }

  @override
  String get analysis_generatingDetails =>
      'ويجري حالياً إعداد تحليل مفصل للمكونات، يرجى الانتظار.';

  @override
  String get analysis_noDetails =>
      'لا توجد معلومات مفصلة عن المكونات حتى الآن.';

  @override
  String get analysis_detailFailed => 'فشل التحليل التفصيلي';

  @override
  String get analysis_detailGenerating => 'استكمال التحليل التفصيلي';

  @override
  String get analysis_detailError => 'النتيجة التفصيلية خطأ جديد';

  @override
  String get analysis_detailFailedMessage =>
      'ولم يعيد النموذج النتائج المنظمة القابلة للاستعمال، ويُرجى إعادة بدء التحليل.';

  @override
  String get analysis_detailGeneratingMessage =>
      'النتائج الأولية متاحة، ويجري استكمال التحليل التفصيلي، ويمكنكم الانتظار أو التجديد يدويا.';

  @override
  String get analysis_detailErrorMessage =>
      'آخر نهضة لم تكن ناجحة لكن النتائج المظهرة غير متأثرة حاول مرة أخرى';

  @override
  String get analysis_generating => 'التوليد';

  @override
  String get analysis_refetch => 'إعادة ضبط النتائج';

  @override
  String get analysis_refreshDetails => 'تفاصيل التجديد';

  @override
  String get analysis_extraInfo => 'معلومات تكميلية';

  @override
  String get analysis_extraDesc =>
      'ويرد في هذا التقرير تحليل إضافي للمطالبات وحالة جديدة.';

  @override
  String get analysis_disclaimer => 'إخلاء المسؤولية';

  @override
  String get analysis_disclaimerContent =>
      'ينشئ الذكاء الاصطناعي هذا التحليل من قائمة المكونات والمصادر العامة. وهو للمعلومات فقط ولا يُعدّ نصيحة طبية أو قانونية.\nتستند معلومات المضافات الغذائية إلى معيار GB 2760-2024 ومصادر عامة.\nيُحدَّد الامتثال وفق الجهات التنظيمية وما يرد على ملصق المنتج.\nاستشر طبيبًا أو اختصاصي تغذية بشأن حالتك الصحية.';

  @override
  String get analysis_reportClaimTitle => 'تحليل المطالبات';

  @override
  String get analysis_reportPollTitle => 'وضع السياسات';

  @override
  String get analysis_reportPollError => 'آخر خطأ جديد';

  @override
  String get analysis_reportDetailTitle => 'التحليل التفصيلي';

  @override
  String get analysis_reportDetailError => 'فشل تحليل مفصل للمكونات';

  @override
  String get analysis_labelCompliance => 'الامتثال';

  @override
  String get analysis_labelProcessing => 'المعالجة';

  @override
  String get history_sourceImage => 'مسح الصور';

  @override
  String get history_sourceManual => 'إدخال يدوي';

  @override
  String get history_sourceDefault => 'تحليل المكونات';

  @override
  String get history_all => 'كل شيء';

  @override
  String get history_meals => 'السعرات';

  @override
  String get history_adjusted => 'تم تعديل الحصة';

  @override
  String get history_title => 'تحليل التاريخ';

  @override
  String get history_description =>
      'تابوت للتفاصيل، سحب لتنعش أو سحق اليسار لحذف.';

  @override
  String history_metricTotal(Object count) {
    return 'المجموع $count';
  }

  @override
  String history_metricHealthy(Object count) {
    return 'الصحة $count';
  }

  @override
  String history_metricAttention(Object count) {
    return 'إنتباه $count';
  }

  @override
  String get history_emptyTitle => 'لا تاريخ للتحليل';

  @override
  String get history_emptyDesc =>
      'خذ وجبة أو صورة مكوّنة لإنقاذ النتيجة الأولى';

  @override
  String get history_deleteTitle => 'الحاشية تحذف';

  @override
  String get history_deleteContent =>
      'هل أنت متأكد أنك تريد حذف سجل التحليل هذا؟';

  @override
  String get history_delete => 'حذف';

  @override
  String get history_deleteSuccess => 'حُذفت بنجاح';

  @override
  String get history_unnamedProduct => 'المنتجات غير المسماة';

  @override
  String history_ingredientCount(Object count) {
    return '$count مكونا';
  }

  @override
  String get duel_loginPrompt => 'سجّل الدخول للمشاركة في المبارزات';

  @override
  String get duel_loginDesc =>
      'اجمع البطاقات وتحدَّ المحققين الآخرين وراجع نتائج المبارزات.';

  @override
  String get camera_ocrUnavailable =>
      'الاعتراف بالنص غير متاح، حاول مرة أخرى لاحقاً أو تدخل المكونات يدوياً.';

  @override
  String get history_loginPrompt => 'الإشارة إلى التاريخ التحليلي';

  @override
  String get history_loginDesc =>
      'التوقيع على استعراض السعرات الحرارية وتعديل الأجزاء وإعادة النظر في تحليل المكونات.';

  @override
  String get history_loginButton => 'تسجيل الدخول / إنشاء حساب';

  @override
  String get history_syncing => 'تاريخ الغناء...';

  @override
  String history_previewIngredients(Object count) {
    return 'تم اكتشاف $count مكوناً من المكوّنات، قفزة لرؤية تحليل مفصل.';
  }

  @override
  String get history_previewDefault =>
      'مشاهدة تحليل المكونات الكاملة والبقشيش الشخصي.';

  @override
  String get subscription_purchaseCancelled => 'تم إلغاء الشراء';

  @override
  String get subscription_purchaseFailed =>
      'لقد فشلت عملية الشراء من فضلك حاول لاحقاً';

  @override
  String get subscription_purchaseError => 'فشل الشراء';

  @override
  String get subscription_restoreSuccess => 'تمت إعادة شراء';

  @override
  String get subscription_restoreNotFound =>
      'لم يتم العثور على أي مشتريات لاستعادة';

  @override
  String get subscription_restoreFailed =>
      'ريستري) فشل) أرجوك حاول مجدداً لاحقاً';

  @override
  String get subscription_restoreError => 'تعذّرت الاستعادة';

  @override
  String get subscription_planAnnual => 'السنوية';

  @override
  String get subscription_planAnnualDesc =>
      'تحليل غير محدود للصور، وتحميل الألبوم، ومدخلات يدوية لمدة سنة كاملة، مع تقديم معلومات شخصية عن الصحة';

  @override
  String get subscription_planQuarterly => 'فصلي';

  @override
  String get subscription_planQuarterlyDesc =>
      'تحليل غير محدود للصور، حمولة الألبوم، ومدخل يدوي لمدة ثلاثة أشهر';

  @override
  String get subscription_planMonthly => 'الشهر';

  @override
  String get subscription_planMonthlyDesc =>
      'تحليل صور غير محدود، حمولة الألبوم، ومدخلات يدوية';

  @override
  String get subscription_planDurationYear => 'سنة واحدة';

  @override
  String get subscription_planDurationQuarter => '3 أشهر';

  @override
  String get subscription_planDurationMonth => 'شهر واحد';

  @override
  String get subscription_bestValue => 'أفضل قيمة';

  @override
  String get subscription_unitDay => 'اليوم';

  @override
  String get subscription_unitWeek => 'الأسبوع';

  @override
  String get subscription_unitMonth => 'الشهر';

  @override
  String get subscription_unitYear => 'السنة';

  @override
  String get subscription_trialPrefix => 'المحاكمة الحرة';

  @override
  String get subscription_title => 'الترقية إلى Pro';

  @override
  String get subscription_loadError =>
      'لا يمكن أن تكون خيارات الاشتراك في الحمل';

  @override
  String get subscription_retryHint => 'حاول مرة أخرى';

  @override
  String get subscription_infoTitle => 'معلومات الاشتراكات';

  @override
  String get subscription_infoContent =>
      'يتيح الاشتراك تحليل الصور الملتقطة أو المختارة من المكتبة وإدخال المكونات يدويًا.\nتُخصم الرسوم من حساب iTunes، ويتجدد الاشتراك تلقائيًا خلال الساعات الـ 24 السابقة لنهاية الفترة الحالية. يمكنك إدارة التجديد التلقائي أو إلغاؤه من إعدادات حساب iTunes.';

  @override
  String get subscription_termsOfService => 'شروط الاستخدام';

  @override
  String get subscription_privacyPolicy => 'سياسة الخصوصية';

  @override
  String get subscription_restorePurchases => 'استعادة المشتريات';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo، ثم تجدد في $price إلغاء أي وقت.';
  }

  @override
  String get subscription_subscribeNow => 'Subscribe now';

  @override
  String get profile_defaultUserName => 'مستعمل';

  @override
  String get profile_loggedInUser => 'تم التوقيع';

  @override
  String get profile_emailBound => 'مصدق عليه';

  @override
  String get profile_supabaseAccount => 'حساب Supabase';

  @override
  String get profile_healthProfileEnabled =>
      'التحليل سيتضمن معلومات شخصية مستندة إلى بياناتك الصحية';

  @override
  String get profile_healthProfileDisabled =>
      'أكمل ملفك الصحي من أجل تقييم أدق للسكر والملح والمضافات لاحتياجاتك';

  @override
  String get profile_editHealthInfo => 'تعديل المعلومات الصحية';

  @override
  String get profile_addHealthInfo => 'معلومات صحية';

  @override
  String get profile_healthInfoTitle => 'المعلومات الصحية';

  @override
  String get profile_healthInfoSubtitle =>
      'وتؤثر هذه البيانات تأثيرا مباشرا على الإنذارات الغذائية وتحذيرات المخاطر من النموذج.';

  @override
  String get profile_statsTitle => 'نظام Usage';

  @override
  String get profile_statsSubtitle =>
      'استناداً إلى سجلات التحليل المتزامنة مع هذا الحساب';

  @override
  String get profile_analysisCount => 'التحليلات';

  @override
  String get profile_healthyFood => 'الصحة';

  @override
  String get profile_attentionFood => 'شاهد';

  @override
  String get profile_accountSection => 'حساب الخدمات';

  @override
  String get profile_accountSectionDesc =>
      'إدارة حسابك، مرشدين للمنظر وفهم استخدام البيانات.';

  @override
  String get profile_helpDesc => 'دليل التحميل والاعتراف والتحليل والتاريخ';

  @override
  String get profile_privacyPolicyDesc =>
      'كيفية التعامل مع البيانات الصحية والصور ونتائج التحليل';

  @override
  String get profile_icpRecord => 'تسجيل ICP';

  @override
  String get profile_deleteAccountDesc => 'حساب الحذف الدائم وكل تاريخ التحليل';

  @override
  String get profile_signOutDesc => 'تسجيل الخروج والمتابعة كضيف';

  @override
  String get profile_pro => 'Ingredient Detective Pro';

  @override
  String get profile_upgradePro => 'الترقية إلى Pro';

  @override
  String get profile_proActive => 'النشاط';

  @override
  String get profile_proInactive => 'الخاملة';

  @override
  String get profile_proEnabledDesc => 'تحميل الصور وتحليل النصوص';

  @override
  String get profile_proDisabledDesc =>
      'غير نشط - الاشتراك في تحرير الكاميرا والمعرض وتحليل المدخلات اليدوية';

  @override
  String get profile_checkingStatus => 'التحقق من حالة الاشتراك...';

  @override
  String get profile_signOutTitle => 'تسجيل الخروج';

  @override
  String get profile_signOutContent =>
      'ستحتاج إلى تسجيل الدخول مجددًا لعرض السجل. هل تريد تسجيل الخروج؟';

  @override
  String get profile_cancel => 'إلغاء';

  @override
  String get profile_signOutConfirm => 'تسجيل الخروج';

  @override
  String get profile_deleteAccountTitle => 'حذف الحساب';

  @override
  String get profile_deleteAccountContent =>
      'حسابك، كل تاريخ التحليل والمعلومات الصحية سيتم حذفها بشكل دائم ولا يمكن استردادها';

  @override
  String get profile_deleteAccountConfirm => 'حذف الحساب';

  @override
  String get profile_finalConfirmTitle => 'التأكيد النهائي';

  @override
  String get profile_finalConfirmContent =>
      'هذا الإجراء لا رجعة فيه، التأكيد سيحذف حسابك فوراً وجميع البيانات.';

  @override
  String get profile_thinkAgain => 'فكر مرة أخرى';

  @override
  String get profile_accountDeleted => 'الحساب المحذوف';

  @override
  String get profile_deleteFailed => 'تُحذف الفاشلة:';

  @override
  String get profile_healthDialogTitle => 'معلومات شخصية عن الصحة';

  @override
  String get profile_nickname => 'الاسم:';

  @override
  String get profile_gender => 'الجنس';

  @override
  String get profile_height => 'مرتفع (كم)';

  @override
  String get profile_weight => 'الوزن (كغ)';

  @override
  String get profile_healthHistory => 'التاريخ الصحي';

  @override
  String get profile_healthHistoryHint =>
      'مثل ارتفاع ضغط الدم أو عدم تحمّل الغلوكوز أو أمراض الكلى (اختياري)';

  @override
  String get profile_healthNote =>
      'ويستخدم التحليل هذه البيانات للحصول على معلومات شخصية، مثل الإنذارات ذات المكونات العالية أو عالية الجودة.';

  @override
  String get profile_healthConsent =>
      'أوافق على إرسال البيانات الصحية أعلاه إلى خدمة ذكاء اصطناعي تابعة لجهة خارجية لإجراء هذا التحليل فقط.';

  @override
  String get profile_healthConsentRequired =>
      'يرجى قراءة الإشعار بالبيانات الصحية والموافقة عليه أولا.';

  @override
  String get profile_save => 'حفظ';

  @override
  String get profile_ok => 'حسنًا';

  @override
  String get profile_male => 'ذكر';

  @override
  String get profile_female => 'أنثى';

  @override
  String get profile_otherGender => 'آخر';

  @override
  String get profile_noDisclose => 'أفضل عدم الإفصاح';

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
    return 'التاريخ: $v';
  }

  @override
  String get profile_noHealthData =>
      'أضف معلومات صحية للتنبيهات الغذائية الشخصية في نتائج تحليلك';

  @override
  String get profile_helpTitle => 'النجدة';

  @override
  String get profile_helpStep1 =>
      '1 - تحميل صورة حزمة غذائية أو إدخال عناصر يدوية على صفحة التحليل.';

  @override
  String get profile_helpStep2 =>
      '2 - ويستخلص النظام النص المكون، ثم يقوم النموذج بتحليل كل بند على حدة.';

  @override
  String get profile_helpStep3 =>
      '٣. عند إضافة معلومات صحية، ستتضمن النتائج تنبيهات غذائية مخصصة.';

  @override
  String get profile_helpStep4 => '4 - كل تحليل يتمحور تلقائياً مع تاريخ حسابك';

  @override
  String get profile_loginPromptTitle => 'التوقيع على الترشيحات الكاملة';

  @override
  String get profile_loginPromptDesc =>
      'وقع في رؤية التاريخ التحليلي، وإدارة ملفك الصحي، والحصول على إنذارات حمية شخصية.';

  @override
  String get profile_loginButton => 'تسجيل الدخول / إنشاء حساب';

  @override
  String get ocr_review_title => 'عناصر الاستعراض';

  @override
  String ocr_review_description(Object count) {
    return 'أسفله هو نتيجة برمجيات السيارات يمكنك تحرير أو إضافة المحتوى قبل بدء التحليل\nوحدد مكتب الممثل الخاص للأمين العام $count مكوناً.';
  }

  @override
  String get ocr_review_enterContent => 'يرجى إدخال المحتوى المكوني';

  @override
  String get ocr_review_productName => 'اسم المنتج (اختياري)';

  @override
  String get ocr_review_productNameHint => 'مثل الزبادي المنكّه';

  @override
  String get ocr_review_ingredients => 'مكونات';

  @override
  String get ocr_review_ingredientsHint =>
      'طحين القمح، السكر، الزيت النباتي، الملح، النكهة';

  @override
  String get ocr_review_delimiterHint =>
      'افصل بين المكونات بفواصل أو فواصل منقوطة أو أسطر جديدة. يمكنك إبقاء المعلومات الغذائية مثل البروتين والدهون لتحليل أشمل.';

  @override
  String get ocr_review_proOnly => 'الأعضاء المحترفون فقط';

  @override
  String get ocr_review_later => 'لاحقاً';

  @override
  String get ocr_review_upgradePro => 'الترقية إلى Pro';

  @override
  String get ocr_review_back => 'رجوع';

  @override
  String get ocr_review_analyzing => 'تحليل...';

  @override
  String get ocr_review_startAnalysis => 'بدء التحليل';

  @override
  String get ocr_review_analysisFailed => 'فشل التحليل:';

  @override
  String get login_forgotPasswordUnavailable =>
      'نسيت كلمة السر؟ · support@ingredient-detective.com';

  @override
  String get common_ok => 'حسنًا';

  @override
  String get common_close => 'إغلاق';

  @override
  String get common_view => 'عرض';

  @override
  String get common_remove => 'إزالة';

  @override
  String get common_undo => 'تراجع';

  @override
  String get common_failed => 'حاولي مرة أخرى لاحقاً';

  @override
  String get common_loadFailed => 'لا يمكن تحميل، أرجوك حاول مرة أخرى';

  @override
  String get home_feedback => 'ملاحظات';

  @override
  String get home_duels => 'مبارزات';

  @override
  String get home_duelTitle => 'مبارزات المحققين';

  @override
  String get camera_unavailable => 'لا توجد كاميرا متاحة';

  @override
  String get camera_initFailure => 'لا يمكن أن تبدأ الكاميرا.';

  @override
  String get camera_takeFailure => 'لا يمكن أن تأخذ صورة.';

  @override
  String get camera_pickFailure => 'لا يمكن اختيار الصورة.';

  @override
  String get camera_frameMeal => 'املأ الوجبة بأكملها في الإطار';

  @override
  String get camera_frameLabel => 'ضع قائمة المكونات كاملة في الإطار';

  @override
  String get camera_capture => 'التقط صورة';

  @override
  String get camera_angle => 'صور اللوحة كلها من الأعلى في زاوية في ضوء جيد';

  @override
  String get camera_center =>
      'وضع قائمة المكونات وإبقاء كل النص في موضع التركيز.';

  @override
  String get camera_switch => 'تبديل الكاميرا';

  @override
  String get camera_quotaLoading => 'التحقق من الحد اليومي...';

  @override
  String get camera_quick => 'تحليل سريع';

  @override
  String get camera_meal => 'السعرات';

  @override
  String get camera_label => 'المكونات';

  @override
  String get camera_question => 'كم سعرة في هذه الوجبة؟';

  @override
  String get camera_selectLabel => 'اختر صورة قائمة المكونات';

  @override
  String get camera_nutrients =>
      'صوّر الطبق بالكامل لتقدير السعرات والبروتين والدهون والكربوهيدرات.';

  @override
  String get camera_clearLabel => 'اختر صورة واضحة لقائمة المكونات بأكملها';

  @override
  String get camera_selectPhoto => 'اختيار صورة';

  @override
  String get camera_takeMeal => 'تصوير الوجبة';

  @override
  String get camera_mealCost =>
      'يُخصم تحليل واحد عند التعرّف على الوجبة بنجاح.';

  @override
  String get camera_cardRule =>
      'يمكن إنشاء بطاقات المبارزة من تحليل الصور فقط.';

  @override
  String get meal_breakfast => 'الفطور';

  @override
  String get meal_lunch => 'الغداء';

  @override
  String get meal_dinner => 'العشاء';

  @override
  String get meal_snack => 'وجبة خفيفة';

  @override
  String get meal_energy => 'السعرات';

  @override
  String get meal_carbs => 'الكربوهيدرات';

  @override
  String get meal_fat => 'الدهون';

  @override
  String get meal_protein => 'البروتين';

  @override
  String get meal_grams => 'g';

  @override
  String get meal_kcal => 'kcal';

  @override
  String get meal_unchanged => 'مماثل تقريبًا للوجبة الأصلية';

  @override
  String meal_more(Object amount) {
    return 'أكثر من الوجبة الأصلية بمقدار $amount';
  }

  @override
  String meal_less(Object amount) {
    return 'أقل من الوجبة الأصلية بمقدار $amount';
  }

  @override
  String get meal_recheck => 'راجع أصناف الطعام وأحجام الحصص.';

  @override
  String meal_tip(Object food, Object nutrient) {
    return 'لتعديل $nutrient، ابدأ بالمصدر الرئيسي وهو $food.';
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
  String get meal_editTime => 'تعديل وقت الوجبة';

  @override
  String get meal_future => 'لا يمكن اختيار وقت في المستقبل.';

  @override
  String get meal_timeAuto =>
      'يتغير نوع الوجبة تلقائيًا عند تغيير الوقت. ويمكنك اختياره يدويًا.';

  @override
  String get meal_time => 'وقت الوجبة';

  @override
  String get meal_prev => 'اليوم السابق';

  @override
  String get meal_next => 'اليوم التالي';

  @override
  String meal_today(Object count) {
    return 'اليوم · عدد الوجبات المحتسبة: $count';
  }

  @override
  String meal_day(Object count) {
    return 'الإجمالي اليومي · الوجبات: $count';
  }

  @override
  String meal_estimate(Object value) {
    return '≈ $value kcal';
  }

  @override
  String meal_range(Object range) {
    return 'النطاق التقديري: $range kcal';
  }

  @override
  String get meal_selectionTime =>
      'وقت التصوير غير متاح. استُخدم وقت اختيار الصورة.';

  @override
  String get meal_photoTime => 'استُخدم وقت التقاط الصورة.';

  @override
  String get meal_badPhoto =>
      'تعذّرت قراءة الصورة. اختر صورة بصيغة JPEG أو PNG.';

  @override
  String get meal_noFood => 'لم يتم التعرّف على طعام. جرّب صورة أوضح للوجبة.';

  @override
  String get meal_quota =>
      'بلغت الحد اليومي. حاول غدًا أو استبدل نقاطك بتحليلات إضافية.';

  @override
  String get meal_invalid =>
      'تعذّر الحصول على تقدير موثوق. جرّب التصوير من زاوية أخرى.';

  @override
  String get meal_failed =>
      'تعذّر تقدير السعرات. تحقّق من الاتصال وحاول مجددًا.';

  @override
  String get meal_confirm => 'تأكيد صورة الوجبة';

  @override
  String get meal_title => 'تقدير السعرات';

  @override
  String get meal_review => 'تقدير سعرات الوجبة';

  @override
  String get meal_uploadNotice =>
      'بعد التأكيد، ستُرسل صورة الوجبة والبيانات الصحية التي وافقت على مشاركتها إلى Qwen. يحفظ خادمنا التقدير دون الصورة. تجنّب الصور التي تحتوي على معلومات شخصية.';

  @override
  String get meal_cost => 'يُخصم تحليل واحد عند التعرّف على الوجبة بنجاح.';

  @override
  String get meal_busy => 'جارٍ التعرّف على الطعام…';

  @override
  String get meal_send => 'رفع وتقدير';

  @override
  String get meal_again => 'إعادة التقدير';

  @override
  String get meal_reselect => 'اختيار صورة أخرى';

  @override
  String get meal_weight => 'الكمية المتناولة';

  @override
  String get meal_weightHint => '0.1–10000 g';

  @override
  String get meal_unsaved => 'تغييرات غير محفوظة';

  @override
  String get meal_discard => 'تجاهل التغييرات';

  @override
  String meal_saved(Object date, Object type) {
    return '✓ $date · $type';
  }

  @override
  String get meal_advice => 'نصائح غذائية';

  @override
  String get meal_include => 'إضافة إلى مجموع اليوم';

  @override
  String get meal_includeHint =>
      'حساب السعرات والعناصر الغذائية وفق الحصص الحالية.';

  @override
  String get meal_excludeHint => 'حفظ التقدير دون إضافته إلى الإجمالي.';

  @override
  String get meal_scale =>
      'تعديل كميات الأصناف المتبقية نسبةً إلى حصصها الأصلية';

  @override
  String get meal_half => 'نصف حصة';

  @override
  String get meal_one => 'حصة واحدة';

  @override
  String get meal_two => 'حصتان';

  @override
  String get meal_items => 'تفاصيل الطعام';

  @override
  String get meal_edit => 'اضغط على صنف لتعديل وزنه.';

  @override
  String get meal_autoSave =>
      'اضغط على صنف لتعديل وزنه. تُحفظ التغييرات تلقائيًا دون خصم تحليل إضافي.';

  @override
  String get meal_saveFailed => 'تعذّر الحفظ. اضغط للمحاولة مجددًا.';

  @override
  String get meal_restore => 'استعادة الوجبة الأصلية';

  @override
  String get meal_editWeight => 'تعديل الوزن';

  @override
  String meal_removed(Object food) {
    return 'تمت إزالة $food';
  }

  @override
  String get meal_disclaimer =>
      'يصعب تحديد حجم الحصص وكمية الزيت والصلصات بدقة من الصور. قيم السعرات والعناصر الغذائية تقديرية وليست نصيحة طبية.';

  @override
  String get meal_back => 'العودة إلى السجل';

  @override
  String get meal_new => 'وجبة أخرى';

  @override
  String get history_today => 'اليوم';

  @override
  String get history_daily => 'حسب اليوم';

  @override
  String get history_recent => 'الأحدث';

  @override
  String get history_excluded => 'مستبعدة من المتحصل';

  @override
  String history_counted(Object value) {
    return '✓ ≈ $value kcal';
  }

  @override
  String history_moved(Object date) {
    return 'انتقلت إلى $date';
  }

  @override
  String get history_emptyDay => 'لا توجد سجلات مطابقة لهذا اليوم';

  @override
  String get duel_alreadyMinted => 'هذا التحليل لديه بطاقة بالفعل';

  @override
  String get duel_unverifiedError =>
      'ولا يمكن إدراج البطاقات من القيود اليدوية.';

  @override
  String get duel_full =>
      'لا توجد أماكن شاغرة. اسحب بطاقة أو استبدل نقاطك بمكان إضافي.';

  @override
  String get duel_alreadyListed => 'هذه البطاقة بالفعل في السوق';

  @override
  String get duel_usedError => 'هذه البطاقة قاتلت بالفعل';

  @override
  String get duel_defendedError =>
      'وقد تم بالفعل الطعن في هذه البطاقة ولا يمكن إدراجها مرة أخرى.';

  @override
  String get duel_limit =>
      'استخدمت كل مبارزات اليوم. حاول غدًا أو استبدل نقاطك بمبارزات إضافية.';

  @override
  String get duel_own => 'لا يمكنك تحدي بطاقتك الخاصة';

  @override
  String get duel_insufficient => 'نقاط غير كافية';

  @override
  String get duel_maxError => 'أقصى مستوى وصل.';

  @override
  String get duel_closed => 'تم إغلاق القائمة، جرب بطاقة أخرى';

  @override
  String get duel_missing => 'لا توجد مكونات متاحة لهذه البطاقة';

  @override
  String get duel_points => 'نقاط المحقق';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return 'فوز $wins · خسارة $losses · تعادل $draws';
  }

  @override
  String get duel_redeem => 'استبدال';

  @override
  String get duel_analyses => 'تحليلات اليوم';

  @override
  String get duel_today => 'مبارزات اليوم';

  @override
  String get duel_slots => 'أماكن العرض';

  @override
  String get duel_cards => 'بطاقاتي';

  @override
  String get duel_market => 'السوق';

  @override
  String get duel_reports => 'النتائج';

  @override
  String get duel_empty => 'لا توجد بطاقات بعد';

  @override
  String get duel_emptyHint =>
      'اختر صورة قائمة المكونات › بدء التحليل › إنشاء بطاقة';

  @override
  String get duel_listed => 'معروضة';

  @override
  String get duel_unverified => 'للاقتناء فقط';

  @override
  String get duel_challenged => 'تحدّى بالفعل';

  @override
  String get duel_list => 'عرض في السوق';

  @override
  String get duel_listings => 'عروضي';

  @override
  String get duel_keep => 'تبقى البطاقة في السوق إذا فازت في الدفاع.';

  @override
  String get duel_flipHint => 'يظهر ظهر البطاقة فقط حتى قلبها.';

  @override
  String get duel_marketEmpty => 'لا توجد بطاقات متاحة';

  @override
  String get duel_wait => 'اعرض بطاقة وانتظر تحديات المحققين الآخرين.';

  @override
  String duel_challenges(Object count) {
    return 'التحديات: $count';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return 'مكونات $ingredients · إضافات $additives';
  }

  @override
  String get duel_yours => 'قائمتك';

  @override
  String get duel_withdraw => 'سحب';

  @override
  String get duel_challenge => 'تحدٍّ';

  @override
  String get duel_noResults => 'لا توجد نتائج بعد';

  @override
  String get duel_start =>
      'اختر بطاقة من السوق وقارن الصحة أو الضرر، ثم اقلب البطاقات لرؤية النتيجة.';

  @override
  String get duel_drawShort => 'تعادل';

  @override
  String get duel_win => 'فوز';

  @override
  String get duel_loss => 'خسارة';

  @override
  String get duel_attacked => 'هاجمت';

  @override
  String get duel_defended => 'دافعت';

  @override
  String get duel_health => 'الصحة';

  @override
  String get duel_harm => 'الضرر';

  @override
  String duel_earned(Object points) {
    return '+$points نقطة';
  }

  @override
  String get duel_listQuestion => 'عرض البطاقة في السوق؟';

  @override
  String duel_listConfirm(Object card) {
    return 'ستُعرض البطاقة $card وظهرها فقط ظاهر. تبقى إذا فازت وتُسحب إذا خسرت أو تعادلت. الحد الأقصى ٣ تحديات.';
  }

  @override
  String get duel_publish => 'عرض في السوق';

  @override
  String get duel_waiting => 'تم عرض البطاقة بانتظار التحدي.';

  @override
  String get duel_listFailed => 'تعذّر عرض البطاقة. حاول مجددًا.';

  @override
  String get duel_withdrawn => 'تم سحب البطاقة من السوق.';

  @override
  String get duel_withdrawFailed => 'تعذّر سحب البطاقة. حاول مجددًا.';

  @override
  String get duel_noVerified => 'لا توجد بطاقات موثّقة متاحة للعب.';

  @override
  String get duel_failed => 'فشل التحدي حاول مرة أخرى';

  @override
  String get duel_flip => 'مبارزة البطاقات';

  @override
  String get duel_opponent => 'الخصم';

  @override
  String get duel_select => 'اختر بطاقتك';

  @override
  String get duel_dimension => 'اختر معيار المقارنة';

  @override
  String get duel_healthMode => 'الصحة';

  @override
  String get duel_harmMode => 'الضرر';

  @override
  String get duel_higherHealth => 'تفوز أعلى درجة صحة';

  @override
  String get duel_higherHarm => 'تفوز أعلى درجة ضرر';

  @override
  String get duel_mine => 'درجتي';

  @override
  String get duel_play => 'اقلب البطاقات · مبارزة واحدة';

  @override
  String get duel_rules =>
      'تبقى بطاقة الخصم مخفية حتى يحدّد الخادم النتيجة. لكل بطاقة هجوم واحد، وتبقى البطاقة المدافعة في السوق إذا فازت.';

  @override
  String get duel_draw => 'تعادل';

  @override
  String get duel_attackWin => 'نجح التحدي';

  @override
  String get duel_defenseWin => 'نجح الدفاع';

  @override
  String get duel_attackLoss => 'خسرت التحدي';

  @override
  String get duel_defenseLoss => 'فشل الدفاع';

  @override
  String get duel_youAttack => 'هجومك';

  @override
  String get duel_theyAttack => 'هجومهم';

  @override
  String get duel_youDefend => 'دفاعك';

  @override
  String get duel_theyDefend => 'دفاعهم';

  @override
  String get duel_fixed =>
      'الكشافة تصلح عندما يتم إنشاء البطاقات الخادم يقرر النتيجة';

  @override
  String duel_redeemTitle(Object item) {
    return 'استبدال النقاط مقابل $item؟';
  }

  @override
  String duel_price(Object cost) {
    return '$cost نقطة';
  }

  @override
  String get duel_accept => 'تأكيد الاستبدال';

  @override
  String duel_redeemed(Object item) {
    return 'تم الاستبدال · $item';
  }

  @override
  String get duel_redeemFailed => 'فشل التبادل حاول مرة أخرى';

  @override
  String get duel_earnMore => 'نقاطك غير كافية. اربح مبارزات أخرى لجمع المزيد.';

  @override
  String get duel_expires =>
      'اكسب النقاط في المبارزات. تنتهي صلاحية المزايا الإضافية في نهاية اليوم.';

  @override
  String get duel_max => 'الحد الأقصى';

  @override
  String get duel_pending => 'جارٍ الاستبدال…';

  @override
  String get duel_ingredientCount => 'مكونات';

  @override
  String get duel_additives => 'إضافات';

  @override
  String get duel_highRisk => 'خطر مرتفع';

  @override
  String get duel_caution => 'تنبيه';

  @override
  String get duel_verification => 'التحقق';

  @override
  String get duel_verified => 'موثقة';

  @override
  String get duel_collection => 'للاقتناء فقط';

  @override
  String get duel_attack => 'هجوم';

  @override
  String get duel_used => 'مستخدمة';

  @override
  String get duel_available => 'استخدام واحد';

  @override
  String get duel_defense => 'دفاع';

  @override
  String get duel_canList => 'يمكن عرضها مرة واحدة';

  @override
  String get duel_ingredients => 'قائمة المكونات الكاملة';

  @override
  String duel_frozen(Object version) {
    return 'يتم تحديد درجات البطاقات عند الإنشاء (التحويل $version). القواعد الجديدة لن تغير هذه البطاقة.';
  }

  @override
  String get duel_legendary => 'أسطورية';

  @override
  String get duel_epic => 'ملحمية';

  @override
  String get duel_rare => 'نادرة';

  @override
  String get duel_common => 'عادية';

  @override
  String get duel_detective => 'المحقق';

  @override
  String get duel_reset => 'تتجدد غدًا';

  @override
  String get duel_simple => 'مكونات قليلة جدًا';

  @override
  String get duel_clean => 'لا توجد مخاطر بارزة';

  @override
  String get duel_reveal => 'اقلب البطاقات لكشف الدرجات.';

  @override
  String get duel_created => 'تمت الإضافة إلى المجموعة · مبارزات › بطاقاتي';

  @override
  String get duel_manual => 'استخدم صورة بدلاً من مدخلات يدوية لخلق بطاقة';

  @override
  String get duel_noData => 'ولا توجد مكونات متاحة لهذا التحليل.';

  @override
  String get duel_mintFailed => 'لا يمكن أن يخلق البطاقة حاول مرة أخرى';

  @override
  String get duel_manualHint =>
      'لا يمكن أن تصبح القيدات اليدوية بطاقات، وتحليل صورة وخلق بطاقة في أسفل النتائج.';

  @override
  String get duel_added => 'تمت الإضافة إلى المجموعة';

  @override
  String get duel_create => 'تحويل التحليل إلى بطاقة';

  @override
  String get duel_listHint => 'مبارزات › بطاقاتي › عرض في السوق';

  @override
  String get duel_canTrade => 'مبارزات › عرض في السوق';

  @override
  String get duel_cardHint =>
      'تحتفظ البطاقة بهذه الدرجة، ولا يظهر في السوق سوى التلميحات على ظهرها.';

  @override
  String get duel_mint => 'إنشاء بطاقة';

  @override
  String get auth_invalid => 'بريد إلكتروني غير صحيح أو كلمة سر';

  @override
  String get auth_registered => 'البريد مسجل بالفعل، وقع بدلاً من ذلك';

  @override
  String get auth_unavailable => 'الخدمة غير متاحة حاول مرة أخرى لاحقاً';

  @override
  String get profile_version => 'الصيغة الحالية';

  @override
  String get profile_update => 'التحقق من المستجدات';

  @override
  String get profile_appStore => 'تحديث التطبيق من متجر آب.';

  @override
  String get profile_upToDate => 'تطبيقك حتى الآن.';

  @override
  String get profile_checking => 'التحقق من التحديثات...';

  @override
  String get update_downloadError => 'الحمولة فشلت';

  @override
  String get update_browser => 'افتحي صفحة التحميل في جهازك بدلاً من ذلك';

  @override
  String get update_retry => 'لقد فشلت الحمولة تحقق من تواصلك وحاول مرة أخرى';

  @override
  String get update_open => 'صفحة التنزيل المفتوحة';

  @override
  String get update_permission => 'طلب الإذن بالتركيب';

  @override
  String get update_installHelp =>
      'السماح لهذا التطبيق بتركيب تحديثات في أماكن النظام ومحاولة مرة أخرى.';

  @override
  String get update_busy => 'استكمال تحميل المعلومات';

  @override
  String get update_available => 'آخر المعلومات المتاحة';

  @override
  String get update_changes => 'ويشمل هذا التحديث التحسينات ومعالجات الحشرات.';

  @override
  String get update_distributor =>
      'هذا التحديث من (بيجير) يحل محل النسخة الحالية ويحتفظ بسجل تحليلك';

  @override
  String get update_now => 'التحديث الآن';

  @override
  String get permission_camera => 'الوصول إلى الكاميرا مطلوب';

  @override
  String get permission_photos => 'الحصول على الصور اللازمة';

  @override
  String get permission_cameraPurpose =>
      'تُستخدم الكاميرا لتصوير الوجبات أو قوائم المكونات وتحليلها.';

  @override
  String get permission_photosPurpose =>
      'اختر صور الوجبات أو قوائم المكونات لتحليلها.';

  @override
  String get permission_hint =>
      'السماح بدخول هذا التطبيق في أماكن جهازك، ثم العودة ومحاولة مرة أخرى.';

  @override
  String get permission_closeApp => 'إغلاق التطبيق';
}
