import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('es', 'MX'),
    Locale('fr'),
    Locale('fr', 'CA'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('ms'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'PT'),
    Locale('ru'),
    Locale('th'),
    Locale('tr'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @common_cancel.
  ///
  /// In zh, this message translates to:
  /// **'取消'**
  String get common_cancel;

  /// No description provided for @common_confirm.
  ///
  /// In zh, this message translates to:
  /// **'确认'**
  String get common_confirm;

  /// No description provided for @common_back.
  ///
  /// In zh, this message translates to:
  /// **'返回'**
  String get common_back;

  /// No description provided for @common_save.
  ///
  /// In zh, this message translates to:
  /// **'保存'**
  String get common_save;

  /// No description provided for @common_loading.
  ///
  /// In zh, this message translates to:
  /// **'加载中...'**
  String get common_loading;

  /// No description provided for @common_error.
  ///
  /// In zh, this message translates to:
  /// **'出错了'**
  String get common_error;

  /// No description provided for @common_retry.
  ///
  /// In zh, this message translates to:
  /// **'重试'**
  String get common_retry;

  /// No description provided for @home_title.
  ///
  /// In zh, this message translates to:
  /// **'配料侦探'**
  String get home_title;

  /// No description provided for @home_scanButton.
  ///
  /// In zh, this message translates to:
  /// **'这些配料都是什么意思？'**
  String get home_scanButton;

  /// No description provided for @home_inputButton.
  ///
  /// In zh, this message translates to:
  /// **'手动输入'**
  String get home_inputButton;

  /// No description provided for @profile_language.
  ///
  /// In zh, this message translates to:
  /// **'界面语言'**
  String get profile_language;

  /// No description provided for @profile_signOut.
  ///
  /// In zh, this message translates to:
  /// **'退出登录'**
  String get profile_signOut;

  /// No description provided for @profile_healthProfile.
  ///
  /// In zh, this message translates to:
  /// **'健康画像'**
  String get profile_healthProfile;

  /// No description provided for @profile_editProfile.
  ///
  /// In zh, this message translates to:
  /// **'编辑健康信息'**
  String get profile_editProfile;

  /// No description provided for @profile_subscription.
  ///
  /// In zh, this message translates to:
  /// **'会员订阅'**
  String get profile_subscription;

  /// No description provided for @profile_help.
  ///
  /// In zh, this message translates to:
  /// **'使用帮助'**
  String get profile_help;

  /// No description provided for @profile_privacyPolicy.
  ///
  /// In zh, this message translates to:
  /// **'隐私政策'**
  String get profile_privacyPolicy;

  /// No description provided for @profile_deleteAccount.
  ///
  /// In zh, this message translates to:
  /// **'注销账号'**
  String get profile_deleteAccount;

  /// No description provided for @analysis_score.
  ///
  /// In zh, this message translates to:
  /// **'配料健康度'**
  String get analysis_score;

  /// No description provided for @analysis_compliance.
  ///
  /// In zh, this message translates to:
  /// **'标签检查'**
  String get analysis_compliance;

  /// No description provided for @analysis_complianceNoObviousIssue.
  ///
  /// In zh, this message translates to:
  /// **'未发现明显问题'**
  String get analysis_complianceNoObviousIssue;

  /// No description provided for @analysis_complianceCheckLabel.
  ///
  /// In zh, this message translates to:
  /// **'建议核对标签'**
  String get analysis_complianceCheckLabel;

  /// No description provided for @analysis_complianceInsufficient.
  ///
  /// In zh, this message translates to:
  /// **'信息不足'**
  String get analysis_complianceInsufficient;

  /// No description provided for @analysis_scoreBasis.
  ///
  /// In zh, this message translates to:
  /// **'评分依据'**
  String get analysis_scoreBasis;

  /// No description provided for @analysis_scoreBasisHighRiskAdditive.
  ///
  /// In zh, this message translates to:
  /// **'高风险添加剂'**
  String get analysis_scoreBasisHighRiskAdditive;

  /// No description provided for @analysis_scoreBasisCautionAdditive.
  ///
  /// In zh, this message translates to:
  /// **'需注意的添加剂'**
  String get analysis_scoreBasisCautionAdditive;

  /// No description provided for @analysis_scoreBasisAdditiveCount.
  ///
  /// In zh, this message translates to:
  /// **'添加剂数量偏多'**
  String get analysis_scoreBasisAdditiveCount;

  /// No description provided for @analysis_scoreBasisSugarFirst.
  ///
  /// In zh, this message translates to:
  /// **'糖类排在前三位'**
  String get analysis_scoreBasisSugarFirst;

  /// No description provided for @analysis_scoreBasisSaltFirst.
  ///
  /// In zh, this message translates to:
  /// **'盐/钠排在前三位'**
  String get analysis_scoreBasisSaltFirst;

  /// No description provided for @analysis_scoreBasisFatFirst.
  ///
  /// In zh, this message translates to:
  /// **'油脂排在前三位'**
  String get analysis_scoreBasisFatFirst;

  /// No description provided for @analysis_scoreBasisUltraProcessed.
  ///
  /// In zh, this message translates to:
  /// **'香精、色素、增稠剂同时出现'**
  String get analysis_scoreBasisUltraProcessed;

  /// No description provided for @analysis_scoreBasisProcessingHigh.
  ///
  /// In zh, this message translates to:
  /// **'加工程度较高'**
  String get analysis_scoreBasisProcessingHigh;

  /// No description provided for @analysis_basisVerified.
  ///
  /// In zh, this message translates to:
  /// **'依据'**
  String get analysis_basisVerified;

  /// No description provided for @analysis_basisUnverified.
  ///
  /// In zh, this message translates to:
  /// **'模型判断'**
  String get analysis_basisUnverified;

  /// No description provided for @analysis_streamWaitingHeader.
  ///
  /// In zh, this message translates to:
  /// **'正在读取配料表…'**
  String get analysis_streamWaitingHeader;

  /// No description provided for @analysis_streamGenerating.
  ///
  /// In zh, this message translates to:
  /// **'正在逐条分析配料…'**
  String get analysis_streamGenerating;

  /// No description provided for @analysis_quotaRemaining.
  ///
  /// In zh, this message translates to:
  /// **'今日剩余 {count} 次'**
  String analysis_quotaRemaining(Object count);

  /// No description provided for @analysis_quotaExceeded.
  ///
  /// In zh, this message translates to:
  /// **'今日额度已用完，请明天再试'**
  String get analysis_quotaExceeded;

  /// No description provided for @analysis_rateLimited.
  ///
  /// In zh, this message translates to:
  /// **'操作过于频繁，请稍后再试'**
  String get analysis_rateLimited;

  /// No description provided for @analysis_cachedHint.
  ///
  /// In zh, this message translates to:
  /// **'相同配料表已分析过，本次直接复用结果'**
  String get analysis_cachedHint;

  /// No description provided for @analysis_retry.
  ///
  /// In zh, this message translates to:
  /// **'重新分析'**
  String get analysis_retry;

  /// No description provided for @analysis_errorGeneric.
  ///
  /// In zh, this message translates to:
  /// **'分析失败，请稍后重试'**
  String get analysis_errorGeneric;

  /// No description provided for @analysis_errorTimeout.
  ///
  /// In zh, this message translates to:
  /// **'分析超时，请重试'**
  String get analysis_errorTimeout;

  /// No description provided for @analysis_errorOutput.
  ///
  /// In zh, this message translates to:
  /// **'模型返回内容异常，请重试'**
  String get analysis_errorOutput;

  /// No description provided for @analysis_errorNoIngredients.
  ///
  /// In zh, this message translates to:
  /// **'没有识别到配料，请重新拍照或手动输入'**
  String get analysis_errorNoIngredients;

  /// No description provided for @analysis_errorImageTooLarge.
  ///
  /// In zh, this message translates to:
  /// **'图片太大或格式不支持，请压缩后重试'**
  String get analysis_errorImageTooLarge;

  /// No description provided for @analysis_warnings.
  ///
  /// In zh, this message translates to:
  /// **'注意事项'**
  String get analysis_warnings;

  /// No description provided for @analysis_overallAssessment.
  ///
  /// In zh, this message translates to:
  /// **'综合评估'**
  String get analysis_overallAssessment;

  /// No description provided for @analysis_personalizedAdvice.
  ///
  /// In zh, this message translates to:
  /// **'专属饮食建议'**
  String get analysis_personalizedAdvice;

  /// No description provided for @analysis_streamAdvice.
  ///
  /// In zh, this message translates to:
  /// **'正在整理饮食建议…'**
  String get analysis_streamAdvice;

  /// No description provided for @analysis_recommendations.
  ///
  /// In zh, this message translates to:
  /// **'建议'**
  String get analysis_recommendations;

  /// No description provided for @analysis_ingredients.
  ///
  /// In zh, this message translates to:
  /// **'配料分析'**
  String get analysis_ingredients;

  /// No description provided for @analysis_processing.
  ///
  /// In zh, this message translates to:
  /// **'加工度'**
  String get analysis_processing;

  /// No description provided for @error_sessionExpired.
  ///
  /// In zh, this message translates to:
  /// **'登录已失效，请重新登录后重试'**
  String get error_sessionExpired;

  /// No description provided for @error_ocrFailed.
  ///
  /// In zh, this message translates to:
  /// **'OCR 识别失败'**
  String get error_ocrFailed;

  /// No description provided for @error_analysisFailed.
  ///
  /// In zh, this message translates to:
  /// **'分析失败'**
  String get error_analysisFailed;

  /// No description provided for @error_networkError.
  ///
  /// In zh, this message translates to:
  /// **'网络连接失败，请检查网络后重试'**
  String get error_networkError;

  /// No description provided for @error_unknown.
  ///
  /// In zh, this message translates to:
  /// **'发生未知错误'**
  String get error_unknown;

  /// No description provided for @error_unauthorized.
  ///
  /// In zh, this message translates to:
  /// **'当前账号暂无权限执行该操作'**
  String get error_unauthorized;

  /// No description provided for @error_fetchHistoryFailed.
  ///
  /// In zh, this message translates to:
  /// **'加载历史记录失败'**
  String get error_fetchHistoryFailed;

  /// No description provided for @error_deleteFailed.
  ///
  /// In zh, this message translates to:
  /// **'删除失败'**
  String get error_deleteFailed;

  /// No description provided for @error_accountDeleteFailed.
  ///
  /// In zh, this message translates to:
  /// **'注销账号失败'**
  String get error_accountDeleteFailed;

  /// No description provided for @error_subscriptionFailed.
  ///
  /// In zh, this message translates to:
  /// **'获取订阅状态失败'**
  String get error_subscriptionFailed;

  /// No description provided for @error_syncSubscriptionFailed.
  ///
  /// In zh, this message translates to:
  /// **'同步订阅状态失败'**
  String get error_syncSubscriptionFailed;

  /// No description provided for @error_notConfigured.
  ///
  /// In zh, this message translates to:
  /// **'BACKEND_API_URL 未配置'**
  String get error_notConfigured;

  /// No description provided for @error_analysisResultFailed.
  ///
  /// In zh, this message translates to:
  /// **'获取分析结果失败'**
  String get error_analysisResultFailed;

  /// No description provided for @home_startAnalysis.
  ///
  /// In zh, this message translates to:
  /// **'开始分析'**
  String get home_startAnalysis;

  /// No description provided for @home_history.
  ///
  /// In zh, this message translates to:
  /// **'历史记录'**
  String get home_history;

  /// No description provided for @home_profile.
  ///
  /// In zh, this message translates to:
  /// **'我的'**
  String get home_profile;

  /// No description provided for @home_tagline.
  ///
  /// In zh, this message translates to:
  /// **'识别配料，给出健康判断'**
  String get home_tagline;

  /// No description provided for @home_permissionTest.
  ///
  /// In zh, this message translates to:
  /// **'权限测试'**
  String get home_permissionTest;

  /// No description provided for @home_analysisTab.
  ///
  /// In zh, this message translates to:
  /// **'分析'**
  String get home_analysisTab;

  /// No description provided for @home_historyTab.
  ///
  /// In zh, this message translates to:
  /// **'历史'**
  String get home_historyTab;

  /// No description provided for @guest_trial.
  ///
  /// In zh, this message translates to:
  /// **'游客可免费分析 1 次，结果不保存'**
  String get guest_trial;

  /// No description provided for @guest_mealUpload.
  ///
  /// In zh, this message translates to:
  /// **'确认后，餐食照片会发送给通义千问。请避免上传含有个人信息的照片。'**
  String get guest_mealUpload;

  /// No description provided for @camera_loginPrompt.
  ///
  /// In zh, this message translates to:
  /// **'体验已用完，登录后可继续分析'**
  String get camera_loginPrompt;

  /// No description provided for @camera_loginRegister.
  ///
  /// In zh, this message translates to:
  /// **'登录/注册'**
  String get camera_loginRegister;

  /// No description provided for @camera_proExclusive.
  ///
  /// In zh, this message translates to:
  /// **'Pro 会员专享'**
  String get camera_proExclusive;

  /// No description provided for @camera_proDescription.
  ///
  /// In zh, this message translates to:
  /// **'配料分析功能仅对 Pro 会员开放，包括拍照分析、相册上传和手动输入配料。你仍然可以继续使用历史记录、个人资料等其他功能。'**
  String get camera_proDescription;

  /// No description provided for @camera_later.
  ///
  /// In zh, this message translates to:
  /// **'稍后再说'**
  String get camera_later;

  /// No description provided for @camera_upgradePro.
  ///
  /// In zh, this message translates to:
  /// **'升级 Pro'**
  String get camera_upgradePro;

  /// No description provided for @camera_cropTitle.
  ///
  /// In zh, this message translates to:
  /// **'框选配料表区域'**
  String get camera_cropTitle;

  /// No description provided for @camera_confirm.
  ///
  /// In zh, this message translates to:
  /// **'确定'**
  String get camera_confirm;

  /// No description provided for @camera_ocrFailedMessage.
  ///
  /// In zh, this message translates to:
  /// **'这张图片没有成功识别出配料文字。你可以重新拍清晰一点的配料表，或直接手动输入配料继续分析。'**
  String get camera_ocrFailedMessage;

  /// No description provided for @camera_ocrError.
  ///
  /// In zh, this message translates to:
  /// **'OCR 识别失败'**
  String get camera_ocrError;

  /// No description provided for @camera_manualInputError.
  ///
  /// In zh, this message translates to:
  /// **'请输入至少一项配料'**
  String get camera_manualInputError;

  /// No description provided for @camera_manualInputTitle.
  ///
  /// In zh, this message translates to:
  /// **'手动输入配料'**
  String get camera_manualInputTitle;

  /// No description provided for @camera_imagePrefix.
  ///
  /// In zh, this message translates to:
  /// **'图片: '**
  String get camera_imagePrefix;

  /// No description provided for @camera_productName.
  ///
  /// In zh, this message translates to:
  /// **'产品名（可选）'**
  String get camera_productName;

  /// No description provided for @camera_ingredientsLabel.
  ///
  /// In zh, this message translates to:
  /// **'配料内容'**
  String get camera_ingredientsLabel;

  /// No description provided for @camera_ingredientsHint.
  ///
  /// In zh, this message translates to:
  /// **'例如：小麦粉，白砂糖，植物油，食盐，香精'**
  String get camera_ingredientsHint;

  /// No description provided for @camera_continueAnalysis.
  ///
  /// In zh, this message translates to:
  /// **'继续分析'**
  String get camera_continueAnalysis;

  /// No description provided for @camera_error.
  ///
  /// In zh, this message translates to:
  /// **'错误'**
  String get camera_error;

  /// No description provided for @camera_preparing.
  ///
  /// In zh, this message translates to:
  /// **'正在准备分析'**
  String get camera_preparing;

  /// No description provided for @camera_whatYouGet.
  ///
  /// In zh, this message translates to:
  /// **'你会得到什么'**
  String get camera_whatYouGet;

  /// No description provided for @camera_healthScoreTitle.
  ///
  /// In zh, this message translates to:
  /// **'健康评分与总体判断'**
  String get camera_healthScoreTitle;

  /// No description provided for @camera_healthScoreDesc.
  ///
  /// In zh, this message translates to:
  /// **'先看这款食品值不值得继续了解，再决定买不买。'**
  String get camera_healthScoreDesc;

  /// No description provided for @camera_ingredientAnalysisTitle.
  ///
  /// In zh, this message translates to:
  /// **'逐项配料作用分析'**
  String get camera_ingredientAnalysisTitle;

  /// No description provided for @camera_ingredientAnalysisDesc.
  ///
  /// In zh, this message translates to:
  /// **'不是只把名字识别出来，而是解释每个配料的实际意义。'**
  String get camera_ingredientAnalysisDesc;

  /// No description provided for @camera_healthReminderTitle.
  ///
  /// In zh, this message translates to:
  /// **'结合健康信息的提醒'**
  String get camera_healthReminderTitle;

  /// No description provided for @camera_healthReminderDesc.
  ///
  /// In zh, this message translates to:
  /// **'对控糖、减脂或慢病管理用户，提示会更有针对性。'**
  String get camera_healthReminderDesc;

  /// No description provided for @camera_proActive.
  ///
  /// In zh, this message translates to:
  /// **'Pro 已开通，拍照和文本分析已解锁'**
  String get camera_proActive;

  /// No description provided for @camera_proLocked.
  ///
  /// In zh, this message translates to:
  /// **'当前账号未开通 Pro，分析入口已锁定'**
  String get camera_proLocked;

  /// No description provided for @camera_upgrade.
  ///
  /// In zh, this message translates to:
  /// **'升级'**
  String get camera_upgrade;

  /// No description provided for @camera_takePhotoDesc.
  ///
  /// In zh, this message translates to:
  /// **'拍下配料表，了解每种配料的作用和需要留意的地方'**
  String get camera_takePhotoDesc;

  /// No description provided for @camera_recommended.
  ///
  /// In zh, this message translates to:
  /// **'拍摄配料表'**
  String get camera_recommended;

  /// No description provided for @camera_fromGallery.
  ///
  /// In zh, this message translates to:
  /// **'从相册选择'**
  String get camera_fromGallery;

  /// No description provided for @camera_galleryDesc.
  ///
  /// In zh, this message translates to:
  /// **'上传已有包装图片，继续完成识别和分析'**
  String get camera_galleryDesc;

  /// No description provided for @camera_manualInputDesc.
  ///
  /// In zh, this message translates to:
  /// **'你可以直接手动输入商品名和配料文本，适合没有清晰图片时继续分析。'**
  String get camera_manualInputDesc;

  /// No description provided for @camera_manualInputButton.
  ///
  /// In zh, this message translates to:
  /// **'手动输入配料'**
  String get camera_manualInputButton;

  /// No description provided for @camera_photoTipsTitle.
  ///
  /// In zh, this message translates to:
  /// **'怎样拍得更准'**
  String get camera_photoTipsTitle;

  /// No description provided for @camera_mealTips.
  ///
  /// In zh, this message translates to:
  /// **'尽量拍全餐盘和食物，避免遮挡。多道菜可以一起拍，识别后逐项调整吃下的分量。'**
  String get camera_mealTips;

  /// No description provided for @camera_mealNote.
  ///
  /// In zh, this message translates to:
  /// **'照片难以判断用油量和隐藏配料，估算范围仅供参考。'**
  String get camera_mealNote;

  /// No description provided for @camera_packageTips.
  ///
  /// In zh, this message translates to:
  /// **'把包装袋铺平，镜头正对配料表，避开反光。拍全从“配料”到最后一项的文字。'**
  String get camera_packageTips;

  /// No description provided for @camera_packageNote.
  ///
  /// In zh, this message translates to:
  /// **'识别后可以核对和修改配料，再查看加工程度、标签提示和饮食建议。'**
  String get camera_packageNote;

  /// No description provided for @login_subtitleSignUp.
  ///
  /// In zh, this message translates to:
  /// **'创建账号后开始使用'**
  String get login_subtitleSignUp;

  /// No description provided for @login_subtitleSignIn.
  ///
  /// In zh, this message translates to:
  /// **'登录后可保存分析记录，随时回看'**
  String get login_subtitleSignIn;

  /// No description provided for @login_emailLogin.
  ///
  /// In zh, this message translates to:
  /// **'使用邮箱登录'**
  String get login_emailLogin;

  /// No description provided for @login_emailLabel.
  ///
  /// In zh, this message translates to:
  /// **'邮箱'**
  String get login_emailLabel;

  /// No description provided for @login_emailHint.
  ///
  /// In zh, this message translates to:
  /// **'name@example.com'**
  String get login_emailHint;

  /// No description provided for @login_emailRequired.
  ///
  /// In zh, this message translates to:
  /// **'请输入邮箱'**
  String get login_emailRequired;

  /// No description provided for @login_emailInvalid.
  ///
  /// In zh, this message translates to:
  /// **'请输入有效邮箱'**
  String get login_emailInvalid;

  /// No description provided for @login_passwordLabel.
  ///
  /// In zh, this message translates to:
  /// **'密码'**
  String get login_passwordLabel;

  /// No description provided for @login_passwordHint.
  ///
  /// In zh, this message translates to:
  /// **'至少 6 位'**
  String get login_passwordHint;

  /// No description provided for @login_passwordRequired.
  ///
  /// In zh, this message translates to:
  /// **'请输入密码'**
  String get login_passwordRequired;

  /// No description provided for @login_passwordMinLength.
  ///
  /// In zh, this message translates to:
  /// **'密码至少需要 6 位'**
  String get login_passwordMinLength;

  /// No description provided for @login_confirmPasswordLabel.
  ///
  /// In zh, this message translates to:
  /// **'确认密码'**
  String get login_confirmPasswordLabel;

  /// No description provided for @login_confirmPasswordHint.
  ///
  /// In zh, this message translates to:
  /// **'再次输入密码'**
  String get login_confirmPasswordHint;

  /// No description provided for @login_confirmPasswordRequired.
  ///
  /// In zh, this message translates to:
  /// **'请再次输入密码'**
  String get login_confirmPasswordRequired;

  /// No description provided for @login_passwordsNotMatch.
  ///
  /// In zh, this message translates to:
  /// **'两次输入的密码不一致'**
  String get login_passwordsNotMatch;

  /// No description provided for @login_forgotPassword.
  ///
  /// In zh, this message translates to:
  /// **'忘记密码？'**
  String get login_forgotPassword;

  /// No description provided for @login_forgotPasswordTitle.
  ///
  /// In zh, this message translates to:
  /// **'找回密码'**
  String get login_forgotPasswordTitle;

  /// No description provided for @login_forgotPasswordLabel.
  ///
  /// In zh, this message translates to:
  /// **'邮箱'**
  String get login_forgotPasswordLabel;

  /// No description provided for @login_forgotPasswordHint.
  ///
  /// In zh, this message translates to:
  /// **'输入你的注册邮箱'**
  String get login_forgotPasswordHint;

  /// No description provided for @login_forgotPasswordSend.
  ///
  /// In zh, this message translates to:
  /// **'发送重置邮件'**
  String get login_forgotPasswordSend;

  /// No description provided for @login_forgotPasswordInvalidEmail.
  ///
  /// In zh, this message translates to:
  /// **'请输入有效的邮箱地址'**
  String get login_forgotPasswordInvalidEmail;

  /// No description provided for @login_signUpButton.
  ///
  /// In zh, this message translates to:
  /// **'创建账号'**
  String get login_signUpButton;

  /// No description provided for @login_signInButton.
  ///
  /// In zh, this message translates to:
  /// **'登录并进入应用'**
  String get login_signInButton;

  /// No description provided for @login_toggleSignUp.
  ///
  /// In zh, this message translates to:
  /// **'没有账号？去注册'**
  String get login_toggleSignUp;

  /// No description provided for @login_toggleSignIn.
  ///
  /// In zh, this message translates to:
  /// **'已有账号？去登录'**
  String get login_toggleSignIn;

  /// No description provided for @login_agreementSignUp.
  ///
  /// In zh, this message translates to:
  /// **'注册即表示你已阅读并同意'**
  String get login_agreementSignUp;

  /// No description provided for @login_agreementSignIn.
  ///
  /// In zh, this message translates to:
  /// **'继续登录即表示你已阅读并同意'**
  String get login_agreementSignIn;

  /// No description provided for @login_termsOfService.
  ///
  /// In zh, this message translates to:
  /// **'《用户协议》'**
  String get login_termsOfService;

  /// No description provided for @login_privacyPolicy.
  ///
  /// In zh, this message translates to:
  /// **'《隐私政策》'**
  String get login_privacyPolicy;

  /// No description provided for @login_and.
  ///
  /// In zh, this message translates to:
  /// **'与'**
  String get login_and;

  /// No description provided for @login_icp.
  ///
  /// In zh, this message translates to:
  /// **'鲁ICP备2026019011号-2A'**
  String get login_icp;

  /// No description provided for @login_googleFailed.
  ///
  /// In zh, this message translates to:
  /// **'Google 登录未成功，请重试'**
  String get login_googleFailed;

  /// No description provided for @login_appleFailed.
  ///
  /// In zh, this message translates to:
  /// **'Apple 登录未成功，请重试'**
  String get login_appleFailed;

  /// No description provided for @analysis_scoreExcellent.
  ///
  /// In zh, this message translates to:
  /// **'优秀'**
  String get analysis_scoreExcellent;

  /// No description provided for @analysis_scoreGood.
  ///
  /// In zh, this message translates to:
  /// **'良好'**
  String get analysis_scoreGood;

  /// No description provided for @analysis_scoreFair.
  ///
  /// In zh, this message translates to:
  /// **'一般'**
  String get analysis_scoreFair;

  /// No description provided for @analysis_scorePoor.
  ///
  /// In zh, this message translates to:
  /// **'关注'**
  String get analysis_scorePoor;

  /// No description provided for @analysis_processingLight.
  ///
  /// In zh, this message translates to:
  /// **'轻度加工'**
  String get analysis_processingLight;

  /// No description provided for @analysis_processingMedium.
  ///
  /// In zh, this message translates to:
  /// **'中度加工'**
  String get analysis_processingMedium;

  /// No description provided for @analysis_processingHigh.
  ///
  /// In zh, this message translates to:
  /// **'高度加工'**
  String get analysis_processingHigh;

  /// No description provided for @analysis_processingUnknown.
  ///
  /// In zh, this message translates to:
  /// **'未知'**
  String get analysis_processingUnknown;

  /// No description provided for @analysis_ingredientHigh.
  ///
  /// In zh, this message translates to:
  /// **'高风险'**
  String get analysis_ingredientHigh;

  /// No description provided for @analysis_ingredientSafe.
  ///
  /// In zh, this message translates to:
  /// **'安全'**
  String get analysis_ingredientSafe;

  /// No description provided for @analysis_ingredientCaution.
  ///
  /// In zh, this message translates to:
  /// **'需关注'**
  String get analysis_ingredientCaution;

  /// No description provided for @analysis_ingredientAdditive.
  ///
  /// In zh, this message translates to:
  /// **'添加剂'**
  String get analysis_ingredientAdditive;

  /// No description provided for @analysis_ingredientNormal.
  ///
  /// In zh, this message translates to:
  /// **'常规'**
  String get analysis_ingredientNormal;

  /// No description provided for @analysis_unknownFood.
  ///
  /// In zh, this message translates to:
  /// **'未知食品'**
  String get analysis_unknownFood;

  /// No description provided for @analysis_pendingModel.
  ///
  /// In zh, this message translates to:
  /// **'待模型返回'**
  String get analysis_pendingModel;

  /// No description provided for @analysis_processingLabel.
  ///
  /// In zh, this message translates to:
  /// **'加工 '**
  String get analysis_processingLabel;

  /// No description provided for @analysis_resultTitle.
  ///
  /// In zh, this message translates to:
  /// **'分析结果'**
  String get analysis_resultTitle;

  /// No description provided for @analysis_ingredientSection.
  ///
  /// In zh, this message translates to:
  /// **'配料信息'**
  String get analysis_ingredientSection;

  /// No description provided for @analysis_fieldFunction.
  ///
  /// In zh, this message translates to:
  /// **'作用分析'**
  String get analysis_fieldFunction;

  /// No description provided for @analysis_fieldNutrition.
  ///
  /// In zh, this message translates to:
  /// **'营养价值'**
  String get analysis_fieldNutrition;

  /// No description provided for @analysis_fieldComplianceProcessing.
  ///
  /// In zh, this message translates to:
  /// **'合规/加工'**
  String get analysis_fieldComplianceProcessing;

  /// No description provided for @analysis_fieldRisk.
  ///
  /// In zh, this message translates to:
  /// **'风险提示'**
  String get analysis_fieldRisk;

  /// No description provided for @analysis_fieldAdvice.
  ///
  /// In zh, this message translates to:
  /// **'建议'**
  String get analysis_fieldAdvice;

  /// No description provided for @analysis_expandAll.
  ///
  /// In zh, this message translates to:
  /// **'展开全部配料'**
  String get analysis_expandAll;

  /// No description provided for @analysis_collapseAll.
  ///
  /// In zh, this message translates to:
  /// **'收起配料明细'**
  String get analysis_collapseAll;

  /// No description provided for @analysis_itemsRemaining.
  ///
  /// In zh, this message translates to:
  /// **'{count} 项配料未展开'**
  String analysis_itemsRemaining(Object count);

  /// No description provided for @analysis_generatingDetails.
  ///
  /// In zh, this message translates to:
  /// **'详细配料分析生成中，请稍候刷新。'**
  String get analysis_generatingDetails;

  /// No description provided for @analysis_noDetails.
  ///
  /// In zh, this message translates to:
  /// **'暂未返回详细配料明细。'**
  String get analysis_noDetails;

  /// No description provided for @analysis_detailFailed.
  ///
  /// In zh, this message translates to:
  /// **'详细分析生成失败'**
  String get analysis_detailFailed;

  /// No description provided for @analysis_detailGenerating.
  ///
  /// In zh, this message translates to:
  /// **'正在补充详细配料分析'**
  String get analysis_detailGenerating;

  /// No description provided for @analysis_detailError.
  ///
  /// In zh, this message translates to:
  /// **'详细结果刷新异常'**
  String get analysis_detailError;

  /// No description provided for @analysis_detailFailedMessage.
  ///
  /// In zh, this message translates to:
  /// **'模型没有返回可用的结构化结果，请重新发起分析。'**
  String get analysis_detailFailedMessage;

  /// No description provided for @analysis_detailGeneratingMessage.
  ///
  /// In zh, this message translates to:
  /// **'系统已经返回初步结论，正在继续补全每个配料的作用分析。你可以停留在此页等待，也可以手动刷新。'**
  String get analysis_detailGeneratingMessage;

  /// No description provided for @analysis_detailErrorMessage.
  ///
  /// In zh, this message translates to:
  /// **'最近一次刷新没有成功，但不会影响已展示的结果。可以稍后再次刷新。'**
  String get analysis_detailErrorMessage;

  /// No description provided for @analysis_generating.
  ///
  /// In zh, this message translates to:
  /// **'生成中'**
  String get analysis_generating;

  /// No description provided for @analysis_refetch.
  ///
  /// In zh, this message translates to:
  /// **'重新获取结果'**
  String get analysis_refetch;

  /// No description provided for @analysis_refreshDetails.
  ///
  /// In zh, this message translates to:
  /// **'刷新详细结果'**
  String get analysis_refreshDetails;

  /// No description provided for @analysis_extraInfo.
  ///
  /// In zh, this message translates to:
  /// **'补充说明'**
  String get analysis_extraInfo;

  /// No description provided for @analysis_extraDesc.
  ///
  /// In zh, this message translates to:
  /// **'这里展示额外的宣称分析与结果刷新状态。'**
  String get analysis_extraDesc;

  /// No description provided for @analysis_disclaimer.
  ///
  /// In zh, this message translates to:
  /// **'免责声明'**
  String get analysis_disclaimer;

  /// No description provided for @analysis_disclaimerContent.
  ///
  /// In zh, this message translates to:
  /// **'本分析由 AI 模型根据配料表与公开资料生成，仅供参考，不构成医疗或法律建议。\n食品添加剂信息参考《GB 2760-2024 食品添加剂使用标准》及公开资料。\n是否合规以监管部门和产品标签为准。\n如有特殊健康状况，请咨询专业医生或营养师。'**
  String get analysis_disclaimerContent;

  /// No description provided for @analysis_reportClaimTitle.
  ///
  /// In zh, this message translates to:
  /// **'宣称分析'**
  String get analysis_reportClaimTitle;

  /// No description provided for @analysis_reportPollTitle.
  ///
  /// In zh, this message translates to:
  /// **'轮询状态'**
  String get analysis_reportPollTitle;

  /// No description provided for @analysis_reportPollError.
  ///
  /// In zh, this message translates to:
  /// **'最近一次刷新错误'**
  String get analysis_reportPollError;

  /// No description provided for @analysis_reportDetailTitle.
  ///
  /// In zh, this message translates to:
  /// **'详细分析状态'**
  String get analysis_reportDetailTitle;

  /// No description provided for @analysis_reportDetailError.
  ///
  /// In zh, this message translates to:
  /// **'详细配料分析失败'**
  String get analysis_reportDetailError;

  /// No description provided for @analysis_labelCompliance.
  ///
  /// In zh, this message translates to:
  /// **'合规'**
  String get analysis_labelCompliance;

  /// No description provided for @analysis_labelProcessing.
  ///
  /// In zh, this message translates to:
  /// **'加工'**
  String get analysis_labelProcessing;

  /// No description provided for @history_sourceImage.
  ///
  /// In zh, this message translates to:
  /// **'图片识别'**
  String get history_sourceImage;

  /// No description provided for @history_sourceManual.
  ///
  /// In zh, this message translates to:
  /// **'手动输入'**
  String get history_sourceManual;

  /// No description provided for @history_sourceDefault.
  ///
  /// In zh, this message translates to:
  /// **'配料分析'**
  String get history_sourceDefault;

  /// No description provided for @history_all.
  ///
  /// In zh, this message translates to:
  /// **'全部'**
  String get history_all;

  /// No description provided for @history_meals.
  ///
  /// In zh, this message translates to:
  /// **'热量估算'**
  String get history_meals;

  /// No description provided for @history_adjusted.
  ///
  /// In zh, this message translates to:
  /// **'已调整分量'**
  String get history_adjusted;

  /// No description provided for @history_title.
  ///
  /// In zh, this message translates to:
  /// **'分析历史'**
  String get history_title;

  /// No description provided for @history_description.
  ///
  /// In zh, this message translates to:
  /// **'点击回看详情，下拉刷新，左滑删除。'**
  String get history_description;

  /// No description provided for @history_metricTotal.
  ///
  /// In zh, this message translates to:
  /// **'累计 {count} 条'**
  String history_metricTotal(Object count);

  /// No description provided for @history_metricHealthy.
  ///
  /// In zh, this message translates to:
  /// **'较优 {count} 条'**
  String history_metricHealthy(Object count);

  /// No description provided for @history_metricAttention.
  ///
  /// In zh, this message translates to:
  /// **'需关注 {count} 条'**
  String history_metricAttention(Object count);

  /// No description provided for @history_emptyTitle.
  ///
  /// In zh, this message translates to:
  /// **'还没有分析历史'**
  String get history_emptyTitle;

  /// No description provided for @history_emptyDesc.
  ///
  /// In zh, this message translates to:
  /// **'拍下餐食或包装配料表，分析成功后会自动保存。'**
  String get history_emptyDesc;

  /// No description provided for @history_deleteTitle.
  ///
  /// In zh, this message translates to:
  /// **'确认删除'**
  String get history_deleteTitle;

  /// No description provided for @history_deleteContent.
  ///
  /// In zh, this message translates to:
  /// **'确定要删除这条分析记录吗？'**
  String get history_deleteContent;

  /// No description provided for @history_delete.
  ///
  /// In zh, this message translates to:
  /// **'删除'**
  String get history_delete;

  /// No description provided for @history_deleteSuccess.
  ///
  /// In zh, this message translates to:
  /// **'删除成功'**
  String get history_deleteSuccess;

  /// No description provided for @history_unnamedProduct.
  ///
  /// In zh, this message translates to:
  /// **'未命名商品'**
  String get history_unnamedProduct;

  /// No description provided for @history_ingredientCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 项配料'**
  String history_ingredientCount(Object count);

  /// No description provided for @duel_loginPrompt.
  ///
  /// In zh, this message translates to:
  /// **'登录后参与侦探对决'**
  String get duel_loginPrompt;

  /// No description provided for @duel_loginDesc.
  ///
  /// In zh, this message translates to:
  /// **'收集侦探卡牌，挑战其他侦探，随时查看对决战报。'**
  String get duel_loginDesc;

  /// No description provided for @camera_ocrUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'暂时无法识别包装文字，请稍后重试或手动输入配料。'**
  String get camera_ocrUnavailable;

  /// No description provided for @history_loginPrompt.
  ///
  /// In zh, this message translates to:
  /// **'登录后查看分析历史'**
  String get history_loginPrompt;

  /// No description provided for @history_loginDesc.
  ///
  /// In zh, this message translates to:
  /// **'登录后可回看热量估算、调整餐食分量和查看配料分析。'**
  String get history_loginDesc;

  /// No description provided for @history_loginButton.
  ///
  /// In zh, this message translates to:
  /// **'登录 / 注册'**
  String get history_loginButton;

  /// No description provided for @history_syncing.
  ///
  /// In zh, this message translates to:
  /// **'正在同步历史记录'**
  String get history_syncing;

  /// No description provided for @history_previewIngredients.
  ///
  /// In zh, this message translates to:
  /// **'识别到 {count} 项配料，查看详情了解逐项分析。'**
  String history_previewIngredients(Object count);

  /// No description provided for @history_previewDefault.
  ///
  /// In zh, this message translates to:
  /// **'查看这次分析的完整配料解释与个性化提醒。'**
  String get history_previewDefault;

  /// No description provided for @subscription_purchaseCancelled.
  ///
  /// In zh, this message translates to:
  /// **'购买已取消'**
  String get subscription_purchaseCancelled;

  /// No description provided for @subscription_purchaseFailed.
  ///
  /// In zh, this message translates to:
  /// **'购买失败，请稍后重试'**
  String get subscription_purchaseFailed;

  /// No description provided for @subscription_purchaseError.
  ///
  /// In zh, this message translates to:
  /// **'购买失败'**
  String get subscription_purchaseError;

  /// No description provided for @subscription_restoreSuccess.
  ///
  /// In zh, this message translates to:
  /// **'购买已恢复'**
  String get subscription_restoreSuccess;

  /// No description provided for @subscription_restoreNotFound.
  ///
  /// In zh, this message translates to:
  /// **'没有找到可恢复的购买记录'**
  String get subscription_restoreNotFound;

  /// No description provided for @subscription_restoreFailed.
  ///
  /// In zh, this message translates to:
  /// **'恢复购买失败，请稍后重试'**
  String get subscription_restoreFailed;

  /// No description provided for @subscription_restoreError.
  ///
  /// In zh, this message translates to:
  /// **'恢复购买失败'**
  String get subscription_restoreError;

  /// No description provided for @subscription_planAnnual.
  ///
  /// In zh, this message translates to:
  /// **'年度会员'**
  String get subscription_planAnnual;

  /// No description provided for @subscription_planAnnualDesc.
  ///
  /// In zh, this message translates to:
  /// **'全年无限次拍照分析、相册上传和手动输入配料，含个性化健康提醒'**
  String get subscription_planAnnualDesc;

  /// No description provided for @subscription_planQuarterly.
  ///
  /// In zh, this message translates to:
  /// **'季度会员'**
  String get subscription_planQuarterly;

  /// No description provided for @subscription_planQuarterlyDesc.
  ///
  /// In zh, this message translates to:
  /// **'三个月无限次拍照分析、相册上传和手动输入配料'**
  String get subscription_planQuarterlyDesc;

  /// No description provided for @subscription_planMonthly.
  ///
  /// In zh, this message translates to:
  /// **'月度会员'**
  String get subscription_planMonthly;

  /// No description provided for @subscription_planMonthlyDesc.
  ///
  /// In zh, this message translates to:
  /// **'无限次拍照分析、相册上传和手动输入配料'**
  String get subscription_planMonthlyDesc;

  /// No description provided for @subscription_planDurationYear.
  ///
  /// In zh, this message translates to:
  /// **'1年'**
  String get subscription_planDurationYear;

  /// No description provided for @subscription_planDurationQuarter.
  ///
  /// In zh, this message translates to:
  /// **'3个月'**
  String get subscription_planDurationQuarter;

  /// No description provided for @subscription_planDurationMonth.
  ///
  /// In zh, this message translates to:
  /// **'1个月'**
  String get subscription_planDurationMonth;

  /// No description provided for @subscription_bestValue.
  ///
  /// In zh, this message translates to:
  /// **'最划算'**
  String get subscription_bestValue;

  /// No description provided for @subscription_unitDay.
  ///
  /// In zh, this message translates to:
  /// **'天'**
  String get subscription_unitDay;

  /// No description provided for @subscription_unitWeek.
  ///
  /// In zh, this message translates to:
  /// **'周'**
  String get subscription_unitWeek;

  /// No description provided for @subscription_unitMonth.
  ///
  /// In zh, this message translates to:
  /// **'个月'**
  String get subscription_unitMonth;

  /// No description provided for @subscription_unitYear.
  ///
  /// In zh, this message translates to:
  /// **'年'**
  String get subscription_unitYear;

  /// No description provided for @subscription_trialPrefix.
  ///
  /// In zh, this message translates to:
  /// **'免费试用 '**
  String get subscription_trialPrefix;

  /// No description provided for @subscription_title.
  ///
  /// In zh, this message translates to:
  /// **'升级到 配料侦探 Pro'**
  String get subscription_title;

  /// No description provided for @subscription_loadError.
  ///
  /// In zh, this message translates to:
  /// **'无法加载订阅选项'**
  String get subscription_loadError;

  /// No description provided for @subscription_retryHint.
  ///
  /// In zh, this message translates to:
  /// **'请稍后重试'**
  String get subscription_retryHint;

  /// No description provided for @subscription_infoTitle.
  ///
  /// In zh, this message translates to:
  /// **'订阅须知'**
  String get subscription_infoTitle;

  /// No description provided for @subscription_infoContent.
  ///
  /// In zh, this message translates to:
  /// **'订阅后可解锁：拍照分析、相册上传分析、手动输入配料分析。\n确认购买后，将从你的 iTunes 账户扣款。订阅会在当前周期结束前 24 小时内自动续费，你可以在 iTunes 账户设置中管理或取消自动续费。'**
  String get subscription_infoContent;

  /// No description provided for @subscription_termsOfService.
  ///
  /// In zh, this message translates to:
  /// **'用户协议'**
  String get subscription_termsOfService;

  /// No description provided for @subscription_privacyPolicy.
  ///
  /// In zh, this message translates to:
  /// **'隐私政策'**
  String get subscription_privacyPolicy;

  /// No description provided for @subscription_restorePurchases.
  ///
  /// In zh, this message translates to:
  /// **'恢复购买'**
  String get subscription_restorePurchases;

  /// No description provided for @subscription_trialRenewal.
  ///
  /// In zh, this message translates to:
  /// **'{trialInfo}，之后按 {price} 续费，可随时取消'**
  String subscription_trialRenewal(Object price, Object trialInfo);

  /// No description provided for @subscription_subscribeNow.
  ///
  /// In zh, this message translates to:
  /// **'立即订阅'**
  String get subscription_subscribeNow;

  /// No description provided for @profile_defaultUserName.
  ///
  /// In zh, this message translates to:
  /// **'用户'**
  String get profile_defaultUserName;

  /// No description provided for @profile_loggedInUser.
  ///
  /// In zh, this message translates to:
  /// **'已登录用户'**
  String get profile_loggedInUser;

  /// No description provided for @profile_emailBound.
  ///
  /// In zh, this message translates to:
  /// **'已绑定'**
  String get profile_emailBound;

  /// No description provided for @profile_supabaseAccount.
  ///
  /// In zh, this message translates to:
  /// **'Supabase 登录账号'**
  String get profile_supabaseAccount;

  /// No description provided for @profile_healthProfileEnabled.
  ///
  /// In zh, this message translates to:
  /// **'健康画像已启用，分析会结合你的身体情况给出个性化提示。'**
  String get profile_healthProfileEnabled;

  /// No description provided for @profile_healthProfileDisabled.
  ///
  /// In zh, this message translates to:
  /// **'先补全健康画像，系统才能更准确判断高糖、高盐、高添加剂产品是否适合你。'**
  String get profile_healthProfileDisabled;

  /// No description provided for @profile_editHealthInfo.
  ///
  /// In zh, this message translates to:
  /// **'编辑健康信息'**
  String get profile_editHealthInfo;

  /// No description provided for @profile_addHealthInfo.
  ///
  /// In zh, this message translates to:
  /// **'补充健康信息'**
  String get profile_addHealthInfo;

  /// No description provided for @profile_healthInfoTitle.
  ///
  /// In zh, this message translates to:
  /// **'身体健康信息'**
  String get profile_healthInfoTitle;

  /// No description provided for @profile_healthInfoSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'这些信息会直接影响模型给出的饮食提醒与风险提示。'**
  String get profile_healthInfoSubtitle;

  /// No description provided for @profile_statsTitle.
  ///
  /// In zh, this message translates to:
  /// **'使用统计'**
  String get profile_statsTitle;

  /// No description provided for @profile_statsSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'基于最近同步到当前账号的分析记录。'**
  String get profile_statsSubtitle;

  /// No description provided for @profile_analysisCount.
  ///
  /// In zh, this message translates to:
  /// **'分析次数'**
  String get profile_analysisCount;

  /// No description provided for @profile_healthyFood.
  ///
  /// In zh, this message translates to:
  /// **'较优食品'**
  String get profile_healthyFood;

  /// No description provided for @profile_attentionFood.
  ///
  /// In zh, this message translates to:
  /// **'需关注'**
  String get profile_attentionFood;

  /// No description provided for @profile_accountSection.
  ///
  /// In zh, this message translates to:
  /// **'账号与服务'**
  String get profile_accountSection;

  /// No description provided for @profile_accountSectionDesc.
  ///
  /// In zh, this message translates to:
  /// **'管理个人账号、查看说明和了解数据使用方式。'**
  String get profile_accountSectionDesc;

  /// No description provided for @profile_helpDesc.
  ///
  /// In zh, this message translates to:
  /// **'查看上传、识别、分析与历史记录说明'**
  String get profile_helpDesc;

  /// No description provided for @profile_privacyPolicyDesc.
  ///
  /// In zh, this message translates to:
  /// **'查看健康信息、图片与分析结果的使用说明'**
  String get profile_privacyPolicyDesc;

  /// No description provided for @profile_icpRecord.
  ///
  /// In zh, this message translates to:
  /// **'备案信息'**
  String get profile_icpRecord;

  /// No description provided for @profile_deleteAccountDesc.
  ///
  /// In zh, this message translates to:
  /// **'永久删除账号及所有分析历史数据'**
  String get profile_deleteAccountDesc;

  /// No description provided for @profile_signOutDesc.
  ///
  /// In zh, this message translates to:
  /// **'退出后以游客身份使用'**
  String get profile_signOutDesc;

  /// No description provided for @profile_pro.
  ///
  /// In zh, this message translates to:
  /// **'配料侦探 Pro'**
  String get profile_pro;

  /// No description provided for @profile_upgradePro.
  ///
  /// In zh, this message translates to:
  /// **'升级到 Pro'**
  String get profile_upgradePro;

  /// No description provided for @profile_proActive.
  ///
  /// In zh, this message translates to:
  /// **'已开通'**
  String get profile_proActive;

  /// No description provided for @profile_proInactive.
  ///
  /// In zh, this message translates to:
  /// **'未开通'**
  String get profile_proInactive;

  /// No description provided for @profile_proEnabledDesc.
  ///
  /// In zh, this message translates to:
  /// **'已开通，图片上传和文字分析功能已解锁'**
  String get profile_proEnabledDesc;

  /// No description provided for @profile_proDisabledDesc.
  ///
  /// In zh, this message translates to:
  /// **'未开通，开通后才可使用拍照、相册和手动输入分析'**
  String get profile_proDisabledDesc;

  /// No description provided for @profile_checkingStatus.
  ///
  /// In zh, this message translates to:
  /// **'正在检查会员状态...'**
  String get profile_checkingStatus;

  /// No description provided for @profile_signOutTitle.
  ///
  /// In zh, this message translates to:
  /// **'退出登录'**
  String get profile_signOutTitle;

  /// No description provided for @profile_signOutContent.
  ///
  /// In zh, this message translates to:
  /// **'退出后需重新登录才能查看历史记录。确定退出吗？'**
  String get profile_signOutContent;

  /// No description provided for @profile_cancel.
  ///
  /// In zh, this message translates to:
  /// **'取消'**
  String get profile_cancel;

  /// No description provided for @profile_signOutConfirm.
  ///
  /// In zh, this message translates to:
  /// **'退出'**
  String get profile_signOutConfirm;

  /// No description provided for @profile_deleteAccountTitle.
  ///
  /// In zh, this message translates to:
  /// **'注销账号'**
  String get profile_deleteAccountTitle;

  /// No description provided for @profile_deleteAccountContent.
  ///
  /// In zh, this message translates to:
  /// **'注销后，你的账号、所有分析历史记录和个人健康信息将被永久删除，且无法恢复。确定要注销账号吗？'**
  String get profile_deleteAccountContent;

  /// No description provided for @profile_deleteAccountConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确认注销'**
  String get profile_deleteAccountConfirm;

  /// No description provided for @profile_finalConfirmTitle.
  ///
  /// In zh, this message translates to:
  /// **'最终确认'**
  String get profile_finalConfirmTitle;

  /// No description provided for @profile_finalConfirmContent.
  ///
  /// In zh, this message translates to:
  /// **'此操作不可撤销。确认注销将立即删除你的账号及所有数据。'**
  String get profile_finalConfirmContent;

  /// No description provided for @profile_thinkAgain.
  ///
  /// In zh, this message translates to:
  /// **'我再想想'**
  String get profile_thinkAgain;

  /// No description provided for @profile_accountDeleted.
  ///
  /// In zh, this message translates to:
  /// **'账号已注销'**
  String get profile_accountDeleted;

  /// No description provided for @profile_deleteFailed.
  ///
  /// In zh, this message translates to:
  /// **'注销失败: '**
  String get profile_deleteFailed;

  /// No description provided for @profile_healthDialogTitle.
  ///
  /// In zh, this message translates to:
  /// **'个人与健康信息'**
  String get profile_healthDialogTitle;

  /// No description provided for @profile_nickname.
  ///
  /// In zh, this message translates to:
  /// **'昵称'**
  String get profile_nickname;

  /// No description provided for @profile_gender.
  ///
  /// In zh, this message translates to:
  /// **'性别'**
  String get profile_gender;

  /// No description provided for @profile_height.
  ///
  /// In zh, this message translates to:
  /// **'身高(cm)'**
  String get profile_height;

  /// No description provided for @profile_weight.
  ///
  /// In zh, this message translates to:
  /// **'体重(kg)'**
  String get profile_weight;

  /// No description provided for @profile_healthHistory.
  ///
  /// In zh, this message translates to:
  /// **'过往健康情况'**
  String get profile_healthHistory;

  /// No description provided for @profile_healthHistoryHint.
  ///
  /// In zh, this message translates to:
  /// **'例如：高血压，糖耐量异常，肾病（可留空）'**
  String get profile_healthHistoryHint;

  /// No description provided for @profile_healthNote.
  ///
  /// In zh, this message translates to:
  /// **'分析时会结合这些信息给出个性化提示，例如高糖、高盐或不适合你的配料提醒。'**
  String get profile_healthNote;

  /// No description provided for @profile_healthConsent.
  ///
  /// In zh, this message translates to:
  /// **'我同意将上述健康信息发送给第三方 AI 服务，仅用于生成本次分析结果。'**
  String get profile_healthConsent;

  /// No description provided for @profile_healthConsentRequired.
  ///
  /// In zh, this message translates to:
  /// **'请先阅读并同意健康信息使用说明。'**
  String get profile_healthConsentRequired;

  /// No description provided for @profile_save.
  ///
  /// In zh, this message translates to:
  /// **'保存'**
  String get profile_save;

  /// No description provided for @profile_ok.
  ///
  /// In zh, this message translates to:
  /// **'确定'**
  String get profile_ok;

  /// No description provided for @profile_male.
  ///
  /// In zh, this message translates to:
  /// **'男'**
  String get profile_male;

  /// No description provided for @profile_female.
  ///
  /// In zh, this message translates to:
  /// **'女'**
  String get profile_female;

  /// No description provided for @profile_otherGender.
  ///
  /// In zh, this message translates to:
  /// **'其他'**
  String get profile_otherGender;

  /// No description provided for @profile_noDisclose.
  ///
  /// In zh, this message translates to:
  /// **'不透露'**
  String get profile_noDisclose;

  /// No description provided for @profile_heightFormat.
  ///
  /// In zh, this message translates to:
  /// **'身高 {v} cm'**
  String profile_heightFormat(Object v);

  /// No description provided for @profile_weightFormat.
  ///
  /// In zh, this message translates to:
  /// **'体重 {v} kg'**
  String profile_weightFormat(Object v);

  /// No description provided for @profile_conditionsFormat.
  ///
  /// In zh, this message translates to:
  /// **'既往情况 {v}'**
  String profile_conditionsFormat(Object v);

  /// No description provided for @profile_noHealthData.
  ///
  /// In zh, this message translates to:
  /// **'补充健康信息后，分析结果会结合你的身体情况给出更具体的饮食提醒。'**
  String get profile_noHealthData;

  /// No description provided for @profile_helpTitle.
  ///
  /// In zh, this message translates to:
  /// **'使用帮助'**
  String get profile_helpTitle;

  /// No description provided for @profile_helpStep1.
  ///
  /// In zh, this message translates to:
  /// **'1. 在「开始分析」页上传食品包装图片或手动输入配料。'**
  String get profile_helpStep1;

  /// No description provided for @profile_helpStep2.
  ///
  /// In zh, this message translates to:
  /// **'2. 系统先提取配料文本，再交给模型做逐项分析。'**
  String get profile_helpStep2;

  /// No description provided for @profile_helpStep3.
  ///
  /// In zh, this message translates to:
  /// **'3. 如果你补充了健康信息，结果会附带个性化饮食提醒。'**
  String get profile_helpStep3;

  /// No description provided for @profile_helpStep4.
  ///
  /// In zh, this message translates to:
  /// **'4. 每次分析完成后都会自动写入当前账号的历史记录。'**
  String get profile_helpStep4;

  /// No description provided for @profile_loginPromptTitle.
  ///
  /// In zh, this message translates to:
  /// **'登录后使用完整功能'**
  String get profile_loginPromptTitle;

  /// No description provided for @profile_loginPromptDesc.
  ///
  /// In zh, this message translates to:
  /// **'登录账号后可以查看分析历史、管理健康画像、获得个性化饮食提醒。'**
  String get profile_loginPromptDesc;

  /// No description provided for @profile_loginButton.
  ///
  /// In zh, this message translates to:
  /// **'登录 / 注册'**
  String get profile_loginButton;

  /// No description provided for @ocr_review_title.
  ///
  /// In zh, this message translates to:
  /// **'确认配料内容'**
  String get ocr_review_title;

  /// No description provided for @ocr_review_description.
  ///
  /// In zh, this message translates to:
  /// **'以下是图片识别结果，你可以修改或补充后再开始分析。\nOCR 识别了 {count} 项配料。'**
  String ocr_review_description(Object count);

  /// No description provided for @ocr_review_enterContent.
  ///
  /// In zh, this message translates to:
  /// **'请输入配料内容'**
  String get ocr_review_enterContent;

  /// No description provided for @ocr_review_productName.
  ///
  /// In zh, this message translates to:
  /// **'产品名称（可选）'**
  String get ocr_review_productName;

  /// No description provided for @ocr_review_productNameHint.
  ///
  /// In zh, this message translates to:
  /// **'如：风味酸乳'**
  String get ocr_review_productNameHint;

  /// No description provided for @ocr_review_ingredients.
  ///
  /// In zh, this message translates to:
  /// **'配料内容'**
  String get ocr_review_ingredients;

  /// No description provided for @ocr_review_ingredientsHint.
  ///
  /// In zh, this message translates to:
  /// **'例如：小麦粉，白砂糖，植物油，食盐，香精'**
  String get ocr_review_ingredientsHint;

  /// No description provided for @ocr_review_delimiterHint.
  ///
  /// In zh, this message translates to:
  /// **'提示：配料之间可以用逗号、分号或换行分隔。营养成分表内容（蛋白质、脂肪等）也可以保留，帮助更全面分析。'**
  String get ocr_review_delimiterHint;

  /// No description provided for @ocr_review_proOnly.
  ///
  /// In zh, this message translates to:
  /// **'Pro 会员专享'**
  String get ocr_review_proOnly;

  /// No description provided for @ocr_review_later.
  ///
  /// In zh, this message translates to:
  /// **'稍后再说'**
  String get ocr_review_later;

  /// No description provided for @ocr_review_upgradePro.
  ///
  /// In zh, this message translates to:
  /// **'升级 Pro'**
  String get ocr_review_upgradePro;

  /// No description provided for @ocr_review_back.
  ///
  /// In zh, this message translates to:
  /// **'返回修改'**
  String get ocr_review_back;

  /// No description provided for @ocr_review_analyzing.
  ///
  /// In zh, this message translates to:
  /// **'分析中…'**
  String get ocr_review_analyzing;

  /// No description provided for @ocr_review_startAnalysis.
  ///
  /// In zh, this message translates to:
  /// **'开始分析'**
  String get ocr_review_startAnalysis;

  /// No description provided for @ocr_review_analysisFailed.
  ///
  /// In zh, this message translates to:
  /// **'分析失败: '**
  String get ocr_review_analysisFailed;

  /// No description provided for @login_forgotPasswordUnavailable.
  ///
  /// In zh, this message translates to:
  /// **'账号暂不支持自助找回密码。请用注册邮箱联系 support@ingredient-detective.com 处理。'**
  String get login_forgotPasswordUnavailable;

  /// No description provided for @common_ok.
  ///
  /// In zh, this message translates to:
  /// **'确定'**
  String get common_ok;

  /// No description provided for @common_close.
  ///
  /// In zh, this message translates to:
  /// **'关闭'**
  String get common_close;

  /// No description provided for @common_view.
  ///
  /// In zh, this message translates to:
  /// **'查看'**
  String get common_view;

  /// No description provided for @common_remove.
  ///
  /// In zh, this message translates to:
  /// **'移除'**
  String get common_remove;

  /// No description provided for @common_undo.
  ///
  /// In zh, this message translates to:
  /// **'撤销'**
  String get common_undo;

  /// No description provided for @common_failed.
  ///
  /// In zh, this message translates to:
  /// **'操作失败，请稍后再试'**
  String get common_failed;

  /// No description provided for @common_loadFailed.
  ///
  /// In zh, this message translates to:
  /// **'加载失败，请稍后重试'**
  String get common_loadFailed;

  /// No description provided for @home_feedback.
  ///
  /// In zh, this message translates to:
  /// **'意见反馈'**
  String get home_feedback;

  /// No description provided for @home_duels.
  ///
  /// In zh, this message translates to:
  /// **'对决'**
  String get home_duels;

  /// No description provided for @home_duelTitle.
  ///
  /// In zh, this message translates to:
  /// **'侦探对决'**
  String get home_duelTitle;

  /// No description provided for @camera_unavailable.
  ///
  /// In zh, this message translates to:
  /// **'未检测到可用摄像头'**
  String get camera_unavailable;

  /// No description provided for @camera_initFailure.
  ///
  /// In zh, this message translates to:
  /// **'相机初始化失败'**
  String get camera_initFailure;

  /// No description provided for @camera_takeFailure.
  ///
  /// In zh, this message translates to:
  /// **'拍照失败'**
  String get camera_takeFailure;

  /// No description provided for @camera_pickFailure.
  ///
  /// In zh, this message translates to:
  /// **'图片选择失败'**
  String get camera_pickFailure;

  /// No description provided for @camera_frameMeal.
  ///
  /// In zh, this message translates to:
  /// **'请将整份餐食放入框内'**
  String get camera_frameMeal;

  /// No description provided for @camera_frameLabel.
  ///
  /// In zh, this message translates to:
  /// **'请将整块配料表放入框内'**
  String get camera_frameLabel;

  /// No description provided for @camera_capture.
  ///
  /// In zh, this message translates to:
  /// **'拍照分析'**
  String get camera_capture;

  /// No description provided for @camera_angle.
  ///
  /// In zh, this message translates to:
  /// **'从斜上方拍摄，尽量拍全餐盘，保持光线充足'**
  String get camera_angle;

  /// No description provided for @camera_center.
  ///
  /// In zh, this message translates to:
  /// **'将配料表尽量放在取景框中央，保持文字清晰完整'**
  String get camera_center;

  /// No description provided for @camera_switch.
  ///
  /// In zh, this message translates to:
  /// **'切换摄像头'**
  String get camera_switch;

  /// No description provided for @camera_quotaLoading.
  ///
  /// In zh, this message translates to:
  /// **'今日额度加载中'**
  String get camera_quotaLoading;

  /// No description provided for @camera_quick.
  ///
  /// In zh, this message translates to:
  /// **'快速分析'**
  String get camera_quick;

  /// No description provided for @camera_meal.
  ///
  /// In zh, this message translates to:
  /// **'拍食物 · 估热量'**
  String get camera_meal;

  /// No description provided for @camera_label.
  ///
  /// In zh, this message translates to:
  /// **'拍包装 · 查配料'**
  String get camera_label;

  /// No description provided for @camera_question.
  ///
  /// In zh, this message translates to:
  /// **'这餐多少热量？'**
  String get camera_question;

  /// No description provided for @camera_selectLabel.
  ///
  /// In zh, this message translates to:
  /// **'选择配料表照片'**
  String get camera_selectLabel;

  /// No description provided for @camera_nutrients.
  ///
  /// In zh, this message translates to:
  /// **'拍全餐盘，估算热量、蛋白质、脂肪和碳水'**
  String get camera_nutrients;

  /// No description provided for @camera_clearLabel.
  ///
  /// In zh, this message translates to:
  /// **'选择清晰完整的包装配料表'**
  String get camera_clearLabel;

  /// No description provided for @camera_selectPhoto.
  ///
  /// In zh, this message translates to:
  /// **'选择照片'**
  String get camera_selectPhoto;

  /// No description provided for @camera_takeMeal.
  ///
  /// In zh, this message translates to:
  /// **'拍摄餐食'**
  String get camera_takeMeal;

  /// No description provided for @camera_mealCost.
  ///
  /// In zh, this message translates to:
  /// **'确认后上传分析，识别成功消耗 1 次分析额度'**
  String get camera_mealCost;

  /// No description provided for @camera_cardRule.
  ///
  /// In zh, this message translates to:
  /// **'只有拍照或相册分析能生成可出战的卡牌'**
  String get camera_cardRule;

  /// No description provided for @meal_breakfast.
  ///
  /// In zh, this message translates to:
  /// **'早餐'**
  String get meal_breakfast;

  /// No description provided for @meal_lunch.
  ///
  /// In zh, this message translates to:
  /// **'午餐'**
  String get meal_lunch;

  /// No description provided for @meal_dinner.
  ///
  /// In zh, this message translates to:
  /// **'晚餐'**
  String get meal_dinner;

  /// No description provided for @meal_snack.
  ///
  /// In zh, this message translates to:
  /// **'加餐'**
  String get meal_snack;

  /// No description provided for @meal_energy.
  ///
  /// In zh, this message translates to:
  /// **'热量'**
  String get meal_energy;

  /// No description provided for @meal_carbs.
  ///
  /// In zh, this message translates to:
  /// **'碳水'**
  String get meal_carbs;

  /// No description provided for @meal_fat.
  ///
  /// In zh, this message translates to:
  /// **'脂肪'**
  String get meal_fat;

  /// No description provided for @meal_protein.
  ///
  /// In zh, this message translates to:
  /// **'蛋白质'**
  String get meal_protein;

  /// No description provided for @meal_grams.
  ///
  /// In zh, this message translates to:
  /// **'克'**
  String get meal_grams;

  /// No description provided for @meal_kcal.
  ///
  /// In zh, this message translates to:
  /// **'千卡'**
  String get meal_kcal;

  /// No description provided for @meal_unchanged.
  ///
  /// In zh, this message translates to:
  /// **'与原餐基本相同'**
  String get meal_unchanged;

  /// No description provided for @meal_more.
  ///
  /// In zh, this message translates to:
  /// **'比原餐多 {amount}'**
  String meal_more(Object amount);

  /// No description provided for @meal_less.
  ///
  /// In zh, this message translates to:
  /// **'比原餐少 {amount}'**
  String meal_less(Object amount);

  /// No description provided for @meal_recheck.
  ///
  /// In zh, this message translates to:
  /// **'请核对食物明细及分量。'**
  String get meal_recheck;

  /// No description provided for @meal_tip.
  ///
  /// In zh, this message translates to:
  /// **'如需调整{nutrient}，可先看贡献最多的{food}。'**
  String meal_tip(Object food, Object nutrient);

  /// No description provided for @meal_summary.
  ///
  /// In zh, this message translates to:
  /// **'当前{nutrient}约 {amount}，{change}。{tip}'**
  String meal_summary(
    Object amount,
    Object change,
    Object nutrient,
    Object tip,
  );

  /// No description provided for @meal_editTime.
  ///
  /// In zh, this message translates to:
  /// **'修改用餐时间'**
  String get meal_editTime;

  /// No description provided for @meal_future.
  ///
  /// In zh, this message translates to:
  /// **'用餐时间不能晚于现在'**
  String get meal_future;

  /// No description provided for @meal_timeAuto.
  ///
  /// In zh, this message translates to:
  /// **'修改时刻后会重新判断餐次，仍可手动选择。'**
  String get meal_timeAuto;

  /// No description provided for @meal_time.
  ///
  /// In zh, this message translates to:
  /// **'用餐时间'**
  String get meal_time;

  /// No description provided for @meal_prev.
  ///
  /// In zh, this message translates to:
  /// **'前一天'**
  String get meal_prev;

  /// No description provided for @meal_next.
  ///
  /// In zh, this message translates to:
  /// **'后一天'**
  String get meal_next;

  /// No description provided for @meal_today.
  ///
  /// In zh, this message translates to:
  /// **'今日摄入 · 已计入 {count} 餐'**
  String meal_today(Object count);

  /// No description provided for @meal_day.
  ///
  /// In zh, this message translates to:
  /// **'当日摄入 · 已计入 {count} 餐'**
  String meal_day(Object count);

  /// No description provided for @meal_estimate.
  ///
  /// In zh, this message translates to:
  /// **'约 {value} kcal'**
  String meal_estimate(Object value);

  /// No description provided for @meal_range.
  ///
  /// In zh, this message translates to:
  /// **'预计范围 {range} kcal'**
  String meal_range(Object range);

  /// No description provided for @meal_selectionTime.
  ///
  /// In zh, this message translates to:
  /// **'未读到拍摄时间，暂用选图时间'**
  String get meal_selectionTime;

  /// No description provided for @meal_photoTime.
  ///
  /// In zh, this message translates to:
  /// **'已使用照片拍摄时间'**
  String get meal_photoTime;

  /// No description provided for @meal_badPhoto.
  ///
  /// In zh, this message translates to:
  /// **'无法读取照片，请返回选择 JPEG 或 PNG 图片。'**
  String get meal_badPhoto;

  /// No description provided for @meal_noFood.
  ///
  /// In zh, this message translates to:
  /// **'没有识别出餐食，请换一张清晰的食物照片。'**
  String get meal_noFood;

  /// No description provided for @meal_quota.
  ///
  /// In zh, this message translates to:
  /// **'今日分析次数已用完，请明天再试或兑换额度。'**
  String get meal_quota;

  /// No description provided for @meal_invalid.
  ///
  /// In zh, this message translates to:
  /// **'这次无法可靠估算，请调整角度后重拍。'**
  String get meal_invalid;

  /// No description provided for @meal_failed.
  ///
  /// In zh, this message translates to:
  /// **'暂时无法完成估算，请检查网络后重试。'**
  String get meal_failed;

  /// No description provided for @meal_confirm.
  ///
  /// In zh, this message translates to:
  /// **'确认餐食照片'**
  String get meal_confirm;

  /// No description provided for @meal_title.
  ///
  /// In zh, this message translates to:
  /// **'热量估算'**
  String get meal_title;

  /// No description provided for @meal_review.
  ///
  /// In zh, this message translates to:
  /// **'估算这一餐'**
  String get meal_review;

  /// No description provided for @meal_uploadNotice.
  ///
  /// In zh, this message translates to:
  /// **'确认后，餐食照片和已授权的健康画像将发送给通义千问。服务端保存估算结果，不保存原图。请避免上传含有个人信息的照片。'**
  String get meal_uploadNotice;

  /// No description provided for @meal_cost.
  ///
  /// In zh, this message translates to:
  /// **'识别成功消耗 1 次分析额度。'**
  String get meal_cost;

  /// No description provided for @meal_busy.
  ///
  /// In zh, this message translates to:
  /// **'正在识别餐食…'**
  String get meal_busy;

  /// No description provided for @meal_send.
  ///
  /// In zh, this message translates to:
  /// **'确认上传并估算'**
  String get meal_send;

  /// No description provided for @meal_again.
  ///
  /// In zh, this message translates to:
  /// **'重新估算'**
  String get meal_again;

  /// No description provided for @meal_reselect.
  ///
  /// In zh, this message translates to:
  /// **'返回重新选择'**
  String get meal_reselect;

  /// No description provided for @meal_weight.
  ///
  /// In zh, this message translates to:
  /// **'实际食用重量'**
  String get meal_weight;

  /// No description provided for @meal_weightHint.
  ///
  /// In zh, this message translates to:
  /// **'请输入 0.1 到 10000 克'**
  String get meal_weightHint;

  /// No description provided for @meal_unsaved.
  ///
  /// In zh, this message translates to:
  /// **'修改尚未保存'**
  String get meal_unsaved;

  /// No description provided for @meal_discard.
  ///
  /// In zh, this message translates to:
  /// **'放弃修改'**
  String get meal_discard;

  /// No description provided for @meal_saved.
  ///
  /// In zh, this message translates to:
  /// **'已保存至 {date} · {type}'**
  String meal_saved(Object date, Object type);

  /// No description provided for @meal_advice.
  ///
  /// In zh, this message translates to:
  /// **'饮食提示'**
  String get meal_advice;

  /// No description provided for @meal_include.
  ///
  /// In zh, this message translates to:
  /// **'计入当日摄入'**
  String get meal_include;

  /// No description provided for @meal_includeHint.
  ///
  /// In zh, this message translates to:
  /// **'按当前分量统计热量和营养素'**
  String get meal_includeHint;

  /// No description provided for @meal_excludeHint.
  ///
  /// In zh, this message translates to:
  /// **'仅保留估算记录，不参与汇总'**
  String get meal_excludeHint;

  /// No description provided for @meal_scale.
  ///
  /// In zh, this message translates to:
  /// **'按保留食物的原始分量换算'**
  String get meal_scale;

  /// No description provided for @meal_half.
  ///
  /// In zh, this message translates to:
  /// **'半份'**
  String get meal_half;

  /// No description provided for @meal_one.
  ///
  /// In zh, this message translates to:
  /// **'一份'**
  String get meal_one;

  /// No description provided for @meal_two.
  ///
  /// In zh, this message translates to:
  /// **'两份'**
  String get meal_two;

  /// No description provided for @meal_items.
  ///
  /// In zh, this message translates to:
  /// **'食物明细'**
  String get meal_items;

  /// No description provided for @meal_edit.
  ///
  /// In zh, this message translates to:
  /// **'点击食物修改克数。'**
  String get meal_edit;

  /// No description provided for @meal_autoSave.
  ///
  /// In zh, this message translates to:
  /// **'点击食物修改克数。调整自动保存，不消耗额度。'**
  String get meal_autoSave;

  /// No description provided for @meal_saveFailed.
  ///
  /// In zh, this message translates to:
  /// **'修改保存失败，点此重试'**
  String get meal_saveFailed;

  /// No description provided for @meal_restore.
  ///
  /// In zh, this message translates to:
  /// **'恢复原始餐食'**
  String get meal_restore;

  /// No description provided for @meal_editWeight.
  ///
  /// In zh, this message translates to:
  /// **'调整重量'**
  String get meal_editWeight;

  /// No description provided for @meal_removed.
  ///
  /// In zh, this message translates to:
  /// **'已移除{food}'**
  String meal_removed(Object food);

  /// No description provided for @meal_disclaimer.
  ///
  /// In zh, this message translates to:
  /// **'照片无法准确判断分量、用油和酱料。热量与营养数据仅为估算，不作为医疗依据。'**
  String get meal_disclaimer;

  /// No description provided for @meal_back.
  ///
  /// In zh, this message translates to:
  /// **'返回历史记录'**
  String get meal_back;

  /// No description provided for @meal_new.
  ///
  /// In zh, this message translates to:
  /// **'再拍一餐'**
  String get meal_new;

  /// No description provided for @history_today.
  ///
  /// In zh, this message translates to:
  /// **'今天'**
  String get history_today;

  /// No description provided for @history_daily.
  ///
  /// In zh, this message translates to:
  /// **'按日查看'**
  String get history_daily;

  /// No description provided for @history_recent.
  ///
  /// In zh, this message translates to:
  /// **'近期记录'**
  String get history_recent;

  /// No description provided for @history_excluded.
  ///
  /// In zh, this message translates to:
  /// **'未计入摄入'**
  String get history_excluded;

  /// No description provided for @history_counted.
  ///
  /// In zh, this message translates to:
  /// **'已计入约 {value} kcal'**
  String history_counted(Object value);

  /// No description provided for @history_moved.
  ///
  /// In zh, this message translates to:
  /// **'已移至 {date}'**
  String history_moved(Object date);

  /// No description provided for @history_emptyDay.
  ///
  /// In zh, this message translates to:
  /// **'当天暂无此类记录'**
  String get history_emptyDay;

  /// No description provided for @duel_alreadyMinted.
  ///
  /// In zh, this message translates to:
  /// **'这张分析已经铸成过卡牌了'**
  String get duel_alreadyMinted;

  /// No description provided for @duel_unverifiedError.
  ///
  /// In zh, this message translates to:
  /// **'手动输入的卡牌未验证，不能挂到市场'**
  String get duel_unverifiedError;

  /// No description provided for @duel_full.
  ///
  /// In zh, this message translates to:
  /// **'挂卡位已满，先撤回一张或用积分兑换挂卡位'**
  String get duel_full;

  /// No description provided for @duel_alreadyListed.
  ///
  /// In zh, this message translates to:
  /// **'这张卡已经在市场里了'**
  String get duel_alreadyListed;

  /// No description provided for @duel_usedError.
  ///
  /// In zh, this message translates to:
  /// **'这张卡已经出战过了'**
  String get duel_usedError;

  /// No description provided for @duel_defendedError.
  ///
  /// In zh, this message translates to:
  /// **'这张卡已经被挑战过一次，不能再挂'**
  String get duel_defendedError;

  /// No description provided for @duel_limit.
  ///
  /// In zh, this message translates to:
  /// **'今日出战次数已用完，明天再来或用积分兑换次数'**
  String get duel_limit;

  /// No description provided for @duel_own.
  ///
  /// In zh, this message translates to:
  /// **'不能挑战自己的卡'**
  String get duel_own;

  /// No description provided for @duel_insufficient.
  ///
  /// In zh, this message translates to:
  /// **'积分不够'**
  String get duel_insufficient;

  /// No description provided for @duel_maxError.
  ///
  /// In zh, this message translates to:
  /// **'这一项已经满级了'**
  String get duel_maxError;

  /// No description provided for @duel_closed.
  ///
  /// In zh, this message translates to:
  /// **'这个挂单已经结束，换一张试试'**
  String get duel_closed;

  /// No description provided for @duel_missing.
  ///
  /// In zh, this message translates to:
  /// **'这张卡没有可用的配料数据'**
  String get duel_missing;

  /// No description provided for @duel_points.
  ///
  /// In zh, this message translates to:
  /// **'侦探积分'**
  String get duel_points;

  /// No description provided for @duel_record.
  ///
  /// In zh, this message translates to:
  /// **'{wins} 胜 · {losses} 负 · {draws} 平'**
  String duel_record(Object draws, Object losses, Object wins);

  /// No description provided for @duel_redeem.
  ///
  /// In zh, this message translates to:
  /// **'兑换额度'**
  String get duel_redeem;

  /// No description provided for @duel_analyses.
  ///
  /// In zh, this message translates to:
  /// **'今日分析'**
  String get duel_analyses;

  /// No description provided for @duel_today.
  ///
  /// In zh, this message translates to:
  /// **'今日出战'**
  String get duel_today;

  /// No description provided for @duel_slots.
  ///
  /// In zh, this message translates to:
  /// **'挂卡位'**
  String get duel_slots;

  /// No description provided for @duel_cards.
  ///
  /// In zh, this message translates to:
  /// **'我的卡牌'**
  String get duel_cards;

  /// No description provided for @duel_market.
  ///
  /// In zh, this message translates to:
  /// **'市场'**
  String get duel_market;

  /// No description provided for @duel_reports.
  ///
  /// In zh, this message translates to:
  /// **'战报'**
  String get duel_reports;

  /// No description provided for @duel_empty.
  ///
  /// In zh, this message translates to:
  /// **'还没有卡牌'**
  String get duel_empty;

  /// No description provided for @duel_emptyHint.
  ///
  /// In zh, this message translates to:
  /// **'拍照或上传配料表，分析完成后\n在结果页底部点击「铸卡」。'**
  String get duel_emptyHint;

  /// No description provided for @duel_listed.
  ///
  /// In zh, this message translates to:
  /// **'已挂市场'**
  String get duel_listed;

  /// No description provided for @duel_unverified.
  ///
  /// In zh, this message translates to:
  /// **'未验证 · 仅收藏'**
  String get duel_unverified;

  /// No description provided for @duel_challenged.
  ///
  /// In zh, this message translates to:
  /// **'已被挑战过'**
  String get duel_challenged;

  /// No description provided for @duel_list.
  ///
  /// In zh, this message translates to:
  /// **'挂到市场'**
  String get duel_list;

  /// No description provided for @duel_listings.
  ///
  /// In zh, this message translates to:
  /// **'我的挂单'**
  String get duel_listings;

  /// No description provided for @duel_keep.
  ///
  /// In zh, this message translates to:
  /// **'防守胜出会继续留在市场'**
  String get duel_keep;

  /// No description provided for @duel_flipHint.
  ///
  /// In zh, this message translates to:
  /// **'只看得到卡背，翻牌才知道胜负'**
  String get duel_flipHint;

  /// No description provided for @duel_marketEmpty.
  ///
  /// In zh, this message translates to:
  /// **'暂无可挑战的卡牌'**
  String get duel_marketEmpty;

  /// No description provided for @duel_wait.
  ///
  /// In zh, this message translates to:
  /// **'可以把自己的卡牌挂到市场，等待其他侦探挑战。'**
  String get duel_wait;

  /// No description provided for @duel_challenges.
  ///
  /// In zh, this message translates to:
  /// **'{count} 次挑战'**
  String duel_challenges(Object count);

  /// No description provided for @duel_counts.
  ///
  /// In zh, this message translates to:
  /// **'配料 {ingredients} · 添加剂 {additives}'**
  String duel_counts(Object additives, Object ingredients);

  /// No description provided for @duel_yours.
  ///
  /// In zh, this message translates to:
  /// **'你的挂单'**
  String get duel_yours;

  /// No description provided for @duel_withdraw.
  ///
  /// In zh, this message translates to:
  /// **'撤单'**
  String get duel_withdraw;

  /// No description provided for @duel_challenge.
  ///
  /// In zh, this message translates to:
  /// **'挑战'**
  String get duel_challenge;

  /// No description provided for @duel_noResults.
  ///
  /// In zh, this message translates to:
  /// **'还没有战报'**
  String get duel_noResults;

  /// No description provided for @duel_start.
  ///
  /// In zh, this message translates to:
  /// **'在市场挑一张卡，选择健康性或有害性，\n翻牌后就能查看战报。'**
  String get duel_start;

  /// No description provided for @duel_drawShort.
  ///
  /// In zh, this message translates to:
  /// **'平'**
  String get duel_drawShort;

  /// No description provided for @duel_win.
  ///
  /// In zh, this message translates to:
  /// **'胜'**
  String get duel_win;

  /// No description provided for @duel_loss.
  ///
  /// In zh, this message translates to:
  /// **'负'**
  String get duel_loss;

  /// No description provided for @duel_attacked.
  ///
  /// In zh, this message translates to:
  /// **'我发起'**
  String get duel_attacked;

  /// No description provided for @duel_defended.
  ///
  /// In zh, this message translates to:
  /// **'我防守'**
  String get duel_defended;

  /// No description provided for @duel_health.
  ///
  /// In zh, this message translates to:
  /// **'健康值'**
  String get duel_health;

  /// No description provided for @duel_harm.
  ///
  /// In zh, this message translates to:
  /// **'危害值'**
  String get duel_harm;

  /// No description provided for @duel_earned.
  ///
  /// In zh, this message translates to:
  /// **'+{points} 积分'**
  String duel_earned(Object points);

  /// No description provided for @duel_listQuestion.
  ///
  /// In zh, this message translates to:
  /// **'挂到市场？'**
  String get duel_listQuestion;

  /// No description provided for @duel_listConfirm.
  ///
  /// In zh, this message translates to:
  /// **'{card} 会进入市场，其他侦探只能看到卡背。\n防守胜出会继续留在市场，输或平则下架；最多被挑战 3 次。'**
  String duel_listConfirm(Object card);

  /// No description provided for @duel_publish.
  ///
  /// In zh, this message translates to:
  /// **'挂出'**
  String get duel_publish;

  /// No description provided for @duel_waiting.
  ///
  /// In zh, this message translates to:
  /// **'已挂到市场，等待挑战'**
  String get duel_waiting;

  /// No description provided for @duel_listFailed.
  ///
  /// In zh, this message translates to:
  /// **'挂卡失败，请稍后再试'**
  String get duel_listFailed;

  /// No description provided for @duel_withdrawn.
  ///
  /// In zh, this message translates to:
  /// **'已撤回挂单'**
  String get duel_withdrawn;

  /// No description provided for @duel_withdrawFailed.
  ///
  /// In zh, this message translates to:
  /// **'撤单失败，请稍后再试'**
  String get duel_withdrawFailed;

  /// No description provided for @duel_noVerified.
  ///
  /// In zh, this message translates to:
  /// **'还没有可出战的已验证卡牌'**
  String get duel_noVerified;

  /// No description provided for @duel_failed.
  ///
  /// In zh, this message translates to:
  /// **'挑战失败，请稍后再试'**
  String get duel_failed;

  /// No description provided for @duel_flip.
  ///
  /// In zh, this message translates to:
  /// **'翻牌挑战'**
  String get duel_flip;

  /// No description provided for @duel_opponent.
  ///
  /// In zh, this message translates to:
  /// **'对手'**
  String get duel_opponent;

  /// No description provided for @duel_select.
  ///
  /// In zh, this message translates to:
  /// **'选择出战卡牌'**
  String get duel_select;

  /// No description provided for @duel_dimension.
  ///
  /// In zh, this message translates to:
  /// **'选择挑战维度'**
  String get duel_dimension;

  /// No description provided for @duel_healthMode.
  ///
  /// In zh, this message translates to:
  /// **'健康性'**
  String get duel_healthMode;

  /// No description provided for @duel_harmMode.
  ///
  /// In zh, this message translates to:
  /// **'有害性'**
  String get duel_harmMode;

  /// No description provided for @duel_higherHealth.
  ///
  /// In zh, this message translates to:
  /// **'比健康值，高者胜'**
  String get duel_higherHealth;

  /// No description provided for @duel_higherHarm.
  ///
  /// In zh, this message translates to:
  /// **'比危害值，高者胜'**
  String get duel_higherHarm;

  /// No description provided for @duel_mine.
  ///
  /// In zh, this message translates to:
  /// **'我的'**
  String get duel_mine;

  /// No description provided for @duel_play.
  ///
  /// In zh, this message translates to:
  /// **'翻牌挑战 · 消耗 1 次出战'**
  String get duel_play;

  /// No description provided for @duel_rules.
  ///
  /// In zh, this message translates to:
  /// **'对方卡面在结算前不可见，结果由服务端判定。出战卡每张只能用一次；防守胜出的卡会继续留在市场。'**
  String get duel_rules;

  /// No description provided for @duel_draw.
  ///
  /// In zh, this message translates to:
  /// **'平局'**
  String get duel_draw;

  /// No description provided for @duel_attackWin.
  ///
  /// In zh, this message translates to:
  /// **'挑战成功'**
  String get duel_attackWin;

  /// No description provided for @duel_defenseWin.
  ///
  /// In zh, this message translates to:
  /// **'防守成功'**
  String get duel_defenseWin;

  /// No description provided for @duel_attackLoss.
  ///
  /// In zh, this message translates to:
  /// **'翻牌失败'**
  String get duel_attackLoss;

  /// No description provided for @duel_defenseLoss.
  ///
  /// In zh, this message translates to:
  /// **'卡被攻破'**
  String get duel_defenseLoss;

  /// No description provided for @duel_youAttack.
  ///
  /// In zh, this message translates to:
  /// **'我方出战'**
  String get duel_youAttack;

  /// No description provided for @duel_theyAttack.
  ///
  /// In zh, this message translates to:
  /// **'对方出战'**
  String get duel_theyAttack;

  /// No description provided for @duel_youDefend.
  ///
  /// In zh, this message translates to:
  /// **'我方防守'**
  String get duel_youDefend;

  /// No description provided for @duel_theyDefend.
  ///
  /// In zh, this message translates to:
  /// **'对方防守'**
  String get duel_theyDefend;

  /// No description provided for @duel_fixed.
  ///
  /// In zh, this message translates to:
  /// **'双方数值在铸卡时冻结，结果由服务端判定。'**
  String get duel_fixed;

  /// No description provided for @duel_redeemTitle.
  ///
  /// In zh, this message translates to:
  /// **'兑换{item}？'**
  String duel_redeemTitle(Object item);

  /// No description provided for @duel_price.
  ///
  /// In zh, this message translates to:
  /// **'{cost} 分'**
  String duel_price(Object cost);

  /// No description provided for @duel_accept.
  ///
  /// In zh, this message translates to:
  /// **'确认兑换'**
  String get duel_accept;

  /// No description provided for @duel_redeemed.
  ///
  /// In zh, this message translates to:
  /// **'{item} 已兑换'**
  String duel_redeemed(Object item);

  /// No description provided for @duel_redeemFailed.
  ///
  /// In zh, this message translates to:
  /// **'兑换失败，请稍后再试'**
  String get duel_redeemFailed;

  /// No description provided for @duel_earnMore.
  ///
  /// In zh, this message translates to:
  /// **'积分不够，再赢几场对决吧'**
  String get duel_earnMore;

  /// No description provided for @duel_expires.
  ///
  /// In zh, this message translates to:
  /// **'对决可获得积分。兑换的额度当天有效，次日恢复。'**
  String get duel_expires;

  /// No description provided for @duel_max.
  ///
  /// In zh, this message translates to:
  /// **'已满级'**
  String get duel_max;

  /// No description provided for @duel_pending.
  ///
  /// In zh, this message translates to:
  /// **'兑换中'**
  String get duel_pending;

  /// No description provided for @duel_ingredientCount.
  ///
  /// In zh, this message translates to:
  /// **'配料数'**
  String get duel_ingredientCount;

  /// No description provided for @duel_additives.
  ///
  /// In zh, this message translates to:
  /// **'添加剂'**
  String get duel_additives;

  /// No description provided for @duel_highRisk.
  ///
  /// In zh, this message translates to:
  /// **'高危成分'**
  String get duel_highRisk;

  /// No description provided for @duel_caution.
  ///
  /// In zh, this message translates to:
  /// **'谨慎成分'**
  String get duel_caution;

  /// No description provided for @duel_verification.
  ///
  /// In zh, this message translates to:
  /// **'验证'**
  String get duel_verification;

  /// No description provided for @duel_verified.
  ///
  /// In zh, this message translates to:
  /// **'已验证'**
  String get duel_verified;

  /// No description provided for @duel_collection.
  ///
  /// In zh, this message translates to:
  /// **'未验证（仅收藏）'**
  String get duel_collection;

  /// No description provided for @duel_attack.
  ///
  /// In zh, this message translates to:
  /// **'出战'**
  String get duel_attack;

  /// No description provided for @duel_used.
  ///
  /// In zh, this message translates to:
  /// **'已使用'**
  String get duel_used;

  /// No description provided for @duel_available.
  ///
  /// In zh, this message translates to:
  /// **'未使用（可用一次）'**
  String get duel_available;

  /// No description provided for @duel_defense.
  ///
  /// In zh, this message translates to:
  /// **'防守'**
  String get duel_defense;

  /// No description provided for @duel_canList.
  ///
  /// In zh, this message translates to:
  /// **'未被挑战（可挂一次）'**
  String get duel_canList;

  /// No description provided for @duel_ingredients.
  ///
  /// In zh, this message translates to:
  /// **'完整配料表'**
  String get duel_ingredients;

  /// No description provided for @duel_frozen.
  ///
  /// In zh, this message translates to:
  /// **'数值在铸卡时冻结（评分版本 {version}），规则升级不会改变这张卡。'**
  String duel_frozen(Object version);

  /// No description provided for @duel_legendary.
  ///
  /// In zh, this message translates to:
  /// **'传说'**
  String get duel_legendary;

  /// No description provided for @duel_epic.
  ///
  /// In zh, this message translates to:
  /// **'史诗'**
  String get duel_epic;

  /// No description provided for @duel_rare.
  ///
  /// In zh, this message translates to:
  /// **'稀有'**
  String get duel_rare;

  /// No description provided for @duel_common.
  ///
  /// In zh, this message translates to:
  /// **'普通'**
  String get duel_common;

  /// No description provided for @duel_detective.
  ///
  /// In zh, this message translates to:
  /// **'侦探'**
  String get duel_detective;

  /// No description provided for @duel_reset.
  ///
  /// In zh, this message translates to:
  /// **'次日恢复'**
  String get duel_reset;

  /// No description provided for @duel_simple.
  ///
  /// In zh, this message translates to:
  /// **'配料表极简'**
  String get duel_simple;

  /// No description provided for @duel_clean.
  ///
  /// In zh, this message translates to:
  /// **'未发现明显争议成分'**
  String get duel_clean;

  /// No description provided for @duel_reveal.
  ///
  /// In zh, this message translates to:
  /// **'数据已锁定，翻牌揭晓'**
  String get duel_reveal;

  /// No description provided for @duel_created.
  ///
  /// In zh, this message translates to:
  /// **'已铸成卡牌，在「对决 · 我的卡牌」里查看'**
  String get duel_created;

  /// No description provided for @duel_manual.
  ///
  /// In zh, this message translates to:
  /// **'手动输入的分析不能铸卡，拍照或上传图片分析后即可铸卡'**
  String get duel_manual;

  /// No description provided for @duel_noData.
  ///
  /// In zh, this message translates to:
  /// **'这次分析没有可用的配料数据'**
  String get duel_noData;

  /// No description provided for @duel_mintFailed.
  ///
  /// In zh, this message translates to:
  /// **'铸卡失败，请稍后再试'**
  String get duel_mintFailed;

  /// No description provided for @duel_manualHint.
  ///
  /// In zh, this message translates to:
  /// **'手动输入的分析不能铸卡。拍照或上传图片分析后，可在结果页底部铸卡。'**
  String get duel_manualHint;

  /// No description provided for @duel_added.
  ///
  /// In zh, this message translates to:
  /// **'已加入卡库'**
  String get duel_added;

  /// No description provided for @duel_create.
  ///
  /// In zh, this message translates to:
  /// **'把这次分析铸成卡牌'**
  String get duel_create;

  /// No description provided for @duel_listHint.
  ///
  /// In zh, this message translates to:
  /// **'去「对决」把卡挂到市场，等别的侦探来挑战'**
  String get duel_listHint;

  /// No description provided for @duel_canTrade.
  ///
  /// In zh, this message translates to:
  /// **'可去「对决」挂到市场'**
  String get duel_canTrade;

  /// No description provided for @duel_cardHint.
  ///
  /// In zh, this message translates to:
  /// **'卡牌保留本次评分，挂到市场后只展示卡背线索。'**
  String get duel_cardHint;

  /// No description provided for @duel_mint.
  ///
  /// In zh, this message translates to:
  /// **'铸卡'**
  String get duel_mint;

  /// No description provided for @auth_invalid.
  ///
  /// In zh, this message translates to:
  /// **'邮箱或密码不正确'**
  String get auth_invalid;

  /// No description provided for @auth_registered.
  ///
  /// In zh, this message translates to:
  /// **'该邮箱已注册，请直接登录'**
  String get auth_registered;

  /// No description provided for @auth_unavailable.
  ///
  /// In zh, this message translates to:
  /// **'服务暂时不可用，请稍后重试'**
  String get auth_unavailable;

  /// No description provided for @profile_version.
  ///
  /// In zh, this message translates to:
  /// **'当前版本'**
  String get profile_version;

  /// No description provided for @profile_update.
  ///
  /// In zh, this message translates to:
  /// **'检查更新'**
  String get profile_update;

  /// No description provided for @profile_appStore.
  ///
  /// In zh, this message translates to:
  /// **'iOS 版本请前往 App Store 更新'**
  String get profile_appStore;

  /// No description provided for @profile_upToDate.
  ///
  /// In zh, this message translates to:
  /// **'已经是最新版本'**
  String get profile_upToDate;

  /// No description provided for @profile_checking.
  ///
  /// In zh, this message translates to:
  /// **'正在检查更新…'**
  String get profile_checking;

  /// No description provided for @update_downloadError.
  ///
  /// In zh, this message translates to:
  /// **'下载失败'**
  String get update_downloadError;

  /// No description provided for @update_browser.
  ///
  /// In zh, this message translates to:
  /// **'暂时无法在应用内下载，改为在浏览器中打开下载页。'**
  String get update_browser;

  /// No description provided for @update_retry.
  ///
  /// In zh, this message translates to:
  /// **'安装包下载失败，请检查网络后重试。'**
  String get update_retry;

  /// No description provided for @update_open.
  ///
  /// In zh, this message translates to:
  /// **'去下载页'**
  String get update_open;

  /// No description provided for @update_permission.
  ///
  /// In zh, this message translates to:
  /// **'需要允许安装'**
  String get update_permission;

  /// No description provided for @update_installHelp.
  ///
  /// In zh, this message translates to:
  /// **'请在系统设置中允许此应用安装更新，然后重试。'**
  String get update_installHelp;

  /// No description provided for @update_busy.
  ///
  /// In zh, this message translates to:
  /// **'正在下载更新'**
  String get update_busy;

  /// No description provided for @update_available.
  ///
  /// In zh, this message translates to:
  /// **'发现新版本'**
  String get update_available;

  /// No description provided for @update_changes.
  ///
  /// In zh, this message translates to:
  /// **'包含体验优化与问题修复，建议更新到最新版本。'**
  String get update_changes;

  /// No description provided for @update_distributor.
  ///
  /// In zh, this message translates to:
  /// **'更新包由蒲公英分发，安装时会覆盖当前版本，分析记录不受影响。'**
  String get update_distributor;

  /// No description provided for @update_now.
  ///
  /// In zh, this message translates to:
  /// **'立即更新'**
  String get update_now;

  /// No description provided for @permission_camera.
  ///
  /// In zh, this message translates to:
  /// **'需要相机权限'**
  String get permission_camera;

  /// No description provided for @permission_photos.
  ///
  /// In zh, this message translates to:
  /// **'需要相册权限'**
  String get permission_photos;

  /// No description provided for @permission_cameraPurpose.
  ///
  /// In zh, this message translates to:
  /// **'拍摄餐食或配料表照片，用于分析。'**
  String get permission_cameraPurpose;

  /// No description provided for @permission_photosPurpose.
  ///
  /// In zh, this message translates to:
  /// **'选择餐食或配料表照片，用于分析。'**
  String get permission_photosPurpose;

  /// No description provided for @permission_hint.
  ///
  /// In zh, this message translates to:
  /// **'请在设备设置中打开此应用的相应权限，然后返回重试。'**
  String get permission_hint;

  /// No description provided for @permission_closeApp.
  ///
  /// In zh, this message translates to:
  /// **'关闭应用'**
  String get permission_closeApp;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'ko',
    'ms',
    'nl',
    'pl',
    'pt',
    'ru',
    'th',
    'tr',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'es':
      {
        switch (locale.countryCode) {
          case 'MX':
            return AppLocalizationsEsMx();
        }
        break;
      }
    case 'fr':
      {
        switch (locale.countryCode) {
          case 'CA':
            return AppLocalizationsFrCa();
        }
        break;
      }
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'PT':
            return AppLocalizationsPtPt();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'ms':
      return AppLocalizationsMs();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
