import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../l10n/strings.dart';
import '../models/analysis_event.dart';
import '../models/card_game_models.dart';
import '../models/ingredient_analysis.dart';
import '../models/usage_status.dart';
import '../services/backend_api_service.dart';
import '../services/card_game_service.dart';
import '../services/guest_trial.dart';
import '../services/review_service.dart';
import '../services/usage_service.dart';
import '../theme/app_style.dart';
import '../utils/analysis_labels.dart';
import '../utils/card_labels.dart';
import '../widgets/guest_trial_banner.dart';
import 'login_page.dart';

/// 分析结果页。
///
/// - 新分析：传入 [streamFactory]，页面订阅 SSE 事件并渐进渲染。
/// - 历史记录：传入 [analysisResult]，直接渲染结构化结果。
class AnalysisResultPage extends StatefulWidget {
  final FoodAnalysisResult? analysisResult;
  final Stream<AnalysisEvent> Function()? streamFactory;
  final bool isFromHistory;
  final bool isGuest;
  final String? analysisId;
  final CardGameService? cardService;

  /// 手动输入的分析不能铸卡；图片分析才允许。
  final bool allowMint;

  const AnalysisResultPage({
    super.key,
    this.analysisResult,
    this.streamFactory,
    this.isFromHistory = false,
    this.isGuest = false,
    this.analysisId,
    this.cardService,
    this.allowMint = true,
  }) : assert(analysisResult != null || streamFactory != null);

  @override
  State<AnalysisResultPage> createState() => _AnalysisResultPageState();
}

class _AnalysisResultPageState extends State<AnalysisResultPage> {
  late final _cardService = widget.cardService ?? CardGameService();
  StreamSubscription<AnalysisEvent>? _subscription;

  FoodAnalysisResult? _result;
  String _foodName = '';
  ComplianceAnalysis? _compliance;
  ProcessingAnalysis? _processing;
  String _overallAssessment = '';
  List<IngredientAnalysis> _ingredients = const [];
  List<ScoreBreakdownItem> _scoreBreakdown = const [];
  String _recommendations = '';
  bool _personalized = false;
  bool _receivedSummary = false;
  List<String> _warnings = const [];

  bool _isStreaming = false;
  bool _showAllIngredients = false;
  bool _minting = false;
  bool _minted = false;
  GameCard? _mintedCard;
  String? _analysisId;
  String? _errorCode;
  String? _requestId;
  UsageStatus? _quota;
  bool _cached = false;
  bool _reviewCounted = false;
  String? _stage;

  @override
  void initState() {
    super.initState();
    _analysisId = widget.analysisId;
    final initial = widget.analysisResult;
    if (initial != null) {
      _applyResult(initial);
    }
    // 先用已知额度渲染，SSE 的 meta/result 事件到了再覆盖
    _quota = widget.isGuest ? null : UsageService().status.value;
    if (widget.streamFactory != null) {
      _startStream();
    } else {
      _loadCardStatus();
    }
  }

