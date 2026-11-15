import type {
  ComplianceStatus,
  FoodAnalysisResult,
  LegacyQuickAnalysisResult,
  ProcessingLevel
} from '~/shared/analysis'

const LEGACY_LABELS: Record<
  string,
  {
    compliance: Record<ComplianceStatus, string>
    processing: Record<ProcessingLevel, string>
  }
> = {
  zh: {
    compliance: {
      no_obvious_issue: '未发现明显问题',
      check_label: '建议核对标签',
      insufficient_info: '信息不足'
    },
    processing: {
      light: '轻度加工',
      medium: '中度加工',
      high: '高度加工',
      unknown: '未知'
    }
  },
  en: {
    compliance: {
      no_obvious_issue: 'No obvious issues found',
      check_label: 'Check the label',
      insufficient_info: 'Not enough information'
    },
    processing: {
      light: 'Lightly processed',
      medium: 'Moderately processed',
      high: 'Highly processed',
      unknown: 'Unknown'
    }
  },
  ja: {
    compliance: {
      no_obvious_issue: '明らかな問題なし',
      check_label: 'ラベルの確認を推奨',
      insufficient_info: '情報不足'
    },
    processing: {
      light: '軽度加工',
      medium: '中度加工',
      high: '高度加工',
      unknown: '不明'
    }
  },
  ko: {
    compliance: {
      no_obvious_issue: '뚜렷한 문제 없음',
      check_label: '라벨 확인 권장',
      insufficient_info: '정보 부족'
    },
    processing: {
      light: '경도 가공',
      medium: '중도 가공',
      high: '고도 가공',
      unknown: '알 수 없음'
    }
  }
}

function labelsFor(lang: string) {
  const primary = lang.split('-')[0]!.toLowerCase()
  return LEGACY_LABELS[primary] ?? LEGACY_LABELS.zh!
}

/** 把 v2 结果投影成 v1.2.x 客户端认识的格式（状态为本地化字符串）。 */
export function toLegacyQuickResult(
  result: FoodAnalysisResult,
  lang: string
): LegacyQuickAnalysisResult {
  const labels = labelsFor(lang)
  return {
    foodName: result.foodName,
    healthScore: result.healthScore,
    overallAssessment: result.overallAssessment,
    compliance: {
      status: labels.compliance[result.compliance.status] ?? labels.compliance.insufficient_info,
      description: result.compliance.description
    },
    processing: {
      level: labels.processing[result.processing.level] ?? labels.processing.unknown,
      score: result.processing.score
    },
    recommendations: result.recommendations
  }
}

export function withLegacyCompletion(result: FoodAnalysisResult): FoodAnalysisResult {
  return {
    ...result,
    // v1.2.x 只认识 normal / additive / caution，避免高风险被显示成绿色
    ingredients: result.ingredients.map(item => ({
      ...item,
      riskLevel:
        item.riskLevel === 'high'
          ? 'caution'
          : item.riskLevel === 'safe'
            ? 'normal'
            : item.riskLevel
    })),
    detailedStatus: 'complete',
    detailedError: ''
  }
}
