import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleProvider extends ChangeNotifier {
  static const _storageKey = 'app_locale';
  static const _defaultLocale = Locale('zh');

  static const supportedLocales = [
    Locale('zh'),
    Locale('en'),
    Locale('ja'),
    Locale('ko'),
  ];

  static LocaleProvider? _instance;
  static LocaleProvider get instance {
    if (_instance == null) {
      throw StateError('LocaleProvider not initialized. Call initialize() first.');
    }
    return _instance!;
  }

  static Future<LocaleProvider> initialize() async {
    _instance = LocaleProvider();
    await _instance!.load();
    return _instance!;
  }

  Locale? _locale;

  Locale get currentLocale => _locale ?? _defaultLocale;

  bool _isSupportedLocale(Locale locale) {
    return supportedLocales.any(
      (supported) => supported.languageCode == locale.languageCode,
    );
  }

  Locale _bestMatch(String languageCode, String? countryCode) {
    // First try exact match with country code
    for (final locale in supportedLocales) {
      if (locale.languageCode == languageCode && locale.countryCode == countryCode) {
        return locale;
      }
    }
    // Then try language-only match
    for (final locale in supportedLocales) {
      if (locale.languageCode == languageCode) {
        return locale;
      }
    }
    return _defaultLocale;
  }

  Locale _detectSystemLocale() {
    try {
      final systemName = WidgetsBinding.instance.platformDispatcher.locale.toLanguageTag();
      final parts = systemName.split('-');
      final languageCode = parts.isNotEmpty ? parts[0] : 'zh';
      final countryCode = parts.length > 1 ? parts[1] : null;
      return _bestMatch(languageCode, countryCode);
    } catch (_) {
      return _defaultLocale;
    }
  }

  Future<void> load() async {
    if (_locale != null) return;

    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_storageKey);

    if (saved != null) {
      final parts = saved.split('-');
      _locale = Locale(parts[0], parts.length > 1 ? parts[1] : null);
    } else {
      _locale = _detectSystemLocale();
    }

    if (!_isSupportedLocale(_locale!)) {
      _locale = _defaultLocale;
    }

    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    if (!_isSupportedLocale(locale)) return;
    if (_locale == locale) return;

    _locale = locale;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, locale.toLanguageTag());
  }
}
