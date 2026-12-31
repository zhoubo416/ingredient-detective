// Run with flutter test --no-pub tool/app_store/test/capture_test.dart (macOS).
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:ingredient_detective/l10n/app_localizations.dart';
import 'package:ingredient_detective/models/ingredient_analysis.dart';
import 'package:ingredient_detective/models/meal.dart';
import 'package:ingredient_detective/pages/analysis_result_page.dart';
import 'package:ingredient_detective/pages/card_game_page.dart';
import 'package:ingredient_detective/pages/meal_page.dart';
import 'package:ingredient_detective/pages/history_page.dart';
import 'package:ingredient_detective/services/auth_service.dart';
import 'package:ingredient_detective/services/locale_provider.dart';
import 'package:ingredient_detective/theme/app_style.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../test/analysis_and_duel_test.dart' show FakeCards;

const pages = ['label', 'additives', 'calories', 'day', 'processing', 'duels'];
const output = 'screenshots/store-p0';
typedef Copy = Map<String, String>;

String tag(Locale l) => switch (l.toLanguageTag()) {
  'zh' => 'zh-Hans',
  'en' => 'en-US',
  'ar' => 'ar-SA',
  'de' => 'de-DE',
  'nl' => 'nl-NL',
  _ => LocaleProvider.requestTag(l),
};

Future<void> fonts() async {
  const root = '/System/Library/Fonts';
  final flutter = File('android/local.properties')
      .readAsLinesSync()
      .firstWhere((l) => l.startsWith('flutter.sdk='))
      .split('=')
      .last;
  final assets = Directory('/System/Library/AssetsV2')
      .listSync()
      .whereType<Directory>()
      .where((e) => e.path.contains('MobileAsset_Font'));
  final ping = assets
      .expand((d) => d.listSync(recursive: true))
      .firstWhere((e) => e.path.endsWith('/PingFang.ttc'))
      .path;
  final hira = Directory(
    root,
  ).listSync().firstWhere((e) => e.path.endsWith(' W6.ttc')).path;
  for (final entry in {
    'MaterialIcons':
        '$flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    'Display': '$root/SFNS.ttf',
    'SC': ping,
    'JA': hira,
    'KR': '$root/AppleSDGothicNeo.ttc',
    'Arabic': '$root/SFArabic.ttf',
    'Hindi': '$root/Kohinoor.ttc',
    'Thai': '$root/ThonburiUI.ttc',
    'Extra': '$root/Supplemental/Arial Unicode.ttf',
  }.entries) {
    await ui.loadFontFromList(
      File(entry.value).readAsBytesSync(),
      fontFamily: entry.key,
    );
  }
}

class Samples {
  final Copy c;
  Samples(this.c);
  Map<String, dynamic> food(
    String k,
    int g,
    int kcal,
    num p,
    num f,
    num carbs,
  ) => {
    'name': c[k],
    'grams': g,
    'kcal': kcal,
    'low': (kcal * .85).round(),
    'high': (kcal * 1.15).round(),
    'protein': p,
    'fat': f,
    'carbs': carbs,
  };
  Map<String, dynamic> get bowl => {
    'title': c['bowl'],
    'items': [
      food('fish', 140, 286, 31, 18, 0),
      food('rice', 160, 208, 4, 0.5, 46),
      food('veg', 100, 34, 3, 0.4, 7),
    ],
  };
  Map<String, dynamic> get history {
    final today = DateUtils.dateOnly(DateTime.now());
    return {
      'meals': [
        for (final (hour, slot, dish) in [
          (
            8,
            'breakfast',
            {
              'title': c['yogurt'],
              'items': [
                food('yogurt', 200, 185, 9, 5, 26),
                food('oats', 40, 155, 5, 3, 27),
              ],
            },
          ),
          (12, 'lunch', bowl),
          (
            16,
            'snack',
            {
              'title': c['cookie'],
              'items': [food('cookie', 35, 165, 3, 6, 24)],
            },
          ),
        ])
          {
            'id': 'demo-$slot',
            'createdAt': today
                .add(Duration(hours: hour))
                .toUtc()
                .toIso8601String(),
            'mealType': slot,
            'result': dish,
          },
      ],
    };
  }

