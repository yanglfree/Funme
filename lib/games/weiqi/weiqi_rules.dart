import 'dart:collection';
import 'dart:math' as math;

/// Result of Chinese area scoring (数子法) for a finished Go board.
class WeiqiScore {
  const WeiqiScore({
    required this.blackStones,
    required this.whiteStones,
    required this.blackTerritory,
    required this.whiteTerritory,
    required this.komi,
    required this.territoryMap,
  });

  final int blackStones;
  final int whiteStones;
  final int blackTerritory;
  final int whiteTerritory;
  final double komi;

  /// Per-cell owner for empty intersections: 0 = black, 1 = white, -1 = neutral/occupied.
  final List<int> territoryMap;

  double get blackTotal => (blackStones + blackTerritory).toDouble();
  double get whiteTotal => whiteStones + whiteTerritory + komi;
  int get winner => blackTotal > whiteTotal ? 0 : 1;
  double get margin => (blackTotal - whiteTotal).abs();
}

/// Go (Weiqi) game state with capture, suicide prevention, simple Ko, and pass.
/// Cells hold -1 (empty), 0 (black, moves first), or 1 (white).
/// A move of [passMove] (-1) represents passing a turn.
class WeiqiState {
  const WeiqiState({
    required this.size,
    required this.cells,
    required this.turn,
    this.lastMove,
    this.captures = const [0, 0],
    this.consecutivePasses = 0,
    this.koPoint,
    this.lastCaptured = const [],
    this.moveNumber = 0,
  });

  factory WeiqiState.initial(int size) => WeiqiState(
        size: size,
        cells: List.filled(size * size, -1),
        turn: 0,
      );

  static const int passMove = -1;

  final int size;
  final List<int> cells;
  final int turn;
  final int? lastMove;
  final List<int> captures;
  final int consecutivePasses;
  final int? koPoint;
  final List<int> lastCaptured;
  final int moveNumber;

  bool get over => consecutivePasses >= 2;

  /// Chinese-style komi: 5.5 for 9x9, 7.5 for 13x13 and 19x19.
  double get komi => size == 9 ? 5.5 : 7.5;

  bool inside(int x, int y) => x >= 0 && y >= 0 && x < size && y < size;

  int at(int x, int y) => cells[y * size + x];

  List<int> neighbors(int index) {
    final x = index % size;
    final y = index ~/ size;
    final out = <int>[];
    if (x > 0) out.add(index - 1);
    if (x < size - 1) out.add(index + 1);
    if (y > 0) out.add(index - size);
    if (y < size - 1) out.add(index + size);
    return out;
  }

  /// Returns all connected stones of the stone at [index] and its liberty indices.
  ({Set<int> stones, Set<int> liberties}) groupAt(int index) {
    return _groupIn(cells, size, index);
  }

  /// Returns a list of liberty counts per cell (0 for empty intersections).
  List<int> libertyCounts() {
    final counts = List<int>.filled(cells.length, 0);
    final visited = List<bool>.filled(cells.length, false);
    for (var i = 0; i < cells.length; i++) {
      if (cells[i] < 0 || visited[i]) continue;
      final g = _groupIn(cells, size, i);
      final libs = g.liberties.length;
      for (final s in g.stones) {
        visited[s] = true;
        counts[s] = libs;
      }
    }
    return counts;
  }

  static ({Set<int> stones, Set<int> liberties}) _groupIn(
      List<int> board, int size, int index) {
    final color = board[index];
    assert(color >= 0);
    final stones = <int>{index};
    final liberties = <int>{};
    final queue = Queue<int>()..add(index);
    while (queue.isNotEmpty) {
      final cur = queue.removeFirst();
      final x = cur % size;
      final y = cur ~/ size;
      void check(int n) {
        final v = board[n];
        if (v < 0) {
          liberties.add(n);
        } else if (v == color && stones.add(n)) {
          queue.add(n);
        }
      }

      if (x > 0) check(cur - 1);
      if (x < size - 1) check(cur + 1);
      if (y > 0) check(cur - size);
      if (y < size - 1) check(cur + size);
    }
    return (stones: stones, liberties: liberties);
  }

  bool isLegal(int index) {
    if (over) return false;
    if (index == passMove) return true;
    if (index < 0 || index >= cells.length) return false;
    if (cells[index] >= 0) return false;
    if (index == koPoint) return false;

    final adj = neighbors(index);
    // Any empty neighbor guarantees at least one liberty.
    for (final n in adj) {
      if (cells[n] < 0) return true;
    }
    // Capturing an adjacent opponent group in atari is legal (not suicide).
    final foe = 1 - turn;
    for (final n in adj) {
      if (cells[n] == foe && groupAt(n).liberties.length == 1) {
        return true;
      }
    }
    // Otherwise, legal only if an adjacent friendly group has >= 2 liberties.
    for (final n in adj) {
      if (cells[n] == turn && groupAt(n).liberties.length >= 2) {
        return true;
      }
    }
    return false;
  }

