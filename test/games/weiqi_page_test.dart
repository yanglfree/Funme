import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:funme/core/storage/app_store.dart';
import 'package:funme/core/theme/fun_theme.dart';
import 'package:funme/games/weiqi/weiqi_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:funme/l10n/l10n.dart';

Future<void> _openDuo(WidgetTester tester, {bool verifySetup = false}) async {
  tester.view.physicalSize = const Size(780, 1600);
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(
    locale: const Locale('zh'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    theme: buildFunTheme(),
    home: const WeiqiPage(),
  ));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 800));
  if (verifySetup) {
    expect(find.text('显示气数'), findsOneWidget);
  }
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
    await _openDuo(tester, verifySetup: true);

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

  testWidgets('weiqi liberty toggle switches state, persists, and renders',
      (tester) async {
    await _openDuo(tester, verifySetup: true);

    expect(find.text('气数'), findsOneWidget);
    expect(find.text('关'), findsOneWidget);
    expect(find.text('开'), findsNothing);

    // Toggle ON.
    await tester.tap(find.text('气数'));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('开'), findsOneWidget);
    expect(find.text('关'), findsNothing);
    expect(AppStore.instance.setup('weiqi')?['liberties'], 'on');

    // Place a stone while liberty display is ON.
    final board = find.byType(AspectRatio).first;
    await tester.tap(board);
    await tester.pump(const Duration(milliseconds: 400));

    // Toggle OFF.
    await tester.tap(find.text('气数'));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('关'), findsOneWidget);
    expect(find.text('开'), findsNothing);
    expect(AppStore.instance.setup('weiqi')?['liberties'], 'off');
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 5));
  });
}
