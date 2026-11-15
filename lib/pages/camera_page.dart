import 'dart:async';

import 'package:camera/camera.dart' show availableCameras;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../l10n/app_localizations.dart';
import '../models/usage_status.dart';
import '../services/analysis_stream_client.dart';
import '../services/auth_service.dart';
import '../services/backend_api_service.dart';
import '../services/usage_service.dart';
import '../services/user_health_profile_service.dart';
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

class _CameraPageState extends State<CameraPage>
    with WidgetsBindingObserver {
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

  Widget _buildUsageBanner() {
    final l10n = AppLocalizations.of(context);
    final usage = _usage;
    if (usage == null) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF0FDF4),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFBBF7D0)),
      ),
      child: Row(
        children: [
          const Icon(Icons.bolt_outlined, size: 18, color: Color(0xFF2F7D32)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              l10n.analysis_quotaRemaining(usage.remaining),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF166534),
              ),
            ),
          ),
        ],
      ),
    );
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
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF166534)),
            ),
          ),
          TextButton(
            onPressed: _navigateToLogin,
            style: TextButton.styleFrom(
              backgroundColor: const Color(0xFF2F7D32),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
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

  Future<XFile?> _cropImage(XFile image) async {
    // Web 平台不支持裁剪，直接返回原图
    if (kIsWeb) return image;

    final croppedFile = await ImageCropper().cropImage(
      sourcePath: image.path,
      uiSettings: [
        if (defaultTargetPlatform == TargetPlatform.android)
          AndroidUiSettings(
            toolbarTitle: AppLocalizations.of(context).camera_cropTitle,
            toolbarColor: const Color(0xFF2F7D32),
            toolbarWidgetColor: Colors.white,
            lockAspectRatio: false,
          ),
        if (defaultTargetPlatform == TargetPlatform.iOS)
          IOSUiSettings(
            title: AppLocalizations.of(context).camera_cropTitle,
            cancelButtonTitle: AppLocalizations.of(context).common_cancel,
            doneButtonTitle: AppLocalizations.of(context).camera_confirm,
          ),
      ],
    );

    if (croppedFile == null) return null;
    return XFile(croppedFile.path);
  }

  Future<void> _processImage(XFile image) async {
    try {
      setState(() => _isLoading = true);

      // 第一步：裁剪区域选择（Web 跳过）
      final cropped = await _cropImage(image);
      if (cropped == null) {
        if (mounted) setState(() => _isLoading = false);
        return;
      }

      // 第二步：OCR 识别
      final ocrResult = await _backendApiService.ocrImage(cropped);
      final healthProfile = await _userHealthProfileService.loadProfileIfConsented();

      if (!mounted) return;
      setState(() => _isLoading = false);

      // 第二步：跳转编辑页，用户确认后再分析
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => OcrReviewPage(
            ocrResult: ocrResult,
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
                  dialogError = AppLocalizations.of(context).camera_manualInputError;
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
                          labelText: AppLocalizations.of(context).camera_productName,
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: ingredientsController,
                        maxLines: 6,
                        decoration: InputDecoration(
                          labelText: AppLocalizations.of(context).camera_ingredientsLabel,
                          hintText: AppLocalizations.of(context).camera_ingredientsHint,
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

  Widget _buildActionButton({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    bool filled = true,
    String? badge,
  }) {
    final child = Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: filled
                ? Colors.white.withValues(alpha: 0.18)
                : const Color(0xFFDFF1E0),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(
            icon,
            color: filled ? Colors.white : const Color(0xFF2F7D32),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: filled ? Colors.white : const Color(0xFF1F2937),
                      ),
                    ),
                  ),
                  if (badge != null) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: filled
                            ? Colors.white.withValues(alpha: 0.18)
                            : const Color(0xFFEAF6EC),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        badge,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: filled
                              ? Colors.white
                              : const Color(0xFF2F7D32),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: filled ? Colors.white70 : const Color(0xFF6B7280),
                ),
              ),
            ],
          ),
        ),
        Icon(
          Icons.chevron_right_rounded,
          color: filled ? Colors.white : const Color(0xFF6B7280),
        ),
      ],
    );

    if (filled) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Ink(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF4A9A54), Color(0xFF66AF6D)],
            ),
            borderRadius: BorderRadius.circular(22),
            boxShadow: const [
              BoxShadow(
                color: Color(0x143A8441),
                blurRadius: 14,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: child,
        ),
      );
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Ink(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFFDEE9E0)),
        ),
        child: child,
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFDEE9E0)),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.5,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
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
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFDEE9E0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: color),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 6),
          Flexible(
            child: Text(
              description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                height: 1.55,
                color: Color(0xFF6B7280),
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

  Widget _buildFeaturesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          AppLocalizations.of(context).camera_whatYouGet,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 12),
        _buildFeatureCard(
          icon: Icons.health_and_safety_outlined,
          title: AppLocalizations.of(context).camera_healthScoreTitle,
          subtitle: AppLocalizations.of(context).camera_healthScoreDesc,
          color: const Color(0xFF2F7D32),
        ),
        const SizedBox(height: 10),
        _buildFeatureCard(
          icon: Icons.psychology_alt_outlined,
          title: AppLocalizations.of(context).camera_ingredientAnalysisTitle,
          subtitle: AppLocalizations.of(context).camera_ingredientAnalysisDesc,
          color: const Color(0xFF0F766E),
        ),
        const SizedBox(height: 10),
        _buildFeatureCard(
          icon: Icons.person_search_outlined,
          title: AppLocalizations.of(context).camera_healthReminderTitle,
          subtitle: AppLocalizations.of(context).camera_healthReminderDesc,
          color: const Color(0xFF2563EB),
        ),
      ],
    );
  }

  Widget _buildActionsSection() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFDEE9E0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A17301A),
            blurRadius: 22,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildActionButton(
            icon: Icons.camera_alt_rounded,
            title: AppLocalizations.of(context).home_scanButton,
            subtitle: AppLocalizations.of(context).camera_takePhotoDesc,
            onTap: () => _pickImage(ImageSource.camera),
            filled: false,
            badge: _isSignedIn ? AppLocalizations.of(context).camera_recommended : null,
          ),
          const SizedBox(height: 12),
          _buildActionButton(
            icon: Icons.photo_library_outlined,
            title: AppLocalizations.of(context).camera_fromGallery,
            subtitle: AppLocalizations.of(context).camera_galleryDesc,
            onTap: () => _pickImage(ImageSource.gallery),
            filled: false,
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () async {
              final message =
                  AppLocalizations.of(context).camera_manualInputDesc;
              if (!await _ensureSignedIn()) {
                return;
              }
              if (!mounted) return;
              await _showManualInputDialog(initialMessage: message);
            },
            icon: const Icon(Icons.edit_note_rounded),
            label: Text(AppLocalizations.of(context).home_inputButton),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF2F7D32),
              side: const BorderSide(color: Color(0xFFD6E5D8)),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDimensionSection({required int crossAxisCount}) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF7F0),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFD6E6D7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context).camera_analysisDimensions,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: crossAxisCount,
            shrinkWrap: true,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: crossAxisCount == 1 ? 2.4 : 1.55,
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
                final isMedium = constraints.maxWidth >= 760;

                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1180),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (!_isSignedIn) ...[
                            _buildLoginBanner(),
                            const SizedBox(height: 14),
                          ] else if (_usage != null) ...[
                            _buildUsageBanner(),
                            const SizedBox(height: 14),
                          ],
                          if (isWide)
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 7,
                                  child: Column(
                                    children: [_buildFeaturesSection()],
                                  ),
                                ),
                                const SizedBox(width: 20),
                                Expanded(
                                  flex: 5,
                                  child: Column(
                                    children: [
                                      _buildActionsSection(),
                                      const SizedBox(height: 18),
                                      _buildDimensionSection(crossAxisCount: 1),
                                    ],
                                  ),
                                ),
                              ],
                            )
                          else ...[
                            _buildActionsSection(),
                            const SizedBox(height: 20),
                            _buildFeaturesSection(),
                            const SizedBox(height: 20),
                            _buildDimensionSection(
                              crossAxisCount: isMedium ? 2 : 1,
                            ),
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