  /// 历史记录打开时同步铸卡状态，已经铸过的分析不再显示铸卡按钮。
  Future<void> _loadCardStatus() async {
    final analysisId = _analysisId;
    if (analysisId == null || !widget.allowMint) return;

    try {
      final card = await _cardService.fetchCardForAnalysis(analysisId);
      if (!mounted || card == null) return;
      setState(() {
        _minted = true;
        _mintedCard = card;
      });
    } catch (_) {
      // 查不到就保持未铸卡状态，不影响页面其他内容
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  void _applyResult(FoodAnalysisResult result) {
    _result = result;
    _foodName = result.foodName.isNotEmpty ? result.foodName : _foodName;
    _compliance = result.compliance;
    _processing = result.processing;
    _overallAssessment = result.overallAssessment.isNotEmpty
        ? result.overallAssessment
        : _overallAssessment;
    _ingredients = result.ingredients;
    _scoreBreakdown = result.scoreBreakdown;
    _personalized = result.personalized;
    _recommendations = result.recommendations;
    _warnings = result.warnings;
  }

  void _startStream() {
    final factory = widget.streamFactory;
    if (factory == null || _isStreaming) {
      return;
    }

    setState(() {
      _isStreaming = true;
      _errorCode = null;
      _stage = null;
    });

    _subscription?.cancel();
    _subscription = factory().listen(
      _handleEvent,
      onError: (error) {
        if (!mounted) return;
        if (error is UnauthorizedException && !widget.isGuest) {
          _navigateToLogin();
          return;
        }
        setState(() {
          _isStreaming = false;
          _errorCode = _mapErrorCode(error);
        });
      },
      onDone: () {
        if (!mounted) return;
        setState(() {
          _isStreaming = false;
          if (_result == null && _errorCode == null) {
            _errorCode = 'analysis_failed';
          }
        });
      },
      cancelOnError: true,
    );
  }

  void _handleEvent(AnalysisEvent event) {
    if (!mounted) return;

    switch (event) {
      case AnalysisMetaEvent():
        setState(() {
          _requestId = event.requestId;
          _cached = event.cached;
          _quota = event.quota;
        });
        if (!widget.isGuest) UsageService().apply(event.quota);
      case AnalysisStageEvent():
        setState(() => _stage = event.stage);
      case AnalysisOcrEvent():
        setState(() {
          _stage = 'analyzing';
        });
      case AnalysisHeaderEvent():
        setState(() {
          _foodName = event.foodName;
          _compliance = event.compliance;
          _processing = event.processing;
          _overallAssessment = event.overallAssessment;
        });
      case AnalysisSummaryEvent():
        setState(() {
          _receivedSummary = true;
          _personalized = event.personalized;
          _recommendations = event.recommendations;
          _warnings = event.warnings;
        });
      case AnalysisIngredientEvent():
        setState(() {
          final next = [..._ingredients];
          final exists = next.any(
            (item) => item.ingredientName == event.ingredient.ingredientName,
          );
          if (!exists && event.ingredient.ingredientName.isNotEmpty) {
            next.add(event.ingredient);
          }
          _ingredients = next;
        });
      case AnalysisResultEvent():
        setState(() {
          if (event.id != null && event.id!.isNotEmpty) {
            _analysisId = event.id;
          }
          _applyResult(event.result);
          _isStreaming = false;
          if (event.quota != null) {
            // 服务端落库后的权威额度
            _quota = event.quota;
          } else {
            final quota = _quota;
            if (quota != null && !_cached) {
              _quota = UsageStatus(
                limit: quota.limit,
                used: quota.used + 1,
                remaining: quota.remaining > 0 ? quota.remaining - 1 : 0,
                resetAt: quota.resetAt,
              );
            }
          }
        });
        if (widget.isGuest) return;
        UsageService().apply(event.quota);
        if (event.quota == null && !_cached) {
          UsageService().consumeOne();
        }
        // 同一份配料表可能之前已经铸过卡，分析完成后同步一次状态。
        _loadCardStatus();
        if (!_reviewCounted && !_cached && !widget.isFromHistory) {
          _reviewCounted = true;
          unawaited(ReviewService.completed(context, ReviewAction.analysis));
        }
      case AnalysisErrorEvent():
        setState(() {
          _isStreaming = false;
          _errorCode = event.code;
        });
      case AnalysisDoneEvent():
        setState(() => _isStreaming = false);
    }
  }

  String _mapErrorCode(Object error) {
    if (error is GuestTrialUsed) return GuestTrial.usedCode;
    if (error is ApiException) {
      return error.code.isNotEmpty ? error.code : 'analysis_failed';
    }
    return 'analysis_failed';
  }

  void _navigateToLogin() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (route) => false,
    );
  }

