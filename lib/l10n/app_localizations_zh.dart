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
  String get home_scanButton => '这些配料都是什么意思？';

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
  String get analysis_personalizedAdvice => '专属饮食建议';

  @override
  String get analysis_streamAdvice => '正在整理饮食建议…';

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
  String get guest_trial => '游客可免费分析 1 次，结果不保存';

  @override
  String get guest_mealUpload => '确认后，餐食照片会发送给通义千问。请避免上传含有个人信息的照片。';

  @override
  String get camera_loginPrompt => '体验已用完，登录后可继续分析';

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
  String get camera_takePhotoDesc => '拍下配料表，了解每种配料的作用和需要留意的地方';

  @override
  String get camera_recommended => '拍摄配料表';

  @override
  String get camera_fromGallery => '从相册选择';

  @override
  String get camera_galleryDesc => '上传已有包装图片，继续完成识别和分析';

  @override
  String get camera_manualInputDesc => '你可以直接手动输入商品名和配料文本，适合没有清晰图片时继续分析。';

  @override
  String get camera_manualInputButton => '手动输入配料';

  @override
  String get camera_photoTipsTitle => '怎样拍得更准';

  @override
  String get camera_mealTips => '尽量拍全餐盘和食物，避免遮挡。多道菜可以一起拍，识别后逐项调整吃下的分量。';

  @override
  String get camera_mealNote => '照片难以判断用油量和隐藏配料，估算范围仅供参考。';

  @override
  String get camera_packageTips => '把包装袋铺平，镜头正对配料表，避开反光。拍全从“配料”到最后一项的文字。';

  @override
  String get camera_packageNote => '识别后可以核对和修改配料，再查看加工程度、标签提示和饮食建议。';

  @override
  String get login_subtitleSignUp => '创建账号后开始使用';

  @override
  String get login_subtitleSignIn => '登录后可保存分析记录，随时回看';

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
  String get history_all => '全部';

  @override
  String get history_meals => '热量估算';

  @override
  String get history_adjusted => '已调整分量';

  @override
  String get history_title => '分析历史';

  @override
  String get history_description => '点击回看详情，下拉刷新，左滑删除。';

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
  String get history_emptyDesc => '拍下餐食或包装配料表，分析成功后会自动保存。';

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
  String get duel_loginPrompt => '登录后参与侦探对决';

  @override
  String get duel_loginDesc => '收集侦探卡牌，挑战其他侦探，随时查看对决战报。';

  @override
  String get camera_ocrUnavailable => '暂时无法识别包装文字，请稍后重试或手动输入配料。';

  @override
  String get history_loginPrompt => '登录后查看分析历史';

  @override
  String get history_loginDesc => '登录后可回看热量估算、调整餐食分量和查看配料分析。';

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
  String get profile_signOutDesc => '退出后以游客身份使用';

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
  String get profile_signOutContent => '退出后需重新登录才能查看历史记录。确定退出吗？';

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

  @override
  String get common_ok => '确定';

  @override
  String get common_close => '关闭';

  @override
  String get common_view => '查看';

  @override
  String get common_remove => '移除';

  @override
  String get common_undo => '撤销';

  @override
  String get common_failed => '操作失败，请稍后再试';

  @override
  String get common_loadFailed => '加载失败，请稍后重试';

  @override
  String get home_feedback => '意见反馈';

  @override
  String get home_duels => '对决';

  @override
  String get home_duelTitle => '侦探对决';

  @override
  String get camera_unavailable => '未检测到可用摄像头';

  @override
  String get camera_initFailure => '相机初始化失败';

  @override
  String get camera_takeFailure => '拍照失败';

  @override
  String get camera_pickFailure => '图片选择失败';

  @override
  String get camera_frameMeal => '请将整份餐食放入框内';

  @override
  String get camera_frameLabel => '请将整块配料表放入框内';

  @override
  String get camera_capture => '拍照分析';

  @override
  String get camera_angle => '从斜上方拍摄，尽量拍全餐盘，保持光线充足';

  @override
  String get camera_center => '将配料表尽量放在取景框中央，保持文字清晰完整';

  @override
  String get camera_switch => '切换摄像头';

  @override
  String get camera_quotaLoading => '今日额度加载中';

  @override
  String get camera_quick => '快速分析';

  @override
  String get camera_meal => '拍食物 · 估热量';

  @override
  String get camera_label => '拍包装 · 查配料';

  @override
  String get camera_question => '这餐多少热量？';

  @override
  String get camera_selectLabel => '选择配料表照片';

  @override
  String get camera_nutrients => '拍全餐盘，估算热量、蛋白质、脂肪和碳水';

  @override
  String get camera_clearLabel => '选择清晰完整的包装配料表';

  @override
  String get camera_selectPhoto => '选择照片';

  @override
  String get camera_takeMeal => '拍摄餐食';

  @override
  String get camera_mealCost => '确认后上传分析，识别成功消耗 1 次分析额度';

  @override
  String get camera_cardRule => '只有拍照或相册分析能生成可出战的卡牌';

  @override
  String get meal_breakfast => '早餐';

  @override
  String get meal_lunch => '午餐';

  @override
  String get meal_dinner => '晚餐';

  @override
  String get meal_snack => '加餐';

  @override
  String get meal_energy => '热量';

  @override
  String get meal_carbs => '碳水';

  @override
  String get meal_fat => '脂肪';

  @override
  String get meal_protein => '蛋白质';

  @override
  String get meal_grams => '克';

  @override
  String get meal_kcal => '千卡';

  @override
  String get meal_unchanged => '与原餐基本相同';

  @override
  String meal_more(Object amount) {
    return '比原餐多 $amount';
  }

  @override
  String meal_less(Object amount) {
    return '比原餐少 $amount';
  }

  @override
  String get meal_recheck => '请核对食物明细及分量。';

  @override
  String meal_tip(Object food, Object nutrient) {
    return '如需调整$nutrient，可先看贡献最多的$food。';
  }

  @override
  String meal_summary(
    Object amount,
    Object change,
    Object nutrient,
    Object tip,
  ) {
    return '当前$nutrient约 $amount，$change。$tip';
  }

  @override
  String get meal_editTime => '修改用餐时间';

  @override
  String get meal_future => '用餐时间不能晚于现在';

  @override
  String get meal_timeAuto => '修改时刻后会重新判断餐次，仍可手动选择。';

  @override
  String get meal_time => '用餐时间';

  @override
  String get meal_prev => '前一天';

  @override
  String get meal_next => '后一天';

  @override
  String meal_today(Object count) {
    return '今日摄入 · 已计入 $count 餐';
  }

  @override
  String meal_day(Object count) {
    return '当日摄入 · 已计入 $count 餐';
  }

  @override
  String meal_estimate(Object value) {
    return '约 $value kcal';
  }

  @override
  String meal_range(Object range) {
    return '预计范围 $range kcal';
  }

  @override
  String get meal_selectionTime => '未读到拍摄时间，暂用选图时间';

  @override
  String get meal_photoTime => '已使用照片拍摄时间';

  @override
  String get meal_badPhoto => '无法读取照片，请返回选择 JPEG 或 PNG 图片。';

  @override
  String get meal_noFood => '没有识别出餐食，请换一张清晰的食物照片。';

  @override
  String get meal_quota => '今日分析次数已用完，请明天再试或兑换额度。';

  @override
  String get meal_invalid => '这次无法可靠估算，请调整角度后重拍。';

  @override
  String get meal_failed => '暂时无法完成估算，请检查网络后重试。';

  @override
  String get meal_confirm => '确认餐食照片';

  @override
  String get meal_title => '热量估算';

  @override
  String get meal_review => '估算这一餐';

  @override
  String get meal_uploadNotice =>
      '确认后，餐食照片和已授权的健康画像将发送给通义千问。服务端保存估算结果，不保存原图。请避免上传含有个人信息的照片。';

  @override
  String get meal_cost => '识别成功消耗 1 次分析额度。';

  @override
  String get meal_busy => '正在识别餐食…';

  @override
  String get meal_send => '确认上传并估算';

  @override
  String get meal_again => '重新估算';

  @override
  String get meal_reselect => '返回重新选择';

  @override
  String get meal_weight => '实际食用重量';

  @override
  String get meal_weightHint => '请输入 0.1 到 10000 克';

  @override
  String get meal_unsaved => '修改尚未保存';

  @override
  String get meal_discard => '放弃修改';

  @override
  String meal_saved(Object date, Object type) {
    return '已保存至 $date · $type';
  }

  @override
  String get meal_advice => '饮食提示';

  @override
  String get meal_include => '计入当日摄入';

  @override
  String get meal_includeHint => '按当前分量统计热量和营养素';

  @override
  String get meal_excludeHint => '仅保留估算记录，不参与汇总';

  @override
  String get meal_scale => '按保留食物的原始分量换算';

  @override
  String get meal_half => '半份';

  @override
  String get meal_one => '一份';

  @override
  String get meal_two => '两份';

  @override
  String get meal_items => '食物明细';

  @override
  String get meal_edit => '点击食物修改克数。';

  @override
  String get meal_autoSave => '点击食物修改克数。调整自动保存，不消耗额度。';

  @override
  String get meal_saveFailed => '修改保存失败，点此重试';

  @override
  String get meal_restore => '恢复原始餐食';

  @override
  String get meal_editWeight => '调整重量';

  @override
  String meal_removed(Object food) {
    return '已移除$food';
  }

  @override
  String get meal_disclaimer => '照片无法准确判断分量、用油和酱料。热量与营养数据仅为估算，不作为医疗依据。';

  @override
  String get meal_back => '返回历史记录';

  @override
  String get meal_new => '再拍一餐';

  @override
  String get history_today => '今天';

  @override
  String get history_daily => '按日查看';

  @override
  String get history_recent => '近期记录';

  @override
  String get history_excluded => '未计入摄入';

  @override
  String history_counted(Object value) {
    return '已计入约 $value kcal';
  }

  @override
  String history_moved(Object date) {
    return '已移至 $date';
  }

  @override
  String get history_emptyDay => '当天暂无此类记录';

  @override
  String get duel_alreadyMinted => '这张分析已经铸成过卡牌了';

  @override
  String get duel_unverifiedError => '手动输入的卡牌未验证，不能挂到市场';

  @override
  String get duel_full => '挂卡位已满，先撤回一张或用积分兑换挂卡位';

  @override
  String get duel_alreadyListed => '这张卡已经在市场里了';

  @override
  String get duel_usedError => '这张卡已经出战过了';

  @override
  String get duel_defendedError => '这张卡已经被挑战过一次，不能再挂';

  @override
  String get duel_limit => '今日出战次数已用完，明天再来或用积分兑换次数';

  @override
  String get duel_own => '不能挑战自己的卡';

  @override
  String get duel_insufficient => '积分不够';

  @override
  String get duel_maxError => '这一项已经满级了';

  @override
  String get duel_closed => '这个挂单已经结束，换一张试试';

  @override
  String get duel_missing => '这张卡没有可用的配料数据';

  @override
  String get duel_points => '侦探积分';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return '$wins 胜 · $losses 负 · $draws 平';
  }

  @override
  String get duel_redeem => '兑换额度';

  @override
  String get duel_analyses => '今日分析';

  @override
  String get duel_today => '今日出战';

  @override
  String get duel_slots => '挂卡位';

  @override
  String get duel_cards => '我的卡牌';

  @override
  String get duel_market => '市场';

  @override
  String get duel_reports => '战报';

  @override
  String get duel_empty => '还没有卡牌';

  @override
  String get duel_emptyHint => '拍照或上传配料表，分析完成后\n在结果页底部点击「铸卡」。';

  @override
  String get duel_listed => '已挂市场';

  @override
  String get duel_unverified => '未验证 · 仅收藏';

  @override
  String get duel_challenged => '已被挑战过';

  @override
  String get duel_list => '挂到市场';

  @override
  String get duel_listings => '我的挂单';

  @override
  String get duel_keep => '防守胜出会继续留在市场';

  @override
  String get duel_flipHint => '只看得到卡背，翻牌才知道胜负';

  @override
  String get duel_marketEmpty => '暂无可挑战的卡牌';

  @override
  String get duel_wait => '可以把自己的卡牌挂到市场，等待其他侦探挑战。';

  @override
  String duel_challenges(Object count) {
    return '$count 次挑战';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return '配料 $ingredients · 添加剂 $additives';
  }

  @override
  String get duel_yours => '你的挂单';

  @override
  String get duel_withdraw => '撤单';

  @override
  String get duel_challenge => '挑战';

  @override
  String get duel_noResults => '还没有战报';

  @override
  String get duel_start => '在市场挑一张卡，选择健康性或有害性，\n翻牌后就能查看战报。';

  @override
  String get duel_drawShort => '平';

  @override
  String get duel_win => '胜';

  @override
  String get duel_loss => '负';

  @override
  String get duel_attacked => '我发起';

  @override
  String get duel_defended => '我防守';

  @override
  String get duel_health => '健康值';

  @override
  String get duel_harm => '危害值';

  @override
  String duel_earned(Object points) {
    return '+$points 积分';
  }

  @override
  String get duel_listQuestion => '挂到市场？';

  @override
  String duel_listConfirm(Object card) {
    return '$card 会进入市场，其他侦探只能看到卡背。\n防守胜出会继续留在市场，输或平则下架；最多被挑战 3 次。';
  }

  @override
  String get duel_publish => '挂出';

  @override
  String get duel_waiting => '已挂到市场，等待挑战';

  @override
  String get duel_listFailed => '挂卡失败，请稍后再试';

  @override
  String get duel_withdrawn => '已撤回挂单';

  @override
  String get duel_withdrawFailed => '撤单失败，请稍后再试';

  @override
  String get duel_noVerified => '还没有可出战的已验证卡牌';

  @override
  String get duel_failed => '挑战失败，请稍后再试';

  @override
  String get duel_flip => '翻牌挑战';

  @override
  String get duel_opponent => '对手';

  @override
  String get duel_select => '选择出战卡牌';

  @override
  String get duel_dimension => '选择挑战维度';

  @override
  String get duel_healthMode => '健康性';

  @override
  String get duel_harmMode => '有害性';

  @override
  String get duel_higherHealth => '比健康值，高者胜';

  @override
  String get duel_higherHarm => '比危害值，高者胜';

  @override
  String get duel_mine => '我的';

  @override
  String get duel_play => '翻牌挑战 · 消耗 1 次出战';

  @override
  String get duel_rules => '对方卡面在结算前不可见，结果由服务端判定。出战卡每张只能用一次；防守胜出的卡会继续留在市场。';

  @override
  String get duel_draw => '平局';

  @override
  String get duel_attackWin => '挑战成功';

  @override
  String get duel_defenseWin => '防守成功';

  @override
  String get duel_attackLoss => '翻牌失败';

  @override
  String get duel_defenseLoss => '卡被攻破';

  @override
  String get duel_youAttack => '我方出战';

  @override
  String get duel_theyAttack => '对方出战';

  @override
  String get duel_youDefend => '我方防守';

  @override
  String get duel_theyDefend => '对方防守';

  @override
  String get duel_fixed => '双方数值在铸卡时冻结，结果由服务端判定。';

  @override
  String duel_redeemTitle(Object item) {
    return '兑换$item？';
  }

  @override
  String duel_price(Object cost) {
    return '$cost 分';
  }

  @override
  String get duel_accept => '确认兑换';

  @override
  String duel_redeemed(Object item) {
    return '$item 已兑换';
  }

  @override
  String get duel_redeemFailed => '兑换失败，请稍后再试';

  @override
  String get duel_earnMore => '积分不够，再赢几场对决吧';

  @override
  String get duel_expires => '对决可获得积分。兑换的额度当天有效，次日恢复。';

  @override
  String get duel_max => '已满级';

  @override
  String get duel_pending => '兑换中';

  @override
  String get duel_ingredientCount => '配料数';

  @override
  String get duel_additives => '添加剂';

  @override
  String get duel_highRisk => '高危成分';

  @override
  String get duel_caution => '谨慎成分';

  @override
  String get duel_verification => '验证';

  @override
  String get duel_verified => '已验证';

  @override
  String get duel_collection => '未验证（仅收藏）';

  @override
  String get duel_attack => '出战';

  @override
  String get duel_used => '已使用';

  @override
  String get duel_available => '未使用（可用一次）';

  @override
  String get duel_defense => '防守';

  @override
  String get duel_canList => '未被挑战（可挂一次）';

  @override
  String get duel_ingredients => '完整配料表';

  @override
  String duel_frozen(Object version) {
    return '数值在铸卡时冻结（评分版本 $version），规则升级不会改变这张卡。';
  }

  @override
  String get duel_legendary => '传说';

  @override
  String get duel_epic => '史诗';

  @override
  String get duel_rare => '稀有';

  @override
  String get duel_common => '普通';

  @override
  String get duel_detective => '侦探';

  @override
  String get duel_reset => '次日恢复';

  @override
  String get duel_simple => '配料表极简';

  @override
  String get duel_clean => '未发现明显争议成分';

  @override
  String get duel_reveal => '数据已锁定，翻牌揭晓';

  @override
  String get duel_created => '已铸成卡牌，在「对决 · 我的卡牌」里查看';

  @override
  String get duel_manual => '手动输入的分析不能铸卡，拍照或上传图片分析后即可铸卡';

  @override
  String get duel_noData => '这次分析没有可用的配料数据';

  @override
  String get duel_mintFailed => '铸卡失败，请稍后再试';

  @override
  String get duel_manualHint => '手动输入的分析不能铸卡。拍照或上传图片分析后，可在结果页底部铸卡。';

  @override
  String get duel_added => '已加入卡库';

  @override
  String get duel_create => '把这次分析铸成卡牌';

  @override
  String get duel_listHint => '去「对决」把卡挂到市场，等别的侦探来挑战';

  @override
  String get duel_canTrade => '可去「对决」挂到市场';

  @override
  String get duel_cardHint => '卡牌保留本次评分，挂到市场后只展示卡背线索。';

  @override
  String get duel_mint => '铸卡';

  @override
  String get auth_invalid => '邮箱或密码不正确';

  @override
  String get auth_registered => '该邮箱已注册，请直接登录';

  @override
  String get auth_unavailable => '服务暂时不可用，请稍后重试';

  @override
  String get profile_version => '当前版本';

  @override
  String get profile_update => '检查更新';

  @override
  String get profile_appStore => 'iOS 版本请前往 App Store 更新';

  @override
  String get profile_upToDate => '已经是最新版本';

  @override
  String get profile_checking => '正在检查更新…';

  @override
  String get update_downloadError => '下载失败';

  @override
  String get update_browser => '暂时无法在应用内下载，改为在浏览器中打开下载页。';

  @override
  String get update_retry => '安装包下载失败，请检查网络后重试。';

  @override
  String get update_open => '去下载页';

  @override
  String get update_permission => '需要允许安装';

  @override
  String get update_installHelp => '请在系统设置中允许此应用安装更新，然后重试。';

  @override
  String get update_busy => '正在下载更新';

  @override
  String get update_available => '发现新版本';

  @override
  String get update_changes => '包含体验优化与问题修复，建议更新到最新版本。';

  @override
  String get update_distributor => '更新包由蒲公英分发，安装时会覆盖当前版本，分析记录不受影响。';

  @override
  String get update_now => '立即更新';

  @override
  String get permission_camera => '需要相机权限';

  @override
  String get permission_photos => '需要相册权限';

  @override
  String get permission_cameraPurpose => '拍摄餐食或配料表照片，用于分析。';

  @override
  String get permission_photosPurpose => '选择餐食或配料表照片，用于分析。';

  @override
  String get permission_hint => '请在设备设置中打开此应用的相应权限，然后返回重试。';

  @override
  String get permission_closeApp => '关闭应用';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get common_cancel => '取消';

  @override
  String get common_confirm => '確認';

  @override
  String get common_back => '返回';

  @override
  String get common_save => '儲存';

  @override
  String get common_loading => '載入中...';

  @override
  String get common_error => '出錯了';

  @override
  String get common_retry => '重試';

  @override
  String get home_title => '配料偵探';

  @override
  String get home_scanButton => '這些配料都是什麼意思？';

  @override
  String get home_inputButton => '手動輸入';

  @override
  String get profile_language => '介面語言';

  @override
  String get profile_signOut => '退出登入';

  @override
  String get profile_healthProfile => '健康畫像';

  @override
  String get profile_editProfile => '編輯健康資訊';

  @override
  String get profile_subscription => '會員訂閱';

  @override
  String get profile_help => '使用幫助';

  @override
  String get profile_privacyPolicy => '隱私政策';

  @override
  String get profile_deleteAccount => '登出賬號';

  @override
  String get analysis_score => '配料健康度';

  @override
  String get analysis_compliance => '標籤檢查';

  @override
  String get analysis_complianceNoObviousIssue => '未發現明顯問題';

  @override
  String get analysis_complianceCheckLabel => '建議核對標籤';

  @override
  String get analysis_complianceInsufficient => '資訊不足';

  @override
  String get analysis_scoreBasis => '評分依據';

  @override
  String get analysis_scoreBasisHighRiskAdditive => '高風險新增劑';

  @override
  String get analysis_scoreBasisCautionAdditive => '需注意的新增劑';

  @override
  String get analysis_scoreBasisAdditiveCount => '新增劑數量偏多';

  @override
  String get analysis_scoreBasisSugarFirst => '糖類排在前三位';

  @override
  String get analysis_scoreBasisSaltFirst => '鹽/鈉排在前三位';

  @override
  String get analysis_scoreBasisFatFirst => '油脂排在前三位';

  @override
  String get analysis_scoreBasisUltraProcessed => '香精、色素、增稠劑同時出現';

  @override
  String get analysis_scoreBasisProcessingHigh => '加工程度較高';

  @override
  String get analysis_basisVerified => '依據';

  @override
  String get analysis_basisUnverified => '模型判斷';

  @override
  String get analysis_streamWaitingHeader => '正在讀取配料表…';

  @override
  String get analysis_streamGenerating => '正在逐條分析配料…';

  @override
  String analysis_quotaRemaining(Object count) {
    return '今日剩餘 $count 次';
  }

  @override
  String get analysis_quotaExceeded => '今日額度已用完，請明天再試';

  @override
  String get analysis_rateLimited => '操作過於頻繁，請稍後再試';

  @override
  String get analysis_cachedHint => '相同配料表已分析過，本次直接複用結果';

  @override
  String get analysis_retry => '重新分析';

  @override
  String get analysis_errorGeneric => '分析失敗，請稍後重試';

  @override
  String get analysis_errorTimeout => '分析超時，請重試';

  @override
  String get analysis_errorOutput => '模型返回內容異常，請重試';

  @override
  String get analysis_errorNoIngredients => '沒有識別到配料，請重新拍照或手動輸入';

  @override
  String get analysis_errorImageTooLarge => '圖片太大或格式不支援，請壓縮後重試';

  @override
  String get analysis_warnings => '注意事項';

  @override
  String get analysis_overallAssessment => '綜合評估';

  @override
  String get analysis_personalizedAdvice => '專屬飲食建議';

  @override
  String get analysis_streamAdvice => '正在整理飲食建議…';

  @override
  String get analysis_recommendations => '建議';

  @override
  String get analysis_ingredients => '配料分析';

  @override
  String get analysis_processing => '加工度';

  @override
  String get error_sessionExpired => '登入已失效，請重新登入後重試';

  @override
  String get error_ocrFailed => 'OCR 識別失敗';

  @override
  String get error_analysisFailed => '分析失敗';

  @override
  String get error_networkError => '網路連線失敗，請檢查網路後重試';

  @override
  String get error_unknown => '發生未知錯誤';

  @override
  String get error_unauthorized => '當前賬號暫無許可權執行該操作';

  @override
  String get error_fetchHistoryFailed => '載入歷史記錄失敗';

  @override
  String get error_deleteFailed => '刪除失敗';

  @override
  String get error_accountDeleteFailed => '登出賬號失敗';

  @override
  String get error_subscriptionFailed => '獲取訂閱狀態失敗';

  @override
  String get error_syncSubscriptionFailed => '同步訂閱狀態失敗';

  @override
  String get error_notConfigured => 'BACKEND_API_URL 未配置';

  @override
  String get error_analysisResultFailed => '獲取分析結果失敗';

  @override
  String get home_startAnalysis => '開始分析';

  @override
  String get home_history => '歷史記錄';

  @override
  String get home_profile => '我的';

  @override
  String get home_tagline => '識別配料，給出健康判斷';

  @override
  String get home_permissionTest => '許可權測試';

  @override
  String get home_analysisTab => '分析';

  @override
  String get home_historyTab => '歷史';

  @override
  String get guest_trial => '訪客可免費分析 1 次，結果不儲存';

  @override
  String get guest_mealUpload => '確認後，餐點照片會傳送給通義千問。請避免上傳含有個人資訊的照片。';

  @override
  String get camera_loginPrompt => '體驗已用完，登入後可繼續分析';

  @override
  String get camera_loginRegister => '登入/註冊';

  @override
  String get camera_proExclusive => 'Pro 會員專享';

  @override
  String get camera_proDescription =>
      '配料分析功能僅對 Pro 會員開放，包括拍照分析、相簿上傳和手動輸入配料。你仍然可以繼續使用歷史記錄、個人資料等其他功能。';

  @override
  String get camera_later => '稍後再說';

  @override
  String get camera_upgradePro => '升級 Pro';

  @override
  String get camera_cropTitle => '框選配料表區域';

  @override
  String get camera_confirm => '確定';

  @override
  String get camera_ocrFailedMessage =>
      '這張圖片沒有成功識別出配料文字。你可以重新拍清晰一點的配料表，或直接手動輸入配料繼續分析。';

  @override
  String get camera_ocrError => 'OCR 識別失敗';

  @override
  String get camera_manualInputError => '請輸入至少一項配料';

  @override
  String get camera_manualInputTitle => '手動輸入配料';

  @override
  String get camera_imagePrefix => '圖片:';

  @override
  String get camera_productName => '產品名（可選）';

  @override
  String get camera_ingredientsLabel => '配料內容';

  @override
  String get camera_ingredientsHint => '例如：小麥粉，白砂糖，植物油，食鹽，香精';

  @override
  String get camera_continueAnalysis => '繼續分析';

  @override
  String get camera_error => '錯誤';

  @override
  String get camera_preparing => '正在準備分析';

  @override
  String get camera_whatYouGet => '你會得到什麼';

  @override
  String get camera_healthScoreTitle => '健康評分與總體判斷';

  @override
  String get camera_healthScoreDesc => '先看這款食品值不值得繼續瞭解，再決定買不買。';

  @override
  String get camera_ingredientAnalysisTitle => '逐項配料作用分析';

  @override
  String get camera_ingredientAnalysisDesc => '不是隻把名字識別出來，而是解釋每個配料的實際意義。';

  @override
  String get camera_healthReminderTitle => '結合健康資訊的提醒';

  @override
  String get camera_healthReminderDesc => '對控糖、減脂或慢病管理使用者，提示會更有針對性。';

  @override
  String get camera_proActive => 'Pro 已開通，拍照和文字分析已解鎖';

  @override
  String get camera_proLocked => '當前賬號未開通 Pro，分析入口已鎖定';

  @override
  String get camera_upgrade => '升級';

  @override
  String get camera_takePhotoDesc => '拍下配料表，瞭解每種配料的作用和需要留意的地方';

  @override
  String get camera_recommended => '拍攝配料表';

  @override
  String get camera_fromGallery => '從相簿選擇';

  @override
  String get camera_galleryDesc => '上傳已有包裝圖片，繼續完成識別和分析';

  @override
  String get camera_manualInputDesc => '你可以直接手動輸入商品名和配料文字，適合沒有清晰圖片時繼續分析。';

  @override
  String get camera_manualInputButton => '手動輸入配料';

  @override
  String get camera_photoTipsTitle => '怎樣拍得更準';

  @override
  String get camera_mealTips => '儘量拍全餐盤和食物，避免遮擋。多道菜可以一起拍，識別後逐項調整吃下的分量。';

  @override
  String get camera_mealNote => '照片難以判斷用油量和隱藏配料，估算範圍僅供參考。';

  @override
  String get camera_packageTips => '把包裝袋鋪平，鏡頭正對配料表，避開反光。拍全從“配料”到最後一項的文字。';

  @override
  String get camera_packageNote => '識別後可以核對和修改配料，再檢視加工程度、標籤提示和飲食建議。';

  @override
  String get login_subtitleSignUp => '建立賬號後開始使用';

  @override
  String get login_subtitleSignIn => '登入後可儲存分析記錄，隨時回顧';

  @override
  String get login_emailLogin => '使用郵箱登入';

  @override
  String get login_emailLabel => '郵箱';

  @override
  String get login_emailHint => 'name@example.com';

  @override
  String get login_emailRequired => '請輸入郵箱';

  @override
  String get login_emailInvalid => '請輸入有效郵箱';

  @override
  String get login_passwordLabel => '密碼';

  @override
  String get login_passwordHint => '至少 6 位';

  @override
  String get login_passwordRequired => '請輸入密碼';

  @override
  String get login_passwordMinLength => '密碼至少需要 6 位';

  @override
  String get login_confirmPasswordLabel => '確認密碼';

  @override
  String get login_confirmPasswordHint => '再次輸入密碼';

  @override
  String get login_confirmPasswordRequired => '請再次輸入密碼';

  @override
  String get login_passwordsNotMatch => '兩次輸入的密碼不一致';

  @override
  String get login_forgotPassword => '忘記密碼？';

  @override
  String get login_forgotPasswordTitle => '找回密碼';

  @override
  String get login_forgotPasswordLabel => '郵箱';

  @override
  String get login_forgotPasswordHint => '輸入你的註冊郵箱';

  @override
  String get login_forgotPasswordSend => '傳送重置郵件';

  @override
  String get login_forgotPasswordInvalidEmail => '請輸入有效的郵箱地址';

  @override
  String get login_signUpButton => '建立賬號';

  @override
  String get login_signInButton => '登入並進入應用';

  @override
  String get login_toggleSignUp => '沒有賬號？去註冊';

  @override
  String get login_toggleSignIn => '已有賬號？去登入';

  @override
  String get login_agreementSignUp => '註冊即表示你已閱讀並同意';

  @override
  String get login_agreementSignIn => '繼續登入即表示你已閱讀並同意';

  @override
  String get login_termsOfService => '《使用者協議》';

  @override
  String get login_privacyPolicy => '《隱私政策》';

  @override
  String get login_and => '與';

  @override
  String get login_icp => '鲁ICP备2026019011号-2A';

  @override
  String get login_googleFailed => 'Google 登入未成功，請重試';

  @override
  String get login_appleFailed => 'Apple 登入未成功，請重試';

  @override
  String get analysis_scoreExcellent => '優秀';

  @override
  String get analysis_scoreGood => '良好';

  @override
  String get analysis_scoreFair => '一般';

  @override
  String get analysis_scorePoor => '關注';

  @override
  String get analysis_processingLight => '輕度加工';

  @override
  String get analysis_processingMedium => '中度加工';

  @override
  String get analysis_processingHigh => '高度加工';

  @override
  String get analysis_processingUnknown => '未知';

  @override
  String get analysis_ingredientHigh => '高風險';

  @override
  String get analysis_ingredientSafe => '安全';

  @override
  String get analysis_ingredientCaution => '需關注';

  @override
  String get analysis_ingredientAdditive => '新增劑';

  @override
  String get analysis_ingredientNormal => '常規';

  @override
  String get analysis_unknownFood => '未知食品';

  @override
  String get analysis_pendingModel => '待模型返回';

  @override
  String get analysis_processingLabel => '加工';

  @override
  String get analysis_resultTitle => '分析結果';

  @override
  String get analysis_ingredientSection => '配料資訊';

  @override
  String get analysis_fieldFunction => '作用分析';

  @override
  String get analysis_fieldNutrition => '營養價值';

  @override
  String get analysis_fieldComplianceProcessing => '合規/加工';

  @override
  String get analysis_fieldRisk => '風險提示';

  @override
  String get analysis_fieldAdvice => '建議';

  @override
  String get analysis_expandAll => '展開全部配料';

  @override
  String get analysis_collapseAll => '收起配料明細';

  @override
  String analysis_itemsRemaining(Object count) {
    return '$count 項配料未展開';
  }

  @override
  String get analysis_generatingDetails => '詳細配料分析生成中，請稍候重新整理。';

  @override
  String get analysis_noDetails => '暫未返回詳細配料明細。';

  @override
  String get analysis_detailFailed => '詳細分析生成失敗';

  @override
  String get analysis_detailGenerating => '正在補充詳細配料分析';

  @override
  String get analysis_detailError => '詳細結果重新整理異常';

  @override
  String get analysis_detailFailedMessage => '模型沒有返回可用的結構化結果，請重新發起分析。';

  @override
  String get analysis_detailGeneratingMessage =>
      '系統已經返回初步結論，正在繼續補全每個配料的作用分析。你可以停留在此頁等待，也可以手動重新整理。';

  @override
  String get analysis_detailErrorMessage =>
      '最近一次重新整理沒有成功，但不會影響已展示的結果。可以稍後再次重新整理。';

  @override
  String get analysis_generating => '生成中';

  @override
  String get analysis_refetch => '重新獲取結果';

  @override
  String get analysis_refreshDetails => '重新整理詳細結果';

  @override
  String get analysis_extraInfo => '補充說明';

  @override
  String get analysis_extraDesc => '這裡展示額外的宣稱分析與結果重新整理狀態。';

  @override
  String get analysis_disclaimer => '免責宣告';

  @override
  String get analysis_disclaimerContent =>
      '本分析由 AI 模型根據配料表與公開資料生成，僅供參考，不構成醫療或法律建議。\n食品新增劑資訊參考《GB 2760-2024 食品新增劑使用標準》及公開資料。\n是否合規以監管部門和產品標籤為準。\n如有特殊健康狀況，請諮詢專業醫生或營養師。';

  @override
  String get analysis_reportClaimTitle => '宣稱分析';

  @override
  String get analysis_reportPollTitle => '輪詢狀態';

  @override
  String get analysis_reportPollError => '最近一次重新整理錯誤';

  @override
  String get analysis_reportDetailTitle => '詳細分析狀態';

  @override
  String get analysis_reportDetailError => '詳細配料分析失敗';

  @override
  String get analysis_labelCompliance => '合規';

  @override
  String get analysis_labelProcessing => '加工';

  @override
  String get history_sourceImage => '圖片識別';

  @override
  String get history_sourceManual => '手動輸入';

  @override
  String get history_sourceDefault => '配料分析';

  @override
  String get history_all => '全部';

  @override
  String get history_meals => '熱量估算';

  @override
  String get history_adjusted => '已調整分量';

  @override
  String get history_title => '分析歷史';

  @override
  String get history_description => '點選回看詳情，下拉重新整理，左滑刪除。';

  @override
  String history_metricTotal(Object count) {
    return '累計 $count 條';
  }

  @override
  String history_metricHealthy(Object count) {
    return '較優 $count 條';
  }

  @override
  String history_metricAttention(Object count) {
    return '需關注 $count 條';
  }

  @override
  String get history_emptyTitle => '還沒有分析歷史';

  @override
  String get history_emptyDesc => '拍下餐食或包裝配料表，分析成功後會自動儲存。';

  @override
  String get history_deleteTitle => '確認刪除';

  @override
  String get history_deleteContent => '確定要刪除這條分析記錄嗎？';

  @override
  String get history_delete => '刪除';

  @override
  String get history_deleteSuccess => '刪除成功';

  @override
  String get history_unnamedProduct => '未命名商品';

  @override
  String history_ingredientCount(Object count) {
    return '$count 項配料';
  }

  @override
  String get duel_loginPrompt => '登入後參與偵探對決';

  @override
  String get duel_loginDesc => '收集偵探卡牌，挑戰其他偵探，隨時檢視對決戰報。';

  @override
  String get camera_ocrUnavailable => '暫時無法識別包裝文字，請稍後重試或手動輸入配料。';

  @override
  String get history_loginPrompt => '登入後檢視分析歷史';

  @override
  String get history_loginDesc => '登入後可回看熱量估算、調整餐食分量和檢視配料分析。';

  @override
  String get history_loginButton => '登入 / 註冊';

  @override
  String get history_syncing => '正在同步歷史記錄';

  @override
  String history_previewIngredients(Object count) {
    return '識別到 $count 項配料，檢視詳情瞭解逐項分析。';
  }

  @override
  String get history_previewDefault => '檢視這次分析的完整配料解釋與個性化提醒。';

  @override
  String get subscription_purchaseCancelled => '購買已取消';

  @override
  String get subscription_purchaseFailed => '購買失敗，請稍後重試';

  @override
  String get subscription_purchaseError => '購買失敗';

  @override
  String get subscription_restoreSuccess => '購買已恢復';

  @override
  String get subscription_restoreNotFound => '沒有找到可恢復的購買記錄';

  @override
  String get subscription_restoreFailed => '恢復購買失敗，請稍後重試';

  @override
  String get subscription_restoreError => '恢復購買失敗';

  @override
  String get subscription_planAnnual => '年度會員';

  @override
  String get subscription_planAnnualDesc => '全年無限次拍照分析、相簿上傳和手動輸入配料，含個性化健康提醒';

  @override
  String get subscription_planQuarterly => '季度會員';

  @override
  String get subscription_planQuarterlyDesc => '三個月無限次拍照分析、相簿上傳和手動輸入配料';

  @override
  String get subscription_planMonthly => '月度會員';

  @override
  String get subscription_planMonthlyDesc => '無限次拍照分析、相簿上傳和手動輸入配料';

  @override
  String get subscription_planDurationYear => '1年';

  @override
  String get subscription_planDurationQuarter => '3個月';

  @override
  String get subscription_planDurationMonth => '1個月';

  @override
  String get subscription_bestValue => '最划算';

  @override
  String get subscription_unitDay => '天';

  @override
  String get subscription_unitWeek => '周';

  @override
  String get subscription_unitMonth => '個月';

  @override
  String get subscription_unitYear => '年';

  @override
  String get subscription_trialPrefix => '免費試用';

  @override
  String get subscription_title => '升級到 配料偵探 Pro';

  @override
  String get subscription_loadError => '無法載入訂閱選項';

  @override
  String get subscription_retryHint => '請稍後重試';

  @override
  String get subscription_infoTitle => '訂閱須知';

  @override
  String get subscription_infoContent =>
      '訂閱後可解鎖：拍照分析、相簿上傳分析、手動輸入配料分析。\n確認購買後，將從你的 iTunes 賬戶扣款。訂閱會在當前週期結束前 24 小時內自動續費，你可以在 iTunes 賬戶設定中管理或取消自動續費。';

  @override
  String get subscription_termsOfService => '使用者協議';

  @override
  String get subscription_privacyPolicy => '隱私政策';

  @override
  String get subscription_restorePurchases => '恢復購買';

  @override
  String subscription_trialRenewal(Object price, Object trialInfo) {
    return '$trialInfo，之後按 $price 續費，可隨時取消';
  }

  @override
  String get subscription_subscribeNow => '立即訂閱';

  @override
  String get profile_defaultUserName => '使用者';

  @override
  String get profile_loggedInUser => '已登入使用者';

  @override
  String get profile_emailBound => '已繫結';

  @override
  String get profile_supabaseAccount => 'Supabase 登入賬號';

  @override
  String get profile_healthProfileEnabled => '健康畫像已啟用，分析會結合你的身體情況給出個性化提示。';

  @override
  String get profile_healthProfileDisabled =>
      '先補全健康畫像，系統才能更準確判斷高糖、高鹽、高新增劑產品是否適合你。';

  @override
  String get profile_editHealthInfo => '編輯健康資訊';

  @override
  String get profile_addHealthInfo => '補充健康資訊';

  @override
  String get profile_healthInfoTitle => '身體健康資訊';

  @override
  String get profile_healthInfoSubtitle => '這些資訊會直接影響模型給出的飲食提醒與風險提示。';

  @override
  String get profile_statsTitle => '使用統計';

  @override
  String get profile_statsSubtitle => '基於最近同步到當前賬號的分析記錄。';

  @override
  String get profile_analysisCount => '分析次數';

  @override
  String get profile_healthyFood => '較優食品';

  @override
  String get profile_attentionFood => '需關注';

  @override
  String get profile_accountSection => '賬號與服務';

  @override
  String get profile_accountSectionDesc => '管理個人賬號、檢視說明和了解資料使用方式。';

  @override
  String get profile_helpDesc => '檢視上傳、識別、分析與歷史記錄說明';

  @override
  String get profile_privacyPolicyDesc => '檢視健康資訊、圖片與分析結果的使用說明';

  @override
  String get profile_icpRecord => '備案資訊';

  @override
  String get profile_deleteAccountDesc => '永久刪除賬號及所有分析歷史資料';

  @override
  String get profile_signOutDesc => '登出後以訪客身分使用';

  @override
  String get profile_pro => '配料偵探 Pro';

  @override
  String get profile_upgradePro => '升級到 Pro';

  @override
  String get profile_proActive => '已開通';

  @override
  String get profile_proInactive => '未開通';

  @override
  String get profile_proEnabledDesc => '已開通，圖片上傳和文字分析功能已解鎖';

  @override
  String get profile_proDisabledDesc => '未開通，開通後才可使用拍照、相簿和手動輸入分析';

  @override
  String get profile_checkingStatus => '正在檢查會員狀態...';

  @override
  String get profile_signOutTitle => '退出登入';

  @override
  String get profile_signOutContent => '登出後需重新登入才能查看歷史記錄。確定登出嗎？';

  @override
  String get profile_cancel => '取消';

  @override
  String get profile_signOutConfirm => '退出';

  @override
  String get profile_deleteAccountTitle => '登出賬號';

  @override
  String get profile_deleteAccountContent =>
      '登出後，你的賬號、所有分析歷史記錄和個人健康資訊將被永久刪除，且無法恢復。確定要登出賬號嗎？';

  @override
  String get profile_deleteAccountConfirm => '確認登出';

  @override
  String get profile_finalConfirmTitle => '最終確認';

  @override
  String get profile_finalConfirmContent => '此操作不可撤銷。確認登出將立即刪除你的賬號及所有資料。';

  @override
  String get profile_thinkAgain => '我再想想';

  @override
  String get profile_accountDeleted => '賬號已登出';

  @override
  String get profile_deleteFailed => '登出失敗:';

  @override
  String get profile_healthDialogTitle => '個人與健康資訊';

  @override
  String get profile_nickname => '暱稱';

  @override
  String get profile_gender => '性別';

  @override
  String get profile_height => '身高(cm)';

  @override
  String get profile_weight => '體重(kg)';

  @override
  String get profile_healthHistory => '過往健康情況';

  @override
  String get profile_healthHistoryHint => '例如：高血壓，糖耐量異常，腎病（可留空）';

  @override
  String get profile_healthNote => '分析時會結合這些資訊給出個性化提示，例如高糖、高鹽或不適合你的配料提醒。';

  @override
  String get profile_healthConsent => '我同意將上述健康資訊傳送給第三方 AI 服務，僅用於生成本次分析結果。';

  @override
  String get profile_healthConsentRequired => '請先閱讀並同意健康資訊使用說明。';

  @override
  String get profile_save => '儲存';

  @override
  String get profile_ok => '確定';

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
    return '體重 $v kg';
  }

  @override
  String profile_conditionsFormat(Object v) {
    return '既往情況 $v';
  }

  @override
  String get profile_noHealthData => '補充健康資訊後，分析結果會結合你的身體情況給出更具體的飲食提醒。';

  @override
  String get profile_helpTitle => '使用幫助';

  @override
  String get profile_helpStep1 => '1. 在「開始分析」頁上傳食品包裝圖片或手動輸入配料。';

  @override
  String get profile_helpStep2 => '2. 系統先提取配料文字，再交給模型做逐項分析。';

  @override
  String get profile_helpStep3 => '3. 如果你補充了健康資訊，結果會附帶個性化飲食提醒。';

  @override
  String get profile_helpStep4 => '4. 每次分析完成後都會自動寫入當前賬號的歷史記錄。';

  @override
  String get profile_loginPromptTitle => '登入後使用完整功能';

  @override
  String get profile_loginPromptDesc => '登入賬號後可以檢視分析歷史、管理健康畫像、獲得個性化飲食提醒。';

  @override
  String get profile_loginButton => '登入 / 註冊';

  @override
  String get ocr_review_title => '確認配料內容';

  @override
  String ocr_review_description(Object count) {
    return '以下是圖片識別結果，你可以修改或補充後再開始分析。\nOCR 識別了 $count 項配料。';
  }

  @override
  String get ocr_review_enterContent => '請輸入配料內容';

  @override
  String get ocr_review_productName => '產品名稱（可選）';

  @override
  String get ocr_review_productNameHint => '如：風味酸乳';

  @override
  String get ocr_review_ingredients => '配料內容';

  @override
  String get ocr_review_ingredientsHint => '例如：小麥粉，白砂糖，植物油，食鹽，香精';

  @override
  String get ocr_review_delimiterHint =>
      '提示：配料之間可以用逗號、分號或換行分隔。營養成分表內容（蛋白質、脂肪等）也可以保留，幫助更全面分析。';

  @override
  String get ocr_review_proOnly => 'Pro 會員專享';

  @override
  String get ocr_review_later => '稍後再說';

  @override
  String get ocr_review_upgradePro => '升級 Pro';

  @override
  String get ocr_review_back => '返回修改';

  @override
  String get ocr_review_analyzing => '分析中…';

  @override
  String get ocr_review_startAnalysis => '開始分析';

  @override
  String get ocr_review_analysisFailed => '分析失敗:';

  @override
  String get login_forgotPasswordUnavailable =>
      '賬號暫不支援自助找回密碼。請用註冊郵箱聯絡 support@ingredient-detective.com 處理。';

  @override
  String get common_ok => '確定';

  @override
  String get common_close => '關閉';

  @override
  String get common_view => '檢視';

  @override
  String get common_remove => '移除';

  @override
  String get common_undo => '撤銷';

  @override
  String get common_failed => '操作失敗，請稍後再試';

  @override
  String get common_loadFailed => '載入失敗，請稍後重試';

  @override
  String get home_feedback => '意見反饋';

  @override
  String get home_duels => '對決';

  @override
  String get home_duelTitle => '偵探對決';

  @override
  String get camera_unavailable => '未檢測到可用攝像頭';

  @override
  String get camera_initFailure => '相機初始化失敗';

  @override
  String get camera_takeFailure => '拍照失敗';

  @override
  String get camera_pickFailure => '圖片選擇失敗';

  @override
  String get camera_frameMeal => '請將整份餐食放入框內';

  @override
  String get camera_frameLabel => '請將整塊配料表放入框內';

  @override
  String get camera_capture => '拍照分析';

  @override
  String get camera_angle => '從斜上方拍攝，儘量拍全餐盤，保持光線充足';

  @override
  String get camera_center => '將配料表儘量放在取景框中央，保持文字清晰完整';

  @override
  String get camera_switch => '切換攝像頭';

  @override
  String get camera_quotaLoading => '今日額度載入中';

  @override
  String get camera_quick => '快速分析';

  @override
  String get camera_meal => '拍食物 · 估熱量';

  @override
  String get camera_label => '拍包裝 · 查配料';

  @override
  String get camera_question => '這餐多少熱量？';

  @override
  String get camera_selectLabel => '選擇配料表照片';

  @override
  String get camera_nutrients => '拍全餐盤，估算熱量、蛋白質、脂肪和碳水';

  @override
  String get camera_clearLabel => '選擇清晰完整的包裝配料表';

  @override
  String get camera_selectPhoto => '選擇照片';

  @override
  String get camera_takeMeal => '拍攝餐食';

  @override
  String get camera_mealCost => '確認後上傳分析，識別成功消耗 1 次分析額度';

  @override
  String get camera_cardRule => '只有拍照或相簿分析能生成可出戰的卡牌';

  @override
  String get meal_breakfast => '早餐';

  @override
  String get meal_lunch => '午餐';

  @override
  String get meal_dinner => '晚餐';

  @override
  String get meal_snack => '加餐';

  @override
  String get meal_energy => '熱量';

  @override
  String get meal_carbs => '碳水';

  @override
  String get meal_fat => '脂肪';

  @override
  String get meal_protein => '蛋白質';

  @override
  String get meal_grams => '克';

  @override
  String get meal_kcal => '千卡';

  @override
  String get meal_unchanged => '與原餐基本相同';

  @override
  String meal_more(Object amount) {
    return '比原餐多 $amount';
  }

  @override
  String meal_less(Object amount) {
    return '比原餐少 $amount';
  }

  @override
  String get meal_recheck => '請核對食物明細及分量。';

  @override
  String meal_tip(Object food, Object nutrient) {
    return '如需調整$nutrient，可先看貢獻最多的$food。';
  }

  @override
  String meal_summary(
    Object amount,
    Object change,
    Object nutrient,
    Object tip,
  ) {
    return '當前$nutrient約 $amount，$change。$tip';
  }

  @override
  String get meal_editTime => '修改用餐時間';

  @override
  String get meal_future => '用餐時間不能晚於現在';

  @override
  String get meal_timeAuto => '修改時刻後會重新判斷餐次，仍可手動選擇。';

  @override
  String get meal_time => '用餐時間';

  @override
  String get meal_prev => '前一天';

  @override
  String get meal_next => '後一天';

  @override
  String meal_today(Object count) {
    return '今日攝入 · 已計入 $count 餐';
  }

  @override
  String meal_day(Object count) {
    return '當日攝入 · 已計入 $count 餐';
  }

  @override
  String meal_estimate(Object value) {
    return '約 $value kcal';
  }

  @override
  String meal_range(Object range) {
    return '預計範圍 $range kcal';
  }

  @override
  String get meal_selectionTime => '未讀到拍攝時間，暫用選圖時間';

  @override
  String get meal_photoTime => '已使用照片拍攝時間';

  @override
  String get meal_badPhoto => '無法讀取照片，請返回選擇 JPEG 或 PNG 圖片。';

  @override
  String get meal_noFood => '沒有識別出餐食，請換一張清晰的食物照片。';

  @override
  String get meal_quota => '今日分析次數已用完，請明天再試或兌換額度。';

  @override
  String get meal_invalid => '這次無法可靠估算，請調整角度後重拍。';

  @override
  String get meal_failed => '暫時無法完成估算，請檢查網路後重試。';

  @override
  String get meal_confirm => '確認餐食照片';

  @override
  String get meal_title => '熱量估算';

  @override
  String get meal_review => '估算這一餐';

  @override
  String get meal_uploadNotice =>
      '確認後，餐食照片和已授權的健康畫像將傳送給通義千問。服務端儲存估算結果，不儲存原圖。請避免上傳含有個人資訊的照片。';

  @override
  String get meal_cost => '識別成功消耗 1 次分析額度。';

  @override
  String get meal_busy => '正在識別餐食…';

  @override
  String get meal_send => '確認上傳並估算';

  @override
  String get meal_again => '重新估算';

  @override
  String get meal_reselect => '返回重新選擇';

  @override
  String get meal_weight => '實際食用重量';

  @override
  String get meal_weightHint => '請輸入 0.1 到 10000 克';

  @override
  String get meal_unsaved => '修改尚未儲存';

  @override
  String get meal_discard => '放棄修改';

  @override
  String meal_saved(Object date, Object type) {
    return '已儲存至 $date · $type';
  }

  @override
  String get meal_advice => '飲食提示';

  @override
  String get meal_include => '計入當日攝入';

  @override
  String get meal_includeHint => '按當前分量統計熱量和營養素';

  @override
  String get meal_excludeHint => '僅保留估算記錄，不參與彙總';

  @override
  String get meal_scale => '按保留食物的原始分量換算';

  @override
  String get meal_half => '半份';

  @override
  String get meal_one => '一份';

  @override
  String get meal_two => '兩份';

  @override
  String get meal_items => '食物明細';

  @override
  String get meal_edit => '點選食物修改克數。';

  @override
  String get meal_autoSave => '點選食物修改克數。調整自動儲存，不消耗額度。';

  @override
  String get meal_saveFailed => '修改儲存失敗，點此重試';

  @override
  String get meal_restore => '恢復原始餐食';

  @override
  String get meal_editWeight => '調整重量';

  @override
  String meal_removed(Object food) {
    return '已移除$food';
  }

  @override
  String get meal_disclaimer => '照片無法準確判斷分量、用油和醬料。熱量與營養資料僅為估算，不作為醫療依據。';

  @override
  String get meal_back => '返回歷史記錄';

  @override
  String get meal_new => '再拍一餐';

  @override
  String get history_today => '今天';

  @override
  String get history_daily => '按日檢視';

  @override
  String get history_recent => '近期記錄';

  @override
  String get history_excluded => '未計入攝入';

  @override
  String history_counted(Object value) {
    return '已計入約 $value kcal';
  }

  @override
  String history_moved(Object date) {
    return '已移至 $date';
  }

  @override
  String get history_emptyDay => '當天暫無此類記錄';

  @override
  String get duel_alreadyMinted => '這張分析已經鑄成過卡牌了';

  @override
  String get duel_unverifiedError => '手動輸入的卡牌未驗證，不能掛到市場';

  @override
  String get duel_full => '掛卡位已滿，先撤回一張或用積分兌換掛卡位';

  @override
  String get duel_alreadyListed => '這張卡已經在市場裡了';

  @override
  String get duel_usedError => '這張卡已經出戰過了';

  @override
  String get duel_defendedError => '這張卡已經被挑戰過一次，不能再掛';

  @override
  String get duel_limit => '今日出戰次數已用完，明天再來或用積分兌換次數';

  @override
  String get duel_own => '不能挑戰自己的卡';

  @override
  String get duel_insufficient => '積分不夠';

  @override
  String get duel_maxError => '這一項已經滿級了';

  @override
  String get duel_closed => '這個掛單已經結束，換一張試試';

  @override
  String get duel_missing => '這張卡沒有可用的配料資料';

  @override
  String get duel_points => '偵探積分';

  @override
  String duel_record(Object draws, Object losses, Object wins) {
    return '$wins 勝 · $losses 負 · $draws 平';
  }

  @override
  String get duel_redeem => '兌換額度';

  @override
  String get duel_analyses => '今日分析';

  @override
  String get duel_today => '今日出戰';

  @override
  String get duel_slots => '掛卡位';

  @override
  String get duel_cards => '我的卡牌';

  @override
  String get duel_market => '市場';

  @override
  String get duel_reports => '戰報';

  @override
  String get duel_empty => '還沒有卡牌';

  @override
  String get duel_emptyHint => '拍照或上傳配料表，分析完成後\n在結果頁底部點選「鑄卡」。';

  @override
  String get duel_listed => '已掛市場';

  @override
  String get duel_unverified => '未驗證 · 僅收藏';

  @override
  String get duel_challenged => '已被挑戰過';

  @override
  String get duel_list => '掛到市場';

  @override
  String get duel_listings => '我的掛單';

  @override
  String get duel_keep => '防守勝出會繼續留在市場';

  @override
  String get duel_flipHint => '只看得到卡背，翻牌才知道勝負';

  @override
  String get duel_marketEmpty => '暫無可挑戰的卡牌';

  @override
  String get duel_wait => '可以把自己的卡牌掛到市場，等待其他偵探挑戰。';

  @override
  String duel_challenges(Object count) {
    return '$count 次挑戰';
  }

  @override
  String duel_counts(Object additives, Object ingredients) {
    return '配料 $ingredients · 新增劑 $additives';
  }

  @override
  String get duel_yours => '你的掛單';

  @override
  String get duel_withdraw => '撤單';

  @override
  String get duel_challenge => '挑戰';

  @override
  String get duel_noResults => '還沒有戰報';

  @override
  String get duel_start => '在市場挑一張卡，選擇健康性或有害性，\n翻牌後就能檢視戰報。';

  @override
  String get duel_drawShort => '平';

  @override
  String get duel_win => '勝';

  @override
  String get duel_loss => '負';

  @override
  String get duel_attacked => '我發起';

  @override
  String get duel_defended => '我防守';

  @override
  String get duel_health => '健康值';

  @override
  String get duel_harm => '危害值';

  @override
  String duel_earned(Object points) {
    return '+$points 積分';
  }

  @override
  String get duel_listQuestion => '掛到市場？';

  @override
  String duel_listConfirm(Object card) {
    return '$card 會進入市場，其他偵探只能看到卡背。\n防守勝出會繼續留在市場，輸或平則下架；最多被挑戰 3 次。';
  }

  @override
  String get duel_publish => '掛出';

  @override
  String get duel_waiting => '已掛到市場，等待挑戰';

  @override
  String get duel_listFailed => '掛卡失敗，請稍後再試';

  @override
  String get duel_withdrawn => '已撤回掛單';

  @override
  String get duel_withdrawFailed => '撤單失敗，請稍後再試';

  @override
  String get duel_noVerified => '還沒有可出戰的已驗證卡牌';

  @override
  String get duel_failed => '挑戰失敗，請稍後再試';

  @override
  String get duel_flip => '翻牌挑戰';

  @override
  String get duel_opponent => '對手';

  @override
  String get duel_select => '選擇出戰卡牌';

  @override
  String get duel_dimension => '選擇挑戰維度';

  @override
  String get duel_healthMode => '健康性';

  @override
  String get duel_harmMode => '有害性';

  @override
  String get duel_higherHealth => '比健康值，高者勝';

  @override
  String get duel_higherHarm => '比危害值，高者勝';

  @override
  String get duel_mine => '我的';

  @override
  String get duel_play => '翻牌挑戰 · 消耗 1 次出戰';

  @override
  String get duel_rules => '對方卡面在結算前不可見，結果由服務端判定。出戰卡每張只能用一次；防守勝出的卡會繼續留在市場。';

  @override
  String get duel_draw => '平局';

  @override
  String get duel_attackWin => '挑戰成功';

  @override
  String get duel_defenseWin => '防守成功';

  @override
  String get duel_attackLoss => '翻牌失敗';

  @override
  String get duel_defenseLoss => '卡被攻破';

  @override
  String get duel_youAttack => '我方出戰';

  @override
  String get duel_theyAttack => '對方出戰';

  @override
  String get duel_youDefend => '我方防守';

  @override
  String get duel_theyDefend => '對方防守';

  @override
  String get duel_fixed => '雙方數值在鑄卡時凍結，結果由服務端判定。';

  @override
  String duel_redeemTitle(Object item) {
    return '兌換$item？';
  }

  @override
  String duel_price(Object cost) {
    return '$cost 分';
  }

  @override
  String get duel_accept => '確認兌換';

  @override
  String duel_redeemed(Object item) {
    return '$item 已兌換';
  }

  @override
  String get duel_redeemFailed => '兌換失敗，請稍後再試';

  @override
  String get duel_earnMore => '積分不夠，再贏幾場對決吧';

  @override
  String get duel_expires => '對決可獲得積分。兌換的額度當天有效，次日恢復。';

  @override
  String get duel_max => '已滿級';

  @override
  String get duel_pending => '兌換中';

  @override
  String get duel_ingredientCount => '配料數';

  @override
  String get duel_additives => '新增劑';

  @override
  String get duel_highRisk => '高危成分';

  @override
  String get duel_caution => '謹慎成分';

  @override
  String get duel_verification => '驗證';

  @override
  String get duel_verified => '已驗證';

  @override
  String get duel_collection => '未驗證（僅收藏）';

  @override
  String get duel_attack => '出戰';

  @override
  String get duel_used => '已使用';

  @override
  String get duel_available => '未使用（可用一次）';

  @override
  String get duel_defense => '防守';

  @override
  String get duel_canList => '未被挑戰（可掛一次）';

  @override
  String get duel_ingredients => '完整配料表';

  @override
  String duel_frozen(Object version) {
    return '數值在鑄卡時凍結（評分版本 $version），規則升級不會改變這張卡。';
  }

  @override
  String get duel_legendary => '傳說';

  @override
  String get duel_epic => '史詩';

  @override
  String get duel_rare => '稀有';

  @override
  String get duel_common => '普通';

  @override
  String get duel_detective => '偵探';

  @override
  String get duel_reset => '次日恢復';

  @override
  String get duel_simple => '配料表極簡';

  @override
  String get duel_clean => '未發現明顯爭議成分';

  @override
  String get duel_reveal => '資料已鎖定，翻牌揭曉';

  @override
  String get duel_created => '已鑄成卡牌，在「對決 · 我的卡牌」裡檢視';

  @override
  String get duel_manual => '手動輸入的分析不能鑄卡，拍照或上傳圖片分析後即可鑄卡';

  @override
  String get duel_noData => '這次分析沒有可用的配料資料';

  @override
  String get duel_mintFailed => '鑄卡失敗，請稍後再試';

  @override
  String get duel_manualHint => '手動輸入的分析不能鑄卡。拍照或上傳圖片分析後，可在結果頁底部鑄卡。';

  @override
  String get duel_added => '已加入卡庫';

  @override
  String get duel_create => '把這次分析鑄成卡牌';

  @override
  String get duel_listHint => '去「對決」把卡掛到市場，等別的偵探來挑戰';

  @override
  String get duel_canTrade => '可去「對決」掛到市場';

  @override
  String get duel_cardHint => '卡牌保留本次評分，掛到市場後只展示卡背線索。';

  @override
  String get duel_mint => '鑄卡';

  @override
  String get auth_invalid => '郵箱或密碼不正確';

  @override
  String get auth_registered => '該郵箱已註冊，請直接登入';

  @override
  String get auth_unavailable => '服務暫時不可用，請稍後重試';

  @override
  String get profile_version => '當前版本';

  @override
  String get profile_update => '檢查更新';

  @override
  String get profile_appStore => 'iOS 版本請前往 App Store 更新';

  @override
  String get profile_upToDate => '已經是最新版本';

  @override
  String get profile_checking => '正在檢查更新…';

  @override
  String get update_downloadError => '下載失敗';

  @override
  String get update_browser => '暫時無法在應用內下載，改為在瀏覽器中開啟下載頁。';

  @override
  String get update_retry => '安裝包下載失敗，請檢查網路後重試。';

  @override
  String get update_open => '去下載頁';

  @override
  String get update_permission => '需要允許安裝';

  @override
  String get update_installHelp => '請在系統設定中允許此應用安裝更新，然後重試。';

  @override
  String get update_busy => '正在下載更新';

  @override
  String get update_available => '發現新版本';

  @override
  String get update_changes => '包含體驗最佳化與問題修復，建議更新到最新版本。';

  @override
  String get update_distributor => '更新包由蒲公英分發，安裝時會覆蓋當前版本，分析記錄不受影響。';

  @override
  String get update_now => '立即更新';

  @override
  String get permission_camera => '需要相機許可權';

  @override
  String get permission_photos => '需要相簿許可權';

  @override
  String get permission_cameraPurpose => '拍攝餐點或配料表照片，以進行分析。';

  @override
  String get permission_photosPurpose => '選擇餐點或配料表照片，以進行分析。';

  @override
  String get permission_hint => '請在裝置設定中開啟此應用的相應許可權，然後返回重試。';

  @override
  String get permission_closeApp => '關閉應用程式';
}
