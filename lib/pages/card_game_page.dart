import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../l10n/strings.dart';
import '../models/card_game_models.dart';
import '../services/auth_service.dart';
import '../services/backend_api_service.dart'
    show ApiException, UnauthorizedException;
import '../services/card_game_service.dart';
import '../theme/app_style.dart';
import '../utils/card_labels.dart';
import '../widgets/detective_card.dart';
import '../widgets/login_prompt.dart';
import 'login_page.dart';

class CardGamePage extends StatefulWidget {
  const CardGamePage({super.key, this.service});

  final CardGameService? service;

  @override
  State<CardGamePage> createState() => CardGamePageState();
}

class CardGamePageState extends State<CardGamePage>
    with SingleTickerProviderStateMixin {
  late final CardGameService _service = widget.service ?? CardGameService();
  late final TabController _tabs;
  StreamSubscription<bool>? _authSubscription;

  bool _loading = true;
  bool _needLogin = false;
  Object? _error;
  CardProfile? _profile;
  List<GameCard> _cards = const [];
  List<MarketListingData> _market = const [];
  List<DuelRecordData> _duels = const [];
  int _duelsUsed = 0;
  int _analysesUsed = 0;
  int _analysesLimit = 3;

  Set<String> get _listedCardIds =>
      _market.where((item) => item.isMine).map((item) => item.cardId).toSet();

  List<GameCard> get _battleCards =>
      _cards.where((card) => card.canChallenge).toList();

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 3, vsync: this);
    _tabs.addListener(_handleTabChange);
    // 本页随首页一起构建，可能在未登录时就已加载失败；登录状态变化后要重新请求，
    // 否则会一直停在「需要登录」的空态。
    _authSubscription = AuthService().authStateChanges.listen(
      _handleAuthChange,
    );
    _load();
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    _tabs.removeListener(_handleTabChange);
    _tabs.dispose();
    super.dispose();
  }

  void _handleAuthChange(bool signedIn) {
    if (!mounted) return;
    if (signedIn) {
      _load();
      return;
    }
    setState(() {
      _loading = false;
      _needLogin = true;
      _error = null;
      _profile = null;
      _cards = const [];
      _market = const [];
      _duels = const [];
    });
  }

  /// 切到对决标签时调用：静默刷新，避免整页闪烁。
  Future<void> refresh() async {
    if (_needLogin && !AuthService().isSignedIn) return;
    await _load(silent: true);
  }

  void _handleTabChange() {
    if (_tabs.index == 2 && _duels.any((duel) => !duel.seen)) {
      _service
          .markDuelsSeen()
          .then((_) {
            if (!mounted) return;
            setState(() {
              _duels = [
                for (final duel in _duels)
                  if (duel.seen) duel else duel.copyWith(seen: true),
              ];
            });
          })
          .catchError((_) {});
    }
  }

  Future<void> _load({bool silent = false}) async {
    if (!_service.isSignedIn) {
      _handleAuthChange(false);
      return;
    }
    if (!silent) {
      setState(() {
        _loading = true;
        _error = null;
        _needLogin = false;
      });
    }

    try {
      final results = await Future.wait<dynamic>([
        _service.fetchOverview(),
        _service.fetchMarket(),
        _service.fetchDuels(),
        _service.fetchPoints(),
      ]);
      if (!mounted || !_service.isSignedIn) return;
      final overview = results[0] as CardOverview;
      final points = results[3] as PointsStatus;
      setState(() {
        _needLogin = false;
        _profile = overview.profile;
        _cards = overview.cards;
        _market = results[1] as List<MarketListingData>;
        _duels = results[2] as List<DuelRecordData>;
        _duelsUsed = points.duelsUsed;
        _analysesUsed = points.analysesUsed;
        _analysesLimit = points.analysesLimit;
        _loading = false;
        _error = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = error;
        _needLogin = error is UnauthorizedException;
      });
    }
  }

  String _friendlyError(Object error) {
    if (error is UnauthorizedException) {
      return context.strings.error_sessionExpired;
    }
    if (error is ApiException) {
      return _friendlyCode(error.code, error.data);
    }
    return context.strings.common_loadFailed;
  }

  String _friendlyCode(String code, [Map<String, dynamic>? data]) {
    switch (code) {
      case 'card_already_minted':
        return context.strings.duel_alreadyMinted;
      case 'card_not_verified':
        return context.strings.duel_unverifiedError;
      case 'market_slots_full':
        return context.strings.duel_full;
      case 'card_already_listed':
        return context.strings.duel_alreadyListed;
      case 'card_already_used':
        return context.strings.duel_usedError;
      case 'card_defense_exhausted':
        return context.strings.duel_defendedError;
      case 'daily_duel_limit':
        return context.strings.duel_limit;
      case 'cannot_challenge_self':
        return context.strings.duel_own;
      case 'insufficient_points':
        final cost = data?['cost'];
        return cost == null
            ? context.strings.duel_insufficient
            : '${context.strings.duel_insufficient} · ${context.strings.duel_price(cost)}';
      case 'upgrade_max_level':
        return context.strings.duel_maxError;
      case 'listing_closed':
      case 'listing_full':
        return context.strings.duel_closed;
      case 'card_ingredients_missing':
        return context.strings.duel_missing;
      default:
        return context.strings.common_failed;
    }
  }

  void _toast(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _navigateToLogin() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const LoginPage()));
  }

  @override
  Widget build(BuildContext context) {
    if (_needLogin || !_service.isSignedIn) {
      final l10n = AppLocalizations.of(context);
      return Scaffold(
        backgroundColor: AppColors.pageBg,
        body: LoginPrompt(
          icon: Icons.style_rounded,
          title: l10n.duel_loginPrompt,
          description: l10n.duel_loginDesc,
          onLogin: _navigateToLogin,
        ),
      );
    }
    return Scaffold(
      backgroundColor: AppColors.pageBg,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1080),
          child: Column(
            children: [
              _buildHeader(),
              if (_error != null) _buildErrorBanner(),
              _buildTabBar(),
              Expanded(
                child: _loading && _profile == null
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      )
                    : TabBarView(
                        controller: _tabs,
                        children: [
                          _buildCardsTab(),
                          _buildMarketTab(),
                          _buildDuelsTab(),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    final profile = _profile;
    if (profile == null) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.all(16),
      decoration: AppDecorations.panel(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        const Icon(
                          Icons.toll_rounded,
                          color: AppColors.accent,
                          size: 19,
                        ),
                        Text(
                          context.strings.duel_points,
                          style: AppText.sectionTitle.copyWith(
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          '${profile.points}',
                          style: AppText.pageTitle.copyWith(
                            fontSize: 22,
                            color: AppColors.accent,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      context.strings.duel_record(
                        profile.draws,
                        profile.losses,
                        profile.wins,
                      ),
                      style: AppText.panelBody,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              FilledButton.icon(
                onPressed: _openUpgradeSheet,
                icon: const Icon(Icons.redeem_rounded, size: 16),
                label: Text(context.strings.duel_redeem),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  foregroundColor: AppColors.ink,
                  padding: const EdgeInsets.symmetric(horizontal: 13),
                  textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gap),
          Row(
            children: [
              _limitChip(
                context.strings.duel_analyses,
                '$_analysesUsed / $_analysesLimit',
              ),
              const SizedBox(width: 8),
              _limitChip(
                context.strings.duel_today,
                '$_duelsUsed / ${profile.limits.duelsPerDay}',
              ),
              const SizedBox(width: 8),
              _limitChip(
                context.strings.duel_slots,
                '${_listedCardIds.length} / ${profile.limits.marketSlots}',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _limitChip(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 7),
        decoration: AppDecorations.ghost(radius: 10),
        child: Column(
          children: [
            Text(label, style: AppText.panelBody.copyWith(fontSize: 11)),
            const SizedBox(height: 2),
            Text(
              value,
              style: AppText.sectionTitle.copyWith(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 0),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.amberSoft,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.accentSoft),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, size: 16, color: AppColors.amber),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              _friendlyError(_error!),
              style: const TextStyle(fontSize: 11, color: AppColors.amber),
            ),
          ),
          TextButton(
            onPressed: () => _load(),
            child: Text(
              context.strings.common_retry,
              style: TextStyle(fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    final unseen = _duels.where((duel) => !duel.seen).length;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      padding: const EdgeInsets.all(4),
      decoration: AppDecorations.card(radius: 16),
      child: TabBar(
        controller: _tabs,
        labelColor: AppColors.ink,
        unselectedLabelColor: AppColors.inkSoft,
        labelPadding: const EdgeInsets.symmetric(horizontal: 2),
        indicator: BoxDecoration(
          color: AppColors.accent,
          borderRadius: BorderRadius.circular(12),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        splashBorderRadius: BorderRadius.circular(12),
        labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
        tabs: [
          Tab(
            height: 40,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text('${context.strings.duel_cards} ${_cards.length}'),
            ),
          ),
          Tab(
            height: 40,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                '${context.strings.duel_market} ${_market.where((item) => !item.isMine).length}',
              ),
            ),
          ),
          Tab(
            height: 40,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(context.strings.duel_reports),
                  ),
                ),
                if (unseen > 0) ...[
                  const SizedBox(width: 4),
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: AppColors.danger,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardsTab() {
    return RefreshIndicator(
      onRefresh: () => _load(silent: true),
      color: AppColors.primary,
      child: _cards.isEmpty
          ? ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              children: [
                const SizedBox(height: 8),
                _emptyState(
                  icon: Icons.style_outlined,
                  title: context.strings.duel_empty,
                  subtitle: context.strings.duel_emptyHint,
                ),
              ],
            )
          : GridView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 230,
                mainAxisSpacing: AppSpacing.gap,
                crossAxisSpacing: AppSpacing.gap,
                childAspectRatio: 0.65,
              ),
              itemCount: _cards.length,
              itemBuilder: (context, index) {
                final card = _cards[index];
                final listed = _listedCardIds.contains(card.id);
                return Column(
                  children: [
                    Expanded(
                      child: DetectiveCard.face(
                        card,
                        compact: true,
                        onTap: () => _openCardDetail(card),
                      ),
                    ),
                    const SizedBox(height: 6),
                    SizedBox(
                      width: double.infinity,
                      height: 40,
                      child: FilledButton.tonal(
                        onPressed: listed || !card.canList
                            ? null
                            : () => _confirmList(card),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primarySoft,
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          foregroundColor: AppColors.primary,
                          disabledBackgroundColor: AppColors.surfaceMuted,
                          disabledForegroundColor: AppColors.inkFaint,
                          textStyle: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        child: Text(
                          listed
                              ? context.strings.duel_listed
                              : !card.isVerified
                              ? context.strings.duel_unverified
                              : card.defendedCount > 0
                              ? context.strings.duel_challenged
                              : context.strings.duel_list,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
    );
  }

  Widget _buildMarketTab() {
    final mine = _market.where((item) => item.isMine).toList();
    final others = _market.where((item) => !item.isMine).toList();

    return RefreshIndicator(
      onRefresh: () => _load(silent: true),
      color: AppColors.primary,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          if (mine.isNotEmpty) ...[
            _sectionTitle(
              context.strings.duel_listings,
              context.strings.duel_keep,
            ),
            for (final listing in mine) _listingRow(listing),
            const SizedBox(height: 10),
          ],
          _sectionTitle(
            context.strings.duel_market,
            context.strings.duel_flipHint,
          ),
          if (others.isEmpty)
            _emptyState(
              icon: Icons.storefront_outlined,
              title: context.strings.duel_marketEmpty,
              subtitle: context.strings.duel_wait,
            )
          else
            for (final listing in others) _listingRow(listing),
        ],
      ),
    );
  }

  Widget _listingRow(MarketListingData listing) {
    final canChallenge = _battleCards.isNotEmpty;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: AppDecorations.card(),
      child: Row(
        children: [
          SizedBox(
            width: 82,
            height: 118,
            child: DetectiveCard.back(listing.cardBack, compact: true),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 6,
                  runSpacing: 2,
                  children: [
                    Text(
                      context.strings.cardRarity(listing.rarity),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: rarityColor(listing.rarity),
                      ),
                    ),
                    Text(
                      context.strings.duel_challenges(
                        '${listing.challengeCount}/${listing.maxChallenges}',
                      ),
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.inkSoft,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  '${context.strings.cardCategory(listing.cardBack.category)} ${listing.cardBack.cardNo}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  context.strings.duel_counts(
                    listing.cardBack.additiveCount,
                    listing.cardBack.ingredientCount,
                  ),
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.inkSoft,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  context.strings.cardClue(listing.cardBack.hint),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.inkSoft,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  listing.isMine
                      ? context.strings.duel_yours
                      : context.strings.cardOwner(listing.ownerLabel),
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.inkSoft,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (listing.isMine)
            OutlinedButton(
              onPressed: () => _cancelListing(listing),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.danger,
                side: const BorderSide(color: AppColors.dangerLine),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                minimumSize: const Size(0, 34),
                textStyle: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(fontSize: 11),
              ),
              child: Text(context.strings.duel_withdraw),
            )
          else
            FilledButton(
              onPressed: canChallenge ? () => _openChallenge(listing) : null,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                minimumSize: const Size(0, 34),
                textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
              child: Text(context.strings.duel_challenge),
            ),
        ],
      ),
    );
  }

  Widget _buildDuelsTab() {
    return RefreshIndicator(
      onRefresh: () => _load(silent: true),
      color: AppColors.primary,
      child: _duels.isEmpty
          ? ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              children: [
                const SizedBox(height: 8),
                _emptyState(
                  icon: Icons.sports_martial_arts_outlined,
                  title: context.strings.duel_noResults,
                  subtitle: context.strings.duel_start,
                ),
              ],
            )
          : ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              itemCount: _duels.length,
              itemBuilder: (context, index) => _duelRow(_duels[index]),
            ),
    );
  }

  Widget _duelRow(DuelRecordData duel) {
    final isDraw = duel.outcome == 'draw';
    final isWin = !isDraw && duel.outcome == duel.myRole;
    final statusColor = isDraw
        ? AppColors.inkSoft
        : isWin
        ? AppColors.primary
        : AppColors.danger;
    final statusText = isDraw
        ? context.strings.duel_drawShort
        : isWin
        ? context.strings.duel_win
        : context.strings.duel_loss;

    return GestureDetector(
      onTap: () => _showDuelResult(duel),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: AppDecorations.card(
          color: duel.seen ? Colors.white : AppColors.primaryPale,
        ),
        child: Column(
          children: [
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 6,
              runSpacing: 4,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    statusText,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: statusColor,
                    ),
                  ),
                ),

                Text(
                  context.strings.dimension(duel.dimension),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),

                Text(
                  duel.myRole == 'challenger'
                      ? context.strings.duel_attacked
                      : context.strings.duel_defended,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.inkSoft,
                  ),
                ),

                if (!duel.seen)
                  Container(
                    width: 6,
                    height: 6,
                    margin: const EdgeInsets.only(right: 6),
                    decoration: const BoxDecoration(
                      color: AppColors.danger,
                      shape: BoxShape.circle,
                    ),
                  ),
                Text(
                  _formatTime(duel.createdAt),
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.inkSoft,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: AspectRatio(
                    aspectRatio: 0.9,
                    child: DetectiveCard.faceData(
                      duel.challengerCard,
                      compact: true,
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    'VS',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: AppColors.inkSoft,
                    ),
                  ),
                ),
                Expanded(
                  child: AspectRatio(
                    aspectRatio: 0.9,
                    child: DetectiveCard.faceData(
                      duel.defenderCard,
                      compact: true,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    duel.dimension == 'health'
                        ? '${context.strings.duel_health} ${duel.challengerCard.healthValue.toStringAsFixed(1)} ↔ ${duel.defenderCard.healthValue.toStringAsFixed(1)}'
                        : '${context.strings.duel_harm} ${duel.challengerCard.harmValue.toStringAsFixed(1)} ↔ ${duel.defenderCard.harmValue.toStringAsFixed(1)}',
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.inkSoft,
                    ),
                  ),
                ),
                Text(
                  context.strings.duel_earned(duel.myPoints),
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.amber,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmList(GameCard card) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.strings.duel_listQuestion),
        content: Text(
          context.strings.duel_listConfirm(
            '${context.strings.cardCategory(card.category)} ${card.cardNo}',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.strings.common_cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(context.strings.duel_publish),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      await _service.listCard(card.id);
      if (!mounted) return;
      _toast(context.strings.duel_waiting);
      await _load(silent: true);
    } catch (error) {
      if (!mounted) return;
      if (error is UnauthorizedException) {
        _navigateToLogin();
        return;
      }
      _toast(
        error is ApiException
            ? _friendlyCode(error.code, error.data)
            : context.strings.duel_listFailed,
      );
    }
  }

  Future<void> _cancelListing(MarketListingData listing) async {
    try {
      await _service.cancelListing(listing.id);
      if (!mounted) return;
      _toast(context.strings.duel_withdrawn);
      await _load(silent: true);
    } catch (error) {
      if (!mounted) return;
      if (error is UnauthorizedException) {
        _navigateToLogin();
        return;
      }
      _toast(
        error is ApiException
            ? _friendlyCode(error.code, error.data)
            : context.strings.duel_withdrawFailed,
      );
    }
  }

  Future<void> _openChallenge(MarketListingData listing) async {
    if (_battleCards.isEmpty) {
      _toast(context.strings.duel_noVerified);
      return;
    }

    final selection = await showModalBottomSheet<_ChallengeSelection>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) =>
          _ChallengeSheet(listing: listing, cards: _battleCards),
    );
    if (selection == null) return;

    try {
      final duel = await _service.challenge(
        listingId: listing.id,
        cardId: selection.card.id,
        dimension: selection.dimension,
      );
      if (!mounted) return;
      await _showDuelResult(duel);
      await _load(silent: true);
    } catch (error) {
      if (!mounted) return;
      if (error is UnauthorizedException) {
        _navigateToLogin();
        return;
      }
      _toast(
        error is ApiException
            ? _friendlyCode(error.code, error.data)
            : context.strings.duel_failed,
      );
    }
  }

  Future<void> _showDuelResult(DuelRecordData duel) {
    return showDialog<void>(
      context: context,
      builder: (context) => _DuelResultDialog(duel: duel),
    );
  }

  Future<void> _openUpgradeSheet() async {
    final profile = _profile;
    if (profile == null) return;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) =>
          _UpgradeSheet(initialProfile: profile, service: _service),
    );
    await _load(silent: true);
  }

  void _openCardDetail(GameCard card) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _CardDetailSheet(card: card),
    );
  }

  Widget _sectionTitle(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 11, color: AppColors.inkSoft),
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyState({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 28),
      decoration: AppDecorations.card(),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: const BoxDecoration(
              color: AppColors.primaryPale,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 30, color: AppColors.primary),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 6),
          Text(subtitle, textAlign: TextAlign.center, style: AppText.body),
        ],
      ),
    );
  }

  String _formatTime(DateTime? time) {
    if (time == null) return '';
    final local = time.toLocal();
    return '${MaterialLocalizations.of(context).formatShortDate(local)} ${TimeOfDay.fromDateTime(local).format(context)}';
  }
}

class _ChallengeSelection {
  final GameCard card;
  final String dimension;

  const _ChallengeSelection({required this.card, required this.dimension});
}

class _ChallengeSheet extends StatefulWidget {
  final MarketListingData listing;
  final List<GameCard> cards;

  const _ChallengeSheet({required this.listing, required this.cards});

  @override
  State<_ChallengeSheet> createState() => _ChallengeSheetState();
}

class _ChallengeSheetState extends State<_ChallengeSheet> {
  int _index = 0;
  String _dimension = 'health';

  @override
  Widget build(BuildContext context) {
    final selectedCard = widget.cards[_index];
    final maxHeight = MediaQuery.of(context).size.height * 0.86;

    return Container(
      constraints: BoxConstraints(maxHeight: maxHeight),
      decoration: const BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.line,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  SizedBox(
                    width: 62,
                    height: 90,
                    child: DetectiveCard.back(
                      widget.listing.cardBack,
                      compact: true,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.strings.duel_flip,
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: AppColors.ink,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${context.strings.duel_opponent} · ${context.strings.cardCategory(widget.listing.cardBack.category)} '
                          '${widget.listing.cardBack.cardNo} · '
                          '${context.strings.cardOwner(widget.listing.ownerLabel)}',
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.inkSoft,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          context.strings.cardClue(
                            widget.listing.cardBack.hint,
                          ),
                          style: const TextStyle(
                            fontSize: 10,
                            color: AppColors.inkSoft,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                context.strings.duel_select,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 162,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: widget.cards.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final selected = index == _index;
                    return GestureDetector(
                      onTap: () => setState(() => _index = index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: selected
                                ? AppColors.primary
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        child: SizedBox(
                          width: 104,
                          child: DetectiveCard.face(
                            widget.cards[index],
                            compact: true,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Text(
                context.strings.duel_dimension,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: _dimensionOption(
                      value: 'health',
                      title: context.strings.duel_healthMode,
                      description: context.strings.duel_higherHealth,
                      myValue:
                          '${context.strings.duel_mine} ${selectedCard.healthValue.toStringAsFixed(1)}',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _dimensionOption(
                      value: 'harm',
                      title: context.strings.duel_harmMode,
                      description: context.strings.duel_higherHarm,
                      myValue:
                          '${context.strings.duel_mine} ${selectedCard.harmValue.toStringAsFixed(1)}',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    Navigator.of(context).pop(
                      _ChallengeSelection(
                        card: selectedCard,
                        dimension: _dimension,
                      ),
                    );
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  child: Text(context.strings.duel_play),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                context.strings.duel_rules,

                style: TextStyle(fontSize: 11, color: AppColors.inkSoft),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dimensionOption({
    required String value,
    required String title,
    required String description,
    required String myValue,
  }) {
    final selected = _dimension == value;
    return GestureDetector(
      onTap: () => setState(() => _dimension = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryPale : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.line,
            width: selected ? 1.4 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                    ),
                  ),
                ),
                Icon(
                  selected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_off,
                  size: 16,
                  color: selected ? AppColors.primary : AppColors.inkFaint,
                ),
              ],
            ),
            const SizedBox(height: 3),
            Text(
              description,
              style: const TextStyle(fontSize: 11, color: AppColors.inkSoft),
            ),
            const SizedBox(height: 6),
            Text(
              myValue,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DuelResultDialog extends StatelessWidget {
  final DuelRecordData duel;

  const _DuelResultDialog({required this.duel});

  @override
  Widget build(BuildContext context) {
    final isDraw = duel.outcome == 'draw';
    final isWin = !isDraw && duel.outcome == duel.myRole;
    final isChallenger = duel.myRole == 'challenger';
    final title = isDraw
        ? context.strings.duel_draw
        : isWin
        ? (isChallenger
              ? context.strings.duel_attackWin
              : context.strings.duel_defenseWin)
        : (isChallenger
              ? context.strings.duel_attackLoss
              : context.strings.duel_defenseLoss);
    final color = isDraw
        ? AppColors.inkSoft
        : isWin
        ? AppColors.primary
        : AppColors.danger;
    final challengerValue = duel.dimension == 'health'
        ? duel.challengerCard.healthValue
        : duel.challengerCard.harmValue;
    final defenderValue = duel.dimension == 'health'
        ? duel.defenderCard.healthValue
        : duel.defenderCard.harmValue;

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      backgroundColor: Colors.white,
      constraints: const BoxConstraints(maxWidth: 460),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '${context.strings.home_duels} · ${context.strings.dimension(duel.dimension)}',
              style: const TextStyle(fontSize: 11, color: AppColors.inkSoft),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: Text(
                    isChallenger
                        ? context.strings.duel_youAttack
                        : context.strings.duel_theyAttack,
                    textAlign: TextAlign.center,
                    style: AppText.body,
                  ),
                ),
                Expanded(
                  child: Text(
                    isChallenger
                        ? context.strings.duel_theyDefend
                        : context.strings.duel_youDefend,
                    textAlign: TextAlign.center,
                    style: AppText.body,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: AspectRatio(
                    aspectRatio: 0.74,
                    child: DetectiveCard.faceData(
                      duel.challengerCard,
                      compact: true,
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6),
                  child: Text(
                    'VS',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: AppColors.inkSoft,
                    ),
                  ),
                ),
                Expanded(
                  child: AspectRatio(
                    aspectRatio: 0.74,
                    child: DetectiveCard.faceData(
                      duel.defenderCard,
                      compact: true,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '${duel.dimension == 'health' ? context.strings.duel_health : context.strings.duel_harm} '
              '${challengerValue.toStringAsFixed(1)} ↔ '
              '${defenderValue.toStringAsFixed(1)}',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              context.strings.duel_earned(duel.myPoints),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: AppColors.amber,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              context.strings.duel_fixed,
              style: TextStyle(fontSize: 11, color: AppColors.inkSoft),
            ),
            const SizedBox(height: 6),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(context.strings.profile_ok),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _UpgradeSheet extends StatefulWidget {
  final CardProfile initialProfile;
  final CardGameService service;

  const _UpgradeSheet({required this.initialProfile, required this.service});

  @override
  State<_UpgradeSheet> createState() => _UpgradeSheetState();
}

class _UpgradeSheetState extends State<_UpgradeSheet> {
  late CardProfile _profile = widget.initialProfile;
  String? _busyKind;

  Future<void> _upgrade(UpgradeOffer offer) async {
    final cost = offer.nextCost;
    if (cost == null || _busyKind != null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          context.strings.duel_redeemTitle(context.strings.offerTitle(offer)),
        ),
        content: Text(
          '${context.strings.duel_price(cost)} · ${context.strings.offerDetails(offer)}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.strings.common_cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(context.strings.duel_accept),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() => _busyKind = offer.kind);
    try {
      final updated = await widget.service.upgrade(offer.kind);
      if (!mounted) return;
      setState(() {
        _profile = updated;
        _busyKind = null;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.strings.duel_redeemed(context.strings.offerTitle(offer)),
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _busyKind = null);
      final message = error is ApiException
          ? _upgradeError(error)
          : context.strings.duel_redeemFailed;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  String _upgradeError(ApiException error) {
    if (error.code == 'insufficient_points') {
      return context.strings.duel_earnMore;
    }
    if (error.code == 'upgrade_max_level') {
      return context.strings.duel_maxError;
    }
    return context.strings.duel_redeemFailed;
  }

  @override
  Widget build(BuildContext context) {
    final maxHeight = MediaQuery.of(context).size.height * 0.8;

    return Container(
      constraints: BoxConstraints(maxHeight: maxHeight),
      decoration: const BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.line,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      context.strings.duel_redeem,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.toll_rounded,
                    size: 16,
                    color: AppColors.amber,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${_profile.points}',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                context.strings.duel_expires,
                style: TextStyle(fontSize: 11, color: AppColors.inkSoft),
              ),
              const SizedBox(height: 14),
              for (final offer in _profile.upgrades) ...[
                Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.line),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              runSpacing: 4,
                              children: [
                                Text(
                                  context.strings.offerTitle(offer),
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.ink,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 1,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryPale,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    offer.daily
                                        ? '${context.strings.history_today} +${offer.level}'
                                        : 'Lv.${offer.level}',
                                    style: const TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 3),
                            Text(
                              context.strings.offerDetails(offer),
                              style: const TextStyle(
                                fontSize: 10,
                                color: AppColors.inkSoft,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      SizedBox(
                        height: 34,
                        child: FilledButton(
                          onPressed: offer.isMaxed || _busyKind != null
                              ? null
                              : () => _upgrade(offer),
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            textStyle: Theme.of(context).textTheme.labelLarge
                                ?.copyWith(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          child: Text(
                            offer.isMaxed
                                ? context.strings.duel_max
                                : _busyKind == offer.kind
                                ? context.strings.duel_pending
                                : context.strings.duel_price(offer.nextCost!),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _CardDetailSheet extends StatelessWidget {
  final GameCard card;

  const _CardDetailSheet({required this.card});

  @override
  Widget build(BuildContext context) {
    final ingredients = card.face.ingredients;
    final maxHeight = MediaQuery.of(context).size.height * 0.86;

    return Container(
      constraints: BoxConstraints(maxHeight: maxHeight),
      decoration: const BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.line,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: AspectRatio(
                      aspectRatio: 0.68,
                      child: DetectiveCard.face(card),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.strings.cardRarity(card.rarity),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: rarityColor(card.rarity),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          context.strings.cardClue(card.face.highlight),
                          style: const TextStyle(
                            fontSize: 12,
                            height: 1.5,
                            color: AppColors.ink,
                          ),
                        ),
                        const SizedBox(height: 10),
                        _detailRow(
                          context.strings.duel_ingredientCount,
                          '${card.ingredientCount}',
                        ),
                        _detailRow(
                          context.strings.duel_additives,
                          '${card.additiveCount}',
                        ),
                        _detailRow(
                          context.strings.duel_highRisk,
                          '${card.highRiskCount}',
                        ),
                        _detailRow(
                          context.strings.duel_caution,
                          '${card.cautionCount}',
                        ),
                        _detailRow(
                          context.strings.duel_verification,
                          card.isVerified
                              ? context.strings.duel_verified
                              : context.strings.duel_collection,
                        ),
                        _detailRow(
                          context.strings.duel_attack,
                          card.usedAsChallenger
                              ? context.strings.duel_used
                              : context.strings.duel_available,
                        ),
                        _detailRow(
                          context.strings.duel_defense,
                          card.defendedCount > 0
                              ? context.strings.duel_challenged
                              : context.strings.duel_canList,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                context.strings.duel_ingredients,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 8),
              for (final ingredient in ingredients)
                Padding(
                  padding: const EdgeInsets.only(bottom: 7),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 7,
                        height: 7,
                        margin: const EdgeInsets.only(top: 4),
                        decoration: BoxDecoration(
                          color: riskColor(ingredient.riskLevel),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    ingredient.name,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.ink,
                                    ),
                                  ),
                                ),
                                if (ingredient.isAdditive) ...[
                                  const SizedBox(width: 5),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 4,
                                      vertical: 1,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.surfaceMuted,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      context.strings.duel_additives,
                                      style: TextStyle(
                                        fontSize: 8,
                                        color: AppColors.inkSoft,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            if (ingredient.role.isNotEmpty)
                              Text(
                                ingredient.role,
                                style: const TextStyle(
                                  fontSize: 9,
                                  color: AppColors.inkSoft,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 8),
              Text(
                context.strings.duel_frozen(
                  card.scoreVersion.isEmpty
                      ? context.strings.analysis_processingUnknown
                      : card.scoreVersion,
                ),

                style: const TextStyle(fontSize: 11, color: AppColors.inkSoft),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Flexible(
            child: Text(
              label,
              style: const TextStyle(fontSize: 11, color: AppColors.inkSoft),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.ink,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
