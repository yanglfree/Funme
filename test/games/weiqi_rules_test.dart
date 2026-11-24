import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:funme/games/weiqi/weiqi_rules.dart';

WeiqiState _play(int size, List<(int, int)> moves) {
  var s = WeiqiState.initial(size);
  for (final (x, y) in moves) {
    s = s.play(y * size + x);
  }
  return s;
}

void main() {
  test('captures single stone and multi-stone group when liberties reach zero',
      () {
    // Surround a white stone at (1, 1) on a 9x9 board.
    var s = _play(9, [
      (1, 0), // B
      (1, 1), // W
      (0, 1), // B
      (8, 8), // W
      (2, 1), // B
      (8, 7), // W
    ]);
    expect(s.at(1, 1), 1);
    s = s.play(2 * 9 + 1); // B at (1, 2) captures W at (1, 1)
    expect(s.at(1, 1), -1);
    expect(s.captures, [1, 0]);
    expect(s.lastCaptured, [1 * 9 + 1]);

    // Multi-stone capture in the corner: W at (0,0) and (1,0), B surrounds.
    var m = _play(9, [
      (2, 0), // B
      (0, 0), // W
      (0, 1), // B
      (1, 0), // W
    ]);
    expect(m.at(0, 0), 1);
    expect(m.at(1, 0), 1);
    m = m.play(1 * 9 + 1); // B at (1, 1) captures both
    expect(m.at(0, 0), -1);
    expect(m.at(1, 0), -1);
    expect(m.captures, [2, 0]);
  });

  test('suicide is illegal unless it captures opponent stones', () {
    // Corner (0, 0) surrounded by Black at (1, 0) and (0, 1). White cannot suicide.
    final s = _play(9, [
      (1, 0), // B
      (8, 8), // W
      (0, 1), // B
    ]);
    expect(s.isLegal(0), isFalse);

    // But if White has (2, 0) and (1, 1), and Black is at (1, 0) with (0, 1) empty,
    // wait: if Black is at (1, 0) surrounded by W(2,0), W(1,1), W(0,1) ->
    // Playing W at (0, 0) captures B(1, 0) even though (0, 0) has no empty neighbors.
    final cap = _play(9, [
      (1, 0), // B
      (2, 0), // W
      (8, 8), // B
      (1, 1), // W
      (8, 7), // B
      (0, 1), // W
      (8, 6), // B
    ]);
    expect(cap.isLegal(0), isTrue);
    final after = cap.play(0);
    expect(after.at(0, 0), 1);
    expect(after.at(1, 0), -1);
    expect(after.captures[1], 1);
  });

  test('ko rule forbids immediate recapture and clears after another move', () {
    // Classic Ko shape around (1, 0) and (2, 0):
    // B at (1,0), (0,1), (2,1)? Let's set up standard side ko:
    // Row 0: . B W .  -> (1,0)=B, (2,0)=W
    // Row 1: B . . W  -> (0,1)=B, (3,1)=W
    // Actually simpler:
    // (1,0)=B, (0,1)=B, (1,2)=B (surrounds (1,1) except (2,1))
    // (2,0)=W, (3,1)=W, (2,2)=W (surrounds (2,1) except (1,1))
    // Then B plays (2,1)? No, B at (2,1) would be captured? Wait:
    // Place W at (1,1), then B plays (2,1) to capture W(1,1)?
    // Let's check: W(1,1) has neighbors (0,1)=B, (1,0)=B, (1,2)=B, (2,1)=empty!
    // And (2,1) has neighbors (2,0)=W, (3,1)=W, (2,2)=W, (1,1)=W.
    // When B plays (2,1), it captures W(1,1), leaving B(2,1) with 1 stone and 1 liberty (1,1).
    var s = _play(9, [
      (1, 0), // B
      (2, 0), // W
      (0, 1), // B
      (3, 1), // W
      (1, 2), // B
      (2, 2), // W
      (8, 8), // B
      (1, 1), // W -> now W(1,1) has 1 liberty at (2,1)
    ]);
    const bCapture = 1 * 9 + 2; // (2, 1)
    const wKoPoint = 1 * 9 + 1; // (1, 1)
    s = s.play(bCapture);
    expect(s.at(1, 1), -1);
    expect(s.koPoint, wKoPoint);
    expect(s.isLegal(wKoPoint), isFalse);

    // After White plays elsewhere and Black responds elsewhere, White can recapture.
    s = s.play(8 * 9 + 7); // W elsewhere
    expect(s.koPoint, isNull);
    s = s.play(8 * 9 + 6); // B elsewhere
    expect(s.isLegal(wKoPoint), isTrue);
  });

  test('consecutive passes end the game and compute Chinese area score', () {
    // Black encloses top-left 2x2 corner (4 points: (0,0), (1,0), (0,1), (1,1))
    // with stones at (2,0), (2,1), (2,2), (1,2), (0,2) = 5 black stones.
    var s = _play(9, [
      (2, 0),
      (8, 8),
      (2, 1),
      (8, 7),
      (2, 2),
      (8, 6),
      (1, 2),
      (7, 8),
      (0, 2),
    ]);
    s = s.play(WeiqiState.passMove);
    expect(s.over, isFalse);
    expect(s.consecutivePasses, 1);
    s = s.play(WeiqiState.passMove);
    expect(s.over, isTrue);
    expect(s.consecutivePasses, 2);

    final sc = s.score();
    expect(sc.blackStones, 5);
    expect(sc.whiteStones, 4);
    expect(sc.blackTerritory, 4);
    expect(sc.whiteTerritory, 0);
    expect(sc.komi, 5.5);
    expect(sc.blackTotal, 9.0);
    expect(sc.whiteTotal, 9.5);
    expect(sc.winner, 1);
  });

  test('AI captures opponent in atari across all difficulty levels', () {
    // White stone at (4, 4) has 3 black neighbors; black to move and capture at (4, 5).
    final s = _play(9, [
      (4, 3), // B
      (4, 4), // W
      (3, 4), // B
      (0, 0), // W
      (5, 4), // B
      (0, 1), // W
    ]);
    for (final level in [0, 1, 2]) {
      final move = WeiqiAi.choose(s, level, random: math.Random(42));
      expect(move, 5 * 9 + 4, reason: 'level $level should capture at (4,5)');
    }
  });

  test('AI works cleanly on 13x13 and 19x19 boards', () {
    for (final size in [13, 19]) {
      final s = WeiqiState.initial(size);
      final move = WeiqiAi.choose(s, 2, random: math.Random(1));
      expect(move, greaterThanOrEqualTo(0));
      expect(s.isLegal(move), isTrue);
    }
  });

  test(
      'libertyCounts computes liberties for single stones, groups, atari and captures',
      () {
    // Empty board -> all 0.
    final empty = WeiqiState.initial(9);
    expect(empty.libertyCounts().every((c) => c == 0), isTrue);

    // Single stones: corner (0,0) -> 2, edge (4,0) -> 3, center (4,4) -> 4.
    var s = _play(9, [
      (0, 0), // B corner
      (4, 0), // W edge
      (4, 4), // B center
    ]);
    var libs = s.libertyCounts();
    expect(libs[0], 2);
    expect(libs[4], 3);
    expect(libs[4 * 9 + 4], 4);
    expect(libs[1], 0);

    // Connected 2-stone black group at (4,4) and (4,5) -> both have 6 liberties.
    s = s.play(8 * 9 + 8); // W away
    s = s.play(5 * 9 + 4); // B connects at (4,5)
    libs = s.libertyCounts();
    expect(libs[4 * 9 + 4], 6);
    expect(libs[5 * 9 + 4], 6);

    // Stone in atari -> 1 liberty; after capture, captured cell is 0 and
    // capturing stones have updated liberties.
    var atari = _play(9, [
      (1, 0), // B
      (0, 0), // W in corner with 1 liberty at (0,1)
    ]);
    expect(atari.libertyCounts()[0], 1);
    atari = atari.play(1 * 9 + 0); // B captures W(0,0) at (0,1)
    final afterLibs = atari.libertyCounts();
    expect(afterLibs[0], 0);
    expect(afterLibs[1], 3);
    expect(afterLibs[9], 3);
  });
}