  List<int> legalMoves({bool includePass = true}) {
    if (over) return const [];
    final moves = <int>[
      for (var i = 0; i < cells.length; i++)
        if (isLegal(i)) i,
    ];
    if (includePass) moves.add(passMove);
    return moves;
  }

  WeiqiState play(int index) {
    assert(isLegal(index), 'Illegal Weiqi move: $index');
    if (index == passMove) {
      return WeiqiState(
        size: size,
        cells: cells,
        turn: 1 - turn,
        lastMove: passMove,
        captures: captures,
        consecutivePasses: consecutivePasses + 1,
        koPoint: null,
        lastCaptured: const [],
        moveNumber: moveNumber + 1,
      );
    }

    final next = List<int>.of(cells)..[index] = turn;
    final foe = 1 - turn;
    final captured = <int>[];
    final visitedFoe = <int>{};

    for (final n in neighbors(index)) {
      if (next[n] == foe && !visitedFoe.contains(n)) {
        final g = _groupIn(next, size, n);
        visitedFoe.addAll(g.stones);
        if (g.liberties.isEmpty) {
          for (final s in g.stones) {
            next[s] = -1;
            captured.add(s);
          }
        }
      }
    }

    final nextCaptures = List<int>.of(captures);
    nextCaptures[turn] += captured.length;

    int? nextKo;
    if (captured.length == 1) {
      final selfGroup = _groupIn(next, size, index);
      if (selfGroup.stones.length == 1 && selfGroup.liberties.length == 1) {
        nextKo = captured.first;
      }
    }

    return WeiqiState(
      size: size,
      cells: next,
      turn: 1 - turn,
      lastMove: index,
      captures: nextCaptures,
      consecutivePasses: 0,
      koPoint: nextKo,
      lastCaptured: captured,
      moveNumber: moveNumber + 1,
    );
  }

  /// Computes Chinese area score (stones + enclosed empty intersections + komi).
  WeiqiScore score() {
    var blackStones = 0;
    var whiteStones = 0;
    for (final v in cells) {
      if (v == 0) blackStones++;
      if (v == 1) whiteStones++;
    }

    final territoryMap = List<int>.filled(cells.length, -1);
    final visited = List<bool>.filled(cells.length, false);
    var blackTerritory = 0;
    var whiteTerritory = 0;

    for (var i = 0; i < cells.length; i++) {
      if (cells[i] >= 0 || visited[i]) continue;
      final region = <int>[];
      var touchesBlack = false;
      var touchesWhite = false;
      final queue = Queue<int>()..add(i);
      visited[i] = true;

      while (queue.isNotEmpty) {
        final cur = queue.removeFirst();
        region.add(cur);
        for (final n in neighbors(cur)) {
          final v = cells[n];
          if (v == 0) {
            touchesBlack = true;
          } else if (v == 1) {
            touchesWhite = true;
          } else if (!visited[n]) {
            visited[n] = true;
            queue.add(n);
          }
        }
      }

      if (touchesBlack && !touchesWhite) {
        blackTerritory += region.length;
        for (final p in region) {
          territoryMap[p] = 0;
        }
      } else if (touchesWhite && !touchesBlack) {
        whiteTerritory += region.length;
        for (final p in region) {
          territoryMap[p] = 1;
        }
      }
    }

    return WeiqiScore(
      blackStones: blackStones,
      whiteStones: whiteStones,
      blackTerritory: blackTerritory,
      whiteTerritory: whiteTerritory,
      komi: komi,
      territoryMap: territoryMap,
    );
  }
}

/// Heuristic + tactical Go AI supporting 9x9, 13x13, and 19x19.
abstract final class WeiqiAi {
  static bool _isTrueEye(WeiqiState s, int index, int side) {
    final adj = s.neighbors(index);
    for (final n in adj) {
      if (s.cells[n] != side) return false;
    }
    final x = index % s.size;
    final y = index ~/ s.size;
    var foeDiags = 0;
    var offBoardDiags = 0;
    for (final (dx, dy) in const [(-1, -1), (1, -1), (-1, 1), (1, 1)]) {
      final nx = x + dx;
      final ny = y + dy;
      if (!s.inside(nx, ny)) {
        offBoardDiags++;
      } else if (s.at(nx, ny) == 1 - side) {
        foeDiags++;
      }
    }
    return offBoardDiags > 0 ? foeDiags == 0 : foeDiags <= 1;
  }

