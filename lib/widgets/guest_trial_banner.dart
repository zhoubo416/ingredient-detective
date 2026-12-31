import 'package:flutter/material.dart';

import '../l10n/strings.dart';
import '../pages/login_page.dart';
import '../services/auth_service.dart';
import '../theme/app_style.dart';

class GuestTrialBanner extends StatelessWidget {
  final bool used;

  const GuestTrialBanner({super.key, required this.used});

  @override
  Widget build(BuildContext context) => StreamBuilder<bool>(
    stream: AuthService().authStateChanges,
    initialData: AuthService().isSignedIn,
    builder: (context, snapshot) {
      if (snapshot.data == true) return const SizedBox.shrink();
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.primaryPale,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.primarySoft),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.person_outline,
              size: 18,
              color: AppColors.primary,
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 5,
              child: Text(
                used
                    ? context.strings.camera_loginPrompt
                    : context.strings.guest_trial,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.panelStart,
                ),
              ),
            ),
            const SizedBox(width: 6),
            Flexible(
              flex: 2,
              child: TextButton(
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                onPressed: () => Navigator.of(context).push<bool>(
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                ),
                child: Text(
                  context.strings.camera_loginRegister,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}
