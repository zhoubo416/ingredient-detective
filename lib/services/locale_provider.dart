import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/app_localizations.dart';

class LocaleProvider extends ChangeNotifier {
  static const _storageKey = 'app_locale';
  static const _defaultLocale = Locale('zh');
  static const supportedLocales = AppLocalizations.supportedLocales;

  // Use native names so the picker remains usable in an unfamiliar language.
  static final names = Map<Locale, String>.unmodifiable({
    Locale('zh'): '简体中文',
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'): '繁體中文',
    Locale('en'): 'English',
    Locale('ja'): '日本語',
    Locale('ko'): '한국어',
    Locale('ar'): 'العربية',
    Locale('de'): 'Deutsch',
    Locale('es'): 'Español (España)',
    Locale('es', 'MX'): 'Español (México)',
    Locale('fr'): 'Français (France)',
    Locale('fr', 'CA'): 'Français (Canada)',
    Locale('hi'): 'हिन्दी',
    Locale('id'): 'Bahasa Indonesia',
    Locale('it'): 'Italiano',
    Locale('ms'): 'Bahasa Melayu',
    Locale('nl'): 'Nederlands',
    Locale('pl'): 'Polski',
    Locale('pt'): 'Português (Brasil)',
    Locale('pt', 'PT'): 'Português (Portugal)',
    Locale('ru'): 'Русский',
    Locale('th'): 'ไทย',
    Locale('tr'): 'Türkçe',
    Locale('vi'): 'Tiếng Việt',
  });

  static LocaleProvider? _instance;
  static LocaleProvider get instance {
    if (_instance == null) {
      throw StateError(
        'LocaleProvider not initialized. Call initialize() first.',
      );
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

  static Locale resolve(Iterable<Locale> preferences) {
    for (final locale in preferences) {
      if (names.containsKey(locale)) return locale;
      final language = locale.languageCode;
      if (language == 'zh' &&
          (locale.scriptCode == 'Hant' ||
              (locale.scriptCode == null &&
                  const {'TW', 'HK', 'MO'}.contains(locale.countryCode)))) {
        return const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant');
      }
      final regional = Locale(language, locale.countryCode);
      if (names.containsKey(regional)) return regional;
      final base = Locale(language);
      if (names.containsKey(base)) return base;
    }
    return _defaultLocale;
  }

  static String requestTag(Locale locale) => switch (locale.toLanguageTag()) {
    'zh' => 'zh-CN',
    'pt' => 'pt-BR',
    'fr' => 'fr-FR',
    'es' => 'es-ES',
    final tag => tag,
  };

  Future<void> load() async {
    if (_locale != null) return;
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_storageKey)?.replaceAll('_', '-');
    final stored = names.keys.where((l) => l.toLanguageTag() == saved);
    _locale = stored.isNotEmpty
        ? stored.first
        : resolve(WidgetsBinding.instance.platformDispatcher.locales);
    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    if (!names.containsKey(locale) || _locale == locale) return;
    _locale = locale;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, locale.toLanguageTag());
  }
}
