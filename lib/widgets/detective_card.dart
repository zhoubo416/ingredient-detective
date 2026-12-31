import 'package:flutter/material.dart';

import '../l10n/strings.dart';
import '../models/card_game_models.dart';
import '../theme/app_style.dart';
import '../utils/analysis_labels.dart';
import '../utils/card_labels.dart';

Color rarityColor(String rarity) {
  switch (rarity) {
    case 'legendary':
      return const Color(0xFF956012);
    case 'epic':
      return const Color(0xFF775098);
    case 'rare':
      return const Color(0xFF246695);
    default:
      return AppColors.primary;
  }
}

Color riskColor(String riskLevel) {
  switch (riskLevel) {
    case 'high':
      return const Color(0xFFD64545);
    case 'caution':
      return const Color(0xFFE09B2D);
    case 'safe':
      return const Color(0xFF3E9B6B);
    default:
      return const Color(0xFF7C8B80);
  }
}

/// 程序化生成的卡牌视觉：不需要美术资源，配色由稀有度决定。
///
/// 父级必须提供有界宽高（AspectRatio / Expanded / SizedBox）。
class DetectiveCard extends StatelessWidget {
  final String category;
  final String cardNo;
  final String rarity;
  final double? healthValue;
  final double? harmValue;
  final int ingredientCount;
  final int additiveCount;
  final int highRiskCount;
  final String processingLevel;
  final String hint;
  final List<String> preview;
  final List<bool> previewMasked;
  final bool faceUp;
  final bool compact;
  final bool unverified;
  final VoidCallback? onTap;

  const DetectiveCard({
    super.key,
    required this.category,
    required this.cardNo,
    required this.rarity,
    required this.healthValue,
    required this.harmValue,
    required this.ingredientCount,
    required this.additiveCount,
    required this.highRiskCount,
    required this.processingLevel,
    required this.hint,
    this.preview = const [],
    this.previewMasked = const [],
    this.faceUp = true,
    this.compact = false,
    this.unverified = false,
    this.onTap,
  });

  DetectiveCard.face(
    GameCard card, {
    super.key,
    this.compact = false,
    this.onTap,
  }) : category = card.category,
       cardNo = card.cardNo,
       rarity = card.rarity,
       healthValue = card.healthValue,
       harmValue = card.harmValue,
       ingredientCount = card.ingredientCount,
       additiveCount = card.additiveCount,
       highRiskCount = card.highRiskCount,
       processingLevel = card.processingLevel,
       hint = card.face.highlight,
       preview = card.face.ingredients
           .take(3)
           .map((item) => item.name)
           .toList(),
       previewMasked = card.face.ingredients
           .take(3)
           .map((item) => item.masked)
           .toList(),
       faceUp = true,
       unverified = !card.isVerified;

  DetectiveCard.back(
    CardBackData back, {
    super.key,
    this.compact = false,
    this.onTap,
  }) : category = back.category,
       cardNo = back.cardNo,
       rarity = back.rarity,
       healthValue = null,
       harmValue = null,
       ingredientCount = back.ingredientCount,
       additiveCount = back.additiveCount,
       highRiskCount = back.highRiskCount,
       processingLevel = back.processingLevel,
       hint = back.hint,
       preview = back.preview.map((item) => item.label).toList(),
       previewMasked = back.preview.map((item) => item.masked).toList(),
       faceUp = false,
       unverified = false;

