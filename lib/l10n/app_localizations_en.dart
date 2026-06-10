// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get common_cancel => 'Cancel';

  @override
  String get common_confirm => 'Confirm';

  @override
  String get common_back => 'Back';

  @override
  String get common_save => 'Save';

  @override
  String get common_loading => 'Loading...';

  @override
  String get common_error => 'Something went wrong';

  @override
  String get common_retry => 'Retry';

  @override
  String get home_title => 'Ingredient Detective';

  @override
  String get home_scanButton => 'Scan';

  @override
  String get home_inputButton => 'Type';

  @override
  String get profile_language => 'Language';

  @override
  String get profile_signOut => 'Sign Out';

  @override
  String get profile_healthProfile => 'Health Profile';

  @override
  String get profile_editProfile => 'Edit Health Info';

  @override
  String get profile_subscription => 'Subscription';

  @override
  String get profile_help => 'Help';

  @override
  String get profile_privacyPolicy => 'Privacy Policy';

  @override
  String get profile_deleteAccount => 'Delete Account';

  @override
  String get analysis_score => 'Health Score';

  @override
  String get analysis_compliance => 'Compliance';

  @override
  String get analysis_warnings => 'Warnings';

  @override
  String get analysis_overallAssessment => 'Overall Assessment';

  @override
  String get analysis_recommendations => 'Recommendations';

  @override
  String get analysis_ingredients => 'Ingredients';

  @override
  String get analysis_processing => 'Processing Level';

  @override
  String get error_sessionExpired => 'Session expired. Please sign in again.';

  @override
  String get error_ocrFailed => 'OCR recognition failed';

  @override
  String get error_analysisFailed => 'Analysis failed';

  @override
  String get error_networkError =>
      'Network error. Please check your connection.';

  @override
  String get error_unknown => 'An unknown error occurred';

  @override
  String get error_unauthorized => 'You do not have permission for this action';

  @override
  String get error_fetchHistoryFailed => 'Failed to load history';

  @override
  String get error_deleteFailed => 'Delete failed';

  @override
  String get error_accountDeleteFailed => 'Account deletion failed';

  @override
  String get error_subscriptionFailed => 'Failed to get subscription status';

  @override
  String get error_syncSubscriptionFailed =>
      'Failed to sync subscription status';

  @override
  String get error_notConfigured => 'Backend API not configured';

  @override
  String get error_analysisResultFailed => 'Failed to get analysis result';
}
