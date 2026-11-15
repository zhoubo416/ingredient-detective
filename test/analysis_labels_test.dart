import 'package:flutter_test/flutter_test.dart';
import 'package:ingredient_detective/utils/analysis_labels.dart';

void main() {
  test('normalizes compliance status including legacy labels', () {
    expect(normalizeComplianceStatus('no_obvious_issue'), 'no_obvious_issue');
    expect(normalizeComplianceStatus('check_label'), 'check_label');
    expect(normalizeComplianceStatus('insufficient_info'), 'insufficient_info');
    expect(normalizeComplianceStatus('合规'), 'no_obvious_issue');
    expect(normalizeComplianceStatus('不合规'), 'check_label');
    expect(normalizeComplianceStatus('適合'), 'no_obvious_issue');
    expect(normalizeComplianceStatus('compliant'), 'no_obvious_issue');
    expect(normalizeComplianceStatus(''), 'insufficient_info');
  });

  test('normalizes processing levels', () {
    expect(normalizeProcessingLevel('light'), 'light');
    expect(normalizeProcessingLevel('Low'), 'light');
    expect(normalizeProcessingLevel('中度加工'), 'medium');
    expect(normalizeProcessingLevel('高度加工'), 'high');
    expect(normalizeProcessingLevel('超加工'), 'high');
    expect(normalizeProcessingLevel('不明'), 'unknown');
  });

  test('normalizes risk levels and maps legacy additive', () {
    expect(normalizeRiskLevel('high'), 'high');
    expect(normalizeRiskLevel('safe'), 'safe');
    expect(normalizeRiskLevel('additive'), 'caution');
    expect(normalizeRiskLevel('caution'), 'caution');
    expect(normalizeRiskLevel(''), 'normal');
  });
}