  /// 战报里只有卡面数据，没有完整的卡牌记录。
  DetectiveCard.faceData(
    CardFaceData face, {
    super.key,
    this.compact = false,
    this.onTap,
  }) : category = face.category,
       cardNo = face.cardNo,
       rarity = face.rarity,
       healthValue = face.healthValue,
       harmValue = face.harmValue,
       ingredientCount = face.ingredientCount,
       additiveCount = face.additiveCount,
       highRiskCount = face.highRiskCount,
       processingLevel = face.processingLevel,
       hint = face.highlight,
       preview = face.ingredients.take(3).map((item) => item.name).toList(),
       previewMasked = face.ingredients
           .take(3)
           .map((item) => item.masked)
           .toList(),
       faceUp = true,
       unverified = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = (constraints.maxWidth / 180).clamp(0.32, 1.35).toDouble();
        final accent = rarityColor(rarity);
        final short = constraints.maxHeight < 210 * scale;
        final radius = BorderRadius.circular(18 * scale);
        final tint = Color.lerp(Colors.white, accent, 0.09)!;
        return Material(
          color: Colors.white,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: BorderSide(color: Color.lerp(AppColors.line, accent, 0.24)!),
          ),
          child: InkWell(
            onTap: onTap,
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.15,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Ink(
                    color: tint,
                    padding: EdgeInsets.symmetric(
                      horizontal: 12 * scale,
                      vertical: 8 * scale,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            cardNo,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11 * scale,
                              color: accent,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        if (unverified || !faceUp)
                          Icon(
                            unverified
                                ? Icons.info_outline
                                : Icons.lock_outline_rounded,
                            size: 13 * scale,
                            color: accent,
                          ),
                        for (var i = 0; i < rarityStars(rarity); i++)
                          Icon(
                            Icons.star_rounded,
                            size: 13 * scale,
                            color: accent,
                          ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(12 * scale),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  context.strings.cardCategory(category),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 17 * scale,
                                    height: 1.2,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.ink,
                                  ),
                                ),
                              ),
                              if (faceUp && highRiskCount > 0)
                                Flexible(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      '${context.strings.duel_highRisk} $highRiskCount',
                                      style: TextStyle(
                                        fontSize: 10 * scale,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.danger,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          SizedBox(height: 4 * scale),
                          Text(
                            '${context.strings.duel_counts(additiveCount, ingredientCount)} · ${processingLabel(context.strings, processingLevel)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10 * scale,
                              color: AppColors.inkSoft,
                            ),
                          ),
                          SizedBox(height: 10 * scale),
                          const Spacer(),
                          Row(
                            children: [
                              _stat(
                                context.strings.duel_health,
                                healthValue,
                                AppColors.primary,
                                scale,
                              ),
                              Container(
                                width: 1,
                                height: 32 * scale,
                                color: AppColors.line,
                              ),
                              _stat(
                                context.strings.duel_harm,
                                harmValue,
                                const Color(0xFFB14E30),
                                scale,
                              ),
                            ],
                          ),
                          if (!short) ...[
                            const Spacer(),
                            SizedBox(height: 10 * scale),
                            const Divider(height: 1, color: AppColors.line),
                            SizedBox(height: 8 * scale),
                            Row(
                              spacing: 4 * scale,
                              children: [
                                for (
                                  var i = 0;
                                  i < preview.length && i < 3;
                                  i++
                                )
                                  Flexible(
                                    child: _buildPreviewChip(
                                      preview[i],
                                      i < previewMasked.length &&
                                          previewMasked[i],
                                      scale,
                                    ),
                                  ),
                              ],
                            ),
                            if (!compact && hint.isNotEmpty)
                              Text(
                                context.strings.cardClue(hint),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 10 * scale,
                                  height: 1.4,
                                  color: AppColors.inkSoft,
                                ),
                              ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _stat(String label, double? value, Color color, double scale) {
    return Expanded(
      child: Column(
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              maxLines: 1,
              style: TextStyle(fontSize: 11 * scale, color: AppColors.inkSoft),
            ),
          ),
          Text(
            faceUp ? (value?.toStringAsFixed(1) ?? '–') : '?',
            style: TextStyle(
              fontSize: 22 * scale,
              height: 1.15,
              fontWeight: FontWeight.w800,
              color: faceUp ? color : AppColors.inkSoft,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreviewChip(String label, bool masked, double scale) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 6 * scale,
        vertical: 2.5 * scale,
      ),
      decoration: BoxDecoration(
        color: masked ? AppColors.inkSoft : AppColors.pageBg,
        borderRadius: BorderRadius.circular(5 * scale),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 10.5 * scale,
          letterSpacing: masked ? 1.2 : 0,
          color: masked ? Colors.white : AppColors.inkSoft,
        ),
      ),
    );
  }
}
