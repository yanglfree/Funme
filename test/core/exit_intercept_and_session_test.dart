import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:funme/core/game/duel.dart';
import 'package:funme/core/widgets/game_scaffold.dart';
import 'package:funme/games/gomoku/gomoku_page.dart';
import 'package:funme/games/tictactoe/tictactoe_page.dart';
import 'package:funme/l10n/l10n.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('GameScaffold exit confirmation', () {
    testWidgets('intercepts back and shows dialog when game is active',
        (tester) async {
      var exited = false;
      var active = true;

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('zh'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => GameScaffold(
                        title: '测试游戏',
                        isGameActive: () => active,
                        onExit: () => exited = true,
                        body: const SizedBox(),
                      ),
                    ),
                  );
                },
                child: const Text('进入游戏'),
              ),
            ),
          ),
        ),
      );

      // Open the game
      await tester.tap(find.text('进入游戏'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.byType(GameScaffold), findsOneWidget);

      // Simulate back invocation (system edge gesture or pop route)
      final dynamic widgetsAppState = tester.state(find.byType(WidgetsApp));
      await widgetsAppState.didPopRoute();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Dialog should appear
      expect(find.text('要退出游戏吗？'), findsOneWidget);
      expect(find.text('继续玩'), findsOneWidget);
      expect(find.text('退出'), findsOneWidget);

      // Tap "继续玩"
      await tester.tap(find.text('继续玩'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // We should still be in the game, exited flag is false
      expect(find.byType(GameScaffold), findsOneWidget);
      expect(exited, isFalse);

      // Simulate back invocation again
      await widgetsAppState.didPopRoute();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Tap "退出"
      await tester.tap(find.text('退出'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump(const Duration(milliseconds: 400));

      // Exited flag is true and we're back to the home screen
      expect(exited, isTrue);
      expect(find.text('进入游戏'), findsOneWidget);
      expect(find.byType(GameScaffold), findsNothing);
    });
  });

  group('GameScaffold restart confirmation', () {
    testWidgets(
        'shows confirmation dialog when active and honors cancel/confirm',
        (tester) async {
      var restartCount = 0;
      var active = true;

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('zh'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: GameScaffold(
            title: '测试游戏',
            isGameActive: () => active,
            onRestart: () => restartCount++,
            body: const SizedBox(),
          ),
        ),
      );
      await tester.pump();

      // Tap refresh while active -> dialog opens, restart not triggered yet.
      await tester.tap(find.byIcon(Icons.refresh_rounded));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('要重新开始吗？'), findsOneWidget);
      expect(restartCount, 0);

      // Cancel keeps current game.
      await tester.tap(find.text('继续玩'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('要重新开始吗？'), findsNothing);
      expect(restartCount, 0);

      // Confirm triggers restart once.
      await tester.tap(find.byIcon(Icons.refresh_rounded));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(find.text('重新开始'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(restartCount, 1);

      // When inactive, restart runs directly without dialog.
      active = false;
      await tester.tap(find.byIcon(Icons.refresh_rounded));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('要重新开始吗？'), findsNothing);
      expect(restartCount, 2);
    });
  });

  group('Session save & restore', () {
    test('GomokuController saves and restores game state', () {
      final c1 = GomokuController();
      c1.start(const DuelSetup());
      c1.play(0); // Player plays move 0
      final saved = c1.saveSession();
      expect(saved, isNotNull);
      expect(saved!['cells'], isNotNull);
      expect((saved['cells'] as List)[0], equals(0));

      final c2 = GomokuController();
      final ok = c2.restoreSession(saved);
      expect(ok, isTrue);
      expect(c2.started, isTrue);
      expect(c2.state.cells[0], equals(0));
      expect(c2.lastMove, equals(0));
    });

    test('TicTacToeController saves and restores game state', () {
      final c1 = TicTacToeController();
      c1.start(const DuelSetup());
      c1.play(4); // Center cell
      final saved = c1.saveSession();
      expect(saved, isNotNull);
      expect((saved!['cells'] as List)[4], equals(0));

      final c2 = TicTacToeController();
      final ok = c2.restoreSession(saved);
      expect(ok, isTrue);
      expect(c2.started, isTrue);
      expect(c2.state.cells[4], equals(0));
      expect(c2.lastMove, equals(4));
    });
  });
}
