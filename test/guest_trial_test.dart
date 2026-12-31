import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ingredient_detective/l10n/app_localizations.dart';
import 'package:ingredient_detective/models/analysis_event.dart';
import 'package:ingredient_detective/models/usage_status.dart';
import 'package:ingredient_detective/pages/analysis_result_page.dart';
import 'package:ingredient_detective/pages/camera_page.dart';
import 'package:ingredient_detective/pages/login_page.dart';
import 'package:ingredient_detective/services/analysis_stream_client.dart';
import 'package:ingredient_detective/services/auth_service.dart';
import 'package:ingredient_detective/services/backend_api_service.dart';
import 'package:ingredient_detective/services/guest_trial.dart';
import 'package:ingredient_detective/services/locale_provider.dart';
import 'package:ingredient_detective/services/usage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final l = lookupAppLocalizations(const Locale('zh'));
  final bytes = Uint8List.fromList([0xff, 0xd8, 0xff, 0xd9]);
  late SharedPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    dotenv.testLoad(fileInput: 'BACKEND_API_URL=https://example.test');
    await AuthService().resetForTest();
    await AuthService().restore();
    await LocaleProvider.initialize();
    UsageService().reset();
  });

  Future<void> openCamera(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('zh'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const CameraPage(),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('defaults to ingredients and restores either mode on restart', (
    tester,
  ) async {
    Set<bool> selection() => tester
        .widget<SegmentedButton<bool>>(find.byType(SegmentedButton<bool>))
        .selected;

    await openCamera(tester);
    expect(selection(), {false});
    expect(find.text(l.home_inputButton), findsOneWidget);
    expect(find.text(l.guest_trial), findsOneWidget);
    expect(find.text(l.camera_quotaLoading), findsNothing);
    await tester.tap(find.text(l.camera_meal));
    await tester.pumpAndSettle();
    await openCamera(tester);
    expect(selection(), {true});
    expect(find.text(l.home_inputButton), findsNothing);
    await tester.tap(find.text(l.camera_label));
    await tester.pumpAndSettle();
    await openCamera(tester);
    expect(selection(), {false});
    expect(GuestTrial(prefs).used.value, isFalse);
  });

  testWidgets(
    'manual entry opens without login, cancel is free and a used trial prompts login',
    (tester) async {
      await openCamera(tester);
      await tester.tap(find.text(l.home_inputButton));
      await tester.pumpAndSettle();
      expect(find.text(l.camera_manualInputTitle), findsOneWidget);
      await tester.tap(find.text(l.common_cancel));
      await tester.pumpAndSettle();
      expect(GuestTrial(prefs).used.value, isFalse);
      await GuestTrial(prefs).markUsed();
      await openCamera(tester);
      expect(find.text(l.camera_loginPrompt), findsOneWidget);
      await tester.tap(find.text(l.home_inputButton));
      await tester.pumpAndSettle();
      expect(find.byType(LoginPage), findsOneWidget);
      expect(find.text(l.camera_manualInputTitle), findsNothing);
    },
  );

  testWidgets('guest can finish an analysis and sign in for the next one', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final requests = <String>[];
    await http.runWithClient(
      () async {
        await openCamera(tester);
        await tester.tap(find.text(l.home_inputButton));
        await tester.pumpAndSettle();
        await tester.enterText(find.byType(TextField).last, 'milk');
        await tester.tap(find.text(l.camera_continueAnalysis));
        await tester.pumpAndSettle();
        expect(find.text('Milk'), findsOneWidget);
        expect(find.text(l.camera_loginPrompt), findsOneWidget);
        await tester.tap(find.text(l.camera_loginRegister));
        await tester.pumpAndSettle();
        await tester.tap(find.byType(BackButton));
        await tester.pumpAndSettle();
        expect(find.text('Milk'), findsOneWidget);
        await tester.tap(find.byType(BackButton));
        await tester.pumpAndSettle();
        expect(find.text(l.camera_loginPrompt), findsOneWidget);
        await tester.tap(find.text(l.home_inputButton));
        await tester.pumpAndSettle();
        expect(find.byType(LoginPage), findsOneWidget);
        await tester.enterText(
          find.byType(TextFormField).first,
          'local@example.test',
        );
        await tester.enterText(find.byType(TextFormField).last, 'example');
        await tester.ensureVisible(find.text(l.login_signInButton));
        await tester.tap(find.text(l.login_signInButton));
        await tester.pumpAndSettle();
        expect(find.text(l.camera_manualInputTitle), findsOneWidget);
        await tester.tap(find.text(l.common_cancel));
        await tester.pumpAndSettle();
        expect(find.text('${l.duel_analyses} 0/3'), findsOneWidget);
        expect(find.text(l.camera_loginPrompt), findsNothing);
        await AuthService().signOut();
        await tester.pumpAndSettle();
        expect(find.text(l.camera_loginPrompt), findsOneWidget);
        expect(requests, [
          '/api/analysis/stream',
          '/api/auth/login',
          '/api/usage',
          '/api/auth/logout',
        ]);
      },
      () => MockClient((request) async {
        requests.add(request.url.path);
        switch (request.url.path) {
          case '/api/analysis/stream':
            expect(request.headers['Authorization'], startsWith('Guest '));
            return http.Response(
              'event: result\ndata: {"id":null,"result":{"foodName":"Milk","healthScore":8}}\n\n',
              200,
            );
          case '/api/auth/login':
            return http.Response(
              '{"accessToken":"account","refreshToken":"refresh","user":{"email":"local@example.test"}}',
              200,
            );
          case '/api/usage':
            expect(request.headers['Authorization'], 'Bearer account');
            return http.Response('{"used":0,"remaining":3,"limit":3}', 200);
          case '/api/auth/logout':
            return http.Response('{}', 200);
          default:
            throw StateError('Unexpected request');
        }
      }),
    );
  });

  test(
    'OCR and a failed analysis are free, then a successful stream uses the shared trial',
    () async {
      final trial = GuestTrial(prefs);
      final auth = await trial.authorization();
      expect(auth, matches(RegExp(r'^Guest [0-9a-f]{64}$')));
      expect(await GuestTrial(prefs).authorization(), auth);
      var requests = 0;
      await http.runWithClient(
        () async {
          final ocr = await BackendApiService().ocrImage(
            XFile.fromData(bytes, name: 'label.jpg'),
            trial: trial,
          );
          expect(ocr.displayText, 'milk');
          expect(trial.used.value, isFalse);
          Future<List<AnalysisEvent>> analyze() => AnalysisStreamClient()
              .analyze(
                trial: trial,
                ingredientsText: ocr.displayText,
                healthProfile: {'heightCm': 160},
              )
              .toList();
          expect((await analyze()).single, isA<AnalysisErrorEvent>());
          expect(trial.used.value, isFalse);
          expect((await analyze()).single, isA<AnalysisResultEvent>());
          expect(trial.used.value, isTrue);
          expect(GuestTrial(prefs).used.value, isTrue);
          await expectLater(
            BackendApiService().analyzeMeal(
              bytes,
              null,
              DateTime.now(),
              'lunch',
              trial: trial,
            ),
            throwsA(isA<GuestTrialUsed>()),
          );
          await expectLater(
            BackendApiService().fetchHistory(),
            throwsA(isA<UnauthorizedException>()),
          );
          expect(requests, 3);
        },
        () => MockClient((request) async {
          requests++;
          expect(request.headers['Authorization'], auth);
          if (request.url.path == '/api/ocr') {
            return http.Response('{"ingredientLines":["milk"]}', 200);
          }
          expect(request.url.path, '/api/analysis/stream');
          expect(
            utf8.decode(request.bodyBytes),
            isNot(contains('userHealthProfile')),
          );
          return http.Response(
            requests == 2
                ? 'event: error\ndata: {"code":"analysis_failed"}\n\n'
                : 'event: result\ndata: {"id":null,"result":{"foodName":"Milk"}}\n\n',
            200,
          );
        }),
      );
    },
  );

  test(
    'meal success blocks further OCR, meal failure leaves the trial available',
    () async {
      final trial = GuestTrial(prefs);
      var first = true;
      await http.runWithClient(
        () async {
          Future<Map<String, dynamic>> meal() =>
              BackendApiService().analyzeMeal(
                bytes,
                {'heightCm': 160},
                DateTime.now(),
                'lunch',
                trial: trial,
              );
          await expectLater(meal(), throwsA(isA<ApiException>()));
          expect(trial.used.value, isFalse);
          final payload = await meal();
          expect(payload['id'], isNull);
          expect(GuestTrial(prefs).used.value, isTrue);
          await expectLater(
            BackendApiService().ocrImage(XFile.fromData(bytes), trial: trial),
            throwsA(isA<GuestTrialUsed>()),
          );
        },
        () => MockClient((request) async {
          expect(request.url.path, '/api/calories/analyze');
          expect(request.headers['Authorization'], startsWith('Guest '));
          expect(
            latin1.decode(request.bodyBytes),
            isNot(contains('userHealthProfile')),
          );
          if (first) {
            first = false;
            return http.Response('{"statusMessage":"no_food"}', 422);
          }
          return http.Response(
            '{"result":{"title":"Rice"},"id":null,"quota":null}',
            200,
          );
        }),
      );
    },
  );

  test('server rejection repairs stale local trial state', () async {
    final trial = GuestTrial(prefs);
    await http.runWithClient(
      () async {
        await expectLater(
          BackendApiService().ocrImage(XFile.fromData(bytes), trial: trial),
          throwsA(isA<GuestTrialUsed>()),
        );
        expect(GuestTrial(prefs).used.value, isTrue);
      },
      () => MockClient(
        (_) async => http.Response('{"statusMessage":"guest_trial_used"}', 409),
      ),
    );
  });

  testWidgets('guest result shows login without consuming account quota', (
    tester,
  ) async {
    final quota = UsageStatus(limit: 3, used: 0, remaining: 3);
    UsageService().apply(quota);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('zh'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: AnalysisResultPage(
          isGuest: true,
          streamFactory: () => Stream.value(
            AnalysisResultEvent.fromMap({
              'id': null,
              'result': {'foodName': 'Milk', 'healthScore': 8},
            }),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Milk'), findsOneWidget);
    expect(find.text(l.camera_loginPrompt), findsOneWidget);
    expect(UsageService().status.value, same(quota));
  });
}
