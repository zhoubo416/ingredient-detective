import 'dart:async';

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/app_localizations.dart';
import '../models/analysis_history_item.dart';
import '../services/auth_service.dart';
import '../services/backend_api_service.dart';
import 'analysis_result_page.dart';
import 'login_page.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => HistoryPageState();
}

class HistoryPageState extends State<HistoryPage> {
  final BackendApiService _backendApiService = BackendApiService();
  final AuthService _authService = AuthService();

  List<AnalysisHistoryItem> _history = [];
  bool _isLoading = true;
  StreamSubscription<AuthState>? _authSubscription;

  bool get _isSignedIn => _authService.isSignedIn;

  /// Called by parent to refresh history when tab becomes visible.
  void refresh() => _loadHistory();

  @override
  void initState() {
    super.initState();
    _loadHistory();
    _authSubscription = Supabase.instance.client.auth.onAuthStateChange.listen((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }

  Future<void> _loadHistory() async {
    if (!_isSignedIn) {
      setState(() => _isLoading = false);
      return;
    }

    try {
      final history = await _backendApiService.fetchHistory();
      if (!mounted) return;
      setState(() {
        _history = history;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('${AppLocalizations.of(context).common_error}: $e')));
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

  Future<void> _deleteItem(AnalysisHistoryItem item) async {
    final originalIndex = _history.indexOf(item);
    if (originalIndex == -1) return;

    setState(() {
      _history.remove(item);
    });

    try {
      await _backendApiService.deleteHistoryItem(item.id);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).history_deleteSuccess)));
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _history.insert(originalIndex, item);
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('${AppLocalizations.of(context).error_deleteFailed}: $e')));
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

  String _formatDateTime(DateTime dateTime) {
    final month = dateTime.month.toString().padLeft(2, '0');
    final day = dateTime.day.toString().padLeft(2, '0');
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$month-$day $hour:$minute';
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

  Widget _buildMetricChip({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFDEE9E0)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: const Color(0xFF2F7D32)),
          const SizedBox(width: 6),
          Text(
            '$label$value',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1F2937),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewCard() {
    final healthyCount = _history.where((item) => item.healthScore >= 7).length;
    final attentionCount = _history
        .where((item) => item.healthScore < 5)
        .length;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xFFF3FBF4), Color(0xFFE7F4E9)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: const Color(0xFFD9E8DB)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A17301A),
            blurRadius: 22,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context).history_title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: Color(0xFF163020),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            AppLocalizations.of(context).history_description,
            style: TextStyle(
              fontSize: 13,
              height: 1.6,
              color: Color(0xFF597260),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _buildMetricChip(
                icon: Icons.inventory_2_outlined,
                label: '',
                value: AppLocalizations.of(context).history_metricTotal(_history.length),
              ),
              _buildMetricChip(
                icon: Icons.favorite_outline,
                label: '',
                value: AppLocalizations.of(context).history_metricHealthy(healthyCount),
              ),
              _buildMetricChip(
                icon: Icons.warning_amber_rounded,
                label: '',
                value: AppLocalizations.of(context).history_metricAttention(attentionCount),
              ),
            ],
          ),
        ],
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
            AppLocalizations.of(context).history_emptyTitle,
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

  Widget _buildHistoryItem(AnalysisHistoryItem item) {
    final tone = _scoreTone(item.healthScore);
    final progressValue = (item.healthScore.clamp(0, 10) / 10).toDouble();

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
                content: Text(AppLocalizations.of(context).history_deleteContent),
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
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AnalysisResultPage(
                analysisResult: item.result,
                isFromHistory: true,
              ),
            ),
          );
        },
        borderRadius: BorderRadius.circular(24),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: Ink(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFDEE9E0)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0A17301A),
                  blurRadius: 22,
                  offset: Offset(0, 10),
                ),
              ],
            ),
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
                  item.foodName.trim().isEmpty ? AppLocalizations.of(context).history_unnamedProduct : item.foodName.trim(),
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
                      text: AppLocalizations.of(context).history_ingredientCount(_ingredientCount(item)),
                    ),
                  ],
                ),
              ],
            ),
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

  Widget _buildLoginPrompt() {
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
              child: const Icon(Icons.history_rounded, size: 36, color: Color(0xFF2F7D32)),
            ),
            const SizedBox(height: 18),
            Text(
              AppLocalizations.of(context).history_loginPrompt,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF1F2937)),
            ),
            const SizedBox(height: 10),
            Text(
              AppLocalizations.of(context).history_loginDesc,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, height: 1.7, color: Color(0xFF6B7280)),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _navigateToLogin,
              icon: const Icon(Icons.login_rounded, size: 18),
              label: Text(AppLocalizations.of(context).history_loginButton),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF2F7D32),
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ],
        ),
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
        body: _buildLoginPrompt(),
      );
    }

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
                  sliver: _history.isEmpty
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
                                children: List.generate(
                                  _history.length,
                                  (index) => _buildHistoryItem(_history[index]),
                                ),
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
