import 'dart:async';

import 'package:flutter/material.dart';

import '../../features/records/game_records_page.dart';
import '../game/game_info.dart';
import '../game/duel.dart';
import '../game/party.dart';
import '../layout/side_panel_scope.dart';
import '../storage/app_store.dart';
import '../theme/palette.dart';
import 'exit_dialog.dart';
import 'game_scaffold.dart';
import 'particles.dart';
import 'result_overlay.dart';
import 'setup_sheet.dart';
import 'sky_background.dart';
import '../../l10n/l10n.dart';

@immutable
class PartySeat {
  const PartySeat(this.name, this.candy, this.token);

  final String name;
  final Candy candy;
  final Widget token;
}

/// Page frame for 2–6 seat games: setup sheet, seat chips with the active
/// seat highlighted, and the end-of-game result flow.
class PartyGameFrame<S, M> extends StatefulWidget {
  const PartyGameFrame({
    super.key,
    required this.info,
    required this.controller,
    required this.seats,
    required this.board,
    required this.setupGroups,
    required this.toSetup,
    this.footer,
    this.scenery = Scenery.sky,
    this.particles,
  });

  final GameInfo info;
  final PartyController<S, M> controller;

  /// Seat presentation for the current setup, in turn order.
  final List<PartySeat> Function() seats;
  final Widget board;
  final List<SetupGroup> setupGroups;
  final PartySetup Function(Map<String, String> values) toSetup;
  final Widget? footer;
  final Scenery scenery;
  final ParticleController? particles;

  @override
  State<PartyGameFrame<S, M>> createState() => _PartyGameFrameState<S, M>();
}

class _PartyGameFrameState<S, M> extends State<PartyGameFrame<S, M>> {
  bool _resultPending = false;
  final Stopwatch _roundWatch = Stopwatch();

  PartyController<S, M> get _c => widget.controller;

