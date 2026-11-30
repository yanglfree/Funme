import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'game_records.dart';

export 'game_records.dart';

/// Best result of one game on this device.
@immutable
class GameRecord {
  const GameRecord({
    this.stars = 0,
    this.bestScore,
    this.plays = 0,
    this.wins = 0,
  });

  /// Best star rating ever reached (0–3).
  final int stars;

  /// Best score in the game's own unit (points, seconds, moves…).
  final int? bestScore;
  final int plays;
  final int wins;

  static GameRecord fromJson(Map<String, dynamic> json) => GameRecord(
        stars: (json['s'] as num?)?.toInt() ?? 0,
        bestScore: (json['b'] as num?)?.toInt(),
        plays: (json['p'] as num?)?.toInt() ?? 0,
        wins: (json['w'] as num?)?.toInt() ?? 0,
      );

  Map<String, dynamic> toJson() => {
        's': stars,
        if (bestScore != null) 'b': bestScore,
        'p': plays,
        'w': wins,
      };
}

/// Outcome of submitting a result, used by the result overlay to celebrate
/// new records and podium placements.
@immutable
class SubmitOutcome {
  const SubmitOutcome({
    required this.newBestScore,
    required this.newStars,
    this.bestRank,
    this.round,
  });

  final bool newBestScore;
  final bool newStars;

  /// 1-based rank (1–10) if this round entered the game's Top 10 best records.
  final int? bestRank;

  /// The persisted round record created by this submission.
  final RoundRecord? round;
}

/// Device-local persistence for settings, records and last-used setups.
///
/// The app is fully offline, so this is the only state that survives restarts.
class AppStore extends ChangeNotifier {
  AppStore._(this._prefs) {
    _soundOn = _prefs.getBool(_kSound) ?? true;
    _musicOn = _prefs.getBool(_kMusic) ?? true;
    _hapticsOn = _prefs.getBool(_kHaptics) ?? true;
    final rawVolume = _prefs.getDouble(_kVolume) ?? 1.0;
    _volume = rawVolume.isFinite ? rawVolume.clamp(0.0, 1.0).toDouble() : 1.0;
    _playLimitMinutes = _prefs.getInt(_kPlayLimit) ?? 0;
    _days = _decodeNested(_prefs.getString(_kPlayTime));
    _totals = _decodeFlat(_prefs.getString(_kPlayTimeTotal));
    for (final key in _prefs.getKeys()) {
      if (key.startsWith(_kRecordPrefix)) {
        final raw = _prefs.getString(key);
        if (raw == null) continue;
        try {
          _records[key.substring(_kRecordPrefix.length)] =
              GameRecord.fromJson(jsonDecode(raw) as Map<String, dynamic>);
        } on Object {
          // A corrupt record is dropped rather than blocking app start.
        }
      } else if (key.startsWith(_kHistoryPrefix)) {
        final gameId = key.substring(_kHistoryPrefix.length);
        final list = _decodeRoundList(_prefs.getString(key), gameId);
        if (list.isNotEmpty) _history[gameId] = list;
      } else if (key.startsWith(_kBestPrefix)) {
        final gameId = key.substring(_kBestPrefix.length);
        final list = _decodeRoundList(_prefs.getString(key), gameId);
        if (list.isNotEmpty) {
          final policy = GameRecordPolicy.forGame(gameId);
          list.sort(policy.compareBest);
          _best[gameId] = list.take(maxBestPerGame).toList();
        }
      }
    }
  }

  static const maxHistoryPerGame = 200;
  static const maxBestPerGame = 10;

  static const _kSound = 'settings.sound';
  static const _kMusic = 'settings.music';
  static const _kHaptics = 'settings.haptics';
  // Migrated from 'settings.volume' so devices previously stuck at 0.0 by
  // hardware-key interception recover cleanly on upgrade.
  static const _kVolume = 'settings.appVolume';
  static const _kPlayLimit = 'settings.playLimitMinutes';
  static const _kPlayTime = 'playtime.days';
  static const _kPlayTimeTotal = 'playtime.total';
  static const _keepDays = 14;
  static const _kRecordPrefix = 'record.';
  static const _kHistoryPrefix = 'history.';
  static const _kBestPrefix = 'best.';
  static const _kSetupPrefix = 'setup.';
  static const _kSessionPrefix = 'session.';