  static double _evaluateMove(WeiqiState s, int index, int me) {
    final foe = 1 - me;
    final n = s.size;
    final x = index % n;
    final y = index ~/ n;
    final adj = s.neighbors(index);

    // Precompute adjacent groups in current state.
    final friendlyGroups = <int, ({Set<int> stones, Set<int> liberties})>{};
    final foeGroups = <int, ({Set<int> stones, Set<int> liberties})>{};
    var emptyAdj = 0;
    for (final nb in adj) {
      final v = s.cells[nb];
      if (v < 0) {
        emptyAdj++;
      } else if (v == me) {
        if (!friendlyGroups.values.any((g) => g.stones.contains(nb))) {
          friendlyGroups[nb] = s.groupAt(nb);
        }
      } else {
        if (!foeGroups.values.any((g) => g.stones.contains(nb))) {
          foeGroups[nb] = s.groupAt(nb);
        }
      }
    }

    var score = 0.0;
    var capturedCount = 0;
    for (final g in foeGroups.values) {
      if (g.liberties.length == 1) {
        capturedCount += g.stones.length;
        // Capturing stones in atari is high priority.
        score += 120.0 + g.stones.length * 45.0;
      } else if (g.liberties.length == 2) {
        // Putting an opponent group in atari.
        score += 28.0 + g.stones.length * 10.0;
      } else if (g.liberties.length == 3) {
        score += 8.0 + g.stones.length * 2.0;
      }
    }

    // Saving own group in atari!
    var savedStones = 0;
    for (final g in friendlyGroups.values) {
      if (g.liberties.length == 1) {
        savedStones += g.stones.length;
      }
    }

    // Compute resulting liberties of our group after playing at index.
    final next = s.play(index);
    final selfGroup = next.groupAt(index);
    final newLibs = selfGroup.liberties.length;

    if (savedStones > 0) {
      if (newLibs >= 2) {
        score += 100.0 + savedStones * 38.0 + math.min(newLibs, 4) * 6.0;
      } else if (capturedCount == 0) {
        // Extending into another 1-liberty dead end.
        score -= 40.0;
      }
    }

    // Penalize self-atari unless it captures or is a ko/snapback threat.
    if (newLibs == 1 && capturedCount == 0) {
      score -= 55.0 + selfGroup.stones.length * 12.0;
    } else if (newLibs >= 3) {
      score += 6.0;
    }

    // Connecting two or more separate friendly groups is strong.
    if (friendlyGroups.length >= 2) {
      score += 22.0 * (friendlyGroups.length - 1);
    }

    // Cutting two or more separate opponent groups is strong.
    if (foeGroups.length >= 2) {
      score += 24.0 * (foeGroups.length - 1);
    }

    // Never fill own true eye unless it captures.
    if (_isTrueEye(s, index, me) && capturedCount == 0) {
      score -= 200.0;
    }

    // Positional / shape heuristics.
    final edgeDist =
        math.min(math.min(x, n - 1 - x), math.min(y, n - 1 - y));
    if (s.moveNumber < n * n ~/ 3) {
      // Opening & early middle game: prefer 3rd and 4th lines, star points.
      if (edgeDist == 2 || edgeDist == 3) {
        score += 14.0;
      } else if (edgeDist == 1) {
        score += 2.0;
      } else if (edgeDist == 0) {
        score -= 14.0;
      }
      // Bonus for star points in early opening.
      if (s.moveNumber < 10 && _isStarPoint(n, x, y)) {
        score += 12.0;
      }
    } else {
      // Endgame: avoid pointless first-line moves unless capturing/connecting.
      if (edgeDist == 0 && capturedCount == 0 && foeGroups.isEmpty) {
        score -= 8.0;
      }
    }

    // Proximity to existing stones (local fighting & extensions within 2 steps).
    var nearbyFoe = 0;
    var nearbyMe = 0;
    for (var dy = -2; dy <= 2; dy++) {
      for (var dx = -2; dx <= 2; dx++) {
        if (dx == 0 && dy == 0) continue;
        final nx = x + dx;
        final ny = y + dy;
        if (!s.inside(nx, ny)) continue;
        final v = s.at(nx, ny);
        if (v < 0) continue;
        final dist = dx.abs() + dy.abs();
        final w = dist == 1 ? 3 : (dist == 2 ? 2 : 1);
        if (v == foe) {
          nearbyFoe += w;
        } else {
          nearbyMe += w;
        }
      }
    }
    score += math.min(nearbyFoe, 8) * 1.8 + math.min(nearbyMe, 8) * 1.2;

    // Slight preference for open space when no nearby stones exist.
    score += emptyAdj * 0.8;

    return score;
  }

