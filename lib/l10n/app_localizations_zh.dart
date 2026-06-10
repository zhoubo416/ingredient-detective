// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get common_cancel => '取消';

  @override
  String get common_confirm => '确认';

  @override
  String get common_back => '返回';

  @override
  String get common_save => '保存';

  @override
  String get common_loading => '加载中...';

  @override
  String get common_error => '出错了';

  @override
  String get common_retry => '重试';

  @override
  String get home_title => '配料侦探';

  @override
  String get home_scanButton => '拍照分析';

  @override
  String get home_inputButton => '手动输入';

  @override
  String get profile_language => '界面语言';

  @override
  String get profile_signOut => '退出登录';

  @override
  String get profile_healthProfile => '健康画像';

  @override
  String get profile_editProfile => '编辑健康信息';

  @override
  String get profile_subscription => '会员订阅';

  @override
  String get profile_help => '使用帮助';

  @override
  String get profile_privacyPolicy => '隐私政策';

  @override
  String get profile_deleteAccount => '注销账号';

  @override
  String get analysis_score => '健康评分';

  @override
  String get analysis_compliance => '合规状态';

  @override
  String get analysis_warnings => '注意事项';

  @override
  String get analysis_overallAssessment => '综合评估';

  @override
  String get analysis_recommendations => '建议';

  @override
  String get analysis_ingredients => '配料分析';

  @override
  String get analysis_processing => '加工度';

  @override
  String get error_sessionExpired => '登录已失效，请重新登录后重试';

  @override
  String get error_ocrFailed => 'OCR 识别失败';

  @override
  String get error_analysisFailed => '分析失败';

  @override
  String get error_networkError => '网络连接失败，请检查网络后重试';

  @override
  String get error_unknown => '发生未知错误';

  @override
  String get error_unauthorized => '当前账号暂无权限执行该操作';

  @override
  String get error_fetchHistoryFailed => '加载历史记录失败';

  @override
  String get error_deleteFailed => '删除失败';

  @override
  String get error_accountDeleteFailed => '注销账号失败';

  @override
  String get error_subscriptionFailed => '获取订阅状态失败';

  @override
  String get error_syncSubscriptionFailed => '同步订阅状态失败';

  @override
  String get error_notConfigured => 'BACKEND_API_URL 未配置';

  @override
  String get error_analysisResultFailed => '获取分析结果失败';
}
