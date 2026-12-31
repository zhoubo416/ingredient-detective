import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 仅传给支持体验的接口。登录、退出或切换分析模式都不会重置体验。
class GuestTrial {
  static const _tokenKey = 'guest.token';
  static const _usedKey = 'guest.used';
  static const usedCode = 'guest_trial_used';

  final SharedPreferences _prefs;
  final ValueNotifier<bool> used;

  GuestTrial(this._prefs)
    : used = ValueNotifier(_prefs.getBool(_usedKey) ?? false);

  Future<String> authorization() async {
    if (used.value) throw const GuestTrialUsed();
    var token = _prefs.getString(_tokenKey);
    if (token == null) {
      final random = Random.secure();
      token = List.generate(
        32,
        (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
      ).join();
      if (!await _prefs.setString(_tokenKey, token)) {
        throw StateError('Could not persist guest token');
      }
    }
    return 'Guest $token';
  }

  Future<void> markUsed() async {
    if (used.value) return;
    used.value = true;
    try {
      await _prefs.setBool(_usedKey, true);
    } catch (_) {
      // 服务端仍会拦截重复请求。本地写入失败不应遮挡已经生成的结果。
    }
  }
}

class GuestTrialUsed implements Exception {
  const GuestTrialUsed();
}
