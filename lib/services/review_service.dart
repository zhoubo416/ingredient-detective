import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum ReviewAction { analysis, meal }

/// Count completed actions locally. StoreKit decides whether to show a prompt.
class ReviewService {
  static const _channel = MethodChannel('com.i9d8.top/app_review');
  static const _firstUse = 'review.firstSuccess';
  static const _lastRequest = 'review.lastRequest';
  static const _lastVersion = 'review.lastVersion';
  static bool _pending = false;

  static Future<void> completed(
    BuildContext context,
    ReviewAction action,
  ) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.iOS) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = 'review.${action.name}';
      final count = (prefs.getInt(key) ?? 0) + 1;
      await prefs.setInt(key, count);
      final now = DateTime.now().millisecondsSinceEpoch;
      final first = prefs.getInt(_firstUse) ?? now;
      if (!prefs.containsKey(_firstUse)) await prefs.setInt(_firstUse, first);
      final last = prefs.getInt(_lastRequest);
      if (_pending ||
          (last != null &&
              now - last < const Duration(days: 125).inMilliseconds)) {
        return;
      }
      final target = action == ReviewAction.analysis ? 3 : 5;
      if (count < target &&
          now - first < const Duration(days: 7).inMilliseconds) {
        return;
      }
      _pending = true;
      try {
        final version = (await PackageInfo.fromPlatform()).version;
        if (version.isEmpty || version == prefs.getString(_lastVersion)) return;
        await Future<void>.delayed(const Duration(seconds: 3));
        if (!context.mounted ||
            WidgetsBinding.instance.lifecycleState !=
                AppLifecycleState.resumed ||
            ModalRoute.of(context)?.isCurrent != true ||
            Navigator.of(context).userGestureInProgress ||
            View.of(context).viewInsets.bottom > 0) {
          return;
        }
        if (await _channel.invokeMethod<bool>('requestReview') == true) {
          await prefs.setInt(_lastRequest, now);
          await prefs.setString(_lastVersion, version);
        }
      } finally {
        _pending = false;
      }
    } catch (_) {
      // Rating is optional. A plugin or storage failure must not affect a result.
    }
  }
}
