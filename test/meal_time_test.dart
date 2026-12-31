import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ingredient_detective/l10n/app_localizations.dart';
import 'package:ingredient_detective/models/meal.dart';
import 'package:ingredient_detective/utils/meal_photo_time.dart';
import 'package:ingredient_detective/widgets/meal_time_picker.dart';

void main() {
  test('reads original JPEG time including UTC offset', () async {
    // Synthetic JPEG header with DateTimeOriginal and OffsetTimeOriginal.
    final photo = base64Decode(
      '/9j/4AAQSkZJRgABAQAAAQABAAD/4QBcRXhpZgAATU0AKgAAAAgAAYdpAAQAAAABAAAAGgAAAAAAApADAAIAAAAUAAAAOJARAAIAAAAHAAAATAAAAAAyMDI0OjAyOjI5IDA4OjE1OjAwACswODowMAAA/9k=',
    );
    expect(
      (await mealPhotoTime(photo))?.toUtc(),
      DateTime.utc(2024, 2, 29, 0, 15),
    );
    expect(await mealPhotoTime(base64Decode('/9j/2Q==')), isNull);
  });
  test('missing zone uses local clock and invalid dates fall back', () {
    expect(
      parseMealPhotoTime('2024:02:29 08:15:00', null),
      DateTime(2024, 2, 29, 8, 15),
    );
    expect(parseMealPhotoTime('2023:02:29 08:15:00', null), isNull);
    expect(parseMealPhotoTime('2099:02:28 08:15:00', null), isNull);
    expect(parseMealPhotoTime(null, null), isNull);
  });
  test('changing date keeps manual meal, changing time reclassifies', () {
    final meal = Meal.fromMap(
      {
        'title': '饭',
        'items': [
          {
            'name': '饭',
            'grams': 100,
            'kcal': 120,
            'low': 100,
            'high': 140,
            'protein': 3,
            'fat': 1,
            'carbs': 25,
          },
        ],
      },
      type: MealType.snack,
      eatenAt: DateTime(2024, 1, 3, 8),
    );
    meal.reschedule(DateTime(2024, 1, 2, 8));
    expect(meal.type, MealType.snack);
    meal.reschedule(DateTime(2024, 1, 2, 12));
    expect(meal.type, MealType.lunch);
    expect(meal.eatenAt, DateTime(2024, 1, 2, 12));
  });
  testWidgets('select another day and confirm without changing time', (
    tester,
  ) async {
    DateTime? edited;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('zh'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: MealTimePicker(
            value: DateTime(2024, 2, 15, 12, 15),
            onChanged: (v) => edited = v,
          ),
        ),
      ),
    );
    for (final target in [
      find.text('用餐时间'),
      find.byIcon(Icons.calendar_today_outlined),
      find.text('14'),
      find.text('确定').last,
      find.text('确定'),
    ]) {
      await tester.tap(target);
      await tester.pumpAndSettle();
    }
    expect(edited, DateTime(2024, 2, 14, 12, 15));
  });
}
