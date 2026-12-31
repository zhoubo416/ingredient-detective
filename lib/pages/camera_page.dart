import 'dart:async';

import 'package:camera/camera.dart' show availableCameras;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/app_localizations.dart';
import '../l10n/strings.dart';
import '../models/usage_status.dart';
import '../services/analysis_stream_client.dart';
import '../services/auth_service.dart';
import '../services/backend_api_service.dart';
import '../services/guest_trial.dart';
import '../services/usage_service.dart';
import '../services/user_health_profile_service.dart';
import '../theme/app_style.dart';
import '../widgets/guest_trial_banner.dart';
import '../widgets/permission_guide_dialog.dart';
import 'analysis_result_page.dart';
import 'camera_capture_page.dart';
import 'login_page.dart';
import 'meal_page.dart';
import 'ocr_review_page.dart';

class CameraPage extends StatefulWidget {
  final ValueChanged<DateTime>? onMealSaved;
  const CameraPage({super.key, this.onMealSaved});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> with WidgetsBindingObserver {
  final ImagePicker _imagePicker = ImagePicker();
  final BackendApiService _backendApiService = BackendApiService();
  final AnalysisStreamClient _streamClient = AnalysisStreamClient();
  final UserHealthProfileService _userHealthProfileService =
      UserHealthProfileService();

  static const _modeKey = 'camera.mealMode';
  late SharedPreferences _prefs;
  GuestTrial? _trial;
  bool _meal = false;
  bool get _desktop =>
      !kIsWeb &&
      [
        TargetPlatform.macOS,
        TargetPlatform.windows,
        TargetPlatform.linux,
      ].contains(defaultTargetPlatform);
  bool _isLoading = false;
  String? _lastFailedImageName;
  StreamSubscription<bool>? _authSubscription;
  final UsageService _usageService = UsageService();
  UsageStatus? _usage;

  @override
  void initState() {
    super.initState();
    _restorePreferences();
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

  Future<void> _restorePreferences() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _prefs = prefs;
      _meal = prefs.getBool(_modeKey) ?? false;
      _trial = GuestTrial(prefs)..used.addListener(_onTrialChanged);
    });
  }

  void _onTrialChanged() {
    if (mounted) setState(() {});
  }

  void _selectMode(Set<bool> selection) {
    setState(() => _meal = selection.first);
    unawaited(_prefs.setBool(_modeKey, _meal));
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
    _trial?.used.removeListener(_onTrialChanged);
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

  bool get _isSignedIn => AuthService().isSignedIn;

  Future<bool> _ensureAnalysisAccess() async {
    if (_isSignedIn || _trial?.used.value == false) return true;
    final loggedIn = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
    return mounted && loggedIn == true && _isSignedIn;
  }

  Future<void> _pickImage(ImageSource source) async {
    if (!await _ensureAnalysisAccess() || !mounted) {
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
      final image = await Navigator.of(context).push<(XFile, DateTime)>(
        MaterialPageRoute(builder: (context) => CameraCapturePage(meal: _meal)),
      );

      if (image != null) {
        await _processImage(image.$1, capturedAt: image.$2);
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
        maxWidth: _meal ? null : 1920,
        maxHeight: _meal ? null : 1080,
        imageQuality: _meal ? null : 85,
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
        maxWidth: _meal ? null : 1920,
        maxHeight: _meal ? null : 1080,
        imageQuality: _meal ? null : 80,
      );

      if (image != null) {
        await _processImage(image);
      }
    } catch (e) {
      if (mounted) _showErrorDialog(context.strings.camera_pickFailure);
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _processImage(XFile image, {DateTime? capturedAt}) async {
    final trial = _isSignedIn ? null : _trial;
    if (_meal) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      final time = capturedAt ?? DateTime.now();
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => MealPage(
            image: image,
            trial: trial,
            capturedAt: time,
            fromGallery: capturedAt == null,
            onSaved: widget.onMealSaved,
          ),
        ),
      );
      if (mounted) await _loadUsage();
      return;
    }
    try {
      setState(() => _isLoading = true);

      // 直接使用原图：选取时已限制到 1920×1080 / quality 80。
      // image_cropper 8.x 在 Android 上取消裁剪时会重复回传 MethodChannel
      // 导致原生崩溃（Reply already submitted），这里不再进入裁剪页。
      final ocrResult = await _backendApiService.ocrImage(image, trial: trial);
      final healthProfile = trial == null
          ? await _userHealthProfileService.loadProfileIfConsented()
          : null;

      if (!mounted) return;
      setState(() => _isLoading = false);

      // 第二步：跳转编辑页，用户确认后再分析
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => OcrReviewPage(
            ocrResult: ocrResult,
            trial: trial,
            sourceImage: trial == null ? image : null,
            userHealthProfile: healthProfile?.toMap(),
          ),
        ),
      );
      // 从分析流程返回后同步额度
      await _loadUsage();
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      if (e is GuestTrialUsed) {
        await _ensureAnalysisAccess();
        return;
      }
      _lastFailedImageName = image.name;

      if (e.toString().contains(
        'No ingredient text could be extracted from the image.',
      )) {
        await _showManualInputDialog(
          initialMessage: AppLocalizations.of(context).camera_ocrFailedMessage,
        );
        return;
      }

      if (e is ApiException && e.statusCode >= 500) {
        await _showManualInputDialog(
          initialMessage: AppLocalizations.of(context).camera_ocrUnavailable,
        );
        return;
      }
      final message = AppLocalizations.of(context).camera_ocrError;
      _showErrorDialog(message);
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

              final trial = _isSignedIn ? null : _trial;
              final healthProfile = trial == null
                  ? await _userHealthProfileService.loadProfileIfConsented()
                  : null;
              if (!dialogContext.mounted || !mounted) return;

              final productName = productNameController.text.trim();
              Navigator.of(dialogContext).pop();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AnalysisResultPage(
                    allowMint: false,
                    isGuest: trial != null,
                    streamFactory: () => _streamClient.analyze(
                      trial: trial,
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
    final quotaText = !_isSignedIn
        ? ''
        : usage == null
        ? context.strings.camera_quotaLoading
        : '${context.strings.duel_analyses} ${usage.used}/${usage.limit}';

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
              Text(
                context.strings.camera_quick,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  quotaText,
                  textAlign: TextAlign.end,
                  style: const TextStyle(
                    fontSize: 10,
                    color: AppColors.inkFaint,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SegmentedButton<bool>(
            showSelectedIcon: false,
            segments: [
              ButtonSegment(
                value: false,
                label: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(context.strings.camera_label),
                ),
                icon: Icon(Icons.document_scanner_outlined, size: 16),
              ),
              ButtonSegment(
                value: true,
                label: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(context.strings.camera_meal),
                ),
                icon: Icon(Icons.restaurant_rounded, size: 16),
              ),
            ],
            style: SegmentedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              textStyle: Theme.of(context).textTheme.labelMedium,
              side: const BorderSide(color: AppColors.line),
              selectedBackgroundColor: AppColors.primary,
              selectedForegroundColor: Colors.white,
              backgroundColor: Colors.white,
            ),
            selected: {_meal},
            onSelectionChanged: _selectMode,
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: BoxConstraints(minHeight: heroHeight),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => _pickImage(
                  _desktop ? ImageSource.gallery : ImageSource.camera,
                ),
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
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 8,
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
                        child: Icon(
                          _meal
                              ? Icons.restaurant_rounded
                              : Icons.camera_alt_rounded,
                          size: 38,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _meal
                            ? context.strings.camera_question
                            : _desktop
                            ? context.strings.camera_selectLabel
                            : l10n.home_scanButton,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: AppColors.ink,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _meal
                            ? context.strings.camera_nutrients
                            : _desktop
                            ? context.strings.camera_clearLabel
                            : l10n.camera_takePhotoDesc,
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
                          _desktop
                              ? context.strings.camera_selectPhoto
                              : _meal
                              ? context.strings.camera_takeMeal
                              : l10n.camera_recommended,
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
          if (!_desktop || !_meal)
            Row(
              children: [
                if (!_desktop)
                  Expanded(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 46),
                      child: OutlinedButton.icon(
                        onPressed: () => _pickImage(ImageSource.gallery),
                        icon: const Icon(
                          Icons.photo_library_outlined,
                          size: 17,
                        ),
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
                if (!_desktop && !_meal) const SizedBox(width: 8),
                if (!_meal)
                  Expanded(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 46),
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          final message = l10n.camera_manualInputDesc;
                          if (!await _ensureAnalysisAccess()) return;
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
          if (_isSignedIn) ...[
            const SizedBox(height: 7),
            Text(
              _meal
                  ? context.strings.camera_mealCost
                  : context.strings.camera_cardRule,
              style: TextStyle(fontSize: 9.5, color: AppColors.inkFaint),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPhotoTips() {
    final l10n = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: AppDecorations.card(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.camera_photoTipsTitle, style: AppText.sectionTitle),
          const SizedBox(height: 10),
          Text(
            _meal ? l10n.camera_mealTips : l10n.camera_packageTips,
            style: AppText.body,
          ),
          const SizedBox(height: 8),
          Text(
            _meal ? l10n.camera_mealNote : l10n.camera_packageNote,
            style: AppText.body,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final trial = _trial;
    if (trial == null) return const SizedBox.shrink();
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
                  220.0,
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
                            GuestTrialBanner(used: trial.used.value),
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
                                Expanded(flex: 4, child: _buildPhotoTips()),
                              ],
                            )
                          else ...[
                            _buildActionsSection(heroHeight: heroHeight),
                            const SizedBox(height: 12),
                            _buildPhotoTips(),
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
