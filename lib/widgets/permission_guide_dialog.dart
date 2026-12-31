import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/strings.dart';

class PermissionGuideDialog extends StatelessWidget {
  final String permissionType;

  const PermissionGuideDialog({super.key, required this.permissionType});

  @override
  Widget build(BuildContext context) {
    final camera = permissionType == 'camera';
    final l = context.strings;
    return AlertDialog(
      scrollable: true,
      icon: Icon(camera ? Icons.camera_alt : Icons.photo_library),
      title: Text(camera ? l.permission_camera : l.permission_photos),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            camera ? l.permission_cameraPurpose : l.permission_photosPurpose,
          ),
          const SizedBox(height: 12),
          Text(l.permission_hint),
        ],
      ),
      actions: [
        FilledButton.icon(
          icon: const Icon(Icons.close),
          label: Text(l.permission_closeApp),
          onPressed: () {
            Navigator.pop(context);
            SystemNavigator.pop();
          },
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.common_ok),
        ),
      ],
    );
  }
}
