/// 卡牌对决的数据模型，对应服务端 `shared/card-game.ts` 的响应结构。
library;

double _asDouble(dynamic value) {
  if (value is num) return value.toDouble();
  return double.tryParse('$value') ?? 0;
}

int _asInt(dynamic value) {
  if (value is num) return value.toInt();
  return int.tryParse('$value') ?? 0;
}

String _asString(dynamic value) => value?.toString() ?? '';

bool _asBool(dynamic value) => value == true;

class CardIngredient {
  final String name;
  final int position;
  final bool isAdditive;
  final String riskLevel;
  final String role;
  final bool masked;

  const CardIngredient({
    required this.name,
    required this.position,
    required this.isAdditive,
    required this.riskLevel,
    required this.role,
    required this.masked,
  });

  factory CardIngredient.fromMap(Map<String, dynamic> map) {
    return CardIngredient(
      name: _asString(map['name']),
      position: _asInt(map['position']),
      isAdditive: _asBool(map['isAdditive']),
      riskLevel: _asString(map['riskLevel']),
      role: _asString(map['role']),
      masked: _asBool(map['masked']),
    );
  }
}

class CardFaceData {
  final String category;
  final String cardNo;
  final double healthValue;
  final double harmValue;
  final int ingredientCount;
  final int additiveCount;
  final int highRiskCount;
  final int cautionCount;
  final String processingLevel;
  final String rarity;
  final List<CardIngredient> ingredients;
  final String highlight;
  final String scoreVersion;

  const CardFaceData({
    required this.category,
    required this.cardNo,
    required this.healthValue,
    required this.harmValue,
    required this.ingredientCount,
    required this.additiveCount,
    required this.highRiskCount,
    required this.cautionCount,
    required this.processingLevel,
    required this.rarity,
    required this.ingredients,
    required this.highlight,
    required this.scoreVersion,
  });

  factory CardFaceData.fromMap(Map<String, dynamic> map) {
    final ingredients =
        (map['ingredients'] as List<dynamic>? ?? const [])
            .whereType<Map>()
            .map(
              (item) => CardIngredient.fromMap(Map<String, dynamic>.from(item)),
            )
            .toList()
          ..sort((a, b) => a.position.compareTo(b.position));

    return CardFaceData(
      category: _asString(map['category']),
      cardNo: _asString(map['cardNo']),
      healthValue: _asDouble(map['healthValue']),
      harmValue: _asDouble(map['harmValue']),
      ingredientCount: _asInt(map['ingredientCount']),
      additiveCount: _asInt(map['additiveCount']),
      highRiskCount: _asInt(map['highRiskCount']),
      cautionCount: _asInt(map['cautionCount']),
      processingLevel: _asString(map['processingLevel']),
      rarity: _asString(map['rarity']),
      ingredients: ingredients,
      highlight: _asString(map['highlight']),
      scoreVersion: _asString(map['scoreVersion']),
    );
  }
}

class MaskedIngredient {
  final String label;
  final bool masked;

  const MaskedIngredient({required this.label, required this.masked});

  factory MaskedIngredient.fromMap(Map<String, dynamic> map) {
    return MaskedIngredient(
      label: _asString(map['label']),
      masked: _asBool(map['masked']),
    );
  }
}

class CardBackData {
  final String category;
  final String cardNo;
  final String rarity;
  final int ingredientCount;
  final int additiveCount;
  final int highRiskCount;
  final String processingLevel;
  final List<MaskedIngredient> preview;
  final String hint;

  const CardBackData({
    required this.category,
    required this.cardNo,
    required this.rarity,
    required this.ingredientCount,
    required this.additiveCount,
    required this.highRiskCount,
    required this.processingLevel,
    required this.preview,
    required this.hint,
  });

