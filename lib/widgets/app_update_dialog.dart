import 'dart:io';

import 'package:flutter/material.dart';
import 'package:open_filex/open_filex.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/app_update_service.dart';
import '../theme/app_style.dart';

/// 发现新版本时的提示弹窗。
///
/// `recordSkip` 为 true 表示这次「稍后」要记住版本号，之后不再自动弹。
/// 手动检查时把它设为 false，用户随时可以关掉弹窗稍后再看。
Future<bool> showAppUpdateDialog(
  BuildContext context,
  AppUpdateInfo release, {
  required String currentVersion,
  bool canSkip = true,
  String laterLabel = '稍后再说',
}) async {
  final action = await showDialog<_UpdateAction>(
    context: context,
    barrierDismissible: canSkip,
    builder: (context) => _UpdateDialog(
      release: release,
      currentVersion: currentVersion,
      canSkip: canSkip,
      laterLabel: laterLabel,
    ),
  );

  if (action == _UpdateAction.update) {
    if (!context.mounted) return false;
    if (release.canInstallInApp) {
      await _downloadAndInstall(context, release);
    } else {
      final uri = Uri.tryParse(release.downloadUrl);
      if (uri != null) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    }
  }

  return action == _UpdateAction.later;
}

/// 应用内下载 APK 并调起系统安装器，全程不离开 App。
Future<void> _downloadAndInstall(
  BuildContext context,
  AppUpdateInfo release,
) async {
  final progress = ValueNotifier<double>(0);
  var dialogOpen = true;

  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _DownloadProgressDialog(progress: progress),
  ).then((_) => dialogOpen = false);

  File? file;
  Object? failure;

  try {
    file = await AppUpdateService().downloadApk(
      release,
      onProgress: (value) => progress.value = value,
    );
  } catch (error) {
    failure = error;
  }

  if (dialogOpen && context.mounted) {
    Navigator.of(context, rootNavigator: true).pop();
  }

  if (!context.mounted) return;

  if (file == null) {
    final canFallback = failure is ApkNotAvailableException;
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('下载失败'),
        content: Text(
          canFallback ? '暂时无法在应用内下载，改为在浏览器中打开下载页。' : '安装包下载失败，请检查网络后重试。',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.of(context).pop();
              final uri = Uri.tryParse(release.downloadUrl);
              if (uri != null) {
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              }
            },
            child: const Text('去下载页'),
          ),
        ],
      ),
    );
    return;
  }

  final result = await OpenFilex.open(
    file.path,
    type: 'application/vnd.android.package-archive',
  );

  if (result.type == ResultType.done || !context.mounted) return;

  await showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('需要允许安装'),
      content: const Text(
        '系统拦截了安装。请在「设置 → 应用 → 配料侦探 → 安装未知应用」中允许后，'
        '再点一次「立即更新」。',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('知道了'),
        ),
      ],
    ),
  );
}

class _DownloadProgressDialog extends StatelessWidget {
  final ValueNotifier<double> progress;

  const _DownloadProgressDialog({required this.progress});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.pageBg,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      content: ValueListenableBuilder<double>(
        valueListenable: progress,
        builder: (context, value, _) {
          final percent = (value * 100).clamp(0, 100).round();
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '正在下载更新',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: value == 0 ? null : value,
                  minHeight: 6,
                  backgroundColor: AppColors.primaryPale,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '$percent%',
                style: const TextStyle(fontSize: 11, color: AppColors.inkFaint),
              ),
            ],
          );
        },
      ),
    );
  }
}

enum _UpdateAction { update, later }

class _UpdateDialog extends StatelessWidget {
  final AppUpdateInfo release;
  final String currentVersion;
  final bool canSkip;
  final String laterLabel;

  const _UpdateDialog({
    required this.release,
    required this.currentVersion,
    required this.canSkip,
    required this.laterLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      backgroundColor: Colors.transparent,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 420),
        decoration: BoxDecoration(
          color: AppColors.pageBg,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
              decoration: AppDecorations.panel(radius: 24),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.system_update_alt_rounded,
                      color: AppColors.goldSoft,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '发现新版本',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          currentVersion.isEmpty
                              ? '当前 ${release.version}'
                              : '$currentVersion → ${release.version}',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.white.withValues(alpha: 0.65),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 220),
                child: SingleChildScrollView(
                  child: Text(
                    release.releaseNotes.isEmpty
                        ? '包含体验优化与问题修复，建议更新到最新版本。'
                        : release.releaseNotes,
                    style: const TextStyle(
                      fontSize: 12.5,
                      height: 1.7,
                      color: AppColors.inkSoft,
                    ),
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Text(
                '更新包由蒲公英分发，安装时会覆盖当前版本，分析记录不受影响。',
                style: TextStyle(
                  fontSize: 10,
                  height: 1.5,
                  color: AppColors.inkFaint,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
              child: SizedBox(
                width: double.infinity,
                height: 46,
                child: FilledButton(
                  onPressed: () =>
                      Navigator.of(context).pop(_UpdateAction.update),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    textStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('立即更新'),
                ),
              ),
            ),
            if (canSkip)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: TextButton(
                  onPressed: () =>
                      Navigator.of(context).pop(_UpdateAction.later),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.inkSoft,
                    textStyle: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  child: Text(laterLabel),
                ),
              )
            else
              const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