  static AppStore? _instance;

  static AppStore get instance {
    final store = _instance;
    if (store == null) {
      throw StateError('AppStore.load() must complete before use.');
    }
    return store;
  }

  static Future<AppStore> load() async {
    final prefs = await SharedPreferences.getInstance();
    return _instance = AppStore._(prefs);
  }

  final SharedPreferences _prefs;
  final Map<String, GameRecord> _records = {};
  final Map<String, List<RoundRecord>> _history = {};
  final Map<String, List<RoundRecord>> _best = {};
  int _recordSeq = 0;

  /// Seconds played per local day (`yyyy-mm-dd`) per game id, last 14 days.
  late Map<String, Map<String, int>> _days;

  /// Seconds played per game id since the app was installed or cleared.
  late Map<String, int> _totals;

  late bool _soundOn;
  late bool _musicOn;
  late bool _hapticsOn;
  late double _volume;
  late int _playLimitMinutes;

  bool get soundOn => _soundOn;
  bool get musicOn => _musicOn;
  bool get hapticsOn => _hapticsOn;

  /// App volume 0–1 applied on top of the system volume to cues and music.
  double get volume => _volume;

  /// 0 disables the eye-rest reminder.
  int get playLimitMinutes => _playLimitMinutes;

  set soundOn(bool value) => _setBool(_kSound, value, () => _soundOn = value);
  set musicOn(bool value) => _setBool(_kMusic, value, () => _musicOn = value);
  set hapticsOn(bool value) =>
      _setBool(_kHaptics, value, () => _hapticsOn = value);

  set volume(double value) {
    final next = value.isFinite ? value.clamp(0.0, 1.0).toDouble() : 1.0;
    if ((next - _volume).abs() < 1e-6) return;
    _volume = next;
    _prefs.setDouble(_kVolume, next);
    notifyListeners();
  }

  set playLimitMinutes(int value) {
    _playLimitMinutes = value;
    _prefs.setInt(_kPlayLimit, value);
    notifyListeners();
  }

  void _setBool(String key, bool value, VoidCallback assign) {
    assign();
    _prefs.setBool(key, value);
    notifyListeners();
  }

  GameRecord record(String gameId) => _records[gameId] ?? const GameRecord();

  /// Chronological (newest first) list of completed rounds for [gameId].
  List<RoundRecord> roundHistory(String gameId) =>
      List.unmodifiable(_history[gameId] ?? const []);

  /// Ranked Top 10 best records for [gameId] (index 0 = #1 champion).
  List<RoundRecord> bestRecords(String gameId) =>
      List.unmodifiable(_best[gameId] ?? const []);

  int totalRoundCount([String? gameId]) {
    if (gameId != null) return _history[gameId]?.length ?? 0;
    return _history.values.fold(0, (sum, list) => sum + list.length);
  }

  int get totalStars => _records.values.fold(0, (sum, r) => sum + r.stars);

