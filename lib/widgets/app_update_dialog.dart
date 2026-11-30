import 'package:flutter/material.dart';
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
    final uri = Uri.tryParse(release.downloadUrl);
    if (uri != null) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  return action == _UpdateAction.later;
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
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
              child: Row(
                children: [
                  if (canSkip)
                    Expanded(
                      child: SizedBox(
                        height: 44,
                        child: OutlinedButton(
                          onPressed: () =>
                              Navigator.of(context).pop(_UpdateAction.later),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.inkSoft,
                            side: const BorderSide(color: AppColors.line),
                            textStyle: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(laterLabel),
                        ),
                      ),
                    ),
                  if (canSkip) const SizedBox(width: 10),
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 44,
                      child: FilledButton(
                        onPressed: () =>
                            Navigator.of(context).pop(_UpdateAction.update),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          textStyle: const TextStyle(
                            fontSize: 13,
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
