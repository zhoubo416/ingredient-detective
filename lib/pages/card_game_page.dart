import 'dart:async';

import 'package:flutter/material.dart';

import '../models/card_game_models.dart';
import '../services/auth_service.dart';
import '../services/backend_api_service.dart'
    show ApiException, UnauthorizedException;
import '../services/card_game_service.dart';
import '../widgets/detective_card.dart';
import 'login_page.dart';

const Color _ink = Color(0xFF163020);
const Color _muted = Color(0xFF5D7762);
const Color _pageBg = Color(0xFFF4F8F4);
const Color _line = Color(0xFFDEE9E0);
const Color _primary = Color(0xFF2F7D32);

class CardGamePage extends StatefulWidget {
  const CardGamePage({super.key});

  @override
  State<CardGamePage> createState() => CardGamePageState();
}

class CardGamePageState extends State<CardGamePage>
    with SingleTickerProviderStateMixin {
  final CardGameService _service = CardGameService();
  late final TabController _tabs;
  StreamSubscription<bool>? _authSubscription;

  bool _loading = true;
  bool _needLogin = false;
  String? _error;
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
      if (!mounted) return;
      final overview = results[0] as CardOverview;
      final points = results[3] as PointsStatus;
      setState(() {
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
        _error = _friendlyError(error);
        _needLogin = error is UnauthorizedException;
      });
    }
  }

  String _friendlyError(Object error) {
    if (error is UnauthorizedException) {
      return '登录已失效，请重新登录';
    }
    if (error is ApiException) {
      return _friendlyCode(error.code, error.data);
    }
    return '加载失败，请稍后重试';
  }

  String _friendlyCode(String code, [Map<String, dynamic>? data]) {
    switch (code) {
      case 'card_already_minted':
        return '这张分析已经铸成过卡牌了';
      case 'card_not_verified':
        return '手动输入的卡牌未验证，不能挂到市场';
      case 'market_slots_full':
        return '挂卡位已满，先撤回一张或升级市场扩张';
      case 'card_already_listed':
        return '这张卡已经在市场里了';
      case 'card_already_used':
        return '这张卡已经出战过了';
      case 'card_defense_exhausted':
        return '这张卡已经被挑战过一次，不能再挂';
      case 'daily_duel_limit':
        return '今日出战次数已用完，明天再来或升级出战强化';
      case 'cannot_challenge_self':
        return '不能挑战自己的卡';
      case 'insufficient_points':
        final cost = data?['cost'];
        return cost == null ? '积分不够' : '积分不够，还需要 $cost 分';
      case 'upgrade_max_level':
        return '这一项已经满级了';
      case 'listing_closed':
      case 'listing_full':
        return '这个挂单已经结束，换一张试试';
      case 'card_ingredients_missing':
        return '这张卡没有可用的配料数据';
      default:
        return '操作失败，请稍后再试';
    }
  }

  void _toast(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _navigateToLogin() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _pageBg,
      body: Column(
        children: [
          _buildHeader(),
          if (_error != null) _buildErrorBanner(),
          _buildTabBar(),
          Expanded(
            child: _loading && _profile == null
                ? const Center(
                    child: CircularProgressIndicator(color: _primary),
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
    );
  }

  Widget _buildHeader() {
    final profile = _profile;
    if (profile == null) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF153A25), Color(0xFF1F5236)],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A17301A),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '侦探积分',
                    style: TextStyle(fontSize: 11, color: Colors.white54),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      const Icon(
                        Icons.toll_rounded,
                        size: 20,
                        color: Color(0xFFFFC65C),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '${profile.points}',
                        style: const TextStyle(
                          fontSize: 26,
                          height: 1.05,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${profile.wins} 胜 · ${profile.losses} 负 · ${profile.draws} 平',
                    style: const TextStyle(fontSize: 10, color: Colors.white54),
                  ),
                ],
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  OutlinedButton.icon(
                    onPressed: _openUpgradeSheet,
                    icon: const Icon(Icons.arrow_upward_rounded, size: 15),
                    label: const Text('升级限额'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFFFD98A),
                      side: const BorderSide(color: Color(0x66FFD98A)),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      textStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '升级后立刻生效',
                    style: TextStyle(
                      fontSize: 9,
                      color: Colors.white.withValues(alpha: 0.38),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _limitChip('今日分析', '$_analysesUsed / $_analysesLimit'),
              const SizedBox(width: 8),
              _limitChip('今日出战', '$_duelsUsed / ${profile.limits.duelsPerDay}'),
              const SizedBox(width: 8),
              _limitChip(
                '挂卡位',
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
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 9, color: Colors.white54),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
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
        color: const Color(0xFFFFF4E5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFF0D7AE)),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, size: 16, color: Color(0xFF9A6B1F)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              _error!,
              style: const TextStyle(fontSize: 11, color: Color(0xFF7A5618)),
            ),
          ),
          if (_needLogin)
            TextButton(
              onPressed: _navigateToLogin,
              child: const Text('去登录', style: TextStyle(fontSize: 11)),
            )
          else
            TextButton(
              onPressed: () => _load(),
              child: const Text('重试', style: TextStyle(fontSize: 11)),
            ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    final unseen = _duels.where((duel) => !duel.seen).length;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 2, 16, 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _line),
      ),
      child: TabBar(
        controller: _tabs,
        labelColor: _primary,
        unselectedLabelColor: _muted,
        indicatorColor: _primary,
        indicatorSize: TabBarIndicatorSize.label,
        dividerColor: Colors.transparent,
        labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
        tabs: [
          Tab(text: '我的卡牌 ${_cards.length}'),
          Tab(text: '市场 ${_market.where((item) => !item.isMine).length}'),
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('战报'),
                if (unseen > 0) ...[
                  const SizedBox(width: 4),
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: Color(0xFFD64545),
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
      color: _primary,
      child: _cards.isEmpty
          ? ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                const SizedBox(height: 70),
                _emptyState(
                  icon: Icons.style_outlined,
                  title: '还没有卡牌',
                  subtitle: '分析一份配料表，就能把结果铸成一张卡。\n图片扫描的卡才能进入市场对决。',
                ),
              ],
            )
          : GridView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 230,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.58,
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
                      height: 34,
                      child: FilledButton.tonal(
                        onPressed: listed || !card.canList
                            ? null
                            : () => _confirmList(card),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFFDFF1E0),
                          foregroundColor: _primary,
                          disabledBackgroundColor: const Color(0xFFEDF1ED),
                          disabledForegroundColor: const Color(0xFF9AA69C),
                          textStyle: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        child: Text(
                          listed
                              ? '已挂市场'
                              : !card.isVerified
                              ? '未验证 · 仅收藏'
                              : card.defendedCount > 0
                              ? '已被挑战过'
                              : '挂到市场',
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
      color: _primary,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          if (mine.isNotEmpty) ...[
            _sectionTitle('我的挂单', '防守胜出会继续留在市场'),
            for (final listing in mine) _listingRow(listing),
            const SizedBox(height: 10),
          ],
          _sectionTitle('市场', '只看得到卡背，翻牌才知道胜负'),
          if (others.isEmpty)
            _emptyState(
              icon: Icons.storefront_outlined,
              title: '市场还是空的',
              subtitle: '把一张已验证卡挂上来，\n等别的侦探来挑战。',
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
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _line),
      ),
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
                Row(
                  children: [
                    Text(
                      rarityLabel(listing.rarity),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: rarityColor(listing.rarity),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${listing.challengeCount}/${listing.maxChallenges} 次挑战',
                      style: const TextStyle(fontSize: 9, color: _muted),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  '${listing.cardBack.category} ${listing.cardBack.cardNo}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: _ink,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '配料 ${listing.cardBack.ingredientCount} · 添加剂 ${listing.cardBack.additiveCount}',
                  style: const TextStyle(fontSize: 10, color: _muted),
                ),
                const SizedBox(height: 4),
                Text(
                  listing.cardBack.hint,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 10, color: _muted),
                ),
                const SizedBox(height: 4),
                Text(
                  listing.isMine ? '你的挂单' : listing.ownerLabel,
                  style: const TextStyle(fontSize: 9, color: Color(0xFF8A9A8D)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (listing.isMine)
            OutlinedButton(
              onPressed: () => _cancelListing(listing),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFFC73535),
                side: const BorderSide(color: Color(0xFFE6C5C5)),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                minimumSize: const Size(0, 34),
                textStyle: const TextStyle(fontSize: 11),
              ),
              child: const Text('撤单'),
            )
          else
            FilledButton(
              onPressed: canChallenge ? () => _openChallenge(listing) : null,
              style: FilledButton.styleFrom(
                backgroundColor: _primary,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                minimumSize: const Size(0, 34),
                textStyle: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
              child: const Text('挑战'),
            ),
        ],
      ),
    );
  }

  Widget _buildDuelsTab() {
    return RefreshIndicator(
      onRefresh: () => _load(silent: true),
      color: _primary,
      child: _duels.isEmpty
          ? ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                const SizedBox(height: 70),
                _emptyState(
                  icon: Icons.sports_martial_arts_outlined,
                  title: '还没有战报',
                  subtitle: '去市场挑一张卡背，\n选健康性或有害性翻牌。',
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
        ? const Color(0xFF8A9A8D)
        : isWin
        ? const Color(0xFF2F7D32)
        : const Color(0xFFC73535);
    final statusText = isDraw
        ? '平'
        : isWin
        ? '胜'
        : '负';

    return GestureDetector(
      onTap: () => _showDuelResult(duel),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: duel.seen ? _line : const Color(0xFFBFDCC2),
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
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
                const SizedBox(width: 8),
                Text(
                  dimensionLabel(duel.dimension),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: _ink,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  duel.myRole == 'challenger' ? '我发起' : '我防守',
                  style: const TextStyle(fontSize: 10, color: _muted),
                ),
                const Spacer(),
                if (!duel.seen)
                  Container(
                    width: 6,
                    height: 6,
                    margin: const EdgeInsets.only(right: 6),
                    decoration: const BoxDecoration(
                      color: Color(0xFFD64545),
                      shape: BoxShape.circle,
                    ),
                  ),
                Text(
                  _formatTime(duel.createdAt),
                  style: const TextStyle(fontSize: 9, color: Color(0xFF8A9A8D)),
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
                      color: Color(0xFF8A9A8D),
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
                Text(
                  duel.dimension == 'health'
                      ? '健康值 ${duel.challengerCard.healthValue.toStringAsFixed(1)} vs ${duel.defenderCard.healthValue.toStringAsFixed(1)}'
                      : '危害值 ${duel.challengerCard.harmValue.toStringAsFixed(1)} vs ${duel.defenderCard.harmValue.toStringAsFixed(1)}',
                  style: const TextStyle(fontSize: 10, color: _muted),
                ),
                const Spacer(),
                Text(
                  '+${duel.myPoints} 积分',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF9A6B1F),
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
        title: const Text('挂到市场？'),
        content: Text(
          '${card.category} ${card.cardNo} 会进入市场，其他侦探只能看到卡背。\n'
          '防守胜出会继续留在市场，输或平则下架；最多被挑战 3 次。',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('挂出'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      await _service.listCard(card.id);
      _toast('已挂到市场，等待挑战');
      await _load(silent: true);
    } catch (error) {
      if (error is UnauthorizedException) {
        _navigateToLogin();
        return;
      }
      _toast(
        error is ApiException
            ? _friendlyCode(error.code, error.data)
            : '挂卡失败，请稍后再试',
      );
    }
  }

  Future<void> _cancelListing(MarketListingData listing) async {
    try {
      await _service.cancelListing(listing.id);
      _toast('已撤回挂单');
      await _load(silent: true);
    } catch (error) {
      if (error is UnauthorizedException) {
        _navigateToLogin();
        return;
      }
      _toast(
        error is ApiException
            ? _friendlyCode(error.code, error.data)
            : '撤单失败，请稍后再试',
      );
    }
  }

  Future<void> _openChallenge(MarketListingData listing) async {
    if (_battleCards.isEmpty) {
      _toast('还没有可出战的已验证卡牌');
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
      if (error is UnauthorizedException) {
        _navigateToLogin();
        return;
      }
      _toast(
        error is ApiException
            ? _friendlyCode(error.code, error.data)
            : '挑战失败，请稍后再试',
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
              color: _ink,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 10, color: _muted),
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
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: const BoxDecoration(
              color: Color(0xFFE8F2E9),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 30, color: _primary),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: _ink,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, height: 1.5, color: _muted),
          ),
        ],
      ),
    );
  }

  static String _formatTime(DateTime? time) {
    if (time == null) return '';
    final local = time.toLocal();
    final minute = local.minute.toString().padLeft(2, '0');
    return '${local.month}-${local.day} ${local.hour}:$minute';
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
        color: Color(0xFFF7FAF7),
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
                    color: const Color(0xFFD5E0D6),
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
                        const Text(
                          '翻牌挑战',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: _ink,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '对手：${widget.listing.cardBack.category} '
                          '${widget.listing.cardBack.cardNo} · '
                          '${widget.listing.ownerLabel}',
                          style: const TextStyle(fontSize: 11, color: _muted),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.listing.cardBack.hint,
                          style: const TextStyle(
                            fontSize: 10,
                            color: Color(0xFF8A9A8D),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                '选择出战卡牌',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: _ink,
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
                            color: selected ? _primary : Colors.transparent,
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
              const Text(
                '选择挑战维度',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: _ink,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: _dimensionOption(
                      value: 'health',
                      title: '健康性',
                      description: '比健康值，高者胜',
                      myValue:
                          '我的 ${selectedCard.healthValue.toStringAsFixed(1)}',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _dimensionOption(
                      value: 'harm',
                      title: '有害性',
                      description: '比危害值，高者胜',
                      myValue:
                          '我的 ${selectedCard.harmValue.toStringAsFixed(1)}',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 46,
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
                    backgroundColor: _primary,
                    textStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  child: const Text('翻牌挑战 · 消耗 1 次出战'),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                '对方卡面在结算前不可见，结果由服务端判定。'
                '出战卡每张只能用一次；防守胜出的卡会继续留在市场。',
                style: TextStyle(fontSize: 10, color: Color(0xFF8A9A8D)),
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
          color: selected ? const Color(0xFFE8F2E9) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? _primary : _line,
            width: selected ? 1.4 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: _ink,
                  ),
                ),
                const Spacer(),
                Icon(
                  selected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_off,
                  size: 16,
                  color: selected ? _primary : const Color(0xFFB7C4B9),
                ),
              ],
            ),
            const SizedBox(height: 3),
            Text(
              description,
              style: const TextStyle(fontSize: 10, color: _muted),
            ),
            const SizedBox(height: 6),
            Text(
              myValue,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: _primary,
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
        ? '平局'
        : isWin
        ? (isChallenger ? '挑战成功' : '防守成功')
        : (isChallenger ? '翻牌失败' : '卡被攻破');
    final color = isDraw
        ? const Color(0xFF8A9A8D)
        : isWin
        ? const Color(0xFF2F7D32)
        : const Color(0xFFC73535);
    final myValue = duel.dimension == 'health'
        ? duel.challengerCard.healthValue
        : duel.challengerCard.harmValue;
    final otherValue = duel.dimension == 'health'
        ? duel.defenderCard.healthValue
        : duel.defenderCard.harmValue;

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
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
              '${dimensionLabel(duel.dimension)}对决',
              style: const TextStyle(fontSize: 11, color: _muted),
            ),
            const SizedBox(height: 14),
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
                      color: Color(0xFF8A9A8D),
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
              '${duel.dimension == 'health' ? '健康值' : '危害值'} '
              '${(isChallenger ? myValue : otherValue).toStringAsFixed(1)} vs '
              '${(isChallenger ? otherValue : myValue).toStringAsFixed(1)}',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: _ink,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '+${duel.myPoints} 积分',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: Color(0xFF9A6B1F),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              '双方数值在铸卡时冻结，结果由服务端判定。',
              style: TextStyle(fontSize: 9, color: Color(0xFF8A9A8D)),
            ),
            const SizedBox(height: 6),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('知道了'),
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
        title: Text('升级${offer.label}？'),
        content: Text('消耗 $cost 积分，${offer.description}。\n升级后立即生效，长期有效。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('升级'),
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
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('${offer.label} 已升级')));
    } catch (error) {
      if (!mounted) return;
      setState(() => _busyKind = null);
      final message = error is ApiException
          ? _upgradeError(error)
          : '升级失败，请稍后再试';
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  String _upgradeError(ApiException error) {
    if (error.code == 'insufficient_points') {
      return '积分不够，再赢几场对决吧';
    }
    if (error.code == 'upgrade_max_level') {
      return '这一项已经满级了';
    }
    return '升级失败，请稍后再试';
  }

  @override
  Widget build(BuildContext context) {
    final maxHeight = MediaQuery.of(context).size.height * 0.8;

    return Container(
      constraints: BoxConstraints(maxHeight: maxHeight),
      decoration: const BoxDecoration(
        color: Color(0xFFF7FAF7),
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
                    color: const Color(0xFFD5E0D6),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  const Text(
                    '升级限额',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: _ink,
                    ),
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.toll_rounded,
                    size: 16,
                    color: Color(0xFFB7861E),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${_profile.points}',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: _ink,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              const Text(
                '积分来自对决。出战与挂卡升级长期有效；分析次数按天加购，次日恢复。',
                style: TextStyle(fontSize: 10, color: _muted),
              ),
              const SizedBox(height: 14),
              for (final offer in _profile.upgrades) ...[
                Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: _line),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  offer.label,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: _ink,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 1,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE8F2E9),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    offer.daily
                                        ? '今日 +${offer.level}'
                                        : 'Lv.${offer.level}',
                                    style: const TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w700,
                                      color: _primary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 3),
                            Text(
                              offer.description,
                              style: const TextStyle(
                                fontSize: 10,
                                color: _muted,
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
                            backgroundColor: _primary,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            textStyle: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          child: Text(
                            offer.isMaxed
                                ? '已满级'
                                : _busyKind == offer.kind
                                ? '升级中'
                                : '${offer.nextCost} 分',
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
        color: Color(0xFFF7FAF7),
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
                    color: const Color(0xFFD5E0D6),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 172,
                    height: 252,
                    child: DetectiveCard.face(card),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          rarityLabel(card.rarity),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: rarityColor(card.rarity),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          card.face.highlight,
                          style: const TextStyle(
                            fontSize: 12,
                            height: 1.5,
                            color: _ink,
                          ),
                        ),
                        const SizedBox(height: 10),
                        _detailRow('配料数', '${card.ingredientCount}'),
                        _detailRow('添加剂', '${card.additiveCount}'),
                        _detailRow('高危成分', '${card.highRiskCount}'),
                        _detailRow('谨慎成分', '${card.cautionCount}'),
                        _detailRow('验证', card.isVerified ? '已验证' : '未验证（仅收藏）'),
                        _detailRow(
                          '出战',
                          card.usedAsChallenger ? '已使用' : '未使用（可用一次）',
                        ),
                        _detailRow(
                          '防守',
                          card.defendedCount > 0 ? '已被挑战过' : '未被挑战（可挂一次）',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                '完整配料表',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: _ink,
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
                                      color: _ink,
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
                                      color: const Color(0xFFEDEFF0),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: const Text(
                                      '添加剂',
                                      style: TextStyle(
                                        fontSize: 8,
                                        color: Color(0xFF6B7280),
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
                                  color: _muted,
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
                '数值在铸卡时冻结（评分版本 ${card.scoreVersion.isEmpty ? '未知' : card.scoreVersion}），'
                '规则升级不会改变这张卡。',
                style: const TextStyle(fontSize: 9, color: Color(0xFF8A9A8D)),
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
          Text(label, style: const TextStyle(fontSize: 10, color: _muted)),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: _ink,
            ),
          ),
        ],
      ),
    );
  }
}
