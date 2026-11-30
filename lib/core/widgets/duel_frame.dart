import 'dart:async';

import 'package:flutter/material.dart';

import '../../features/records/game_records_page.dart';
import '../audio/sound_service.dart';
import '../feedback/fx.dart';
import '../game/duel.dart';
import '../layout/side_panel_scope.dart';
import '../game/game_info.dart';
import '../storage/app_store.dart';
import '../theme/palette.dart';
import 'candy_button.dart';
import 'exit_dialog.dart';
import 'game_scaffold.dart';
import 'particles.dart';
import 'result_overlay.dart';
import 'setup_sheet.dart';
import 'sky_background.dart';
import '../../l10n/l10n.dart';

@immutable
class DuelSide {
  const DuelSide(this.name, this.token, {this.candy = Candy.cream});

  /// e.g. 黑棋 / 红方.
  final String name;

  /// Small avatar of the side's piece.
  final Widget token;
  final Candy candy;
}

/// Shared page frame for two-sided board games: setup sheet, player badges,
/// undo / hint controls and the end-of-game result flow.
class DuelGameFrame<S, M> extends StatefulWidget {
  const DuelGameFrame({
    super.key,
    required this.info,
    required this.controller,
    required this.sides,
    required this.board,
    this.scenery = Scenery.sky,
    this.hintEnabled = true,
    this.describe,
    this.particles,
    this.setupGroups,
    this.onSetup,
    this.extraFooterButtons,
  });

  final GameInfo info;
  final DuelController<S, M> controller;
  final List<DuelSide> sides;
  final Widget board;
  final Scenery scenery;
  final bool hintEnabled;
  final String? Function(DuelOutcome outcome)? describe;
  final ParticleController? particles;

  /// Defaults to [duelSetupGroups].
  final List<SetupGroup>? setupGroups;

  /// Receives the raw setup map before the match starts (for game-specific
  /// options beyond [DuelSetup]).
  final void Function(Map<String, String> values)? onSetup;

  /// Optional extra buttons placed after undo / hint in the footer.
  final List<Widget> Function()? extraFooterButtons;

  @override
  State<DuelGameFrame<S, M>> createState() => _DuelGameFrameState<S, M>();
}

class _DuelGameFrameState<S, M> extends State<DuelGameFrame<S, M>> {
  bool _resultPending = false;
  final Stopwatch _roundWatch = Stopwatch();

  DuelController<S, M> get _c => widget.controller;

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

  Map<String, String> _savedSetup() {
    final raw = AppStore.instance.setup(widget.info.id) ?? const {};
    return {for (final e in raw.entries) e.key: '${e.value}'};
  }

