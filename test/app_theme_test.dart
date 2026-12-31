import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ingredient_detective/l10n/app_localizations.dart';
import 'package:ingredient_detective/theme/analysis_tone.dart';
import 'package:ingredient_detective/theme/app_style.dart';

void expectReadable(Color foreground, Color background) {
  final a = foreground.computeLuminance();
  final b = background.computeLuminance();
  final contrast = (math.max(a, b) + .05) / (math.min(a, b) + .05);
  expect(
    contrast,
    greaterThanOrEqualTo(4.5),
    reason: '$foreground on $background',
  );
}

void main() {
  test('Text remains readable on controls, cards and both scan modes', () {
    final theme = AppTheme.light();
    final colors = theme.colorScheme;
    expectReadable(colors.onPrimary, colors.primary);
    expectReadable(colors.onSecondaryContainer, colors.secondaryContainer);
    expectReadable(AppColors.primary, AppColors.primaryPale);
    expectReadable(AppColors.primary, AppColors.primarySoft);
    for (final bg in [
      colors.surface,
      theme.scaffoldBackgroundColor,
      AppColors.surfaceMuted,
    ]) {
      expectReadable(AppText.pageTitle.color!, bg);
      expectReadable(AppText.body.color!, bg);
      expectReadable(AppText.caption.color!, bg);
    }
    for (final bg in AppDecorations.panelGradient.colors) {
      expectReadable(Colors.white, bg);
      expectReadable(AppText.panelBody.color!, bg);
      expectReadable(AppColors.accent, bg);
      expectReadable(
        AppText.panelBody.color!,
        Color.alphaBlend(AppDecorations.ghost().color!, bg),
      );
    }
    for (final bg in AppDecorations.mealGradient.colors) {
      expectReadable(AppColors.ink, bg);
      expectReadable(AppColors.panelStart, bg);
    }
  });

  test('Scores keep their labels and readable tints at each threshold', () {
    final l = lookupAppLocalizations(const Locale('zh'));
    for (final (score, label) in [
      (3.9, l.analysis_scorePoor),
      (4.0, l.analysis_scoreFair),
      (6.0, l.analysis_scoreGood),
      (8.0, l.analysis_scoreExcellent),
    ]) {
      final tone = scoreTone(l, score);
      expect(tone.label, label);
      expectReadable(tone.color, tone.softColor);
    }
  });
}
