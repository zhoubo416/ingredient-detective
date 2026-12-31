class ScoreBreakdownItem {
  final String code;
  final double delta;
  final String detail;

  ScoreBreakdownItem({
    required this.code,
    required this.delta,
    this.detail = '',
  });

  factory ScoreBreakdownItem.fromMap(Map<String, dynamic> map) {
    return ScoreBreakdownItem(
      code: _asString(map['code']),
      delta: _asDouble(map['delta'], 0),
      detail: _asString(map['detail']),
    );
  }

  Map<String, dynamic> toMap() {
    return {'code': code, 'delta': delta, 'detail': detail};
  }
}

class IngredientAnalysis {
  final String ingredientName;
  final String category; // additive / natural / base
  final String function;
  final String nutritionalValue;
  final String riskLevel; // high / caution / safe / normal
  final String riskReason;
  final String negativeImpact;
  final String actionableAdvice;
  final bool isAdditive;
  final int position;
  final String? ruleId;
  final String? basis;
  final bool verified;

  IngredientAnalysis({
    required this.ingredientName,
    this.category = 'natural',
    required this.function,
    required this.nutritionalValue,
    this.riskLevel = 'normal',
    this.riskReason = '',
    this.negativeImpact = '',
    this.actionableAdvice = '',
    this.isAdditive = false,
    this.position = 0,
    this.ruleId,
    this.basis,
    this.verified = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'ingredientName': ingredientName,
      'category': category,
      'function': function,
      'nutritionalValue': nutritionalValue,
      'riskLevel': riskLevel,
      'riskReason': riskReason,
      'negativeImpact': negativeImpact,
      'actionableAdvice': actionableAdvice,
      'isAdditive': isAdditive,
      'position': position,
      'ruleId': ruleId,
      'basis': basis,
      'verified': verified,
    };
  }

  factory IngredientAnalysis.fromMap(Map<String, dynamic> map) {
    final name = _normalizeIngredientName(
      _asString(
        map['ingredientName'] ??
            map['name'] ??
            map['ingredient'] ??
            map['title'],
      ),
    );

    final isAdditive = _asBool(map['isAdditive'] ?? map['is_additive']);
    final category = _normalizeCategory(map['category'], isAdditive);

    return IngredientAnalysis(
      ingredientName: name,
      category: category,
      function: _asString(map['function'] ?? map['role']),
      nutritionalValue: _asString(map['nutritionalValue'] ?? map['nutrition']),
      riskLevel: _normalizeRiskLevel(map['riskLevel'] ?? map['risk_level']),
      riskReason: _asString(map['riskReason'] ?? map['risk_reason']),
      negativeImpact: _asString(map['negativeImpact'] ?? map['negative_impact']),
      actionableAdvice: _asString(
        map['actionableAdvice'] ?? map['actionable_advice'] ?? map['advice'],
      ),
      isAdditive: isAdditive,
      position: (map['position'] as num?)?.toInt() ?? 0,
      ruleId: _asNullableString(map['ruleId'] ?? map['rule_id']),
      basis: _asNullableString(map['basis']),
      verified: _asBool(map['verified']),
    );
  }
}

class ComplianceAnalysis {
  final String status; // no_obvious_issue / check_label / insufficient_info
  final String description;
  final List<String> issues;

  ComplianceAnalysis({
    required this.status,
    required this.description,
    required this.issues,
  });

  Map<String, dynamic> toMap() {
    return {'status': status, 'description': description, 'issues': issues};
  }

  factory ComplianceAnalysis.fromMap(Map<String, dynamic> map) {
    return ComplianceAnalysis(
      status: _asString(map['status']),
      description: _asString(map['description']),
      issues: _asStringList(map['issues']),
    );
  }
}

class ProcessingAnalysis {
  final String level; // light / medium / high / unknown
  final String description;
  final double score; // 1-5

  ProcessingAnalysis({
    required this.level,
    required this.description,
    required this.score,
  });

  Map<String, dynamic> toMap() {
    return {'level': level, 'description': description, 'score': score};
  }

  factory ProcessingAnalysis.fromMap(Map<String, dynamic> map) {
    return ProcessingAnalysis(
      level: _asString(map['level']),
      description: _asString(map['description']),
      score: _asDouble(map['score'], 1.0),
    );
  }
}

