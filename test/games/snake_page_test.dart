import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:funme/core/storage/app_store.dart';
import 'package:funme/games/snake/snake_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:funme/l10n/l10n.dart';

const _cols = 15;
const _readyHint = '按方向键或滑动开始';

/// Opens the page and dismisses the setup sheet with the default choices.
Future<void> _startRound(WidgetTester tester) async {
  tester.view.physicalSize = const Size(390, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const MaterialApp(
      locale: Locale('zh'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: SnakePage()));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
  await tester.tap(find.text('开始游戏'));
  await tester.pump();
}

/// Runs the three second countdown; the snake then waits for the first aim.
Future<void> _open(WidgetTester tester) async {
  await _startRound(tester);
  await tester.pump(const Duration(milliseconds: 3100));
  await tester.pump();
}

/// Head position in board cells, read from the snake's white eye pixels — the
/// only pure white inside the board while a round is on screen.
Future<({double col, double row})?> _headCell(WidgetTester tester) async {
  final board = tester.getRect(find.byType(AspectRatio));
  final future = captureImage(tester.element(find.byType(MaterialApp)));
  final shot = await tester.runAsync(() async {
    final image = await future;
    final data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
    final width = image.width;
    image.dispose();
    return data == null ? null : (data: data, width: width);
  });
  if (shot == null) return null;
  final ByteData data = shot.data;
  var sumX = 0.0;
  var sumY = 0.0;
  var count = 0;
  for (var y = board.top.round(); y < board.bottom.round(); y++) {
    for (var x = board.left.round(); x < board.right.round(); x++) {
      final i = (y * shot.width + x) * 4;
      if (data.getUint8(i) > 250 &&
          data.getUint8(i + 1) > 250 &&
          data.getUint8(i + 2) > 250) {
        sumX += x;
        sumY += y;
        count++;
      }
    }
  }
  if (count == 0) return null;
  final cell = board.width / _cols;
  return (
    col: (sumX / count - board.left) / cell - 0.5,
    row: (sumY / count - board.top) / cell - 0.5,
  );
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppStore.load();
  });

  testWidgets('the snake holds still until the player steers', (tester) async {
    await _open(tester);
    expect(find.text(_readyHint), findsOneWidget);

    final parked = await _headCell(tester);
    expect(parked, isNotNull);
    await tester.pump(const Duration(seconds: 2));
    final waiting = await _headCell(tester);
    expect(waiting!.col, closeTo(parked!.col, 0.05));
    expect(waiting.row, closeTo(parked.row, 0.05));
    expect(find.text('撞到啦！'), findsNothing);

    // The first direction starts the round and is the one it moves in.
    await tester.tap(find.byIcon(Icons.arrow_upward_rounded));
    await tester.pump();
    expect(find.text(_readyHint), findsNothing);
    await tester.pump(const Duration(milliseconds: 700));
    final moving = await _headCell(tester);
    expect(moving!.row, lessThan(parked.row - 1.5));
  });

  testWidgets('aiming during the countdown starts the round on its own',
      (tester) async {
    await _startRound(tester);
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.byIcon(Icons.arrow_upward_rounded));
    await tester.pump();
    // The rest of the countdown runs out without any further input.
    await tester.pump(const Duration(milliseconds: 2200));
    await tester.pump();
    expect(find.text(_readyHint), findsNothing);
    await tester.pump(const Duration(milliseconds: 600));
    final head = await _headCell(tester);
    expect(head!.row, lessThan(9 - 1.5));
  });

  testWidgets('a swipe on the board also aims and starts the round',
      (tester) async {
    await _open(tester);
    final parked = await _headCell(tester);
    final gesture =
        await tester.startGesture(tester.getCenter(find.byType(AspectRatio)));
    await gesture.moveBy(const Offset(-30, 0));
    await gesture.moveBy(const Offset(-30, 0));
    await gesture.up();
    await tester.pump();
    expect(find.text(_readyHint), findsNothing);

    await tester.pump(const Duration(milliseconds: 900));
    final moving = await _headCell(tester);
    expect(moving!.col, lessThan(parked!.col - 1.5));
  });

  testWidgets('the snake slides forward while playing, never backwards',
      (tester) async {
    await _open(tester);
    await tester.tap(find.byIcon(Icons.arrow_forward_rounded));
    await tester.pump();
    final columns = <double>[];
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 120));
      final head = await _headCell(tester);
      if (head != null) columns.add(head.col);
      if (find.text('撞到啦！').evaluate().isNotEmpty) break;
    }
    expect(columns.length, greaterThan(4));
    // The head starts near the middle column and moves right every step.
    expect(columns.first, closeTo(_cols / 2, 0.7));
    for (var i = 1; i < columns.length; i++) {
      expect(columns[i], greaterThanOrEqualTo(columns[i - 1] - 0.05),
          reason: 'head went backwards from ${columns[i - 1]} to '
              '${columns[i]}: $columns');
    }
    expect(columns.last, greaterThan(_cols / 2 + 2),
        reason: 'snake barely moved: $columns');
  });
}
