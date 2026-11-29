import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:funme/core/storage/app_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('score games keep Top 10 best sorted descending and track rank',
      () async {
    final store = await AppStore.load();
    final scores = [50, 120, 30, 400, 210, 90, 310, 15, 260, 180, 500, 75];
    SubmitOutcome? topOutcome;
    SubmitOutcome? outsideOutcome;
    for (var i = 0; i < scores.length; i++) {
      final res = store.submit(
        'snake',
        stars: scores[i] >= 300 ? 3 : (scores[i] >= 100 ? 2 : 1),
        win: true,
        score: scores[i],
        playedAt: DateTime(2026, 11, 29, 10, i),
      );
      if (scores[i] == 500) topOutcome = res;
      if (scores[i] == 15) outsideOutcome = res;
    }

    expect(topOutcome?.bestRank, 1);
    expect(outsideOutcome?.bestRank, isNotNull); // was #8 when inserted

    final best = store.bestRecords('snake');
    expect(best.length, 10);
    expect(
      best.map((r) => r.score).toList(),
      [500, 400, 310, 260, 210, 180, 120, 90, 75, 50],
    );

    // 11th+ score after 10 stronger scores should not enter Top 10
    final weak = store.submit('snake', stars: 0, win: false, score: 10);
    expect(weak.bestRank, isNull);
    expect(store.bestRecords('snake').length, 10);
    expect(store.roundHistory('snake').length, 13);
    expect(store.roundHistory('snake').first.score, 10);
  });

  test('history cap never evicts historical all-time Top 10 records', () async {
    final store = await AppStore.load();
    store.submit(
      'merge2048',
      stars: 3,
      win: true,
      score: 99999,
      playedAt: DateTime(2026, 1, 1),
    );
    for (var i = 0; i < AppStore.maxHistoryPerGame + 15; i++) {
      store.submit(
        'merge2048',
        stars: 1,
        win: false,
        score: 100 + i,
        playedAt: DateTime(2026, 2, 1).add(Duration(minutes: i)),
      );
    }

    expect(store.roundHistory('merge2048').length, AppStore.maxHistoryPerGame);
    expect(store.bestRecords('merge2048').first.score, 99999);
    expect(store.record('merge2048').bestScore, 99999);
  });

  test('sudoku ranks wins by stars, difficulty, faster time, then fewer hints',
      () async {
    final store = await AppStore.load();
    store.submit(
      'sudoku',
      stars: 1,
      win: true,
      score: 60,
      lowerIsBetter: true,
      durationSeconds: 60,
      stats: const {'level': 'easy', 'hints': 0},
    );
    store.submit(
      'sudoku',
      stars: 3,
      win: true,
      score: 200,
      lowerIsBetter: true,
      durationSeconds: 200,
      stats: const {'level': 'hard', 'hints': 0},
    );
    store.submit(
      'sudoku',
      stars: 3,
      win: true,
      score: 150,
      lowerIsBetter: true,
      durationSeconds: 150,
      stats: const {'level': 'hard', 'hints': 0},
    );
    store.submit(
      'sudoku',
      stars: 2,
      win: true,
      score: 120,
      lowerIsBetter: true,
      durationSeconds: 120,
      stats: const {'level': 'normal', 'hints': 0},
    );

    final best = store.bestRecords('sudoku');
    expect(best.map((r) => r.durationSeconds).toList(), [150, 200, 120, 60]);
  });

  test('board games record all rounds in history and only wins in Top 10',
      () async {
    final store = await AppStore.load();
    store.submit(
      'gomoku',
      stars: 0,
      win: false,
      outcome: RoundOutcome.lose,
      moves: 10,
      mode: '人机·困难',
    );
    store.submit(
      'gomoku',
      stars: 0,
      win: false,
      outcome: RoundOutcome.draw,
      moves: 30,
      mode: '双人对战',
    );
    store.submit(
      'gomoku',
      stars: 2,
      win: true,
      score: 18,
      lowerIsBetter: true,
      outcome: RoundOutcome.win,
      moves: 18,
      durationSeconds: 90,
      mode: '人机·普通',
    );
    store.submit(
      'gomoku',
      stars: 3,
      win: true,
      score: 25,
      lowerIsBetter: true,
      outcome: RoundOutcome.win,
      moves: 25,
      durationSeconds: 140,
      mode: '人机·困难',
    );
    store.submit(
      'gomoku',
      stars: 3,
      win: true,
      score: 19,
      lowerIsBetter: true,
      outcome: RoundOutcome.win,
      moves: 19,
      durationSeconds: 110,
      mode: '人机·困难',
    );

    expect(store.roundHistory('gomoku').length, 5);
    final best = store.bestRecords('gomoku');
    expect(best.length, 3);
    expect(best.map((r) => (r.stars, r.moves)).toList(), [
      (3, 19),
      (3, 25),
      (2, 18),
    ]);
  });

  test('JSON export and merge/replace import are idempotent and reload-safe',
      () async {
    final store = await AppStore.load();
    store.submit(
      'snake',
      stars: 2,
      win: true,
      score: 150,
      mode: '经典·标准',
      playedAt: DateTime(2026, 11, 29, 12, 0),
    );
    store.submit(
      'pusher',
      stars: 3,
      win: true,
      score: 88,
      mode: '街机模式',
      playedAt: DateTime(2026, 11, 29, 12, 5),
    );

    final allJson = store.exportRecordsJson();
    final snakeOnlyJson = store.exportRecordsJson(gameId: 'snake');

    // Re-importing the exact same JSON in merge mode is idempotent.
    final dup = store.importRecordsJson(allJson, mode: RecordImportMode.merge);
    expect(dup.addedRounds, 0);
    expect(store.roundHistory('snake').length, 1);
    expect(store.record('snake').plays, 1);

    // Clear and restore from full backup.
    await store.clearRecords();
    expect(store.totalRoundCount(), 0);
    final restored =
        store.importRecordsJson(allJson, mode: RecordImportMode.merge);
    expect(restored.importedGames, 2);
    expect(restored.addedRounds, 2);
    expect(store.bestRecords('snake').first.score, 150);
    expect(store.bestRecords('pusher').first.score, 88);

    // Add a new higher score locally, then merge an older single-game export.
    store.submit(
      'snake',
      stars: 3,
      win: true,
      score: 360,
      playedAt: DateTime(2026, 11, 29, 13, 0),
    );
    store.importRecordsJson(
      snakeOnlyJson,
      mode: RecordImportMode.merge,
      onlyGameId: 'snake',
    );
    expect(store.bestRecords('snake').map((r) => r.score).toList(), [360, 150]);

    // Replace only snake leaves pusher intact.
    store.importRecordsJson(
      snakeOnlyJson,
      mode: RecordImportMode.replace,
      onlyGameId: 'snake',
    );
    expect(store.bestRecords('snake').map((r) => r.score).toList(), [150]);
    expect(store.bestRecords('pusher').first.score, 88);

    // Survives full reload from SharedPreferences.
    final reloaded = await AppStore.load();
    expect(reloaded.bestRecords('snake').first.score, 150);
    expect(reloaded.roundHistory('pusher').first.score, 88);
  });

  test('JSON import rejects invalid or foreign payloads with FormatException',
      () async {
    final store = await AppStore.load();
    expect(
      () => store.importRecordsJson(''),
      throwsFormatException,
    );
    expect(
      () => store.importRecordsJson('{not-json'),
      throwsFormatException,
    );
    expect(
      () => store.importRecordsJson(jsonEncode({'app': 'other', 'games': {}})),
      throwsFormatException,
    );
    expect(
      () => store.importRecordsJson(
        jsonEncode({'app': 'funme', 'schemaVersion': 99, 'games': {}}),
      ),
      throwsFormatException,
    );
  });
}
