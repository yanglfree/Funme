import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:funme/core/game/duel.dart';
import 'package:funme/core/storage/app_store.dart';
import 'package:funme/core/theme/fun_theme.dart';
import 'package:funme/core/widgets/candy_button.dart';
import 'package:funme/games/gomoku/gomoku_page.dart';
import 'package:funme/games/weiqi/weiqi_page.dart';
import 'package:funme/games/xiangqi/xiangqi_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _openDuo(WidgetTester tester, Widget page) async {
  tester.view.physicalSize = const Size(780, 1600);
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(
    theme: buildFunTheme(),
    home: page,
  ));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 800));
  await tester.tap(find.text('两人对战'));
  await tester.pump(const Duration(milliseconds: 200));
  await tester.tap(find.text('开始游戏'));
  await tester.pump(const Duration(milliseconds: 800));
  await tester.pump(const Duration(milliseconds: 800));
}

CandyButton _buttonNamed(WidgetTester tester, String label) =>
    tester.widget<CandyButton>(find.widgetWithText(CandyButton, label));

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppStore.load();
  });

  test('GomokuController undo and redo in duo mode and branch clear', () {
    final c = GomokuController();
    addTearDown(c.dispose);
    c.start(const DuelSetup(mode: PlayMode.duo));

    c.play(40);
    c.play(41);
    expect(c.moveCount, 2);
    expect(c.canUndo, isTrue);
    expect(c.canRedo, isFalse);

    c.undo();
    expect(c.moveCount, 1);
    expect(c.lastMove, 40);
    expect(c.state.cells[41], -1);
    expect(c.canRedo, isTrue);

    c.redo();
    expect(c.moveCount, 2);
    expect(c.lastMove, 41);
    expect(c.state.cells[41], 1);
    expect(c.canRedo, isFalse);

    // Branching from an undone state clears redo history.
    c.undo();
    expect(c.canRedo, isTrue);
    c.play(42);
    expect(c.canRedo, isFalse);
    expect(c.redoCount, 0);
    expect(c.state.cells[42], 1);
  });

  test('WeiqiController undo and redo preserve captures and turn', () {
    final c = WeiqiController();
    addTearDown(c.dispose);
    c.boardSize = 9;
    c.start(const DuelSetup(mode: PlayMode.duo));

    c.play(1); // B (1,0)
    c.play(0); // W (0,0)
    c.play(9); // B (0,1) -> captures W(0,0)
    expect(c.state.captures, [1, 0]);
    expect(c.state.at(0, 0), -1);

    c.undo();
    expect(c.state.captures, [0, 0]);
    expect(c.state.at(0, 0), 1);
    expect(c.canRedo, isTrue);

    c.redo();
    expect(c.state.captures, [1, 0]);
    expect(c.state.at(0, 0), -1);
    expect(c.canRedo, isFalse);
  });

  test('XiangqiController undo and redo in duo mode', () {
    final c = XiangqiController();
    addTearDown(c.dispose);
    c.start(const DuelSetup(mode: PlayMode.duo));

    final m1 = c.state.legalMoves().first;
    c.play(m1);
    final m2 = c.state.legalMoves().first;
    c.play(m2);
    expect(c.moveCount, 2);
    expect(c.lastMove, m2);

    c.undo();
    expect(c.moveCount, 1);
    expect(c.lastMove, m1);
    expect(c.canRedo, isTrue);

    c.redo();
    expect(c.moveCount, 2);
    expect(c.lastMove, m2);
    expect(c.canRedo, isFalse);
  });

  test('DuelController vsAi undo and redo step over AI reply cleanly',
      () async {
    final c = GomokuController();
    addTearDown(c.dispose);
    c.start(const DuelSetup(
      mode: PlayMode.vsAi,
      level: AiLevel.easy,
      humanFirst: true,
    ));

    c.play(84); // center on 13x13
    await Future<void>.delayed(const Duration(milliseconds: 800));
    expect(c.moveCount, 2);
    final aiReply = c.lastMove;
    expect(aiReply, isNotNull);
    expect(c.turn, 0);

    c.undo();
    expect(c.moveCount, 0);
    expect(c.turn, 0);
    expect(c.canRedo, isTrue);

    c.redo();
    expect(c.moveCount, 2);
    expect(c.lastMove, aiReply);
    expect(c.turn, 0);
    expect(c.canRedo, isFalse);
  });

  testWidgets('WeiqiPage and GomokuPage show 下一步 button that redoes undone move',
      (tester) async {
    for (final page in const [WeiqiPage(), GomokuPage()]) {
      await _openDuo(tester, page);

      expect(find.text('悔棋'), findsOneWidget);
      expect(find.text('下一步'), findsOneWidget);
      expect(_buttonNamed(tester, '悔棋').onTap, isNull);
      expect(_buttonNamed(tester, '下一步').onTap, isNull);

      await tester.tap(find.byType(AspectRatio).first);
      await tester.pump(const Duration(milliseconds: 400));
      expect(_buttonNamed(tester, '悔棋').onTap, isNotNull);
      expect(_buttonNamed(tester, '下一步').onTap, isNull);

      await tester.tap(find.text('悔棋'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(_buttonNamed(tester, '悔棋').onTap, isNull);
      expect(_buttonNamed(tester, '下一步').onTap, isNotNull);

      await tester.tap(find.text('下一步'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(_buttonNamed(tester, '悔棋').onTap, isNotNull);
      expect(_buttonNamed(tester, '下一步').onTap, isNull);
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 5));
    }
  });
}