  @override
  void initState() {
    super.initState();
    _c.addListener(_onChange);
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkSessionOrSetup());
  }

  @override
  void dispose() {
    _roundWatch.stop();
    _c.removeListener(_onChange);
    super.dispose();
  }

  void _restartRoundTimer() {
    _roundWatch
      ..reset()
      ..start();
  }

  Future<void> _checkSessionOrSetup() async {
    if (!mounted) return;
    final saved = AppStore.instance.session(widget.info.id);
    if (saved != null && _c.restoreSession(saved)) {
      _restartRoundTimer();
      return;
    }
    await _openSetup();
  }

  Future<void> _openSetup() async {
    if (!mounted) return;
    final raw = AppStore.instance.setup(widget.info.id) ?? const {};
    final initial = {for (final e in raw.entries) e.key: '${e.value}'};
    final result = await showSetupSheet(
      context,
      title: widget.info.copy(AppLocalizations.of(context)).name,
      groups: widget.setupGroups,
      initial: initial,
    );
    if (!mounted) return;
    if (result == null && _c.started) return;
    final values = result ??
        {
          for (final g in widget.setupGroups)
            g.key: initial[g.key] ?? g.choices.first.value,
        };
    AppStore.instance.saveSetup(widget.info.id, values);
    AppStore.instance.clearSession(widget.info.id);
    _restartRoundTimer();
    _c.start(widget.toSetup(values));
  }

  Future<void> _openRecords() async {
    final wasRunning = _roundWatch.isRunning;
    if (wasRunning) _roundWatch.stop();
    await openGameRecords(context, widget.info);
    if (!mounted) return;
    if (wasRunning && _c.started && _c.outcome == null) {
      _roundWatch.start();
    }
  }

  Future<bool> _confirmRestart() async {
    final wasRunning = _roundWatch.isRunning;
    if (wasRunning) _roundWatch.stop();
    final shouldRestart = await showRestartGameDialog(context);
    if (!mounted) return false;
    if (!shouldRestart && wasRunning && _c.started && _c.outcome == null) {
      _roundWatch.start();
    }
    return shouldRestart;
  }

  void _onChange() {
    final outcome = _c.outcome;
    if (outcome == null) {
      _resultPending = false;
      if (_c.started) {
        final session = _c.saveSession();
        if (session != null) {
          AppStore.instance.saveSession(widget.info.id, session);
        }
      }
      return;
    }
    AppStore.instance.clearSession(widget.info.id);
    if (_resultPending) return;
    _resultPending = true;
    Timer(const Duration(milliseconds: 1100), () {
      if (mounted && identical(_c.outcome, outcome)) _showResult(outcome);
    });
  }

  Future<void> _showResult(PartyOutcome outcome) async {
    _roundWatch.stop();
    final l10n = AppLocalizations.of(context);
    final seats = widget.seats();
    final humans = _c.setup.humans;
    final winnerHuman = !_c.isAi(outcome.winner);
    final hasAi = _c.setup.seats.any((s) => s == SeatKind.ai);
    final kind = winnerHuman || !hasAi ? ResultKind.win : ResultKind.lose;
    final stars =
        winnerHuman && hasAi && humans == 1 ? _c.setup.level.stars : 0;
    final name = seats[outcome.winner].name;
    final resolvedOutcome =
        kind == ResultKind.win ? RoundOutcome.win : RoundOutcome.lose;
    final moves = _c.history.length;
    final elapsed = _roundWatch.elapsed.inSeconds;
    final submitOutcome = AppStore.instance.submit(
      widget.info.id,
      stars: stars,
      win: resolvedOutcome == RoundOutcome.win,
      score: resolvedOutcome == RoundOutcome.win && moves > 0 ? moves : null,
      lowerIsBetter: true,
      outcome: resolvedOutcome,
      moves: moves,
      durationSeconds: elapsed > 0 ? elapsed : null,
      mode: hasAi
          ? l10n.partySeatsWithLevel(
              _c.seatCount, aiLevelLabel(l10n, _c.setup.level))
          : l10n.partySameScreen(_c.seatCount),
      summary: outcome.reason.isEmpty
          ? l10n.commonWinsSimple(name)
          : l10n.commonWinsReason(name, outcome.reason),
      stats: {
        'seats': _c.seatCount,
        'humans': humans,
        'level': _c.setup.level.name,
        'winner': name,
      },
    );
    final title = kind == ResultKind.lose
        ? l10n.commonSoClose
        : (humans == 1 && winnerHuman
            ? l10n.commonYouWin
            : l10n.commonWins(name));
    final message = kind == ResultKind.lose
        ? l10n.partyGotThereFirst(name)
        : (outcome.reason.isEmpty ? null : outcome.reason);
    final action = await showResultOverlay(
      context,
      kind: kind,
      title: title,
      message: message,
      stars: stars,
      showStars: hasAi && humans == 1,
      newRecord: submitOutcome.newBestScore,
      bestRank: submitOutcome.bestRank,
    );
    if (!mounted) return;
    switch (action) {
      case ResultAction.again:
      case ResultAction.next:
        _restartRoundTimer();
        _c.start(_c.setup);
      case ResultAction.home:
        Navigator.of(context).maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final copy = widget.info.copy(AppLocalizations.of(context));
    return GameScaffold(
      title: copy.name,
      scenery: widget.scenery,
      rules: copy.rules,
      onRecords: _openRecords,
      onRestart: _openSetup,
      onConfirmRestart: _confirmRestart,
      particles: widget.particles,
      isGameActive: () => _c.started && _c.outcome == null,
      onExit: () {
        final session = _c.saveSession();
        if (session != null) {
          AppStore.instance.saveSession(widget.info.id, session);
        }
      },
      header: ListenableBuilder(
        listenable: _c,
        builder: (context, _) =>
            _SeatsBar(controller: _c, seats: widget.seats()),
      ),
      body: Center(child: widget.board),
      footer: widget.footer,
    );
  }
}

