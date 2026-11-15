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
  String get analysis_score => '成分健康度';

  @override
  String get analysis_compliance => 'ラベル確認';

  @override
  String get analysis_complianceNoObviousIssue => '明らかな問題は見つかりません';

  @override
  String get analysis_complianceCheckLabel => 'ラベルの確認をおすすめします';

  @override
  String get analysis_complianceInsufficient => '情報不足';

  @override
  String get analysis_scoreBasis => '評価の根拠';

  @override
  String get analysis_scoreBasisHighRiskAdditive => '高リスク添加物';

  @override
  String get analysis_scoreBasisCautionAdditive => '注意が必要な添加物';

  @override
  String get analysis_scoreBasisAdditiveCount => '添加物が多い';

  @override
  String get analysis_scoreBasisSugarFirst => '糖類が上位3位以内';

  @override
  String get analysis_scoreBasisSaltFirst => '塩/ナトリウムが上位3位以内';

  @override
  String get analysis_scoreBasisFatFirst => '油脂が上位3位以内';

  @override
  String get analysis_scoreBasisUltraProcessed => '香料・着色料・増粘剤が同時に含まれる';

  @override
  String get analysis_scoreBasisProcessingHigh => '加工度が高い';

  @override
  String get analysis_basisVerified => '根拠';

  @override
  String get analysis_basisUnverified => 'モデル判断';

  @override
  String get analysis_streamWaitingHeader => '原材料名を読み取っています…';

  @override
  String get analysis_streamGenerating => '成分を1つずつ分析しています…';

  @override
  String analysis_quotaRemaining(Object count) {
    return '本日あと$count回';
  }

  @override
  String get analysis_quotaExceeded => '本日の回数上限に達しました。明日もう一度お試しください。';

  @override
  String get analysis_rateLimited => 'リクエストが多すぎます。しばらくしてからお試しください。';

  @override
  String get analysis_cachedHint => '同じ原材料名は分析済みのため、結果を再利用しています';

  @override
  String get analysis_retry => '再分析';

  @override
  String get analysis_errorGeneric => '分析に失敗しました。しばらくしてからお試しください。';

  @override
  String get analysis_errorTimeout => '分析がタイムアウトしました。もう一度お試しください。';

  @override
  String get analysis_errorOutput => 'モデルの出力形式が不正です。もう一度お試しください。';

  @override
  String get analysis_errorNoIngredients => '原材料を認識できませんでした。撮り直すか手動で入力してください。';

  @override
  String get analysis_errorImageTooLarge =>
      '画像が大きすぎるか形式に対応していません。圧縮して再試行してください。';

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

  @override
  String get home_startAnalysis => '分析開始';

  @override
  String get home_history => '履歴';

  @override
  String get home_profile => 'マイページ';

  @override
  String get home_tagline => '原材料をスキャンして健康評価を取得';

  @override
  String get home_permissionTest => '権限テスト';

  @override
  String get home_analysisTab => '分析';

  @override
  String get home_historyTab => '履歴';

  @override
  String get camera_loginPrompt => 'ログインして写真分析と履歴を解除';

  @override
  String get camera_loginRegister => 'ログイン / 登録';

  @override
  String get camera_proExclusive => 'Pro 会員専用';

  @override
  String get camera_proDescription =>
      '成分分析は Pro 会員限定機能です（写真分析、アルバムアップロード、手入力含む）。履歴やプロフィールなど他の機能は引き続きご利用いただけます。';

  @override
  String get camera_later => '後で';

  @override
  String get camera_upgradePro => 'Pro にアップグレード';

  @override
  String get camera_cropTitle => '原材料エリアを選択';

  @override
  String get camera_confirm => '確定';

  @override
  String get camera_ocrFailedMessage =>
      '画像から原材料テキストを認識できませんでした。より鮮明な原材料表の写真を撮るか、原材料を手動で入力してください。';

  @override
  String get camera_ocrError => 'OCR認識に失敗しました';

  @override
  String get camera_manualInputError => '少なくとも1つの原材料を入力してください';

  @override
  String get camera_manualInputTitle => '原材料を手動入力';

  @override
  String get camera_imagePrefix => '画像: ';

  @override
  String get camera_productName => '商品名（任意）';

  @override
  String get camera_ingredientsLabel => '原材料';

  @override
  String get camera_ingredientsHint => '例：小麦粉、砂糖、植物油、食塩、香料';

  @override
  String get camera_continueAnalysis => '分析を続ける';

  @override
  String get camera_error => 'エラー';

  @override
  String get camera_preparing => '分析を準備中';

  @override
  String get camera_whatYouGet => '得られるもの';

  @override
  String get camera_healthScoreTitle => '健康スコアと総合判断';

  @override
  String get camera_healthScoreDesc => 'この食品を詳しく見る価値があるかどうかを確認してから購入を判断します。';

  @override
  String get camera_ingredientAnalysisTitle => '原材料ごとの分析';

  @override
  String get camera_ingredientAnalysisDesc => '名前を識別するだけでなく、各原材料の実際の意味を説明します。';

  @override
  String get camera_healthReminderTitle => '健康情報に基づく注意喚起';

  @override
  String get camera_healthReminderDesc => '糖質制限や慢性疾患管理のユーザーに、より的確なアドバイスを提供します。';

  @override
  String get camera_proActive => 'Pro が有効です。写真とテキスト分析が利用可能です。';

  @override
  String get camera_proLocked => 'Pro が有効になっていません。分析機能はロックされています。';

  @override
  String get camera_upgrade => 'アップグレード';

  @override
  String get camera_takePhotoDesc => 'カメラプレビューを開いて原材料表を直接撮影します。';

  @override
  String get camera_recommended => 'おすすめ';

  @override
  String get camera_fromGallery => 'アルバムから選択';

  @override
  String get camera_galleryDesc => '保存済みのパッケージ画像をアップロードして認識と分析を行います。';

  @override
  String get camera_manualInputDesc => '鮮明な画像がない場合、商品名と原材料テキストを手動で入力してください。';

  @override
  String get camera_manualInputButton => '手動入力';

  @override
  String get camera_analysisDimensions => '分析の次元';

  @override
  String get camera_complianceTitle => 'コンプライアンス';

  @override
  String get camera_complianceDesc => '原材料表示の明確さをチェックし、リスクを特定します。';

  @override
  String get camera_processingTitle => '加工度';

  @override
  String get camera_processingDesc => '原材料の複雑さと加工度を評価します。';

  @override
  String get camera_dietAdviceTitle => '食事アドバイス';

  @override
  String get camera_dietAdviceDesc => '総合結果に基づく実用的な日常摂取の提案。';

  @override
  String get login_subtitleSignUp => 'アカウントを作成して開始';

  @override
  String get login_subtitleSignIn => 'ログインして分析機能を利用';

  @override
  String get login_emailLogin => 'メールでログイン';

  @override
  String get login_emailLabel => 'メールアドレス';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired => 'メールアドレスを入力してください';

  @override
  String get login_emailInvalid => '有効なメールアドレスを入力してください';

  @override
  String get login_passwordLabel => 'パスワード';

  @override
  String get login_passwordHint => '6文字以上';

  @override
  String get login_passwordRequired => 'パスワードを入力してください';

  @override
  String get login_passwordMinLength => 'パスワードは6文字以上必要です';

  @override
  String get login_confirmPasswordLabel => 'パスワード確認';

  @override
  String get login_confirmPasswordHint => 'パスワードをもう一度入力';

  @override
  String get login_confirmPasswordRequired => 'パスワードをもう一度入力してください';

  @override
  String get login_passwordsNotMatch => 'パスワードが一致しません';

  @override
  String get login_forgotPassword => 'パスワードをお忘れですか？';

  @override
  String get login_forgotPasswordTitle => 'パスワードリセット';

  @override
  String get login_forgotPasswordLabel => 'メールアドレス';

  @override
  String get login_forgotPasswordHint => '登録メールアドレスを入力';

  @override
  String get login_forgotPasswordSend => 'リセットメールを送信';

  @override
  String get login_forgotPasswordInvalidEmail => '有効なメールアドレスを入力してください';

  @override
  String get login_signUpButton => 'アカウント作成';

  @override
  String get login_signInButton => 'ログイン';

  @override
  String get login_toggleSignUp => 'アカウントをお持ちでない方は登録';

  @override
  String get login_toggleSignIn => 'すでにアカウントをお持ちの方はログイン';

  @override
  String get login_agreementSignUp => '登録することで、以下に同意したことになります';

  @override
  String get login_agreementSignIn => '続行することで、以下に同意したことになります';

  @override
  String get login_termsOfService => '利用規約';

  @override
  String get login_privacyPolicy => 'プライバシーポリシー';

  @override
  String get login_and => 'と';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed => 'Googleログインに失敗しました。もう一度お試しください';

  @override
  String get login_appleFailed => 'Appleログインに失敗しました。もう一度お試しください';

  @override
  String get analysis_scoreExcellent => '優秀';

  @override
  String get analysis_scoreGood => '良好';

  @override
  String get analysis_scoreFair => '普通';

  @override
  String get analysis_scorePoor => '要注意';

  @override
  String get analysis_processingLight => '軽度加工';

  @override
  String get analysis_processingMedium => '中度加工';

  @override
  String get analysis_processingHigh => '高度加工';

  @override
  String get analysis_processingUnknown => '不明';

  @override
  String get analysis_ingredientHigh => '高リスク';

  @override
  String get analysis_ingredientSafe => '安全';

  @override
  String get analysis_ingredientCaution => '要注意';

  @override
  String get analysis_ingredientAdditive => '添加物';

  @override
  String get analysis_ingredientNormal => '通常';

  @override
  String get analysis_unknownFood => '不明な食品';

  @override
  String get analysis_pendingModel => 'モデルからの応答待ち';

  @override
  String get analysis_processingLabel => '加工度 ';

  @override
  String get analysis_resultTitle => '分析結果';

  @override
  String get analysis_ingredientSection => '原材料情報';

  @override
  String get analysis_fieldFunction => '機能分析';

  @override
  String get analysis_fieldNutrition => '栄養価';

  @override
  String get analysis_fieldComplianceProcessing => 'コンプライアンス/加工';

  @override
  String get analysis_fieldRisk => 'リスク提示';

  @override
  String get analysis_fieldAdvice => 'アドバイス';

  @override
  String get analysis_expandAll => 'すべての原材料を表示';

  @override
  String get analysis_collapseAll => '原材料を折りたたむ';

  @override
  String analysis_itemsRemaining(Object count) {
    return 'あと$count項目の原材料を非表示';
  }

  @override
  String get analysis_generatingDetails => '詳細な原材料分析を生成中です。しばらくお待ちください。';

  @override
  String get analysis_noDetails => '詳細な原材料情報はまだありません。';

  @override
  String get analysis_detailFailed => '詳細分析の生成に失敗しました';

  @override
  String get analysis_detailGenerating => '詳細な原材料分析を補完中';

  @override
  String get analysis_detailError => '詳細結果の更新エラー';

  @override
  String get analysis_detailFailedMessage =>
      'モデルが利用可能な構造化結果を返しませんでした。分析を再実行してください。';

  @override
  String get analysis_detailGeneratingMessage =>
      '暫定的な結果は表示されています。各原材料の機能分析を補完中です。このページに留まるか、手動で更新してください。';

  @override
  String get analysis_detailErrorMessage =>
      '最新の更新は成功しませんでしたが、表示済みの結果には影響しません。後でもう一度お試しください。';

  @override
  String get analysis_generating => '生成中';

  @override
  String get analysis_refetch => '結果を再取得';

  @override
  String get analysis_refreshDetails => '詳細を更新';

  @override
  String get analysis_extraInfo => '補足情報';

  @override
  String get analysis_extraDesc => '追加のクレーム分析と更新状態を表示します。';

  @override
  String get analysis_disclaimer => '免責事項';

  @override
  String get analysis_disclaimerContent =>
      'この分析はAIモデルが原材料名と公開情報に基づいて生成した参考情報であり、医療・法律上の助言ではありません。\n食品添加物の情報はGB 2760-2024および公開情報を参照しています。\n法令適合性は監督機関および製品ラベルに基づいて判断されます。\n特定の健康状態については、医師または栄養士に相談してください。';

  @override
  String get analysis_reportClaimTitle => 'クレーム分析';

  @override
  String get analysis_reportPollTitle => 'ポーリング状態';

  @override
  String get analysis_reportPollError => '最新の更新エラー';

  @override
  String get analysis_reportDetailTitle => '詳細分析状態';

  @override
  String get analysis_reportDetailError => '詳細な原材料分析に失敗しました';

  @override
  String get analysis_labelCompliance => 'コンプライアンス';

  @override
  String get analysis_labelProcessing => '加工';

  @override
  String get history_sourceImage => '画像認識';

  @override
  String get history_sourceManual => '手動入力';

  @override
  String get history_sourceDefault => '原材料分析';

  @override
  String get history_title => '分析履歴';

  @override
  String get history_description =>
      'プルダウンで更新、左スワイプで削除。各記録にスコア、結論、原材料レベルの説明が含まれています。';

  @override
  String history_metricTotal(Object count) {
    return '累計 $count';
  }

  @override
  String history_metricHealthy(Object count) {
    return '良好 $count';
  }

  @override
  String history_metricAttention(Object count) {
    return '要注意 $count';
  }

  @override
  String get history_emptyTitle => '分析履歴がまだありません';

  @override
  String get history_emptyDesc => '原材料表をアップロードしてください。分析履歴は自動的に保存され、後で確認できます。';

  @override
  String get history_deleteTitle => '削除の確認';

  @override
  String get history_deleteContent => 'この分析記録を削除してもよろしいですか？';

  @override
  String get history_delete => '削除';

  @override
  String get history_deleteSuccess => '削除しました';

  @override
  String get history_unnamedProduct => '名称不明の商品';

  @override
  String history_ingredientCount(Object count) {
    return '$count 種類の原材料';
  }

  @override
  String get history_loginPrompt => 'ログインして分析履歴を表示';

  @override
  String get history_loginDesc => 'ログイン後、各分析は自動保存され、いつでも確認・比較できます。';

  @override
  String get history_loginButton => 'ログイン / 登録';

  @override
  String get history_syncing => '履歴を同期中...';

  @override
  String history_previewIngredients(Object count) {
    return '$count 種類の原材料を検出。詳細をタップしてご覧ください。';
  }

  @override
  String get history_previewDefault => '原材料分析と個別アドバイスを表示';

  @override
  String get subscription_purchaseCancelled => '購入がキャンセルされました';

  @override
  String get subscription_purchaseFailed => '購入に失敗しました。後でもう一度お試しください';

  @override
  String get subscription_purchaseError => '購入に失敗しました';

  @override
  String get subscription_restoreSuccess => '購入が復元されました';

  @override
  String get subscription_restoreNotFound => '復元できる購入が見つかりませんでした';

  @override
  String get subscription_restoreFailed => '復元に失敗しました。後でもう一度お試しください';

  @override
  String get subscription_restoreError => '復元に失敗しました';

  @override
  String get subscription_planAnnual => '年間プラン';

  @override
  String get subscription_planAnnualDesc =>
      '年間無制限の写真分析、アルバムアップロード、手動入力。個別健康リマインダー付き';

  @override
  String get subscription_planQuarterly => '3ヶ月プラン';

  @override
  String get subscription_planQuarterlyDesc => '3ヶ月無制限の写真分析、アルバムアップロード、手動入力';

  @override
  String get subscription_planMonthly => '月間プラン';

  @override
  String get subscription_planMonthlyDesc => '無制限の写真分析、アルバムアップロード、手動入力';

  @override
  String get subscription_planDurationYear => '1年';

  @override
  String get subscription_planDurationQuarter => '3ヶ月';

  @override
  String get subscription_planDurationMonth => '1ヶ月';

  @override
  String get subscription_bestValue => '最もお得';

  @override
  String get subscription_unitDay => '日';

  @override
  String get subscription_unitWeek => '週間';

  @override
  String get subscription_unitMonth => 'ヶ月';

  @override
  String get subscription_unitYear => '年';

  @override
  String get subscription_trialPrefix => '無料トライアル ';

  @override
  String get subscription_title => '配料探偵 Pro にアップグレード';

  @override
  String get subscription_loadError => 'サブスクリプションオプションを読み込めませんでした';

  @override
  String get subscription_retryHint => '後でもう一度お試しください';

  @override
  String get subscription_infoTitle => 'サブスクリプションについて';

  @override
  String get subscription_infoContent =>
      '購読で解除される機能：写真分析、アルバムアップロード分析、原材料の手動入力。\n購入確認後、iTunesアカウントに課金されます。サブスクリプションは現在の期間終了24時間前に自動更新されます。iTunesアカウント設定で管理・キャンセルできます。';

  @override
  String get subscription_termsOfService => '利用規約';

  @override
  String get subscription_privacyPolicy => 'プライバシーポリシー';

  @override
  String get subscription_restorePurchases => '購入を復元';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo、その後 $price で自動更新。いつでもキャンセル可能';
  }

  @override
  String get subscription_subscribeNow => '今すぐ登録';

  @override
  String get profile_defaultUserName => 'ユーザー';

  @override
  String get profile_loggedInUser => 'ログイン済み';

  @override
  String get profile_emailBound => '認証済み';

  @override
  String get profile_supabaseAccount => 'Supabaseアカウント';

  @override
  String get profile_healthProfileEnabled => '健康プロファイル有効。分析に個別の健康アドバイスが含まれます。';

  @override
  String get profile_healthProfileDisabled =>
      '健康プロファイルを補完すると、高糖・高塩・高添加物製品があなたに適しているかより正確に判断できます。';

  @override
  String get profile_editHealthInfo => '健康情報を編集';

  @override
  String get profile_addHealthInfo => '健康情報を追加';

  @override
  String get profile_healthInfoTitle => '健康情報';

  @override
  String get profile_healthInfoSubtitle => 'このデータはモデルからの食事アラートとリスク警告に直接影響します。';

  @override
  String get profile_statsTitle => '使用統計';

  @override
  String get profile_statsSubtitle => 'このアカウントに同期された分析記録に基づきます。';

  @override
  String get profile_analysisCount => '分析回数';

  @override
  String get profile_healthyFood => '良好食品';

  @override
  String get profile_attentionFood => '要注意';

  @override
  String get profile_accountSection => 'アカウントとサービス';

  @override
  String get profile_accountSectionDesc => 'アカウント管理、ガイドの閲覧、データの使用方法を確認。';

  @override
  String get profile_helpDesc => 'アップロード、認識、分析、履歴のガイド';

  @override
  String get profile_privacyPolicyDesc => '健康データ、画像、分析結果の取り扱いについて';

  @override
  String get profile_icpRecord => 'ICP登録情報';

  @override
  String get profile_deleteAccountDesc => 'アカウントとすべての分析履歴を完全に削除';

  @override
  String get profile_signOutDesc => 'ログアウトしてログインページに戻る';

  @override
  String get profile_pro => '配料探偵 Pro';

  @override
  String get profile_upgradePro => 'Proにアップグレード';

  @override
  String get profile_proActive => '有効';

  @override
  String get profile_proInactive => '無効';

  @override
  String get profile_proEnabledDesc => '有効 — 画像アップロードとテキスト分析がロック解除されました';

  @override
  String get profile_proDisabledDesc => '無効 — カメラ、ギャラリー、手動入力分析を利用するには登録してください';

  @override
  String get profile_checkingStatus => '会員ステータスを確認中...';

  @override
  String get profile_signOutTitle => 'ログアウト';

  @override
  String get profile_signOutContent => '分析機能を使用するには再ログインが必要です。ログアウトしますか？';

  @override
  String get profile_cancel => 'キャンセル';

  @override
  String get profile_signOutConfirm => 'ログアウト';

  @override
  String get profile_deleteAccountTitle => 'アカウント削除';

  @override
  String get profile_deleteAccountContent =>
      'アカウント、すべての分析履歴、健康情報は完全に削除され、復元できません。確認しますか？';

  @override
  String get profile_deleteAccountConfirm => '削除を確認';

  @override
  String get profile_finalConfirmTitle => '最終確認';

  @override
  String get profile_finalConfirmContent =>
      'この操作は元に戻せません。確認するとアカウントとすべてのデータが即座に削除されます。';

  @override
  String get profile_thinkAgain => 'もう一度考える';

  @override
  String get profile_accountDeleted => 'アカウントが削除されました';

  @override
  String get profile_deleteFailed => '削除失敗: ';

  @override
  String get profile_healthDialogTitle => '個人・健康情報';

  @override
  String get profile_nickname => 'ニックネーム';

  @override
  String get profile_gender => '性別';

  @override
  String get profile_height => '身長(cm)';

  @override
  String get profile_weight => '体重(kg)';

  @override
  String get profile_healthHistory => '既往健康状況';

  @override
  String get profile_healthHistoryHint => '例：高血圧、耐糖能異常、腎疾患（空欄可）';

  @override
  String get profile_healthNote => '分析時にこの情報を基に、高糖・高塩や不適切な成分の個別アラートを提供します。';

  @override
  String get profile_healthConsent =>
      '上記の健康情報を、今回の分析結果の生成のみを目的として第三者AIサービスに送信することに同意します。';

  @override
  String get profile_healthConsentRequired => '先に健康情報の取り扱いについて確認し、同意してください。';

  @override
  String get profile_save => '保存';

  @override
  String get profile_ok => 'OK';

  @override
  String get profile_male => '男性';

  @override
  String get profile_female => '女性';

  @override
  String get profile_otherGender => 'その他';

  @override
  String get profile_noDisclose => '非公開';

  @override
  String profile_heightFormat(Object v) {
    return '身長 $v cm';
  }

  @override
  String profile_weightFormat(Object v) {
    return '体重 $v kg';
  }

  @override
  String profile_conditionsFormat(Object v) {
    return '既往歴: $v';
  }

  @override
  String get profile_noHealthData => '健康情報を追加すると、分析結果に個別の食事アラートが含まれます。';

  @override
  String get profile_helpTitle => 'ヘルプ';

  @override
  String get profile_helpStep1 => '1. 分析ページで食品パッケージ画像をアップロードするか、手動で成分を入力します。';

  @override
  String get profile_helpStep2 => '2. システムが成分テキストを抽出し、モデルが項目ごとに分析します。';

  @override
  String get profile_helpStep3 => '3. 健康情報を追加している場合、結果に個別の食事アラートが含まれます。';

  @override
  String get profile_helpStep4 => '4. 各分析は自動的にアカウントの履歴に保存されます。';

  @override
  String get profile_loginPromptTitle => 'ログインして全機能を利用';

  @override
  String get profile_loginPromptDesc =>
      'ログインすると分析履歴の表示、健康プロファイルの管理、個別の食事アラートが利用できます。';

  @override
  String get profile_loginButton => 'ログイン / 登録';

  @override
  String get ocr_review_title => '成分内容の確認';

  @override
  String ocr_review_description(Object count) {
    return '以下は画像認識結果です。分析前に編集または追加できます。\nOCRが$count項目の成分を認識しました。';
  }

  @override
  String get ocr_review_enterContent => '成分内容を入力してください';

  @override
  String get ocr_review_productName => '製品名（任意）';

  @override
  String get ocr_review_productNameHint => '例：フレーバーヨーグルト';

  @override
  String get ocr_review_ingredients => '成分内容';

  @override
  String get ocr_review_ingredientsHint => '例：小麦粉、砂糖、植物油、食塩、香料';

  @override
  String get ocr_review_delimiterHint =>
      'ヒント：成分はカンマ、セミコロン、改行で区切れます。栄養成分（タンパク質、脂質など）も残すとより完全な分析が可能です。';

  @override
  String get ocr_review_proOnly => 'Pro会員限定';

  @override
  String get ocr_review_later => '後で';

  @override
  String get ocr_review_upgradePro => 'Proにアップグレード';

  @override
  String get ocr_review_back => '戻って修正';

  @override
  String get ocr_review_analyzing => '分析中…';

  @override
  String get ocr_review_startAnalysis => '分析を開始';

  @override
  String get ocr_review_analysisFailed => '分析失敗: ';

  @override
  String get login_forgotPasswordUnavailable =>
      'パスワードのセルフリセットは現在ご利用いただけません。登録メールから support@ingredient-detective.com までご連絡ください。';
}
