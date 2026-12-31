import 'dart:async';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';
import '../l10n/strings.dart';
import '../services/app_update_service.dart';
import '../services/auth_service.dart';
import '../theme/app_style.dart';
import '../widgets/app_update_dialog.dart';
import 'camera_page.dart';
import 'card_game_page.dart';
import 'history_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  final _historyKey = GlobalKey<HistoryPageState>();
  final _cardGameKey = GlobalKey<CardGamePageState>();
  StreamSubscription<bool>? _authSubscription;

  late final List<Widget> _pages = [
    CameraPage(
      onMealSaved: (day) => _historyKey.currentState?.focusNextMeal(day),
    ),
    HistoryPage(key: _historyKey),
    CardGamePage(key: _cardGameKey),
    const ProfilePage(),
  ];

  void _sendFeedback() async {
    final uri = Uri(
      scheme: 'mailto',
      path: 'zhou.2516@qq.com',
      queryParameters: {
        'subject':
            '${context.strings.home_title} ${context.strings.home_feedback}',
      },
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  void initState() {
    super.initState();
    _authSubscription = AuthService().authStateChanges.listen((_) {
      if (mounted) setState(() {});
    });
    _checkForUpdate();
  }

  /// 安卓侧载包自己检查更新；用户选择「稍后」后该版本不再弹窗。
  Future<void> _checkForUpdate() async {
    final service = AppUpdateService();
    if (!service.supported) return;

    final release = await service.check();
    if (release == null || !mounted) return;

    final skippedLater = await showAppUpdateDialog(
      context,
      release,
      currentVersion: service.currentVersion,
    );
    if (skippedLater) {
      await service.skip(release.version);
    }
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }

  String _getTitle(int index) {
    final l10n = AppLocalizations.of(context);
    switch (index) {
      case 0:
        return l10n.home_startAnalysis;
      case 1:
        return l10n.home_history;
      case 2:
        return context.strings.home_duelTitle;
      case 3:
        return l10n.home_profile;
      default:
        return '';
    }
  }

  Widget _buildAppBarTitle() {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(_getTitle(_currentIndex), style: AppText.pageTitle),
        const SizedBox(height: 1),
        Text(
          l10n.home_title,
          style: const TextStyle(fontSize: 11, color: AppColors.inkSoft),
        ),
      ],
    );
  }

  Widget _buildNavigationRail() {
    return NavigationRail(
      selectedIndex: _currentIndex,
      onDestinationSelected: (index) {
        setState(() {
          _currentIndex = index;
        });
        if (index == 1) _historyKey.currentState?.refresh();
        if (index == 2) _cardGameKey.currentState?.refresh();
      },
      extended: true,
      backgroundColor: Colors.white,
      indicatorColor: AppColors.primarySoft,
      selectedIconTheme: const IconThemeData(color: AppColors.primary),
      selectedLabelTextStyle: const TextStyle(
        fontWeight: FontWeight.w700,
        color: AppColors.primary,
      ),
      unselectedLabelTextStyle: const TextStyle(color: AppColors.inkSoft),
      leading: Padding(
        padding: const EdgeInsets.fromLTRB(12, 20, 12, 24),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFF2F8F2),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: const Color(0xFFE2EDE2)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.eco_rounded, color: Color(0xFF2F7D32)),
              const SizedBox(height: 10),
              Text(
                AppLocalizations.of(context).home_title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                AppLocalizations.of(context).home_tagline,
                style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
              ),
            ],
          ),
        ),
      ),
      destinations: [
        NavigationRailDestination(
          icon: const Icon(Icons.camera_alt_outlined),
          selectedIcon: const Icon(Icons.camera_alt),
          label: Text(AppLocalizations.of(context).home_startAnalysis),
        ),
        NavigationRailDestination(
          icon: const Icon(Icons.history_outlined),
          selectedIcon: const Icon(Icons.history),
          label: Text(AppLocalizations.of(context).home_history),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.style_outlined),
          selectedIcon: Icon(Icons.style),
          label: Text(context.strings.home_duels),
        ),
        NavigationRailDestination(
          icon: const Icon(Icons.person_outline),
          selectedIcon: const Icon(Icons.person),
          label: Text(AppLocalizations.of(context).home_profile),
        ),
      ],
      trailing: Expanded(
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: IconButton(
              onPressed: _sendFeedback,
              icon: const Icon(Icons.feedback_outlined),
              tooltip: context.strings.home_feedback,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 1024;

        return Scaffold(
          backgroundColor: const Color(0xFFF4F8F4),
          appBar: AppBar(
            centerTitle: false,
            toolbarHeight: 58,
            titleSpacing: 16,
            title: _buildAppBarTitle(),
            actions: isWide
                ? null
                : [
                    IconButton(
                      onPressed: _sendFeedback,
                      icon: const Icon(Icons.feedback_outlined),
                      tooltip: context.strings.home_feedback,
                    ),
                  ],
          ),
          body: isWide
              ? Row(
                  children: [
                    const SizedBox(width: 16),
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 16),
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(color: const Color(0xFFDEE9E0)),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x0A17301A),
                            blurRadius: 22,
                            offset: Offset(0, 10),
                          ),
                        ],
                      ),
                      child: _buildNavigationRail(),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: IndexedStack(
                        index: _currentIndex,
                        children: _pages,
                      ),
                    ),
                    const SizedBox(width: 16),
                  ],
                )
              : IndexedStack(index: _currentIndex, children: _pages),
          bottomNavigationBar: isWide
              ? null
              : NavigationBar(
                  selectedIndex: _currentIndex,
                  onDestinationSelected: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                    if (index == 1) _historyKey.currentState?.refresh();
                    if (index == 2) _cardGameKey.currentState?.refresh();
                  },
                  height: 66,
                  backgroundColor: Colors.white,
                  indicatorColor: AppColors.primarySoft,
                  labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
                  destinations: [
                    NavigationDestination(
                      icon: Icon(Icons.camera_alt_outlined),
                      selectedIcon: Icon(Icons.camera_alt),
                      label: AppLocalizations.of(context).home_analysisTab,
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.history_outlined),
                      selectedIcon: Icon(Icons.history),
                      label: AppLocalizations.of(context).home_historyTab,
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.style_outlined),
                      selectedIcon: Icon(Icons.style),
                      label: context.strings.home_duels,
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.person_outline),
                      selectedIcon: Icon(Icons.person),
                      label: AppLocalizations.of(context).home_profile,
                    ),
                  ],
                ),
        );
      },
    );
  }
}
