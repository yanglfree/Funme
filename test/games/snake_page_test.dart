import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:funme/core/storage/app_store.dart';
import 'package:funme/games/snake/snake_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:funme/l10n/l10n.dart';

const _cols = 15;

Future<void> _open(WidgetTester tester) async {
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
  // Countdown runs for three seconds.
  await tester.pump(const Duration(milliseconds: 3100));
}

/// Column of the snake head, read from its white eye pixels. The board is the
/// only place with pure white pixels while a round is running.
Future<double?> _headColumn(WidgetTester tester) async {
  final board = tester.getRect(find.byType(AspectRatio));
  final future = captureImage(tester.element(find.byType(MaterialApp)));
  final bytes = await tester.runAsync(() async {
    final image = await future;
    final data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
    image.dispose();
    return data;
  });
  if (bytes == null) return null;
  final ByteData data = bytes;
  final width = data.lengthInBytes ~/ 4 ~/ 800;
  var sum = 0.0;
  var count = 0;
  for (var y = board.top.round(); y < board.bottom.round(); y++) {
    for (var x = board.left.round(); x < board.right.round(); x++) {
      final i = (y * width + x) * 4;
      if (data.getUint8(i) > 250 &&
          data.getUint8(i + 1) > 250 &&
          data.getUint8(i + 2) > 250) {
        sum += x;
        count++;
      }
    }
  }
  if (count == 0) return null;
  final cell = board.width / _cols;
  return (sum / count - board.left) / cell - 0.5;
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppStore.load();
  });

  testWidgets('the snake slides forward while playing, never backwards',
      (tester) async {
    await _open(tester);
    final columns = <double>[];
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 120));
      final col = await _headColumn(tester);
      if (col != null) columns.add(col);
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
