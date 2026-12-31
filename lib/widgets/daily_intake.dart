import 'package:flutter/material.dart';

import '../l10n/strings.dart';
import '../models/analysis_history_item.dart';
import '../theme/app_style.dart';

class DailyIntake {
  final int count;
  final double kcal, protein, carbs, fat;
  const DailyIntake._(
    this.count,
    this.kcal,
    this.protein,
    this.carbs,
    this.fat,
  );

  factory DailyIntake.forDay(Iterable<HistoryEntry> records, DateTime day) {
    final meals = records
        .whereType<MealHistoryItem>()
        .where(
          (record) =>
              record.meal.included &&
              DateUtils.isSameDay(record.createdAt.toLocal(), day),
        )
        .toList();
    double total(String key) =>
        meals.fold<double>(0, (sum, entry) => sum + entry.meal.total(key));
    return DailyIntake._(
      meals.length,
      total('kcal'),
      total('protein'),
      total('carbs'),
      total('fat'),
    );
  }
}

class DailyIntakeCard extends StatelessWidget {
  final DateTime day;
  final DailyIntake intake;
  final ValueChanged<DateTime> onDay;
  const DailyIntakeCard({
    super.key,
    required this.day,
    required this.intake,
    required this.onDay,
  });

  @override
  Widget build(BuildContext context) {
    final today = DateUtils.dateOnly(DateTime.now());
    final current = DateUtils.isSameDay(day, today);
    final date = day.year == today.year
        ? MaterialLocalizations.of(context).formatMediumDate(day)
        : MaterialLocalizations.of(context).formatShortDate(day);
    return Container(
      decoration: AppDecorations.panel(radius: 18),
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 16),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                color: Colors.white,
                disabledColor: Colors.white38,
                tooltip: context.strings.meal_prev,
                icon: const Icon(Icons.chevron_left),
                onPressed: day.isAfter(DateTime(2000))
                    ? () => onDay(DateUtils.addDaysToDate(day, -1))
                    : null,
              ),
              Expanded(
                child: TextButton.icon(
                  style: TextButton.styleFrom(foregroundColor: Colors.white),
                  icon: const Icon(Icons.calendar_today_outlined, size: 16),
                  label: Text(date),
                  onPressed: () async {
                    final selected = await showDatePicker(
                      context: context,
                      initialDate: day,
                      firstDate: DateTime(2000),
                      lastDate: today,
                    );
                    if (context.mounted && selected != null) onDay(selected);
                  },
                ),
              ),
              IconButton(
                color: Colors.white,
                disabledColor: Colors.white38,
                tooltip: context.strings.meal_next,
                icon: const Icon(Icons.chevron_right),
                onPressed: day.isBefore(today)
                    ? () => onDay(DateUtils.addDaysToDate(day, 1))
                    : null,
              ),
            ],
          ),
          Text(
            current
                ? context.strings.meal_today(intake.count)
                : context.strings.meal_day(intake.count),
            style: AppText.panelBody,
          ),
          const SizedBox(height: 4),
          Text(
            context.strings.meal_estimate(intake.kcal.round()),
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              color: AppColors.accent,
            ),
          ),
          const Divider(height: 24, color: Colors.white24),
          Row(
            children: [
              for (final pair in {
                context.strings.meal_protein: intake.protein,
                context.strings.meal_carbs: intake.carbs,
                context.strings.meal_fat: intake.fat,
              }.entries)
                Expanded(
                  child: Column(
                    children: [
                      Text(pair.key, style: AppText.panelBody),
                      Text(
                        '${pair.value.toStringAsFixed(1)} g',
                        style: AppText.sectionTitle.copyWith(
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
