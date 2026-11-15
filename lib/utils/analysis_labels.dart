import '../l10n/app_localizations.dart';

/// 把服务端返回的枚举（以及历史记录里的自由文本）映射为本地化标签。
/// 服务端从 v2 起只返回语言无关的枚举。

String normalizeComplianceStatus(String value) {
  final text = value.trim().toLowerCase();
  if (text.isEmpty) return 'insufficient_info';

  switch (text) {
    case 'no_obvious_issue':
    case 'noobviousissue':
      return 'no_obvious_issue';
    case 'check_label':
    case 'checklabel':
      return 'check_label';
    case 'insufficient_info':
    case 'insufficientinfo':
      return 'insufficient_info';
  }

  // 历史数据（v1）里的多语言自由文本
  if (text.contains('不合规') ||
      text.contains('不適合') ||
      text.contains('부적합') ||
      text.contains('non-compliant') ||
      text.contains('noncompliant')) {
    return 'check_label';
  }
  if (text.contains('合规') ||
      text.contains('適合') ||
      text.contains('적합') ||
      text.contains('compliant')) {
    return 'no_obvious_issue';
  }
  return 'insufficient_info';
}

String complianceLabel(AppLocalizations l10n, String value) {
  switch (normalizeComplianceStatus(value)) {
    case 'no_obvious_issue':
      return l10n.analysis_complianceNoObviousIssue;
    case 'check_label':
      return l10n.analysis_complianceCheckLabel;
    default:
      return l10n.analysis_complianceInsufficient;
  }
}

String normalizeProcessingLevel(String value) {
  final text = value.trim().toLowerCase();
  if (text.isEmpty) return 'unknown';

  switch (text) {
    case 'light':
    case 'low':
      return 'light';
    case 'medium':
    case 'moderate':
      return 'medium';
    case 'high':
    case 'ultra':
      return 'high';
    case 'unknown':
      return 'unknown';
  }

  if (text.contains('轻') || text.contains('低') || text.contains('軽')) {
    return 'light';
  }
  if (text.contains('中')) {
    return 'medium';
  }
  if (text.contains('高') || text.contains('超')) {
    return 'high';
  }
  return 'unknown';
}

String processingLabel(AppLocalizations l10n, String value) {
  switch (normalizeProcessingLevel(value)) {
    case 'light':
      return l10n.analysis_processingLight;
    case 'medium':
      return l10n.analysis_processingMedium;
    case 'high':
      return l10n.analysis_processingHigh;
    default:
      return l10n.analysis_processingUnknown;
  }
}

String normalizeRiskLevel(String value) {
  final text = value.trim().toLowerCase();
  switch (text) {
    case 'high':
    case 'safe':
    case 'normal':
      return text;
    case 'caution':
    case 'additive':
      return 'caution';
    default:
      return 'normal';
  }
}

String riskLabel(AppLocalizations l10n, String value) {
  switch (normalizeRiskLevel(value)) {
    case 'high':
      return l10n.analysis_ingredientHigh;
    case 'caution':
      return l10n.analysis_ingredientCaution;
    case 'safe':
      return l10n.analysis_ingredientSafe;
    default:
      return l10n.analysis_ingredientNormal;
  }
}

String scoreBasisLabel(AppLocalizations l10n, String code) {
  switch (code) {
    case 'high_risk_additive':
      return l10n.analysis_scoreBasisHighRiskAdditive;
    case 'caution_additive':
      return l10n.analysis_scoreBasisCautionAdditive;
    case 'additive_count':
      return l10n.analysis_scoreBasisAdditiveCount;
    case 'sugar_first':
      return l10n.analysis_scoreBasisSugarFirst;
    case 'salt_first':
      return l10n.analysis_scoreBasisSaltFirst;
    case 'fat_first':
      return l10n.analysis_scoreBasisFatFirst;
    case 'ultra_processed':
      return l10n.analysis_scoreBasisUltraProcessed;
    case 'processing_high':
      return l10n.analysis_scoreBasisProcessingHigh;
    default:
      return code;
  }
}
