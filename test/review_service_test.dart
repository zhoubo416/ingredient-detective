import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ingredient_detective/services/review_service.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  const channel = MethodChannel('com.i9d8.top/app_review');
  late BuildContext context;
  late int calls;
  late bool accepted;

  Future<void> setup(
    WidgetTester tester, [
    Map<String, Object> seed = const {},
  ]) async {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    calls = 0;
    accepted = true;
    SharedPreferences.setMockInitialValues(seed);
    PackageInfo.setMockInitialValues(
      appName: 'Test',
      packageName: 'test',
      version: '3.1.1',
      buildNumber: '11',
      buildSignature: '',
    );
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      if (call.method != 'requestReview') throw MissingPluginException();
      calls++;
      return accepted;
    });
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: Text('result'))),
    );
    context = tester.element(find.text('result'));
  }

  void reviewTest(String label, WidgetTesterCallback task) {
    testWidgets(
      label,
      task,
      variant: TargetPlatformVariant.only(TargetPlatform.iOS),
    );
  }

  Future<void> complete(WidgetTester tester, ReviewAction action) async {
    final done = ReviewService.completed(context, action);
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    await done;
  }

  for (final (action, target) in [
    (ReviewAction.analysis, 3),
    (ReviewAction.meal, 5),
  ]) {
    reviewTest('request after $target successful ${action.name} actions', (
      tester,
    ) async {
      await setup(tester);
      for (var i = 1; i < target; i++) {
        await complete(tester, action);
        expect(calls, 0);
      }
      await complete(tester, action);
      expect(calls, 1);
      await complete(tester, action);
      expect(calls, 1);
    });
  }
  reviewTest('return after a week qualifies but never when screen is gone', (
    tester,
  ) async {
    await setup(tester, {
      'review.firstSuccess': DateTime.now()
          .subtract(const Duration(days: 8))
          .millisecondsSinceEpoch,
    });
    final done = ReviewService.completed(context, ReviewAction.analysis);
    await tester.pump();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 4));
    await done;
    expect(calls, 0);
    expect(
      (await SharedPreferences.getInstance()).getInt('review.lastRequest'),
      isNull,
    );
  });
  reviewTest('retry after no active scene, never duplicate requests', (
    tester,
  ) async {
    await setup(tester, {
      'review.firstSuccess': DateTime.now()
          .subtract(const Duration(days: 8))
          .millisecondsSinceEpoch,
    });
    accepted = false;
    await complete(tester, ReviewAction.meal);
    expect(calls, 1);
    accepted = true;
    final done = ReviewService.completed(context, ReviewAction.analysis);
    await complete(tester, ReviewAction.meal);
    await done;
    expect(calls, 2);
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('review.lastRequest');
    await complete(tester, ReviewAction.meal);
    expect(calls, 2);
  });
  reviewTest('suppress a request behind a modal or in the background', (
    tester,
  ) async {
    await setup(tester, {'review.analysis': 2});
    final modal = showDialog<void>(
      context: context,
      builder: (_) => const AlertDialog(content: Text('busy')),
    );
    await tester.pumpAndSettle();
    await complete(tester, ReviewAction.analysis);
    expect(calls, 0);
    Navigator.pop(context);
    await tester.pumpAndSettle();
    await modal;
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await complete(tester, ReviewAction.analysis);
    expect(calls, 0);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await complete(tester, ReviewAction.analysis);
    expect(calls, 1);
  });
  reviewTest('cooldown survives an update and Android is skipped', (
    tester,
  ) async {
    await setup(tester, {
      'review.analysis': 5,
      'review.lastVersion': '3.1.0',
      'review.lastRequest': DateTime.now()
          .subtract(const Duration(days: 124))
          .millisecondsSinceEpoch,
    });
    await complete(tester, ReviewAction.analysis);
    expect(calls, 0);
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('review.lastRequest');
    await complete(tester, ReviewAction.analysis);
    expect(calls, 0);
    expect(prefs.getInt('review.analysis'), 6);
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
  });
}
