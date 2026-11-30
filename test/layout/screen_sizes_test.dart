import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:funme/core/layout/adaptive_scale.dart';
import 'package:funme/core/storage/app_store.dart';
import 'package:funme/core/theme/fun_theme.dart';
import 'package:funme/features/home/home_page.dart';
import 'package:funme/games/catalog.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:funme/l10n/l10n.dart';

/// Logical sizes covering phones, foldables, tablets and desktop windows.
const _sizes = <String, Size>{
  'small phone': Size(360, 640),
  'phone': Size(390, 844),
  'phone landscape': Size(844, 390),
  'foldable open': Size(673, 841),
  'tablet portrait': Size(820, 1180),
  'tablet landscape': Size(1180, 820),
  'ipad pro 13 landscape': Size(1376, 1032),
};

/// Mirrors FunmeApp's builder so the adaptive scale is exercised.
Widget _app(Widget home) => MaterialApp(
      locale: const Locale('zh'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: buildFunTheme(),
      debugShowCheckedModeBanner: false,
      builder: (context, child) =>
          AdaptiveScale(child: child ?? const SizedBox.shrink()),
      home: home,
    );

Future<void> _setSize(WidgetTester tester, Size size) async {
  tester.view.devicePixelRatio = 2;
  tester.view.physicalSize = size * 2;
  addTearDown(tester.view.reset);
}

/// Unmounts the tree and lets delayed callbacks (countdowns, AI pacing)
/// fire harmlessly so no timer outlives the test.
Future<void> _teardown(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 5));
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppStore.load();
  });

  for (final entry in _sizes.entries) {
    testWidgets('home lays out on ${entry.key}', (tester) async {
      await _setSize(tester, entry.value);
      await tester.pumpWidget(_app(const HomePage()));
      await tester.pump(const Duration(milliseconds: 1200));
      expect(tester.takeException(), isNull);
      await _teardown(tester);
    });
  }

  for (final game in gameCatalog) {
    for (final entry in _sizes.entries) {
      testWidgets('${game.id} lays out on ${entry.key}', (tester) async {
        await _setSize(tester, entry.value);
        await tester.pumpWidget(_app(Builder(builder: game.builder)));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 800));
        expect(tester.takeException(), isNull, reason: 'setup sheet');

        final start = find.text('开始游戏');
        if (start.evaluate().isNotEmpty) {
          await tester.tap(start.first, warnIfMissed: false);
        }
        await tester.pump(const Duration(milliseconds: 800));
        await tester.pump(const Duration(milliseconds: 800));
        expect(tester.takeException(), isNull, reason: 'game board');
        await _teardown(tester);
      });
    }
  }
}
