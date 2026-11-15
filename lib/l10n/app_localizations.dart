import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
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
    Locale('en'),
    Locale('ja'),
    Locale('ko'),
    Locale('zh'),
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
  /// **'拍照分析'**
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

  /// No description provided for @camera_loginPrompt.
  ///
  /// In zh, this message translates to:
  /// **'登录后解锁拍照分析与历史记录'**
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
  /// **'打开拍照预览页，直接对准配料表后拍摄'**
  String get camera_takePhotoDesc;

  /// No description provided for @camera_recommended.
  ///
  /// In zh, this message translates to:
  /// **'推荐'**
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

  /// No description provided for @camera_analysisDimensions.
  ///
  /// In zh, this message translates to:
  /// **'分析维度'**
  String get camera_analysisDimensions;

  /// No description provided for @camera_complianceTitle.
  ///
  /// In zh, this message translates to:
  /// **'合规性'**
  String get camera_complianceTitle;

  /// No description provided for @camera_complianceDesc.
  ///
  /// In zh, this message translates to:
  /// **'检查配料和标签表达是否清晰，识别明显风险点。'**
  String get camera_complianceDesc;

  /// No description provided for @camera_processingTitle.
  ///
  /// In zh, this message translates to:
  /// **'加工度'**
  String get camera_processingTitle;

  /// No description provided for @camera_processingDesc.
  ///
  /// In zh, this message translates to:
  /// **'评估成分复杂度和加工程度，帮助判断天然性。'**
  String get camera_processingDesc;

  /// No description provided for @camera_dietAdviceTitle.
  ///
  /// In zh, this message translates to:
  /// **'饮食建议'**
  String get camera_dietAdviceTitle;

  /// No description provided for @camera_dietAdviceDesc.
  ///
  /// In zh, this message translates to:
  /// **'结合整体结果给出可执行的日常食用建议。'**
  String get camera_dietAdviceDesc;

  /// No description provided for @login_subtitleSignUp.
  ///
  /// In zh, this message translates to:
  /// **'创建账号后开始使用'**
  String get login_subtitleSignUp;

  /// No description provided for @login_subtitleSignIn.
  ///
  /// In zh, this message translates to:
  /// **'登录后才能使用识别与分析功能'**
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

  /// No description provided for @history_title.
  ///
  /// In zh, this message translates to:
  /// **'分析历史'**
  String get history_title;

  /// No description provided for @history_description.
  ///
  /// In zh, this message translates to:
  /// **'下拉可刷新，左滑记录可删除。每条记录都保留评分、结论与配料级解释。'**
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
  /// **'先去上传一张配料表，系统会自动保存你的识别记录，后续可以回看每个配料的作用与整体结论。'**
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

  /// No description provided for @history_loginPrompt.
  ///
  /// In zh, this message translates to:
  /// **'登录后查看分析历史'**
  String get history_loginPrompt;

  /// No description provided for @history_loginDesc.
  ///
  /// In zh, this message translates to:
  /// **'登录账号后，你的每次配料分析都会自动保存，方便随时回看和对比。'**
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
  /// **'退出当前账号并返回登录页'**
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
  /// **'退出后需要重新登录才能使用分析功能。确定退出吗？'**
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
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ja', 'ko', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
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
