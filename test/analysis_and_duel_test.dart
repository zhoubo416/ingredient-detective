import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ingredient_detective/l10n/app_localizations.dart';
import 'package:ingredient_detective/models/analysis_event.dart';
import 'package:ingredient_detective/models/card_game_models.dart';
import 'package:ingredient_detective/models/ingredient_analysis.dart';
import 'package:ingredient_detective/models/user_health_profile.dart';
import 'package:ingredient_detective/pages/analysis_result_page.dart';
import 'package:ingredient_detective/pages/card_game_page.dart';
import 'package:ingredient_detective/services/analysis_stream_client.dart';
import 'package:ingredient_detective/services/card_game_service.dart';
import 'package:ingredient_detective/services/sse_decoder.dart';
import 'package:ingredient_detective/theme/app_style.dart';
import 'package:ingredient_detective/widgets/detective_card.dart';

const header = {
  'foodName': '调制乳',
  'processing': {'level': 'medium'},
  'compliance': {'status': 'no_obvious_issue'},
  'overallAssessment': '以生牛乳为主，添加了白砂糖和稳定剂。',
};
const summary = {
  'personalized': true,
  'recommendations': '你正在关注糖的摄入量。选购时，可以对比同类产品的营养成分表。',
  'warnings': ['配料表中含有白砂糖。'],
};
const ingredients = [
  {
    'ingredientName': '生牛乳',
    'function': '提供乳香和奶味',
    'nutritionalValue': '含有蛋白质和钙',
  },
  {'ingredientName': '白砂糖', 'riskLevel': 'caution', 'riskReason': '添加糖'},
];
const result = {
  ...header,
  ...summary,
  'ingredients': ingredients,
  'healthScore': 7.3,
  'scoreBreakdown': [
    {'code': 'sugar_first', 'delta': -1},
  ],
};

Widget app(Widget page) => MaterialApp(
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
  ),
  locale: const Locale('zh'),
  supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: page,
);

class FakeCards extends Fake implements CardGameService {
  @override
  bool get isSignedIn => true;

  GameCard? minted;
  final List<Map<String, dynamic>> cards = [
    for (final (index, name) in ['调制乳', '燕麦饼干', '果汁饮料', '玉米脆片'].indexed)
      {
        'id': 'card$index',
        'cardNo': '#00${125 + index}',
        'category': name,
        'rarity': ['rare', 'common', 'epic', 'legendary'][index],
        'verification': 'verified',
        'healthValue': 7.3 - index,
        'harmValue': 2.7 + index,
        'processingLevel': 'medium',
        'ingredientCount': 7 + index,
        'additiveCount': 2,
        'face': {
          'ingredients': [
            {'name': '生牛乳'},
            {'name': '白砂糖'},
            {'name': '果胶'},
          ],
        },
      },
  ];
  final profile = {
    'points': 180,
    'wins': 6,
    'losses': 2,
    'draws': 1,
    'limits': {'duelsPerDay': 5, 'marketSlots': 3},
    'upgrades': [
      {
        'label': '今日分析 +1',
        'description': '当天分析次数 +1，次日恢复',
        'nextCost': 60,
        'daily': true,
      },
    ],
  };
  @override
  Future<GameCard?> fetchCardForAnalysis(String analysisId) async => minted;
  @override
  Future<GameCard> mintCard(String analysisId) async =>
      minted = GameCard.fromMap(cards.first);
  @override
  Future<CardOverview> fetchOverview() async =>
      CardOverview.fromMap({'profile': profile, 'cards': cards});
  @override
  Future<PointsStatus> fetchPoints() async => PointsStatus.fromMap({
    'profile': profile,
    'today': {'duelsUsed': 2, 'analysesUsed': 1, 'analysesLimit': 3},
  });
  @override
  Future<List<MarketListingData>> fetchMarket() async => [
    MarketListingData.fromMap({
      'id': 'other',
      'cardId': 'other',
      'rarity': 'rare',
      'ownerLabel': '侦探 1234',
      'maxChallenges': 3,
      'cardBack': {
        ...cards.first,
        'hint': '含有两种添加剂',
        'preview': [
          {'label': '•••', 'masked': true},
        ],
      },
    }),
  ];
  @override
  Future<List<DuelRecordData>> fetchDuels({int limit = 30}) async => [
    DuelRecordData.fromMap({
      'createdAt': '2026-12-01T00:00:00Z',
      'outcome': 'owner',
      'myRole': 'owner',
      'ownerPoints': 12,
      'dimension': 'harm',
      'challengerCard': cards.first,
      'defenderCard': cards.last,
      'seen': true,
    }),
  ];
}

