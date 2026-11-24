import 'dart:async';

import 'package:camera/camera.dart' show availableCameras;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../l10n/app_localizations.dart';
import '../models/usage_status.dart';
import '../services/analysis_stream_client.dart';
import '../services/auth_service.dart';
import '../services/backend_api_service.dart';
import '../services/usage_service.dart';
import '../services/user_health_profile_service.dart';
import '../theme/app_style.dart';
import '../widgets/permission_guide_dialog.dart';
import 'analysis_result_page.dart';
import 'camera_capture_page.dart';
import 'login_page.dart';
import 'ocr_review_page.dart';

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> with WidgetsBindingObserver {
  final ImagePicker _imagePicker = ImagePicker();
  final BackendApiService _backendApiService = BackendApiService();
  final AnalysisStreamClient _streamClient = AnalysisStreamClient();
  final UserHealthProfileService _userHealthProfileService =
      UserHealthProfileService();

  bool _isLoading = false;
  String? _lastFailedImageName;
  StreamSubscription<bool>? _authSubscription;
  final UsageService _usageService = UsageService();
  UsageStatus? _usage;

  @override
  void initState() {
    super.initState();
    _authSubscription = AuthService().authStateChanges.listen((signedIn) {
      if (!mounted) return;
      setState(() {});
      if (signedIn) {
        _loadUsage();
      } else {
        _usageService.reset();
      }
    });
    _usageService.status.addListener(_onUsageChanged);
    _usage = _usageService.status.value;
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _warmUpCamera();
      _loadUsage();
    });
  }

  void _onUsageChanged() {
    if (!mounted) return;
    setState(() => _usage = _usageService.status.value);
  }

  /// 拉取最新额度。CameraPage 挂在 IndexedStack 里不会重建，
  /// 所以每次做完分析、切回首页时都要主动刷新。
  Future<void> _loadUsage() async {
    if (!_isSignedIn) return;
    await _usageService.refresh();
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    _usageService.status.removeListener(_onUsageChanged);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // 从后台切回来时额度可能已经跨天重置
    if (state == AppLifecycleState.resumed) {
      _loadUsage();
    }
  }

  static bool _cameraWarmedUp = false;

  Future<void> _warmUpCamera() async {
    if (_cameraWarmedUp) return;
    _cameraWarmedUp = true;
    try {
      await availableCameras();
    } catch (_) {}
  }

  /// 确保用户已登录 → 再检查 Pro 权限
  bool get _isSignedIn => AuthService().isSignedIn;

  Future<void> _navigateToLogin() async {
    final loggedIn = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
    if (loggedIn == true && mounted) {
      setState(() {});
      _loadUsage();
    }
  }

  Widget _buildLoginBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF0FDF4),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFBBF7D0)),
      ),
      child: Row(
        children: [
          const Icon(Icons.person_outline, size: 18, color: Color(0xFF2F7D32)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              AppLocalizations.of(context).camera_loginPrompt,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF166534),
              ),
            ),
          ),
          TextButton(
            onPressed: _navigateToLogin,
            style: TextButton.styleFrom(
              backgroundColor: const Color(0xFF2F7D32),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              textStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
            child: Text(AppLocalizations.of(context).camera_loginRegister),
          ),
        ],
      ),
    );
  }

  /// 确保用户已登录，分析功能对所有登录用户开放
  Future<bool> _ensureSignedIn() async {
    final authService = AuthService();
    if (authService.isSignedIn) {
      return true;
    }

    if (!mounted) return false;
    final loggedIn = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
    if (loggedIn == true && mounted) {
      _loadUsage();
    }
    return loggedIn == true && mounted;
  }

  Future<void> _pickImage(ImageSource source) async {
    if (!await _ensureSignedIn()) {
      return;
    }

    final supportsPreviewCamera =
        kIsWeb ||
        defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS;

    if (source == ImageSource.camera && supportsPreviewCamera) {
      await _captureFromCameraPreview();
      return;
    }

    if (kIsWeb ||
        defaultTargetPlatform == TargetPlatform.macOS ||
        defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.linux) {
      await _pickImageWithoutPermission(source);
    } else {
      await _pickImageWithPermission(source);
    }
  }

  Future<void> _captureFromCameraPreview() async {
    try {
      final image = await Navigator.of(context).push<XFile>(
        MaterialPageRoute(builder: (context) => const CameraCapturePage()),
      );

      if (image != null) {
        await _processImage(image);
      }
    } catch (error) {
      if (!mounted) return;
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) =>
            const PermissionGuideDialog(permissionType: 'camera'),
      );
    }
  }

  Future<void> _pickImageWithPermission(ImageSource source) async {
    setState(() {
      _isLoading = true;
    });

    try {
      final XFile? image = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image != null) {
        await _processImage(image);
      } else {
        if (!mounted) return;
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => PermissionGuideDialog(
            permissionType: source == ImageSource.camera ? 'camera' : 'photos',
          ),
        );
      }
    } catch (_) {
      if (!mounted) return;
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => PermissionGuideDialog(
          permissionType: source == ImageSource.camera ? 'camera' : 'photos',
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _pickImageWithoutPermission(ImageSource source) async {
    setState(() {
      _isLoading = true;
    });

    try {
      final XFile? image = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 80,
      );

      if (image != null) {
        await _processImage(image);
      }
    } catch (e) {
      _showErrorDialog('图片选择失败: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _processImage(XFile image) async {
    try {
      setState(() => _isLoading = true);

      // 直接使用原图：选取时已限制到 1920×1080 / quality 80。
      // image_cropper 8.x 在 Android 上取消裁剪时会重复回传 MethodChannel
      // 导致原生崩溃（Reply already submitted），这里不再进入裁剪页。
      final ocrResult = await _backendApiService.ocrImage(image);
      final healthProfile = await _userHealthProfileService
          .loadProfileIfConsented();

      if (!mounted) return;
      setState(() => _isLoading = false);

      // 第二步：跳转编辑页，用户确认后再分析
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => OcrReviewPage(
            ocrResult: ocrResult,
            sourceImage: image,
            userHealthProfile: healthProfile?.toMap(),
          ),
        ),
      );
      // 从分析流程返回后同步额度
      await _loadUsage();
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      _lastFailedImageName = image.name;

      if (e.toString().contains(
        'No ingredient text could be extracted from the image.',
      )) {
        await _showManualInputDialog(
          initialMessage: AppLocalizations.of(context).camera_ocrFailedMessage,
        );
        return;
      }

      _showErrorDialog('${AppLocalizations.of(context).camera_ocrError}: $e');
    }
  }

  Future<void> _showManualInputDialog({required String initialMessage}) async {
    final ingredientsController = TextEditingController();
    final productNameController = TextEditingController();
    String? dialogError;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            Future<void> submitManualAnalysis() async {
              final ingredientsText = ingredientsController.text.trim();

              if (ingredientsText.isEmpty) {
                setDialogState(() {
                  dialogError = AppLocalizations.of(
                    context,
                  ).camera_manualInputError;
                });
                return;
              }

              final healthProfile = await _userHealthProfileService
                  .loadProfileIfConsented();
              if (!dialogContext.mounted || !mounted) return;

              final productName = productNameController.text.trim();
              Navigator.of(dialogContext).pop();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AnalysisResultPage(
                    allowMint: false,
                    streamFactory: () => _streamClient.analyze(
                      ingredientsText: ingredientsText,
                      productName: productName,
                      healthProfile: healthProfile?.toMap(),
                    ),
                  ),
                ),
              ).then((_) => _loadUsage());
            }

            return AlertDialog(
              title: Text(AppLocalizations.of(context).camera_manualInputTitle),
              content: SizedBox(
                width: 420,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        initialMessage,
                        style: TextStyle(color: Colors.grey[700], fontSize: 13),
                      ),
                      if (_lastFailedImageName != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          '${AppLocalizations.of(context).camera_imagePrefix}$_lastFailedImageName',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),
                      TextField(
                        controller: productNameController,
                        decoration: InputDecoration(
                          labelText: AppLocalizations.of(
                            context,
                          ).camera_productName,
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: ingredientsController,
                        maxLines: 6,
                        decoration: InputDecoration(
                          labelText: AppLocalizations.of(
                            context,
                          ).camera_ingredientsLabel,
                          hintText: AppLocalizations.of(
                            context,
                          ).camera_ingredientsHint,
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      if (dialogError != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          dialogError!,
                          style: TextStyle(
                            color: Colors.red[700],
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: Text(AppLocalizations.of(context).common_cancel),
                ),
                FilledButton(
                  onPressed: submitManualAnalysis,
                  child: Text(
                    AppLocalizations.of(context).camera_continueAnalysis,
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.of(context).camera_error),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.of(context).camera_confirm),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalysisDimension({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: AppColors.primaryPale.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 17, color: color),
          ),
          const SizedBox(height: 7),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 2),
          Flexible(
            child: Text(
              description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 9.5,
                height: 1.4,
                color: AppColors.inkFaint,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingOverlay() {
    return Positioned.fill(
      child: Container(
        color: Colors.black.withValues(alpha: 0.16),
        child: Center(
          child: Container(
            width: 164,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x1217301A),
                  blurRadius: 20,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                LoadingAnimationWidget.threeRotatingDots(
                  color: const Color(0xFF2F7D32),
                  size: 42,
                ),
                const SizedBox(height: 12),
                Text(
                  AppLocalizations.of(context).camera_preparing,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1F2937),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionsSection({required double heroHeight}) {
    final l10n = AppLocalizations.of(context);
    final usage = _usage;
    final quotaText = usage == null
        ? '今日额度加载中'
        : '今日分析 ${usage.used}/${usage.limit}';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppDecorations.softPanel(radius: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(
                Icons.radar_rounded,
                size: 15,
                color: AppColors.primary,
              ),
              const SizedBox(width: 6),
              const Text(
                '快速分析',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
              const Spacer(),
              Text(
                quotaText,
                style: const TextStyle(fontSize: 10, color: AppColors.inkFaint),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: heroHeight,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => _pickImage(ImageSource.camera),
                borderRadius: BorderRadius.circular(20),
                child: Ink(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFF6FCF7), Color(0xFFE2F1E4)],
                    ),
                    border: Border.all(color: const Color(0xFFCFE4D2)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 74,
                        height: 74,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(22),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x142F7D32),
                              blurRadius: 16,
                              offset: Offset(0, 6),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.camera_alt_rounded,
                          size: 38,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l10n.home_scanButton,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: AppColors.ink,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.camera_takePhotoDesc,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11.5,
                          height: 1.4,
                          color: AppColors.inkSoft,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          l10n.camera_recommended,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 46,
                  child: OutlinedButton.icon(
                    onPressed: () => _pickImage(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library_outlined, size: 17),
                    label: Text(l10n.camera_fromGallery),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.ink,
                      backgroundColor: Colors.white.withValues(alpha: 0.8),
                      side: const BorderSide(color: AppColors.line),
                      textStyle: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: SizedBox(
                  height: 46,
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      final message = l10n.camera_manualInputDesc;
                      if (!await _ensureSignedIn()) return;
                      if (!mounted) return;
                      await _showManualInputDialog(initialMessage: message);
                    },
                    icon: const Icon(Icons.edit_note_rounded, size: 17),
                    label: Text(l10n.home_inputButton),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.inkSoft,
                      backgroundColor: Colors.white.withValues(alpha: 0.6),
                      side: const BorderSide(color: AppColors.line),
                      textStyle: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          const Text(
            '只有拍照或相册分析能生成可出战的卡牌',
            style: TextStyle(fontSize: 9.5, color: AppColors.inkFaint),
          ),
        ],
      ),
    );
  }

  Widget _buildDimensionSection({required int crossAxisCount}) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      decoration: AppDecorations.card(radius: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.fact_check_outlined,
                size: 15,
                color: AppColors.primary,
              ),
              const SizedBox(width: 6),
              Text(
                AppLocalizations.of(context).camera_analysisDimensions,
                style: AppText.sectionTitle,
              ),
            ],
          ),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: crossAxisCount,
            shrinkWrap: true,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: crossAxisCount == 1 ? 2.6 : 0.86,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _buildAnalysisDimension(
                icon: Icons.verified_user_outlined,
                title: AppLocalizations.of(context).camera_complianceTitle,
                description: AppLocalizations.of(context).camera_complianceDesc,
                color: const Color(0xFF2563EB),
              ),
              _buildAnalysisDimension(
                icon: Icons.factory_outlined,
                title: AppLocalizations.of(context).camera_processingTitle,
                description: AppLocalizations.of(context).camera_processingDesc,
                color: const Color(0xFF7C3AED),
              ),
              _buildAnalysisDimension(
                icon: Icons.tips_and_updates_outlined,
                title: AppLocalizations.of(context).camera_dietAdviceTitle,
                description: AppLocalizations.of(context).camera_dietAdviceDesc,
                color: const Color(0xFFD97706),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F8F4),
      body: Stack(
        children: [
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 1080;
                // 让拍照主视觉填满首屏：高度随可用空间伸缩。
                final heroHeight = (constraints.maxHeight * 0.34).clamp(
                  190.0,
                  isWide ? 300.0 : 280.0,
                );

                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: AppSpacing.pagePadding,
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1180),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (!_isSignedIn) ...[
                            _buildLoginBanner(),
                            const SizedBox(height: AppSpacing.gap),
                          ],
                          if (isWide)
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 6,
                                  child: _buildActionsSection(
                                    heroHeight: heroHeight,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  flex: 4,
                                  child: _buildDimensionSection(
                                    crossAxisCount: 1,
                                  ),
                                ),
                              ],
                            )
                          else ...[
                            _buildActionsSection(heroHeight: heroHeight),
                            const SizedBox(height: 12),
                            _buildDimensionSection(crossAxisCount: 3),
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          if (_isLoading) _buildLoadingOverlay(),
        ],
      ),
    );
  }
}
