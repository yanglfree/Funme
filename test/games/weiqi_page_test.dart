import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:funme/core/storage/app_store.dart';
import 'package:funme/core/theme/fun_theme.dart';
import 'package:funme/games/weiqi/weiqi_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _openDuo(WidgetTester tester) async {
  tester.view.physicalSize = const Size(780, 1600);
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(
    theme: buildFunTheme(),
    home: const WeiqiPage(),
  ));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 800));
  await tester.tap(find.text('两人对战'));
  await tester.pump(const Duration(milliseconds: 200));
  await tester.tap(find.text('开始游戏'));
  await tester.pump(const Duration(milliseconds: 800));
  await tester.pump(const Duration(milliseconds: 800));
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppStore.load();
  });

  testWidgets('weiqi setup shows board size choices and plays pass to end',
      (tester) async {
    await _openDuo(tester);

    expect(find.text('停一手'), findsOneWidget);
    expect(find.text('悔棋'), findsOneWidget);
    expect(find.text('提示'), findsOneWidget);
    expect(find.textContaining('贴 5.5 目'), findsOneWidget);

    // Tap center of board to place a stone.
    final board = find.byType(AspectRatio).first;
    await tester.tap(board);
    await tester.pump(const Duration(milliseconds: 400));

    // Both players pass -> ends the game and shows result overlay.
    await tester.tap(find.text('停一手'));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('停一手'));
    await tester.pump(const Duration(milliseconds: 1200));

    expect(find.textContaining('赢啦'), findsWidgets);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 5));
  });
}
