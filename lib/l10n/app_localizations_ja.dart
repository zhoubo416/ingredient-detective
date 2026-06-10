// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get common_cancel => 'キャンセル';

  @override
  String get common_confirm => '確認';

  @override
  String get common_back => '戻る';

  @override
  String get common_save => '保存';

  @override
  String get common_loading => '読み込み中...';

  @override
  String get common_error => 'エラーが発生しました';

  @override
  String get common_retry => '再試行';

  @override
  String get home_title => '配料探偵';

  @override
  String get home_scanButton => 'スキャン';

  @override
  String get home_inputButton => '手動入力';

  @override
  String get profile_language => '言語';

  @override
  String get profile_signOut => 'ログアウト';

  @override
  String get profile_healthProfile => '健康プロファイル';

  @override
  String get profile_editProfile => '健康情報を編集';

  @override
  String get profile_subscription => 'サブスクリプション';

  @override
  String get profile_help => 'ヘルプ';

  @override
  String get profile_privacyPolicy => 'プライバシーポリシー';

  @override
  String get profile_deleteAccount => 'アカウント削除';

  @override
  String get analysis_score => '健康スコア';

  @override
  String get analysis_compliance => 'コンプライアンス';

  @override
  String get analysis_warnings => '注意事項';

  @override
  String get analysis_overallAssessment => '総合評価';

  @override
  String get analysis_recommendations => 'おすすめ';

  @override
  String get analysis_ingredients => '成分分析';

  @override
  String get analysis_processing => '加工度';

  @override
  String get error_sessionExpired => 'セッションの有効期限が切れました。再ログインしてください。';

  @override
  String get error_ocrFailed => 'OCR認識に失敗しました';

  @override
  String get error_analysisFailed => '分析に失敗しました';

  @override
  String get error_networkError => 'ネットワークエラー。接続を確認してください。';

  @override
  String get error_unknown => '不明なエラーが発生しました';

  @override
  String get error_unauthorized => 'この操作の権限がありません';

  @override
  String get error_fetchHistoryFailed => '履歴の読み込みに失敗しました';

  @override
  String get error_deleteFailed => '削除に失敗しました';

  @override
  String get error_accountDeleteFailed => 'アカウント削除に失敗しました';

  @override
  String get error_subscriptionFailed => 'サブスクリプション状態の取得に失敗しました';

  @override
  String get error_syncSubscriptionFailed => 'サブスクリプション状態の同期に失敗しました';

  @override
  String get error_notConfigured => 'バックエンドAPIが設定されていません';

  @override
  String get error_analysisResultFailed => '分析結果の取得に失敗しました';
}