  Future<void> _openSetup() async {
    if (!mounted) return;
    final initial = _savedSetup();
    final l10n = AppLocalizations.of(context);
    final result = await showSetupSheet(
      context,
      title: widget.info.copy(l10n).name,
      groups: widget.setupGroups ?? duelSetupGroups(l10n),
      initial: initial,
    );
    if (!mounted) return;
    if (result == null && _c.started) return;
    final values = result ?? initial;
    AppStore.instance.saveSetup(widget.info.id, values);
    AppStore.instance.clearSession(widget.info.id);
    widget.onSetup?.call(values);
    _restartRoundTimer();
    _c.start(DuelSetup.fromMap(values));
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
        if (_c.moveCount > 0) {
          final session = _c.saveSession();
          if (session != null) {
            AppStore.instance.saveSession(widget.info.id, session);
          }
        } else {
          AppStore.instance.clearSession(widget.info.id);
        }
      }
      return;
    }
    AppStore.instance.clearSession(widget.info.id);
    if (_resultPending) return;
    _resultPending = true;
    Timer(const Duration(milliseconds: 900), () {
      if (mounted && identical(_c.outcome, outcome)) _showResult(outcome);
    });
  }

  Future<void> _showResult(DuelOutcome outcome) async {
    _roundWatch.stop();
    final l10n = AppLocalizations.of(context);
    final winner = outcome.winner;
    final vsAi = _c.vsAi;
    final humanWon = vsAi && winner == _c.humanSide;
    final kind = winner == null
        ? ResultKind.draw
        : (!vsAi || humanWon ? ResultKind.win : ResultKind.lose);
    final stars = humanWon ? _c.setup.level.stars : 0;
    final reason = widget.describe?.call(outcome) ?? outcome.reason;
    final resolvedOutcome = switch (kind) {
      ResultKind.win => RoundOutcome.win,
      ResultKind.draw => RoundOutcome.draw,
      ResultKind.lose => RoundOutcome.lose,
    };
    final moves = _c.moveCount;
    final elapsed = _roundWatch.elapsed.inSeconds;
    final winnerText = winner == null
        ? l10n.commonDraw
        : l10n.commonWinsSimple(widget.sides[winner].name);
    final submitOutcome = AppStore.instance.submit(
      widget.info.id,
      stars: stars,
      win: resolvedOutcome == RoundOutcome.win,
      score: resolvedOutcome == RoundOutcome.win && moves > 0 ? moves : null,
      lowerIsBetter: true,
      outcome: resolvedOutcome,
      moves: moves,
      durationSeconds: elapsed > 0 ? elapsed : null,
      mode: vsAi
          ? l10n.modeVsAiWithLevel(aiLevelLabel(l10n, _c.setup.level))
          : l10n.modeDuo,
      summary: winner == null
          ? (reason.isEmpty ? winnerText : '$winnerText · $reason')
          : (reason.isEmpty
              ? winnerText
              : l10n.commonWinsReason(widget.sides[winner].name, reason)),
      stats: {
        'vsAi': vsAi,
        'level': _c.setup.level.name,
        if (winner != null) 'winner': widget.sides[winner].name,
      },
    );
    final title = switch (kind) {
      ResultKind.draw => l10n.commonDrawExclaim,
      ResultKind.win =>
        vsAi ? l10n.commonYouWin : l10n.commonWins(widget.sides[winner!].name),
      ResultKind.lose => l10n.commonSoClose,
    };
    final message = kind == ResultKind.lose
        ? (reason.isEmpty
            ? l10n.commonTryAgain
            : l10n.commonTryAgainWithReason(reason))
        : (reason.isEmpty ? null : reason);
    final action = await showResultOverlay(
      context,
      kind: kind,
      title: title,
      message: message,
      stars: stars,
      showStars: vsAi,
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

  /// Shrinks below 128 so two buttons still fit the 300-wide side panel.
  Widget _footerButton({
    required String label,
    required IconData icon,
    required Candy candy,
    required VoidCallback? onTap,
  }) {
    return Flexible(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 128),
        child: CandyButton(
          label: label,
          icon: icon,
          candy: candy,
          width: double.infinity,
          fontSize: 18,
          sound: false,
          onTap: onTap,
        ),
      ),
    );
  }

  Widget _compactFooterButton({
    required String label,
    required IconData icon,
    required Candy candy,
    required VoidCallback? onTap,
  }) {
    return SizedBox(
      width: 102,
      child: CandyButton(
        label: label,
        icon: icon,
        candy: candy,
        width: double.infinity,
        height: 50,
        lip: 5,
        fontSize: 15,
        horizontalPadding: 10,
        sound: false,
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final copy = widget.info.copy(l10n);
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
            _PlayersBar(controller: _c, sides: widget.sides),
      ),
      body: Center(child: widget.board),
      footer: ListenableBuilder(
        listenable: _c,
        builder: (context, _) {
          final extras = widget.extraFooterButtons?.call() ?? const <Widget>[];
          if (extras.isEmpty) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _footerButton(
                  label: l10n.commonUndo,
                  icon: Icons.undo_rounded,
                  candy: Candy.ocean,
                  onTap: _c.canUndo
                      ? () {
                          Fx.play(Sfx.undo, buzz: Buzz.light);
                          _c.undo();
                        }
                      : null,
                ),
                if (widget.hintEnabled) ...[
                  const SizedBox(width: 14),
                  _footerButton(
                    label: l10n.commonHint,
                    icon: Icons.lightbulb_rounded,
                    candy: Candy.sun,
                    onTap: _c.canHumanAct
                        ? () {
                            Fx.play(Sfx.hint, buzz: Buzz.light);
                            _c.requestHint();
                          }
                        : null,
                  ),
                ],
              ],
            );
          }
          return Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              _compactFooterButton(
                label: l10n.commonUndo,
                icon: Icons.undo_rounded,
                candy: Candy.ocean,
                onTap: _c.canUndo
                    ? () {
                        Fx.play(Sfx.undo, buzz: Buzz.light);
                        _c.undo();
                      }
                    : null,
              ),
              if (widget.hintEnabled)
                _compactFooterButton(
                  label: l10n.commonHint,
                  icon: Icons.lightbulb_rounded,
                  candy: Candy.sun,
                  onTap: _c.canHumanAct
                      ? () {
                          Fx.play(Sfx.hint, buzz: Buzz.light);
                          _c.requestHint();
                        }
                      : null,
                ),
              ...extras,
            ],
          );
        },
      ),
    );
  }
}