  factory CardBackData.fromMap(Map<String, dynamic> map) {
    return CardBackData(
      category: _asString(map['category']),
      cardNo: _asString(map['cardNo']),
      rarity: _asString(map['rarity']),
      ingredientCount: _asInt(map['ingredientCount']),
      additiveCount: _asInt(map['additiveCount']),
      highRiskCount: _asInt(map['highRiskCount']),
      processingLevel: _asString(map['processingLevel']),
      preview: (map['preview'] as List<dynamic>? ?? const [])
          .whereType<Map>()
          .map(
            (item) => MaskedIngredient.fromMap(Map<String, dynamic>.from(item)),
          )
          .toList(),
      hint: _asString(map['hint']),
    );
  }
}

class GameCard {
  final String id;
  final String? analysisId;
  final String foodName;
  final String category;
  final String cardNo;
  final double healthValue;
  final double harmValue;
  final int ingredientCount;
  final int additiveCount;
  final int highRiskCount;
  final int cautionCount;
  final String processingLevel;
  final String rarity;
  final String verification;
  final String scoreVersion;
  final CardFaceData face;
  final CardBackData back;
  final bool usedAsChallenger;
  final int defendedCount;
  final DateTime? createdAt;

  const GameCard({
    required this.id,
    required this.analysisId,
    required this.foodName,
    required this.category,
    required this.cardNo,
    required this.healthValue,
    required this.harmValue,
    required this.ingredientCount,
    required this.additiveCount,
    required this.highRiskCount,
    required this.cautionCount,
    required this.processingLevel,
    required this.rarity,
    required this.verification,
    required this.scoreVersion,
    required this.face,
    required this.back,
    required this.usedAsChallenger,
    required this.defendedCount,
    required this.createdAt,
  });

  bool get isVerified => verification == 'verified';

  /// 能作为出战卡：已验证且还没打过主动挑战。
  bool get canChallenge => isVerified && !usedAsChallenger;

  /// 能挂市场：已验证且还没被挑战过。
  bool get canList => isVerified && defendedCount == 0;

  factory GameCard.fromMap(Map<String, dynamic> map) {
    final faceMap = map['face'] is Map
        ? Map<String, dynamic>.from(map['face'] as Map)
        : const <String, dynamic>{};
    final backMap = map['back'] is Map
        ? Map<String, dynamic>.from(map['back'] as Map)
        : const <String, dynamic>{};

    return GameCard(
      id: _asString(map['id']),
      analysisId: map['analysisId']?.toString(),
      foodName: _asString(map['foodName']),
      category: _asString(map['category']),
      cardNo: _asString(map['cardNo']),
      healthValue: _asDouble(map['healthValue']),
      harmValue: _asDouble(map['harmValue']),
      ingredientCount: _asInt(map['ingredientCount']),
      additiveCount: _asInt(map['additiveCount']),
      highRiskCount: _asInt(map['highRiskCount']),
      cautionCount: _asInt(map['cautionCount']),
      processingLevel: _asString(map['processingLevel']),
      rarity: _asString(map['rarity']),
      verification: _asString(map['verification']),
      scoreVersion: _asString(map['scoreVersion']),
      face: CardFaceData.fromMap(faceMap),
      back: CardBackData.fromMap(backMap),
      usedAsChallenger: _asBool(map['usedAsChallenger']),
      defendedCount: _asInt(map['defendedCount']),
      createdAt: DateTime.tryParse(_asString(map['createdAt'])),
    );
  }
}

class CardLevels {
  final int analysis;
  final int duel;
  final int market;

  const CardLevels({
    required this.analysis,
    required this.duel,
    required this.market,
  });

  factory CardLevels.fromMap(Map<String, dynamic> map) {
    return CardLevels(
      analysis: _asInt(map['analysis']),
      duel: _asInt(map['duel']),
      market: _asInt(map['market']),
    );
  }
}

class CardLimits {
  final int analysisPerDay;
  final int duelsPerDay;
  final int marketSlots;

  const CardLimits({
    required this.analysisPerDay,
    required this.duelsPerDay,
    required this.marketSlots,
  });

  factory CardLimits.fromMap(Map<String, dynamic> map) {
    return CardLimits(
      analysisPerDay: _asInt(map['analysisPerDay']),
      duelsPerDay: _asInt(map['duelsPerDay']),
      marketSlots: _asInt(map['marketSlots']),
    );
  }
}

