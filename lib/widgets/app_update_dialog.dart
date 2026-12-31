import 'dart:io';

import 'package:flutter/material.dart';
import 'package:open_filex/open_filex.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/strings.dart';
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
  String? laterLabel,
}) async {
  final action = await showDialog<_UpdateAction>(
    context: context,
    barrierDismissible: canSkip,
    builder: (context) => _UpdateDialog(
      release: release,
      currentVersion: currentVersion,
      canSkip: canSkip,
      laterLabel: laterLabel ?? context.strings.camera_later,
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
        title: Text(context.strings.update_downloadError),
        content: Text(
          canFallback
              ? context.strings.update_browser
              : context.strings.update_retry,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(context.strings.common_cancel),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.of(context).pop();
              final uri = Uri.tryParse(release.downloadUrl);
              if (uri != null) {
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              }
            },
            child: Text(context.strings.update_open),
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
      title: Text(context.strings.update_permission),
      content: Text(context.strings.update_installHelp),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.strings.profile_ok),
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
              Text(
                context.strings.update_busy,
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
                        Text(
                          context.strings.update_available,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          currentVersion.isEmpty
                              ? '${context.strings.profile_version} ${release.version}'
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
                        ? context.strings.update_changes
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
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Text(
                context.strings.update_distributor,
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
                  child: Text(context.strings.update_now),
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