  FoodAnalysisResult result(bool cookie) {
    final keys = cookie
        ? ['oats', 'sugar', 'butter']
        : ['milk', 'fruit', 'pectin'];
    return FoodAnalysisResult.fromMap({
      'foodName': c[cookie ? 'cookie' : 'yogurt'],
      'overallAssessment': c[cookie ? 'cookieSummary' : 'summary'],
      'recommendations': c[cookie ? 'cookieAdvice' : 'advice'],
      'healthScore': cookie ? 6.4 : 8.2,
      'processing': {'level': cookie ? 'medium' : 'light'},
      'compliance': {'status': 'no_obvious_issue'},
      'ingredients': [
        for (final (i, k) in keys.indexed)
          {
            'position': i + 1,
            'ingredientName': c[k],
            'isAdditive': k == 'pectin',
            'function': c['${k}Role'] ?? '',
            'riskLevel': k == 'sugar'
                ? 'caution'
                : (k == 'milk' || k == 'fruit' ? 'safe' : 'normal'),
          },
      ],
      if (cookie)
        'scoreBreakdown': [
          {'code': 'sugar_first', 'delta': -1.0},
          {'code': 'fat_first', 'delta': -0.5},
        ],
    });
  }

  Widget page(int i, AppLocalizations l) {
    if (i == 2) {
      return Scaffold(
        appBar: AppBar(title: Text(l.meal_title)),
        body: SingleChildScrollView(
          padding: AppSpacing.pagePadding,
          child: MealResult(
            meal: Meal.fromMap(
              bowl,
              id: 'demo',
              type: MealType.lunch,
              eatenAt: DateUtils.dateOnly(
                DateTime.now(),
              ).add(const Duration(hours: 12)),
            ),
          ),
        ),
      );
    }
    if (i == 3) return const HistoryPage();
    if (i == 5) {
      final cards = FakeCards();
      for (final (j, k) in ['yogurt', 'cookie', 'oats', 'milk'].indexed) {
        final ingredients = [
          ['milk', 'fruit', 'pectin'],
          ['oats', 'sugar', 'butter'],
          ['oats'],
          ['milk'],
        ][j];
        final health = [8.2, 6.4, 8.9, 8.0][j];
        cards.cards[j].addAll({
          'category': c[k],
          'healthValue': health,
          'harmValue': 10 - health,
          'ingredientCount': ingredients.length,
          'additiveCount': j == 0 ? 1 : 0,
          'processingLevel': j == 1 ? 'medium' : 'light',
        });
        cards.cards[j]['face'] = {
          'ingredients': [
            for (final key in ingredients) {'name': c[key]},
          ],
        };
      }
      return CardGamePage(service: cards);
    }
    return AnalysisResultPage(
      analysisResult: result(i == 4),
      isFromHistory: true,
      allowMint: false,
    );
  }
}

class _Waves extends CustomPainter {
  final bool dark;
  _Waves(this.dark);
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = Colors.white.withValues(alpha: dark ? 0.13 : 0.49);
    for (var i = 0; i < 6; i++) {
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(-110, size.height * .64),
          width: 555.0 + i * 29,
          height: 920.0 + i * 29,
        ),
        p,
      );
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(560, size.height * .66),
          width: 500.0 + i * 27,
          height: 1030.0 + i * 28,
        ),
        p,
      );
    }
  }

  @override
  bool shouldRepaint(_Waves oldDelegate) => oldDelegate.dark != dark;
}

