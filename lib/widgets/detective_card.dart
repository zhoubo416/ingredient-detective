import 'package:flutter/material.dart';

import '../models/card_game_models.dart';

Color rarityColor(String rarity) {
  switch (rarity) {
    case 'legendary':
      return const Color(0xFFFFC65C);
    case 'epic':
      return const Color(0xFFC08CFF);
    case 'rare':
      return const Color(0xFF6FB4FF);
    default:
      return const Color(0xFF9BB8A2);
  }
}

List<Color> rarityGradient(String rarity) {
  switch (rarity) {
    case 'legendary':
      return const [Color(0xFF3A2A0E), Color(0xFF5C4313), Color(0xFF241A08)];
    case 'epic':
      return const [Color(0xFF281738), Color(0xFF412654), Color(0xFF1B1026)];
    case 'rare':
      return const [Color(0xFF102538), Color(0xFF1D3F63), Color(0xFF0C1A28)];
    default:
      return const [Color(0xFF1B2A22), Color(0xFF2A3B30), Color(0xFF141F19)];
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
        final width = constraints.hasBoundedWidth
            ? constraints.maxWidth
            : 200.0;
        // 市场列表里的缩略图只有 82 宽，低于 0.72 的缩小比例也要按比例缩放，
        // 否则内部内容会撑破卡片（debug 下出现 OVERFLOWED 黄黑条）。
        final scale = (width / 200).clamp(0.3, 1.5).toDouble();
        final accent = rarityColor(rarity);
        final gradient = rarityGradient(rarity);

        return GestureDetector(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18 * scale),
              border: Border.all(
                color: accent.withValues(alpha: faceUp ? 0.55 : 0.35),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: accent.withValues(alpha: faceUp ? 0.2 : 0.1),
                  blurRadius: 18 * scale,
                  offset: Offset(0, 8 * scale),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(17 * scale),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: gradient,
                      ),
                    ),
                  ),
                  Positioned(
                    right: -30 * scale,
                    bottom: -20 * scale,
                    child: Icon(
                      faceUp ? Icons.manage_search_rounded : Icons.lock_outline,
                      size: 130 * scale,
                      color: Colors.white.withValues(alpha: 0.045),
                    ),
                  ),
                  Positioned(
                    left: -40 * scale,
                    top: -50 * scale,
                    child: Container(
                      width: 130 * scale,
                      height: 130 * scale,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            accent.withValues(alpha: 0.16),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(12 * scale),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTopRow(scale, accent),
                        SizedBox(height: 8 * scale),
                        Text(
                          category,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16 * scale,
                            height: 1.15,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: 0.2,
                          ),
                        ),
                        SizedBox(height: 3 * scale),
                        Text(
                          '配料 $ingredientCount · 添加剂 $additiveCount · ${_processingLabel(processingLevel)}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 9 * scale,
                            color: Colors.white.withValues(alpha: 0.58),
                          ),
                        ),
                        SizedBox(height: 8 * scale),
                        Container(
                          height: 1,
                          color: Colors.white.withValues(alpha: 0.13),
                        ),
                        SizedBox(height: 8 * scale),
                        _buildStats(scale, accent),
                        const Spacer(),
                        if (preview.isNotEmpty) ...[
                          Wrap(
                            spacing: 4 * scale,
                            runSpacing: 4 * scale,
                            children: [
                              for (var i = 0; i < preview.length && i < 3; i++)
                                _buildPreviewChip(
                                  preview[i],
                                  i < previewMasked.length && previewMasked[i],
                                  scale,
                                ),
                            ],
                          ),
                          SizedBox(height: 6 * scale),
                        ],
                        if (!compact)
                          Text(
                            hint,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 9 * scale,
                              height: 1.35,
                              color: Colors.white.withValues(alpha: 0.55),
                            ),
                          ),
                      ],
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

  Widget _buildTopRow(double scale, Color accent) {
    final stars = rarityStars(rarity);
    return Row(
      children: [
        Text(
          cardNo,
          style: TextStyle(
            fontSize: 9.5 * scale,
            letterSpacing: 1.4,
            fontWeight: FontWeight.w700,
            color: Colors.white.withValues(alpha: 0.55),
          ),
        ),
        const Spacer(),
        if (unverified)
          Container(
            margin: EdgeInsets.only(right: 5 * scale),
            padding: EdgeInsets.symmetric(
              horizontal: 5 * scale,
              vertical: 1.5 * scale,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              '未验证',
              style: TextStyle(
                fontSize: 7.5 * scale,
                color: Colors.white.withValues(alpha: 0.7),
              ),
            ),
          ),
        for (var i = 0; i < 4; i++)
          Icon(
            i < stars ? Icons.star_rounded : Icons.star_outline_rounded,
            size: 11 * scale,
            color: i < stars ? accent : Colors.white.withValues(alpha: 0.22),
          ),
      ],
    );
  }

  Widget _buildStats(double scale, Color accent) {
    if (!faceUp) {
      return Row(
        children: [
          _stat('健康值', '?', accent, scale),
          SizedBox(width: 14 * scale),
          _stat('危害值', '?', accent, scale),
          const Spacer(),
          Icon(
            Icons.visibility_off_outlined,
            size: 16 * scale,
            color: Colors.white.withValues(alpha: 0.35),
          ),
        ],
      );
    }

    return Row(
      children: [
        _stat(
          '健康值',
          healthValue?.toStringAsFixed(1) ?? '-',
          const Color(0xFF7BD88F),
          scale,
        ),
        SizedBox(width: 14 * scale),
        _stat(
          '危害值',
          harmValue?.toStringAsFixed(1) ?? '-',
          const Color(0xFFF08A7E),
          scale,
        ),
        const Spacer(),
        if (highRiskCount > 0 && scale >= 0.95)
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 6 * scale,
              vertical: 2 * scale,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFD64545).withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(5),
              border: Border.all(
                color: const Color(0xFFD64545).withValues(alpha: 0.5),
              ),
            ),
            child: Text(
              '高危 $highRiskCount',
              style: TextStyle(
                fontSize: 8 * scale,
                fontWeight: FontWeight.w600,
                color: const Color(0xFFFFA39A),
              ),
            ),
          ),
      ],
    );
  }

  Widget _stat(String label, String value, Color color, double scale) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 8.5 * scale,
            letterSpacing: 0.4,
            color: Colors.white.withValues(alpha: 0.5),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 21 * scale,
            height: 1.05,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildPreviewChip(String label, bool masked, double scale) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 6 * scale,
        vertical: 2.5 * scale,
      ),
      decoration: BoxDecoration(
        color: masked
            ? Colors.black.withValues(alpha: 0.22)
            : Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(5 * scale),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 8.5 * scale,
          letterSpacing: masked ? 1.2 : 0,
          color: masked
              ? Colors.white.withValues(alpha: 0.34)
              : Colors.white.withValues(alpha: 0.76),
        ),
      ),
    );
  }

  static String _processingLabel(String level) {
    switch (level) {
      case 'light':
        return '轻度加工';
      case 'medium':
        return '中度加工';
      case 'high':
        return '高度加工';
      default:
        return '加工程度未知';
    }
  }
}
