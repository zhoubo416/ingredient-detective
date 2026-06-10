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
  /// **'健康评分'**
  String get analysis_score;

  /// No description provided for @analysis_compliance.
  ///
  /// In zh, this message translates to:
  /// **'合规状态'**
  String get analysis_compliance;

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
