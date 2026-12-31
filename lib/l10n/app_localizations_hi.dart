// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get common_cancel => 'रद्द करें';

  @override
  String get common_confirm => 'पुष्टि करें';

  @override
  String get common_back => 'वापस';

  @override
  String get common_save => 'सेव करें';

  @override
  String get common_loading => 'लोड ...';

  @override
  String get common_error => 'कुछ गलत हो गया';

  @override
  String get common_retry => 'फिर कोशिश करें';

  @override
  String get home_title => 'Ingredient Detective';

  @override
  String get home_scanButton => 'स्कैन';

  @override
  String get home_inputButton => 'खुद लिखें';

  @override
  String get profile_language => 'भाषा';

  @override
  String get profile_signOut => 'लॉग आउट';

  @override
  String get profile_healthProfile => 'स्वास्थ्य प्रोफ़ाइल';

  @override
  String get profile_editProfile => 'स्वास्थ्य जानकारी बदलें';

  @override
  String get profile_subscription => 'सदस्यता';

  @override
  String get profile_help => 'सहायता';

  @override
  String get profile_privacyPolicy => 'गोपनीयता नीति';

  @override
  String get profile_deleteAccount => 'खाता हटाएँ';

  @override
  String get analysis_score => 'स्वास्थ्य स्कोर';

  @override
  String get analysis_compliance => 'लेबल चेक';

  @override
  String get analysis_complianceNoObviousIssue => 'कोई स्पष्ट मुद्दा नहीं मिला';

  @override
  String get analysis_complianceCheckLabel => 'लेबल की जाँच करें';

  @override
  String get analysis_complianceInsufficient => 'पर्याप्त जानकारी नहीं';

  @override
  String get analysis_scoreBasis => 'स्कोर का आधार';

  @override
  String get analysis_scoreBasisHighRiskAdditive => 'उच्च जोखिम वाले योजक';

  @override
  String get analysis_scoreBasisCautionAdditive => 'देखने के लिए Additives';

  @override
  String get analysis_scoreBasisAdditiveCount => 'कई additives';

  @override
  String get analysis_scoreBasisSugarFirst => 'पहले तीन सामग्रियों में चीनी';

  @override
  String get analysis_scoreBasisSaltFirst =>
      'पहले तीन सामग्रियों में नमक/सोडियम';

  @override
  String get analysis_scoreBasisFatFirst => 'पहले तीन सामग्रियों में तेल/वसा';

  @override
  String get analysis_scoreBasisUltraProcessed =>
      'स्वाद, रंग और गाढ़ा करने वाले पदार्थ एक साथ मौजूद हैं';

  @override
  String get analysis_scoreBasisProcessingHigh => 'अत्यधिक संसाधित';

  @override
  String get analysis_basisVerified => 'बेसिस';

  @override
  String get analysis_basisUnverified => 'आदर्श निर्णय';

  @override
  String get analysis_streamWaitingHeader => 'घटक सूची पढ़ना ...';

  @override
  String get analysis_streamGenerating => 'एक-एक करके सामग्री का विश्लेषण ...';

  @override
  String analysis_quotaRemaining(Object count) {
    return '$count विश्लेषण आज छोड़ दिया';
  }

  @override
  String get analysis_quotaExceeded =>
      'दैनिक सीमा तक पहुंच गई। कृपया फिर से प्रयास करें।';

  @override
  String get analysis_rateLimited => 'कई अनुरोधों को बहुत कम प्रयास करें।';

  @override
  String get analysis_cachedHint =>
      'इस घटक सूची का विश्लेषण पहले किया गया था; परिणाम फिर से उपयोग किए जाते हैं';

  @override
  String get analysis_retry => 'फिर कोशिश करें';

  @override
  String get analysis_errorGeneric =>
      'विश्लेषण विफल रहा। बाद में फिर से प्रयास करें।';

  @override
  String get analysis_errorTimeout => 'फिर से प्रयास करें।';

  @override
  String get analysis_errorOutput =>
      'मॉडल ने एक अप्रत्याशित परिणाम वापस कर दिया। फिर से प्रयास करें।';

  @override
  String get analysis_errorNoIngredients =>
      'किसी भी सामग्री का पता नहीं लगाया गया था। फोटो लेना या उन्हें मैन्युअल रूप से दर्ज करना।';

  @override
  String get analysis_errorImageTooLarge =>
      'छवि बहुत बड़ी या असहाय है। कृपया इसे संपीड़ित करें और पुनः प्रयास करें।';

  @override
  String get analysis_warnings => 'चेतावनियाँ';

  @override
  String get analysis_overallAssessment => 'समग्र मूल्यांकन';

  @override
  String get analysis_personalizedAdvice => 'आप के लिए सलाह';

  @override
  String get analysis_streamAdvice => 'आहार सलाह तैयार करना ...';

  @override
  String get analysis_recommendations => 'सुझाव';

  @override
  String get analysis_ingredients => 'सामग्री';

  @override
  String get analysis_processing => 'प्रसंस्करण स्तर';

  @override
  String get error_sessionExpired => 'सत्र समाप्त हो गया। फिर से साइन इन करें।';

  @override
  String get error_ocrFailed => 'OCR मान्यता विफल';

  @override
  String get error_analysisFailed => 'विश्लेषण विफल';

  @override
  String get error_networkError =>
      'नेटवर्क त्रुटि। कृपया अपने कनेक्शन की जांच करें।';

  @override
  String get error_unknown => 'अज्ञात त्रुटि हुई';

  @override
  String get error_unauthorized => 'आप इस कार्रवाई के लिए अनुमति नहीं है';

  @override
  String get error_fetchHistoryFailed => 'इतिहास को लोड करने में विफल';

  @override
  String get error_deleteFailed => 'नष्ट करना';

  @override
  String get error_accountDeleteFailed => 'खाता हटाने में विफल';

  @override
  String get error_subscriptionFailed =>
      'सदस्यता की स्थिति प्राप्त करने में विफल';

  @override
  String get error_syncSubscriptionFailed =>
      'सदस्यता की स्थिति को सिंक करने में विफल';

  @override
  String get error_notConfigured => 'बैकएंड एपीआई को कॉन्फ़िगर नहीं किया गया';

  @override
  String get error_analysisResultFailed =>
      'विश्लेषण परिणाम प्राप्त करने में विफल';

  @override
  String get home_startAnalysis => 'विश्लेषण शुरू करें';

  @override
  String get home_history => 'इतिहास';

  @override
  String get home_profile => 'प्रोफ़ाइल';

  @override
  String get home_tagline =>
      'स्कैन सामग्री, स्वास्थ्य अंतर्दृष्टि प्राप्त करें';

  @override
  String get home_permissionTest => 'अनुमति परीक्षण';

  @override
  String get home_analysisTab => 'स्कैन';

  @override
  String get home_historyTab => 'इतिहास';

  @override
  String get guest_trial =>
      'बिना खाते के एक मुफ़्त विश्लेषण करें। परिणाम सहेजा नहीं जाएगा।';

  @override
  String get guest_mealUpload =>
      'पुष्टि के बाद आपके भोजन की फ़ोटो Qwen को भेजी जाएगी। निजी जानकारी वाली फ़ोटो न भेजें।';

  @override
  String get camera_loginPrompt =>
      'आपका मुफ़्त ट्रायल पूरा हो गया है। आगे बढ़ने के लिए साइन इन करें।';

  @override
  String get camera_loginRegister => 'लॉग इन करें / खाता बनाएँ';

  @override
  String get camera_proExclusive => 'प्रो अनन्य';

  @override
  String get camera_proDescription =>
      'संघटक विश्लेषण एक प्रो फीचर है जिसमें फोटो स्कैन, एल्बम अपलोड और मैनुअल इनपुट शामिल हैं। आप अभी भी इतिहास, प्रोफ़ाइल और अन्य सुविधाओं का उपयोग कर सकते हैं।';

  @override
  String get camera_later => 'बाद में';

  @override
  String get camera_upgradePro => 'Pro में अपग्रेड करें';

  @override
  String get camera_cropTitle => 'घटक क्षेत्र का चयन करें';

  @override
  String get camera_confirm => 'पुष्टि करें';

  @override
  String get camera_ocrFailedMessage =>
      'इस छवि से घटक टेक्स्ट को नहीं निकाल सकता है। घटक सूची की एक स्पष्ट तस्वीर आज़माएं, या मैन्युअल रूप से सामग्री दर्ज करें।';

  @override
  String get camera_ocrError => 'OCR मान्यता विफल';

  @override
  String get camera_manualInputError => 'कृपया कम से कम एक घटक दर्ज करें';

  @override
  String get camera_manualInputTitle => 'मैनुअल संघटक इनपुट';

  @override
  String get camera_imagePrefix => 'छवि:';

  @override
  String get camera_productName => 'उत्पाद नाम (वैकल्पिक)';

  @override
  String get camera_ingredientsLabel => 'सामग्री';

  @override
  String get camera_ingredientsHint =>
      'उदाहरण के लिए, आटा, चीनी, वनस्पति तेल, नमक, स्वाद';

  @override
  String get camera_continueAnalysis => 'विश्लेषण';

  @override
  String get camera_error => 'त्रुटि';

  @override
  String get camera_preparing => 'विश्लेषण तैयार करना';

  @override
  String get camera_whatYouGet => 'क्या आप प्राप्त करते हैं';

  @override
  String get camera_healthScoreTitle => 'स्वास्थ्य स्कोर और आकलन';

  @override
  String get camera_healthScoreDesc =>
      'देखें कि क्या यह भोजन खरीदने से पहले आपकी ध्यान के लायक है।';

  @override
  String get camera_ingredientAnalysisTitle => 'सामग्री विश्लेषण';

  @override
  String get camera_ingredientAnalysisDesc =>
      'केवल नामों की पहचान नहीं करते, बल्कि प्रत्येक घटक की वास्तविक भूमिका को समझाते हैं।';

  @override
  String get camera_healthReminderTitle => 'स्वास्थ्य एकीकृत अलर्ट';

  @override
  String get camera_healthReminderDesc =>
      'चीनी, वजन, या पुरानी स्थितियों के प्रबंधन वाले उपयोगकर्ताओं के लिए अधिक लक्षित सुझाव।';

  @override
  String get camera_proActive =>
      'प्रो सक्रिय है। फोटो और टेक्स्ट विश्लेषण अनलॉक किया गया।';

  @override
  String get camera_proLocked =>
      'प्रो सक्रिय नहीं है विश्लेषण सुविधाओं को बंद कर दिया गया है।';

  @override
  String get camera_upgrade => 'अपग्रेड';

  @override
  String get camera_takePhotoDesc =>
      'सीधे घटक सूची पर कब्जा करने के लिए ओपन कैमरा पूर्वावलोकन।';

  @override
  String get camera_recommended => 'सामग्री की फ़ोटो लें';

  @override
  String get camera_fromGallery => 'गैलरी';

  @override
  String get camera_galleryDesc =>
      'मान्यता और विश्लेषण के लिए मौजूदा पैकेज छवियों को अपलोड करें।';

  @override
  String get camera_manualInputDesc =>
      'जब कोई स्पष्ट छवि उपलब्ध नहीं है तो मैन्युअल रूप से उत्पाद का नाम और घटक पाठ दर्ज करें।';

  @override
  String get camera_manualInputButton => 'खुद लिखें';

  @override
  String get camera_photoTipsTitle =>
      'कैसे एक स्पष्ट तस्वीर प्राप्त करने के लिए';

  @override
  String get camera_mealTips =>
      'फ्रेम में पूरे प्लेट को फिट करें। आप कई व्यंजनों को एक साथ फोटोग्राफ कर सकते हैं और उसके बाद प्रत्येक हिस्से को समायोजित कर सकते हैं।';

  @override
  String get camera_mealNote =>
      'तेल और छिपा सामग्री देखने के लिए मुश्किल हैं। कैलोरी रेंज एक अनुमान है।';

  @override
  String get camera_packageTips =>
      'पैकेज को फ़्लैट करें और लेबल पर सीधे कैमरे का सामना करें। चमक से बचें और पूरी घटक सूची शामिल करें।';

  @override
  String get camera_packageNote =>
      'प्रसंस्करण, लेबल नोट और आहार सलाह की समीक्षा करने से पहले सामग्री की जांच और संपादित करें।';

  @override
  String get login_subtitleSignUp => 'शुरू करने के लिए एक खाता बनाएं';

  @override
  String get login_subtitleSignIn =>
      'विश्लेषण सहेजने और दोबारा देखने के लिए साइन इन करें।';

  @override
  String get login_emailLogin => 'ईमेल के साथ साइन इन करें';

  @override
  String get login_emailLabel => 'ईमेल';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired => 'कृपया अपना ईमेल दर्ज करें';

  @override
  String get login_emailInvalid => 'कृपया एक वैध ईमेल दर्ज करें';

  @override
  String get login_passwordLabel => 'पासवर्ड';

  @override
  String get login_passwordHint => 'कम से कम 6 अक्षर';

  @override
  String get login_passwordRequired => 'कृपया अपना पासवर्ड दर्ज करें';

  @override
  String get login_passwordMinLength => 'पासवर्ड कम से कम 6 अक्षर होना चाहिए';

  @override
  String get login_confirmPasswordLabel => 'पासवर्ड की पुष्टि';

  @override
  String get login_confirmPasswordHint => 'अपने पासवर्ड को फिर से दर्ज करें';

  @override
  String get login_confirmPasswordRequired =>
      'कृपया अपने पासवर्ड की पुष्टि करें';

  @override
  String get login_passwordsNotMatch => 'पासवर्ड मैच नहीं करते हैं';

  @override
  String get login_forgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get login_forgotPasswordTitle => 'पासवर्ड रीसेट';

  @override
  String get login_forgotPasswordLabel => 'ईमेल';

  @override
  String get login_forgotPasswordHint => 'अपने पंजीकृत ईमेल दर्ज करें';

  @override
  String get login_forgotPasswordSend => 'ईमेल रीसेट करें';

  @override
  String get login_forgotPasswordInvalidEmail =>
      'कृपया एक वैध ईमेल पता दर्ज करें';

  @override
  String get login_signUpButton => 'खाता बनाएँ';

  @override
  String get login_signInButton => 'लॉग इन करें';

  @override
  String get login_toggleSignUp => 'क्या कोई खाता नहीं है? साइन अप करें';

  @override
  String get login_toggleSignIn => 'पहले ही एक खाता है? साइन इन करें';

  @override
  String get login_agreementSignUp => 'साइन अप करके, आप हमारे लिए सहमत हैं';

  @override
  String get login_agreementSignIn => 'जारी रखने के बाद, आप हमारे लिए सहमत हैं';

  @override
  String get login_termsOfService => 'सेवा की शर्तें';

  @override
  String get login_privacyPolicy => 'गोपनीयता नीति';

  @override
  String get login_and => 'और';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed =>
      'Google साइन इन विफल रहा है, कृपया फिर से प्रयास करें';

  @override
  String get login_appleFailed =>
      'सेब में विफल होने पर, कृपया फिर से कोशिश करें';

  @override
  String get analysis_scoreExcellent => 'उत्कृष्ट';

  @override
  String get analysis_scoreGood => 'अच्छा';

  @override
  String get analysis_scoreFair => 'औसत';

  @override
  String get analysis_scorePoor => 'ध्यान दें';

  @override
  String get analysis_processingLight => 'कम प्रसंस्कृत';

  @override
  String get analysis_processingMedium => 'मध्यम प्रसंस्कृत';

  @override
  String get analysis_processingHigh => 'अत्यधिक प्रसंस्कृत';

  @override
  String get analysis_processingUnknown => 'अज्ञात';

  @override
  String get analysis_ingredientHigh => 'उच्च जोखिम';

  @override
  String get analysis_ingredientSafe => 'सुरक्षित';

  @override
  String get analysis_ingredientCaution => 'सावधानी';

  @override
  String get analysis_ingredientAdditive => 'खाद्य योजक';

  @override
  String get analysis_ingredientNormal => 'सामान्य';

  @override
  String get analysis_unknownFood => 'अज्ञात भोजन';

  @override
  String get analysis_pendingModel => 'लंबित मॉडल प्रतिक्रिया';

  @override
  String get analysis_processingLabel => 'प्रसंस्करण';

  @override
  String get analysis_resultTitle => 'विश्लेषण का परिणाम';

  @override
  String get analysis_ingredientSection => 'सामग्री विश्लेषण';

  @override
  String get analysis_fieldFunction => 'कार्य';

  @override
  String get analysis_fieldNutrition => 'पोषण';

  @override
  String get analysis_fieldComplianceProcessing => 'अनुपालन / प्रसंस्करण';

  @override
  String get analysis_fieldRisk => 'जोखिम';

  @override
  String get analysis_fieldAdvice => 'सलाह';

  @override
  String get analysis_expandAll => 'सभी सामग्री दिखाएं';

  @override
  String get analysis_collapseAll => 'पतन सामग्री';

  @override
  String analysis_itemsRemaining(Object count) {
    return '$count अधिक सामग्री छिपा हुआ';
  }

  @override
  String get analysis_generatingDetails =>
      'विस्तृत घटक विश्लेषण उत्पन्न किया जा रहा है, कृपया प्रतीक्षा करें।';

  @override
  String get analysis_noDetails => 'अभी तक कोई विस्तृत घटक जानकारी नहीं है।';

  @override
  String get analysis_detailFailed => 'विस्तृत विश्लेषण विफल';

  @override
  String get analysis_detailGenerating => 'विस्तृत विश्लेषण का पूरक';

  @override
  String get analysis_detailError => 'विस्तृत परिणाम ताज़ा त्रुटि';

  @override
  String get analysis_detailFailedMessage =>
      'मॉडल ने उपयोग करने योग्य संरचित परिणाम वापस नहीं दिए थे। कृपया विश्लेषण को फिर से शुरू करें।';

  @override
  String get analysis_detailGeneratingMessage =>
      'प्रारंभिक परिणाम उपलब्ध हैं। विस्तृत विश्लेषण को पूरक किया जा रहा है। आप मैन्युअल रूप से प्रतीक्षा या ताज़ा कर सकते हैं।';

  @override
  String get analysis_detailErrorMessage =>
      'नवीनतम ताज़ा असफल था, लेकिन प्रदर्शित परिणाम अप्रभावित हैं। बाद में फिर से प्रयास करें।';

  @override
  String get analysis_generating => 'जनरेटिंग';

  @override
  String get analysis_refetch => 'फिर से प्राप्त परिणाम';

  @override
  String get analysis_refreshDetails => 'ताज़ा विवरण';

  @override
  String get analysis_extraInfo => 'पूरक जानकारी';

  @override
  String get analysis_extraDesc =>
      'अतिरिक्त दावा विश्लेषण और ताज़ा स्थिति यहाँ दिखाया गया है।';

  @override
  String get analysis_disclaimer => 'अस्वीकरण';

  @override
  String get analysis_disclaimerContent =>
      'यह विश्लेषण घटक सूची और सार्वजनिक स्रोतों से एआई मॉडल द्वारा उत्पन्न होता है। यह केवल संदर्भ के लिए है और चिकित्सा या कानूनी सलाह नहीं है।\nखाद्य योजक जानकारी GB 2760-2024 और सार्वजनिक स्रोतों का संदर्भ देती है।\nनियामक अनुपालन नियामकों और उत्पाद लेबल द्वारा निर्धारित किया जाता है।\nविशिष्ट स्वास्थ्य चिंताओं के लिए डॉक्टर या आहार विशेषज्ञ से परामर्श करें।';

  @override
  String get analysis_reportClaimTitle => 'दावा विश्लेषण';

  @override
  String get analysis_reportPollTitle => 'मतदान की स्थिति';

  @override
  String get analysis_reportPollError => 'अंतिम ताज़ा त्रुटि';

  @override
  String get analysis_reportDetailTitle => 'विस्तृत विश्लेषण स्थिति';

  @override
  String get analysis_reportDetailError => 'विस्तृत घटक विश्लेषण विफल';

  @override
  String get analysis_labelCompliance => 'अनुपालन';

  @override
  String get analysis_labelProcessing => 'प्रसंस्करण';

  @override
  String get history_sourceImage => 'छवि स्कैन';

  @override
  String get history_sourceManual => 'खुद लिखें';

  @override
  String get history_sourceDefault => 'संघटक विश्लेषण';

  @override
  String get history_all => 'सब';

  @override
  String get history_meals => 'कैलोरी';

  @override
  String get history_adjusted => 'मात्रा बदली गई';

  @override
  String get history_title => 'विश्लेषण इतिहास';

  @override
  String get history_description =>
      'विवरण के लिए टैप करें, हटाने के लिए छोड़े गए ताज़ा या स्वाइप करने के लिए खींचें।';

  @override
  String history_metricTotal(Object count) {
    return 'कुल $count';
  }

  @override
  String history_metricHealthy(Object count) {
    return 'स्वस्थ $count';
  }

  @override
  String history_metricAttention(Object count) {
    return 'ध्यान दें $count';
  }

  @override
  String get history_emptyTitle => 'अभी तक कोई विश्लेषण इतिहास नहीं';

  @override
  String get history_emptyDesc =>
      'अपने पहले परिणाम को बचाने के लिए एक भोजन या घटक फोटो लें।';

  @override
  String get history_deleteTitle => 'डिलीट';

  @override
  String get history_deleteContent =>
      'क्या आप इस विश्लेषण रिकॉर्ड को हटाना चाहते हैं?';

  @override
  String get history_delete => 'हटाएँ';

  @override
  String get history_deleteSuccess => 'सफलतापूर्वक हटा दिया';

  @override
  String get history_unnamedProduct => 'Unnamed product';

  @override
  String history_ingredientCount(Object count) {
    return '$count सामग्री';
  }

  @override
  String get duel_loginPrompt => 'मुकाबले के लिए साइन इन करें';

  @override
  String get duel_loginDesc =>
      'कार्ड जुटाएँ, दूसरे जासूसों को चुनौती दें और नतीजे देखें।';

  @override
  String get camera_ocrUnavailable =>
      'पाठ मान्यता अनुपलब्ध है। बाद में कोशिश करें या मैन्युअल रूप से सामग्री दर्ज करें।';

  @override
  String get history_loginPrompt => 'विश्लेषण इतिहास देखने के लिए साइन इन करें';

  @override
  String get history_loginDesc =>
      'कैलोरी की समीक्षा करने, भागों को समायोजित करने और घटक विश्लेषण को संशोधित करने के लिए साइन इन करें।';

  @override
  String get history_loginButton => 'लॉग इन करें / खाता बनाएँ';

  @override
  String get history_syncing => 'इतिहास तुल्य...';

  @override
  String history_previewIngredients(Object count) {
    return '$count सामग्री का पता लगाया गया। विस्तृत विश्लेषण देखने के लिए टैप करें।';
  }

  @override
  String get history_previewDefault =>
      'पूर्ण घटक विश्लेषण और व्यक्तिगत सुझाव देखें।';

  @override
  String get subscription_purchaseCancelled => 'रद्द करना';

  @override
  String get subscription_purchaseFailed =>
      'असफलता की खरीद, बाद में फिर से प्रयास करें';

  @override
  String get subscription_purchaseError => 'खरीद विफल';

  @override
  String get subscription_restoreSuccess => 'खरीदी हुई';

  @override
  String get subscription_restoreNotFound =>
      'पुनर्स्थापना के लिए कोई खरीद नहीं मिली';

  @override
  String get subscription_restoreFailed =>
      'Restore विफल रहा, बाद में फिर से प्रयास करें';

  @override
  String get subscription_restoreError => 'पुनर्स्थापित विफल';

  @override
  String get subscription_planAnnual => 'वार्षिक';

  @override
  String get subscription_planAnnualDesc =>
      'असीमित फोटो विश्लेषण, एल्बम अपलोड और एक पूर्ण वर्ष के लिए मैनुअल इनपुट, व्यक्तिगत स्वास्थ्य सुझाव के साथ';

  @override
  String get subscription_planQuarterly => 'क्वार्टर';

  @override
  String get subscription_planQuarterlyDesc =>
      'तीन महीने के लिए असीमित फोटो विश्लेषण, एल्बम अपलोड और मैनुअल इनपुट';

  @override
  String get subscription_planMonthly => 'मासिक';

  @override
  String get subscription_planMonthlyDesc =>
      'असीमित फोटो विश्लेषण, एल्बम अपलोड और मैनुअल इनपुट';

  @override
  String get subscription_planDurationYear => '1 वर्ष';

  @override
  String get subscription_planDurationQuarter => '3 महीने';

  @override
  String get subscription_planDurationMonth => '1 महीना';

  @override
  String get subscription_bestValue => 'सर्वश्रेष्ठ मूल्य';

  @override
  String get subscription_unitDay => 'दिन';

  @override
  String get subscription_unitWeek => 'सप्ताह';

  @override
  String get subscription_unitMonth => 'महीना';

  @override
  String get subscription_unitYear => 'साल';

  @override
  String get subscription_trialPrefix => 'नि: शुल्क परीक्षण';

  @override
  String get subscription_title => 'Pro में अपग्रेड करें';

  @override
  String get subscription_loadError => 'सदस्यता विकल्प लोड नहीं कर सकता';

  @override
  String get subscription_retryHint => 'बाद में फिर से प्रयास करें';

  @override
  String get subscription_infoTitle => 'सदस्यता जानकारी';

  @override
  String get subscription_infoContent =>
      'अनलॉक करने के लिए सब्सक्राइब करें: फोटो विश्लेषण, एल्बम विश्लेषण अपलोड, मैनुअल घटक इनपुट।\nभुगतान आपके आईट्यून्स खाते से शुल्क लिया जाएगा। वर्तमान अवधि समाप्त होने से पहले 24 घंटे के भीतर सदस्यता ऑटो नवीकरण। अपने आईट्यून्स खाता सेटिंग्स में स्वतः नवीनीकरण को प्रबंधित या रद्द करें।';

  @override
  String get subscription_termsOfService => 'सेवा की शर्तें';

  @override
  String get subscription_privacyPolicy => 'गोपनीयता नीति';

  @override
  String get subscription_restorePurchases => 'खरीद पुनर्स्थापना';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo, फिर $price में नवीनीकृत हो गया। कभी भी रद्द कर दिया।';
  }

  @override
  String get subscription_subscribeNow => 'अब सदस्यता लें';

  @override
  String get profile_defaultUserName => 'उपयोगकर्ता';

  @override
  String get profile_loggedInUser => 'साइन इन करें';

  @override
  String get profile_emailBound => 'सत्यापित';

  @override
  String get profile_supabaseAccount => 'Supabase खाता';

  @override
  String get profile_healthProfileEnabled =>
      'स्वास्थ्य प्रोफ़ाइल सक्रिय विश्लेषण में आपके स्वास्थ्य डेटा के आधार पर व्यक्तिगत सुझाव शामिल होंगे।';

  @override
  String get profile_healthProfileDisabled =>
      'अपनी आवश्यकताओं के लिए चीनी, नमक और additives के अधिक सटीक आकलन के लिए अपने स्वास्थ्य प्रोफ़ाइल को पूरा करें।';

  @override
  String get profile_editHealthInfo => 'स्वास्थ्य जानकारी बदलें';

  @override
  String get profile_addHealthInfo => 'स्वास्थ्य जानकारी जोड़ें';

  @override
  String get profile_healthInfoTitle => 'स्वास्थ्य सूचना';

  @override
  String get profile_healthInfoSubtitle =>
      'यह डेटा सीधे मॉडल से आहार अलर्ट और जोखिम चेतावनी को प्रभावित करता है।';

  @override
  String get profile_statsTitle => 'उपयोग आँकड़े';

  @override
  String get profile_statsSubtitle =>
      'विश्लेषण रिकॉर्ड के आधार पर इस खाते में सिंक किए गए।';

  @override
  String get profile_analysisCount => 'एनालिसिस';

  @override
  String get profile_healthyFood => 'स्वस्थ';

  @override
  String get profile_attentionFood => 'देखो';

  @override
  String get profile_accountSection => 'लेखा और सेवाएं';

  @override
  String get profile_accountSectionDesc =>
      'अपने खाते का प्रबंधन, गाइड देखें और डेटा उपयोग को समझने के लिए।';

  @override
  String get profile_helpDesc => 'अपलोड, मान्यता, विश्लेषण और इतिहास गाइड';

  @override
  String get profile_privacyPolicyDesc =>
      'हम स्वास्थ्य डेटा, छवियों और विश्लेषण परिणामों को कैसे संभालते हैं';

  @override
  String get profile_icpRecord => 'आईसीपी रिकॉर्ड';

  @override
  String get profile_deleteAccountDesc =>
      'स्थायी रूप से खाते और सभी विश्लेषण इतिहास को हटा दें';

  @override
  String get profile_signOutDesc => 'साइन आउट करके अतिथि के रूप में जारी रखें';

  @override
  String get profile_pro => 'Ingredient Detective Pro';

  @override
  String get profile_upgradePro => 'Pro में अपग्रेड करें';

  @override
  String get profile_proActive => 'सक्रिय';

  @override
  String get profile_proInactive => 'निष्क्रिय';

  @override
  String get profile_proEnabledDesc =>
      'सक्रिय - छवि अपलोड और टेक्स्ट विश्लेषण अनलॉक';

  @override
  String get profile_proDisabledDesc =>
      'निष्क्रिय - कैमरा, गैलरी और मैनुअल इनपुट विश्लेषण को अनलॉक करने के लिए सदस्यता लें';

  @override
  String get profile_checkingStatus => 'सदस्यता की स्थिति की जाँच...';

  @override
  String get profile_signOutTitle => 'लॉग आउट';

  @override
  String get profile_signOutContent =>
      'इतिहास देखने के लिए आपको फिर से साइन इन करना होगा। साइन आउट करें?';

  @override
  String get profile_cancel => 'रद्द करें';

  @override
  String get profile_signOutConfirm => 'लॉग आउट';

  @override
  String get profile_deleteAccountTitle => 'खाता हटाएँ';

  @override
  String get profile_deleteAccountContent =>
      'आपका खाता, सभी विश्लेषण इतिहास और स्वास्थ्य जानकारी स्थायी रूप से हटा दी जाएगी और पुनर्प्राप्त नहीं की जा सकती है। पुष्टि करें?';

  @override
  String get profile_deleteAccountConfirm => 'खाता हटाएँ';

  @override
  String get profile_finalConfirmTitle => 'अंतिम पुष्टिकरण';

  @override
  String get profile_finalConfirmContent =>
      'यह कार्रवाई अपरिवर्तनीय है। पुष्टि करने से तुरंत आपके खाते और सभी डेटा को हटा दिया जाएगा।';

  @override
  String get profile_thinkAgain => 'फिर से सोचना';

  @override
  String get profile_accountDeleted => 'खाता हटा दिया';

  @override
  String get profile_deleteFailed => 'डिलीट विफल:';

  @override
  String get profile_healthDialogTitle => 'व्यक्तिगत और स्वास्थ्य जानकारी';

  @override
  String get profile_nickname => 'उपनाम';

  @override
  String get profile_gender => 'लिंग';

  @override
  String get profile_height => 'ऊंचाई (सेमी)';

  @override
  String get profile_weight => 'वजन (किलोग्राम)';

  @override
  String get profile_healthHistory => 'स्वास्थ्य इतिहास';

  @override
  String get profile_healthHistoryHint =>
      'उदाहरण के लिए, उच्च रक्तचाप, ग्लूकोज असहिष्णुता, गुर्दे की बीमारी (वैकल्पिक)';

  @override
  String get profile_healthNote =>
      'विश्लेषण व्यक्तिगत सुझावों के लिए इस डेटा का उपयोग करता है, जैसे कि उच्च-चीनी या उच्च-नमक घटक अलर्ट।';

  @override
  String get profile_healthConsent =>
      'मैं केवल इस विश्लेषण के लिए ऊपर दी गई स्वास्थ्य जानकारी किसी तृतीय-पक्ष एआई सेवा को भेजने की सहमति देता/देती हूँ।';

  @override
  String get profile_healthConsentRequired =>
      'कृपया पहले स्वास्थ्य डेटा नोटिस को पढ़ें और सहमत हों।';

  @override
  String get profile_save => 'सेव करें';

  @override
  String get profile_ok => 'ठीक है';

  @override
  String get profile_male => 'पुरुष';

  @override
  String get profile_female => 'महिला';

  @override
  String get profile_otherGender => 'अन्य';

  @override
  String get profile_noDisclose => 'बताना नहीं चाहता';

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
    return 'इतिहास: $v';
  }

  @override
  String get profile_noHealthData =>
      'अपने विश्लेषण परिणामों में व्यक्तिगत आहार अलर्ट के लिए स्वास्थ्य जानकारी जोड़ें।';

  @override
  String get profile_helpTitle => 'सहायता';

  @override
  String get profile_helpStep1 =>
      '1. एक खाद्य पैकेज छवि अपलोड करें या मैन्युअल रूप से विश्लेषण पृष्ठ पर सामग्री दर्ज करें।';

  @override
  String get profile_helpStep2 =>
      '2. सिस्टम घटक पाठ को निकालता है, फिर मॉडल आइटम-by-item विश्लेषण करता है।';

  @override
  String get profile_helpStep3 =>
      'यदि आपने स्वास्थ्य की जानकारी को जोड़ा है, तो परिणाम व्यक्तिगत आहार चेतावनी शामिल होंगे।';

  @override
  String get profile_helpStep4 =>
      '4. प्रत्येक विश्लेषण आपके खाते के इतिहास को स्वतः ही सहेजा जाता है।';

  @override
  String get profile_loginPromptTitle => 'पूर्ण सुविधाओं के लिए साइन इन करें';

  @override
  String get profile_loginPromptDesc =>
      'विश्लेषण इतिहास को देखने के लिए साइन इन करें, अपने स्वास्थ्य प्रोफ़ाइल का प्रबंधन करें और व्यक्तिगत आहार अलर्ट प्राप्त करें।';

  @override
  String get profile_loginButton => 'लॉग इन करें / खाता बनाएँ';

  @override
  String get ocr_review_title => 'सम्पर्क करने का विवरण';

  @override
  String ocr_review_description(Object count) {
    return 'नीचे ओसीआर परिणाम है। आप विश्लेषण शुरू करने से पहले सामग्री संपादित या जोड़ सकते हैं।\nOCR ने $count सामग्री की पहचान की।';
  }

  @override
  String get ocr_review_enterContent => 'कृपया घटक सामग्री दर्ज करें';

  @override
  String get ocr_review_productName => 'उत्पाद नाम (वैकल्पिक)';

  @override
  String get ocr_review_productNameHint => 'उदाहरण के लिए, स्वादयुक्त दही';

  @override
  String get ocr_review_ingredients => 'सामग्री';

  @override
  String get ocr_review_ingredientsHint =>
      'उदाहरण के लिए, गेहूं का आटा, चीनी, वनस्पति तेल, नमक, स्वाद';

  @override
  String get ocr_review_delimiterHint =>
      'टिप: अल्पविराम, सेमीकोलॉन या लाइन ब्रेक के साथ अलग-अलग सामग्री। पोषण जानकारी (प्रोटीन, वसा आदि) को अधिक पूर्ण विश्लेषण के लिए भी रखा जा सकता है।';

  @override
  String get ocr_review_proOnly => 'केवल सदस्य';

  @override
  String get ocr_review_later => 'बाद में';

  @override
  String get ocr_review_upgradePro => 'Pro में अपग्रेड करें';

  @override
  String get ocr_review_back => 'वापस';

  @override
  String get ocr_review_analyzing => 'विश्लेषण...';

  @override
  String get ocr_review_startAnalysis => 'विश्लेषण शुरू करें';

  @override
  String get ocr_review_analysisFailed => 'विश्लेषण विफल रहा:';

  @override
  String get login_forgotPasswordUnavailable =>
      'स्वयं सेवा पासवर्ड रीसेट अभी तक उपलब्ध नहीं है। कृपया अपने पंजीकृत ईमेल से support@ingredient-detective.com पर संपर्क करें।';

  @override
  String get common_ok => 'ठीक है';

  @override
  String get common_close => 'बंद करें';

  @override
  String get common_view => 'देखें';

  @override
  String get common_remove => 'हटाएँ';

  @override
  String get common_undo => 'वापस लाएँ';

  @override
  String get common_failed => 'बाद में फिर से प्रयास करें।';

  @override
  String get common_loadFailed => 'कृपया फिर से प्रयास करें।';

  @override
  String get home_feedback => 'सुझाव';

  @override
  String get home_duels => 'मुकाबले';

  @override
  String get home_duelTitle => 'जासूसों का मुकाबला';

  @override
  String get camera_unavailable => 'कैमरा उपलब्ध नहीं है।';

  @override
  String get camera_initFailure => 'कैमरे को शुरू नहीं कर सका।';

  @override
  String get camera_takeFailure => 'फोटो नहीं ले सकता।';

  @override
  String get camera_pickFailure => 'फोटो का चयन नहीं कर सका।';

  @override
  String get camera_frameMeal => 'पूरे भोजन को फ्रेम में फिट करें।';

  @override
  String get camera_frameLabel => 'फ्रेम में पूर्ण घटक सूची फिट करें।';

  @override
  String get camera_capture => 'फोटो लेना';

  @override
  String get camera_angle =>
      'ऊपर से अच्छी रोशनी में एक कोण पर पूरे प्लेट को फोटोग्राफ करें।';

  @override
  String get camera_center =>
      'संघटक सूची को केन्द्रित करें और सभी पाठ ध्यान में रखें।';

  @override
  String get camera_switch => 'कैमरा बदलें';

  @override
  String get camera_quotaLoading => 'दैनिक सीमा की जाँच...';

  @override
  String get camera_quick => 'त्वरित विश्लेषण';

  @override
  String get camera_meal => 'कैलोरी';

  @override
  String get camera_label => 'सामग्री';

  @override
  String get camera_question => 'कितनी कैलोरी हैं?';

  @override
  String get camera_selectLabel => 'लेबल की फ़ोटो चुनें';

  @override
  String get camera_nutrients =>
      'कैलोरी, प्रोटीन, वसा और कार्ब्स का अनुमान लगाने के लिए पूरी प्लेट की फ़ोटो लें।';

  @override
  String get camera_clearLabel => 'संपूर्ण घटक सूची की एक स्पष्ट छवि चुनें।';

  @override
  String get camera_selectPhoto => 'फ़ोटो चुनें';

  @override
  String get camera_takeMeal => 'खाने की फ़ोटो लें';

  @override
  String get camera_mealCost =>
      'भोजन पहचाने जाने पर एक विश्लेषण का उपयोग होगा।';

  @override
  String get camera_cardRule =>
      'मुकाबले के कार्ड सिर्फ़ फ़ोटो के विश्लेषण से बनाए जा सकते हैं।';

  @override
  String get meal_breakfast => 'नाश्ता';

  @override
  String get meal_lunch => 'दोपहर';

  @override
  String get meal_dinner => 'रात';

  @override
  String get meal_snack => 'स्नैक';

  @override
  String get meal_energy => 'कैलोरी';

  @override
  String get meal_carbs => 'कार्बोहाइड्रेट';

  @override
  String get meal_fat => 'वसा';

  @override
  String get meal_protein => 'प्रोटीन';

  @override
  String get meal_grams => 'g';

  @override
  String get meal_kcal => 'kcal';

  @override
  String get meal_unchanged => 'मूल भोजन के समान';

  @override
  String meal_more(Object amount) {
    return 'मूल भोजन से $amount अधिक';
  }

  @override
  String meal_less(Object amount) {
    return 'मूल भोजन से $amount कम';
  }

  @override
  String get meal_recheck => 'भोजन और भाग आकार की जाँच करें।';

  @override
  String meal_tip(Object food, Object nutrient) {
    return '$nutrient की मात्रा बदलने के लिए मुख्य स्रोत $food से शुरू करें।';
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
  String get meal_editTime => 'समय बदलें';

  @override
  String get meal_future => 'भविष्य में भोजन का समय नहीं हो सकता है।';

  @override
  String get meal_timeAuto =>
      'समय बदलने से भोजन के प्रकार का अद्यतन होता है। आप अभी भी इसे मैन्युअल रूप से चुन सकते हैं।';

  @override
  String get meal_time => 'खाने का समय';

  @override
  String get meal_prev => 'पिछला दिन';

  @override
  String get meal_next => 'अगला दिन';

  @override
  String meal_today(Object count) {
    return 'आज · भोजन की संख्या: $count';
  }

  @override
  String meal_day(Object count) {
    return 'दैनिक सेवन · भोजन की संख्या: $count';
  }

  @override
  String meal_estimate(Object value) {
    return '≈ $value kcal';
  }

  @override
  String meal_range(Object range) {
    return 'अनुमानित सीमा: $range kcal';
  }

  @override
  String get meal_selectionTime => 'फोटो समय अनुपलब्ध। चयन समय का उपयोग करना।';

  @override
  String get meal_photoTime => 'जब तक फोटो लिया गया था का उपयोग करना।';

  @override
  String get meal_badPhoto =>
      'फोटो नहीं पढ़ सकते। एक JPEG या PNG छवि का चयन करें।';

  @override
  String get meal_noFood =>
      'कोई भोजन नहीं पता चला। एक स्पष्ट भोजन फोटो आज़माएं।';

  @override
  String get meal_quota =>
      'दैनिक सीमा तक पहुंच गई। अधिक विश्लेषण के लिए कल या रीडीम पॉइंट आज़माएं।';

  @override
  String get meal_invalid =>
      'कोई विश्वसनीय अनुमान नहीं है। किसी अन्य कोण से एक तस्वीर लेने की कोशिश करें।';

  @override
  String get meal_failed =>
      'अनुपलब्ध आकलन करें। अपने कनेक्शन की जांच करें और फिर से प्रयास करें।';

  @override
  String get meal_confirm => 'भोजन की फ़ोटो की पुष्टि करें';

  @override
  String get meal_title => 'कैलोरी का अनुमान';

  @override
  String get meal_review => 'भोजन की कैलोरी का अनुमान लगाएँ';

  @override
  String get meal_uploadNotice =>
      'पुष्टि के बाद भोजन की फ़ोटो और वह स्वास्थ्य जानकारी जिसे साझा करने की आपने सहमति दी है, Qwen को भेजी जाएगी। हमारा सर्वर अनुमान सहेजता है, फ़ोटो नहीं। निजी जानकारी वाली फ़ोटो न भेजें।';

  @override
  String get meal_cost => 'भोजन पहचाने जाने पर एक विश्लेषण का उपयोग होगा।';

  @override
  String get meal_busy => 'खाद्य पदार्थ पहचाने जा रहे हैं…';

  @override
  String get meal_send => 'अपलोड कर अनुमान लगाएँ';

  @override
  String get meal_again => 'दोबारा अनुमान लगाएँ';

  @override
  String get meal_reselect => 'दूसरी फ़ोटो चुनें';

  @override
  String get meal_weight => 'खाई गई मात्रा';

  @override
  String get meal_weightHint => '0.1–10000 g';

  @override
  String get meal_unsaved => 'बदलाव सेव नहीं हुए';

  @override
  String get meal_discard => 'बदलाव हटाएँ';

  @override
  String meal_saved(Object date, Object type) {
    return '✓ $date · $type';
  }

  @override
  String get meal_advice => 'आहार सुझाव';

  @override
  String get meal_include => 'दिन के कुल में जोड़ें';

  @override
  String get meal_includeHint =>
      'वर्तमान भागों का उपयोग करके कैलोरी और पोषक तत्वों की गणना करें।';

  @override
  String get meal_excludeHint => 'इसे कुल मिलाकर बिना अनुमान को बचाओ।';

  @override
  String get meal_scale => 'उनके मूल भागों से शेष खाद्य पदार्थ स्केल';

  @override
  String get meal_half => 'आधा';

  @override
  String get meal_one => 'एक हिस्सा';

  @override
  String get meal_two => 'दोगुना';

  @override
  String get meal_items => 'भोजन का विवरण';

  @override
  String get meal_edit => 'वज़न बदलने के लिए खाने की वस्तु पर टैप करें।';

  @override
  String get meal_autoSave =>
      'वज़न बदलने के लिए किसी वस्तु पर टैप करें। बदलाव अपने आप सहेजे जाएँगे और कोई अतिरिक्त विश्लेषण नहीं कटेगा।';

  @override
  String get meal_saveFailed =>
      'सहेजा नहीं जा सका। दोबारा प्रयास करने के लिए टैप करें।';

  @override
  String get meal_restore => 'मूल भोजन बहाल करें';

  @override
  String get meal_editWeight => 'वज़न बदलें';

  @override
  String meal_removed(Object food) {
    return 'हटा दिया गया $food';
  }

  @override
  String get meal_disclaimer =>
      'फोटो सटीक भाग, तेल या सॉस नहीं दिखा सकते हैं। कैलोरी और पोषक तत्व अनुमान हैं, चिकित्सा सलाह नहीं है।';

  @override
  String get meal_back => 'इतिहास पर लौटें';

  @override
  String get meal_new => 'दूसरी फ़ोटो';

  @override
  String get history_today => 'आज';

  @override
  String get history_daily => 'दिन के अनुसार';

  @override
  String get history_recent => 'हाल के';

  @override
  String get history_excluded => 'सेवन से छूट';

  @override
  String history_counted(Object value) {
    return '✓ ≈ $value kcal';
  }

  @override
  String history_moved(Object date) {
    return '$date तक चला गया';
  }

  @override
  String get history_emptyDay => 'इस दिन के लिए कोई मेलिंग रिकॉर्ड नहीं';

  @override
  String get duel_alreadyMinted => 'इस विश्लेषण में पहले से ही एक कार्ड है।';

  @override
  String get duel_unverifiedError =>
      'मैनुअल प्रविष्टियों से कार्ड सूचीबद्ध नहीं किया जा सकता है।';

  @override
  String get duel_full =>
      'कोई मुफ्त स्लॉट नहीं। एक स्लॉट के लिए एक कार्ड या रिडीम पॉइंट वापस ले लें।';

  @override
  String get duel_alreadyListed => 'यह कार्ड पहले से ही बाजार में है।';

  @override
  String get duel_usedError => 'यह कार्ड पहले से ही लड़ चुका है।';

  @override
  String get duel_defendedError =>
      'इस कार्ड को पहले ही चुनौती दी गई है और इसे फिर से सूचीबद्ध नहीं किया जा सकता है।';

  @override
  String get duel_limit =>
      'आज के मुकाबले खत्म हो गए हैं। कल फिर कोशिश करें या अंक भुनाएँ।';

  @override
  String get duel_own => 'आप अपने कार्ड को चुनौती नहीं दे सकते।';

  @override
  String get duel_insufficient => 'अंक कम हैं';

  @override
  String get duel_maxError => 'अधिकतम स्तर तक पहुंच गया।';

  @override
  String get duel_closed => 'बंद लिस्टिंग। एक और कार्ड की कोशिश करो।';

  @override
  String get duel_missing => 'इस कार्ड के लिए कोई सामग्री उपलब्ध नहीं है।';

  @override
  String get duel_points => 'जासूसी अंक';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return 'जीत $wins · हार $losses · बराबरी $draws';
  }

  @override
  String get duel_redeem => 'भुनाएँ';

  @override
  String get duel_analyses => 'आज के विश्लेषण';

  @override
  String get duel_today => 'आज के मुकाबले';

  @override
  String get duel_slots => 'बाज़ार में जगह';

  @override
  String get duel_cards => 'मेरे कार्ड';

  @override
  String get duel_market => 'बाज़ार';

  @override
  String get duel_reports => 'नतीजे';

  @override
  String get duel_empty => 'अभी कोई कार्ड नहीं';

  @override
  String get duel_emptyHint =>
      'लेबल की फ़ोटो चुनें › विश्लेषण शुरू करें › कार्ड बनाएँ';

  @override
  String get duel_listed => 'सूची में';

  @override
  String get duel_unverified => 'केवल संग्रह';

  @override
  String get duel_challenged => 'पहले से ही चुनौती दी';

  @override
  String get duel_list => 'बाज़ार में रखें';

  @override
  String get duel_listings => 'मेरे ऑफ़र';

  @override
  String get duel_keep => 'एक विजेता रक्षक बाजार पर रहता है।';

  @override
  String get duel_flipHint =>
      'कार्ड पलटने तक सिर्फ़ उनका पिछला हिस्सा दिखता है।';

  @override
  String get duel_marketEmpty => 'कोई कार्ड उपलब्ध नहीं';

  @override
  String get duel_wait =>
      'एक कार्ड की सूची और अन्य जासूसों को चुनौती देने के लिए प्रतीक्षा करें।';

  @override
  String duel_challenges(Object count) {
    return 'चुनौतियां: $count';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return 'सामग्री $ingredients · योजक $additives';
  }

  @override
  String get duel_yours => 'आपकी सूची';

  @override
  String get duel_withdraw => 'हटाएँ';

  @override
  String get duel_challenge => 'चुनौती';

  @override
  String get duel_noResults => 'अभी कोई नतीजा नहीं';

  @override
  String get duel_start =>
      'बाजार से एक कार्ड चुनें, परिणाम देखने के लिए स्वास्थ्य या हानि और फ्लिप की तुलना करें।';

  @override
  String get duel_drawShort => 'बराबरी';

  @override
  String get duel_win => 'जीत';

  @override
  String get duel_loss => 'हार';

  @override
  String get duel_attacked => 'मेरा हमला';

  @override
  String get duel_defended => 'मेरा बचाव';

  @override
  String get duel_health => 'सेहत';

  @override
  String get duel_harm => 'नुकसान';

  @override
  String duel_earned(Object points) {
    return '+$points अंक';
  }

  @override
  String get duel_listQuestion => 'बाज़ार में रखें?';

  @override
  String duel_listConfirm(Object card) {
    return 'बाज़ार में $card का केवल पिछला भाग दिखेगा। जीत पर कार्ड रहेगा, हार या बराबरी पर हटेगा। अधिकतम 3 चुनौतियाँ।';
  }

  @override
  String get duel_publish => 'बाज़ार में रखें';

  @override
  String get duel_waiting => 'सूचीबद्ध और एक चुनौती के लिए इंतजार कर रहा है।';

  @override
  String get duel_listFailed =>
      'कार्ड को सूचीबद्ध नहीं किया जा सकता है। फिर से कोशिश करें।';

  @override
  String get duel_withdrawn => 'वापस लेने की सूची।';

  @override
  String get duel_withdrawFailed =>
      'कार्ड वापस नहीं ले सकता। फिर से कोशिश करें।';

  @override
  String get duel_noVerified =>
      'खेलने के लिए कोई सत्यापित कार्ड उपलब्ध नहीं है।';

  @override
  String get duel_failed => 'चैलेंज विफल रहा। फिर से कोशिश करो।';

  @override
  String get duel_flip => 'कार्ड मुकाबला';

  @override
  String get duel_opponent => 'प्रतिद्वंद्वी';

  @override
  String get duel_select => 'अपना कार्ड चुनें';

  @override
  String get duel_dimension => 'स्कोर चुनें';

  @override
  String get duel_healthMode => 'सेहत';

  @override
  String get duel_harmMode => 'नुकसान';

  @override
  String get duel_higherHealth => 'ज़्यादा सेहत अंक जीतते हैं';

  @override
  String get duel_higherHarm => 'ज़्यादा नुकसान अंक जीतते हैं';

  @override
  String get duel_mine => 'मेरे अंक';

  @override
  String get duel_play => 'कार्ड पलटें · 1 मुकाबला';

  @override
  String get duel_rules =>
      'सर्वर का फ़ैसला आने तक विरोधी का कार्ड छिपा रहता है। हर कार्ड एक बार हमला कर सकता है। बचाव में जीतने पर कार्ड बाज़ार में रहता है।';

  @override
  String get duel_draw => 'बराबरी';

  @override
  String get duel_attackWin => 'चुनौती जीती';

  @override
  String get duel_defenseWin => 'बचाव सफल';

  @override
  String get duel_attackLoss => 'चुनौती हारी';

  @override
  String get duel_defenseLoss => 'बचाव विफल';

  @override
  String get duel_youAttack => 'आपका हमला';

  @override
  String get duel_theyAttack => 'उनका हमला';

  @override
  String get duel_youDefend => 'आपकी रक्षा';

  @override
  String get duel_theyDefend => 'उनकी रक्षा';

  @override
  String get duel_fixed =>
      'जब कार्ड बनाए जाते हैं तो स्कोर तय हो जाता है। सर्वर परिणाम का फैसला करता है।';

  @override
  String duel_redeemTitle(Object item) {
    return '$item के लिए अंक भुनाएँ?';
  }

  @override
  String duel_price(Object cost) {
    return '$cost अंक';
  }

  @override
  String get duel_accept => 'पुष्टि करें';

  @override
  String duel_redeemed(Object item) {
    return 'प्राप्त · $item';
  }

  @override
  String get duel_redeemFailed => 'एक्सचेंज विफल रहा। फिर से प्रयास करें।';

  @override
  String get duel_earnMore => 'और अंक पाने के लिए मुकाबले जीतें।';

  @override
  String get duel_expires =>
      'मुकाबलों से अंक कमाएँ। अंकों से मिले अतिरिक्त अवसर दिन के अंत तक मान्य हैं।';

  @override
  String get duel_max => 'अधिकतम';

  @override
  String get duel_pending => 'अंक भुनाए जा रहे हैं…';

  @override
  String get duel_ingredientCount => 'सामग्री';

  @override
  String get duel_additives => 'योजक';

  @override
  String get duel_highRisk => 'उच्च जोखिम';

  @override
  String get duel_caution => 'सावधानी';

  @override
  String get duel_verification => 'सत्यापन';

  @override
  String get duel_verified => 'सत्यापित';

  @override
  String get duel_collection => 'केवल संग्रह';

  @override
  String get duel_attack => 'हमला';

  @override
  String get duel_used => 'इस्तेमाल हुआ';

  @override
  String get duel_available => 'एक बार';

  @override
  String get duel_defense => 'बचाव';

  @override
  String get duel_canList => 'एक बार सूचीबद्ध किया जा सकता है';

  @override
  String get duel_ingredients => 'पूर्ण घटक सूची';

  @override
  String duel_frozen(Object version) {
    return 'कार्ड स्कोर निर्माण पर तय किए गए हैं (संस्करण $version)। नए नियम इस कार्ड को नहीं बदलेंगे।';
  }

  @override
  String get duel_legendary => 'दिग्गज';

  @override
  String get duel_epic => 'महाकाव्य';

  @override
  String get duel_rare => 'दुर्लभ';

  @override
  String get duel_common => 'सामान्य';

  @override
  String get duel_detective => 'जासूस';

  @override
  String get duel_reset => 'कल रीसेट होगा';

  @override
  String get duel_simple => 'बहुत कम सामग्री';

  @override
  String get duel_clean => 'कोई खास जोखिम नहीं';

  @override
  String get duel_reveal => 'स्कोर प्रकट करने के लिए फ्लिप करें।';

  @override
  String get duel_created => 'संग्रह में जोड़ा गया · मुकाबले › मेरे कार्ड';

  @override
  String get duel_manual =>
      'एक कार्ड बनाने के लिए मैनुअल इनपुट के बजाय एक तस्वीर का उपयोग करें।';

  @override
  String get duel_noData => 'इस विश्लेषण के लिए उपलब्ध कोई सामग्री नहीं है।';

  @override
  String get duel_mintFailed => 'कार्ड नहीं बना सकता। फिर से कोशिश करें।';

  @override
  String get duel_manualHint =>
      'मैनुअल प्रविष्टियाँ कार्ड नहीं बन सकती हैं। एक तस्वीर का विश्लेषण करें और परिणामों के नीचे एक कार्ड बनायें।';

  @override
  String get duel_added => 'संग्रह में जोड़ा गया';

  @override
  String get duel_create => 'इस विश्लेषण से कार्ड बनाएँ';

  @override
  String get duel_listHint => 'मुकाबले › मेरे कार्ड › बाज़ार में रखें';

  @override
  String get duel_canTrade => 'मुकाबले › बाज़ार में रखें';

  @override
  String get duel_cardHint =>
      'कार्ड इस स्कोर को रखता है। इसके पीछे केवल clues बाजार पर दिखाई देते हैं।';

  @override
  String get duel_mint => 'कार्ड बनाएँ';

  @override
  String get auth_invalid => 'गलत ईमेल या पासवर्ड।';

  @override
  String get auth_registered =>
      'पहले से ही पंजीकृत ईमेल करें इसके बजाय साइन इन करें।';

  @override
  String get auth_unavailable => 'सेवा अनुपलब्ध। बाद में फिर से प्रयास करें।';

  @override
  String get profile_version => 'वर्तमान संस्करण';

  @override
  String get profile_update => 'अद्यतन की जाँच करें';

  @override
  String get profile_appStore => 'ऐप स्टोर से एप्लिकेशन को अपडेट करें।';

  @override
  String get profile_upToDate => 'आपका ऐप अद्यतित है।';

  @override
  String get profile_checking => 'अद्यतन के लिए जाँच...';

  @override
  String get update_downloadError => 'डाउनलोड विफल';

  @override
  String get update_browser => 'इसके बजाय अपने ब्राउज़र में डाउनलोड पेज खोलें।';

  @override
  String get update_retry =>
      'डाउनलोड विफल रहा है। अपने कनेक्शन की जाँच करें और फिर से प्रयास करें।';

  @override
  String get update_open => 'ओपन डाउनलोड पेज';

  @override
  String get update_permission => 'स्थापना अनुमति की आवश्यकता';

  @override
  String get update_installHelp =>
      'इस एप्लिकेशन को सिस्टम सेटिंग्स में अद्यतन स्थापित करने और फिर से प्रयास करने की अनुमति दें।';

  @override
  String get update_busy => 'अद्यतन डाउनलोड करना';

  @override
  String get update_available => 'उपलब्ध अद्यतन करें';

  @override
  String get update_changes => 'इस अद्यतन में सुधार और बग फिक्स शामिल हैं।';

  @override
  String get update_distributor =>
      'Pgyer से यह अद्यतन वर्तमान संस्करण की जगह लेता है और आपका विश्लेषण इतिहास रखता है।';

  @override
  String get update_now => 'अब अपडेट करें';

  @override
  String get permission_camera => 'कैमरा एक्सेस की आवश्यकता';

  @override
  String get permission_photos => 'आवश्यक फोटो एक्सेस';

  @override
  String get permission_cameraPurpose =>
      'भोजन या सामग्री की सूची की फ़ोटो लेकर विश्लेषण करने के लिए कैमरे का उपयोग करें।';

  @override
  String get permission_photosPurpose =>
      'विश्लेषण के लिए भोजन या सामग्री की सूची की फ़ोटो चुनें।';

  @override
  String get permission_hint =>
      'इस ऐप को अपने डिवाइस सेटिंग्स में एक्सेस करने की अनुमति दें, फिर वापस लौटें और फिर कोशिश करें।';

  @override
  String get permission_closeApp => 'ऐप बंद करें';
}