class FoodAnalysisResult {
  final int schemaVersion;
  final String foodName;
  final List<IngredientAnalysis> ingredients;
  final double healthScore;
  final String scoreVersion;
  final List<ScoreBreakdownItem> scoreBreakdown;
  final ComplianceAnalysis compliance;
  final ProcessingAnalysis processing;
  final String overallAssessment;
  final String recommendations;
  final bool personalized;
  final List<String> warnings;
  final String detailedStatus; // pending / complete / failed
  final String detailedError;
  final DateTime analysisTime;
  final String? analysisId;
  final String rawMarkdown;

  FoodAnalysisResult({
    this.schemaVersion = 1,
    required this.foodName,
    required this.ingredients,
    required this.healthScore,
    this.scoreVersion = '',
    this.scoreBreakdown = const [],
    required this.compliance,
    required this.processing,
    required this.overallAssessment,
    required this.recommendations,
    this.personalized = false,
    this.warnings = const [],
    this.detailedStatus = 'complete',
    this.detailedError = '',
    required this.analysisTime,
    this.analysisId,
    this.rawMarkdown = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'schemaVersion': schemaVersion,
      'foodName': foodName,
      'ingredients': ingredients.map((ingredient) => ingredient.toMap()).toList(),
      'healthScore': healthScore,
      'scoreVersion': scoreVersion,
      'scoreBreakdown': scoreBreakdown.map((item) => item.toMap()).toList(),
      'compliance': compliance.toMap(),
      'processing': processing.toMap(),
      'overallAssessment': overallAssessment,
      'recommendations': recommendations,
      'personalized': personalized,
      'warnings': warnings,
      'detailedStatus': detailedStatus,
      'detailedError': detailedError,
      'analysisTime': analysisTime.toIso8601String(),
      'analysisId': analysisId,
      'rawMarkdown': rawMarkdown,
    };
  }

  factory FoodAnalysisResult.fromMap(Map<String, dynamic> map) {
    final input = map['result'] is Map
        ? Map<String, dynamic>.from(map['result'] as Map)
        : map;

    return FoodAnalysisResult(
      schemaVersion: (input['schemaVersion'] as num?)?.toInt() ??
          (input['schema_version'] as num?)?.toInt() ??
          1,
      foodName: _asString(input['foodName'] ?? input['food_name']),
      ingredients: _parseIngredients(input['ingredients']),
      healthScore: _asDouble(
        input['healthScore'] ?? input['health_score'],
        0.0,
      ),
      scoreVersion:
          _asString(input['scoreVersion'] ?? input['score_version']),
      scoreBreakdown: _parseScoreBreakdown(
        input['scoreBreakdown'] ?? input['score_breakdown'],
      ),
      compliance: ComplianceAnalysis.fromMap(
        _asMap(input['compliance'] ?? input['compliance_analysis']),
      ),
      processing: ProcessingAnalysis.fromMap(
        _asMap(input['processing'] ?? input['processing_analysis']),
      ),
      overallAssessment: _asString(
        input['overallAssessment'] ?? input['overall_assessment'],
      ),
      recommendations: _asString(input['recommendations']),
      personalized: input['personalized'] == true,
      warnings: _asStringList(input['warnings']),
      detailedStatus: _normalizeDetailedStatus(
        input['detailedStatus'] ?? input['detailed_status'],
      ),
      detailedError: _asString(
        input['detailedError'] ?? input['detailed_error'],
      ),
      analysisTime: _asDateTime(
        input['analysisTime'] ?? input['analysis_time'],
      ),
      analysisId: _asNullableString(
        input['analysisId'] ?? map['id'] ?? input['analysis_id'],
      ),
      rawMarkdown: _asString(input['rawMarkdown'] ?? input['raw_markdown']),
    );
  }

