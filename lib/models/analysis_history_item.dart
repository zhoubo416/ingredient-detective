import 'ingredient_analysis.dart';

import 'meal.dart';

sealed class HistoryEntry {
  String get id;
  DateTime get createdAt;

  static List<HistoryEntry> parse(Map<String, dynamic> payload) =>
      <HistoryEntry>[
        for (final row in payload['items'] ?? [])
          AnalysisHistoryItem.fromMap(row),
        for (final row in payload['meals'] ?? []) MealHistoryItem.fromMap(row),
      ]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
}

class MealHistoryItem implements HistoryEntry {
  final Meal meal;
  @override
  String get id => meal.id!;
  @override
  final DateTime createdAt;
  MealHistoryItem.fromMap(Map<String, dynamic> row)
    : createdAt = DateTime.parse(row['createdAt']),
      meal = Meal.fromMap(
        row['result'],
        id: row['id'] as String,
        portions: row['portions'],
        included: row['included'] != false,
        eatenAt: DateTime.parse(row['createdAt']),
        type: MealType.fromRecord(
          row['mealType'],
          DateTime.parse(row['createdAt']),
        ),
      );
}

class AnalysisHistoryItem implements HistoryEntry {
  @override
  final String id;
  final String sourceType;
  final String? imageFilename;
  final List<String> ingredientLines;
  final String? rawOcrText;
  final String foodName;
  final double healthScore;
  @override
  final DateTime createdAt;
  final FoodAnalysisResult result;

  AnalysisHistoryItem({
    required this.id,
    required this.sourceType,
    required this.imageFilename,
    required this.ingredientLines,
    required this.rawOcrText,
    required this.foodName,
    required this.healthScore,
    required this.createdAt,
    required this.result,
  });

  factory AnalysisHistoryItem.fromMap(Map<String, dynamic> map) {
    return AnalysisHistoryItem(
      id: map['id']?.toString() ?? '',
      sourceType: map['sourceType']?.toString() ?? 'manual',
      imageFilename: map['imageFilename']?.toString(),
      ingredientLines: (map['ingredientLines'] as List<dynamic>? ?? [])
          .map((item) => item.toString())
          .toList(),
      rawOcrText: map['rawOcrText']?.toString(),
      foodName: map['foodName']?.toString() ?? '',
      healthScore: (map['healthScore'] as num?)?.toDouble() ?? 0.0,
      createdAt:
          DateTime.tryParse(map['createdAt']?.toString() ?? '') ??
          DateTime.now(),
      result: FoodAnalysisResult.fromMap(
        Map<String, dynamic>.from(map['result'] as Map? ?? {}),
      ),
    );
  }
}