  static bool _isStarPoint(int n, int x, int y) {
    final edge = n >= 13 ? 3 : 2;
    final mid = n ~/ 2;
    final pts = n == 19 ? [edge, mid, n - 1 - edge] : [edge, n - 1 - edge];
    if (x == mid && y == mid) return true;
    return pts.contains(x) && pts.contains(y);
  }

  static int choose(WeiqiState s, int level, {math.Random? random}) {
    if (s.over) return WeiqiState.passMove;
    final rng = random ?? math.Random();
    final me = s.turn;
    final legal = s.legalMoves(includePass: false);
    if (legal.isEmpty) return WeiqiState.passMove;

    // Prevent endless games.
    if (s.moveNumber >= s.size * s.size * 2) {
      return WeiqiState.passMove;
    }

    final scored = <(int, double)>[];
    for (final m in legal) {
      scored.add((m, _evaluateMove(s, m, me)));
    }
    scored.sort((a, b) => b.$2.compareTo(a.$2));

    // If the best move is filling own eye or severely negative, pass.
    if (scored.first.$2 < -20.0) {
      return WeiqiState.passMove;
    }
    // If opponent just passed and no meaningful tactical/territorial move remains.
    if (s.lastMove == WeiqiState.passMove && scored.first.$2 < 8.0) {
      final currentScore = s.score();
      final leading = currentScore.winner == me;
      if (leading || scored.first.$2 < 3.0) {
        return WeiqiState.passMove;
      }
    }

    if (level == 0) {
      if (scored.first.$2 >= 100.0) {
        final urgent =
            scored.where((e) => e.$2 >= scored.first.$2 - 30.0).toList();
        return urgent[rng.nextInt(urgent.length)].$1;
      }
      final pool = scored.take(math.min(6, scored.length)).toList();
      return pool[rng.nextInt(pool.length)].$1;
    }

    if (level == 1) {
      final best = scored.first.$2;
      final nearBest =
          scored.where((e) => e.$2 >= best - 6.0).take(3).toList();
      return nearBest[rng.nextInt(nearBest.length)].$1;
    }

    // Hard (level >= 2): 1-ply opponent-reply check on top candidates.
    final topK = scored.take(math.min(10, scored.length)).toList();
    var bestMove = topK.first.$1;
    var bestNet = double.negativeInfinity;

    for (final (move, baseScore) in topK) {
      final after = s.play(move);
      final oppMoves = after.legalMoves(includePass: false);
      var maxOppReply = 0.0;
      if (oppMoves.isNotEmpty) {
        // Check opponent's strongest local/tactical responses.
        for (final om in oppMoves) {
          final ox = om % s.size;
          final oy = om ~/ s.size;
          final mx = move % s.size;
          final my = move ~/ s.size;
          // Evaluate opponent moves near our move or tactical captures.
          final local = (ox - mx).abs() <= 3 && (oy - my).abs() <= 3;
          if (!local && after.cells[om] >= 0) continue;
          if (local || _hasAtariNeighbor(after, om, me)) {
            final oppVal = _evaluateMove(after, om, 1 - me);
            if (oppVal > maxOppReply) maxOppReply = oppVal;
          }
        }
      }
      final net = baseScore - maxOppReply * 0.45;
      if (net > bestNet) {
        bestNet = net;
        bestMove = move;
      }
    }
    return bestMove;
  }

  static bool _hasAtariNeighbor(WeiqiState s, int index, int targetSide) {
    for (final n in s.neighbors(index)) {
      if (s.cells[n] == targetSide && s.groupAt(n).liberties.length == 1) {
        return true;
      }
    }
    return false;
  }
}

/// Isolate entry point for [compute].
int weiqiAiEntry(
    (List<int>, int, int, int, int?, List<int>, int, int?, int) args) {
  final (
    cells,
    size,
    turn,
    level,
    lastMove,
    captures,
    consecutivePasses,
    koPoint,
    moveNumber,
  ) = args;
  return WeiqiAi.choose(
    WeiqiState(
      size: size,
      cells: cells,
      turn: turn,
      lastMove: lastMove,
      captures: captures,
      consecutivePasses: consecutivePasses,
      koPoint: koPoint,
      moveNumber: moveNumber,
    ),
    level,
  );
}
