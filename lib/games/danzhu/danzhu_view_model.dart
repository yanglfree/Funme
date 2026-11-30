import 'package:flutter/foundation.dart';

import '../../l10n/l10n.dart';

/// Presentation-only phases. Business state remains owned by the page.
enum MachinePresentationPhase {
  inserting,
  armed,
  launching,
  returning,
  payout,
  complete,
}

@immutable
class MachineHudState {
  const MachineHudState({
    required this.remainingBeads,
    required this.stake,
    required this.multiplier,
    required this.phase,
    required this.muted,
  });

  final int remainingBeads;
  final int stake;
  final int? multiplier;
  final MachinePresentationPhase phase;
  final bool muted;
}

@immutable
class MachineControlState {
  const MachineControlState({
    required this.canInsert,
    required this.canStart,
    required this.canReplay,
    required this.leverStrength,
  });

  final bool canInsert;
  final bool canStart;
  final bool canReplay;
  final double leverStrength;
}

@immutable
class MachineRewardState {
  const MachineRewardState({
    required this.reward,
    required this.paidBeads,
    required this.paidCards,
    required this.issuedCards,
  });

  final int reward;
  final int paidBeads;
  final int paidCards;
  final int issuedCards;
}

@immutable
class MachineVisualState {
  const MachineVisualState({
    required this.litGateIndices,
    required this.tickerIndex,
    required this.tickerPulse,
    required this.ballX,
    required this.ballY,
    required this.landingGate,
  });

  final List<int> litGateIndices;
  final int tickerIndex;
  final double tickerPulse;
  final double ballX;
  final double ballY;
  final int? landingGate;
}

@immutable
class MachineLabelState {
  const MachineLabelState({required this.phaseLabel, required this.actionLabel});

  final String phaseLabel;
  final String actionLabel;
}

@immutable
class MachinePresentationSnapshot {
  const MachinePresentationSnapshot({
    required this.hud,
    required this.controls,
    required this.reward,
    required this.visual,
    required this.labels,
  });

  factory MachinePresentationSnapshot.fromState({
    required AppLocalizations l10n,
    required int remainingBeads,
    required int stake,
    required int selectedMultiplier,
    required MachinePresentationPhase phase,
    required int reward,
    required int paidBeads,
    required int paidCards,
    required int issuedCards,
    required double leverStrength,
    required bool muted,
    List<int> litGateIndices = const <int>[],
    int tickerIndex = 0,
    double tickerPulse = 0,
    double ballX = 0,
    double ballY = 0,
    int? landingGate,
  }) {
    final safePhase = phase;
    final safeStake = stake < 0 ? 0 : stake;
    final safeRemaining = remainingBeads < 0 ? 0 : remainingBeads;
    final safeMultiplier =
        const <int>{2, 4, 6, 8, 10}.contains(selectedMultiplier)
            ? selectedMultiplier
            : null;
    final safeLever =
        leverStrength.isFinite ? leverStrength.clamp(0, 1).toDouble() : 0.0;
    final safeReward = reward < 0 ? 0 : reward;
    final safeLamps = List<int>.unmodifiable(
      litGateIndices.where((index) => index >= 0 && index < 11),
    );
    final safeTicker = tickerIndex < 0 ? 0 : tickerIndex % 11;
    final safePulse =
        tickerPulse.isFinite ? tickerPulse.clamp(0, 1).toDouble() : 0.0;
    final safeX = ballX.isFinite ? ballX : 0.0;
    final safeY = ballY.isFinite ? ballY : 0.0;
    return MachinePresentationSnapshot(
      hud: MachineHudState(
        remainingBeads: safeRemaining,
        stake: safeStake,
        multiplier: safeMultiplier,
        phase: safePhase,
        muted: muted,
      ),
      controls: MachineControlState(
        canInsert: safePhase == MachinePresentationPhase.inserting ||
            safePhase == MachinePresentationPhase.armed,
        canStart:
            safePhase == MachinePresentationPhase.inserting && safeStake > 0,
        canReplay: safePhase == MachinePresentationPhase.complete &&
            safeRemaining > 0,
        leverStrength: safeLever,
      ),
      reward: MachineRewardState(
        reward: safeReward,
        paidBeads: paidBeads < 0 ? 0 : paidBeads,
        paidCards: paidCards < 0 ? 0 : paidCards,
        issuedCards: issuedCards < 0 ? 0 : issuedCards,
      ),
      visual: MachineVisualState(
        litGateIndices: safeLamps,
        tickerIndex: safeTicker,
        tickerPulse: safePulse,
        ballX: safeX,
        ballY: safeY,
        landingGate:
            landingGate != null && landingGate >= 0 && landingGate < 11
                ? landingGate
                : null,
      ),
      labels: MachineLabelState(
        phaseLabel: _phaseLabel(l10n, safePhase),
        actionLabel: _actionLabel(l10n, safePhase),
      ),
    );
  }

  final MachineHudState hud;
  final MachineControlState controls;
  final MachineRewardState reward;
  final MachineVisualState visual;
  final MachineLabelState labels;
}

String _phaseLabel(AppLocalizations l10n, MachinePresentationPhase phase) =>
    switch (phase) {
      MachinePresentationPhase.inserting => l10n.gameDanzhuPhaseInserting,
      MachinePresentationPhase.armed => l10n.gameDanzhuPhaseArmed,
      MachinePresentationPhase.launching => l10n.gameDanzhuPhaseLaunching,
      MachinePresentationPhase.returning => l10n.gameDanzhuPhaseReturning,
      MachinePresentationPhase.payout => l10n.gameDanzhuPhasePayout,
      MachinePresentationPhase.complete => l10n.gameDanzhuPhaseComplete,
    };

String _actionLabel(AppLocalizations l10n, MachinePresentationPhase phase) =>
    switch (phase) {
      MachinePresentationPhase.inserting => l10n.commonStart,
      MachinePresentationPhase.armed => l10n.gameDanzhuActionReleaseLever,
      MachinePresentationPhase.launching => l10n.gameDanzhuActionWait,
      MachinePresentationPhase.returning => l10n.gameDanzhuLabelSettling,
      MachinePresentationPhase.payout => l10n.gameDanzhuActionPayout,
      MachinePresentationPhase.complete => l10n.commonPlayAgain,
    };
