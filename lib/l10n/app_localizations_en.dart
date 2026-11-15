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
  String get analysis_score => 'Ingredient Health Score';

  @override
  String get analysis_compliance => 'Label Check';

  @override
  String get analysis_complianceNoObviousIssue => 'No obvious issues found';

  @override
  String get analysis_complianceCheckLabel => 'Check the label';

  @override
  String get analysis_complianceInsufficient => 'Not enough information';

  @override
  String get analysis_scoreBasis => 'Score breakdown';

  @override
  String get analysis_scoreBasisHighRiskAdditive => 'High-risk additives';

  @override
  String get analysis_scoreBasisCautionAdditive => 'Additives to watch';

  @override
  String get analysis_scoreBasisAdditiveCount => 'Many additives';

  @override
  String get analysis_scoreBasisSugarFirst =>
      'Sugar in the first three ingredients';

  @override
  String get analysis_scoreBasisSaltFirst =>
      'Salt/sodium in the first three ingredients';

  @override
  String get analysis_scoreBasisFatFirst =>
      'Oil/fat in the first three ingredients';

  @override
  String get analysis_scoreBasisUltraProcessed =>
      'Flavoring, color and thickener all present';

  @override
  String get analysis_scoreBasisProcessingHigh => 'Highly processed';

  @override
  String get analysis_basisVerified => 'Basis';

  @override
  String get analysis_basisUnverified => 'Model judgment';

  @override
  String get analysis_streamWaitingHeader => 'Reading the ingredient list…';

  @override
  String get analysis_streamGenerating => 'Analyzing ingredients one by one…';

  @override
  String analysis_quotaRemaining(Object count) {
    return '$count analyses left today';
  }

  @override
  String get analysis_quotaExceeded =>
      'Daily limit reached. Please try again tomorrow.';

  @override
  String get analysis_rateLimited =>
      'Too many requests. Please try again shortly.';

  @override
  String get analysis_cachedHint =>
      'This ingredient list was analyzed before; results are reused';

  @override
  String get analysis_retry => 'Try again';

  @override
  String get analysis_errorGeneric =>
      'Analysis failed. Please try again later.';

  @override
  String get analysis_errorTimeout => 'Analysis timed out. Please try again.';

  @override
  String get analysis_errorOutput =>
      'The model returned an unexpected result. Please try again.';

  @override
  String get analysis_errorNoIngredients =>
      'No ingredients were detected. Retake the photo or enter them manually.';

  @override
  String get analysis_errorImageTooLarge =>
      'The image is too large or unsupported. Please compress it and retry.';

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

  @override
  String get home_startAnalysis => 'Start Analysis';

  @override
  String get home_history => 'History';

  @override
  String get home_profile => 'Profile';

  @override
  String get home_tagline => 'Scan ingredients, get health insights';

  @override
  String get home_permissionTest => 'Permission Test';

  @override
  String get home_analysisTab => 'Scan';

  @override
  String get home_historyTab => 'History';

  @override
  String get camera_loginPrompt =>
      'Sign in to unlock photo analysis and history';

  @override
  String get camera_loginRegister => 'Sign In / Register';

  @override
  String get camera_proExclusive => 'Pro Exclusive';

  @override
  String get camera_proDescription =>
      'Ingredient analysis is a Pro feature, including photo scan, album upload, and manual input. You can still use history, profile, and other features.';

  @override
  String get camera_later => 'Later';

  @override
  String get camera_upgradePro => 'Upgrade to Pro';

  @override
  String get camera_cropTitle => 'Select ingredient area';

  @override
  String get camera_confirm => 'Confirm';

  @override
  String get camera_ocrFailedMessage =>
      'Could not extract ingredient text from this image. Try a clearer photo of the ingredient list, or enter ingredients manually.';

  @override
  String get camera_ocrError => 'OCR recognition failed';

  @override
  String get camera_manualInputError => 'Please enter at least one ingredient';

  @override
  String get camera_manualInputTitle => 'Manual Ingredient Input';

  @override
  String get camera_imagePrefix => 'Image: ';

  @override
  String get camera_productName => 'Product Name (optional)';

  @override
  String get camera_ingredientsLabel => 'Ingredients';

  @override
  String get camera_ingredientsHint =>
      'e.g., flour, sugar, vegetable oil, salt, flavoring';

  @override
  String get camera_continueAnalysis => 'Continue Analysis';

  @override
  String get camera_error => 'Error';

  @override
  String get camera_preparing => 'Preparing analysis';

  @override
  String get camera_whatYouGet => 'What You Get';

  @override
  String get camera_healthScoreTitle => 'Health Score & Assessment';

  @override
  String get camera_healthScoreDesc =>
      'See if this food is worth your attention before deciding to buy.';

  @override
  String get camera_ingredientAnalysisTitle =>
      'Ingredient-by-Ingredient Analysis';

  @override
  String get camera_ingredientAnalysisDesc =>
      'Not just identifying names, but explaining each ingredient\'s actual role.';

  @override
  String get camera_healthReminderTitle => 'Health-Integrated Alerts';

  @override
  String get camera_healthReminderDesc =>
      'More targeted tips for users managing sugar, weight, or chronic conditions.';

  @override
  String get camera_proActive =>
      'Pro is active. Photo and text analysis unlocked.';

  @override
  String get camera_proLocked =>
      'Pro not activated. Analysis features are locked.';

  @override
  String get camera_upgrade => 'Upgrade';

  @override
  String get camera_takePhotoDesc =>
      'Open camera preview to capture the ingredient list directly.';

  @override
  String get camera_recommended => 'Recommended';

  @override
  String get camera_fromGallery => 'From Gallery';

  @override
  String get camera_galleryDesc =>
      'Upload existing package images for recognition and analysis.';

  @override
  String get camera_manualInputDesc =>
      'Enter product name and ingredient text manually when no clear image is available.';

  @override
  String get camera_manualInputButton => 'Manual Input';

  @override
  String get camera_analysisDimensions => 'Analysis Dimensions';

  @override
  String get camera_complianceTitle => 'Compliance';

  @override
  String get camera_complianceDesc =>
      'Check ingredient labeling clarity and identify risks.';

  @override
  String get camera_processingTitle => 'Processing Level';

  @override
  String get camera_processingDesc =>
      'Evaluate ingredient complexity and degree of processing.';

  @override
  String get camera_dietAdviceTitle => 'Diet Advice';

  @override
  String get camera_dietAdviceDesc =>
      'Actionable daily consumption suggestions based on overall results.';

  @override
  String get login_subtitleSignUp => 'Create an account to get started';

  @override
  String get login_subtitleSignIn => 'Sign in to use analysis features';

  @override
  String get login_emailLogin => 'Sign in with Email';

  @override
  String get login_emailLabel => 'Email';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired => 'Please enter your email';

  @override
  String get login_emailInvalid => 'Please enter a valid email';

  @override
  String get login_passwordLabel => 'Password';

  @override
  String get login_passwordHint => 'At least 6 characters';

  @override
  String get login_passwordRequired => 'Please enter your password';

  @override
  String get login_passwordMinLength =>
      'Password must be at least 6 characters';

  @override
  String get login_confirmPasswordLabel => 'Confirm Password';

  @override
  String get login_confirmPasswordHint => 'Re-enter your password';

  @override
  String get login_confirmPasswordRequired => 'Please confirm your password';

  @override
  String get login_passwordsNotMatch => 'Passwords do not match';

  @override
  String get login_forgotPassword => 'Forgot Password?';

  @override
  String get login_forgotPasswordTitle => 'Reset Password';

  @override
  String get login_forgotPasswordLabel => 'Email';

  @override
  String get login_forgotPasswordHint => 'Enter your registered email';

  @override
  String get login_forgotPasswordSend => 'Send Reset Email';

  @override
  String get login_forgotPasswordInvalidEmail =>
      'Please enter a valid email address';

  @override
  String get login_signUpButton => 'Create Account';

  @override
  String get login_signInButton => 'Sign In';

  @override
  String get login_toggleSignUp => 'Don\'t have an account? Sign Up';

  @override
  String get login_toggleSignIn => 'Already have an account? Sign In';

  @override
  String get login_agreementSignUp => 'By signing up, you agree to our';

  @override
  String get login_agreementSignIn => 'By continuing, you agree to our';

  @override
  String get login_termsOfService => 'Terms of Service';

  @override
  String get login_privacyPolicy => 'Privacy Policy';

  @override
  String get login_and => 'and';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed => 'Google sign in failed, please try again';

  @override
  String get login_appleFailed => 'Apple sign in failed, please try again';

  @override
  String get analysis_scoreExcellent => 'Excellent';

  @override
  String get analysis_scoreGood => 'Good';

  @override
  String get analysis_scoreFair => 'Fair';

  @override
  String get analysis_scorePoor => 'Poor';

  @override
  String get analysis_processingLight => 'Lightly processed';

  @override
  String get analysis_processingMedium => 'Moderately processed';

  @override
  String get analysis_processingHigh => 'Highly processed';

  @override
  String get analysis_processingUnknown => 'Unknown';

  @override
  String get analysis_ingredientHigh => 'High risk';

  @override
  String get analysis_ingredientSafe => 'Safe';

  @override
  String get analysis_ingredientCaution => 'Caution';

  @override
  String get analysis_ingredientAdditive => 'Additive';

  @override
  String get analysis_ingredientNormal => 'Normal';

  @override
  String get analysis_unknownFood => 'Unknown food';

  @override
  String get analysis_pendingModel => 'Pending model response';

  @override
  String get analysis_processingLabel => 'Processing ';

  @override
  String get analysis_resultTitle => 'Analysis Result';

  @override
  String get analysis_ingredientSection => 'Ingredients';

  @override
  String get analysis_fieldFunction => 'Function';

  @override
  String get analysis_fieldNutrition => 'Nutrition';

  @override
  String get analysis_fieldComplianceProcessing => 'Compliance/Processing';

  @override
  String get analysis_fieldRisk => 'Risk';

  @override
  String get analysis_fieldAdvice => 'Advice';

  @override
  String get analysis_expandAll => 'Show All Ingredients';

  @override
  String get analysis_collapseAll => 'Collapse Ingredients';

  @override
  String analysis_itemsRemaining(Object count) {
    return '$count more ingredients hidden';
  }

  @override
  String get analysis_generatingDetails =>
      'Detailed ingredient analysis is being generated, please wait.';

  @override
  String get analysis_noDetails => 'No detailed ingredient information yet.';

  @override
  String get analysis_detailFailed => 'Detailed analysis failed';

  @override
  String get analysis_detailGenerating => 'Supplementing detailed analysis';

  @override
  String get analysis_detailError => 'Detailed result refresh error';

  @override
  String get analysis_detailFailedMessage =>
      'The model did not return usable structured results. Please re-initiate the analysis.';

  @override
  String get analysis_detailGeneratingMessage =>
      'Preliminary results are available. Detailed analysis is being supplemented. You may wait or refresh manually.';

  @override
  String get analysis_detailErrorMessage =>
      'The latest refresh was unsuccessful, but displayed results are unaffected. Try again later.';

  @override
  String get analysis_generating => 'Generating';

  @override
  String get analysis_refetch => 'Re-fetch Results';

  @override
  String get analysis_refreshDetails => 'Refresh Details';

  @override
  String get analysis_extraInfo => 'Supplementary Info';

  @override
  String get analysis_extraDesc =>
      'Additional claims analysis and refresh status shown here.';

  @override
  String get analysis_disclaimer => 'Disclaimer';

  @override
  String get analysis_disclaimerContent =>
      'This analysis is generated by an AI model from the ingredient list and public sources. It is for reference only and is not medical or legal advice.\nFood additive information references GB 2760-2024 and public sources.\nRegulatory compliance is determined by regulators and the product label.\nConsult a doctor or dietitian for specific health concerns.';

  @override
  String get analysis_reportClaimTitle => 'Claims Analysis';

  @override
  String get analysis_reportPollTitle => 'Polling Status';

  @override
  String get analysis_reportPollError => 'Last refresh error';

  @override
  String get analysis_reportDetailTitle => 'Detailed Analysis Status';

  @override
  String get analysis_reportDetailError =>
      'Detailed ingredient analysis failed';

  @override
  String get analysis_labelCompliance => 'Compliance';

  @override
  String get analysis_labelProcessing => 'Processing';

  @override
  String get history_sourceImage => 'Image Scan';

  @override
  String get history_sourceManual => 'Manual Input';

  @override
  String get history_sourceDefault => 'Ingredient Analysis';

  @override
  String get history_title => 'Analysis History';

  @override
  String get history_description =>
      'Pull to refresh, swipe left to delete. Each record preserves the score, conclusion, and ingredient-level explanation.';

  @override
  String history_metricTotal(Object count) {
    return 'Total $count';
  }

  @override
  String history_metricHealthy(Object count) {
    return 'Healthy $count';
  }

  @override
  String history_metricAttention(Object count) {
    return 'Attention $count';
  }

  @override
  String get history_emptyTitle => 'No analysis history yet';

  @override
  String get history_emptyDesc =>
      'Upload an ingredient list to get started. Your analysis history will be saved automatically for future reference.';

  @override
  String get history_deleteTitle => 'Confirm Delete';

  @override
  String get history_deleteContent =>
      'Are you sure you want to delete this analysis record?';

  @override
  String get history_delete => 'Delete';

  @override
  String get history_deleteSuccess => 'Deleted successfully';

  @override
  String get history_unnamedProduct => 'Unnamed Product';

  @override
  String history_ingredientCount(Object count) {
    return '$count ingredients';
  }

  @override
  String get history_loginPrompt => 'Sign in to view analysis history';

  @override
  String get history_loginDesc =>
      'Once signed in, every analysis you perform will be saved for review and comparison.';

  @override
  String get history_loginButton => 'Sign In / Register';

  @override
  String get history_syncing => 'Syncing history...';

  @override
  String history_previewIngredients(Object count) {
    return 'Detected $count ingredients. Tap to see detailed analysis.';
  }

  @override
  String get history_previewDefault =>
      'View complete ingredient analysis and personalized tips.';

  @override
  String get subscription_purchaseCancelled => 'Purchase cancelled';

  @override
  String get subscription_purchaseFailed =>
      'Purchase failed, please try again later';

  @override
  String get subscription_purchaseError => 'Purchase failed';

  @override
  String get subscription_restoreSuccess => 'Purchases restored';

  @override
  String get subscription_restoreNotFound => 'No purchases found to restore';

  @override
  String get subscription_restoreFailed =>
      'Restore failed, please try again later';

  @override
  String get subscription_restoreError => 'Restore failed';

  @override
  String get subscription_planAnnual => 'Annual';

  @override
  String get subscription_planAnnualDesc =>
      'Unlimited photo analysis, album upload, and manual input for a full year, with personalized health tips';

  @override
  String get subscription_planQuarterly => 'Quarterly';

  @override
  String get subscription_planQuarterlyDesc =>
      'Unlimited photo analysis, album upload, and manual input for three months';

  @override
  String get subscription_planMonthly => 'Monthly';

  @override
  String get subscription_planMonthlyDesc =>
      'Unlimited photo analysis, album upload, and manual input';

  @override
  String get subscription_planDurationYear => '1 year';

  @override
  String get subscription_planDurationQuarter => '3 months';

  @override
  String get subscription_planDurationMonth => '1 month';

  @override
  String get subscription_bestValue => 'Best Value';

  @override
  String get subscription_unitDay => 'day';

  @override
  String get subscription_unitWeek => 'week';

  @override
  String get subscription_unitMonth => 'month';

  @override
  String get subscription_unitYear => 'year';

  @override
  String get subscription_trialPrefix => 'Free trial ';

  @override
  String get subscription_title => 'Upgrade to Ingredient Detective Pro';

  @override
  String get subscription_loadError => 'Could not load subscription options';

  @override
  String get subscription_retryHint => 'Please try again later';

  @override
  String get subscription_infoTitle => 'Subscription Info';

  @override
  String get subscription_infoContent =>
      'Subscribe to unlock: photo analysis, album upload analysis, manual ingredient input.\nPayment will be charged to your iTunes account. Subscription auto-renews within 24 hours before the current period ends. Manage or cancel auto-renewal in your iTunes account settings.';

  @override
  String get subscription_termsOfService => 'Terms of Service';

  @override
  String get subscription_privacyPolicy => 'Privacy Policy';

  @override
  String get subscription_restorePurchases => 'Restore Purchases';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo, then renews at $price. Cancel anytime.';
  }

  @override
  String get subscription_subscribeNow => 'Subscribe Now';

  @override
  String get profile_defaultUserName => 'User';

  @override
  String get profile_loggedInUser => 'Signed in';

  @override
  String get profile_emailBound => 'Verified';

  @override
  String get profile_supabaseAccount => 'Supabase account';

  @override
  String get profile_healthProfileEnabled =>
      'Health profile active. Analysis will include personalized tips based on your health data.';

  @override
  String get profile_healthProfileDisabled =>
      'Complete your health profile for more accurate assessment of sugar, salt, and additives for your needs.';

  @override
  String get profile_editHealthInfo => 'Edit Health Info';

  @override
  String get profile_addHealthInfo => 'Add Health Info';

  @override
  String get profile_healthInfoTitle => 'Health Information';

  @override
  String get profile_healthInfoSubtitle =>
      'This data directly impacts dietary alerts and risk warnings from the model.';

  @override
  String get profile_statsTitle => 'Usage Stats';

  @override
  String get profile_statsSubtitle =>
      'Based on analysis records synced to this account.';

  @override
  String get profile_analysisCount => 'Analyses';

  @override
  String get profile_healthyFood => 'Healthy';

  @override
  String get profile_attentionFood => 'Watch';

  @override
  String get profile_accountSection => 'Account & Services';

  @override
  String get profile_accountSectionDesc =>
      'Manage your account, view guides, and understand data usage.';

  @override
  String get profile_helpDesc =>
      'Upload, recognition, analysis, and history guide';

  @override
  String get profile_privacyPolicyDesc =>
      'How we handle health data, images, and analysis results';

  @override
  String get profile_icpRecord => 'ICP Record';

  @override
  String get profile_deleteAccountDesc =>
      'Permanently delete account and all analysis history';

  @override
  String get profile_signOutDesc => 'Sign out and return to login page';

  @override
  String get profile_pro => 'Ingredient Detective Pro';

  @override
  String get profile_upgradePro => 'Upgrade to Pro';

  @override
  String get profile_proActive => 'Active';

  @override
  String get profile_proInactive => 'Inactive';

  @override
  String get profile_proEnabledDesc =>
      'Active — image upload and text analysis unlocked';

  @override
  String get profile_proDisabledDesc =>
      'Inactive — subscribe to unlock camera, gallery, and manual input analysis';

  @override
  String get profile_checkingStatus => 'Checking subscription status...';

  @override
  String get profile_signOutTitle => 'Sign Out';

  @override
  String get profile_signOutContent =>
      'You\'ll need to sign in again to use analysis features. Confirm sign out?';

  @override
  String get profile_cancel => 'Cancel';

  @override
  String get profile_signOutConfirm => 'Sign Out';

  @override
  String get profile_deleteAccountTitle => 'Delete Account';

  @override
  String get profile_deleteAccountContent =>
      'Your account, all analysis history, and health info will be permanently deleted and cannot be recovered. Confirm?';

  @override
  String get profile_deleteAccountConfirm => 'Confirm Delete';

  @override
  String get profile_finalConfirmTitle => 'Final Confirmation';

  @override
  String get profile_finalConfirmContent =>
      'This action is irreversible. Confirming will immediately delete your account and all data.';

  @override
  String get profile_thinkAgain => 'Think again';

  @override
  String get profile_accountDeleted => 'Account deleted';

  @override
  String get profile_deleteFailed => 'Delete failed: ';

  @override
  String get profile_healthDialogTitle => 'Personal & Health Info';

  @override
  String get profile_nickname => 'Nickname';

  @override
  String get profile_gender => 'Gender';

  @override
  String get profile_height => 'Height (cm)';

  @override
  String get profile_weight => 'Weight (kg)';

  @override
  String get profile_healthHistory => 'Health History';

  @override
  String get profile_healthHistoryHint =>
      'E.g., hypertension, glucose intolerance, kidney disease (optional)';

  @override
  String get profile_healthNote =>
      'Analysis uses this data for personalized tips, such as high-sugar or high-salt ingredient alerts.';

  @override
  String get profile_healthConsent =>
      'I agree to send the health information above to a third-party AI service solely for generating this analysis.';

  @override
  String get profile_healthConsentRequired =>
      'Please read and agree to the health data notice first.';

  @override
  String get profile_save => 'Save';

  @override
  String get profile_ok => 'OK';

  @override
  String get profile_male => 'Male';

  @override
  String get profile_female => 'Female';

  @override
  String get profile_otherGender => 'Other';

  @override
  String get profile_noDisclose => 'Prefer not to say';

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
    return 'History: $v';
  }

  @override
  String get profile_noHealthData =>
      'Add health info for personalized dietary alerts in your analysis results.';

  @override
  String get profile_helpTitle => 'Help';

  @override
  String get profile_helpStep1 =>
      '1. Upload a food package image or manually enter ingredients on the Analysis page.';

  @override
  String get profile_helpStep2 =>
      '2. The system extracts ingredient text, then the model performs item-by-item analysis.';

  @override
  String get profile_helpStep3 =>
      '3. If you\'ve added health info, results will include personalized dietary alerts.';

  @override
  String get profile_helpStep4 =>
      '4. Every analysis is auto-saved to your account\'s history.';

  @override
  String get profile_loginPromptTitle => 'Sign in for Full Features';

  @override
  String get profile_loginPromptDesc =>
      'Sign in to view analysis history, manage your health profile, and get personalized dietary alerts.';

  @override
  String get profile_loginButton => 'Sign In / Sign Up';

  @override
  String get ocr_review_title => 'Review Ingredients';

  @override
  String ocr_review_description(Object count) {
    return 'Below is the OCR result. You can edit or add content before starting analysis.\nOCR identified $count ingredients.';
  }

  @override
  String get ocr_review_enterContent => 'Please enter ingredient content';

  @override
  String get ocr_review_productName => 'Product Name (optional)';

  @override
  String get ocr_review_productNameHint => 'e.g., Flavored Yogurt';

  @override
  String get ocr_review_ingredients => 'Ingredients';

  @override
  String get ocr_review_ingredientsHint =>
      'e.g., wheat flour, sugar, vegetable oil, salt, flavoring';

  @override
  String get ocr_review_delimiterHint =>
      'Tip: Separate ingredients with commas, semicolons, or line breaks. Nutrition info (protein, fat, etc.) can also be kept for a more complete analysis.';

  @override
  String get ocr_review_proOnly => 'Pro Members Only';

  @override
  String get ocr_review_later => 'Later';

  @override
  String get ocr_review_upgradePro => 'Upgrade to Pro';

  @override
  String get ocr_review_back => 'Back';

  @override
  String get ocr_review_analyzing => 'Analyzing…';

  @override
  String get ocr_review_startAnalysis => 'Start Analysis';

  @override
  String get ocr_review_analysisFailed => 'Analysis failed: ';

  @override
  String get login_forgotPasswordUnavailable =>
      'Self-service password reset is not available yet. Please contact support@ingredient-detective.com from your registered email.';
}