class UpgradeOffer {
  final String kind;
  final String label;
  final String description;
  final int level;
  final int maxLevel;
  final int? nextCost;

  /// true = 当天有效，购买次数不累积等级
  final bool daily;

  const UpgradeOffer({
    required this.kind,
    required this.label,
    required this.description,
    required this.level,
    required this.maxLevel,
    required this.nextCost,
    this.daily = false,
  });

  bool get isMaxed => nextCost == null;

  factory UpgradeOffer.fromMap(Map<String, dynamic> map) {
    return UpgradeOffer(
      kind: _asString(map['kind']),
      label: _asString(map['label']),
      description: _asString(map['description']),
      level: _asInt(map['level']),
      maxLevel: _asInt(map['maxLevel']),
      nextCost: map['nextCost'] == null ? null : _asInt(map['nextCost']),
      daily: _asBool(map['daily']),
    );
  }
}

class CardProfile {
  final int points;
  final int lifetimePoints;
  final int wins;
  final int losses;
  final int draws;
  final CardLevels levels;
  final CardLimits limits;
  final List<UpgradeOffer> upgrades;

  const CardProfile({
    required this.points,
    required this.lifetimePoints,
    required this.wins,
    required this.losses,
    required this.draws,
    required this.levels,
    required this.limits,
    required this.upgrades,
  });

  factory CardProfile.fromMap(Map<String, dynamic> map) {
    return CardProfile(
      points: _asInt(map['points']),
      lifetimePoints: _asInt(map['lifetimePoints']),
      wins: _asInt(map['wins']),
      losses: _asInt(map['losses']),
      draws: _asInt(map['draws']),
      levels: CardLevels.fromMap(
        map['levels'] is Map
            ? Map<String, dynamic>.from(map['levels'] as Map)
            : const {},
      ),
      limits: CardLimits.fromMap(
        map['limits'] is Map
            ? Map<String, dynamic>.from(map['limits'] as Map)
            : const {},
      ),
      upgrades: (map['upgrades'] as List<dynamic>? ?? const [])
          .whereType<Map>()
          .map((item) => UpgradeOffer.fromMap(Map<String, dynamic>.from(item)))
          .toList(),
    );
  }
}

class CardOverview {
  final CardProfile profile;
  final List<GameCard> cards;
  final int duelsUsed;

  const CardOverview({
    required this.profile,
    required this.cards,
    required this.duelsUsed,
  });

  factory CardOverview.fromMap(Map<String, dynamic> map) {
    final today = map['today'] is Map
        ? Map<String, dynamic>.from(map['today'] as Map)
        : const <String, dynamic>{};

    return CardOverview(
      profile: CardProfile.fromMap(
        map['profile'] is Map
            ? Map<String, dynamic>.from(map['profile'] as Map)
            : const {},
      ),
      cards: (map['cards'] as List<dynamic>? ?? const [])
          .whereType<Map>()
          .map((item) => GameCard.fromMap(Map<String, dynamic>.from(item)))
          .toList(),
      duelsUsed: _asInt(today['duelsUsed']),
    );
  }
}

class PointsStatus {
  final CardProfile profile;
  final int duelsUsed;
  final int analysesUsed;
  final int analysesLimit;

  const PointsStatus({
    required this.profile,
    required this.duelsUsed,
    required this.analysesUsed,
    required this.analysesLimit,
  });

  factory PointsStatus.fromMap(Map<String, dynamic> map) {
    final today = map['today'] is Map
        ? Map<String, dynamic>.from(map['today'] as Map)
        : const <String, dynamic>{};

    return PointsStatus(
      profile: CardProfile.fromMap(
        map['profile'] is Map
            ? Map<String, dynamic>.from(map['profile'] as Map)
            : const {},
      ),
      duelsUsed: _asInt(today['duelsUsed']),
      analysesUsed: _asInt(today['analysesUsed']),
      analysesLimit: _asInt(today['analysesLimit']),
    );
  }
}

