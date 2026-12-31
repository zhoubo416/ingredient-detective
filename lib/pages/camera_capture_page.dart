import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

import '../l10n/strings.dart';
import '../theme/app_style.dart';

class CameraCapturePage extends StatefulWidget {
  final bool meal;
  const CameraCapturePage({super.key, this.meal = false});

  @override
  State<CameraCapturePage> createState() => _CameraCapturePageState();
}

class _CameraCapturePageState extends State<CameraCapturePage> {
  CameraController? _controller;
  List<CameraDescription> _cameras = const [];
  bool _isInitializing = true;
  bool _isCapturing = false;
  int _selectedCameraIndex = 0;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _initializeCamera() async {
    try {
      final cameras = await availableCameras();
      if (!mounted) return;
      if (cameras.isEmpty) {
        setState(() {
          _errorMessage = context.strings.camera_unavailable;
          _isInitializing = false;
        });
        return;
      }

      _cameras = cameras;
      await _setupController(_selectedCameraIndex);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _errorMessage = context.strings.camera_initFailure;
        _isInitializing = false;
      });
    }
  }

  Future<void> _setupController(int index) async {
    final previous = _controller;
    final controller = CameraController(
      _cameras[index],
      ResolutionPreset.medium,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.jpeg,
    );

    await previous?.dispose();
    _controller = controller;

    try {
      await controller.initialize();
      if (!mounted) return;
      setState(() {
        _selectedCameraIndex = index;
        _isInitializing = false;
        _errorMessage = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _errorMessage = context.strings.camera_initFailure;
        _isInitializing = false;
      });
    }
  }

  Future<void> _switchCamera() async {
    if (_cameras.length < 2 || _isInitializing || _isCapturing) return;
    setState(() {
      _isInitializing = true;
    });
    final nextIndex = (_selectedCameraIndex + 1) % _cameras.length;
    await _setupController(nextIndex);
  }

  Future<void> _takePhoto() async {
    final controller = _controller;
    if (controller == null ||
        !controller.value.isInitialized ||
        _isCapturing ||
        _isInitializing) {
      return;
    }

    setState(() {
      _isCapturing = true;
    });

    try {
      final capturedAt = DateTime.now();
      final file = await controller.takePicture();
      if (!mounted) return;
      Navigator.of(context).pop((file, capturedAt));
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.strings.camera_takeFailure)),
      );
      setState(() {
        _isCapturing = false;
      });
    }
  }

  Widget _buildGuideCorner({
    required Alignment alignment,
    required BorderRadius borderRadius,
  }) {
    return Align(
      alignment: alignment,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          borderRadius: borderRadius,
          border: Border.all(color: Colors.white, width: 3),
        ),
      ),
    );
  }

  Widget _buildViewfinderFrame() {
    return Center(
      child: Container(
        width: 300,
        height: 420,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.28),
            width: 1.5,
          ),
        ),
        child: Stack(
          children: [
            _buildGuideCorner(
              alignment: Alignment.topLeft,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(18),
              ),
            ),
            _buildGuideCorner(
              alignment: Alignment.topRight,
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(18),
              ),
            ),
            _buildGuideCorner(
              alignment: Alignment.bottomLeft,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(18),
              ),
            ),
            _buildGuideCorner(
              alignment: Alignment.bottomRight,
              borderRadius: const BorderRadius.only(
                bottomRight: Radius.circular(18),
              ),
            ),
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.ink.withValues(alpha: 0.78),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  widget.meal
                      ? context.strings.camera_frameMeal
                      : context.strings.camera_frameLabel,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(context.strings.camera_capture),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: _isInitializing
          ? const Center(child: CircularProgressIndicator(color: Colors.white))
          : _errorMessage != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.camera_alt_outlined,
                      size: 48,
                      color: Colors.white70,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _errorMessage!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
            )
          : Stack(
              children: [
                Positioned.fill(
                  child: controller == null
                      ? const SizedBox.shrink()
                      : FittedBox(
                          fit: BoxFit.cover,
                          child: SizedBox(
                            width: controller.value.previewSize?.height ?? 1,
                            height: controller.value.previewSize?.width ?? 1,
                            child: CameraPreview(controller),
                          ),
                        ),
                ),
                Positioned.fill(
                  child: IgnorePointer(child: _buildViewfinderFrame()),
                ),
                Positioned(
                  left: 20,
                  right: 20,
                  top: 20,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.ink.withValues(alpha: 0.78),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      widget.meal
                          ? context.strings.camera_angle
                          : context.strings.camera_center,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.6),
                        ],
                      ),
                    ),
                    child: SafeArea(
                      minimum: const EdgeInsets.fromLTRB(0, 48, 0, 24),
                      child: SizedBox(
                        height: 120,
                        child: Stack(
                          children: [
                            Center(
                              child: GestureDetector(
                                onTap: _takePhoto,
                                child: Container(
                                  width: 78,
                                  height: 78,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 4,
                                    ),
                                  ),
                                  child: Center(
                                    child: Container(
                                      width: 62,
                                      height: 62,
                                      decoration: BoxDecoration(
                                        color: _isCapturing
                                            ? Colors.white54
                                            : AppColors.accent,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              right: 24,
                              top: 0,
                              bottom: 0,
                              child: Center(
                                child: IconButton(
                                  onPressed: _cameras.length > 1
                                      ? _switchCamera
                                      : null,
                                  icon: const Icon(
                                    Icons.cameraswitch_rounded,
                                    color: Colors.white,
                                    size: 28,
                                  ),
                                  tooltip: context.strings.camera_switch,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
