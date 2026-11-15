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
  String get common_retry => '재시도';

  @override
  String get home_title => '배합 탐정';

  @override
  String get home_scanButton => '스캔';

  @override
  String get home_inputButton => '수동 입력';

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
  String get analysis_scoreBasisUltraProcessed => '향료·착색료·증점제가 동시에 포함';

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
  String get analysis_retry => '다시 분석';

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
  String get analysis_recommendations => '권장사항';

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
  String get home_profile => '내 정보';

  @override
  String get home_tagline => '원료 스캔, 건강 평가 획득';

  @override
  String get home_permissionTest => '권한 테스트';

  @override
  String get home_analysisTab => '분석';

  @override
  String get home_historyTab => '기록';

  @override
  String get camera_loginPrompt => '로그인하고 사진 분석 및 기록 이용';

  @override
  String get camera_loginRegister => '로그인 / 회원가입';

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
  String get camera_imagePrefix => '이미지: ';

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
  String get camera_recommended => '추천';

  @override
  String get camera_fromGallery => '갤러리에서 선택';

  @override
  String get camera_galleryDesc => '저장된 패키지 이미지를 업로드하여 인식 및 분석을 진행합니다.';

  @override
  String get camera_manualInputDesc => '선명한 이미지가 없을 때 제품명과 원재료 텍스트를 직접 입력하세요.';

  @override
  String get camera_manualInputButton => '수동 입력';

  @override
  String get camera_analysisDimensions => '분석 차원';

  @override
  String get camera_complianceTitle => '규정 준수';

  @override
  String get camera_complianceDesc => '원재료 표시의 명확성과 위험 요소를 확인합니다.';

  @override
  String get camera_processingTitle => '가공도';

  @override
  String get camera_processingDesc => '원재료의 복잡성과 가공 정도를 평가합니다.';

  @override
  String get camera_dietAdviceTitle => '식이 조언';

  @override
  String get camera_dietAdviceDesc => '종합 결과를 바탕으로 실행 가능한 일상 섭취 제안을 제공합니다.';

  @override
  String get login_subtitleSignUp => '계정을 만들어 시작하세요';

  @override
  String get login_subtitleSignIn => '로그인하여 분석 기능 사용';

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
  String get analysis_ingredientCaution => '주의 필요';

  @override
  String get analysis_ingredientAdditive => '첨가물';

  @override
  String get analysis_ingredientNormal => '일반';

  @override
  String get analysis_unknownFood => '알 수 없는 식품';

  @override
  String get analysis_pendingModel => '모델 응답 대기 중';

  @override
  String get analysis_processingLabel => '가공 ';

  @override
  String get analysis_resultTitle => '분석 결과';

  @override
  String get analysis_ingredientSection => '원재료 정보';

  @override
  String get analysis_fieldFunction => '기능 분석';

  @override
  String get analysis_fieldNutrition => '영양가';

  @override
  String get analysis_fieldComplianceProcessing => '규정 준수/가공';

  @override
  String get analysis_fieldRisk => '위험提示';

  @override
  String get analysis_fieldAdvice => '조언';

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
  String get history_sourceManual => '수동 입력';

  @override
  String get history_sourceDefault => '성분 분석';

  @override
  String get history_title => '분석 기록';

  @override
  String get history_description =>
      '당겨서 새로고침, 왼쪽으로 스와이프하여 삭제합니다. 각 기록에는 점수, 결론 및 성분별 설명이 포함됩니다.';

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
  String get history_emptyDesc => '원재료표를 업로드하세요. 분석 기록이 자동 저장되어 추후 확인할 수 있습니다.';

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
  String get history_loginPrompt => '로그인하여 분석 기록 보기';

  @override
  String get history_loginDesc => '로그인하면 각 분석이 자동 저장되어 언제든 확인하고 비교할 수 있습니다.';

  @override
  String get history_loginButton => '로그인 / 회원가입';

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
  String get subscription_trialPrefix => '무료 체험 ';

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
  String get profile_signOutDesc => '로그아웃하고 로그인 페이지로 돌아가기';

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
  String get profile_signOutContent => '분석 기능을 사용하려면 다시 로그인해야 합니다. 로그아웃하시겠습니까?';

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
  String get profile_deleteAccountConfirm => '삭제 확인';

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
  String get profile_deleteFailed => '삭제 실패: ';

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
      '위 건강 정보를 이번 분석 결과 생성 목적으로만 제3자 AI 서비스에 전송하는 데 동의합니다.';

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
  String get profile_loginButton => '로그인 / 가입';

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
  String get ocr_review_ingredients => '성분 내용';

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
  String get ocr_review_back => '돌아가서 수정';

  @override
  String get ocr_review_analyzing => '분석 중…';

  @override
  String get ocr_review_startAnalysis => '분석 시작';

  @override
  String get ocr_review_analysisFailed => '분석 실패: ';

  @override
  String get login_forgotPasswordUnavailable =>
      '비밀번호 셀프 재설정은 아직 지원되지 않습니다. 등록된 이메일에서 support@ingredient-detective.com 으로 문의해 주세요.';
}
