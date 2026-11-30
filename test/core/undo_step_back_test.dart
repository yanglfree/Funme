import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:funme/core/game/duel.dart';
import 'package:funme/core/game/party.dart';
import 'package:funme/core/storage/app_store.dart';
import 'package:funme/core/theme/fun_theme.dart';
import 'package:funme/core/widgets/candy_button.dart';
import 'package:funme/games/checkers/checkers_page.dart';
import 'package:funme/games/gomoku/gomoku_page.dart';
import 'package:funme/games/weiqi/weiqi_page.dart';
import 'package:funme/games/xiangqi/xiangqi_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:funme/l10n/l10n.dart';

Future<void> _openDuo(WidgetTester tester, Widget page) async {
  tester.view.physicalSize = const Size(780, 1600);
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(
    locale: const Locale('zh'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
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

  test('GomokuController multi-step undo and session persistence', () {
    final c = GomokuController();
    addTearDown(c.dispose);
    c.start(const DuelSetup(mode: PlayMode.duo));

    c.play(40);
    c.play(41);
    c.play(42);
    expect(c.moveCount, 3);
    expect(c.canUndo, isTrue);

    final saved = c.saveSession();
    expect(saved, isNotNull);

    // Restore into a fresh controller and verify undo steps back through history.
    final restored = GomokuController();
    addTearDown(restored.dispose);
    expect(restored.restoreSession(saved!), isTrue);
    expect(restored.canUndo, isTrue);
    expect(restored.moveCount, 3);
    expect(restored.lastMove, 42);

    restored.undo();
    expect(restored.moveCount, 2);
    expect(restored.lastMove, 41);
    expect(restored.state.cells[42], -1);

    restored.undo();
    expect(restored.moveCount, 1);
    expect(restored.lastMove, 40);
    expect(restored.state.cells[41], -1);

    restored.undo();
    expect(restored.moveCount, 0);
    expect(restored.canUndo, isFalse);
  });

  test('WeiqiController multi-step undo and session persistence', () {
    final c = WeiqiController();
    addTearDown(c.dispose);
    c.boardSize = 9;
    c.start(const DuelSetup(mode: PlayMode.duo));

    c.play(1); // B (1,0)
    c.play(0); // W (0,0)
    c.play(9); // B (0,1) -> captures W(0,0)
    expect(c.state.captures, [1, 0]);
    expect(c.state.at(0, 0), -1);

    final saved = c.saveSession();
    expect(saved, isNotNull);

    final restored = WeiqiController();
    addTearDown(restored.dispose);
    expect(restored.restoreSession(saved!), isTrue);
    expect(restored.canUndo, isTrue);

    restored.undo();
    expect(restored.state.captures, [0, 0]);
    expect(restored.state.at(0, 0), 1);

    restored.undo();
    expect(restored.state.at(0, 0), -1);
    restored.undo();
    expect(restored.canUndo, isFalse);
  });

  test('XiangqiController multi-step undo and session persistence', () {
    final c = XiangqiController();
    addTearDown(c.dispose);
    c.start(const DuelSetup(mode: PlayMode.duo));

    final m1 = c.state.legalMoves().first;
    c.play(m1);
    final m2 = c.state.legalMoves().first;
    c.play(m2);

    final saved = c.saveSession();
    expect(saved, isNotNull);

    final restored = XiangqiController();
    addTearDown(restored.dispose);
    expect(restored.restoreSession(saved!), isTrue);
    expect(restored.moveCount, 2);
    expect(restored.lastMove, m2);

    restored.undo();
    expect(restored.moveCount, 1);
    expect(restored.lastMove, m1);

    restored.undo();
    expect(restored.moveCount, 0);
    expect(restored.canUndo, isFalse);
  });

  test('DuelController vsAi undo steps back past AI reply to human turn',
      () async {
    final c = GomokuController();
    addTearDown(c.dispose);
    c.start(const DuelSetup(
      mode: PlayMode.vsAi,
      level: AiLevel.easy,
      humanFirst: true,
    ));

    c.play(84);
    await Future<void>.delayed(const Duration(milliseconds: 800));
    expect(c.moveCount, 2);
    expect(c.turn, 0);

    c.undo();
    expect(c.moveCount, 0);
    expect(c.turn, 0);
    expect(c.canUndo, isFalse);
  });

  test('CheckersController undo in duo and vsAi modes', () async {
    final duo = CheckersController();
    addTearDown(duo.dispose);
    duo.start(const PartySetup(
      seats: [SeatKind.human, SeatKind.human],
    ));
    expect(duo.canUndo, isFalse);
    final m1 = duo.state.legalMoves().first;
    duo.play(m1);
    final m2 = duo.state.legalMoves().first;
    duo.play(m2);
    expect(duo.state.moves, 2);
    expect(duo.canUndo, isTrue);

    duo.undo();
    expect(duo.state.moves, 1);
    expect(duo.state.turn, 1);
    duo.undo();
    expect(duo.state.moves, 0);
    expect(duo.canUndo, isFalse);

    final vsAi = CheckersController();
    addTearDown(vsAi.dispose);
    vsAi.start(const PartySetup(
      seats: [SeatKind.human, SeatKind.ai],
      level: AiLevel.easy,
    ));
    vsAi.play(vsAi.state.legalMoves().first);
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    expect(vsAi.state.moves, greaterThanOrEqualTo(2));
    expect(vsAi.canUndo, isTrue);
    vsAi.undo();
    expect(vsAi.state.moves, 0);
    expect(vsAi.state.turn, 0);
    expect(vsAi.canUndo, isFalse);
  });

  testWidgets('WeiqiPage and GomokuPage show 悔棋 only (no 下一步) and step back',
      (tester) async {
    for (final page in const [WeiqiPage(), GomokuPage()]) {
      await _openDuo(tester, page);

      expect(find.text('悔棋'), findsOneWidget);
      expect(find.text('下一步'), findsNothing);
      expect(_buttonNamed(tester, '悔棋').onTap, isNull);

      await tester.tap(find.byType(AspectRatio).first);
      await tester.pump(const Duration(milliseconds: 400));
      expect(_buttonNamed(tester, '悔棋').onTap, isNotNull);

      await tester.tap(find.text('悔棋'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(_buttonNamed(tester, '悔棋').onTap, isNull);
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 5));
    }
  });

  testWidgets('CheckersPage renders 悔棋 button', (tester) async {
    tester.view.physicalSize = const Size(780, 1600);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('zh'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: buildFunTheme(),
      home: const CheckersPage(),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));
    await tester.tap(find.text('开始游戏'));
    await tester.pump(const Duration(milliseconds: 800));
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.text('悔棋'), findsOneWidget);
    expect(find.text('下一步'), findsNothing);
    expect(_buttonNamed(tester, '悔棋').onTap, isNull);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 5));
  });
}
