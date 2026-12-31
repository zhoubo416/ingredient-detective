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
  String get analysis_personalizedAdvice => 'Advice for you';

  @override
  String get analysis_streamAdvice => 'Preparing dietary advice…';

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
  String get guest_trial =>
      'Try one free analysis as a guest. Results aren’t saved.';

  @override
  String get guest_mealUpload =>
      'After confirmation, your meal photo will be sent to Qwen. Avoid photos containing personal information.';

  @override
  String get camera_loginPrompt => 'Free trial used. Sign in to analyze more.';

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
  String get camera_recommended => 'Photograph label';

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
  String get camera_photoTipsTitle => 'How to get a clearer photo';

  @override
  String get camera_mealTips =>
      'Fit the whole plate in the frame. You can photograph several dishes together and adjust each portion afterwards.';

  @override
  String get camera_mealNote =>
      'Oil and hidden ingredients are hard to see. The calorie range is an estimate.';

  @override
  String get camera_packageTips =>
      'Flatten the package and face the camera straight at the label. Avoid glare and include the entire ingredient list.';

  @override
  String get camera_packageNote =>
      'Check and edit the ingredients before reviewing processing, label notes and dietary advice.';

  @override
  String get login_subtitleSignUp => 'Create an account to get started';

  @override
  String get login_subtitleSignIn =>
      'Sign in to save and revisit your analyses.';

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
  String get history_all => 'All';

  @override
  String get history_meals => 'Calories';

  @override
  String get history_adjusted => 'Portion adjusted';

  @override
  String get history_title => 'Analysis History';

  @override
  String get history_description =>
      'Tap for details, pull to refresh or swipe left to delete.';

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
      'Take a meal or ingredient photo to save your first result.';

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
  String get duel_loginPrompt => 'Sign in to duel';

  @override
  String get duel_loginDesc =>
      'Collect cards, challenge other detectives and review your match reports.';

  @override
  String get camera_ocrUnavailable =>
      'Text recognition is unavailable. Try again later or enter ingredients manually.';

  @override
  String get history_loginPrompt => 'Sign in to view analysis history';

  @override
  String get history_loginDesc =>
      'Sign in to review calories, adjust portions and revisit ingredient analyses.';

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
  String get profile_signOutDesc => 'Sign out and continue as a guest';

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
      'You’ll need to sign in again to view your history. Sign out?';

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

  @override
  String get common_ok => 'OK';

  @override
  String get common_close => 'Close';

  @override
  String get common_view => 'View';

  @override
  String get common_remove => 'Remove';

  @override
  String get common_undo => 'Undo';

  @override
  String get common_failed => 'Please try again later.';

  @override
  String get common_loadFailed => 'Could not load. Please try again.';

  @override
  String get home_feedback => 'Feedback';

  @override
  String get home_duels => 'Duels';

  @override
  String get home_duelTitle => 'Detective Duels';

  @override
  String get camera_unavailable => 'No camera available.';

  @override
  String get camera_initFailure => 'Could not start the camera.';

  @override
  String get camera_takeFailure => 'Could not take a photo.';

  @override
  String get camera_pickFailure => 'Could not select the photo.';

  @override
  String get camera_frameMeal => 'Fit the whole meal in the frame.';

  @override
  String get camera_frameLabel => 'Fit the full ingredient list in the frame.';

  @override
  String get camera_capture => 'Take a photo';

  @override
  String get camera_angle =>
      'Photograph the whole plate from above at an angle in good light.';

  @override
  String get camera_center =>
      'Center the ingredient list and keep all the text in focus.';

  @override
  String get camera_switch => 'Switch camera';

  @override
  String get camera_quotaLoading => 'Checking daily limit…';

  @override
  String get camera_quick => 'Quick scan';

  @override
  String get camera_meal => 'Meal calories';

  @override
  String get camera_label => 'Food label';

  @override
  String get camera_question => 'How many calories?';

  @override
  String get camera_selectLabel => 'Select a label photo';

  @override
  String get camera_nutrients =>
      'Photograph the full plate to estimate calories, protein, fat and carbs.';

  @override
  String get camera_clearLabel =>
      'Choose a clear image of the entire ingredient list.';

  @override
  String get camera_selectPhoto => 'Choose photo';

  @override
  String get camera_takeMeal => 'Photograph meal';

  @override
  String get camera_mealCost =>
      'Confirm to upload. Successful recognition uses one analysis.';

  @override
  String get camera_cardRule =>
      'Only analyses from photos can create cards for duels.';

  @override
  String get meal_breakfast => 'Breakfast';

  @override
  String get meal_lunch => 'Lunch';

  @override
  String get meal_dinner => 'Dinner';

  @override
  String get meal_snack => 'Snack';

  @override
  String get meal_energy => 'Calories';

  @override
  String get meal_carbs => 'Carbs';

  @override
  String get meal_fat => 'Fat';

  @override
  String get meal_protein => 'Protein';

  @override
  String get meal_grams => 'g';

  @override
  String get meal_kcal => 'kcal';

  @override
  String get meal_unchanged => 'About the same as the original meal';

  @override
  String meal_more(Object amount) {
    return '$amount more than the original meal';
  }

  @override
  String meal_less(Object amount) {
    return '$amount less than the original meal';
  }

  @override
  String get meal_recheck => 'Check the food and portion sizes.';

  @override
  String meal_tip(Object food, Object nutrient) {
    return 'To adjust $nutrient, start with the largest source, $food.';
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
  String get meal_editTime => 'Edit meal time';

  @override
  String get meal_future => 'Meal time cannot be in the future.';

  @override
  String get meal_timeAuto =>
      'Changing the time updates the meal type. You can still select it manually.';

  @override
  String get meal_time => 'Meal time';

  @override
  String get meal_prev => 'Previous day';

  @override
  String get meal_next => 'Next day';

  @override
  String meal_today(Object count) {
    return 'Today’s intake · Meals counted: $count';
  }

  @override
  String meal_day(Object count) {
    return 'Daily intake · Meals counted: $count';
  }

  @override
  String meal_estimate(Object value) {
    return '≈ $value kcal';
  }

  @override
  String meal_range(Object range) {
    return 'Estimated range: $range kcal';
  }

  @override
  String get meal_selectionTime =>
      'Photo time unavailable. Using the selection time.';

  @override
  String get meal_photoTime => 'Using the time the photo was taken.';

  @override
  String get meal_badPhoto =>
      'Cannot read the photo. Select a JPEG or PNG image.';

  @override
  String get meal_noFood => 'No food detected. Try a clearer meal photo.';

  @override
  String get meal_quota =>
      'Daily limit reached. Try tomorrow or redeem points for more analyses.';

  @override
  String get meal_invalid =>
      'No reliable estimate. Try taking a photo from another angle.';

  @override
  String get meal_failed =>
      'Estimate unavailable. Check your connection and try again.';

  @override
  String get meal_confirm => 'Confirm meal photo';

  @override
  String get meal_title => 'Calorie estimate';

  @override
  String get meal_review => 'Estimate this meal';

  @override
  String get meal_uploadNotice =>
      'After confirmation, your meal photo and any health profile you agreed to share will be sent to Qwen. Our server stores the estimate but not the photo. Avoid photos containing personal information.';

  @override
  String get meal_cost => 'Successful recognition uses one analysis.';

  @override
  String get meal_busy => 'Identifying food…';

  @override
  String get meal_send => 'Upload and estimate';

  @override
  String get meal_again => 'Estimate again';

  @override
  String get meal_reselect => 'Choose another photo';

  @override
  String get meal_weight => 'Amount eaten';

  @override
  String get meal_weightHint => 'Enter between 0.1 and 10000 g';

  @override
  String get meal_unsaved => 'Unsaved changes';

  @override
  String get meal_discard => 'Discard changes';

  @override
  String meal_saved(Object date, Object type) {
    return 'Saved for $date · $type';
  }

  @override
  String get meal_advice => 'Dietary tips';

  @override
  String get meal_include => 'Include in daily intake';

  @override
  String get meal_includeHint =>
      'Count calories and nutrients using current portions.';

  @override
  String get meal_excludeHint =>
      'Save the estimate without adding it to totals.';

  @override
  String get meal_scale => 'Scale remaining foods from their original portions';

  @override
  String get meal_half => 'Half';

  @override
  String get meal_one => 'Single';

  @override
  String get meal_two => 'Double';

  @override
  String get meal_items => 'Food details';

  @override
  String get meal_edit => 'Tap a food to edit its weight.';

  @override
  String get meal_autoSave =>
      'Tap a food to edit its weight. Changes are saved automatically without using another analysis.';

  @override
  String get meal_saveFailed => 'Could not save. Tap to retry.';

  @override
  String get meal_restore => 'Restore original meal';

  @override
  String get meal_editWeight => 'Edit weight';

  @override
  String meal_removed(Object food) {
    return 'Removed $food';
  }

  @override
  String get meal_disclaimer =>
      'Photos cannot show exact portions, oil or sauces. Calories and nutrients are estimates, not medical advice.';

  @override
  String get meal_back => 'Back to history';

  @override
  String get meal_new => 'Photograph another meal';

  @override
  String get history_today => 'Today';

  @override
  String get history_daily => 'Day view';

  @override
  String get history_recent => 'Recent';

  @override
  String get history_excluded => 'Excluded from intake';

  @override
  String history_counted(Object value) {
    return 'Included ≈ $value kcal';
  }

  @override
  String history_moved(Object date) {
    return 'Moved to $date';
  }

  @override
  String get history_emptyDay => 'No matching records for this day';

  @override
  String get duel_alreadyMinted => 'This analysis already has a card.';

  @override
  String get duel_unverifiedError =>
      'Cards from manual entries cannot be listed.';

  @override
  String get duel_full =>
      'No free slots. Withdraw a card or redeem points for a slot.';

  @override
  String get duel_alreadyListed => 'This card is already on the market.';

  @override
  String get duel_usedError => 'This card has already fought.';

  @override
  String get duel_defendedError =>
      'This card has already been challenged and cannot be listed again.';

  @override
  String get duel_limit =>
      'No duels left today. Try tomorrow or redeem points.';

  @override
  String get duel_own => 'You cannot challenge your own card.';

  @override
  String get duel_insufficient => 'Not enough points';

  @override
  String get duel_maxError => 'Maximum level reached.';

  @override
  String get duel_closed => 'Listing closed. Try another card.';

  @override
  String get duel_missing => 'No ingredients available for this card.';

  @override
  String get duel_points => 'Detective points';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return 'Wins $wins · Losses $losses · Draws $draws';
  }

  @override
  String get duel_redeem => 'Redeem points';

  @override
  String get duel_analyses => 'Scans today';

  @override
  String get duel_today => 'Duels today';

  @override
  String get duel_slots => 'Market slots';

  @override
  String get duel_cards => 'My cards';

  @override
  String get duel_market => 'Market';

  @override
  String get duel_reports => 'Results';

  @override
  String get duel_empty => 'No cards yet';

  @override
  String get duel_emptyHint =>
      'Scan a label or choose a photo. Tap Create card at the bottom of the results.';

  @override
  String get duel_listed => 'Listed';

  @override
  String get duel_unverified => 'Collection only';

  @override
  String get duel_challenged => 'Already challenged';

  @override
  String get duel_list => 'List card';

  @override
  String get duel_listings => 'My listings';

  @override
  String get duel_keep => 'A winning defender stays on the market.';

  @override
  String get duel_flipHint => 'Only card backs are visible until the reveal.';

  @override
  String get duel_marketEmpty => 'No cards to challenge';

  @override
  String get duel_wait =>
      'List a card and wait for other detectives to challenge you.';

  @override
  String duel_challenges(Object count) {
    return 'Challenges: $count';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return 'Ingredients $ingredients · Additives $additives';
  }

  @override
  String get duel_yours => 'Your listing';

  @override
  String get duel_withdraw => 'Withdraw';

  @override
  String get duel_challenge => 'Challenge';

  @override
  String get duel_noResults => 'No results yet';

  @override
  String get duel_start =>
      'Choose a card from the market, compare health or harm and flip to see the result.';

  @override
  String get duel_drawShort => 'Draw';

  @override
  String get duel_win => 'Win';

  @override
  String get duel_loss => 'Loss';

  @override
  String get duel_attacked => 'I challenged';

  @override
  String get duel_defended => 'I defended';

  @override
  String get duel_health => 'Health';

  @override
  String get duel_harm => 'Harm';

  @override
  String duel_earned(Object points) {
    return '+$points points';
  }

  @override
  String get duel_listQuestion => 'List on the market?';

  @override
  String duel_listConfirm(Object card) {
    return 'List $card with only the back visible. A defending card stays after a win and leaves after a loss or draw. Up to 3 challenges.';
  }

  @override
  String get duel_publish => 'List';

  @override
  String get duel_waiting => 'Listed and waiting for a challenge.';

  @override
  String get duel_listFailed => 'Could not list the card. Try again.';

  @override
  String get duel_withdrawn => 'Listing withdrawn.';

  @override
  String get duel_withdrawFailed => 'Could not withdraw the card. Try again.';

  @override
  String get duel_noVerified => 'No verified cards available to play.';

  @override
  String get duel_failed => 'Challenge failed. Try again.';

  @override
  String get duel_flip => 'Card duel';

  @override
  String get duel_opponent => 'Opponent';

  @override
  String get duel_select => 'Choose your card';

  @override
  String get duel_dimension => 'Choose a score';

  @override
  String get duel_healthMode => 'Health';

  @override
  String get duel_harmMode => 'Harm';

  @override
  String get duel_higherHealth => 'Higher health score wins';

  @override
  String get duel_higherHarm => 'Higher harm score wins';

  @override
  String get duel_mine => 'Mine';

  @override
  String get duel_play => 'Flip cards · Uses one duel';

  @override
  String get duel_rules =>
      'The opponent’s card stays hidden until the server decides the result. Each card can attack once. A winning defender stays listed.';

  @override
  String get duel_draw => 'Draw';

  @override
  String get duel_attackWin => 'Challenge won';

  @override
  String get duel_defenseWin => 'Defense won';

  @override
  String get duel_attackLoss => 'Challenge lost';

  @override
  String get duel_defenseLoss => 'Defense lost';

  @override
  String get duel_youAttack => 'Your attack';

  @override
  String get duel_theyAttack => 'Their attack';

  @override
  String get duel_youDefend => 'Your defense';

  @override
  String get duel_theyDefend => 'Their defense';

  @override
  String get duel_fixed =>
      'Scores are fixed when cards are created. The server decides the result.';

  @override
  String duel_redeemTitle(Object item) {
    return 'Redeem $item?';
  }

  @override
  String duel_price(Object cost) {
    return '$cost points';
  }

  @override
  String get duel_accept => 'Confirm exchange';

  @override
  String duel_redeemed(Object item) {
    return 'Redeemed $item';
  }

  @override
  String get duel_redeemFailed => 'Exchange failed. Try again.';

  @override
  String get duel_earnMore => 'Win more duels to earn enough points.';

  @override
  String get duel_expires =>
      'Earn points in duels. Extra allowances expire at the end of the day.';

  @override
  String get duel_max => 'Maximum';

  @override
  String get duel_pending => 'Redeeming…';

  @override
  String get duel_ingredientCount => 'Ingredients';

  @override
  String get duel_additives => 'Additives';

  @override
  String get duel_highRisk => 'High risk';

  @override
  String get duel_caution => 'Caution';

  @override
  String get duel_verification => 'Verification';

  @override
  String get duel_verified => 'Verified';

  @override
  String get duel_collection => 'Unverified (collection only)';

  @override
  String get duel_attack => 'Attack';

  @override
  String get duel_used => 'Used';

  @override
  String get duel_available => 'One use left';

  @override
  String get duel_defense => 'Defense';

  @override
  String get duel_canList => 'Can be listed once';

  @override
  String get duel_ingredients => 'Full ingredient list';

  @override
  String duel_frozen(Object version) {
    return 'Card scores are fixed at creation (version $version). New rules will not change this card.';
  }

  @override
  String get duel_legendary => 'Legendary';

  @override
  String get duel_epic => 'Epic';

  @override
  String get duel_rare => 'Rare';

  @override
  String get duel_common => 'Common';

  @override
  String get duel_detective => 'Detective';

  @override
  String get duel_reset => 'Resets tomorrow';

  @override
  String get duel_simple => 'Very few ingredients';

  @override
  String get duel_clean => 'No notable concerns';

  @override
  String get duel_reveal => 'Flip to reveal the scores.';

  @override
  String get duel_created => 'Card created. Open My cards in Duels.';

  @override
  String get duel_manual =>
      'Use a photo instead of manual input to create a card.';

  @override
  String get duel_noData => 'No ingredients available for this analysis.';

  @override
  String get duel_mintFailed => 'Could not create the card. Try again.';

  @override
  String get duel_manualHint =>
      'Manual entries cannot become cards. Analyze a photo and create a card at the bottom of the results.';

  @override
  String get duel_added => 'Added to collection';

  @override
  String get duel_create => 'Turn this analysis into a card';

  @override
  String get duel_listHint =>
      'Open Duels to list your card for others to challenge.';

  @override
  String get duel_canTrade => 'List it in Duels.';

  @override
  String get duel_cardHint =>
      'The card keeps this score. Only clues on its back are visible on the market.';

  @override
  String get duel_mint => 'Create card';

  @override
  String get auth_invalid => 'Incorrect email or password.';

  @override
  String get auth_registered => 'Email already registered. Sign in instead.';

  @override
  String get auth_unavailable => 'Service unavailable. Try again later.';

  @override
  String get profile_version => 'Current version';

  @override
  String get profile_update => 'Check for updates';

  @override
  String get profile_appStore => 'Update the app from the App Store.';

  @override
  String get profile_upToDate => 'Your app is up to date.';

  @override
  String get profile_checking => 'Checking for updates…';

  @override
  String get update_downloadError => 'Download failed';

  @override
  String get update_browser =>
      'Open the download page in your browser instead.';

  @override
  String get update_retry =>
      'Download failed. Check your connection and try again.';

  @override
  String get update_open => 'Open download page';

  @override
  String get update_permission => 'Installation permission required';

  @override
  String get update_installHelp =>
      'Allow this app to install updates in system settings and try again.';

  @override
  String get update_busy => 'Downloading update';

  @override
  String get update_available => 'Update available';

  @override
  String get update_changes =>
      'This update includes improvements and bug fixes.';

  @override
  String get update_distributor =>
      'This update from Pgyer replaces the current version and keeps your analysis history.';

  @override
  String get update_now => 'Update now';

  @override
  String get permission_camera => 'Camera access required';

  @override
  String get permission_photos => 'Photo access required';

  @override
  String get permission_cameraPurpose =>
      'Use the camera to photograph meals or ingredient lists for analysis.';

  @override
  String get permission_photosPurpose =>
      'Select photos of meals or ingredient lists for analysis.';

  @override
  String get permission_hint =>
      'Allow access for this app in your device settings, then return and try again.';

  @override
  String get permission_closeApp => 'Close app';
}
