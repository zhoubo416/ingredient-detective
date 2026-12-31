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
  String get home_inputButton => '手入力';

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
  String get analysis_retry => '再試行';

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
  String get analysis_personalizedAdvice => 'あなたへの食事アドバイス';

  @override
  String get analysis_streamAdvice => '食事のアドバイスをまとめています…';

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
  String get home_startAnalysis => '分析を開始';

  @override
  String get home_history => '履歴';

  @override
  String get home_profile => 'マイページ';

  @override
  String get home_tagline => '原材料をスキャンして健康評価を取得';

  @override
  String get home_permissionTest => '権限テスト';

  @override
  String get home_analysisTab => 'スキャン';

  @override
  String get home_historyTab => '履歴';

  @override
  String get guest_trial => 'ゲストは1回無料で分析できます。結果は保存されません。';

  @override
  String get guest_mealUpload => '確認後、食事の写真をQwenに送信します。個人情報を含む写真は避けてください。';

  @override
  String get camera_loginPrompt => '無料体験は終了しました。ログインすると分析を続けられます。';

  @override
  String get camera_loginRegister => 'ログイン / アカウント作成';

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
  String get camera_confirm => '確認';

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
  String get camera_imagePrefix => '画像:';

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
  String get camera_recommended => '原材料表示を撮影';

  @override
  String get camera_fromGallery => '写真から';

  @override
  String get camera_galleryDesc => '保存済みのパッケージ画像をアップロードして認識と分析を行います。';

  @override
  String get camera_manualInputDesc => '鮮明な画像がない場合、商品名と原材料テキストを手動で入力してください。';

  @override
  String get camera_manualInputButton => '手入力';

  @override
  String get camera_photoTipsTitle => 'きれいに撮るコツ';

  @override
  String get camera_mealTips =>
      '料理が隠れないように、お皿全体を撮影します。複数の料理を一緒に撮り、後から量を調整できます。';

  @override
  String get camera_mealNote => '油の量や見えない材料は判断しにくいため、カロリーは目安です。';

  @override
  String get camera_packageTips => '袋を平らにし、光の反射を避けて原材料表示の最初から最後まで正面から撮影します。';

  @override
  String get camera_packageNote =>
      '読み取った原材料を確認・修正してから、加工度や表示の注意点、食事のアドバイスを確認できます。';

  @override
  String get login_subtitleSignUp => 'アカウントを作成して開始';

  @override
  String get login_subtitleSignIn => 'ログインすると分析結果を保存し、後から確認できます。';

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
  String get analysis_processingLabel => '加工度';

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
  String get history_sourceManual => '手入力';

  @override
  String get history_sourceDefault => '原材料分析';

  @override
  String get history_all => 'すべて';

  @override
  String get history_meals => 'カロリー';

  @override
  String get history_adjusted => '分量を変更済み';

  @override
  String get history_title => '分析履歴';

  @override
  String get history_description => 'タップで詳細、下に引いて更新、左スワイプで削除。';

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
  String get history_emptyDesc => '食事や原材料表示を撮影すると、分析結果が保存されます。';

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
  String get duel_loginPrompt => 'ログインして対決に参加';

  @override
  String get duel_loginDesc => 'カードを集めて他の探偵に挑戦し、対戦結果を確認しましょう。';

  @override
  String get camera_ocrUnavailable => '文字を認識できません。後で再試行するか、原材料を手入力してください。';

  @override
  String get history_loginPrompt => 'ログインして分析履歴を表示';

  @override
  String get history_loginDesc => 'ログインしてカロリーや原材料の分析結果を確認し、分量を調整できます。';

  @override
  String get history_loginButton => 'ログイン / アカウント作成';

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
  String get subscription_trialPrefix => '無料トライアル';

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
  String get profile_signOutDesc => 'ログアウトしてゲストとして利用する';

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
  String get profile_signOutContent => '履歴を表示するには再ログインが必要です。ログアウトしますか？';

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
  String get profile_deleteAccountConfirm => 'アカウント削除';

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
  String get profile_deleteFailed => '削除失敗:';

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
      'この分析を行う目的に限り、上記の健康情報を第三者のAIサービスに送信することに同意します。';

  @override
  String get profile_healthConsentRequired => '先に健康情報の取り扱いについて確認し、同意してください。';

  @override
  String get profile_save => '保存';

  @override
  String get profile_ok => '決定';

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
  String get profile_loginButton => 'ログイン / アカウント作成';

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
  String get ocr_review_ingredients => '原材料';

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
  String get ocr_review_back => '戻る';

  @override
  String get ocr_review_analyzing => '分析中…';

  @override
  String get ocr_review_startAnalysis => '分析を開始';

  @override
  String get ocr_review_analysisFailed => '分析失敗:';

  @override
  String get login_forgotPasswordUnavailable =>
      'パスワードのセルフリセットは現在ご利用いただけません。登録メールから support@ingredient-detective.com までご連絡ください。';

  @override
  String get common_ok => '決定';

  @override
  String get common_close => '閉じる';

  @override
  String get common_view => '表示';

  @override
  String get common_remove => '取り除く';

  @override
  String get common_undo => '元に戻す';

  @override
  String get common_failed => 'あとは是非お試しください。';

  @override
  String get common_loadFailed => '積み込みは出来ません。再度お試しください。';

  @override
  String get home_feedback => 'ご意見';

  @override
  String get home_duels => '対決';

  @override
  String get home_duelTitle => '探偵対決';

  @override
  String get camera_unavailable => 'カメラのご用意はございません。';

  @override
  String get camera_initFailure => 'カメラを起動できません。';

  @override
  String get camera_takeFailure => '写真を撮ることができません。';

  @override
  String get camera_pickFailure => '写真は選択できません。';

  @override
  String get camera_frameMeal => 'フレームの食事全体に合います。';

  @override
  String get camera_frameLabel => 'フレーム内の全成分リストにフィットします。';

  @override
  String get camera_capture => '写真を撮る';

  @override
  String get camera_angle => '上記から光の角度で全プレートを撮影します。';

  @override
  String get camera_center => '成分リストをセンタリングし、すべてのテキストをフォーカスに保ちます。';

  @override
  String get camera_switch => 'カメラを切り替え';

  @override
  String get camera_quotaLoading => '日々の限界をチェックする...';

  @override
  String get camera_quick => 'かんたん分析';

  @override
  String get camera_meal => 'カロリー';

  @override
  String get camera_label => '原材料';

  @override
  String get camera_question => 'この食事は何カロリー？';

  @override
  String get camera_selectLabel => '原材料表示の写真を選択';

  @override
  String get camera_nutrients => 'お皿全体を撮影して、カロリー・たんぱく質・脂質・炭水化物を推定します。';

  @override
  String get camera_clearLabel => '成分リスト全体でクリアな画像を選択します。';

  @override
  String get camera_selectPhoto => '写真を選択';

  @override
  String get camera_takeMeal => '食事を撮影';

  @override
  String get camera_mealCost => '認識に成功すると、分析回数を1回分消費します。';

  @override
  String get camera_cardRule => '対決用のカードは写真の分析結果からのみ作成できます。';

  @override
  String get meal_breakfast => '朝食';

  @override
  String get meal_lunch => '昼食';

  @override
  String get meal_dinner => '夕食';

  @override
  String get meal_snack => '間食';

  @override
  String get meal_energy => 'カロリー';

  @override
  String get meal_carbs => '炭水化物';

  @override
  String get meal_fat => '脂質';

  @override
  String get meal_protein => 'たんぱく質';

  @override
  String get meal_grams => 'g';

  @override
  String get meal_kcal => 'kcal';

  @override
  String get meal_unchanged => '元の食事とほぼ同じ';

  @override
  String meal_more(Object amount) {
    return '元の食事より$amount多い';
  }

  @override
  String meal_less(Object amount) {
    return '元の食事より$amount少ない';
  }

  @override
  String get meal_recheck => '食品と分量を確認してください。';

  @override
  String meal_tip(Object food, Object nutrient) {
    return '$nutrientを調整するには、最も多く含む$foodから見直しましょう。';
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
  String get meal_editTime => '食事の日時を変更';

  @override
  String get meal_future => '未来の日時は選択できません。';

  @override
  String get meal_timeAuto => '時刻を変更すると食事の種類が自動で変わります。手動でも変更できます。';

  @override
  String get meal_time => '食事の日時';

  @override
  String get meal_prev => '前日';

  @override
  String get meal_next => '翌日';

  @override
  String meal_today(Object count) {
    return '今日の摂取量 · $count食';
  }

  @override
  String meal_day(Object count) {
    return '1日の摂取量 · $count食';
  }

  @override
  String meal_estimate(Object value) {
    return '≈ $value kcal';
  }

  @override
  String meal_range(Object range) {
    return '推定範囲：$range kcal';
  }

  @override
  String get meal_selectionTime => '撮影日時が不明なため、写真を選択した日時を使用します。';

  @override
  String get meal_photoTime => '写真の撮影日時を使用しています。';

  @override
  String get meal_badPhoto => '写真を読み込めません。JPEGまたはPNG画像を選択してください。';

  @override
  String get meal_noFood => '食べ物を認識できませんでした。より鮮明な写真をお試しください。';

  @override
  String get meal_quota => '本日の分析回数を使い切りました。明日もう一度試すか、ポイントで回数を追加してください。';

  @override
  String get meal_invalid => '推定できませんでした。別の角度から撮影してみてください。';

  @override
  String get meal_failed => '推定できません。通信環境を確認してもう一度お試しください。';

  @override
  String get meal_confirm => '食事の写真を確認';

  @override
  String get meal_title => '推定カロリー';

  @override
  String get meal_review => 'この食事のカロリーを推定';

  @override
  String get meal_uploadNotice =>
      '確認すると、食事の写真と共有に同意した健康情報がQwenに送信されます。当社のサーバーには推定結果のみが保存され、写真は保存されません。個人情報が写った写真は避けてください。';

  @override
  String get meal_cost => '認識に成功すると、分析回数を1回分消費します。';

  @override
  String get meal_busy => '食品を認識中…';

  @override
  String get meal_send => '送信して推定';

  @override
  String get meal_again => '再計算';

  @override
  String get meal_reselect => '別の写真を選択';

  @override
  String get meal_weight => '食べた量';

  @override
  String get meal_weightHint => '0.1–10000 g';

  @override
  String get meal_unsaved => '未保存の変更';

  @override
  String get meal_discard => '変更を破棄';

  @override
  String meal_saved(Object date, Object type) {
    return '✓ $date · $type';
  }

  @override
  String get meal_advice => '食事のヒント';

  @override
  String get meal_include => 'その日の摂取量に含める';

  @override
  String get meal_includeHint => '現在の分量でカロリーと栄養素を集計します。';

  @override
  String get meal_excludeHint => '合計には含めず、推定結果だけを保存します。';

  @override
  String get meal_scale => '残りの食品を元の分量に合わせて一括調整';

  @override
  String get meal_half => '半量';

  @override
  String get meal_one => '1人前';

  @override
  String get meal_two => '2人前';

  @override
  String get meal_items => '料理の内訳';

  @override
  String get meal_edit => '食品をタップして重さを変更できます。';

  @override
  String get meal_autoSave => '食品をタップして重さを変更できます。変更は自動保存され、分析回数は減りません。';

  @override
  String get meal_saveFailed => '保存できませんでした。タップして再試行してください。';

  @override
  String get meal_restore => '元の食事に戻す';

  @override
  String get meal_editWeight => '重量を変更';

  @override
  String meal_removed(Object food) {
    return '$foodを削除しました';
  }

  @override
  String get meal_disclaimer =>
      '写真では正確な分量や油、ソースの量は分かりません。カロリーと栄養素は推定値であり、医学的な助言ではありません。';

  @override
  String get meal_back => '履歴に戻る';

  @override
  String get meal_new => '別の食事を撮影';

  @override
  String get history_today => '今日';

  @override
  String get history_daily => '日別';

  @override
  String get history_recent => '最近の記録';

  @override
  String get history_excluded => '摂取から除外される';

  @override
  String history_counted(Object value) {
    return '✓ ≈ $value kcal';
  }

  @override
  String history_moved(Object date) {
    return '$date年(昭和15年)に移転';
  }

  @override
  String get history_emptyDay => '当日のマッチングレコードなし';

  @override
  String get duel_alreadyMinted => 'この分析には既にカードがあります。';

  @override
  String get duel_unverifiedError => 'マニュアルエントリーのカードは記載できません。';

  @override
  String get duel_full => '出品枠がありません。カードを取り下げるか、ポイントで枠を追加してください。';

  @override
  String get duel_alreadyListed => 'このカードは既に市場であります。';

  @override
  String get duel_usedError => 'このカードは既に購入済みです。';

  @override
  String get duel_defendedError => 'このカードは既にチャレンジしておらず、再発行はできません。';

  @override
  String get duel_limit => '本日の対戦回数を使い切りました。明日もう一度試すか、ポイントで回数を追加してください。';

  @override
  String get duel_own => '自分のカードにチャレンジできません。';

  @override
  String get duel_insufficient => 'ポイントが足りません';

  @override
  String get duel_maxError => '最大レベルに達しました。';

  @override
  String get duel_closed => 'リストクローズ。別のカードを試してください。';

  @override
  String get duel_missing => 'こちらのカードでは、食材のご用意はございません。';

  @override
  String get duel_points => '探偵ポイント';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return '勝ち $wins · 負け $losses · 引き分け $draws';
  }

  @override
  String get duel_redeem => '交換';

  @override
  String get duel_analyses => '本日の分析';

  @override
  String get duel_today => '本日の対戦';

  @override
  String get duel_slots => '出品枠';

  @override
  String get duel_cards => 'マイカード';

  @override
  String get duel_market => 'マーケット';

  @override
  String get duel_reports => '戦績';

  @override
  String get duel_empty => 'カードはまだありません';

  @override
  String get duel_emptyHint => '原材料表示の写真を選択 › 分析を開始 › カード作成';

  @override
  String get duel_listed => '出品中';

  @override
  String get duel_unverified => '収集のみ';

  @override
  String get duel_challenged => 'すでにチャレンジ';

  @override
  String get duel_list => '出品する';

  @override
  String get duel_listings => '出品一覧';

  @override
  String get duel_keep => '防御に成功したカードは出品が続きます。';

  @override
  String get duel_flipHint => 'カードをめくるまで裏面だけが表示されます。';

  @override
  String get duel_marketEmpty => '挑戦できるカードがありません';

  @override
  String get duel_wait => 'カードを出品して、他の探偵からの挑戦を待ちましょう。';

  @override
  String duel_challenges(Object count) {
    return 'チャレンジ:$count';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return '原材料 $ingredients · 添加物 $additives';
  }

  @override
  String get duel_yours => 'あなたのリスト';

  @override
  String get duel_withdraw => '取り下げる';

  @override
  String get duel_challenge => '挑戦';

  @override
  String get duel_noResults => '対戦記録はまだありません';

  @override
  String get duel_start => 'マーケットでカードを選び、健康度か有害度で対決しましょう。カードをめくると結果が分かります。';

  @override
  String get duel_drawShort => '引き分け';

  @override
  String get duel_win => '勝ち';

  @override
  String get duel_loss => '負け';

  @override
  String get duel_attacked => '挑戦した';

  @override
  String get duel_defended => '防御した';

  @override
  String get duel_health => '健康度';

  @override
  String get duel_harm => '有害度';

  @override
  String duel_earned(Object points) {
    return '+$points ポイント';
  }

  @override
  String get duel_listQuestion => 'マーケットに出品しますか？';

  @override
  String duel_listConfirm(Object card) {
    return '$card を裏向きで出品します。防御に成功すると残り、負けるか引き分けると取り下げられます。挑戦は最大3回です。';
  }

  @override
  String get duel_publish => '出品する';

  @override
  String get duel_waiting => '出品しました。挑戦を待っています。';

  @override
  String get duel_listFailed => '出品できませんでした。もう一度お試しください。';

  @override
  String get duel_withdrawn => '出品を取り下げました。';

  @override
  String get duel_withdrawFailed => '出品を取り下げられませんでした。もう一度お試しください。';

  @override
  String get duel_noVerified => '対戦できる確認済みカードがありません。';

  @override
  String get duel_failed => 'チャレンジが失敗しました。もう一度お試しください。';

  @override
  String get duel_flip => 'カード対決';

  @override
  String get duel_opponent => '対戦相手';

  @override
  String get duel_select => '対戦カードを選択';

  @override
  String get duel_dimension => '比較する項目を選択';

  @override
  String get duel_healthMode => '健康度';

  @override
  String get duel_harmMode => '有害度';

  @override
  String get duel_higherHealth => '健康度が高い方の勝ち';

  @override
  String get duel_higherHarm => '有害度が高い方の勝ち';

  @override
  String get duel_mine => '自分';

  @override
  String get duel_play => 'カードをめくる · 対戦1回分';

  @override
  String get duel_rules =>
      'サーバーが勝敗を判定するまで相手のカードは見えません。攻撃は各カード1回まで。防御に成功すると出品が続きます。';

  @override
  String get duel_draw => '引き分け';

  @override
  String get duel_attackWin => '挑戦成功';

  @override
  String get duel_defenseWin => '防御成功';

  @override
  String get duel_attackLoss => '挑戦失敗';

  @override
  String get duel_defenseLoss => '防御失敗';

  @override
  String get duel_youAttack => 'あなたの攻撃';

  @override
  String get duel_theyAttack => '彼らの攻撃';

  @override
  String get duel_youDefend => 'あなたの防衛';

  @override
  String get duel_theyDefend => '彼らの防衛';

  @override
  String get duel_fixed => 'カードが作成されるとスコアは固定されます。サーバーは結果を決定します。';

  @override
  String duel_redeemTitle(Object item) {
    return '$item と交換しますか？';
  }

  @override
  String duel_price(Object cost) {
    return '$cost ポイント';
  }

  @override
  String get duel_accept => '交換を確定';

  @override
  String duel_redeemed(Object item) {
    return '交換しました · $item';
  }

  @override
  String get duel_redeemFailed => '交換が失敗しました。もう一度お試しください。';

  @override
  String get duel_earnMore => 'ポイントが足りません。対決に勝ってポイントを集めましょう。';

  @override
  String get duel_expires => '対決でポイントを獲得できます。交換した追加枠は当日のみ有効です。';

  @override
  String get duel_max => '上限';

  @override
  String get duel_pending => '交換中…';

  @override
  String get duel_ingredientCount => '原材料';

  @override
  String get duel_additives => '添加物';

  @override
  String get duel_highRisk => '高リスク';

  @override
  String get duel_caution => '要注意';

  @override
  String get duel_verification => '検証';

  @override
  String get duel_verified => '確認済み';

  @override
  String get duel_collection => '収集のみ';

  @override
  String get duel_attack => '攻撃';

  @override
  String get duel_used => '使用済み';

  @override
  String get duel_available => '残り1回';

  @override
  String get duel_defense => '防御';

  @override
  String get duel_canList => '1回出品可能';

  @override
  String get duel_ingredients => '原材料一覧';

  @override
  String duel_frozen(Object version) {
    return 'カードのスコアは作成(バージョン$version)で固定されます。新しいルールは、このカードを変更しません。';
  }

  @override
  String get duel_legendary => '伝説';

  @override
  String get duel_epic => 'エピック';

  @override
  String get duel_rare => 'レア';

  @override
  String get duel_common => 'ノーマル';

  @override
  String get duel_detective => '探偵';

  @override
  String get duel_reset => '翌日にリセット';

  @override
  String get duel_simple => '原材料がとても少ない';

  @override
  String get duel_clean => '目立った懸念点なし';

  @override
  String get duel_reveal => 'カードをめくって点数を確認';

  @override
  String get duel_created => 'コレクションに追加しました · 対決 › マイカード';

  @override
  String get duel_manual => 'マニュアル入力の代わりに写真を使用してカードを作成します。';

  @override
  String get duel_noData => 'この分析で利用可能な成分はありません。';

  @override
  String get duel_mintFailed => 'カードを作成できません。もう一度お試しください。';

  @override
  String get duel_manualHint =>
      'マニュアルエントリは、カードになることができません。 写真を分析し、結果の下部にカードを作成します。';

  @override
  String get duel_added => 'コレクションに追加しました';

  @override
  String get duel_create => '分析結果からカードを作成';

  @override
  String get duel_listHint => '対決 › マイカード › 出品する';

  @override
  String get duel_canTrade => '対決 › 出品する';

  @override
  String get duel_cardHint => 'このスコアがカードに保存されます。マーケットでは裏面のヒントだけが表示されます。';

  @override
  String get duel_mint => 'カード作成';

  @override
  String get auth_invalid => '電子メールやパスワードが間違っている。';

  @override
  String get auth_registered => 'すでに登録済みメールアドレス。代わりにサインインしてください。';

  @override
  String get auth_unavailable => 'サービス利用不可。あとでお試しください。';

  @override
  String get profile_version => '現在のバージョン';

  @override
  String get profile_update => 'アップデートをチェックする';

  @override
  String get profile_appStore => 'アプリストアからアプリを更新します。';

  @override
  String get profile_upToDate => 'あなたのアプリは最新です。';

  @override
  String get profile_checking => 'アップデートをチェックする...';

  @override
  String get update_downloadError => 'ダウンロード失敗';

  @override
  String get update_browser => 'お使いのブラウザでダウンロードページを開きます。';

  @override
  String get update_retry => 'ダウンロードが失敗しました。 接続をチェックし、もう一度お試しください。';

  @override
  String get update_open => 'ダウンロードページを開く';

  @override
  String get update_permission => 'インストール権限が必要';

  @override
  String get update_installHelp => 'このアプリは、システムの設定で更新をインストールし、もう一度試すことができます。';

  @override
  String get update_busy => 'ダウンロード更新';

  @override
  String get update_available => '更新可能';

  @override
  String get update_changes => 'このアップデートには、改善とバグ修正が含まれています。';

  @override
  String get update_distributor => 'Pgyer からのこの更新は、現在のバージョンを置き換え、分析履歴を保持します。';

  @override
  String get update_now => '今すぐ更新';

  @override
  String get permission_camera => '必要なカメラアクセス';

  @override
  String get permission_photos => '必要な写真アクセス';

  @override
  String get permission_cameraPurpose => '食事や原材料表示を撮影して分析するため、カメラを使用します。';

  @override
  String get permission_photosPurpose => '分析する食事や原材料表示の写真を選択します。';

  @override
  String get permission_hint => 'デバイス設定でこのアプリへのアクセスを許可し、再び戻って試してみてください。';

  @override
  String get permission_closeApp => 'アプリを閉じる';
}
