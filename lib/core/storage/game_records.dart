import 'dart:convert';

import 'package:flutter/foundation.dart';

enum RoundOutcome {
  win,
  draw,
  lose;

  static RoundOutcome fromName(Object? raw, {bool fallbackWin = false}) {
    if (raw is String) {
      for (final value in values) {
        if (value.name == raw) return value;
      }
    }
    return fallbackWin ? RoundOutcome.win : RoundOutcome.lose;
  }
}

enum RecordMetricKind {
  /// Higher score wins (e.g. 2048, snake, pusher, danzhu).
  higherScore,

  /// Faster completion time wins, stratified by stars/difficulty (sudoku).
  sudokuTime,

  /// Turn-based board / party match; winning rounds rank by stars, then fewer moves & time.
  boardMatch,
}

enum RecordImportMode {
  merge,
  replace,
}

/// Ranking and formatting rules for one game's records.
@immutable
class GameRecordPolicy {
  const GameRecordPolicy({
    required this.kind,
    required this.unitLabel,
    required this.metricTitle,
  });

  final RecordMetricKind kind;
  final String unitLabel;
  final String metricTitle;

  bool get lowerIsBetter => kind != RecordMetricKind.higherScore;

  static GameRecordPolicy forGame(String gameId) {
    return switch (gameId) {
      'merge2048' || 'snake' => const GameRecordPolicy(
          kind: RecordMetricKind.higherScore,
          unitLabel: '分',
          metricTitle: '分数',
        ),
      'pusher' => const GameRecordPolicy(
          kind: RecordMetricKind.higherScore,
          unitLabel: '币',
          metricTitle: '收获',
        ),
      'danzhu' => const GameRecordPolicy(
          kind: RecordMetricKind.higherScore,
          unitLabel: '珠',
          metricTitle: '赢珠',
        ),
      'sudoku' => const GameRecordPolicy(
          kind: RecordMetricKind.sudokuTime,
          unitLabel: '秒',
          metricTitle: '用时',
        ),
      _ => const GameRecordPolicy(
          kind: RecordMetricKind.boardMatch,
          unitLabel: '步',
          metricTitle: '步数',
        ),
    };
  }

  /// Whether [record] can enter the Top 10 best leaderboard.
  bool qualifiesForBest(RoundRecord record) {
    return switch (kind) {
      RecordMetricKind.higherScore => record.score != null,
      RecordMetricKind.sudokuTime => record.outcome == RoundOutcome.win,
      RecordMetricKind.boardMatch => record.outcome == RoundOutcome.win,
    };
  }

  /// Comparator ordering better records first (negative means [a] ranks ahead of [b]).
  int compareBest(RoundRecord a, RoundRecord b) {
    const sentinel = 1 << 30;
    switch (kind) {
      case RecordMetricKind.higherScore:
        final scoreCmp = (b.score ?? -1).compareTo(a.score ?? -1);
        if (scoreCmp != 0) return scoreCmp;
        final starCmp = b.stars.compareTo(a.stars);
        if (starCmp != 0) return starCmp;
        return b.playedAt.compareTo(a.playedAt);

      case RecordMetricKind.sudokuTime:
        final starCmp = b.stars.compareTo(a.stars);
        if (starCmp != 0) return starCmp;
        final lvlCmp = _levelRank(b).compareTo(_levelRank(a));
        if (lvlCmp != 0) return lvlCmp;
        final secA = a.durationSeconds ?? a.score ?? sentinel;
        final secB = b.durationSeconds ?? b.score ?? sentinel;
        final timeCmp = secA.compareTo(secB);
        if (timeCmp != 0) return timeCmp;
        final hintsA = _intStat(a, 'hints') ?? sentinel;
        final hintsB = _intStat(b, 'hints') ?? sentinel;
        final hintCmp = hintsA.compareTo(hintsB);
        if (hintCmp != 0) return hintCmp;
        return b.playedAt.compareTo(a.playedAt);

      case RecordMetricKind.boardMatch:
        final starCmp = b.stars.compareTo(a.stars);
        if (starCmp != 0) return starCmp;
        final movesA = a.moves ?? a.score ?? sentinel;
        final movesB = b.moves ?? b.score ?? sentinel;
        final moveCmp = movesA.compareTo(movesB);
        if (moveCmp != 0) return moveCmp;
        final durA = a.durationSeconds ?? sentinel;
        final durB = b.durationSeconds ?? sentinel;
        final durCmp = durA.compareTo(durB);
        if (durCmp != 0) return durCmp;
        return b.playedAt.compareTo(a.playedAt);
    }
  }