  static List<IngredientAnalysis> _parseIngredients(dynamic value) {
    if (value is! List) return const [];

    final items = <IngredientAnalysis>[];
    final seenNames = <String>{};

    for (final item in value) {
      if (item is String) {
        final name = _normalizeIngredientName(item.trim());
        if (name.isEmpty) continue;
        if (!seenNames.add(name)) continue;
        items.add(
          IngredientAnalysis(
            ingredientName: name,
            function: '',
            nutritionalValue: '',
            position: items.length + 1,
          ),
        );
        continue;
      }

      if (item is Map) {
        final parsed = IngredientAnalysis.fromMap(
          Map<String, dynamic>.from(item),
        );
        final name = _normalizeIngredientName(parsed.ingredientName);
        if (name.isEmpty) continue;
        if (!seenNames.add(name)) continue;
        items.add(
          IngredientAnalysis(
            ingredientName: name,
            category: parsed.category,
            function: parsed.function,
            nutritionalValue: parsed.nutritionalValue,
            riskLevel: parsed.riskLevel,
            riskReason: parsed.riskReason,
            negativeImpact: parsed.negativeImpact,
            actionableAdvice: parsed.actionableAdvice,
            isAdditive: parsed.isAdditive,
            position: parsed.position > 0 ? parsed.position : items.length + 1,
            ruleId: parsed.ruleId,
            basis: parsed.basis,
            verified: parsed.verified,
          ),
        );
      }
    }
    return items;
  }

  static List<ScoreBreakdownItem> _parseScoreBreakdown(dynamic value) {
    if (value is! List) return const [];
    return value
        .whereType<Map>()
        .map((item) => ScoreBreakdownItem.fromMap(
              Map<String, dynamic>.from(item),
            ))
        .where((item) => item.code.isNotEmpty)
        .toList();
  }
}

String _asString(dynamic value, [String fallback = '']) {
  if (value == null) return fallback;
  final text = value.toString().trim();
  return text.isEmpty ? fallback : text;
}

String? _asNullableString(dynamic value) {
  final text = _asString(value);
  return text.isEmpty ? null : text;
}

double _asDouble(dynamic value, [double fallback = 0.0]) {
  if (value is num) return value.toDouble();
  if (value is String) {
    final parsed = double.tryParse(value.trim());
    if (parsed != null) return parsed;
  }
  return fallback;
}

bool _asBool(dynamic value, [bool fallback = false]) {
  if (value is bool) return value;
  if (value is num) return value != 0;
  if (value is String) {
    final text = value.trim().toLowerCase();
    if (text == 'true' || text == '1' || text == 'yes') return true;
    if (text == 'false' || text == '0' || text == 'no') return false;
  }
  return fallback;
}

DateTime _asDateTime(dynamic value) {
  if (value is DateTime) return value;
  if (value is String) {
    final parsed = DateTime.tryParse(value);
    if (parsed != null) return parsed;
  }
  return DateTime.now();
}

Map<String, dynamic> _asMap(dynamic value) {
  if (value is Map) return Map<String, dynamic>.from(value);
  return const {};
}

List<String> _asStringList(dynamic value) {
  if (value is List) {
    return value
        .map((item) => item.toString().trim())
        .where((item) => item.isNotEmpty)
        .toList();
  }
  if (value is String && value.trim().isNotEmpty) {
    return [value.trim()];
  }
  return const [];
}

String _normalizeIngredientName(String input) {
  return input
      .replaceAll(RegExp(r'^(配料表?|产品配料|成分|主要成分|原料)[：:\s]*'), '')
      .replaceAll(RegExp(r'^[•·\-\d.\s]+'), '')
      .replaceAll(RegExp(r'[()（）\[\]【】]'), '')
      .trim();
}

String _normalizeRiskLevel(dynamic value) {
  final text = _asString(value, 'normal').toLowerCase();
  switch (text) {
    case 'high':
    case 'caution':
    case 'safe':
    case 'normal':
      return text;
    case 'additive':
      return 'caution';
    default:
      return 'normal';
  }
}

String _normalizeCategory(dynamic value, bool isAdditive) {
  final text = _asString(value).toLowerCase();
  if (text == 'additive' || text == 'natural' || text == 'base') {
    return text;
  }
  return isAdditive ? 'additive' : 'natural';
}

String _normalizeDetailedStatus(dynamic value) {
  final text = _asString(value, 'complete').toLowerCase();
  switch (text) {
    case 'complete':
    case 'failed':
    case 'pending':
      return text;
    default:
      return 'complete';
  }
}