  Future<void> _mintCard() async {
    final analysisId = _analysisId;
    if (analysisId == null || _minting || _minted) return;

    setState(() => _minting = true);
    try {
      final card = await _cardService.mintCard(analysisId);
      if (!mounted) return;
      setState(() {
        _minting = false;
        _minted = true;
        _mintedCard = card;
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.strings.duel_created)));
    } catch (error) {
      if (!mounted) return;
      if (error is UnauthorizedException) {
        _navigateToLogin();
        return;
      }
      final alreadyMinted =
          error is ApiException && error.code == 'card_already_minted';
      setState(() {
        _minting = false;
        _minted = alreadyMinted;
      });
      final message = alreadyMinted
          ? context.strings.duel_alreadyMinted
          : error is ApiException &&
                error.code == 'card_requires_image_analysis'
          ? context.strings.duel_manual
          : error is ApiException && error.code == 'card_ingredients_missing'
          ? context.strings.duel_noData
          : context.strings.duel_mintFailed;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  Widget _buildMintCardCta() {
    if (_analysisId == null || _result == null || _isStreaming) {
      return const SizedBox.shrink();
    }

    if (!widget.allowMint) {
      return Container(
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFFEFF3EF),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFDDE6DE)),
        ),
        child: Row(
          children: [
            Icon(Icons.info_outline, size: 15, color: Color(0xFF6B7F6E)),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                context.strings.duel_manualHint,
                style: TextStyle(
                  fontSize: 10.5,
                  height: 1.45,
                  color: Color(0xFF6B7F6E),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(14),
      decoration: AppDecorations.card(),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: AppColors.primaryPale,
            foregroundColor: AppColors.primary,
            child: Icon(Icons.style_rounded, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _minted
                      ? (_mintedCard == null
                            ? context.strings.duel_added
                            : '${context.strings.duel_added} · ${_mintedCard!.cardNo}')
                      : context.strings.duel_create,
                  style: AppText.sectionTitle,
                ),
                const SizedBox(height: 3),
                Text(
                  _minted
                      ? (_mintedCard == null
                            ? context.strings.duel_listHint
                            : '${context.strings.cardCategory(_mintedCard!.category)} · ${context.strings.cardRarity(_mintedCard!.rarity)} · ${context.strings.duel_canTrade}')
                      : context.strings.duel_cardHint,
                  style: AppText.body,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (_minted)
            const Icon(
              Icons.check_circle_rounded,
              color: AppColors.primary,
              size: 26,
            )
          else
            SizedBox(
              height: 42,
              child: FilledButton(
                onPressed: _minting ? null : _mintCard,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                child: _minting
                    ? const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(context.strings.duel_mint),
              ),
            ),
        ],
      ),
    );
  }