  /// Formats the primary metric displayed prominently on podium & list cards.
  String formatPrimary(RoundRecord record) {
    switch (kind) {
      case RecordMetricKind.higherScore:
        return '${record.score ?? 0} $unitLabel';
      case RecordMetricKind.sudokuTime:
        final sec = record.durationSeconds ?? record.score ?? 0;
        return formatClockDuration(sec);
      case RecordMetricKind.boardMatch:
        final moves = record.moves ?? record.score;
        if (moves != null && moves > 0) return '$moves 步';
        if (record.durationSeconds != null && record.durationSeconds! > 0) {
          return formatClockDuration(record.durationSeconds!);
        }
        return outcomeLabel(record);
    }
  }

  String outcomeLabel(RoundRecord record) {
    if (kind == RecordMetricKind.higherScore) {
      return record.outcome == RoundOutcome.win ? '达标' : '结算';
    }
    return switch (record.outcome) {
      RoundOutcome.win => '胜利',
      RoundOutcome.draw => '平局',
      RoundOutcome.lose => '惜败',
    };
  }

  static int _levelRank(RoundRecord r) {
    final raw = r.stats['level'];
    return switch (raw) {
      'hard' => 3,
      'normal' => 2,
      'easy' => 1,
      _ => 0,
    };
  }

  static int? _intStat(RoundRecord r, String key) {
    final v = r.stats[key];
    return v is num ? v.toInt() : null;
  }
}

/// Formats elapsed seconds as `mm:ss` (or `h:mm:ss` when >= 1 hour).
String formatClockDuration(int seconds) {
  final safe = seconds < 0 ? 0 : seconds;
  final h = safe ~/ 3600;
  final m = (safe % 3600) ~/ 60;
  final s = safe % 60;
  final mm = m.toString().padLeft(2, '0');
  final ss = s.toString().padLeft(2, '0');
  return h > 0 ? '$h:$mm:$ss' : '$mm:$ss';
}

/// One completed game round stored locally on the device.
@immutable
class RoundRecord {
  const RoundRecord({
    required this.id,
    required this.gameId,
    required this.playedAt,
    required this.outcome,
    this.stars = 0,
    this.score,
    this.moves,
    this.durationSeconds,
    this.mode,
    this.summary,
    this.stats = const {},
  });

  final String id;
  final String gameId;
  final DateTime playedAt;
  final RoundOutcome outcome;
  final int stars;
  final int? score;
  final int? moves;
  final int? durationSeconds;
  final String? mode;
  final String? summary;
  final Map<String, dynamic> stats;

  /// Fallback dedup key when two imported records lack matching ids.
  String get fingerprint =>
      '$gameId|${playedAt.millisecondsSinceEpoch}|${outcome.name}|$stars|${score ?? ''}|${moves ?? ''}|${durationSeconds ?? ''}|${mode ?? ''}';

  Map<String, dynamic> toJson() => {
        'id': id,
        'gameId': gameId,
        'playedAt': playedAt.toIso8601String(),
        'outcome': outcome.name,
        'stars': stars,
        if (score != null) 'score': score,
        if (moves != null) 'moves': moves,
        if (durationSeconds != null) 'durationSeconds': durationSeconds,
        if (mode != null && mode!.isNotEmpty) 'mode': mode,
        if (summary != null && summary!.isNotEmpty) 'summary': summary,
        if (stats.isNotEmpty) 'stats': stats,
      };

