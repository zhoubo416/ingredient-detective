import '../l10n/app_localizations.dart';
import '../models/card_game_models.dart';

/// Translate server-provided card templates without changing the stored
/// snapshots, ingredient names or the masked clues used in duels.
extension CardLabels on AppLocalizations {
  String cardRarity(String rarity) => switch (rarity) {
    'legendary' => duel_legendary,
    'epic' => duel_epic,
    'rare' => duel_rare,
    _ => duel_common,
  };

  String dimension(String value) =>
      value == 'health' ? duel_healthMode : duel_harmMode;

  String cardCategory(String name) =>
      name.isEmpty || name == '未知品类' ? analysis_unknownFood : name;

  String cardOwner(String owner) {
    if (owner == '我的卡') return duel_yours;
    return owner.replaceFirst(RegExp(r'^侦探(?=\s)'), duel_detective);
  }

  String cardClue(String hint) {
    final count = RegExp(r'^(\d+) 项成分被标注为高危$').firstMatch(hint);
    if (count != null) return '$duel_highRisk · ${count[1]}';
    if (hint.startsWith('争议成分：')) {
      return '$duel_highRisk · ${hint.substring(5)}';
    }
    if (hint.startsWith('需留意：')) {
      return '$duel_caution · ${hint.substring(4)}';
    }
    return switch (hint) {
      '配料表极简' => duel_simple,
      '配料表看起来相当干净' || '未发现明显争议成分' => duel_clean,
      '添加剂数量偏多' => analysis_scoreBasisAdditiveCount,
      '数据已锁定，翻牌揭晓' => duel_reveal,
      _ => hint,
    };
  }

  String offerTitle(UpgradeOffer offer) => switch (offer.kind) {
    'analysis' => '$duel_analyses +1',
    'duel' => '$duel_today +1',
    'market' => '$duel_slots +1',
    _ => offer.label,
  };

  String offerDetails(UpgradeOffer offer) =>
      offer.daily && const {'analysis', 'duel', 'market'}.contains(offer.kind)
      ? duel_reset
      : offer.description;
}