  /// Records one finished game. [score] is compared with the stored best using
  /// [lowerIsBetter] (moves / seconds) or higher-is-better (points).
  SubmitOutcome submit(
    String gameId, {
    required int stars,
    required bool win,
    int? score,
    bool lowerIsBetter = false,
    RoundOutcome? outcome,
    int? moves,
    int? durationSeconds,
    String? mode,
    String? summary,
    Map<String, dynamic> stats = const {},
    DateTime? playedAt,
  }) {
    final old = record(gameId);
    final policy = GameRecordPolicy.forGame(gameId);
    final at = playedAt ?? DateTime.now();
    final clampedStars = stars.clamp(0, 3);
    final resolvedOutcome =
        outcome ?? (win ? RoundOutcome.win : RoundOutcome.lose);

    final round = RoundRecord(
      id: '${gameId}_${at.millisecondsSinceEpoch}_${++_recordSeq}',
      gameId: gameId,
      playedAt: at,
      outcome: resolvedOutcome,
      stars: clampedStars,
      score: score,
      moves: moves,
      durationSeconds: durationSeconds,
      mode: mode,
      summary: summary,
      stats: stats.isEmpty ? const {} : Map.unmodifiable(stats),
    );

    final history = List<RoundRecord>.of(_history[gameId] ?? const []);
    history.insert(0, round);
    if (history.length > maxHistoryPerGame) {
      history.removeRange(maxHistoryPerGame, history.length);
    }
    _history[gameId] = history;

    int? bestRank;
    if (policy.qualifiesForBest(round)) {
      final bestList = List<RoundRecord>.of(_best[gameId] ?? const [])
        ..add(round);
      bestList.sort(policy.compareBest);
      if (bestList.length > maxBestPerGame) {
        bestList.removeRange(maxBestPerGame, bestList.length);
      }
      _best[gameId] = bestList;
      final idx = bestList.indexWhere((r) => r.id == round.id);
      if (idx >= 0) bestRank = idx + 1;
    }

    final best = old.bestScore;
    final newBest = score != null &&
        (best == null || (lowerIsBetter ? score < best : score > best));
    final updated = GameRecord(
      stars: clampedStars > old.stars ? clampedStars : old.stars,
      bestScore: newBest ? score : best,
      plays: old.plays + 1,
      wins: old.wins + (win ? 1 : 0),
    );
    _records[gameId] = updated;
    _persistGameRecords(gameId);
    notifyListeners();
    return SubmitOutcome(
      newBestScore: newBest && best != null,
      newStars: clampedStars > old.stars,
      bestRank: bestRank,
      round: round,
    );
  }

  /// Exports either a single game's records ([gameId] != null) or all games'
  /// records as a versioned JSON string.
  String exportRecordsJson({
    String? gameId,
    bool pretty = true,
    DateTime? exportedAt,
  }) {
    final ids = <String>{};
    if (gameId != null) {
      ids.add(gameId);
    } else {
      ids
        ..addAll(_records.keys)
        ..addAll(_history.keys)
        ..addAll(_best.keys);
    }
    final sortedIds = ids.toList()..sort();
    final games = <String, GameRecordsSnapshot>{};
    for (final id in sortedIds) {
      final rec = record(id);
      final best = bestRecords(id);
      final history = roundHistory(id);
      if (gameId == null &&
          rec.plays == 0 &&
          rec.stars == 0 &&
          rec.bestScore == null &&
          best.isEmpty &&
          history.isEmpty) {
        continue;
      }
      games[id] = GameRecordsSnapshot(
        gameId: id,
        stars: rec.stars,
        bestScore: rec.bestScore,
        plays: rec.plays,
        wins: rec.wins,
        best: best,
        history: history,
      );
    }
    final pkg = RecordExportPackage(
      schemaVersion: RecordExportPackage.currentSchemaVersion,
      exportedAt: exportedAt ?? DateTime.now(),
      scope: gameId != null ? 'game' : 'all',
      gameId: gameId,
      games: games,
    );
    return pkg.encode(pretty: pretty);
  }

  /// Imports records from a JSON string produced by [exportRecordsJson].
  ///
  /// When [onlyGameId] is provided, only that game's section is imported (and a
  /// [FormatException] is thrown if the JSON does not contain that game).
  RecordImportResult importRecordsJson(
    String rawJson, {
    RecordImportMode mode = RecordImportMode.merge,
    String? onlyGameId,
  }) {
    final pkg = RecordExportPackage.decode(rawJson);
    return importRecordsPackage(pkg, mode: mode, onlyGameId: onlyGameId);
  }