  static RoundRecord? tryFromJson(
    Object? raw, {
    String? fallbackGameId,
  }) {
    if (raw is! Map) return null;
    final map = Map<String, dynamic>.from(raw);
    final gameId = (map['gameId'] as String?)?.trim().isNotEmpty == true
        ? (map['gameId'] as String).trim()
        : fallbackGameId;
    if (gameId == null || gameId.isEmpty) return null;

    final playedAt = _parseDateTime(map['playedAt']) ??
        _parseDateTime(map['t']) ??
        DateTime.fromMillisecondsSinceEpoch(0);
    final outcome = RoundOutcome.fromName(map['outcome']);
    final stars = ((map['stars'] as num?)?.toInt() ?? 0).clamp(0, 3);
    final score = (map['score'] as num?)?.toInt();
    final moves = (map['moves'] as num?)?.toInt();
    final durationSeconds = (map['durationSeconds'] as num?)?.toInt();
    final mode = map['mode'] is String ? (map['mode'] as String).trim() : null;
    final summary =
        map['summary'] is String ? (map['summary'] as String).trim() : null;
    final rawStats = map['stats'];
    final stats = <String, dynamic>{};
    if (rawStats is Map) {
      for (final entry in rawStats.entries) {
        final key = entry.key.toString();
        final value = entry.value;
        if (value == null ||
            value is num ||
            value is String ||
            value is bool) {
          stats[key] = value;
        }
      }
    }
    final rawId = map['id'] is String ? (map['id'] as String).trim() : '';
    final id = rawId.isNotEmpty
        ? rawId
        : '${gameId}_${playedAt.millisecondsSinceEpoch}_${score ?? moves ?? 0}';
    return RoundRecord(
      id: id,
      gameId: gameId,
      playedAt: playedAt,
      outcome: outcome,
      stars: stars,
      score: score,
      moves: moves,
      durationSeconds: durationSeconds,
      mode: mode?.isEmpty == true ? null : mode,
      summary: summary?.isEmpty == true ? null : summary,
      stats: Map.unmodifiable(stats),
    );
  }

  static DateTime? _parseDateTime(Object? raw) {
    if (raw is int) return DateTime.fromMillisecondsSinceEpoch(raw);
    if (raw is num) return DateTime.fromMillisecondsSinceEpoch(raw.toInt());
    if (raw is String && raw.trim().isNotEmpty) {
      return DateTime.tryParse(raw.trim());
    }
    return null;
  }
}

/// Per-game payload used in JSON export and import.
@immutable
class GameRecordsSnapshot {
  const GameRecordsSnapshot({
    required this.gameId,
    required this.stars,
    required this.plays,
    required this.wins,
    this.bestScore,
    this.best = const [],
    this.history = const [],
  });

  final String gameId;
  final int stars;
  final int? bestScore;
  final int plays;
  final int wins;
  final List<RoundRecord> best;
  final List<RoundRecord> history;

  Map<String, dynamic> toJson() => {
        'summary': {
          'stars': stars,
          if (bestScore != null) 'bestScore': bestScore,
          'plays': plays,
          'wins': wins,
        },
        'best': [for (final r in best) r.toJson()],
        'history': [for (final r in history) r.toJson()],
      };
}

/// Parsed JSON import package ready for user confirmation or direct apply.
@immutable
class RecordExportPackage {
  const RecordExportPackage({
    required this.schemaVersion,
    required this.exportedAt,
    required this.scope,
    this.gameId,
    required this.games,
  });

  static const currentSchemaVersion = 1;

  final int schemaVersion;
  final DateTime exportedAt;

  /// `'all'` or `'game'`.
  final String scope;
  final String? gameId;
  final Map<String, GameRecordsSnapshot> games;

  int get gameCount => games.length;

  int get totalHistoryCount =>
      games.values.fold(0, (sum, g) => sum + g.history.length);

  int get totalBestCount =>
      games.values.fold(0, (sum, g) => sum + g.best.length);

  Map<String, dynamic> toJson() => {
        'app': 'funme',
        'schemaVersion': schemaVersion,
        'exportedAt': exportedAt.toIso8601String(),
        'scope': scope,
        if (gameId != null) 'gameId': gameId,
        'games': {
          for (final entry in games.entries) entry.key: entry.value.toJson(),
        },
      };