  String _errorMessage(AppLocalizations l10n, String code) {
    switch (code) {
      case 'daily_quota_exceeded':
        return l10n.analysis_quotaExceeded;
      case 'rate_limited':
        return l10n.analysis_rateLimited;
      case 'payload_too_large':
      case 'unsupported_image_type':
        return l10n.analysis_errorImageTooLarge;
      case 'missing_ingredient_input':
      case 'empty_image':
        return l10n.analysis_errorNoIngredients;
      case 'analysis_timeout':
        return l10n.analysis_errorTimeout;
      case 'analysis_output_invalid':
        return l10n.analysis_errorOutput;
      default:
        return l10n.analysis_errorGeneric;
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

  ({Color color, Color softColor, String label}) _ingredientTone(
    IngredientAnalysis ingredient,
  ) {
    final l10n = AppLocalizations.of(context);
    switch (normalizeRiskLevel(ingredient.riskLevel)) {
      case 'high':
        return (
          color: const Color(0xFFC73535),
          softColor: const Color(0xFFFEEBEC),
          label: l10n.analysis_ingredientHigh,
        );
      case 'caution':
        return (
          color: const Color(0xFFC2410C),
          softColor: const Color(0xFFFFEDD5),
          label: l10n.analysis_ingredientCaution,
        );
      case 'safe':
        return (
          color: const Color(0xFF2F7D32),
          softColor: const Color(0xFFEAF8F1),
          label: l10n.analysis_ingredientSafe,
        );
      default:
        return (
          color: const Color(0xFF2F7D32),
          softColor: const Color(0xFFEAF8F1),
          label: l10n.analysis_ingredientNormal,
        );
    }
  }

  List<IngredientAnalysis> get _visibleIngredients {
    if (_showAllIngredients || _ingredients.length <= 3) {
      return _ingredients;
    }
    return _ingredients.take(3).toList();
  }

  String? _nonEmptyOrNull(String value) {
    final text = value.trim();
    return text.isEmpty ? null : text;
  }

  Widget _buildStatusChip({
    required IconData icon,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: color.withAlpha(20),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withAlpha(56)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCountBadge(String label, Color color, Color bgColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withAlpha(40)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }

  Widget _buildAdditiveSummary() {
    if (_ingredients.isEmpty) {
      return const SizedBox.shrink();
    }

    var high = 0;
    var caution = 0;
    var safe = 0;
    for (final item in _ingredients) {
      switch (normalizeRiskLevel(item.riskLevel)) {
        case 'high':
          high += 1;
        case 'caution':
          caution += 1;
        case 'safe':
          safe += 1;
      }
    }

    final l10n = AppLocalizations.of(context);
    final children = <Widget>[
      if (high > 0)
        _buildCountBadge(
          '${l10n.analysis_ingredientHigh} $high',
          const Color(0xFFDC2626),
          const Color(0xFFFEF2F2),
        ),
      if (caution > 0)
        _buildCountBadge(
          '${l10n.analysis_ingredientCaution} $caution',
          const Color(0xFF995309),
          const Color(0xFFFFF5E6),
        ),
      if (safe > 0)
        _buildCountBadge(
          '${l10n.analysis_ingredientSafe} $safe',
          const Color(0xFF16A34A),
          const Color(0xFFEAF8F1),
        ),
    ];

    if (children.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Wrap(spacing: 8, runSpacing: 6, children: children),
    );
  }

  Widget _buildSummaryHero() {
    final l10n = AppLocalizations.of(context);
    final foodName = _foodName.trim().isNotEmpty
        ? _foodName
        : !_isStreaming
        ? l10n.analysis_unknownFood
        : widget.isGuest && _stage == 'analyzing'
        ? l10n.analysis_streamGenerating
        : l10n.analysis_streamWaitingHeader;
    final hasScore = _result != null;
    final tone = _scoreTone(hasScore ? _result!.healthScore : 0);
    final compliance = _compliance;
    final processing = _processing;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppDecorations.softPanel(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      foodName,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF163020),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        if (hasScore)
                          _buildStatusChip(
                            icon: Icons.favorite_rounded,
                            value: tone.label,
                            color: tone.color,
                          ),
                        if (compliance != null)
                          _buildStatusChip(
                            icon: Icons.verified_user_outlined,
                            value: complianceLabel(l10n, compliance.status),
                            color: const Color(0xFF256A54),
                          ),
                        if (processing != null)
                          _buildStatusChip(
                            icon: Icons.precision_manufacturing_outlined,
                            value: processingLabel(l10n, processing.level),
                            color: const Color(0xFF5B6FA8),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Container(
                width: 62,
                height: 62,
                decoration: BoxDecoration(
                  color: hasScore ? tone.softColor : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: (hasScore ? tone.color : const Color(0xFF9CA3AF))
                        .withAlpha(60),
                  ),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (hasScore)
                        Text(
                          _result!.healthScore.toStringAsFixed(1),
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: tone.color,
                          ),
                        )
                      else
                        const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      Text(
                        '/ 10',
                        style: TextStyle(
                          fontSize: 10,
                          color:
                              (hasScore ? tone.color : const Color(0xFF9CA3AF))
                                  .withAlpha(150),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          _buildAdviceCard(),
          if (_overallAssessment.trim().isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              _overallAssessment,
              style: const TextStyle(
                fontSize: 13,
                height: 1.55,
                color: Color(0xFF57705D),
              ),
            ),
          ],
          if (_cached || (_quota != null && !widget.isFromHistory)) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 4,
              children: [
                if (_cached)
                  Text(l10n.analysis_cachedHint, style: AppText.body),
                if (_quota != null && !widget.isFromHistory)
                  Text(
                    l10n.analysis_quotaRemaining(_quota!.remaining),
                    style: AppText.body,
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStreamingNotice() {
    final l10n = AppLocalizations.of(context);
    final text = _stage == 'parsing' || _foodName.isEmpty
        ? l10n.analysis_streamWaitingHeader
        : !_receivedSummary && _ingredients.isEmpty
        ? l10n.analysis_streamAdvice
        : l10n.analysis_streamGenerating;

    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFDEE9E0)),
      ),
      child: Row(
        children: [
          const SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 13, color: Color(0xFF4B5563)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorCard() {
    final l10n = AppLocalizations.of(context);
    final code = _errorCode!;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFFECACA)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.error_outline_rounded, color: Color(0xFFC73535)),
              const SizedBox(width: 8),
              Text(
                l10n.analysis_detailError,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF111827),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            _errorMessage(l10n, code),
            style: const TextStyle(
              fontSize: 13,
              height: 1.6,
              color: Color(0xFF4B5563),
            ),
          ),
          if (_requestId != null && _requestId!.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              'requestId: $_requestId',
              style: const TextStyle(fontSize: 11, color: Color(0xFF9CA3AF)),
            ),
          ],
          const SizedBox(height: 14),
          FilledButton.tonalIcon(
            onPressed: _startStream,
            icon: const Icon(Icons.restart_alt_rounded),
            label: Text(l10n.analysis_retry),
          ),
        ],
      ),
    );
  }

  Widget _buildIngredientField({
    required String label,
    required String content,
    bool emphasis = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 64,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: emphasis
                  ? const Color(0xFFB45309)
                  : const Color(0xFF6B7280),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            content,
            style: TextStyle(
              fontSize: 13,
              height: 1.6,
              color: emphasis
                  ? const Color(0xFF92400E)
                  : const Color(0xFF374151),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildIngredientItem(IngredientAnalysis ingredient, int index) {
    final l10n = AppLocalizations.of(context);
    final tone = _ingredientTone(ingredient);
    final riskReason = _nonEmptyOrNull(ingredient.riskReason);
    final negativeImpact = _nonEmptyOrNull(ingredient.negativeImpact);
    final advice = _nonEmptyOrNull(ingredient.actionableAdvice);
    final riskSummary = [
      riskReason,
      negativeImpact,
    ].whereType<String>().join(' ');

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: tone.softColor.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color:
              normalizeRiskLevel(ingredient.riskLevel) == 'normal' ||
                  normalizeRiskLevel(ingredient.riskLevel) == 'safe'
              ? const Color(0xFFDEE9E0)
              : tone.color.withValues(alpha: 0.35),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: tone.softColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    '${index + 1}',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: tone.color,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ingredient.ingredientName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: tone.softColor,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            tone.label,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: tone.color,
                            ),
                          ),
                        ),
                        if (ingredient.isAdditive)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFEF3C7),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              l10n.analysis_ingredientAdditive,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFFB45309),
                              ),
                            ),
                          ),
                        if (ingredient.verified)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEFF6FF),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              '${l10n.analysis_basisVerified}: ${ingredient.basis ?? ''}',
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1D4ED8),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (ingredient.function.trim().isNotEmpty)
            _buildIngredientField(
              label: l10n.analysis_fieldFunction,
              content: ingredient.function.trim(),
            ),
          if (ingredient.nutritionalValue.trim().isNotEmpty) ...[
            const SizedBox(height: 10),
            _buildIngredientField(
              label: l10n.analysis_fieldNutrition,
              content: ingredient.nutritionalValue.trim(),
            ),
          ],
          if (riskSummary.isNotEmpty) ...[
            const SizedBox(height: 10),
            _buildIngredientField(
              label: l10n.analysis_fieldRisk,
              content: riskSummary,
              emphasis:
                  normalizeRiskLevel(ingredient.riskLevel) != 'normal' &&
                  normalizeRiskLevel(ingredient.riskLevel) != 'safe',
            ),
          ],
          if (advice != null) ...[
            const SizedBox(height: 10),
            _buildIngredientField(
              label: l10n.analysis_fieldAdvice,
              content: advice,
              emphasis: true,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildLegacyMarkdownView(String markdown) {
    final widgets = <Widget>[];

    for (final raw in markdown.split('\n')) {
      final line = raw.trimRight();
      if (line.trim().isEmpty) {
        continue;
      }

      if (line.startsWith('### ')) {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(top: 10, bottom: 4),
            child: Text(
              line.substring(4),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111827),
              ),
            ),
          ),
        );
        continue;
      }

      if (line.startsWith('## ')) {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(top: 12, bottom: 6),
            child: Text(
              line.substring(3),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Color(0xFF14532D),
              ),
            ),
          ),
        );
        continue;
      }

      if (line.startsWith('- ')) {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 5,
                  height: 5,
                  margin: const EdgeInsets.only(top: 6),
                  decoration: const BoxDecoration(
                    color: Color(0xFF9CA3AF),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    line.substring(2),
                    style: const TextStyle(
                      fontSize: 12.5,
                      height: 1.6,
                      color: Color(0xFF374151),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
        continue;
      }

      widgets.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Text(
            line,
            style: const TextStyle(
              fontSize: 12.5,
              height: 1.6,
              color: Color(0xFF374151),
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widgets,
    );
  }

  Widget _buildIngredientsCard() {
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFDEE9E0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.analysis_ingredientSection,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF111827),
                  ),
                ),
              ),
              if (_ingredients.length > 3)
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      _showAllIngredients = !_showAllIngredients;
                    });
                  },
                  icon: Icon(
                    _showAllIngredients
                        ? Icons.unfold_less_rounded
                        : Icons.unfold_more_rounded,
                  ),
                  label: Text(
                    _showAllIngredients
                        ? l10n.analysis_collapseAll
                        : l10n.analysis_expandAll,
                  ),
                ),
            ],
          ),
          _buildAdditiveSummary(),
          const SizedBox(height: 10),
          if (_ingredients.isEmpty &&
              (_result?.rawMarkdown.isNotEmpty ?? false))
            _buildLegacyMarkdownView(_result!.rawMarkdown)
          else if (_ingredients.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF7FAF7),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFE1ECE3)),
              ),
              child: Text(
                _isStreaming
                    ? l10n.analysis_streamGenerating
                    : l10n.analysis_noDetails,
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.6,
                  color: Color(0xFF4B5563),
                ),
              ),
            )
          else
            ...List.generate(
              _visibleIngredients.length,
              (index) =>
                  _buildIngredientItem(_visibleIngredients[index], index),
            ),
          if (_ingredients.length > 3 && !_showAllIngredients)
            Text(
              l10n.analysis_itemsRemaining(_ingredients.length - 3),
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF6B7280),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildScoreBreakdownCard() {
    if (_scoreBreakdown.isEmpty) {
      return const SizedBox.shrink();
    }

    final l10n = AppLocalizations.of(context);

    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFDEE9E0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.analysis_scoreBasis,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 10),
          for (final item in _scoreBreakdown)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      scoreBasisLabel(l10n, item.code) +
                          (item.detail.isNotEmpty ? ' (${item.detail})' : ''),
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF374151),
                      ),
                    ),
                  ),
                  Text(
                    item.delta.toStringAsFixed(1),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFC73535),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAdviceCard() {
    final l10n = AppLocalizations.of(context);
    final hasRecommendations = _recommendations.trim().isNotEmpty;
    if (!hasRecommendations && _warnings.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: AppSpacing.gap),
      padding: const EdgeInsets.all(14),
      decoration: AppDecorations.card(radius: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                _personalized
                    ? Icons.favorite_rounded
                    : Icons.lightbulb_outline_rounded,
                color: AppColors.primary,
                size: 19,
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  _personalized
                      ? l10n.analysis_personalizedAdvice
                      : hasRecommendations
                      ? l10n.analysis_recommendations
                      : l10n.analysis_warnings,
                  style: AppText.sectionTitle.copyWith(fontSize: 16),
                ),
              ),
            ],
          ),
          for (final warning in _warnings)
            Container(
              margin: const EdgeInsets.only(top: 8),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF5E6),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.warning_amber_rounded,
                    size: 18,
                    color: Color(0xFF995309),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      warning,
                      style: const TextStyle(
                        fontSize: 13,
                        height: 1.5,
                        color: Color(0xFF844609),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          if (hasRecommendations) ...[
            const SizedBox(height: 8),
            Text(
              _recommendations.trim(),
              style: const TextStyle(
                fontSize: 14,
                height: 1.6,
                color: AppColors.ink,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDisclaimer() {
    final l10n = AppLocalizations.of(context);

    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.info_outline,
                size: 14,
                color: Color(0xFF9CA3AF),
              ),
              const SizedBox(width: 6),
              Text(
                l10n.analysis_disclaimer,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF9CA3AF),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            l10n.analysis_disclaimerContent,
            style: const TextStyle(
              fontSize: 11,
              height: 1.7,
              color: AppColors.inkSoft,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final showError = _errorCode != null && _result == null;

    return Scaffold(
      backgroundColor: AppColors.pageBg,
      appBar: AppBar(
        title: Text(l10n.analysis_resultTitle),
        backgroundColor: const Color(0xFFF8FBF8),
        foregroundColor: const Color(0xFF163020),
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      body: Column(
        children: [
          if (_isStreaming)
            const LinearProgressIndicator(
              minHeight: 2,
              color: Color(0xFF2F7D32),
            ),
          Expanded(
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: AppSpacing.pagePadding,
              children: [
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1180),
                    child: Column(
                      children: [
                        if (showError) ...[
                          if (widget.isGuest &&
                              _errorCode == GuestTrial.usedCode)
                            const GuestTrialBanner(used: true)
                          else
                            _buildErrorCard(),
                          const SizedBox(height: 12),
                        ],
                        if (!showError) ...[
                          _buildSummaryHero(),
                          if (widget.isGuest && _result != null) ...[
                            const SizedBox(height: AppSpacing.gap),
                            const GuestTrialBanner(used: true),
                          ],
                          if (_isStreaming && _foodName.isNotEmpty)
                            _buildStreamingNotice(),
                          if (!_isStreaming || _ingredients.isNotEmpty) ...[
                            const SizedBox(height: AppSpacing.gap),
                            _buildIngredientsCard(),
                          ],
                          _buildScoreBreakdownCard(),
                        ],
                        _buildDisclaimer(),
                        if (!showError && !widget.isGuest) _buildMintCardCta(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