  RecordImportResult importRecordsPackage(
    RecordExportPackage pkg, {
    RecordImportMode mode = RecordImportMode.merge,
    String? onlyGameId,
  }) {
    final Map<String, GameRecordsSnapshot> incoming;
    if (onlyGameId != null) {
      final snap = pkg.games[onlyGameId];
      if (snap == null) {
        throw const RecordFormatException(RecordFormatError.gameNotInFile);
      }
      incoming = {onlyGameId: snap};
    } else {
      incoming = pkg.games;
    }

    if (mode == RecordImportMode.replace &&
        onlyGameId == null &&
        pkg.scope == 'all') {
      final existingIds = <String>{
        ..._records.keys,
        ..._history.keys,
        ..._best.keys,
      };
      for (final id in existingIds) {
        if (!incoming.containsKey(id)) {
          _records.remove(id);
          _history.remove(id);
          _best.remove(id);
          _prefs.remove('$_kRecordPrefix$id');
          _prefs.remove('$_kHistoryPrefix$id');
          _prefs.remove('$_kBestPrefix$id');
        }
      }
    }

    var addedRounds = 0;
    var totalBest = 0;

    for (final entry in incoming.entries) {
      final gid = entry.key;
      final snap = entry.value;
      final policy = GameRecordPolicy.forGame(gid);

      if (mode == RecordImportMode.replace) {
        final dedupHistory = _dedupRounds(snap.history)
          ..sort((a, b) => b.playedAt.compareTo(a.playedAt));
        final cappedHistory = dedupHistory.take(maxHistoryPerGame).toList();

        final bestPool = _dedupRounds([
          ...snap.best,
          ...cappedHistory,
        ]).where(policy.qualifiesForBest).toList()
          ..sort(policy.compareBest);
        final cappedBest = bestPool.take(maxBestPerGame).toList();

        final maxStars = _maxStars([snap.stars], cappedHistory, cappedBest);
        final bestScore = _resolveBestScore(
          policy,
          [snap.bestScore],
          cappedBest,
          cappedHistory,
        );
        final historyWins =
            cappedHistory.where((r) => r.outcome == RoundOutcome.win).length;
        final plays = math.max(snap.plays, cappedHistory.length);
        final wins = math.min(plays, math.max(snap.wins, historyWins));

        _history[gid] = cappedHistory;
        _best[gid] = cappedBest;
        _records[gid] = GameRecord(
          stars: maxStars,
          bestScore: bestScore,
          plays: plays,
          wins: wins,
        );
        addedRounds += cappedHistory.length;
        totalBest += cappedBest.length;
      } else {
        final existingRec = record(gid);
        final existingHistory = _history[gid] ?? const <RoundRecord>[];
        final existingBest = _best[gid] ?? const <RoundRecord>[];

        final seenIds = <String>{
          for (final r in existingHistory) r.id,
          for (final r in existingBest) r.id,
        };
        final seenPrints = <String>{
          for (final r in existingHistory) r.fingerprint,
          for (final r in existingBest) r.fingerprint,
        };

        final newlyAdded = <RoundRecord>[];
        for (final r in snap.history) {
          if (seenIds.contains(r.id) || seenPrints.contains(r.fingerprint)) {
            continue;
          }
          seenIds.add(r.id);
          seenPrints.add(r.fingerprint);
          newlyAdded.add(r);
        }

        final mergedHistory = _dedupRounds([...existingHistory, ...newlyAdded])
          ..sort((a, b) => b.playedAt.compareTo(a.playedAt));
        final cappedHistory = mergedHistory.take(maxHistoryPerGame).toList();

        final bestPool = _dedupRounds([
          ...existingBest,
          ...snap.best,
          ...cappedHistory,
        ]).where(policy.qualifiesForBest).toList()
          ..sort(policy.compareBest);
        final cappedBest = bestPool.take(maxBestPerGame).toList();

        final addedWins =
            newlyAdded.where((r) => r.outcome == RoundOutcome.win).length;
        final historyWins =
            cappedHistory.where((r) => r.outcome == RoundOutcome.win).length;
        final plays = math.max(
          existingRec.plays + newlyAdded.length,
          math.max(snap.plays, cappedHistory.length),
        );
        final wins = math.min(
          plays,
          math.max(
            existingRec.wins + addedWins,
            math.max(snap.wins, historyWins),
          ),
        );
        final maxStars = _maxStars(
          [existingRec.stars, snap.stars],
          cappedHistory,
          cappedBest,
        );
        final bestScore = _resolveBestScore(
          policy,
          [existingRec.bestScore, snap.bestScore],
          cappedBest,
          cappedHistory,
        );

        _history[gid] = cappedHistory;
        _best[gid] = cappedBest;
        _records[gid] = GameRecord(
          stars: maxStars,
          bestScore: bestScore,
          plays: plays,
          wins: wins,
        );
        addedRounds += newlyAdded.length;
        totalBest += cappedBest.length;
      }

      _persistGameRecords(gid);
    }

    notifyListeners();
    return RecordImportResult(
      importedGames: incoming.length,
      addedRounds: addedRounds,
      totalBestRecords: totalBest,
    );
  }