  String encode({bool pretty = true}) => pretty
      ? const JsonEncoder.withIndent('  ').convert(toJson())
      : jsonEncode(toJson());

  /// Parses and validates a JSON string produced by [encode].
  /// Throws [FormatException] with a user-facing message on invalid data.
  static RecordExportPackage decode(String rawJson) {
    final trimmed = rawJson.trim();
    if (trimmed.isEmpty) {
      throw const FormatException('JSON 内容为空');
    }
    final Object? decoded;
    try {
      decoded = jsonDecode(trimmed);
    } on FormatException {
      throw const FormatException('JSON 格式不正确，请检查是否完整复制');
    }
    if (decoded is! Map) {
      throw const FormatException('JSON 顶层结构必须是对象');
    }
    final map = Map<String, dynamic>.from(decoded);
    final app = map['app'];
    if (app != null && app != 'funme') {
      throw const FormatException('这不是趣玩岛 (Funme) 的纪录文件');
    }
    final version = (map['schemaVersion'] as num?)?.toInt() ?? 1;
    if (version > currentSchemaVersion) {
      throw FormatException('不支持的纪录文件版本（v$version）');
    }
    final rawGames = map['games'];
    if (rawGames is! Map) {
      throw const FormatException('缺少 games 纪录数据');
    }

    final parsedGames = <String, GameRecordsSnapshot>{};
    for (final entry in rawGames.entries) {
      final gid = entry.key.toString().trim();
      if (gid.isEmpty || entry.value is! Map) continue;
      final gMap = Map<String, dynamic>.from(entry.value as Map);
      final summary = gMap['summary'] is Map
          ? Map<String, dynamic>.from(gMap['summary'] as Map)
          : const <String, dynamic>{};

      final bestList = <RoundRecord>[];
      if (gMap['best'] is List) {
        for (final item in gMap['best'] as List) {
          final r = RoundRecord.tryFromJson(item, fallbackGameId: gid);
          if (r != null) bestList.add(r);
        }
      }
      final historyList = <RoundRecord>[];
      if (gMap['history'] is List) {
        for (final item in gMap['history'] as List) {
          final r = RoundRecord.tryFromJson(item, fallbackGameId: gid);
          if (r != null) historyList.add(r);
        }
      }

      final stars =
          ((summary['stars'] ?? summary['s']) as num?)?.toInt().clamp(0, 3) ??
              0;
      final bestScore = ((summary['bestScore'] ?? summary['b']) as num?)?.toInt();
      final plays =
          ((summary['plays'] ?? summary['p']) as num?)?.toInt() ??
              historyList.length;
      final wins = ((summary['wins'] ?? summary['w']) as num?)?.toInt() ??
          historyList.where((r) => r.outcome == RoundOutcome.win).length;

      parsedGames[gid] = GameRecordsSnapshot(
        gameId: gid,
        stars: stars,
        bestScore: bestScore,
        plays: plays < 0 ? 0 : plays,
        wins: wins < 0 ? 0 : wins,
        best: bestList,
        history: historyList,
      );
    }

    if (parsedGames.isEmpty) {
      throw const FormatException('文件中没有找到有效的游戏纪录');
    }

    final scope = map['scope'] == 'game' ? 'game' : 'all';
    final gameId = map['gameId'] is String && (map['gameId'] as String).isNotEmpty
        ? map['gameId'] as String
        : (scope == 'game' && parsedGames.length == 1
            ? parsedGames.keys.first
            : null);
    final exportedAt = RoundRecord._parseDateTime(map['exportedAt']) ??
        DateTime.now();

    return RecordExportPackage(
      schemaVersion: version,
      exportedAt: exportedAt,
      scope: scope,
      gameId: gameId,
      games: parsedGames,
    );
  }
}

/// Summary returned after applying an import into [AppStore].
@immutable
class RecordImportResult {
  const RecordImportResult({
    required this.importedGames,
    required this.addedRounds,
    required this.totalBestRecords,
  });

  final int importedGames;
  final int addedRounds;
  final int totalBestRecords;
}
