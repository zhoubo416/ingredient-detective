import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../l10n/strings.dart';
import '../models/analysis_history_item.dart';
import '../models/meal.dart';
import '../services/auth_service.dart';
import '../services/backend_api_service.dart';
import '../theme/app_style.dart';
import '../widgets/daily_intake.dart';
import '../widgets/login_prompt.dart';
import 'analysis_result_page.dart';
import 'login_page.dart';
import 'meal_page.dart';

enum _Filter { all, meals, ingredients }

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => HistoryPageState();
}

class HistoryPageState extends State<HistoryPage> with WidgetsBindingObserver {
  DateTime? _selected;
  DateTime _day = DateUtils.dateOnly(DateTime.now());
  bool _recent = false;
  Timer? _midnight;

  void _watchDay() {
    _midnight?.cancel();
    final now = DateTime.now();
    final next = DateTime(now.year, now.month, now.day + 1);
    _midnight = Timer(next.difference(now), () {
      if (!mounted) return;
      _watchDay();
      _loadHistory();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _watchDay();
      if (_selected == null && !DateUtils.isSameDay(_day, DateTime.now())) {
        _loadHistory();
      }
    }
  }

  void _selectDay(DateTime day) {
    _loadHistory(target: day);
  }

  final BackendApiService _backendApiService = BackendApiService();
  final AuthService _authService = AuthService();

  List<HistoryEntry> _history = [];
  _Filter _filter = _Filter.all;
  int _request = 0;
  List<HistoryEntry> get _visible => switch (_filter) {
    _Filter.all => _history,
    _Filter.meals => _history.whereType<MealHistoryItem>().toList(),
    _Filter.ingredients => _history.whereType<AnalysisHistoryItem>().toList(),
  };
  bool _isLoading = true;
  StreamSubscription<bool>? _authSubscription;

  bool get _isSignedIn => _authService.isSignedIn;

  /// Called by parent to refresh history when tab becomes visible.
  DateTime? _nextMeal;
  void focusNextMeal(DateTime day) => _nextMeal = DateUtils.dateOnly(day);
  void refresh() {
    final target = _nextMeal;
    _nextMeal = null;
    if (target != null && _filter == _Filter.ingredients) {
      setState(() => _filter = _Filter.all);
    }
    _loadHistory(target: target);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _watchDay();
    _loadHistory();
    _authSubscription = AuthService().authStateChanges.listen((_) {
      if (mounted) _loadHistory();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _midnight?.cancel();
    _authSubscription?.cancel();
    super.dispose();
  }

  Future<void> _loadHistory({DateTime? target, bool? recent}) async {
    final showRecent = recent ?? (target == null && _recent);
    final today = DateUtils.dateOnly(DateTime.now());
    final day = target ?? _selected ?? today;
    final request = ++_request;
    if (!_isSignedIn) {
      setState(() {
        _nextMeal = null;
        _history = [];
        _isLoading = false;
      });
      return;
    }

    try {
      final history = await _backendApiService.fetchHistory(
        day: showRecent ? null : day,
      );
      if (!mounted || request != _request) return;
      setState(() {
        _day = day;
        _selected = DateUtils.isSameDay(day, today) ? null : day;
        _recent = showRecent;
        _history = history;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted || request != _request) return;
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.strings.error_fetchHistoryFailed)),
      );
    }
  }

  Future<void> _navigateToLogin() async {
    final loggedIn = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
    if (loggedIn == true && mounted) {
      setState(() => _isLoading = true);
      _loadHistory();
    }
  }

  Future<void> _deleteItem(HistoryEntry item) async {
    final originalList = _history;
    final originalIndex = _history.indexOf(item);
    if (originalIndex == -1) return;

    setState(() {
      _history.remove(item);
    });

    try {
      await _backendApiService.deleteHistoryItem(item);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).history_deleteSuccess),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        if (identical(originalList, _history) &&
            _isSignedIn &&
            !_history.any((entry) => entry.id == item.id)) {
          _history.insert(originalIndex.clamp(0, _history.length), item);
        }
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.strings.error_deleteFailed)),
      );
    }
  }

  ({Color color, Color softColor, String label}) _scoreTone(double score) {
    final l10n = AppLocalizations.of(context);
    if (score >= 8) {
      return (
        color: const Color(0xFF1B8A5A),
        softColor: const Color(0xFFEAF8F1),
        label: l10n.analysis_scoreExcellent,
      );
    }
    if (score >= 6) {
      return (
        color: const Color(0xFFD68C00),
        softColor: const Color(0xFFFFF4DA),
        label: l10n.analysis_scoreGood,
      );
    }
    if (score >= 4) {
      return (
        color: const Color(0xFFE56B00),
        softColor: const Color(0xFFFFEBDD),
        label: l10n.analysis_scoreFair,
      );
    }
    return (
      color: const Color(0xFFC73535),
      softColor: const Color(0xFFFEEBEC),
      label: l10n.analysis_scorePoor,
    );
  }

  String _sourceLabel(String sourceType) {
    final l10n = AppLocalizations.of(context);
    switch (sourceType) {
      case 'image':
        return l10n.history_sourceImage;
      case 'manual':
        return l10n.history_sourceManual;
      default:
        return l10n.history_sourceDefault;
    }
  }

  String _formatDateTime(DateTime timestamp) {
    final dateTime = timestamp.toLocal();
    final date = MaterialLocalizations.of(context).formatShortDate(dateTime);
    return '$date ${TimeOfDay.fromDateTime(dateTime).format(context)}';
  }

  int _ingredientCount(AnalysisHistoryItem item) {
    final resultCount = item.result.ingredients.length;
    if (resultCount > 0) return resultCount;
    return item.ingredientLines.length;
  }

  String _recordPreview(AnalysisHistoryItem item) {
    final l10n = AppLocalizations.of(context);
    final assessment = item.result.overallAssessment.trim();
    if (assessment.isNotEmpty) return assessment;

    final recommendations = item.result.recommendations.trim();
    if (recommendations.isNotEmpty) return recommendations;

    if (item.ingredientLines.isNotEmpty) {
      return l10n.history_previewIngredients(item.ingredientLines.length);
    }

    return l10n.history_previewDefault;
  }

  Widget _buildOverviewCard() {
    final l10n = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: AppDecorations.softPanel(radius: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(l10n.history_title, style: AppText.pageTitle),
              ),
              if (!_recent && _selected != null)
                TextButton(
                  onPressed: () =>
                      _selectDay(DateUtils.dateOnly(DateTime.now())),
                  child: Text(context.strings.history_today),
                ),
              TextButton(
                onPressed: () => _loadHistory(recent: !_recent),
                child: Text(
                  _recent
                      ? context.strings.history_daily
                      : context.strings.history_recent,
                ),
              ),
            ],
          ),
          if (!_recent) ...[
            const SizedBox(height: 8),
            DailyIntakeCard(
              day: _day,
              intake: DailyIntake.forDay(_history, _day),
              onDay: _selectDay,
            ),
          ],
          const SizedBox(height: 6),
          Text(l10n.history_description, style: AppText.body),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: [
              for (final entry in {
                _Filter.all: l10n.history_all,
                _Filter.meals: l10n.history_meals,
                _Filter.ingredients: l10n.history_sourceDefault,
              }.entries)
                ChoiceChip(
                  label: Text(entry.value),
                  showCheckmark: false,
                  selected: _filter == entry.key,
                  selectedColor: AppColors.primarySoft,
                  labelPadding: const EdgeInsets.symmetric(horizontal: 4),
                  onSelected: (_) => setState(() => _filter = entry.key),
                ),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> _groupedEntries(List<HistoryEntry> entries) {
    // Entries arrive newest first. Preserve that order within each local day and meal.
    final days = <DateTime, List<HistoryEntry>>{};
    for (final entry in entries) {
      final day = DateUtils.dateOnly(entry.createdAt.toLocal());
      (days[day] ??= []).add(entry);
    }
    final children = <Widget>[];
    for (final day in days.entries) {
      if (_recent) {
        children.add(
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              MaterialLocalizations.of(context).formatMediumDate(day.key),
              style: AppText.sectionTitle,
            ),
          ),
        );
      }
      final meals = day.value.whereType<MealHistoryItem>();
      for (final type in MealType.values) {
        final group = meals.where((e) => e.meal.type == type).toList();
        if (group.isEmpty) continue;
        final total = DailyIntake.forDay(group, day.key);
        children.add(
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 10, 4, 4),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    type.label(context.strings),
                    style: AppText.sectionTitle,
                  ),
                ),
                if (!_recent)
                  Text(
                    total.count == 0
                        ? context.strings.history_excluded
                        : context.strings.history_counted(total.kcal.round()),
                    style: AppText.body,
                  ),
              ],
            ),
          ),
        );
        children.addAll(group.map(_buildHistoryItem));
      }
      final ingredients = day.value.whereType<AnalysisHistoryItem>();
      if (ingredients.isNotEmpty && meals.isNotEmpty) {
        children.add(
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 10, 4, 4),
            child: Text(
              AppLocalizations.of(context).history_sourceDefault,
              style: AppText.sectionTitle,
            ),
          ),
        );
      }
      children.addAll(ingredients.map(_buildHistoryItem));
    }
    return children;
  }

  Widget _mealCard(MealHistoryItem item) {
    final meal = item.meal;
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (ctx) => Scaffold(
              backgroundColor: AppColors.pageBg,
              appBar: AppBar(
                title: Text(AppLocalizations.of(ctx).history_meals),
              ),
              body: SafeArea(
                child: SingleChildScrollView(
                  padding: AppSpacing.pagePadding,
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 640),
                      child: MealResult(meal: meal, fromHistory: true),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
        if (!mounted) return;
        await _loadHistory();
        if (!mounted ||
            _recent ||
            DateUtils.isSameDay(item.createdAt.toLocal(), meal.eatenAt)) {
          return;
        }
        final day = DateUtils.dateOnly(meal.eatenAt);
        if (!_history.any((entry) => entry.id == item.id)) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                context.strings.history_moved(
                  MaterialLocalizations.of(context).formatShortDate(day),
                ),
              ),
              action: SnackBarAction(
                label: context.strings.common_view,
                onPressed: () {
                  if (mounted) _selectDay(day);
                },
              ),
            ),
          );
        }
      },
      child: Ink(
        decoration: AppDecorations.card(radius: 18),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.restaurant_rounded,
                  size: 18,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    AppLocalizations.of(context).history_meals,
                    style: AppText.body,
                  ),
                ),
                Text(
                  '≈ ${meal.total("kcal").round()} kcal',
                  style: AppText.sectionTitle.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(meal.title, style: AppText.sectionTitle),
            const SizedBox(height: 6),
            Text(
              meal.adviceFor(context.strings),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppText.body,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                _buildInfoPill(
                  icon: Icons.schedule_rounded,
                  text: _formatDateTime(item.createdAt),
                ),
                if (!meal.included)
                  _buildInfoPill(
                    icon: Icons.remove_circle_outline,
                    text: context.strings.history_excluded,
                  ),
                if (meal.adjusted)
                  _buildInfoPill(
                    icon: Icons.edit_outlined,
                    text: AppLocalizations.of(context).history_adjusted,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE1EDE1)),
      ),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF8F1),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Icon(
              Icons.history_rounded,
              size: 36,
              color: Color(0xFF2F7D32),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            _recent
                ? AppLocalizations.of(context).history_emptyTitle
                : context.strings.history_emptyDay,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            AppLocalizations.of(context).history_emptyDesc,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              height: 1.7,
              color: Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(HistoryEntry item) {
    return Dismissible(
      key: Key(item.id),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFFC73535),
          borderRadius: BorderRadius.circular(24),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      confirmDismiss: (direction) async {
        return await showDialog<bool>(
              context: context,
              builder: (context) => AlertDialog(
                title: Text(AppLocalizations.of(context).history_deleteTitle),
                content: Text(
                  AppLocalizations.of(context).history_deleteContent,
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: Text(AppLocalizations.of(context).common_cancel),
                  ),
                  FilledButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFC73535),
                    ),
                    child: Text(AppLocalizations.of(context).history_delete),
                  ),
                ],
              ),
            ) ??
            false;
      },
      onDismissed: (direction) => _deleteItem(item),
      child: switch (item) {
        MealHistoryItem() => Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: _mealCard(item),
        ),
        AnalysisHistoryItem() => _ingredientCard(item),
      },
    );
  }

  Widget _ingredientCard(AnalysisHistoryItem item) {
    final tone = _scoreTone(item.healthScore);
    final progressValue = (item.healthScore.clamp(0, 10) / 10).toDouble();
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AnalysisResultPage(
              analysisResult: item.result,
              analysisId: item.id,
              isFromHistory: true,
              allowMint: item.sourceType == 'image',
            ),
          ),
        );
      },
      borderRadius: BorderRadius.circular(18),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        child: Ink(
          padding: const EdgeInsets.all(14),
          decoration: AppDecorations.card(radius: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: tone.softColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          item.healthScore.toStringAsFixed(1),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: tone.color,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          tone.label,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: tone.color,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F6F4),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      _sourceLabel(item.sourceType),
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF4B5563),
                      ),
                    ),
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: Color(0xFF9CA3AF),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                item.foodName.trim().isEmpty
                    ? AppLocalizations.of(context).history_unnamedProduct
                    : item.foodName.trim(),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _recordPreview(item),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.6,
                  color: Color(0xFF6B7280),
                ),
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  minHeight: 6,
                  value: progressValue,
                  backgroundColor: const Color(0xFFE5E7EB),
                  valueColor: AlwaysStoppedAnimation<Color>(tone.color),
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildInfoPill(
                    icon: Icons.schedule_rounded,
                    text: _formatDateTime(item.createdAt),
                  ),
                  _buildInfoPill(
                    icon: Icons.list_alt_rounded,
                    text: AppLocalizations.of(
                      context,
                    ).history_ingredientCount(_ingredientCount(item)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoPill({required IconData icon, required String text}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F8F7),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: const Color(0xFF6B7280)),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF374151),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: Color(0xFFF4F8F4),
        body: _HistoryLoadingScaffold(),
      );
    }

    if (!_isSignedIn) {
      return Scaffold(
        backgroundColor: const Color(0xFFF4F8F4),
        body: LoginPrompt(
          icon: Icons.history_rounded,
          title: AppLocalizations.of(context).history_loginPrompt,
          description: AppLocalizations.of(context).history_loginDesc,
          onLogin: _navigateToLogin,
        ),
      );
    }

    final visible = _visible;
    return Scaffold(
      backgroundColor: const Color(0xFFF4F8F4),
      body: RefreshIndicator(
        color: const Color(0xFF2F7D32),
        onRefresh: _loadHistory,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = constraints.maxWidth >= 1080
                ? 24.0
                : 16.0;

            return CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    16,
                    horizontalPadding,
                    0,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1080),
                        child: _buildOverviewCard(),
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    18,
                    horizontalPadding,
                    24,
                  ),
                  sliver: visible.isEmpty
                      ? SliverToBoxAdapter(
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 760),
                              child: _buildEmptyState(),
                            ),
                          ),
                        )
                      : SliverToBoxAdapter(
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 1080),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: _groupedEntries(visible),
                              ),
                            ),
                          ),
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _HistoryLoadingScaffold extends StatelessWidget {
  const _HistoryLoadingScaffold();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            width: 26,
            height: 26,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              color: Color(0xFF2F7D32),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            AppLocalizations.of(context).history_syncing,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF4B5563),
            ),
          ),
        ],
      ),
    );
  }
}