  void _persistGameRecords(String gameId) {
    final rec = _records[gameId];
    if (rec != null) {
      _prefs.setString('$_kRecordPrefix$gameId', jsonEncode(rec.toJson()));
    }
    final history = _history[gameId] ?? const <RoundRecord>[];
    _prefs.setString(
      '$_kHistoryPrefix$gameId',
      jsonEncode([for (final r in history) r.toJson()]),
    );
    final best = _best[gameId] ?? const <RoundRecord>[];
    _prefs.setString(
      '$_kBestPrefix$gameId',
      jsonEncode([for (final r in best) r.toJson()]),
    );
  }

  static List<RoundRecord> _decodeRoundList(String? raw, String gameId) {
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return [];
      final out = <RoundRecord>[];
      for (final item in decoded) {
        final r = RoundRecord.tryFromJson(item, fallbackGameId: gameId);
        if (r != null) out.add(r);
      }
      return out;
    } on Object {
      return [];
    }
  }

  static List<RoundRecord> _dedupRounds(Iterable<RoundRecord> rounds) {
    final seenIds = <String>{};
    final seenPrints = <String>{};
    final out = <RoundRecord>[];
    for (final r in rounds) {
      if (seenIds.contains(r.id) || seenPrints.contains(r.fingerprint)) {
        continue;
      }
      seenIds.add(r.id);
      seenPrints.add(r.fingerprint);
      out.add(r);
    }
    return out;
  }

  static int _maxStars(
    List<int> base,
    List<RoundRecord> history,
    List<RoundRecord> best,
  ) {
    var m = 0;
    for (final s in base) {
      if (s > m) m = s;
    }
    for (final r in history) {
      if (r.stars > m) m = r.stars;
    }
    for (final r in best) {
      if (r.stars > m) m = r.stars;
    }
    return m.clamp(0, 3);
  }

  static int? _resolveBestScore(
    GameRecordPolicy policy,
    List<int?> candidates,
    List<RoundRecord> best,
    List<RoundRecord> history,
  ) {
    int? chosen;
    void consider(int? value) {
      if (value == null) return;
      if (chosen == null) {
        chosen = value;
      } else if (policy.lowerIsBetter ? value < chosen! : value > chosen!) {
        chosen = value;
      }
    }

    for (final c in candidates) {
      consider(c);
    }
    for (final r in best) {
      consider(r.score);
    }
    for (final r in history) {
      if (policy.qualifiesForBest(r)) consider(r.score);
    }
    return chosen;
  }

  static Map<String, int> _decodeFlat(String? raw) {
    if (raw == null) return {};
    try {
      return (jsonDecode(raw) as Map<String, dynamic>)
          .map((k, v) => MapEntry(k, (v as num).toInt()));
    } on Object {
      return {};
    }
  }

  static Map<String, Map<String, int>> _decodeNested(String? raw) {
    if (raw == null) return {};
    try {
      return (jsonDecode(raw) as Map<String, dynamic>).map(
        (day, games) => MapEntry(
          day,
          (games as Map<String, dynamic>)
              .map((k, v) => MapEntry(k, (v as num).toInt())),
        ),
      );
    } on Object {
      return {};
    }
  }

  static String dayKey(DateTime t) => '${t.year.toString().padLeft(4, '0')}-'
      '${t.month.toString().padLeft(2, '0')}-'
      '${t.day.toString().padLeft(2, '0')}';

  /// Adds foreground play time for [gameId] to today's bucket and the total.
  void addPlaySeconds(String gameId, int seconds, {DateTime? now}) {
    if (seconds <= 0) return;
    final at = now ?? DateTime.now();
    final today = _days.putIfAbsent(dayKey(at), () => {});
    today[gameId] = (today[gameId] ?? 0) + seconds;
    _totals[gameId] = (_totals[gameId] ?? 0) + seconds;
    final cutoff = dayKey(at.subtract(const Duration(days: _keepDays)));
    _days.removeWhere((day, _) => day.compareTo(cutoff) < 0);
    _prefs.setString(_kPlayTime, jsonEncode(_days));
    _prefs.setString(_kPlayTimeTotal, jsonEncode(_totals));
    notifyListeners();
  }

  /// Seconds played in [gameId] over the last [days] days including today;
  /// a null [gameId] sums every game.
  int playSeconds({String? gameId, int days = 1, DateTime? now}) {
    final at = now ?? DateTime.now();
    var sum = 0;
    for (var i = 0; i < days; i++) {
      final games = _days[dayKey(at.subtract(Duration(days: i)))];
      if (games == null) continue;
      sum += gameId == null
          ? games.values.fold(0, (a, b) => a + b)
          : games[gameId] ?? 0;
    }
    return sum;
  }

  int totalPlaySeconds([String? gameId]) => gameId == null
      ? _totals.values.fold(0, (a, b) => a + b)
      : _totals[gameId] ?? 0;

  Map<String, dynamic>? setup(String gameId) {
    final raw = _prefs.getString('$_kSetupPrefix$gameId');
    if (raw == null) return null;
    try {
      return jsonDecode(raw) as Map<String, dynamic>;
    } on FormatException {
      return null;
    }
  }

  void saveSetup(String gameId, Map<String, dynamic> setup) {
    _prefs.setString('$_kSetupPrefix$gameId', jsonEncode(setup));
  }

  Map<String, dynamic>? session(String gameId) {
    final raw = _prefs.getString('$_kSessionPrefix$gameId');
    if (raw == null) return null;
    try {
      return jsonDecode(raw) as Map<String, dynamic>;
    } on FormatException {
      return null;
    }
  }

  void saveSession(String gameId, Map<String, dynamic> data) {
    _prefs.setString('$_kSessionPrefix$gameId', jsonEncode(data));
  }

  Future<void> clearSession(String gameId) async {
    await _prefs.remove('$_kSessionPrefix$gameId');
  }

  Future<void> clearGameRecords(String gameId) async {
    _records.remove(gameId);
    _history.remove(gameId);
    _best.remove(gameId);
    await _prefs.remove('$_kRecordPrefix$gameId');
    await _prefs.remove('$_kHistoryPrefix$gameId');
    await _prefs.remove('$_kBestPrefix$gameId');
    notifyListeners();
  }

  Future<void> clearRecords() async {
    final keys = _prefs
        .getKeys()
        .where(
            (k) => k.startsWith(_kRecordPrefix) ||
                k.startsWith(_kHistoryPrefix) ||
                k.startsWith(_kBestPrefix) ||
                k.startsWith(_kSetupPrefix) ||
                k.startsWith(_kSessionPrefix))
        .toList();
    for (final key in keys) {
      await _prefs.remove(key);
    }
    _records.clear();
    _history.clear();
    _best.clear();
    _days = {};
    _totals = {};
    await _prefs.remove(_kPlayTime);
    await _prefs.remove(_kPlayTimeTotal);
    notifyListeners();
  }
}
