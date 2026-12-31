// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get common_cancel => '취소';

  @override
  String get common_confirm => '확인';

  @override
  String get common_back => '뒤로';

  @override
  String get common_save => '저장';

  @override
  String get common_loading => '로딩 중...';

  @override
  String get common_error => '오류가 발생했습니다';

  @override
  String get common_retry => '다시 시도';

  @override
  String get home_title => '배합 탐정';

  @override
  String get home_scanButton => '스캔';

  @override
  String get home_inputButton => '직접 입력';

  @override
  String get profile_language => '언어';

  @override
  String get profile_signOut => '로그아웃';

  @override
  String get profile_healthProfile => '건강 프로필';

  @override
  String get profile_editProfile => '건강 정보 수정';

  @override
  String get profile_subscription => '구독';

  @override
  String get profile_help => '도움말';

  @override
  String get profile_privacyPolicy => '개인정보 처리방침';

  @override
  String get profile_deleteAccount => '계정 삭제';

  @override
  String get analysis_score => '성분 건강도';

  @override
  String get analysis_compliance => '라벨 확인';

  @override
  String get analysis_complianceNoObviousIssue => '뚜렷한 문제는 발견되지 않았습니다';

  @override
  String get analysis_complianceCheckLabel => '라벨 확인을 권장합니다';

  @override
  String get analysis_complianceInsufficient => '정보 부족';

  @override
  String get analysis_scoreBasis => '평가 근거';

  @override
  String get analysis_scoreBasisHighRiskAdditive => '고위험 첨가물';

  @override
  String get analysis_scoreBasisCautionAdditive => '주의가 필요한 첨가물';

  @override
  String get analysis_scoreBasisAdditiveCount => '첨가물이 많음';

  @override
  String get analysis_scoreBasisSugarFirst => '당류가 상위 3위 안에 포함';

  @override
  String get analysis_scoreBasisSaltFirst => '소금/나트륨이 상위 3위 안에 포함';

  @override
  String get analysis_scoreBasisFatFirst => '유지류가 상위 3위 안에 포함';

  @override
  String get analysis_scoreBasisUltraProcessed => '향료·착색료·증점제가 모두 포함됨';

  @override
  String get analysis_scoreBasisProcessingHigh => '가공도가 높음';

  @override
  String get analysis_basisVerified => '근거';

  @override
  String get analysis_basisUnverified => '모델 판단';

  @override
  String get analysis_streamWaitingHeader => '원재료 목록을 읽는 중…';

  @override
  String get analysis_streamGenerating => '성분을 하나씩 분석하는 중…';

  @override
  String analysis_quotaRemaining(Object count) {
    return '오늘 $count회 남음';
  }

  @override
  String get analysis_quotaExceeded => '오늘 횟수를 모두 사용했습니다. 내일 다시 시도해 주세요.';

  @override
  String get analysis_rateLimited => '요청이 너무 많습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get analysis_cachedHint => '같은 원재료 목록을 이미 분석해 결과를 재사용했습니다';

  @override
  String get analysis_retry => '다시 시도';

  @override
  String get analysis_errorGeneric => '분석에 실패했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get analysis_errorTimeout => '분석 시간이 초과되었습니다. 다시 시도해 주세요.';

  @override
  String get analysis_errorOutput => '모델 응답 형식이 올바르지 않습니다. 다시 시도해 주세요.';

  @override
  String get analysis_errorNoIngredients =>
      '원재료를 인식하지 못했습니다. 다시 촬영하거나 직접 입력해 주세요.';

  @override
  String get analysis_errorImageTooLarge =>
      '이미지가 너무 크거나 지원하지 않는 형식입니다. 압축 후 다시 시도해 주세요.';

  @override
  String get analysis_warnings => '주의사항';

  @override
  String get analysis_overallAssessment => '종합 평가';

  @override
  String get analysis_personalizedAdvice => '맞춤 식단 조언';

  @override
  String get analysis_streamAdvice => '식단 조언을 정리하고 있어요…';

  @override
  String get analysis_recommendations => '종합 제안';

  @override
  String get analysis_ingredients => '성분 분석';

  @override
  String get analysis_processing => '가공도';

  @override
  String get error_sessionExpired => '세션이 만료되었습니다. 다시 로그인해 주세요.';

  @override
  String get error_ocrFailed => 'OCR 인식 실패';

  @override
  String get error_analysisFailed => '분석 실패';

  @override
  String get error_networkError => '네트워크 오류. 연결을 확인해 주세요.';

  @override
  String get error_unknown => '알 수 없는 오류가 발생했습니다';

  @override
  String get error_unauthorized => '이 작업에 대한 권한이 없습니다';

  @override
  String get error_fetchHistoryFailed => '기록 불러오기 실패';

  @override
  String get error_deleteFailed => '삭제 실패';

  @override
  String get error_accountDeleteFailed => '계정 삭제 실패';

  @override
  String get error_subscriptionFailed => '구독 상태 조회 실패';

  @override
  String get error_syncSubscriptionFailed => '구독 상태 동기화 실패';

  @override
  String get error_notConfigured => '백엔드 API가 구성되지 않았습니다';

  @override
  String get error_analysisResultFailed => '분석 결과 조회 실패';

  @override
  String get home_startAnalysis => '분석 시작';

  @override
  String get home_history => '기록';

  @override
  String get home_profile => '프로필';

  @override
  String get home_tagline => '원료 스캔, 건강 평가 획득';

  @override
  String get home_permissionTest => '권한 테스트';

  @override
  String get home_analysisTab => '스캔';

  @override
  String get home_historyTab => '기록';

  @override
  String get guest_trial => '게스트는 1회 무료로 분석할 수 있습니다. 결과는 저장되지 않습니다.';

  @override
  String get guest_mealUpload =>
      '확인하면 식사 사진이 Qwen으로 전송됩니다. 개인 정보가 담긴 사진은 피하세요.';

  @override
  String get camera_loginPrompt => '무료 체험을 사용했습니다. 계속하려면 로그인하세요.';

  @override
  String get camera_loginRegister => '로그인 / 계정 만들기';

  @override
  String get camera_proExclusive => 'Pro 전용';

  @override
  String get camera_proDescription =>
      '성분 분석은 Pro 회원 전용 기능입니다(사진 분석, 앨범 업로드, 수동 입력 포함). 기록 및 프로필 등 다른 기능은 계속 사용할 수 있습니다.';

  @override
  String get camera_later => '나중에';

  @override
  String get camera_upgradePro => 'Pro 업그레이드';

  @override
  String get camera_cropTitle => '원재료 영역 선택';

  @override
  String get camera_confirm => '확인';

  @override
  String get camera_ocrFailedMessage =>
      '이미지에서 원재료 텍스트를 인식하지 못했습니다. 더 선명한 원재료표 사진을 찍거나 직접 입력해 주세요.';

  @override
  String get camera_ocrError => 'OCR 인식 실패';

  @override
  String get camera_manualInputError => '하나 이상의 원재료를 입력해 주세요';

  @override
  String get camera_manualInputTitle => '원재료 수동 입력';

  @override
  String get camera_imagePrefix => '이미지:';

  @override
  String get camera_productName => '제품명(선택사항)';

  @override
  String get camera_ingredientsLabel => '원재료';

  @override
  String get camera_ingredientsHint => '예: 밀가루, 설탕, 식물성 기름, 소금, 향료';

  @override
  String get camera_continueAnalysis => '분석 계속';

  @override
  String get camera_error => '오류';

  @override
  String get camera_preparing => '분석 준비 중';

  @override
  String get camera_whatYouGet => '제공 기능';

  @override
  String get camera_healthScoreTitle => '건강 점수 및 종합 평가';

  @override
  String get camera_healthScoreDesc => '식품의 가치를 먼저 확인하고 구매를 결정하세요.';

  @override
  String get camera_ingredientAnalysisTitle => '성분별 분석';

  @override
  String get camera_ingredientAnalysisDesc =>
      '단순히 이름을 식별하는 것을 넘어 각 성분의 실제 의미를 설명합니다.';

  @override
  String get camera_healthReminderTitle => '건강 정보 연계 알림';

  @override
  String get camera_healthReminderDesc =>
      '혈당 관리, 체중 감량 또는 만성 질환 관리에 더 구체적인 팁을 제공합니다.';

  @override
  String get camera_proActive => 'Pro가 활성화되었습니다. 사진 및 텍스트 분석이 해제되었습니다.';

  @override
  String get camera_proLocked => 'Pro가 활성화되지 않았습니다. 분석 기능이 잠겨 있습니다.';

  @override
  String get camera_upgrade => '업그레이드';

  @override
  String get camera_takePhotoDesc => '카메라 미리보기로 원재료표를 직접 촬영합니다.';

  @override
  String get camera_recommended => '원재료 표시 촬영';

  @override
  String get camera_fromGallery => '앨범';

  @override
  String get camera_galleryDesc => '저장된 패키지 이미지를 업로드하여 인식 및 분석을 진행합니다.';

  @override
  String get camera_manualInputDesc => '선명한 이미지가 없을 때 제품명과 원재료 텍스트를 직접 입력하세요.';

  @override
  String get camera_manualInputButton => '직접 입력';

  @override
  String get camera_photoTipsTitle => '더 정확하게 찍는 방법';

  @override
  String get camera_mealTips =>
      '음식이 가려지지 않도록 접시 전체를 담아 주세요. 여러 요리를 함께 찍고 나중에 각각의 양을 조절할 수 있어요.';

  @override
  String get camera_mealNote =>
      '사진으로 기름의 양과 숨은 재료를 파악하기 어려워 열량은 참고용으로만 사용해 주세요.';

  @override
  String get camera_packageTips =>
      '포장지를 평평하게 펴고 빛 반사를 피해 원재료명 전체가 보이도록 정면에서 찍어 주세요.';

  @override
  String get camera_packageNote =>
      '인식된 원재료를 확인하고 수정한 뒤 가공 정도와 표시 사항, 식단 조언을 확인할 수 있어요.';

  @override
  String get login_subtitleSignUp => '계정을 만들어 시작하세요';

  @override
  String get login_subtitleSignIn => '로그인하면 분석 결과를 저장하고 다시 볼 수 있습니다.';

  @override
  String get login_emailLogin => '이메일로 로그인';

  @override
  String get login_emailLabel => '이메일';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired => '이메일을 입력해 주세요';

  @override
  String get login_emailInvalid => '유효한 이메일을 입력해 주세요';

  @override
  String get login_passwordLabel => '비밀번호';

  @override
  String get login_passwordHint => '6자 이상';

  @override
  String get login_passwordRequired => '비밀번호를 입력해 주세요';

  @override
  String get login_passwordMinLength => '비밀번호는 최소 6자 이상이어야 합니다';

  @override
  String get login_confirmPasswordLabel => '비밀번호 확인';

  @override
  String get login_confirmPasswordHint => '비밀번호 다시 입력';

  @override
  String get login_confirmPasswordRequired => '비밀번호를 다시 입력해 주세요';

  @override
  String get login_passwordsNotMatch => '비밀번호가 일치하지 않습니다';

  @override
  String get login_forgotPassword => '비밀번호를 잊으셨나요?';

  @override
  String get login_forgotPasswordTitle => '비밀번호 재설정';

  @override
  String get login_forgotPasswordLabel => '이메일';

  @override
  String get login_forgotPasswordHint => '등록된 이메일 입력';

  @override
  String get login_forgotPasswordSend => '재설정 이메일 보내기';

  @override
  String get login_forgotPasswordInvalidEmail => '유효한 이메일 주소를 입력해 주세요';

  @override
  String get login_signUpButton => '계정 만들기';

  @override
  String get login_signInButton => '로그인';

  @override
  String get login_toggleSignUp => '계정이 없으신가요? 가입하기';

  @override
  String get login_toggleSignIn => '이미 계정이 있으신가요? 로그인';

  @override
  String get login_agreementSignUp => '가입하면 다음에 동의하게 됩니다';

  @override
  String get login_agreementSignIn => '계속하면 다음에 동의하게 됩니다';

  @override
  String get login_termsOfService => '이용약관';

  @override
  String get login_privacyPolicy => '개인정보 처리방침';

  @override
  String get login_and => '및';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed => 'Google 로그인 실패. 다시 시도해 주세요';

  @override
  String get login_appleFailed => 'Apple 로그인 실패. 다시 시도해 주세요';

  @override
  String get analysis_scoreExcellent => '우수';

  @override
  String get analysis_scoreGood => '양호';

  @override
  String get analysis_scoreFair => '보통';

  @override
  String get analysis_scorePoor => '주의';

  @override
  String get analysis_processingLight => '경도 가공';

  @override
  String get analysis_processingMedium => '중도 가공';

  @override
  String get analysis_processingHigh => '고도 가공';

  @override
  String get analysis_processingUnknown => '알 수 없음';

  @override
  String get analysis_ingredientHigh => '고위험';

  @override
  String get analysis_ingredientSafe => '안전';

  @override
  String get analysis_ingredientCaution => '주의';

  @override
  String get analysis_ingredientAdditive => '첨가물';

  @override
  String get analysis_ingredientNormal => '일반';

  @override
  String get analysis_unknownFood => '알 수 없는 식품';

  @override
  String get analysis_pendingModel => '모델 응답 대기 중';

  @override
  String get analysis_processingLabel => '가공';

  @override
  String get analysis_resultTitle => '분석 결과';

  @override
  String get analysis_ingredientSection => '원재료 분석';

  @override
  String get analysis_fieldFunction => '역할';

  @override
  String get analysis_fieldNutrition => '영양가';

  @override
  String get analysis_fieldComplianceProcessing => '규정 준수/가공';

  @override
  String get analysis_fieldRisk => '위험';

  @override
  String get analysis_fieldAdvice => '제안';

  @override
  String get analysis_expandAll => '모든 원재료 보기';

  @override
  String get analysis_collapseAll => '원재료 접기';

  @override
  String analysis_itemsRemaining(Object count) {
    return '$count개 항목의 원재료가 접혀 있습니다';
  }

  @override
  String get analysis_generatingDetails => '상세 원재료 분석을 생성 중입니다. 잠시 기다려 주세요.';

  @override
  String get analysis_noDetails => '상세 원재료 정보가 아직 없습니다.';

  @override
  String get analysis_detailFailed => '상세 분석 생성 실패';

  @override
  String get analysis_detailGenerating => '상세 분석을 보충 중입니다';

  @override
  String get analysis_detailError => '상세 결과 새로고침 오류';

  @override
  String get analysis_detailFailedMessage =>
      '모델이 사용 가능한 구조화된 결과를 반환하지 않았습니다. 분석을 다시 시작해 주세요.';

  @override
  String get analysis_detailGeneratingMessage =>
      '잠정 결과가 표시되었습니다. 각 원재료의 기능 분석을 보충 중입니다. 이 페이지에 머물거나 수동으로 새로고침하세요.';

  @override
  String get analysis_detailErrorMessage =>
      '최근 새로고침이 실패했지만 표시된 결과에는 영향을 미치지 않습니다. 나중에 다시 시도해 주세요.';

  @override
  String get analysis_generating => '생성 중';

  @override
  String get analysis_refetch => '결과 다시 가져오기';

  @override
  String get analysis_refreshDetails => '세부 정보 새로고침';

  @override
  String get analysis_extraInfo => '추가 정보';

  @override
  String get analysis_extraDesc => '추가 클레임 분석 및 새로고침 상태를 표시합니다.';

  @override
  String get analysis_disclaimer => '면책 조항';

  @override
  String get analysis_disclaimerContent =>
      '이 분석은 AI 모델이 원재료 목록과 공개 자료를 바탕으로 생성한 참고 정보이며, 의학적·법적 조언이 아닙니다.\n식품 첨가물 정보는 GB 2760-2024 및 공개 자료를 참조합니다.\n법규 준수 여부는 감독 기관과 제품 라벨을 기준으로 판단합니다.\n특정 건강 상태에 대해서는 의사나 영양사와 상담하세요.';

  @override
  String get analysis_reportClaimTitle => '클레임 분석';

  @override
  String get analysis_reportPollTitle => '폴링 상태';

  @override
  String get analysis_reportPollError => '최근 새로고침 오류';

  @override
  String get analysis_reportDetailTitle => '상세 분석 상태';

  @override
  String get analysis_reportDetailError => '상세 원재료 분석 실패';

  @override
  String get analysis_labelCompliance => '규정 준수';

  @override
  String get analysis_labelProcessing => '가공';

  @override
  String get history_sourceImage => '이미지 인식';

  @override
  String get history_sourceManual => '직접 입력';

  @override
  String get history_sourceDefault => '성분 분석';

  @override
  String get history_all => '전체';

  @override
  String get history_meals => '열량';

  @override
  String get history_adjusted => '분량 변경됨';

  @override
  String get history_title => '분석 기록';

  @override
  String get history_description => '눌러서 자세히 보고 아래로 당겨 새로고침하거나 왼쪽으로 밀어 삭제하세요.';

  @override
  String history_metricTotal(Object count) {
    return '누적 $count';
  }

  @override
  String history_metricHealthy(Object count) {
    return '양호 $count';
  }

  @override
  String history_metricAttention(Object count) {
    return '주의 $count';
  }

  @override
  String get history_emptyTitle => '분석 기록이 아직 없습니다';

  @override
  String get history_emptyDesc => '식사나 원재료표를 촬영하면 분석 결과가 저장됩니다.';

  @override
  String get history_deleteTitle => '삭제 확인';

  @override
  String get history_deleteContent => '이 분석 기록을 삭제하시겠습니까?';

  @override
  String get history_delete => '삭제';

  @override
  String get history_deleteSuccess => '삭제 성공';

  @override
  String get history_unnamedProduct => '이름 없는 제품';

  @override
  String history_ingredientCount(Object count) {
    return '$count개 성분';
  }

  @override
  String get duel_loginPrompt => '로그인하고 대결에 참여하세요';

  @override
  String get duel_loginDesc => '카드를 모으고 다른 탐정에게 도전한 뒤 결과를 확인하세요.';

  @override
  String get camera_ocrUnavailable =>
      '문자 인식을 사용할 수 없습니다. 나중에 다시 시도하거나 원재료를 직접 입력하세요.';

  @override
  String get history_loginPrompt => '로그인하여 분석 기록 보기';

  @override
  String get history_loginDesc => '로그인하여 열량 추정과 원재료 분석을 확인하고 분량을 조절하세요.';

  @override
  String get history_loginButton => '로그인 / 계정 만들기';

  @override
  String get history_syncing => '기록 동기화 중...';

  @override
  String history_previewIngredients(Object count) {
    return '$count개 성분 감지됨. 자세히 보려면 탭하세요.';
  }

  @override
  String get history_previewDefault => '전체 성분 분석 및 맞춤 팁 보기';

  @override
  String get subscription_purchaseCancelled => '구매가 취소되었습니다';

  @override
  String get subscription_purchaseFailed => '구매에 실패했습니다. 나중에 다시 시도해 주세요';

  @override
  String get subscription_purchaseError => '구매 실패';

  @override
  String get subscription_restoreSuccess => '구매가 복원되었습니다';

  @override
  String get subscription_restoreNotFound => '복원할 수 있는 구매 내역이 없습니다';

  @override
  String get subscription_restoreFailed => '복원에 실패했습니다. 나중에 다시 시도해 주세요';

  @override
  String get subscription_restoreError => '복원 실패';

  @override
  String get subscription_planAnnual => '연간 회원';

  @override
  String get subscription_planAnnualDesc =>
      '1년간 무제한 사진 분석, 앨범 업로드 및 수동 입력, 개인화된 건강 알림 포함';

  @override
  String get subscription_planQuarterly => '분기 회원';

  @override
  String get subscription_planQuarterlyDesc => '3개월간 무제한 사진 분석, 앨범 업로드 및 수동 입력';

  @override
  String get subscription_planMonthly => '월간 회원';

  @override
  String get subscription_planMonthlyDesc => '무제한 사진 분석, 앨범 업로드 및 수동 입력';

  @override
  String get subscription_planDurationYear => '1년';

  @override
  String get subscription_planDurationQuarter => '3개월';

  @override
  String get subscription_planDurationMonth => '1개월';

  @override
  String get subscription_bestValue => '최고 가치';

  @override
  String get subscription_unitDay => '일';

  @override
  String get subscription_unitWeek => '주';

  @override
  String get subscription_unitMonth => '개월';

  @override
  String get subscription_unitYear => '년';

  @override
  String get subscription_trialPrefix => '무료 체험';

  @override
  String get subscription_title => '배합 탐정 Pro 업그레이드';

  @override
  String get subscription_loadError => '구독 옵션을 불러올 수 없습니다';

  @override
  String get subscription_retryHint => '나중에 다시 시도해 주세요';

  @override
  String get subscription_infoTitle => '구독 안내';

  @override
  String get subscription_infoContent =>
      '구독 시 잠금 해제: 사진 분석, 앨범 업로드 분석, 수동 원재료 입력.\n구매 확인 후 iTunes 계정에서 결제됩니다. 현재 기간 종료 24시간 전에 자동 갱신되며, iTunes 계정 설정에서 관리 또는 취소할 수 있습니다.';

  @override
  String get subscription_termsOfService => '이용약관';

  @override
  String get subscription_privacyPolicy => '개인정보 처리방침';

  @override
  String get subscription_restorePurchases => '구매 복원';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo 이후 $price으로 자동 갱신, 언제든 취소 가능';
  }

  @override
  String get subscription_subscribeNow => '지금 구독';

  @override
  String get profile_defaultUserName => '사용자';

  @override
  String get profile_loggedInUser => '로그인됨';

  @override
  String get profile_emailBound => '인증됨';

  @override
  String get profile_supabaseAccount => 'Supabase 계정';

  @override
  String get profile_healthProfileEnabled =>
      '건강 프로필 활성화됨. 분석에 개인 맞춤 건강 팁이 포함됩니다.';

  @override
  String get profile_healthProfileDisabled =>
      '건강 프로필을 완성하면 고당, 고염, 고첨가물 제품이 당신에게 적합한지 더 정확히 판단할 수 있습니다.';

  @override
  String get profile_editHealthInfo => '건강 정보 수정';

  @override
  String get profile_addHealthInfo => '건강 정보 추가';

  @override
  String get profile_healthInfoTitle => '건강 정보';

  @override
  String get profile_healthInfoSubtitle =>
      '이 데이터는 모델의 식이 알림 및 위험 경고에 직접 영향을 미칩니다.';

  @override
  String get profile_statsTitle => '사용 통계';

  @override
  String get profile_statsSubtitle => '이 계정에 동기화된 분석 기록을 기반으로 합니다.';

  @override
  String get profile_analysisCount => '분석 횟수';

  @override
  String get profile_healthyFood => '건강 식품';

  @override
  String get profile_attentionFood => '주의 필요';

  @override
  String get profile_accountSection => '계정 및 서비스';

  @override
  String get profile_accountSectionDesc => '계정 관리, 가이드 보기, 데이터 사용 방식 이해.';

  @override
  String get profile_helpDesc => '업로드, 인식, 분석 및 기록 가이드';

  @override
  String get profile_privacyPolicyDesc => '건강 데이터, 이미지 및 분석 결과 처리 방법';

  @override
  String get profile_icpRecord => 'ICP 등록 정보';

  @override
  String get profile_deleteAccountDesc => '계정 및 모든 분석 기록 영구 삭제';

  @override
  String get profile_signOutDesc => '로그아웃하고 게스트로 계속하기';

  @override
  String get profile_pro => '배합 탐정 Pro';

  @override
  String get profile_upgradePro => 'Pro로 업그레이드';

  @override
  String get profile_proActive => '활성';

  @override
  String get profile_proInactive => '비활성';

  @override
  String get profile_proEnabledDesc => '활성 — 이미지 업로드 및 텍스트 분석 잠금 해제됨';

  @override
  String get profile_proDisabledDesc =>
      '비활성 — 카메라, 갤러리 및 수동 입력 분석을 이용하려면 구독하세요';

  @override
  String get profile_checkingStatus => '구독 상태 확인 중...';

  @override
  String get profile_signOutTitle => '로그아웃';

  @override
  String get profile_signOutContent => '기록을 보려면 다시 로그인해야 합니다. 로그아웃할까요?';

  @override
  String get profile_cancel => '취소';

  @override
  String get profile_signOutConfirm => '로그아웃';

  @override
  String get profile_deleteAccountTitle => '계정 삭제';

  @override
  String get profile_deleteAccountContent =>
      '계정, 모든 분석 기록 및 건강 정보가 영구적으로 삭제되며 복구할 수 없습니다. 확인하시겠습니까?';

  @override
  String get profile_deleteAccountConfirm => '계정 삭제';

  @override
  String get profile_finalConfirmTitle => '최종 확인';

  @override
  String get profile_finalConfirmContent =>
      '이 작업은 되돌릴 수 없습니다. 확인하면 계정과 모든 데이터가 즉시 삭제됩니다.';

  @override
  String get profile_thinkAgain => '다시 생각하기';

  @override
  String get profile_accountDeleted => '계정이 삭제되었습니다';

  @override
  String get profile_deleteFailed => '삭제 실패:';

  @override
  String get profile_healthDialogTitle => '개인 및 건강 정보';

  @override
  String get profile_nickname => '닉네임';

  @override
  String get profile_gender => '성별';

  @override
  String get profile_height => '키(cm)';

  @override
  String get profile_weight => '체중(kg)';

  @override
  String get profile_healthHistory => '건강 이력';

  @override
  String get profile_healthHistoryHint => '예: 고혈압, 내당능 장애, 신장 질환 (선택 사항)';

  @override
  String get profile_healthNote =>
      '분석 시 이 데이터를 기반으로 고당, 고염 또는 부적합 성분에 대한 개인 맞춤 알림을 제공합니다.';

  @override
  String get profile_healthConsent =>
      '이번 분석에 한해 위 건강 정보를 외부 AI 서비스에 전송하는 데 동의합니다.';

  @override
  String get profile_healthConsentRequired => '먼저 건강 정보 이용 안내를 확인하고 동의해 주세요.';

  @override
  String get profile_save => '저장';

  @override
  String get profile_ok => '확인';

  @override
  String get profile_male => '남성';

  @override
  String get profile_female => '여성';

  @override
  String get profile_otherGender => '기타';

  @override
  String get profile_noDisclose => '비공개';

  @override
  String profile_heightFormat(Object v) {
    return '키 $v cm';
  }

  @override
  String profile_weightFormat(Object v) {
    return '체중 $v kg';
  }

  @override
  String profile_conditionsFormat(Object v) {
    return '병력: $v';
  }

  @override
  String get profile_noHealthData => '건강 정보를 추가하면 분석 결과에 개인 맞춤 식이 알림이 포함됩니다.';

  @override
  String get profile_helpTitle => '도움말';

  @override
  String get profile_helpStep1 =>
      '1. 분석 페이지에서 식품 포장 이미지를 업로드하거나 수동으로 성분을 입력하세요.';

  @override
  String get profile_helpStep2 => '2. 시스템이 성분 텍스트를 추출한 후 모델이 항목별로 분석합니다.';

  @override
  String get profile_helpStep3 => '3. 건강 정보를 추가한 경우 결과에 개인 맞춤 식이 알림이 포함됩니다.';

  @override
  String get profile_helpStep4 => '4. 모든 분석은 자동으로 계정 기록에 저장됩니다.';

  @override
  String get profile_loginPromptTitle => '로그인하여 모든 기능 이용';

  @override
  String get profile_loginPromptDesc =>
      '로그인하면 분석 기록 보기, 건강 프로필 관리, 개인 맞춤 식이 알림을 받을 수 있습니다.';

  @override
  String get profile_loginButton => '로그인 / 계정 만들기';

  @override
  String get ocr_review_title => '성분 내용 확인';

  @override
  String ocr_review_description(Object count) {
    return '아래는 이미지 인식 결과입니다. 분석 전에 편집하거나 추가할 수 있습니다.\nOCR이 $count개 성분을 인식했습니다.';
  }

  @override
  String get ocr_review_enterContent => '성분 내용을 입력해 주세요';

  @override
  String get ocr_review_productName => '제품명 (선택 사항)';

  @override
  String get ocr_review_productNameHint => '예: 플레이버 요거트';

  @override
  String get ocr_review_ingredients => '원재료';

  @override
  String get ocr_review_ingredientsHint => '예: 밀가루, 설탕, 식물성 기름, 소금, 향료';

  @override
  String get ocr_review_delimiterHint =>
      '팁: 성분은 쉼표, 세미콜론 또는 줄바꿈으로 구분하세요. 영양 성분(단백질, 지방 등)도 포함하면 더 완전한 분석이 가능합니다.';

  @override
  String get ocr_review_proOnly => 'Pro 회원 전용';

  @override
  String get ocr_review_later => '나중에';

  @override
  String get ocr_review_upgradePro => 'Pro로 업그레이드';

  @override
  String get ocr_review_back => '뒤로';

  @override
  String get ocr_review_analyzing => '분석 중…';

  @override
  String get ocr_review_startAnalysis => '분석 시작';

  @override
  String get ocr_review_analysisFailed => '분석 실패:';

  @override
  String get login_forgotPasswordUnavailable =>
      '비밀번호 셀프 재설정은 아직 지원되지 않습니다. 등록된 이메일에서 support@ingredient-detective.com 으로 문의해 주세요.';

  @override
  String get common_ok => '확인';

  @override
  String get common_close => '닫기';

  @override
  String get common_view => '보기';

  @override
  String get common_remove => '제거';

  @override
  String get common_undo => '실행 취소';

  @override
  String get common_failed => '나중에 다시 시도하십시오.';

  @override
  String get common_loadFailed => '적재할 수 없습니다. 다시 시도하십시오.';

  @override
  String get home_feedback => '의견 보내기';

  @override
  String get home_duels => '대결';

  @override
  String get home_duelTitle => '탐정 대결';

  @override
  String get camera_unavailable => '사용할 수 없습니다.';

  @override
  String get camera_initFailure => '카메라를 시작할 수 없습니다.';

  @override
  String get camera_takeFailure => '사진을 찍지 못했습니다.';

  @override
  String get camera_pickFailure => '사진을 선택 할 수 없습니다.';

  @override
  String get camera_frameMeal => '프레임의 전체 식사에 적합합니다.';

  @override
  String get camera_frameLabel => '프레임의 전체 성분 목록을 적합합니다.';

  @override
  String get camera_capture => '사진 찍기';

  @override
  String get camera_angle => '좋은 빛에 있는 각에 위에서 전체적인 판을 그림하십시오.';

  @override
  String get camera_center => '성분 리스트를 중심으로 모든 텍스트를 유지합니다.';

  @override
  String get camera_switch => '카메라 전환';

  @override
  String get camera_quotaLoading => '매일 제한을 확인 ...';

  @override
  String get camera_quick => '빠른 분석';

  @override
  String get camera_meal => '칼로리';

  @override
  String get camera_label => '원재료';

  @override
  String get camera_question => '이 식사의 열량은?';

  @override
  String get camera_selectLabel => '원재료 표시 사진 선택';

  @override
  String get camera_nutrients => '접시 전체를 촬영하면 열량, 단백질, 지방, 탄수화물을 추정합니다.';

  @override
  String get camera_clearLabel => '전체 성분 목록의 명확한 이미지를 선택하십시오.';

  @override
  String get camera_selectPhoto => '사진 선택';

  @override
  String get camera_takeMeal => '식사 촬영';

  @override
  String get camera_mealCost => '음식 인식에 성공하면 분석 횟수가 1회 차감됩니다.';

  @override
  String get camera_cardRule => '대결 카드는 사진 분석 결과로만 만들 수 있습니다.';

  @override
  String get meal_breakfast => '아침';

  @override
  String get meal_lunch => '점심';

  @override
  String get meal_dinner => '저녁';

  @override
  String get meal_snack => '간식';

  @override
  String get meal_energy => '열량';

  @override
  String get meal_carbs => '탄수화물';

  @override
  String get meal_fat => '지방';

  @override
  String get meal_protein => '단백질';

  @override
  String get meal_grams => 'g';

  @override
  String get meal_kcal => 'kcal';

  @override
  String get meal_unchanged => '원래 식사와 거의 같음';

  @override
  String meal_more(Object amount) {
    return '원래 식사보다 $amount 많음';
  }

  @override
  String meal_less(Object amount) {
    return '원래 식사보다 $amount 적음';
  }

  @override
  String get meal_recheck => '음식과 분량을 확인하세요.';

  @override
  String meal_tip(Object food, Object nutrient) {
    return '$nutrient 섭취량을 조절하려면 가장 큰 공급원인 $food부터 조절해 보세요.';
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
  String get meal_editTime => '식사 시간 변경';

  @override
  String get meal_future => '미래 시간은 선택할 수 없습니다.';

  @override
  String get meal_timeAuto => '시간을 바꾸면 식사 유형이 자동으로 바뀝니다. 직접 선택할 수도 있습니다.';

  @override
  String get meal_time => '식사 시간';

  @override
  String get meal_prev => '이전 날';

  @override
  String get meal_next => '다음 날';

  @override
  String meal_today(Object count) {
    return '오늘 섭취량 · $count끼';
  }

  @override
  String meal_day(Object count) {
    return '하루 섭취량 · $count끼';
  }

  @override
  String meal_estimate(Object value) {
    return '≈ $value kcal';
  }

  @override
  String meal_range(Object range) {
    return '추정 범위: $range kcal';
  }

  @override
  String get meal_selectionTime => '촬영 시간을 확인할 수 없어 사진을 선택한 시간을 사용합니다.';

  @override
  String get meal_photoTime => '사진을 촬영한 시간을 사용합니다.';

  @override
  String get meal_badPhoto => '사진을 읽을 수 없습니다. JPEG 또는 PNG 이미지를 선택하세요.';

  @override
  String get meal_noFood => '음식을 찾지 못했습니다. 더 선명한 사진을 사용해 보세요.';

  @override
  String get meal_quota => '오늘 분석 횟수를 모두 사용했습니다. 내일 다시 시도하거나 포인트로 횟수를 추가하세요.';

  @override
  String get meal_invalid => '정확히 추정하기 어렵습니다. 다른 각도에서 촬영해 보세요.';

  @override
  String get meal_failed => '추정할 수 없습니다. 연결을 확인하고 다시 시도하세요.';

  @override
  String get meal_confirm => '식사 사진 확인';

  @override
  String get meal_title => '열량 추정';

  @override
  String get meal_review => '이 식사의 열량 추정';

  @override
  String get meal_uploadNotice =>
      '확인하면 식사 사진과 공유에 동의한 건강 정보가 Qwen으로 전송됩니다. 서버에는 추정 결과만 저장되며 사진은 저장되지 않습니다. 개인 정보가 포함된 사진은 피하세요.';

  @override
  String get meal_cost => '음식 인식에 성공하면 분석 횟수가 1회 차감됩니다.';

  @override
  String get meal_busy => '음식 인식 중…';

  @override
  String get meal_send => '업로드하고 추정';

  @override
  String get meal_again => '다시 추정';

  @override
  String get meal_reselect => '다른 사진 선택';

  @override
  String get meal_weight => '실제 섭취량';

  @override
  String get meal_weightHint => '0.1–10000 g';

  @override
  String get meal_unsaved => '저장하지 않은 변경 사항';

  @override
  String get meal_discard => '변경 사항 취소';

  @override
  String meal_saved(Object date, Object type) {
    return '✓ $date · $type';
  }

  @override
  String get meal_advice => '식사 도움말';

  @override
  String get meal_include => '하루 섭취량에 포함';

  @override
  String get meal_includeHint => '현재 분량으로 열량과 영양소를 합산합니다.';

  @override
  String get meal_excludeHint => '합계에는 포함하지 않고 추정 결과만 저장합니다.';

  @override
  String get meal_scale => '남은 음식의 원래 분량을 기준으로 일괄 조절';

  @override
  String get meal_half => '반 인분';

  @override
  String get meal_one => '1인분';

  @override
  String get meal_two => '2인분';

  @override
  String get meal_items => '음식 상세 정보';

  @override
  String get meal_edit => '음식을 눌러 무게를 변경하세요.';

  @override
  String get meal_autoSave =>
      '음식을 눌러 무게를 바꾸세요. 변경 사항은 자동으로 저장되며 추가 분석 횟수가 차감되지 않습니다.';

  @override
  String get meal_saveFailed => '저장하지 못했습니다. 눌러서 다시 시도하세요.';

  @override
  String get meal_restore => '원래 식사로 복원';

  @override
  String get meal_editWeight => '무게 변경';

  @override
  String meal_removed(Object food) {
    return '$food 삭제됨';
  }

  @override
  String get meal_disclaimer =>
      '사진만으로는 정확한 양과 기름, 소스의 양을 알 수 없습니다. 열량과 영양소는 추정치이며 의학적 조언이 아닙니다.';

  @override
  String get meal_back => '기록으로 돌아가기';

  @override
  String get meal_new => '다른 식사 촬영';

  @override
  String get history_today => '오늘';

  @override
  String get history_daily => '날짜별';

  @override
  String get history_recent => '최근 기록';

  @override
  String get history_excluded => 'intake에서 제외';

  @override
  String history_counted(Object value) {
    return '✓ ≈ $value kcal';
  }

  @override
  String history_moved(Object date) {
    return '이동 $date';
  }

  @override
  String get history_emptyDay => '이 날에 일치하는 기록 없음';

  @override
  String get duel_alreadyMinted => '이 분석은 이미 카드가 있습니다.';

  @override
  String get duel_unverifiedError => '수동 항목의 카드는 나열 할 수 없습니다.';

  @override
  String get duel_full => '빈자리가 없습니다. 카드를 내리거나 포인트로 자리를 추가하세요.';

  @override
  String get duel_alreadyListed => '이 카드는 이미 시장에 있습니다.';

  @override
  String get duel_usedError => '이 카드는 이미 싸웠습니다.';

  @override
  String get duel_defendedError => '이 카드는 이미 도전하고 다시 나열 할 수 없습니다.';

  @override
  String get duel_limit => '오늘 대결 횟수를 모두 사용했습니다. 내일 다시 시도하거나 포인트로 횟수를 추가하세요.';

  @override
  String get duel_own => '당신은 당신의 자신의 카드를 도전할 수 없습니다.';

  @override
  String get duel_insufficient => '포인트 부족';

  @override
  String get duel_maxError => '최대 수준 도달.';

  @override
  String get duel_closed => '닫힌 목록. 다른 카드를 시도하십시오.';

  @override
  String get duel_missing => '이 카드에 사용할 수 있는 성분 없음.';

  @override
  String get duel_points => '탐정 포인트';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return '승리 $wins · 패배 $losses · 무승부 $draws';
  }

  @override
  String get duel_redeem => '교환';

  @override
  String get duel_analyses => '오늘의 분석';

  @override
  String get duel_today => '오늘의 대결';

  @override
  String get duel_slots => '마켓 등록 칸';

  @override
  String get duel_cards => '내 카드';

  @override
  String get duel_market => '마켓';

  @override
  String get duel_reports => '전적';

  @override
  String get duel_empty => '아직 카드가 없어요';

  @override
  String get duel_emptyHint => '원재료 표시 사진 선택 › 분석 시작 › 카드 만들기';

  @override
  String get duel_listed => '등록됨';

  @override
  String get duel_unverified => '수집 전용';

  @override
  String get duel_challenged => 'Already 도전';

  @override
  String get duel_list => '등록하기';

  @override
  String get duel_listings => '내 등록 목록';

  @override
  String get duel_keep => '방어에 성공한 카드는 시장에 남습니다.';

  @override
  String get duel_flipHint => '공개 전에는 카드 뒷면만 보입니다.';

  @override
  String get duel_marketEmpty => '도전할 카드가 없어요';

  @override
  String get duel_wait => '카드를 등록하고 다른 탐정의 도전을 기다리세요.';

  @override
  String duel_challenges(Object count) {
    return '도전: $count';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return '원재료 $ingredients · 첨가물 $additives';
  }

  @override
  String get duel_yours => '자주 묻는 질문';

  @override
  String get duel_withdraw => '회수';

  @override
  String get duel_challenge => '도전';

  @override
  String get duel_noResults => '아직 대결 기록이 없어요';

  @override
  String get duel_start => '시장에서 카드를 선택하고 건강도 또는 유해도를 비교한 뒤 카드를 뒤집어 결과를 확인하세요.';

  @override
  String get duel_drawShort => '무승부';

  @override
  String get duel_win => '승리';

  @override
  String get duel_loss => '패배';

  @override
  String get duel_attacked => '내 공격';

  @override
  String get duel_defended => '내 방어';

  @override
  String get duel_health => '건강도';

  @override
  String get duel_harm => '유해도';

  @override
  String duel_earned(Object points) {
    return '+$points 포인트';
  }

  @override
  String get duel_listQuestion => '마켓에 등록할까요?';

  @override
  String duel_listConfirm(Object card) {
    return '$card 뒷면만 마켓에 공개됩니다. 방어에 성공하면 유지되고 지거나 비기면 내려갑니다. 도전은 최대 3회입니다.';
  }

  @override
  String get duel_publish => '등록하기';

  @override
  String get duel_waiting => '등록했습니다. 도전을 기다리는 중입니다.';

  @override
  String get duel_listFailed => '등록하지 못했습니다. 다시 시도하세요.';

  @override
  String get duel_withdrawn => '등록을 취소했습니다.';

  @override
  String get duel_withdrawFailed => '등록 취소에 실패했습니다. 다시 시도하세요.';

  @override
  String get duel_noVerified => '대결에 사용할 인증 카드가 없습니다.';

  @override
  String get duel_failed => '도전이 실패했습니다. 다시 시도하십시오.';

  @override
  String get duel_flip => '카드 대결';

  @override
  String get duel_opponent => '상대';

  @override
  String get duel_select => '대결할 카드 선택';

  @override
  String get duel_dimension => '비교 항목 선택';

  @override
  String get duel_healthMode => '건강도';

  @override
  String get duel_harmMode => '유해도';

  @override
  String get duel_higherHealth => '건강도가 높으면 승리';

  @override
  String get duel_higherHarm => '유해도가 높으면 승리';

  @override
  String get duel_mine => '내 점수';

  @override
  String get duel_play => '카드 뒤집기 · 대결 1회 사용';

  @override
  String get duel_rules =>
      '서버가 승패를 결정할 때까지 상대 카드는 보이지 않습니다. 카드마다 한 번만 공격할 수 있으며 방어에 성공하면 시장에 남습니다.';

  @override
  String get duel_draw => '무승부';

  @override
  String get duel_attackWin => '도전 성공';

  @override
  String get duel_defenseWin => '방어 성공';

  @override
  String get duel_attackLoss => '도전 실패';

  @override
  String get duel_defenseLoss => '방어 실패';

  @override
  String get duel_youAttack => '당신의 공격';

  @override
  String get duel_theyAttack => '그들의 공격';

  @override
  String get duel_youDefend => '당신의 방어';

  @override
  String get duel_theyDefend => '그들의 방어';

  @override
  String get duel_fixed => '점수는 카드가 생성될 때 고정됩니다. 서버는 결과를 결정합니다.';

  @override
  String duel_redeemTitle(Object item) {
    return '$item 교환할까요?';
  }

  @override
  String duel_price(Object cost) {
    return '$cost 포인트';
  }

  @override
  String get duel_accept => '교환 확인';

  @override
  String duel_redeemed(Object item) {
    return '교환 완료 · $item';
  }

  @override
  String get duel_redeemFailed => 'Exchange가 실패했습니다. 다시 시도하십시오.';

  @override
  String get duel_earnMore => '포인트가 부족합니다. 대결에서 승리해 포인트를 모으세요.';

  @override
  String get duel_expires => '대결에서 포인트를 얻으세요. 교환한 추가 이용권은 당일만 유효합니다.';

  @override
  String get duel_max => '최대';

  @override
  String get duel_pending => '교환 중…';

  @override
  String get duel_ingredientCount => '원재료';

  @override
  String get duel_additives => '첨가물';

  @override
  String get duel_highRisk => '고위험';

  @override
  String get duel_caution => '주의';

  @override
  String get duel_verification => '인증 및 인증';

  @override
  String get duel_verified => '인증됨';

  @override
  String get duel_collection => '수집 전용';

  @override
  String get duel_attack => '공격';

  @override
  String get duel_used => '사용함';

  @override
  String get duel_available => '1회 가능';

  @override
  String get duel_defense => '방어';

  @override
  String get duel_canList => '한 번 등록 가능';

  @override
  String get duel_ingredients => '전체 원재료 목록';

  @override
  String duel_frozen(Object version) {
    return '카드 점수는 생성에 고정됩니다 (버전 $version). 새로운 규칙은이 카드를 변경하지 않습니다.';
  }

  @override
  String get duel_legendary => '전설';

  @override
  String get duel_epic => '영웅';

  @override
  String get duel_rare => '희귀';

  @override
  String get duel_common => '일반';

  @override
  String get duel_detective => '탐정';

  @override
  String get duel_reset => '내일 초기화';

  @override
  String get duel_simple => '원재료 수가 매우 적음';

  @override
  String get duel_clean => '눈에 띄는 위험 없음';

  @override
  String get duel_reveal => '카드를 뒤집어 점수를 확인하세요.';

  @override
  String get duel_created => '컬렉션에 추가됨 · 대결 › 내 카드';

  @override
  String get duel_manual => '수동 입력 대신 사진을 사용하여 카드를 만듭니다.';

  @override
  String get duel_noData => '이 분석에 사용할 수 있는 성분 없음.';

  @override
  String get duel_mintFailed => '카드를 만들 수 없습니다. 다시 시도하십시오.';

  @override
  String get duel_manualHint =>
      '수동 항목은 카드가 될 수 없습니다. 사진을 분석하고 결과의 하단에 카드를 만듭니다.';

  @override
  String get duel_added => '컬렉션에 추가됨';

  @override
  String get duel_create => '분석 결과로 카드 만들기';

  @override
  String get duel_listHint => '대결 › 내 카드 › 등록하기';

  @override
  String get duel_canTrade => '대결 › 등록하기';

  @override
  String get duel_cardHint => '이 점수가 카드에 저장됩니다. 시장에서는 뒷면의 단서만 보입니다.';

  @override
  String get duel_mint => '카드 만들기';

  @override
  String get auth_invalid => '잘못된 이메일 또는 비밀번호.';

  @override
  String get auth_registered => '이미 등록 된 이메일. 대신 로그인하십시오.';

  @override
  String get auth_unavailable => '서비스 사용 불가. 나중에 다시 시도하십시오.';

  @override
  String get profile_version => '현재 버전';

  @override
  String get profile_update => '자주 묻는 질문';

  @override
  String get profile_appStore => 'App Store에서 앱을 업데이트하십시오.';

  @override
  String get profile_upToDate => '귀하의 앱은 최신 버전입니다.';

  @override
  String get profile_checking => '업데이트에 대해...';

  @override
  String get update_downloadError => '다운로드 실패';

  @override
  String get update_browser => '브라우저에서 다운로드 페이지를 엽니다.';

  @override
  String get update_retry => '다운로드 실패. 연결 확인 및 다시 시도.';

  @override
  String get update_open => '다운로드 페이지 열기';

  @override
  String get update_permission => '자주 묻는 질문';

  @override
  String get update_installHelp => '이 앱을 사용하여 시스템 설정에서 업데이트를 설치하고 다시 시도하십시오.';

  @override
  String get update_busy => '다운로드 업데이트';

  @override
  String get update_available => '업데이트 가능';

  @override
  String get update_changes => '이 업데이트는 개선 및 버그 수정이 포함되어 있습니다.';

  @override
  String get update_distributor => 'Pgyer의 이 업데이트는 현재 버전을 대체하고 분석 기록을 유지합니다.';

  @override
  String get update_now => '지금 업데이트';

  @override
  String get permission_camera => '관련 동영상';

  @override
  String get permission_photos => '관련 상품';

  @override
  String get permission_cameraPurpose => '식사나 원재료 표시를 촬영해 분석하기 위해 카메라를 사용합니다.';

  @override
  String get permission_photosPurpose => '분석할 식사 또는 원재료 표시 사진을 선택합니다.';

  @override
  String get permission_hint => '장치 설정에서이 응용 프로그램에 대한 액세스 권한을 허용하고 다시 시도하십시오.';

  @override
  String get permission_closeApp => '앱 닫기';
}
