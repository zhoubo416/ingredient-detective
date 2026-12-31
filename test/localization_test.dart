import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ingredient_detective/l10n/app_localizations.dart';
import 'package:ingredient_detective/models/meal.dart';
import 'package:ingredient_detective/pages/card_game_page.dart';
import 'package:ingredient_detective/pages/home_page.dart';
import 'package:ingredient_detective/pages/meal_page.dart';
import 'package:ingredient_detective/pages/profile_page.dart';
import 'package:ingredient_detective/services/locale_provider.dart';
import 'package:ingredient_detective/utils/card_labels.dart';
import 'package:ingredient_detective/utils/decimal_input.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'analysis_and_duel_test.dart' show FakeCards;

Widget localized(Locale locale, Widget page) => MaterialApp(
  locale: locale,
  supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: page,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'all selectable languages have complete, matching message parameters',
    () {
      final locales = LocaleProvider.names.keys;
      expect(locales, hasLength(23));
      expect(AppLocalizations.supportedLocales, unorderedEquals(locales));
      expect(locales.map(LocaleProvider.requestTag).toSet(), hasLength(23));
      Map<String, dynamic> messages(String tag) =>
          jsonDecode(File('lib/l10n/app_$tag.arb').readAsStringSync())
              as Map<String, dynamic>;
      final template = messages('en');
      final variable = RegExp(r'\{\w+\}');
      List<String> args(String s) =>
          variable.allMatches(s).map((m) => m[0]!).toList()..sort();
      for (final locale in locales) {
        final data = messages(locale.toString());
        for (final key in template.keys.where((k) => !k.startsWith('@'))) {
          final value = data[key] as String?;
          expect(value, isNotNull, reason: '$locale $key');
          expect(value!.trim(), isNotEmpty, reason: '$locale $key');
          expect(args(value), args(template[key]), reason: '$locale $key');
        }
        final l = lookupAppLocalizations(locale);
        expect(l.duel_counts(3, 17), contains('17'));
        expect(l.duel_counts(3, 17), contains('3'));
        expect(l.duel_record(4, 2, 9), contains('9'));
        expect(l.cardClue('争议成分：X'), contains('X'));
        expect(l.cardOwner('侦探 81'), '${l.duel_detective} 81');
      }
      final en = lookupAppLocalizations(const Locale('en'));
      expect(en.duel_counts(3, 17), 'Ingredients 17 · Additives 3');
      expect(en.duel_record(4, 2, 9), 'Wins 9 · Losses 2 · Draws 4');
    },
  );

  test('decimal portion input accepts localized digits and separators', () {
    for (final value in ['25,5', '٢٥٫٥', '۲۵٫۵', '२५.५', '๒๕.๕']) {
      expect(double.parse(normalizeDecimalInput(value)), 25.5);
    }
  });

  test(
    'system preferences resolve by region, script and fallback language',
    () {
      for (final country in ['TW', 'HK', 'MO']) {
        expect(
          LocaleProvider.resolve([Locale('zh', country)]).toLanguageTag(),
          'zh-Hant',
        );
      }
      expect(
        LocaleProvider.resolve(const [
          Locale.fromSubtags(
            languageCode: 'zh',
            scriptCode: 'Hans',
            countryCode: 'HK',
          ),
        ]),
        const Locale('zh'),
      );
      expect(
        LocaleProvider.resolve(const [Locale('fi'), Locale('fr', 'CA')]),
        const Locale('fr', 'CA'),
      );
      expect(
        LocaleProvider.resolve(const [Locale('pt', 'BR')]),
        const Locale('pt'),
      );
      expect(
        LocaleProvider.resolve(const [Locale('pt', 'PT')]),
        const Locale('pt', 'PT'),
      );
      expect(
        LocaleProvider.resolve(const [Locale('es', 'MX')]),
        const Locale('es', 'MX'),
      );
      expect(
        LocaleProvider.resolve(const [Locale('ar', 'EG')]),
        const Locale('ar'),
      );
      expect(LocaleProvider.resolve(const [Locale('fi')]), const Locale('zh'));
    },
  );

  test(
    'manual selection survives restart including script and region',
    () async {
      SharedPreferences.setMockInitialValues({'app_locale': 'en'});
      var provider = await LocaleProvider.initialize();
      expect(provider.currentLocale, const Locale('en'));
      for (final locale in LocaleProvider.names.keys) {
        await provider.setLocale(locale);
        provider = await LocaleProvider.initialize();
        expect(provider.currentLocale, locale);
      }
    },
  );

  testWidgets('guests can switch to Arabic with RTL layout', (tester) async {
    SharedPreferences.setMockInitialValues({'app_locale': 'en'});
    final provider = await LocaleProvider.initialize();
    await tester.pumpWidget(
      ListenableBuilder(
        listenable: provider,
        builder: (context, _) =>
            localized(provider.currentLocale, const ProfilePage()),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.language_rounded));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('العربية'),
      120,
      scrollable: find
          .descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('العربية'));
    await tester.pumpAndSettle();
    expect(provider.currentLocale, const Locale('ar'));
    final c = tester.element(find.byType(ProfilePage));
    expect(Directionality.of(c), TextDirection.rtl);
    expect(find.text('اللغة'), findsOneWidget);
  });

  testWidgets('guest home and photo modes adapt to every app locale', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    dotenv.testLoad(fileInput: 'TEST=true');
    await LocaleProvider.initialize();
    await tester.binding.setSurfaceSize(const Size(340, 740));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    for (final locale in LocaleProvider.names.keys) {
      await tester.pumpWidget(localized(locale, const HomePage()));
      await tester.pumpAndSettle();
      final l = lookupAppLocalizations(locale);
      expect(find.text(l.home_duels), findsWidgets);
      expect(find.text(l.camera_meal), findsWidgets);
      await tester.tap(find.text(l.camera_label).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text(l.camera_meal).first);
      await tester.pumpAndSettle();
    }
  });

  for (final locale in LocaleProvider.names.keys) {
    testWidgets('meal estimates and duel tabs on narrow screens in $locale', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(340, 820));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final l = lookupAppLocalizations(locale);
      final meal = Meal.fromMap({
        'title': 'Rice',
        'items': [
          {
            'name': 'Rice',
            'grams': 100,
            'kcal': 120,
            'low': 100,
            'high': 140,
            'protein': 3,
            'fat': 0.4,
            'carbs': 26,
          },
        ],
      });
      await tester.pumpWidget(
        localized(
          locale,
          Scaffold(
            body: SingleChildScrollView(child: MealResult(meal: meal)),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(l.meal_estimate(120)), findsOneWidget);
      await tester.ensureVisible(find.text(l.meal_half));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l.meal_half));
      await tester.pumpAndSettle();
      expect(find.text(l.meal_estimate(60)), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpWidget(
        localized(locale, CardGamePage(service: FakeCards())),
      );
      await tester.pumpAndSettle();
      expect(find.text('${l.duel_cards} 4'), findsOneWidget);
      await tester.tap(find.text('${l.duel_market} 1'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l.duel_challenge));
      await tester.pumpAndSettle();
      expect(find.text(l.duel_select), findsOneWidget);
      Navigator.pop(tester.element(find.text(l.duel_select)));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l.duel_reports));
      await tester.pumpAndSettle();
      expect(find.text(l.duel_earned(12)), findsOneWidget);
    });
  }
}
