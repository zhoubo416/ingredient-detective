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
  String get analysis_score => '配料健康度';

  @override
  String get analysis_compliance => '标签检查';

  @override
  String get analysis_complianceNoObviousIssue => '未发现明显问题';

  @override
  String get analysis_complianceCheckLabel => '建议核对标签';

  @override
  String get analysis_complianceInsufficient => '信息不足';

  @override
  String get analysis_scoreBasis => '评分依据';

  @override
  String get analysis_scoreBasisHighRiskAdditive => '高风险添加剂';

  @override
  String get analysis_scoreBasisCautionAdditive => '需注意的添加剂';

  @override
  String get analysis_scoreBasisAdditiveCount => '添加剂数量偏多';

  @override
  String get analysis_scoreBasisSugarFirst => '糖类排在前三位';

  @override
  String get analysis_scoreBasisSaltFirst => '盐/钠排在前三位';

  @override
  String get analysis_scoreBasisFatFirst => '油脂排在前三位';

  @override
  String get analysis_scoreBasisUltraProcessed => '香精、色素、增稠剂同时出现';

  @override
  String get analysis_scoreBasisProcessingHigh => '加工程度较高';

  @override
  String get analysis_basisVerified => '依据';

  @override
  String get analysis_basisUnverified => '模型判断';

  @override
  String get analysis_streamWaitingHeader => '正在读取配料表…';

  @override
  String get analysis_streamGenerating => '正在逐条分析配料…';

  @override
  String analysis_quotaRemaining(Object count) {
    return '今日剩余 $count 次';
  }

  @override
  String get analysis_quotaExceeded => '今日额度已用完，请明天再试';

  @override
  String get analysis_rateLimited => '操作过于频繁，请稍后再试';

  @override
  String get analysis_cachedHint => '相同配料表已分析过，本次直接复用结果';

  @override
  String get analysis_retry => '重新分析';

  @override
  String get analysis_errorGeneric => '分析失败，请稍后重试';

  @override
  String get analysis_errorTimeout => '分析超时，请重试';

  @override
  String get analysis_errorOutput => '模型返回内容异常，请重试';

  @override
  String get analysis_errorNoIngredients => '没有识别到配料，请重新拍照或手动输入';

  @override
  String get analysis_errorImageTooLarge => '图片太大或格式不支持，请压缩后重试';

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

  @override
  String get home_startAnalysis => '开始分析';

  @override
  String get home_history => '历史记录';

  @override
  String get home_profile => '我的';

  @override
  String get home_tagline => '识别配料，给出健康判断';

  @override
  String get home_permissionTest => '权限测试';

  @override
  String get home_analysisTab => '分析';

  @override
  String get home_historyTab => '历史';

  @override
  String get camera_loginPrompt => '登录后解锁拍照分析与历史记录';

  @override
  String get camera_loginRegister => '登录/注册';

  @override
  String get camera_proExclusive => 'Pro 会员专享';

  @override
  String get camera_proDescription =>
      '配料分析功能仅对 Pro 会员开放，包括拍照分析、相册上传和手动输入配料。你仍然可以继续使用历史记录、个人资料等其他功能。';

  @override
  String get camera_later => '稍后再说';

  @override
  String get camera_upgradePro => '升级 Pro';

  @override
  String get camera_cropTitle => '框选配料表区域';

  @override
  String get camera_confirm => '确定';

  @override
  String get camera_ocrFailedMessage =>
      '这张图片没有成功识别出配料文字。你可以重新拍清晰一点的配料表，或直接手动输入配料继续分析。';

  @override
  String get camera_ocrError => 'OCR 识别失败';

  @override
  String get camera_manualInputError => '请输入至少一项配料';

  @override
  String get camera_manualInputTitle => '手动输入配料';

  @override
  String get camera_imagePrefix => '图片: ';

  @override
  String get camera_productName => '产品名（可选）';

  @override
  String get camera_ingredientsLabel => '配料内容';

  @override
  String get camera_ingredientsHint => '例如：小麦粉，白砂糖，植物油，食盐，香精';

  @override
  String get camera_continueAnalysis => '继续分析';

  @override
  String get camera_error => '错误';

  @override
  String get camera_preparing => '正在准备分析';

  @override
  String get camera_whatYouGet => '你会得到什么';

  @override
  String get camera_healthScoreTitle => '健康评分与总体判断';

  @override
  String get camera_healthScoreDesc => '先看这款食品值不值得继续了解，再决定买不买。';

  @override
  String get camera_ingredientAnalysisTitle => '逐项配料作用分析';

  @override
  String get camera_ingredientAnalysisDesc => '不是只把名字识别出来，而是解释每个配料的实际意义。';

  @override
  String get camera_healthReminderTitle => '结合健康信息的提醒';

  @override
  String get camera_healthReminderDesc => '对控糖、减脂或慢病管理用户，提示会更有针对性。';

  @override
  String get camera_proActive => 'Pro 已开通，拍照和文本分析已解锁';

  @override
  String get camera_proLocked => '当前账号未开通 Pro，分析入口已锁定';

  @override
  String get camera_upgrade => '升级';

  @override
  String get camera_takePhotoDesc => '打开拍照预览页，直接对准配料表后拍摄';

  @override
  String get camera_recommended => '推荐';

  @override
  String get camera_fromGallery => '从相册选择';

  @override
  String get camera_galleryDesc => '上传已有包装图片，继续完成识别和分析';

  @override
  String get camera_manualInputDesc => '你可以直接手动输入商品名和配料文本，适合没有清晰图片时继续分析。';

  @override
  String get camera_manualInputButton => '手动输入配料';

  @override
  String get camera_analysisDimensions => '分析维度';

  @override
  String get camera_complianceTitle => '合规性';

  @override
  String get camera_complianceDesc => '检查配料和标签表达是否清晰，识别明显风险点。';

  @override
  String get camera_processingTitle => '加工度';

  @override
  String get camera_processingDesc => '评估成分复杂度和加工程度，帮助判断天然性。';

  @override
  String get camera_dietAdviceTitle => '饮食建议';

  @override
  String get camera_dietAdviceDesc => '结合整体结果给出可执行的日常食用建议。';

  @override
  String get login_subtitleSignUp => '创建账号后开始使用';

  @override
  String get login_subtitleSignIn => '登录后才能使用识别与分析功能';

  @override
  String get login_emailLogin => '使用邮箱登录';

  @override
  String get login_emailLabel => '邮箱';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired => '请输入邮箱';

  @override
  String get login_emailInvalid => '请输入有效邮箱';

  @override
  String get login_passwordLabel => '密码';

  @override
  String get login_passwordHint => '至少 6 位';

  @override
  String get login_passwordRequired => '请输入密码';

  @override
  String get login_passwordMinLength => '密码至少需要 6 位';

  @override
  String get login_confirmPasswordLabel => '确认密码';

  @override
  String get login_confirmPasswordHint => '再次输入密码';

  @override
  String get login_confirmPasswordRequired => '请再次输入密码';

  @override
  String get login_passwordsNotMatch => '两次输入的密码不一致';

  @override
  String get login_forgotPassword => '忘记密码？';

  @override
  String get login_forgotPasswordTitle => '找回密码';

  @override
  String get login_forgotPasswordLabel => '邮箱';

  @override
  String get login_forgotPasswordHint => '输入你的注册邮箱';

  @override
  String get login_forgotPasswordSend => '发送重置邮件';

  @override
  String get login_forgotPasswordInvalidEmail => '请输入有效的邮箱地址';

  @override
  String get login_signUpButton => '创建账号';

  @override
  String get login_signInButton => '登录并进入应用';

  @override
  String get login_toggleSignUp => '没有账号？去注册';

  @override
  String get login_toggleSignIn => '已有账号？去登录';

  @override
  String get login_agreementSignUp => '注册即表示你已阅读并同意';

  @override
  String get login_agreementSignIn => '继续登录即表示你已阅读并同意';

  @override
  String get login_termsOfService => '《用户协议》';

  @override
  String get login_privacyPolicy => '《隐私政策》';

  @override
  String get login_and => '与';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed => 'Google 登录未成功，请重试';

  @override
  String get login_appleFailed => 'Apple 登录未成功，请重试';

  @override
  String get analysis_scoreExcellent => '优秀';

  @override
  String get analysis_scoreGood => '良好';

  @override
  String get analysis_scoreFair => '一般';

  @override
  String get analysis_scorePoor => '关注';

  @override
  String get analysis_processingLight => '轻度加工';

  @override
  String get analysis_processingMedium => '中度加工';

  @override
  String get analysis_processingHigh => '高度加工';

  @override
  String get analysis_processingUnknown => '未知';

  @override
  String get analysis_ingredientHigh => '高风险';

  @override
  String get analysis_ingredientSafe => '安全';

  @override
  String get analysis_ingredientCaution => '需关注';

  @override
  String get analysis_ingredientAdditive => '添加剂';

  @override
  String get analysis_ingredientNormal => '常规';

  @override
  String get analysis_unknownFood => '未知食品';

  @override
  String get analysis_pendingModel => '待模型返回';

  @override
  String get analysis_processingLabel => '加工 ';

  @override
  String get analysis_resultTitle => '分析结果';

  @override
  String get analysis_ingredientSection => '配料信息';

  @override
  String get analysis_fieldFunction => '作用分析';

  @override
  String get analysis_fieldNutrition => '营养价值';

  @override
  String get analysis_fieldComplianceProcessing => '合规/加工';

  @override
  String get analysis_fieldRisk => '风险提示';

  @override
  String get analysis_fieldAdvice => '建议';

  @override
  String get analysis_expandAll => '展开全部配料';

  @override
  String get analysis_collapseAll => '收起配料明细';

  @override
  String analysis_itemsRemaining(Object count) {
    return '$count 项配料未展开';
  }

  @override
  String get analysis_generatingDetails => '详细配料分析生成中，请稍候刷新。';

  @override
  String get analysis_noDetails => '暂未返回详细配料明细。';

  @override
  String get analysis_detailFailed => '详细分析生成失败';

  @override
  String get analysis_detailGenerating => '正在补充详细配料分析';

  @override
  String get analysis_detailError => '详细结果刷新异常';

  @override
  String get analysis_detailFailedMessage => '模型没有返回可用的结构化结果，请重新发起分析。';

  @override
  String get analysis_detailGeneratingMessage =>
      '系统已经返回初步结论，正在继续补全每个配料的作用分析。你可以停留在此页等待，也可以手动刷新。';

  @override
  String get analysis_detailErrorMessage => '最近一次刷新没有成功，但不会影响已展示的结果。可以稍后再次刷新。';

  @override
  String get analysis_generating => '生成中';

  @override
  String get analysis_refetch => '重新获取结果';

  @override
  String get analysis_refreshDetails => '刷新详细结果';

  @override
  String get analysis_extraInfo => '补充说明';

  @override
  String get analysis_extraDesc => '这里展示额外的宣称分析与结果刷新状态。';

  @override
  String get analysis_disclaimer => '免责声明';

  @override
  String get analysis_disclaimerContent =>
      '本分析由 AI 模型根据配料表与公开资料生成，仅供参考，不构成医疗或法律建议。\n食品添加剂信息参考《GB 2760-2024 食品添加剂使用标准》及公开资料。\n是否合规以监管部门和产品标签为准。\n如有特殊健康状况，请咨询专业医生或营养师。';

  @override
  String get analysis_reportClaimTitle => '宣称分析';

  @override
  String get analysis_reportPollTitle => '轮询状态';

  @override
  String get analysis_reportPollError => '最近一次刷新错误';

  @override
  String get analysis_reportDetailTitle => '详细分析状态';

  @override
  String get analysis_reportDetailError => '详细配料分析失败';

  @override
  String get analysis_labelCompliance => '合规';

  @override
  String get analysis_labelProcessing => '加工';

  @override
  String get history_sourceImage => '图片识别';

  @override
  String get history_sourceManual => '手动输入';

  @override
  String get history_sourceDefault => '配料分析';

  @override
  String get history_title => '分析历史';

  @override
  String get history_description => '下拉可刷新，左滑记录可删除。每条记录都保留评分、结论与配料级解释。';

  @override
  String history_metricTotal(Object count) {
    return '累计 $count 条';
  }

  @override
  String history_metricHealthy(Object count) {
    return '较优 $count 条';
  }

  @override
  String history_metricAttention(Object count) {
    return '需关注 $count 条';
  }

  @override
  String get history_emptyTitle => '还没有分析历史';

  @override
  String get history_emptyDesc => '先去上传一张配料表，系统会自动保存你的识别记录，后续可以回看每个配料的作用与整体结论。';

  @override
  String get history_deleteTitle => '确认删除';

  @override
  String get history_deleteContent => '确定要删除这条分析记录吗？';

  @override
  String get history_delete => '删除';

  @override
  String get history_deleteSuccess => '删除成功';

  @override
  String get history_unnamedProduct => '未命名商品';

  @override
  String history_ingredientCount(Object count) {
    return '$count 项配料';
  }

  @override
  String get history_loginPrompt => '登录后查看分析历史';

  @override
  String get history_loginDesc => '登录账号后，你的每次配料分析都会自动保存，方便随时回看和对比。';

  @override
  String get history_loginButton => '登录 / 注册';

  @override
  String get history_syncing => '正在同步历史记录';

  @override
  String history_previewIngredients(Object count) {
    return '识别到 $count 项配料，查看详情了解逐项分析。';
  }

  @override
  String get history_previewDefault => '查看这次分析的完整配料解释与个性化提醒。';

  @override
  String get subscription_purchaseCancelled => '购买已取消';

  @override
  String get subscription_purchaseFailed => '购买失败，请稍后重试';

  @override
  String get subscription_purchaseError => '购买失败';

  @override
  String get subscription_restoreSuccess => '购买已恢复';

  @override
  String get subscription_restoreNotFound => '没有找到可恢复的购买记录';

  @override
  String get subscription_restoreFailed => '恢复购买失败，请稍后重试';

  @override
  String get subscription_restoreError => '恢复购买失败';

  @override
  String get subscription_planAnnual => '年度会员';

  @override
  String get subscription_planAnnualDesc => '全年无限次拍照分析、相册上传和手动输入配料，含个性化健康提醒';

  @override
  String get subscription_planQuarterly => '季度会员';

  @override
  String get subscription_planQuarterlyDesc => '三个月无限次拍照分析、相册上传和手动输入配料';

  @override
  String get subscription_planMonthly => '月度会员';

  @override
  String get subscription_planMonthlyDesc => '无限次拍照分析、相册上传和手动输入配料';

  @override
  String get subscription_planDurationYear => '1年';

  @override
  String get subscription_planDurationQuarter => '3个月';

  @override
  String get subscription_planDurationMonth => '1个月';

  @override
  String get subscription_bestValue => '最划算';

  @override
  String get subscription_unitDay => '天';

  @override
  String get subscription_unitWeek => '周';

  @override
  String get subscription_unitMonth => '个月';

  @override
  String get subscription_unitYear => '年';

  @override
  String get subscription_trialPrefix => '免费试用 ';

  @override
  String get subscription_title => '升级到 配料侦探 Pro';

  @override
  String get subscription_loadError => '无法加载订阅选项';

  @override
  String get subscription_retryHint => '请稍后重试';

  @override
  String get subscription_infoTitle => '订阅须知';

  @override
  String get subscription_infoContent =>
      '订阅后可解锁：拍照分析、相册上传分析、手动输入配料分析。\n确认购买后，将从你的 iTunes 账户扣款。订阅会在当前周期结束前 24 小时内自动续费，你可以在 iTunes 账户设置中管理或取消自动续费。';

  @override
  String get subscription_termsOfService => '用户协议';

  @override
  String get subscription_privacyPolicy => '隐私政策';

  @override
  String get subscription_restorePurchases => '恢复购买';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo，之后按 $price 续费，可随时取消';
  }

  @override
  String get subscription_subscribeNow => '立即订阅';

  @override
  String get profile_defaultUserName => '用户';

  @override
  String get profile_loggedInUser => '已登录用户';

  @override
  String get profile_emailBound => '已绑定';

  @override
  String get profile_supabaseAccount => 'Supabase 登录账号';

  @override
  String get profile_healthProfileEnabled => '健康画像已启用，分析会结合你的身体情况给出个性化提示。';

  @override
  String get profile_healthProfileDisabled =>
      '先补全健康画像，系统才能更准确判断高糖、高盐、高添加剂产品是否适合你。';

  @override
  String get profile_editHealthInfo => '编辑健康信息';

  @override
  String get profile_addHealthInfo => '补充健康信息';

  @override
  String get profile_healthInfoTitle => '身体健康信息';

  @override
  String get profile_healthInfoSubtitle => '这些信息会直接影响模型给出的饮食提醒与风险提示。';

  @override
  String get profile_statsTitle => '使用统计';

  @override
  String get profile_statsSubtitle => '基于最近同步到当前账号的分析记录。';

  @override
  String get profile_analysisCount => '分析次数';

  @override
  String get profile_healthyFood => '较优食品';

  @override
  String get profile_attentionFood => '需关注';

  @override
  String get profile_accountSection => '账号与服务';

  @override
  String get profile_accountSectionDesc => '管理个人账号、查看说明和了解数据使用方式。';

  @override
  String get profile_helpDesc => '查看上传、识别、分析与历史记录说明';

  @override
  String get profile_privacyPolicyDesc => '查看健康信息、图片与分析结果的使用说明';

  @override
  String get profile_icpRecord => '备案信息';

  @override
  String get profile_deleteAccountDesc => '永久删除账号及所有分析历史数据';

  @override
  String get profile_signOutDesc => '退出当前账号并返回登录页';

  @override
  String get profile_pro => '配料侦探 Pro';

  @override
  String get profile_upgradePro => '升级到 Pro';

  @override
  String get profile_proActive => '已开通';

  @override
  String get profile_proInactive => '未开通';

  @override
  String get profile_proEnabledDesc => '已开通，图片上传和文字分析功能已解锁';

  @override
  String get profile_proDisabledDesc => '未开通，开通后才可使用拍照、相册和手动输入分析';

  @override
  String get profile_checkingStatus => '正在检查会员状态...';

  @override
  String get profile_signOutTitle => '退出登录';

  @override
  String get profile_signOutContent => '退出后需要重新登录才能使用分析功能。确定退出吗？';

  @override
  String get profile_cancel => '取消';

  @override
  String get profile_signOutConfirm => '退出';

  @override
  String get profile_deleteAccountTitle => '注销账号';

  @override
  String get profile_deleteAccountContent =>
      '注销后，你的账号、所有分析历史记录和个人健康信息将被永久删除，且无法恢复。确定要注销账号吗？';

  @override
  String get profile_deleteAccountConfirm => '确认注销';

  @override
  String get profile_finalConfirmTitle => '最终确认';

  @override
  String get profile_finalConfirmContent => '此操作不可撤销。确认注销将立即删除你的账号及所有数据。';

  @override
  String get profile_thinkAgain => '我再想想';

  @override
  String get profile_accountDeleted => '账号已注销';

  @override
  String get profile_deleteFailed => '注销失败: ';

  @override
  String get profile_healthDialogTitle => '个人与健康信息';

  @override
  String get profile_nickname => '昵称';

  @override
  String get profile_gender => '性别';

  @override
  String get profile_height => '身高(cm)';

  @override
  String get profile_weight => '体重(kg)';

  @override
  String get profile_healthHistory => '过往健康情况';

  @override
  String get profile_healthHistoryHint => '例如：高血压，糖耐量异常，肾病（可留空）';

  @override
  String get profile_healthNote => '分析时会结合这些信息给出个性化提示，例如高糖、高盐或不适合你的配料提醒。';

  @override
  String get profile_healthConsent => '我同意将上述健康信息发送给第三方 AI 服务，仅用于生成本次分析结果。';

  @override
  String get profile_healthConsentRequired => '请先阅读并同意健康信息使用说明。';

  @override
  String get profile_save => '保存';

  @override
  String get profile_ok => '确定';

  @override
  String get profile_male => '男';

  @override
  String get profile_female => '女';

  @override
  String get profile_otherGender => '其他';

  @override
  String get profile_noDisclose => '不透露';

  @override
  String profile_heightFormat(Object v) {
    return '身高 $v cm';
  }

  @override
  String profile_weightFormat(Object v) {
    return '体重 $v kg';
  }

  @override
  String profile_conditionsFormat(Object v) {
    return '既往情况 $v';
  }

  @override
  String get profile_noHealthData => '补充健康信息后，分析结果会结合你的身体情况给出更具体的饮食提醒。';

  @override
  String get profile_helpTitle => '使用帮助';

  @override
  String get profile_helpStep1 => '1. 在「开始分析」页上传食品包装图片或手动输入配料。';

  @override
  String get profile_helpStep2 => '2. 系统先提取配料文本，再交给模型做逐项分析。';

  @override
  String get profile_helpStep3 => '3. 如果你补充了健康信息，结果会附带个性化饮食提醒。';

  @override
  String get profile_helpStep4 => '4. 每次分析完成后都会自动写入当前账号的历史记录。';

  @override
  String get profile_loginPromptTitle => '登录后使用完整功能';

  @override
  String get profile_loginPromptDesc => '登录账号后可以查看分析历史、管理健康画像、获得个性化饮食提醒。';

  @override
  String get profile_loginButton => '登录 / 注册';

  @override
  String get ocr_review_title => '确认配料内容';

  @override
  String ocr_review_description(Object count) {
    return '以下是图片识别结果，你可以修改或补充后再开始分析。\nOCR 识别了 $count 项配料。';
  }

  @override
  String get ocr_review_enterContent => '请输入配料内容';

  @override
  String get ocr_review_productName => '产品名称（可选）';

  @override
  String get ocr_review_productNameHint => '如：风味酸乳';

  @override
  String get ocr_review_ingredients => '配料内容';

  @override
  String get ocr_review_ingredientsHint => '例如：小麦粉，白砂糖，植物油，食盐，香精';

  @override
  String get ocr_review_delimiterHint =>
      '提示：配料之间可以用逗号、分号或换行分隔。营养成分表内容（蛋白质、脂肪等）也可以保留，帮助更全面分析。';

  @override
  String get ocr_review_proOnly => 'Pro 会员专享';

  @override
  String get ocr_review_later => '稍后再说';

  @override
  String get ocr_review_upgradePro => '升级 Pro';

  @override
  String get ocr_review_back => '返回修改';

  @override
  String get ocr_review_analyzing => '分析中…';

  @override
  String get ocr_review_startAnalysis => '开始分析';

  @override
  String get ocr_review_analysisFailed => '分析失败: ';

  @override
  String get login_forgotPasswordUnavailable =>
      '账号暂不支持自助找回密码。请用注册邮箱联系 support@ingredient-detective.com 处理。';
}
