import 'ingredient_analysis.dart';
import 'usage_status.dart';

/// 流式分析事件。
sealed class AnalysisEvent {
  const AnalysisEvent();
}

class AnalysisMetaEvent extends AnalysisEvent {
  final String requestId;
  final bool cached;
  final UsageStatus? quota;

  AnalysisMetaEvent({
    required this.requestId,
    required this.cached,
    this.quota,
  });

  factory AnalysisMetaEvent.fromMap(Map<String, dynamic> map) {
    final quotaRaw = map['quota'];
    return AnalysisMetaEvent(
      requestId: map['requestId']?.toString() ?? '',
      cached: map['cached'] == true,
      quota: quotaRaw is Map
          ? UsageStatus.fromMap(Map<String, dynamic>.from(quotaRaw))
          : null,
    );
  }
}

class AnalysisStageEvent extends AnalysisEvent {
  final String stage;

  AnalysisStageEvent(this.stage);

  factory AnalysisStageEvent.fromMap(Map<String, dynamic> map) {
    return AnalysisStageEvent(map['stage']?.toString() ?? '');
  }
}

class AnalysisOcrEvent extends AnalysisEvent {
  final List<String> ingredientLines;

  AnalysisOcrEvent(this.ingredientLines);

  factory AnalysisOcrEvent.fromMap(Map<String, dynamic> map) {
    return AnalysisOcrEvent(
      (map['ingredientLines'] as List<dynamic>? ?? const [])
          .map((item) => item.toString())
          .toList(),
    );
  }
}

class AnalysisHeaderEvent extends AnalysisEvent {
  final String foodName;
  final ComplianceAnalysis compliance;
  final ProcessingAnalysis processing;
  final String overallAssessment;

  AnalysisHeaderEvent({
    required this.foodName,
    required this.compliance,
    required this.processing,
    required this.overallAssessment,
  });

  factory AnalysisHeaderEvent.fromMap(Map<String, dynamic> map) {
    return AnalysisHeaderEvent(
      foodName: map['foodName']?.toString() ?? '',
      compliance: ComplianceAnalysis.fromMap(
        map['compliance'] is Map
            ? Map<String, dynamic>.from(map['compliance'] as Map)
            : const {},
      ),
      processing: ProcessingAnalysis.fromMap(
        map['processing'] is Map
            ? Map<String, dynamic>.from(map['processing'] as Map)
            : const {},
      ),
      overallAssessment: map['overallAssessment']?.toString() ?? '',
    );
  }
}

class AnalysisSummaryEvent extends AnalysisEvent {
  final String recommendations;
  final List<String> warnings;
  final bool personalized;

  AnalysisSummaryEvent.fromMap(Map<String, dynamic> map)
    : recommendations = map['recommendations']?.toString().trim() ?? '',
      warnings = map['warnings'] is List
          ? (map['warnings'] as List)
                .whereType<String>()
                .map((warning) => warning.trim())
                .where((warning) => warning.isNotEmpty)
                .toList()
          : const [],
      personalized = map['personalized'] == true;
}

class AnalysisIngredientEvent extends AnalysisEvent {
  final int index;
  final IngredientAnalysis ingredient;

  AnalysisIngredientEvent({required this.index, required this.ingredient});

  factory AnalysisIngredientEvent.fromMap(Map<String, dynamic> map) {
    return AnalysisIngredientEvent(
      index: (map['index'] as num?)?.toInt() ?? 0,
      ingredient: IngredientAnalysis.fromMap(
        map['ingredient'] is Map
            ? Map<String, dynamic>.from(map['ingredient'] as Map)
            : const {},
      ),
    );
  }
}

class AnalysisResultEvent extends AnalysisEvent {
  final String? id;
  final FoodAnalysisResult result;

  /// 服务端在落库后返回的最新配额，比客户端本地减一更准确。
  final UsageStatus? quota;

  AnalysisResultEvent({required this.id, required this.result, this.quota});

  factory AnalysisResultEvent.fromMap(Map<String, dynamic> map) {
    final id = map['id']?.toString();
    final quotaRaw = map['quota'];
    return AnalysisResultEvent(
      id: id == null || id.isEmpty ? null : id,
      result: FoodAnalysisResult.fromMap(
        map['result'] is Map
            ? Map<String, dynamic>.from(map['result'] as Map)
            : const {},
      ),
      quota: quotaRaw is Map
          ? UsageStatus.fromMap(Map<String, dynamic>.from(quotaRaw))
          : null,
    );
  }
}

class AnalysisErrorEvent extends AnalysisEvent {
  final String code;

  AnalysisErrorEvent(this.code);

  factory AnalysisErrorEvent.fromMap(Map<String, dynamic> map) {
    return AnalysisErrorEvent(map['code']?.toString() ?? 'analysis_failed');
  }
}

class AnalysisDoneEvent extends AnalysisEvent {
  const AnalysisDoneEvent();
}