class MarketListingData {
  final String id;
  final String cardId;
  final CardBackData cardBack;
  final String ownerLabel;
  final String rarity;
  final int challengeCount;
  final int maxChallenges;
  final bool isMine;
  final DateTime? createdAt;

  const MarketListingData({
    required this.id,
    required this.cardId,
    required this.cardBack,
    required this.ownerLabel,
    required this.rarity,
    required this.challengeCount,
    required this.maxChallenges,
    required this.isMine,
    required this.createdAt,
  });

  factory MarketListingData.fromMap(Map<String, dynamic> map) {
    return MarketListingData(
      id: _asString(map['id']),
      cardId: _asString(map['cardId']),
      cardBack: CardBackData.fromMap(
        map['cardBack'] is Map
            ? Map<String, dynamic>.from(map['cardBack'] as Map)
            : const {},
      ),
      ownerLabel: _asString(map['ownerLabel']),
      rarity: _asString(map['rarity']),
      challengeCount: _asInt(map['challengeCount']),
      maxChallenges: _asInt(map['maxChallenges']),
      isMine: _asBool(map['isMine']),
      createdAt: DateTime.tryParse(_asString(map['createdAt'])),
    );
  }
}

class DuelRecordData {
  final String id;
  final String dimension;
  final String outcome;
  final String myRole;
  final int challengerPoints;
  final int ownerPoints;
  final CardFaceData challengerCard;
  final CardFaceData defenderCard;
  final bool seen;
  final DateTime? createdAt;

  const DuelRecordData({
    required this.id,
    required this.dimension,
    required this.outcome,
    required this.myRole,
    required this.challengerPoints,
    required this.ownerPoints,
    required this.challengerCard,
    required this.defenderCard,
    required this.seen,
    required this.createdAt,
  });

  bool get isWin => outcome == myRole;

  int get myPoints => myRole == 'challenger' ? challengerPoints : ownerPoints;

  DuelRecordData copyWith({bool? seen}) {
    return DuelRecordData(
      id: id,
      dimension: dimension,
      outcome: outcome,
      myRole: myRole,
      challengerPoints: challengerPoints,
      ownerPoints: ownerPoints,
      challengerCard: challengerCard,
      defenderCard: defenderCard,
      seen: seen ?? this.seen,
      createdAt: createdAt,
    );
  }

  factory DuelRecordData.fromMap(Map<String, dynamic> map) {
    return DuelRecordData(
      id: _asString(map['id']),
      dimension: _asString(map['dimension']),
      outcome: _asString(map['outcome']),
      myRole: _asString(map['myRole']),
      challengerPoints: _asInt(map['challengerPoints']),
      ownerPoints: _asInt(map['ownerPoints']),
      challengerCard: CardFaceData.fromMap(
        map['challengerCard'] is Map
            ? Map<String, dynamic>.from(map['challengerCard'] as Map)
            : const {},
      ),
      defenderCard: CardFaceData.fromMap(
        map['defenderCard'] is Map
            ? Map<String, dynamic>.from(map['defenderCard'] as Map)
            : const {},
      ),
      seen: _asBool(map['seen']),
      createdAt: DateTime.tryParse(_asString(map['createdAt'])),
    );
  }
}

String rarityLabel(String rarity) {
  switch (rarity) {
    case 'legendary':
      return '传说';
    case 'epic':
      return '史诗';
    case 'rare':
      return '稀有';
    default:
      return '普通';
  }
}

int rarityStars(String rarity) {
  switch (rarity) {
    case 'legendary':
      return 4;
    case 'epic':
      return 3;
    case 'rare':
      return 2;
    default:
      return 1;
  }
}

String dimensionLabel(String dimension) =>
    dimension == 'health' ? '健康性' : '有害性';

String outcomeLabel(String outcome) {
  switch (outcome) {
    case 'challenger':
      return '挑战者胜';
    case 'owner':
      return '防守方胜';
    default:
      return '平局';
  }
}
