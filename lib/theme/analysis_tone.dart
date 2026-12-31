import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'app_style.dart';

typedef AnalysisTone = ({Color color, Color softColor, String label});

/// 结果摘要和历史记录使用相同的评分档位与配色。
AnalysisTone scoreTone(AppLocalizations l10n, double score) => switch (score) {
  >= 8 => (
    color: AppColors.safe,
    softColor: AppColors.safeSoft,
    label: l10n.analysis_scoreExcellent,
  ),
  >= 6 => (
    color: AppColors.amber,
    softColor: AppColors.amberSoft,
    label: l10n.analysis_scoreGood,
  ),
  >= 4 => (
    color: AppColors.caution,
    softColor: AppColors.cautionSoft,
    label: l10n.analysis_scoreFair,
  ),
  _ => (
    color: AppColors.danger,
    softColor: AppColors.dangerSoft,
    label: l10n.analysis_scorePoor,
  ),
};
