import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_health_profile.dart';

class UserHealthProfileService {
  static const _genderKey = 'userHealth.gender';
  static const _heightKey = 'userHealth.heightCm';
  static const _weightKey = 'userHealth.weightKg';
  static const _conditionsKey = 'userHealth.conditions';
  static const _consentKey = 'userHealth.consentAt';

  Future<UserHealthProfile> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    return UserHealthProfile(
      gender: prefs.getString(_genderKey) ?? '',
      heightCm: prefs.getDouble(_heightKey),
      weightKg: prefs.getDouble(_weightKey),
      healthConditions: prefs.getStringList(_conditionsKey) ?? const [],
    );
  }

  /// 仅在用户明确同意后才返回健康档案，供分析请求使用。
  Future<UserHealthProfile?> loadProfileIfConsented() async {
    if (!await hasConsent()) {
      return null;
    }
    final profile = await loadProfile();
    return profile.isEmpty ? null : profile;
  }

  Future<bool> hasConsent() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString(_consentKey);
    return value != null && value.isNotEmpty;
  }

  Future<void> setConsent(bool granted) async {
    final prefs = await SharedPreferences.getInstance();
    if (granted) {
      await prefs.setString(_consentKey, DateTime.now().toIso8601String());
    } else {
      await prefs.remove(_consentKey);
    }
  }

  Future<void> saveProfile(UserHealthProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_genderKey, profile.gender);

    if (profile.heightCm == null) {
      await prefs.remove(_heightKey);
    } else {
      await prefs.setDouble(_heightKey, profile.heightCm!);
    }

    if (profile.weightKg == null) {
      await prefs.remove(_weightKey);
    } else {
      await prefs.setDouble(_weightKey, profile.weightKg!);
    }

    await prefs.setStringList(_conditionsKey, profile.healthConditions);
  }

  Future<void> clearProfile() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_genderKey);
    await prefs.remove(_heightKey);
    await prefs.remove(_weightKey);
    await prefs.remove(_conditionsKey);
    await prefs.remove(_consentKey);
  }
}
