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
  String get analysis_score => '건강 점수';

  @override
  String get analysis_compliance => '규정 준수';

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
}
