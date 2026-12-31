import '../l10n/app_localizations.dart';

enum MealType {
  breakfast,
  lunch,
  dinner,
  snack;

  String label(AppLocalizations l) => switch (this) {
    breakfast => l.meal_breakfast,
    lunch => l.meal_lunch,
    dinner => l.meal_dinner,
    snack => l.meal_snack,
  };

  static MealType at(DateTime time) => switch (time.toLocal().hour) {
    >= 5 && < 10 => breakfast,
    >= 11 && < 14 => lunch,
    >= 17 && < 21 => dinner,
    _ => snack,
  };

  static MealType fromRecord(Object? stored, DateTime time) =>
      values.firstWhere((type) => type.name == stored, orElse: () => at(time));
}

/// Nutrient estimates are for the photographed portion. Always scale from the
/// original values so repeated edits never compound rounding.
class MealItem {
  final String name;
  final double originalGrams;
  final Map<String, double> _values;
  late double grams = originalGrams;

  MealItem.fromMap(Map<String, dynamic> json)
    : name = json['name'] as String,
      originalGrams = (json['grams'] as num).toDouble(),
      _values = {
        for (final key in ['kcal', 'low', 'high', 'protein', 'fat', 'carbs'])
          key: (json[key] as num).toDouble(),
      } {
    if (originalGrams <= 0 || name.trim().isEmpty) {
      throw const FormatException();
    }
  }

  double amount(String key) => _values[key]! * grams / originalGrams;
}

class Meal {
  final String? id;
  bool included;
  MealType type;
  DateTime eatenAt;

  void reschedule(DateTime time) {
    if (time.hour != eatenAt.hour || time.minute != eatenAt.minute) {
      type = MealType.at(time);
    }
    eatenAt = time;
  }

  final String title;
  final String advice;
  final bool personalized;
  final List<MealItem> items;
  final String focus;
  final Map<String, String> _tips;
  late final List<MealItem> _original;

  String _focusLabel(AppLocalizations l) => switch (focus) {
    'carbs' => l.meal_carbs,
    'protein' => l.meal_protein,
    'fat' => l.meal_fat,
    _ => l.meal_energy,
  };

  Meal.fromMap(
    Map<String, dynamic> json, {
    this.id,
    this.included = true,
    this.type = MealType.snack,
    DateTime? eatenAt,
    List<dynamic>? portions,
  }) : eatenAt = eatenAt?.toLocal() ?? DateTime.now(),
       title = json['title'] as String,
       advice = json['advice'] as String? ?? '',
       personalized = json['personalized'] == true,
       focus = const {'kcal', 'carbs', 'protein', 'fat'}.contains(json['focus'])
           ? json['focus'] as String
           : 'kcal',
       _tips = Map<String, String>.from(json['portionTips'] ?? const {}),
       items = (json['items'] as List)
           .map((e) => MealItem.fromMap(e))
           .toList() {
    if (items.isEmpty) throw const FormatException();
    _original = List.unmodifiable(items);
    if (portions != null) {
      if (portions.length != items.length || portions.every((v) => v == null)) {
        throw const FormatException('Invalid saved portions');
      }
      for (int i = items.length - 1; i >= 0; i--) {
        final grams = portions[i] as num?;
        if (grams == null) {
          items.removeAt(i);
        } else {
          items[i].grams = grams.toDouble();
        }
      }
    }
  }

  List<double?> get portions => [
    for (final item in _original) items.contains(item) ? item.grams : null,
  ];

  double? get preset {
    for (final scale in [1.0, 0.5, 2.0]) {
      if (items.every((i) => i.grams == i.originalGrams * scale)) return scale;
    }
    return null;
  }

  void restore() {
    items
      ..clear()
      ..addAll(_original);
    for (final item in items) {
      item.grams = item.originalGrams;
    }
  }

  bool get adjusted =>
      items.length != _original.length ||
      items.any((i) => i.grams != i.originalGrams);

  bool get hasPersonalAdvice =>
      personalized && ((!adjusted && advice.isNotEmpty) || _tips.isNotEmpty);

  String adviceFor(AppLocalizations l) {
    if (!adjusted && advice.isNotEmpty) return advice;
    final before = _original.fold<double>(
      0,
      (sum, i) => sum + i._values[focus]!,
    );
    final now = total(focus);
    final unit = focus == 'kcal' ? l.meal_kcal : l.meal_grams;
    final digits = focus == 'kcal' ? 0 : 1;
    final delta = (now - before).abs().toStringAsFixed(digits);
    final same = double.parse(delta) == 0;
    final change = same
        ? l.meal_unchanged
        : now > before
        ? l.meal_more('$delta $unit')
        : l.meal_less('$delta $unit');
    final main = items.reduce(
      (a, b) => a.amount(focus) >= b.amount(focus) ? a : b,
    );
    final direction = same
        ? 'same'
        : now > before
        ? 'more'
        : 'less';
    final label = _focusLabel(l);
    final tip =
        _tips[direction] ??
        (now > 0 ? l.meal_tip(main.name, label) : l.meal_recheck);
    return l.meal_summary(
      '${now.toStringAsFixed(digits)} $unit',
      change,
      label,
      tip,
    );
  }

  double total(String key) =>
      items.fold(0.0, (sum, item) => sum + item.amount(key));
}
