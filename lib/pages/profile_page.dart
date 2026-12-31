import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';
import '../l10n/strings.dart';
import '../models/analysis_history_item.dart';
import '../models/user_health_profile.dart';
import '../services/app_update_service.dart';
import '../services/auth_service.dart';
import '../services/backend_api_service.dart';
import '../services/locale_provider.dart';
import '../services/user_health_profile_service.dart';
import '../theme/app_style.dart';
import '../utils/decimal_input.dart';
import '../widgets/app_update_dialog.dart';
import 'login_page.dart';
import 'privacy_policy_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final AuthService _authService = AuthService();
  final BackendApiService _backendApiService = BackendApiService();
  final UserHealthProfileService _healthProfileService =
      UserHealthProfileService();

  String _userName = '';
  String _gender = '';
  double? _heightCm;
  double? _weightKg;
  List<String> _healthConditions = [];
  bool _healthConsent = false;
  int _analysisCount = 0;
  int _healthyFoodCount = 0;
  int _attentionFoodCount = 0;
  String _appVersion = '';
  StreamSubscription<bool>? _authSubscription;

  @override
  void initState() {
    super.initState();
    _loadSettings();
    _loadStatistics();
    _loadAppVersion();
    _authSubscription = AuthService().authStateChanges.listen((_) {
      if (mounted) setState(() {});
    });
  }

  Future<void> _loadAppVersion() async {
    final version = await AppUpdateService().localVersion();
    if (!mounted) return;
    setState(() => _appVersion = version);
  }

  String get _versionLabel {
    if (_appVersion.isEmpty) return context.strings.profile_version;
    return AppUpdateService().supported
        ? '${context.strings.profile_version} $_appVersion · ${context.strings.profile_update}'
        : '${context.strings.profile_version} $_appVersion';
  }

  Future<void> _checkForUpdate() async {
    final service = AppUpdateService();
    if (!service.supported) {
      _showSnack(context.strings.profile_appStore);
      return;
    }

    _showSnack(context.strings.profile_checking);
    // 手动检查不受「稍后再说」限制，也不修改自动检查的记录。
    final release = await service.check(ignoreSkipped: true);
    if (!mounted) return;

    if (release == null) {
      _showSnack(context.strings.profile_upToDate);
      return;
    }

    await showAppUpdateDialog(
      context,
      release,
      currentVersion: service.currentVersion,
      laterLabel: context.strings.common_close,
    );
  }

  void _showSnack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final healthProfile = await _healthProfileService.loadProfile();
    final consented = await _healthProfileService.hasConsent();

    if (!mounted) return;
    setState(() {
      _userName = prefs.getString('userName') ?? '';
      _gender = _genderKey(healthProfile.gender);
      _heightCm = healthProfile.heightCm;
      _weightKg = healthProfile.weightKg;
      _healthConditions = healthProfile.healthConditions;
      _healthConsent = consented;
    });
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userName', _userName);
    await _healthProfileService.setConsent(_healthConsent);
    await _healthProfileService.saveProfile(
      UserHealthProfile(
        gender: _gender,
        heightCm: _heightCm,
        weightKg: _weightKg,
        healthConditions: _healthConditions,
      ),
    );
  }

  Future<void> _loadStatistics() async {
    try {
      final history = await _backendApiService.fetchHistory(limit: 100);
      _applyStatistics(history);
    } catch (_) {
      _applyStatistics(const []);
    }
  }

  void _applyStatistics(List<HistoryEntry> entries) {
    final analysisCount = entries.length;
    final history = entries.whereType<AnalysisHistoryItem>();
    final healthyFoodCount = history
        .where((item) => item.healthScore >= 7.0)
        .length;
    final attentionFoodCount = history
        .where((item) => item.healthScore < 5.0)
        .length;

    if (!mounted) return;
    setState(() {
      _analysisCount = analysisCount;
      _healthyFoodCount = healthyFoodCount;
      _attentionFoodCount = attentionFoodCount;
    });
  }

  Future<void> _signOut() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(AppLocalizations.of(ctx).profile_signOutTitle),
        content: Text(AppLocalizations.of(ctx).profile_signOutContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(AppLocalizations.of(ctx).profile_cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFC73535),
            ),
            child: Text(AppLocalizations.of(ctx).profile_signOutConfirm),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    await _authService.signOut();
    if (mounted) setState(() {});
  }

  Future<void> _deleteAccount() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(AppLocalizations.of(ctx).profile_deleteAccountTitle),
        content: Text(AppLocalizations.of(ctx).profile_deleteAccountContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(AppLocalizations.of(ctx).profile_cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFC73535),
            ),
            child: Text(AppLocalizations.of(ctx).profile_deleteAccountConfirm),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    // 二次确认
    final doubleCheck = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(AppLocalizations.of(ctx).profile_finalConfirmTitle),
        content: Text(AppLocalizations.of(ctx).profile_finalConfirmContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(AppLocalizations.of(ctx).profile_thinkAgain),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFC73535),
            ),
            child: Text(AppLocalizations.of(ctx).profile_deleteAccountConfirm),
          ),
        ],
      ),
    );

    if (doubleCheck != true || !mounted) return;

    try {
      await _backendApiService.deleteAccount();
      await _authService.signOut();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).profile_accountDeleted),
          ),
        );
        setState(() {});
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.strings.error_accountDeleteFailed)),
        );
      }
    }
  }

  static Map<String, String> _genderLabels(AppLocalizations l) => {
    'male': l.profile_male,
    'female': l.profile_female,
    'other': l.profile_otherGender,
    'undisclosed': l.profile_noDisclose,
  };

  // Older versions persisted the translated label instead of a stable value.
  static String _genderKey(String value) {
    final gender = value.trim();
    if (gender.isEmpty) return '';
    for (final locale in AppLocalizations.supportedLocales) {
      final labels = _genderLabels(lookupAppLocalizations(locale));
      if (labels.containsKey(gender)) return gender;
      for (final entry in labels.entries) {
        if (entry.value == gender) return entry.key;
      }
    }
    return gender;
  }

  String get _genderLabel => _genderLabels(context.strings)[_gender] ?? _gender;

  String _healthSummary() {
    final parts = <String>[];
    if (_gender.trim().isNotEmpty) {
      parts.add(_genderLabel);
    }
    if (_heightCm != null) {
      parts.add(
        AppLocalizations.of(
          context,
        ).profile_heightFormat(_heightCm!.toStringAsFixed(0)),
      );
    }
    if (_weightKg != null) {
      parts.add(
        AppLocalizations.of(
          context,
        ).profile_weightFormat(_weightKg!.toStringAsFixed(1)),
      );
    }
    if (_healthConditions.isNotEmpty) {
      parts.add(
        AppLocalizations.of(
          context,
        ).profile_conditionsFormat(_healthConditions.join(', ')),
      );
    }

    if (parts.isEmpty) {
      return AppLocalizations.of(context).profile_noHealthData;
    }
    return parts.join(' · ');
  }

  bool get _hasHealthProfile {
    return _gender.trim().isNotEmpty ||
        _heightCm != null ||
        _weightKg != null ||
        _healthConditions.isNotEmpty;
  }

  List<String> _healthTags() {
    final tags = <String>[];
    if (_gender.trim().isNotEmpty) {
      tags.add(_genderLabel);
    }
    if (_heightCm != null) {
      tags.add('${_heightCm!.toStringAsFixed(0)} cm');
    }
    if (_weightKg != null) {
      tags.add('${_weightKg!.toStringAsFixed(1)} kg');
    }
    tags.addAll(_healthConditions);
    return tags;
  }

  void _showProfileEditDialog() {
    final l10n = AppLocalizations.of(context);
    final nameController = TextEditingController(text: _userName);
    final heightController = TextEditingController(
      text: _heightCm?.toStringAsFixed(0) ?? '',
    );
    final weightController = TextEditingController(
      text: _weightKg?.toStringAsFixed(1) ?? '',
    );
    final conditionsController = TextEditingController(
      text: _healthConditions.join(', '),
    );
    String selectedGender = _gender;
    bool consent = _healthConsent;
    String? consentError;

    final genderOptions = _genderLabels(l10n);
    if (selectedGender.isNotEmpty) {
      genderOptions.putIfAbsent(selectedGender, () => selectedGender);
    }

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(l10n.profile_healthDialogTitle),
          content: SizedBox(
            width: 420,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(
                      labelText: l10n.profile_nickname,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: selectedGender.isEmpty
                        ? null
                        : selectedGender,
                    isExpanded: true,
                    items: genderOptions.entries
                        .map(
                          (item) => DropdownMenuItem<String>(
                            value: item.key,
                            child: Text(
                              item.value,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      setDialogState(() {
                        selectedGender = value ?? '';
                      });
                    },
                    decoration: InputDecoration(
                      labelText: l10n.profile_gender,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: heightController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: InputDecoration(
                            labelText: l10n.profile_height,
                            border: const OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: weightController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: InputDecoration(
                            labelText: l10n.profile_weight,
                            border: const OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: conditionsController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: l10n.profile_healthHistory,
                      hintText: l10n.profile_healthHistoryHint,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.profile_healthNote,
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  CheckboxListTile(
                    value: consent,
                    onChanged: (value) {
                      setDialogState(() {
                        consent = value ?? false;
                        consentError = null;
                      });
                    },
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      l10n.profile_healthConsent,
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontSize: 12,
                        height: 1.5,
                      ),
                    ),
                  ),
                  if (consentError != null)
                    Text(
                      consentError!,
                      style: const TextStyle(
                        color: Color(0xFFC73535),
                        fontSize: 12,
                      ),
                    ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.profile_cancel),
            ),
            FilledButton(
              onPressed: () {
                final parsedHeight = double.tryParse(
                  normalizeDecimalInput(heightController.text),
                );
                final parsedWeight = double.tryParse(
                  normalizeDecimalInput(weightController.text),
                );
                final conditions = conditionsController.text
                    .split(RegExp(r'[，,、؛،；;\n]'))
                    .map((item) => item.trim())
                    .where((item) => item.isNotEmpty)
                    .toSet()
                    .toList();

                final hasHealthData =
                    selectedGender.trim().isNotEmpty ||
                    parsedHeight != null ||
                    parsedWeight != null ||
                    conditions.isNotEmpty;

                if (hasHealthData && !consent) {
                  setDialogState(() {
                    consentError = l10n.profile_healthConsentRequired;
                  });
                  return;
                }

                setState(() {
                  _userName = nameController.text.trim().isEmpty
                      ? _userName
                      : nameController.text.trim();
                  _gender = selectedGender;
                  _heightCm = parsedHeight;
                  _weightKg = parsedWeight;
                  _healthConditions = conditions;
                  _healthConsent = consent;
                });
                _saveSettings();
                Navigator.pop(context);
              },
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF2F7D32),
              ),
              child: Text(l10n.profile_save),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroCard() {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: AppDecorations.softPanel(radius: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: const Color(0xFFDFF1E0),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: const Color(0xFFCBE0CE)),
                ),
                child: const Icon(
                  Icons.person_rounded,
                  size: 32,
                  color: Color(0xFF163020),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _userName.isNotEmpty
                          ? _userName
                          : l10n.profile_defaultUserName,
                      style: const TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w800,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _authService.currentEmail ?? l10n.profile_loggedInUser,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: AppColors.inkSoft,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            _hasHealthProfile
                ? l10n.profile_healthProfileEnabled
                : l10n.profile_healthProfileDisabled,
            style: const TextStyle(
              fontSize: 11.5,
              height: 1.5,
              color: AppColors.inkSoft,
            ),
          ),
          const SizedBox(height: 14),
          FilledButton.tonalIcon(
            onPressed: _showProfileEditDialog,
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.primary,
              side: const BorderSide(color: AppColors.line),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.edit_outlined),
            label: Text(
              _hasHealthProfile
                  ? l10n.profile_editHealthInfo
                  : l10n.profile_addHealthInfo,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHealthCard() {
    final l10n = AppLocalizations.of(context);
    final tags = _healthTags();

    return _buildSectionCard(
      title: l10n.profile_healthInfoTitle,
      subtitle: l10n.profile_healthInfoSubtitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF6FAF6),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFE1EDE1)),
            ),
            child: Text(
              _healthSummary(),
              style: const TextStyle(
                fontSize: 13,
                height: 1.7,
                color: Color(0xFF374151),
              ),
            ),
          ),
          if (tags.isNotEmpty) ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: tags
                  .map(
                    (tag) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF8F1),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        tag,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1B5E20),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStatsCard() {
    final l10n = AppLocalizations.of(context);
    final stats = [
      (
        l10n.profile_analysisCount,
        _analysisCount.toString(),
        const Color(0xFF2F7D32),
      ),
      (
        l10n.profile_healthyFood,
        _healthyFoodCount.toString(),
        const Color(0xFF1B8A5A),
      ),
      (
        l10n.profile_attentionFood,
        _attentionFoodCount.toString(),
        const Color(0xFFC73535),
      ),
    ];

    return _buildSectionCard(
      title: l10n.profile_statsTitle,
      subtitle: l10n.profile_statsSubtitle,
      child: Row(
        children: stats
            .map(
              (item) => Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: item == stats.last ? 0 : 12),
                  child: _buildStatTile(
                    label: item.$1,
                    value: item.$2,
                    color: item.$3,
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildStatTile({
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(
        color: color.withAlpha(20),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withAlpha(40), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF6B7280),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: AppDecorations.card(radius: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppText.sectionTitle),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 11,
              height: 1.5,
              color: AppColors.inkFaint,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _buildActionGroup({
    required String title,
    required String subtitle,
    required List<Widget> children,
  }) {
    return _buildSectionCard(
      title: title,
      subtitle: subtitle,
      child: Column(children: children),
    );
  }

  Widget _buildActionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Widget? trailing,
    bool danger = false,
  }) {
    final accent = danger ? const Color(0xFFC73535) : const Color(0xFF2F7D32);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Ink(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: accent.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: accent),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        height: 1.5,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
              trailing ??
                  Icon(
                    Icons.chevron_right_rounded,
                    color: danger ? const Color(0xFFC73535) : Colors.grey[500],
                  ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLanguagePicker() {
    final l10n = AppLocalizations.of(context);

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Text(
                    l10n.profile_language,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      for (final entry in LocaleProvider.names.entries)
                        _buildLanguageOption(ctx, entry.value, entry.key),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _selectLanguage(Locale locale) {
    LocaleProvider.instance.setLocale(locale);
    Navigator.pop(context);
  }

  Widget _buildLanguageOption(BuildContext ctx, String label, Locale locale) {
    final isSelected = Localizations.localeOf(context) == locale;
    return ListTile(
      title: Text(
        label,
        textDirection: locale.languageCode == 'ar'
            ? TextDirection.rtl
            : TextDirection.ltr,
      ),
      selected: isSelected,
      trailing: isSelected
          ? const Icon(Icons.check_circle, color: Color(0xFF2F7D32))
          : null,
      onTap: () => _selectLanguage(locale),
    );
  }

  void _showHelpDialog() {
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.profile_helpTitle),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.profile_helpStep1),
              const SizedBox(height: 8),
              Text(l10n.profile_helpStep2),
              const SizedBox(height: 8),
              Text(l10n.profile_helpStep3),
              const SizedBox(height: 8),
              Text(l10n.profile_helpStep4),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.profile_ok),
          ),
        ],
      ),
    );
  }

  bool get _isSignedIn => _authService.isSignedIn;

  Future<void> _navigateToLogin() async {
    final loggedIn = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
    if (loggedIn == true && mounted) {
      setState(() {});
    }
  }

  Widget _buildLoginPrompt() {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Container(
        padding: const EdgeInsets.all(32),
        margin: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFDEE9E0)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: const Color(0xFFEAF8F1),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.person_outline,
                size: 36,
                color: Color(0xFF2F7D32),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              l10n.profile_loginPromptTitle,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.profile_loginPromptDesc,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                height: 1.7,
                color: Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _navigateToLogin,
              icon: const Icon(Icons.login_rounded, size: 18),
              label: Text(l10n.profile_loginButton),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF2F7D32),
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextButton.icon(
              onPressed: _showLanguagePicker,
              icon: const Icon(Icons.language_rounded),
              label: Text(l10n.profile_language),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    if (!_isSignedIn) {
      return Scaffold(
        backgroundColor: const Color(0xFFF4F8F4),
        body: Center(child: SingleChildScrollView(child: _buildLoginPrompt())),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF4F8F4),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 1080;

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1080),
                  child: Column(
                    children: [
                      _buildHeroCard(),
                      const SizedBox(height: AppSpacing.gap),
                      if (isWide)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 6, child: _buildHealthCard()),
                            const SizedBox(width: 16),
                            Expanded(flex: 4, child: _buildStatsCard()),
                          ],
                        )
                      else ...[
                        _buildHealthCard(),
                        const SizedBox(height: AppSpacing.gap),
                        _buildStatsCard(),
                      ],
                      const SizedBox(height: AppSpacing.gap),
                      _buildActionGroup(
                        title: l10n.profile_accountSection,
                        subtitle: l10n.profile_accountSectionDesc,
                        children: [
                          _buildActionTile(
                            icon: Icons.language_rounded,
                            title: l10n.profile_language,
                            subtitle: LocaleProvider
                                .names[Localizations.localeOf(context)]!,
                            onTap: _showLanguagePicker,
                          ),
                          _buildActionTile(
                            icon: Icons.mail_outline_rounded,
                            title:
                                _authService.currentEmail ??
                                l10n.profile_supabaseAccount,
                            subtitle: l10n.profile_emailBound,
                            onTap: () {},
                            trailing: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFEAF8F1),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                l10n.profile_emailBound,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1B5E20),
                                ),
                              ),
                            ),
                          ),
                          _buildActionTile(
                            icon: Icons.help_outline_rounded,
                            title: l10n.profile_help,
                            subtitle: l10n.profile_helpDesc,
                            onTap: _showHelpDialog,
                          ),
                          _buildActionTile(
                            icon: Icons.system_update_alt_rounded,
                            title: context.strings.profile_update,
                            subtitle: _versionLabel,
                            onTap: _checkForUpdate,
                          ),
                          _buildActionTile(
                            icon: Icons.privacy_tip_outlined,
                            title: l10n.profile_privacyPolicy,
                            subtitle: l10n.profile_privacyPolicyDesc,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const PrivacyPolicyPage(),
                              ),
                            ),
                          ),
                          _buildActionTile(
                            icon: Icons.verified_user_outlined,
                            title: l10n.profile_icpRecord,
                            subtitle: context.strings.login_icp,
                            onTap: () async {
                              final uri = Uri.parse(
                                'https://beian.miit.gov.cn/',
                              );
                              if (await canLaunchUrl(uri)) {
                                await launchUrl(
                                  uri,
                                  mode: LaunchMode.externalApplication,
                                );
                              }
                            },
                          ),
                          _buildActionTile(
                            icon: Icons.delete_forever_outlined,
                            title: l10n.profile_deleteAccount,
                            subtitle: l10n.profile_deleteAccountDesc,
                            onTap: _deleteAccount,
                            danger: true,
                          ),
                          _buildActionTile(
                            icon: Icons.logout_rounded,
                            title: l10n.profile_signOut,
                            subtitle: l10n.profile_signOutDesc,
                            onTap: _signOut,
                            danger: true,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