void main() {
  test('only supplied measurements are sent with the profile', () {
    const profile = UserHealthProfile(healthConditions: ['控糖']);
    expect(profile.toMap(), isNot(contains('heightCm')));
    expect(profile.toMap(), isNot(contains('weightKg')));
  });

  testWidgets(
    'advice appears on the first screen before ingredients and scoring',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(320, 568));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final stream = StreamController<AnalysisEvent>();
      addTearDown(stream.close);
      final cards = FakeCards();
      await tester.pumpWidget(
        app(
          AnalysisResultPage(
            streamFactory: () => stream.stream,
            cardService: cards,
          ),
        ),
      );
      void emit(String type, Map<String, dynamic> data) {
        final frame = SseDecoder()
            .add('event: $type\ndata: ${jsonEncode(data)}\n\n')
            .single;
        stream.add(decodeAnalysisEvent(frame)!);
      }

      emit('header', header);
      await tester.pump();
      await tester.pump();
      expect(find.text('正在整理饮食建议…'), findsOneWidget);
      emit('summary', summary);
      await tester.pump();
      await tester.pump();
      expect(find.text('专属饮食建议'), findsOneWidget);
      expect(
        find.text(summary['recommendations'] as String).hitTestable(),
        findsOneWidget,
      );
      expect(find.text('配料信息'), findsNothing);
      expect(find.text('铸卡'), findsNothing);
      emit('ingredient', {'ingredient': ingredients.first, 'index': 1});
      await tester.pump();
      await tester.pump();
      expect(find.text('配料信息'), findsOneWidget);
      expect(find.text('7.3'), findsNothing);
      emit('result', {'id': 'analysis', 'result': result});
      emit('done', {});
      await tester.pumpAndSettle();
      expect(find.text('7.3'), findsOneWidget);
      final ordered = [
        '专属饮食建议',
        '配料表中含有白砂糖。',
        header['overallAssessment'] as String,
        '配料信息',
        '评分依据',
        '免责声明',
        '铸卡',
      ];
      final positions = ordered
          .map((text) => tester.getTopLeft(find.text(text)).dy)
          .toList();
      expect(positions, orderedEquals(positions.toList()..sort()));
      await tester.ensureVisible(find.text('铸卡'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('铸卡'));
      await tester.pumpAndSettle();
      expect(find.textContaining('已加入卡库'), findsOneWidget);
    },
  );

  testWidgets('cached results may skip both summary and ingredient events', (
    tester,
  ) async {
    final data = {
      ...result,
      'personalized': false,
      'warnings': [],
      'recommendations': '',
    };
    await tester.pumpWidget(
      app(
        AnalysisResultPage(
          streamFactory: () => Stream.fromIterable([
            AnalysisMetaEvent(requestId: 'cache', cached: true),
            AnalysisResultEvent.fromMap({'result': data}),
            const AnalysisDoneEvent(),
          ]),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('专属饮食建议'), findsNothing);
    expect(find.text('建议'), findsNothing);
    expect(find.text('配料信息'), findsOneWidget);
    expect(find.text('相同配料表已分析过，本次直接复用结果'), findsOneWidget);
  });

  testWidgets(
    'long advice and multiple warnings remain readable on a narrow phone',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(320, 568));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final data = {
        ...result,
        'healthScore': 10.0,
        'foodName': '含多种谷物与干果的烘焙燕麦片',
        'recommendations': '请对照完整配料表与营养成分表，确认每份的重量。' * 5,
        'warnings': ['含有燕麦。', '请核对包装上的配料说明。'],
      };
      await tester.pumpWidget(
        app(
          AnalysisResultPage(analysisResult: FoodAnalysisResult.fromMap(data)),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('10.0'), findsOneWidget);
      expect(find.text('请核对包装上的配料说明。'), findsOneWidget);
      expect(find.text(data['recommendations'] as String), findsOneWidget);
      await tester.ensureVisible(find.text('配料信息'));
      await tester.pumpAndSettle();
      expect(find.text('配料信息').hitTestable(), findsOneWidget);
    },
  );

  testWidgets('legacy history is general, manual results have no mint button', (
    tester,
  ) async {
    final data = {...result}..remove('personalized');
    await tester.pumpWidget(
      app(
        AnalysisResultPage(
          analysisResult: FoodAnalysisResult.fromMap(data),
          isFromHistory: true,
          analysisId: 'legacy',
          allowMint: false,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('专属饮食建议'), findsNothing);
    expect(find.text('建议'), findsOneWidget);
    expect(find.text('铸卡'), findsNothing);
    expect(find.textContaining('手动输入的分析不能铸卡'), findsOneWidget);
  });

  testWidgets(
    'cached or restored results keep advice and already minted status',
    (tester) async {
      final cards = FakeCards();
      await cards.mintCard('id');
      final restored = FoodAnalysisResult.fromMap(
        FoodAnalysisResult.fromMap(result).toMap(),
      );
      await tester.pumpWidget(
        app(
          AnalysisResultPage(
            analysisResult: restored,
            isFromHistory: true,
            analysisId: 'id',
            cardService: cards,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('专属饮食建议'), findsOneWidget);
      expect(find.textContaining('已加入卡库'), findsOneWidget);
      expect(find.text('铸卡'), findsNothing);
    },
  );

  testWidgets('stream failure hides provisional advice', (tester) async {
    await tester.pumpWidget(
      app(
        AnalysisResultPage(
          streamFactory: () => Stream.fromIterable([
            AnalysisHeaderEvent.fromMap(header),
            AnalysisSummaryEvent.fromMap(summary),
            AnalysisErrorEvent('analysis_failed'),
            const AnalysisDoneEvent(),
          ]),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('专属饮食建议'), findsNothing);
    expect(find.text('分析失败，请稍后重试'), findsOneWidget);
  });

  testWidgets('guest sees the login card without duel tabs', (tester) async {
    await tester.pumpWidget(app(const CardGamePage()));
    await tester.pumpAndSettle();
    expect(find.text('登录后参与侦探对决'), findsOneWidget);
    expect(find.text('登录 / 注册'), findsOneWidget);
    expect(find.byType(TabBar), findsNothing);
    expect(find.text('重试'), findsNothing);
  });

  testWidgets(
    'duel collection, market, exchange, and reports work on a small screen',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(320, 550));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final cards = FakeCards();
      await tester.pumpWidget(app(CardGamePage(service: cards)));
      await tester.pumpAndSettle();
      expect(find.text('我的卡牌 4'), findsOneWidget);
      await tester.tap(find.byType(DetectiveCard).first);
      await tester.pumpAndSettle();
      expect(find.text('完整配料表'), findsOneWidget);
      Navigator.pop(tester.element(find.text('完整配料表')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('兑换额度'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('60 分'));
      await tester.pumpAndSettle();
      expect(find.textContaining('长期有效'), findsNothing);
      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();
      Navigator.pop(tester.element(find.text('60 分')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('市场 1'));
      await tester.pumpAndSettle();
      expect(find.text('?'), findsNWidgets(2));
      await tester.tap(find.text('挑战'));
      await tester.pumpAndSettle();
      expect(find.text('选择出战卡牌'), findsOneWidget);
      Navigator.pop(tester.element(find.text('选择出战卡牌')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('战报'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('+12 积分'));
      await tester.pumpAndSettle();
      expect(find.text('防守成功'), findsOneWidget);
    },
  );
}