class _SeatsBar<S, M> extends StatelessWidget {
  const _SeatsBar({required this.controller, required this.seats});

  final PartyController<S, M> controller;
  final List<PartySeat> seats;

  String _role(AppLocalizations l10n, int seat) {
    if (controller.isAi(seat)) return l10n.commonComputer;
    if (controller.setup.humans == 1) return l10n.commonYou;
    var n = 0;
    for (var i = 0; i <= seat; i++) {
      if (!controller.isAi(i)) n++;
    }
    return l10n.commonPlayer(n);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final active =
        controller.started && controller.outcome == null ? controller.turn : -1;
    final count = seats.length;
    final stacked = SidePanelScope.of(context);
    final perRow = stacked ? 1 : (count <= 4 ? count : 3);
    final rows = <List<int>>[];
    for (var i = 0; i < count; i += perRow) {
      rows.add([for (var k = i; k < i + perRow && k < count; k++) k]);
    }
    return Column(
      children: [
        for (final row in rows)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              children: [
                for (final i in row)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: _SeatChip(
                        seat: seats[i],
                        role: _role(l10n, i),
                        active: i == active,
                        thinking: i == active && controller.thinking,
                        compact: !stacked && (perRow >= 4 || count > 4),
                      ),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _SeatChip extends StatelessWidget {
  const _SeatChip({
    required this.seat,
    required this.role,
    required this.active,
    required this.thinking,
    required this.compact,
  });

  final PartySeat seat;
  final String role;
  final bool active;
  final bool thinking;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AnimatedScale(
      scale: active ? 1.0 : 0.9,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutBack,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        padding: EdgeInsets.symmetric(horizontal: compact ? 6 : 8, vertical: 5),
        decoration: BoxDecoration(
          color: active ? seat.candy.face : Colors.white.withOpacity(0.8),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Palette.ink, width: active ? 3 : 2),
          boxShadow: active
              ? [BoxShadow(color: seat.candy.shade, offset: const Offset(0, 4))]
              : const [],
        ),
        child: Row(
          children: [
            SizedBox(
                width: compact ? 24 : 30,
                height: compact ? 24 : 30,
                child: seat.token),
            const SizedBox(width: 4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    seat.name,
                    maxLines: 1,
                    overflow: TextOverflow.clip,
                    style: FunText.body(size: compact ? 12 : 14),
                  ),
                  Text(
                    thinking ? l10n.commonThinking : role,
                    maxLines: 1,
                    overflow: TextOverflow.clip,
                    style: FunText.caption(
                        size: compact ? 10 : 11,
                        color: Palette.ink.withOpacity(0.7)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Standard setup groups for seat games.
List<SetupGroup> partySetupGroups(
  AppLocalizations l10n, {
  required List<int> playerCounts,
  int maxHumans = 4,
}) {
  return [
    SetupGroup(
      key: 'players',
      title: l10n.partySeatsTitle,
      choices: [
        for (final n in playerCounts)
          SetupChoice('$n', l10n.partyPlayerCount(n), candy: Candy.ocean),
      ],
    ),
    SetupGroup(
      key: 'humans',
      title: l10n.partyHumansTitle,
      choices: [
        for (var n = 1; n <= maxHumans; n++)
          SetupChoice('$n', n == 1 ? l10n.partyOnlyMe : l10n.partyKidsCount(n),
              candy: Candy.berry),
      ],
    ),
    SetupGroup(
      key: 'level',
      title: l10n.setupLevelTitle,
      choices: [
        SetupChoice(AiLevel.easy.name, l10n.levelEasy, candy: Candy.mint),
        SetupChoice(AiLevel.normal.name, l10n.levelNormal, candy: Candy.sun),
        SetupChoice(AiLevel.hard.name, l10n.levelHard, candy: Candy.cherry),
      ],
    ),
  ];
}