class StoreFrame extends StatelessWidget {
  final int i;
  final String title;
  final List<String> fonts;
  final Widget page;
  const StoreFrame(this.i, this.title, this.fonts, this.page, {super.key});
  @override
  Widget build(BuildContext context) {
    final dark = i == 1 || i == 5;
    final palette = const [
      [0xffe2ff9e, 0xffa2ef70],
      [0xff124a32, 0xff047456],
      [0xffffedac, 0xffffbe73],
      [0xffd9ffea, 0xff75e6cb],
      [0xffe6edff, 0xffa7bdff],
      [0xff192c4d, 0xff284b66],
    ][i];
    final textColor = dark ? Colors.white : const Color(0xff123523);
    final accent = dark ? const Color(0xffd5ff76) : const Color(0xff175e3a);
    final lines = title.split('/');
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: palette.map(Color.new).toList(),
        ),
      ),
      child: CustomPaint(
        painter: _Waves(dark),
        child: Stack(
          children: [
            Positioned(
              top: 30,
              left: 23,
              right: 23,
              height: 120,
              child: Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final (index, line) in lines.indexed)
                        Text(
                          line,
                          softWrap: false,
                          style: TextStyle(
                            inherit: false,
                            fontFamily: 'Display',
                            fontFamilyFallback: fonts,
                            fontSize: 48,
                            height: 1.12,
                            letterSpacing: fonts.first == 'Display' ? -1.55 : 0,
                            fontWeight: FontWeight.w800,
                            color: index == 0 ? textColor : accent,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 177,
              left: 21,
              right: 21,
              height: 864,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(51),
                  color: const Color(0xff101510),
                  border: Border.all(color: const Color(0xff516156), width: 2),
                  boxShadow: const [
                    BoxShadow(
                      blurRadius: 26,
                      offset: Offset(1, 18),
                      color: Color(0x3b132d18),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(7),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(44),
                    child: ColoredBox(
                      color: const Color(0xfff8fbf8),
                      child: Column(
                        children: [
                          Directionality(
                            textDirection: TextDirection.ltr,
                            child: SizedBox(
                              height: 48,
                              width: double.infinity,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Positioned(
                                    left: 32,
                                    child: Text(
                                      '9:41',
                                      style: TextStyle(
                                        inherit: false,
                                        fontFamily: 'Display',
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 108,
                                    height: 29,
                                    decoration: BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                  ),
                                  const Positioned(
                                    right: 24,
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.signal_cellular_alt,
                                          size: 18,
                                          color: Colors.black,
                                        ),
                                        SizedBox(width: 3),
                                        Icon(
                                          Icons.wifi,
                                          size: 16,
                                          color: Colors.black,
                                        ),
                                        SizedBox(width: 5),
                                        RotatedBox(
                                          quarterTurns: 1,
                                          child: Icon(
                                            Icons.battery_full,
                                            size: 20,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: MediaQuery(
                              data: const MediaQueryData(
                                size: Size(384, 802),
                                devicePixelRatio: 3,
                              ),
                              child: Navigator(
                                onGenerateInitialRoutes: (nav, route) => [
                                  if (i != 3 && i != 5)
                                    MaterialPageRoute<void>(
                                      builder: (_) => const SizedBox.shrink(),
                                    ),
                                  MaterialPageRoute<void>(builder: (_) => page),
                                ],
                                onGenerateRoute: (_) => null,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(fonts);
  const filter = String.fromEnvironment('STORE_LANGS');
  const sizes = String.fromEnvironment(
    'STORE_SIZES',
    defaultValue: '1320,1206',
  );
  final rows = File('tool/app_store/screens.psv')
      .readAsLinesSync()
      .where((s) => s.trim().isNotEmpty)
      .map((s) => s.split('|'))
      .toList();
  final copy = {
    for (final row in rows.skip(1)) row[0]: Map.fromIterables(rows.first, row),
  };
  for (final locale in LocaleProvider.names.keys) {
    final code = tag(locale);
    if (filter.isNotEmpty && !filter.split(',').contains(code)) continue;
    testWidgets('Store $code', (tester) async {
      final c = copy[code]!;
      final samples = Samples(c);
      final l = lookupAppLocalizations(locale);
      final fallback = [
        switch (locale.languageCode) {
          'zh' => 'SC',
          'ja' => 'JA',
          'ko' => 'KR',
          'ar' => 'Arabic',
          'th' => 'Thai',
          'hi' => 'Hindi',
          _ => 'Display',
        },
        'Extra',
      ];
      SharedPreferences.setMockInitialValues({
        'auth.accessToken': 'fixture',
        'auth.refreshToken': 'fixture',
        'auth.email': 'demo@example.invalid',
        'auth.expiresAt': DateTime.now()
            .add(const Duration(days: 1))
            .toIso8601String(),
        'app_locale': locale.toLanguageTag(),
      });
      dotenv.testLoad(fileInput: 'BACKEND_API_URL=https://example.invalid');
      await AuthService().restore();
      await LocaleProvider.initialize();
      final painter = GlobalKey();
      await tester.binding.setSurfaceSize(const Size(440, 957));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final theme = ThemeData(
        platform: TargetPlatform.iOS,
        useMaterial3: true,
        fontFamily: 'Display',
        fontFamilyFallback: fallback,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        scaffoldBackgroundColor: AppColors.pageBg,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xfff8fbf8),
          foregroundColor: AppColors.ink,
          centerTitle: false,
          elevation: 0,
          scrolledUnderElevation: 0,
          surfaceTintColor: Colors.transparent,
        ),
      );
      for (final (i, kind) in pages.indexed) {
        await tester.pumpWidget(const SizedBox.shrink());
        final page = samples.page(i, l);
        await http.runWithClient(
          () async {
            await tester.pumpWidget(
              MaterialApp(
                debugShowCheckedModeBanner: false,
                locale: locale,
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                theme: theme,
                home: Align(
                  alignment: Alignment.topCenter,
                  child: RepaintBoundary(
                    key: painter,
                    child: SizedBox(
                      width: 440,
                      height: 956,
                      child: StoreFrame(i, c[kind]!, fallback, page),
                    ),
                  ),
                ),
              ),
            );
            await tester.pumpAndSettle();
          },
          () => MockClient((request) async {
            if (request.url.path != '/api/history') {
              throw StateError(request.url.path);
            }
            return http.Response(
              jsonEncode(samples.history),
              200,
              headers: {'content-type': 'application/json; charset=utf-8'},
            );
          }),
        );
        if (i == 3) expect(find.text(c['cookie']!), findsWidgets);
        if (i == 1) {
          final section = find.text(l.analysis_ingredientSection);
          final offset =
              tester.getTopLeft(section).dy -
              tester.getTopLeft(find.byType(ListView).first).dy -
              25;
          final state = tester.state<ScrollableState>(
            find.byType(Scrollable).first,
          );
          state.position.jumpTo(
            offset.clamp(0, state.position.maxScrollExtent),
          );
          await tester.pumpAndSettle();
        }
        expect(tester.takeException(), isNull, reason: '$code $kind');
        final boundary =
            painter.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        await tester.runAsync(() async {
          for (final w in sizes.split(',').map(int.parse)) {
            final h = w == 1320 ? 2868 : 2622;
            final out = Directory('$output/$w/$code')
              ..createSync(recursive: true);
            final source = await boundary.toImage(pixelRatio: w / 440);
            final file = File('${out.path}/0${i + 1}-$kind.png');
            if (source.height == h && source.width == w) {
              final bytes = await source.toByteData(
                format: ui.ImageByteFormat.png,
              );
              file.writeAsBytesSync(bytes!.buffer.asUint8List());
            } else {
              final recorder = ui.PictureRecorder();
              final canvas = Canvas(recorder);
              canvas.drawImageRect(
                source,
                Rect.fromLTWH(
                  0,
                  0,
                  source.width.toDouble(),
                  source.height.toDouble(),
                ),
                Rect.fromLTWH(0, 0, w.toDouble(), h.toDouble()),
                Paint()..filterQuality = FilterQuality.high,
              );
              final picture = recorder.endRecording();
              final result = await picture.toImage(w, h);
              final bytes = await result.toByteData(
                format: ui.ImageByteFormat.png,
              );
              file.writeAsBytesSync(bytes!.buffer.asUint8List());
              result.dispose();
              picture.dispose();
            }
            source.dispose();
          }
        });
        expect(tester.takeException(), isNull);
      }
      await tester.pumpWidget(const SizedBox.shrink());
    }, timeout: const Timeout(Duration(minutes: 3)));
  }
}