class _PlayersBar<S, M> extends StatelessWidget {
  const _PlayersBar({required this.controller, required this.sides});

  final DuelController<S, M> controller;
  final List<DuelSide> sides;

  String _role(AppLocalizations l10n, int side) {
    if (!controller.vsAi) return l10n.commonPlayer(side + 1);
    return controller.isAiSide(side) ? l10n.commonComputer : l10n.commonYou;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final active =
        controller.outcome == null && controller.started ? controller.turn : -1;
    final stacked = SidePanelScope.of(context);
    Widget badge(int i) => _PlayerBadge(
          side: sides[i],
          role: _role(l10n, i),
          isComputer: controller.isAiSide(i),
          active: active == i,
          thinking: active == i && controller.thinking,
        );
    final vs = Padding(
      padding: stacked
          ? const EdgeInsets.symmetric(vertical: 4)
          : const EdgeInsets.symmetric(horizontal: 8),
      child: Text('VS',
          textAlign: TextAlign.center,
          style: FunText.title(color: Palette.ink, size: 18).copyWith(
            shadows: const [
              Shadow(color: Colors.white, offset: Offset(0, 2), blurRadius: 0)
            ],
          )),
    );
    if (stacked) {
      return Column(children: [badge(0), vs, badge(1)]);
    }
    return Row(
      children: [
        Expanded(child: badge(0)),
        vs,
        Expanded(child: badge(1)),
      ],
    );
  }
}

class _PlayerBadge extends StatelessWidget {
  const _PlayerBadge({
    required this.side,
    required this.role,
    required this.isComputer,
    required this.active,
    required this.thinking,
  });

  final DuelSide side;
  final String role;
  final bool isComputer;
  final bool active;
  final bool thinking;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AnimatedScale(
      scale: active ? 1.0 : 0.92,
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutBack,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: active ? side.candy.face : Colors.white.withOpacity(0.75),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: Palette.ink, width: active ? 3 : 2),
          boxShadow: active
              ? [BoxShadow(color: side.candy.shade, offset: const Offset(0, 4))]
              : const [],
        ),
        child: Row(
          children: [
            SizedBox(width: 34, height: 34, child: side.token),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(side.name,
                      style: FunText.body(size: 15),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                  Text(
                    thinking
                        ? l10n.commonThinkingRole(role)
                        : (active && !isComputer
                            ? l10n.commonTurnRole(role)
                            : role),
                    style: FunText.caption(
                        size: 12, color: Palette.ink.withOpacity(0.7)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
