import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ingredient_detective/l10n/app_localizations.dart';
import 'package:ingredient_detective/models/analysis_history_item.dart';
import 'package:ingredient_detective/models/meal.dart';
import 'package:ingredient_detective/pages/meal_page.dart';
import 'package:ingredient_detective/widgets/daily_intake.dart';

void main() {
  test('local meal windows and manually selected categories', () {
    for (final pair in {
      4: 'snack',
      5: 'breakfast',
      9: 'breakfast',
      10: 'snack',
      11: 'lunch',
      13: 'lunch',
      14: 'snack',
      16: 'snack',
      17: 'dinner',
      20: 'dinner',
      21: 'snack',
      23: 'snack',
    }.entries) {
      final time = DateTime(2026, 12, 23, pair.key);
      expect(MealType.fromRecord(null, time.toUtc()).name, pair.value);
      expect(MealType.fromRecord('lunch', time.toUtc()), MealType.lunch);
    }
  });

  const item = {
    'name': '米饭',
    'grams': 100,
    'kcal': 120,
    'low': 100,
    'high': 140,
    'protein': 3,
    'fat': 0.4,
    'carbs': 26,
  };

  test(
    'old and edited history restore by original index even for duplicate names',
    () {
      final row = {
        'id': 'a',
        'createdAt': '2026-12-01T00:00:00Z',
        'result': {
          'title': '午餐',
          'items': [item, item],
        },
      };
      final records = HistoryEntry.parse({
        'meals': [
          row,
          {
            ...row,
            'id': 'b',
            'createdAt': '2026-12-02T00:00:00Z',
            'portions': [null, 50],
          },
        ],
      });
      final meal = (records.first as MealHistoryItem).meal;
      expect(meal.id, 'b');
      expect(meal.total('kcal'), 60);
      expect(meal.portions, [null, 50]);
      expect(meal.preset, 0.5);
      meal.restore();
      expect(meal.portions, [100, 100]);
      expect((records.last as MealHistoryItem).meal.adjusted, false);
    },
  );

  test(
    'daily intake uses local midnight, saved weights and included meals only',
    () {
      final day = DateTime(2026, 12, 23);
      Map<String, dynamic> row(DateTime at) => {
        'id': 'x',
        'createdAt': at.toUtc().toIso8601String(),
        'result': {
          'title': '饭',
          'items': [item],
        },
      };
      final entries = HistoryEntry.parse({
        'meals': [
          row(day.subtract(const Duration(seconds: 1))),
          {
            ...row(day),
            'portions': [50],
          },
          {...row(day), 'included': false},
          row(DateTime(2026, 12, 23, 23, 59)),
          row(DateTime(2026, 12, 24)),
        ],
      });
      final intake = DailyIntake.forDay(entries, day);
      expect(intake.count, 2);
      expect(intake.kcal, 180);
      expect(intake.protein, 4.5);
      expect(intake.carbs, 39);
      expect(intake.fat, closeTo(0.6, 0.001));
      entries.removeWhere((e) => e.createdAt.toLocal().hour == 23);
      expect(DailyIntake.forDay(entries, day).kcal, 60);
    },
  );

  testWidgets(
    'daily summary moves to the prior day and cannot advance past today',
    (tester) async {
      final today = DateUtils.dateOnly(DateTime.now());
      DateTime? chosen;
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('zh'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SizedBox(
              width: 290,
              child: DailyIntakeCard(
                day: today,
                intake: DailyIntake.forDay([], today),
                onDay: (day) => chosen = day,
              ),
            ),
          ),
        ),
      );
      expect(find.text('约 0 kcal'), findsOneWidget);
      await tester.tap(find.byTooltip('后一天'));
      expect(chosen, isNull);
      await tester.tap(find.byTooltip('前一天'));
      expect(chosen, DateUtils.addDaysToDate(today, -1));
    },
  );

  testWidgets('edits persist in order and a failed write can be retried', (
    tester,
  ) async {
    final meal = Meal.fromMap({
      'title': '餐食',
      'items': [item],
    }, id: 'a');
    final first = Completer<void>();
    final writes = <List<double?>>[];
    final flags = <bool>[];
    final types = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('zh'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            child: MealResult(
              meal: meal,
              fromHistory: true,
              save: (id, values, included, type, eatenAt) async {
                writes.add(values);
                flags.add(included);
                types.add(type);
                if (writes.length == 1) await first.future;
                if (writes.length == 2) throw Exception('offline');
              },
            ),
          ),
        ),
      ),
    );
    for (final label in ['半份', '一份', '两份']) {
      await tester.ensureVisible(find.text(label));
      await tester.tap(find.text(label));
      await tester.pump();
    }
    expect(writes, [
      [50],
    ]);
    first.complete();
    await tester.pumpAndSettle();
    expect(writes, [
      [50],
      [200],
    ]);
    final retry = find.textContaining('点此重试');
    await tester.ensureVisible(retry);
    await tester.tap(retry);
    await tester.pumpAndSettle();
    expect(writes.last, [200]);
    expect(writes.length, 3);
    expect(retry, findsNothing);
    final toggle = find.text('计入当日摄入');
    await tester.ensureVisible(toggle);
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('午餐'));
    await tester.tap(find.text('午餐'));
    await tester.pumpAndSettle();
    expect(types.last, 'lunch');
    expect(flags.last, false);
    expect(writes.last, [200]);
    expect(find.textContaining('仅保留估算记录'), findsOneWidget);
  });

  test('legacy responses never show stale personalized text after removal', () {
    final meal = Meal.fromMap({
      'title': '午餐',
      'personalized': true,
      'advice': '原餐建议',
      'items': [
        item,
        {...item, 'name': '面包'},
      ],
    });
    meal.items.removeLast();
    expect(meal.hasPersonalAdvice, isFalse);
    expect(
      meal.adviceFor(lookupAppLocalizations(const Locale('zh'))),
      contains('米饭'),
    );
    expect(
      meal.adviceFor(lookupAppLocalizations(const Locale('zh'))),
      isNot(contains('原餐建议')),
    );
  });

  test('a changed meal with equal focus uses the neutral suggestion', () {
    final meal = Meal.fromMap({
      'title': '午餐',
      'focus': 'protein',
      'portionTips': {'same': '搭配建议'},
      'items': [
        item,
        {...item, 'name': '面包'},
      ],
    });
    meal.items.first.grams = 150;
    meal.items.last.grams = 50;
    expect(
      meal.adviceFor(lookupAppLocalizations(const Locale('zh'))),
      contains('基本相同。搭配建议'),
    );
    expect(meal.hasPersonalAdvice, isFalse);
  });
  testWidgets(
    'portion, edit, remove and undo recompute nutrients from original values',
    (tester) async {
      final meal = Meal.fromMap({
        'title': '午餐',
        'personalized': true,
        'focus': 'carbs',
        'portionTips': {
          'less': '按个人计划安排主食。',
          'more': '留意其他餐的主食分量。',
          'same': '留意搭配。',
        },
        'advice': '原餐建议',
        'items': [
          item,
          {...item, 'name': '杂粮饭'},
        ],
      });
      await tester.binding.setSurfaceSize(const Size(340, 950));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('zh'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SingleChildScrollView(child: MealResult(meal: meal)),
          ),
        ),
      );
      Future<void> tap(String text) async {
        await tester.ensureVisible(find.text(text));
        await tester.pumpAndSettle();
        await tester.tap(find.text(text));
        await tester.pumpAndSettle();
      }

      double top(String text) => tester.getTopLeft(find.text(text)).dy;
      expect(top('约 240 kcal'), lessThan(top('专属饮食建议')));
      expect(top('原餐建议'), lessThan(top('蛋白质')));
      await tap('半份');
      expect(
        find.textContaining('当前碳水约 26.0 克，比原餐少 26.0 克。按个人计划安排主食。'),
        findsOneWidget,
      );
      expect(find.text('原餐建议'), findsNothing);
      expect(find.text('约 120 kcal'), findsOneWidget);
      expect(meal.total('low'), 100);
      await tap('两份');
      expect(meal.total('protein'), 12);
      expect(find.textContaining('比原餐多 52.0 克。留意其他餐的主食分量。'), findsOneWidget);
      await tap('一份');
      expect(find.text('原餐建议'), findsOneWidget);
      await tap('米饭');
      await tester.enterText(find.byType(TextFormField), '0');
      await tap('确定');
      expect(find.textContaining('请输入'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField), '50');
      await tester.pumpAndSettle();
      expect(find.text('50'), findsOneWidget);
      await tap('确定');
      expect(find.byType(AlertDialog), findsNothing);
      expect(meal.total('kcal'), 180);
      expect(find.textContaining('当前碳水约 39.0 克'), findsOneWidget);
      await tester.ensureVisible(find.byTooltip('移除').last);
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('移除').last);
      await tester.pumpAndSettle();
      expect(meal.total('kcal'), 60);
      expect(find.textContaining('当前碳水约 13.0 克'), findsOneWidget);
      await tap('撤销');
      expect(find.textContaining('当前碳水约 39.0 克'), findsOneWidget);
      expect(meal.total('kcal'), 180);
    },
  );
}
