import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/audio/sound_service.dart';
import '../../core/feedback/haptics.dart';
import '../../core/storage/app_store.dart';
import '../../core/theme/palette.dart';
import '../../core/widgets/candy_button.dart';
import '../../core/widgets/candy_panel.dart';
import '../../core/widgets/exit_dialog.dart';
import '../../core/widgets/game_scaffold.dart';
import '../../core/widgets/particles.dart';
import '../../core/widgets/result_overlay.dart';
import '../../core/widgets/rules_sheet.dart';
import '../../core/widgets/sky_background.dart';
import '../../features/records/game_records_page.dart';
import '../catalog.dart';
import 'danzhu_audio.dart';
import 'danzhu_physics.dart';
import 'danzhu_playfield.dart';
import 'danzhu_rules.dart';
import 'danzhu_theme.dart';
import 'danzhu_view_model.dart';
import 'danzhu_widgets.dart';
import '../../l10n/l10n.dart';

enum RoundPhase { inserting, armed, launching, returning, payout, complete }

enum DanzhuDebugScenario {
  payout,
  plunger,
  replay,
  cardCollection,
  edgeChannels,
}

/// Stable selectors and probes used by widget/integration tests.
abstract final class DanzhuTestInterface {
  static const insertOne = ValueKey('danzhu-insert-1');
  static const insertFive = ValueKey('danzhu-insert-5');
  static const insertTen = ValueKey('danzhu-insert-10');
  static const refund = ValueKey('danzhu-refund');
  static const start = ValueKey('danzhu-start');
  static const settle = ValueKey('danzhu-settle');
  static const multiplier = ValueKey('danzhu-multiplier');
  static const ticker = ValueKey('danzhu-ticker');
  static const lever = ValueKey('danzhu-lever');
  static const tray = ValueKey('danzhu-tray');
  static const cardSlot = ValueKey('danzhu-card-slot');
  static const phaseBadge = ValueKey('danzhu-phase-badge');
  static const remainingBeads = ValueKey('danzhu-remaining-beads');
}

class DanzhuDebugController {
  void Function(DanzhuDebugScenario)? _scenario;
  bool Function(int, PegEdge)? _seedEdge;
  VoidCallback? _step;
  PhysicsDebugSnapshot Function()? _snapshot;
  void Function({int stake, int multiplier, double elapsed})? _preparePayout;
  void Function(Offset)? _prepareReplay;
  void Function(int)? _prepareReserve;

  void runScenario(DanzhuDebugScenario value) => _scenario?.call(value);

  bool seedEdgeProbe(int row, PegEdge side) =>
      _seedEdge?.call(row, side) ?? false;

  void stepPhysics() => _step?.call();

  PhysicsDebugSnapshot? get snapshot => _snapshot?.call();

  void preparePayout({
    int stake = 5,
    int multiplier = 2,
    double elapsed = 19,
  }) =>
      _preparePayout?.call(
        stake: stake,
        multiplier: multiplier,
        elapsed: elapsed,
      );

  void prepareReplay(Offset endingPosition) =>
      _prepareReplay?.call(endingPosition);

  void prepareReserve(int remaining) => _prepareReserve?.call(remaining);
}

@immutable
class PhysicsDebugSnapshot {
  const PhysicsDebugSnapshot({
    required this.position,
    required this.velocity,
    required this.elapsed,
    required this.phase,
    required this.safetyFallbackExecuted,
    required this.targetPegX,
  });

  final Offset position;
  final Offset velocity;
  final double elapsed;
  final RoundPhase phase;
  final bool safetyFallbackExecuted;
  final double targetPegX;
}

class DanzhuPage extends StatefulWidget {
  const DanzhuPage({
    super.key,
    this.debugScenario,
    this.debugController,
    this.audioBackend,
  });

  final DanzhuDebugScenario? debugScenario;
  final DanzhuDebugController? debugController;
  final AudioBackend? audioBackend;

  static Widget create(BuildContext context) => const DanzhuPage();

  @override
  State<DanzhuPage> createState() => _DanzhuPageState();
}

class _DanzhuPageState extends State<DanzhuPage>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final AnimationController _ticker;
  final _particles = ParticleController();
  final Stopwatch _roundWatch = Stopwatch();

  RoundPhase phase = RoundPhase.inserting;
  int stake = 0;
  int selectedMultiplier = 0;
  int reward = 0;
  int paidBeads = 0;
  int paidCards = 0;
  int issuedCards = 0;
  int cumulativeCards = 0;
  int _totalWonBeads = 0;
  int _roundsPlayed = 0;
  double leverStrength = 0;
  double elapsed = 0;
  double _stepDebt = 0;
  double ballX = MachinePhysics.shooterX;
  double ballY = DanzhuWorld.cupRestY;
  double ballVx = 0;
  double ballVy = 0;
  int? landingGate;
  double lampClock = 0;

  final ValueNotifier<int> _frameTick = ValueNotifier<int>(0);
  final ValueNotifier<int> _lampStep = ValueNotifier<int>(0);

  bool ballEscapedShooterLane = false;
  bool launchFailed = false;
  bool _dialog = false;
  bool _finishing = false;
  bool _emptyAnnounced = false;
  bool _debugSafetyFallbackExecuted = false;
  double _debugTargetPegX = 0;
  double _lastImpactSoundAt = -1;
  DateTime? _lastTensionSoundAt;
  DateTime? _lastTick;
  Timer? _payoutTimer;
  final Set<Timer> _scheduledTimers = {};
  double gateOpenProgress = 0;

  late final SoundEffects _audio = SoundEffects(backend: widget.audioBackend);
  SessionBeadInventory _inventory = SessionBeadInventory.fresh();
  final _random = math.Random();

  final List<_FlyingCard> cards = [];
  final Set<int> _collectingCardIds = {};
  final Map<int, _CardFlight> _cardFlights = {};
  final Map<int, _PayoutBeadPath> _payoutBeadFlights = {};
  int _nextPayoutBeadFlightId = 0;

  final GlobalKey _prizeTrayKey = GlobalKey();
  final GlobalKey _cardSlotKey = GlobalKey();
  final GlobalKey _payoutMouthKey = GlobalKey();
  final GlobalKey _cardFlightLayerKey = GlobalKey();
  final GlobalKey _cardCountTextKey = GlobalKey();

  late final List<MachineRail> _rails = DanzhuWorld.buildCabinetRails();
  late final List<PegGeometry> _pegs = buildPegGeometry(
    const PegFieldMetrics(
      layoutLeft: DanzhuWorld.layoutLeft,
      leftWallX: DanzhuWorld.leftWallX,
      rightWallX: DanzhuWorld.rightWallX,
      ballRadius: DanzhuWorld.ballRadius,
      railPadding: DanzhuWorld.railPad,
    ),
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _restoreSession();
    _roundWatch.start();

    SoundService.instance.setMusicSuppressed(true);
    AppStore.instance.addListener(_syncAudioSettings);
    _syncAudioSettings();

    final controller = widget.debugController;
    if (controller != null) {
      controller._scenario = _runDebugScenario;
      controller._seedEdge = debugSeedEdgeProbe;
      controller._step = debugStepPhysics;
      controller._snapshot = debugPhysicsSnapshot;
      controller._preparePayout = _preparePayout;
      controller._prepareReplay = _prepareReplay;
      controller._prepareReserve = _prepareReserve;
    }

    _ticker = AnimationController(
      vsync: this,
      duration: const Duration(days: 1),
    )
      ..addListener(_tick)
      ..repeat();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (widget.debugScenario != null) {
        _runDebugScenario(widget.debugScenario!);
        return;
      }
      _scheduleAttractAndWelcome();
    });
  }

  void _scheduleAttractAndWelcome() {
    _schedule(const Duration(milliseconds: 300), () {
      if (mounted && !_dialog && !_finishing) {
        _audio.startAttract();
      }
    });
    _schedule(const Duration(milliseconds: 650), () {
      if (mounted &&
          !_dialog &&
          !_finishing &&
          phase == RoundPhase.inserting &&
          stake == 0) {
        _audio.play(SoundCue.voiceWelcome, volume: 0.38);
      }
    });
  }

  void _restoreSession() {
    final saved = DanzhuSessionData.tryFromJson(
      AppStore.instance.session(GameCatalog.danzhu.id),
    );
    if (saved == null) return;
    _inventory = SessionBeadInventory(remaining: saved.remaining);
    cumulativeCards = saved.cumulativeCards;
    _totalWonBeads = saved.totalWonBeads;
    _roundsPlayed = saved.roundsPlayed;
  }

  void _syncAudioSettings() {
    final store = AppStore.instance;
    _audio.syncSettings(
      soundEnabled: store.soundOn,
      musicEnabled: store.musicOn,
      volumeScale: store.volume,
    );
  }

  @override
  void dispose() {
    final controller = widget.debugController;
    if (controller != null) {
      controller._scenario = null;
      controller._seedEdge = null;
      controller._step = null;
      controller._snapshot = null;
      controller._preparePayout = null;
      controller._prepareReplay = null;
      controller._prepareReserve = null;
    }
    AppStore.instance.removeListener(_syncAudioSettings);
    SoundService.instance.setMusicSuppressed(false);
    WidgetsBinding.instance.removeObserver(this);
    _payoutTimer?.cancel();
    for (final timer in _scheduledTimers) {
      timer.cancel();
    }
    _scheduledTimers.clear();
    _cardFlights.clear();
    _payoutBeadFlights.clear();
    unawaited(_audio.dispose());
    _ticker.dispose();
    _particles.dispose();
    _frameTick.dispose();
    _lampStep.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        if (!_dialog && !_finishing) {
          _audio.resume();
          _lastTick = null;
          _syncTicker();
          if (phase == RoundPhase.payout) _startPayoutTimer();
        }
      case AppLifecycleState.inactive:
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
        _saveSession();
        _audio.suspend();
        _ticker.stop();
        _payoutTimer?.cancel();
        _payoutTimer = null;
    }
  }

  void _runDebugScenario(DanzhuDebugScenario scenario) {
    switch (scenario) {
      case DanzhuDebugScenario.payout:
        _startDebugPayout();
      case DanzhuDebugScenario.plunger:
        _startDebugPlunger();
      case DanzhuDebugScenario.replay:
        setState(() => phase = RoundPhase.complete);
      case DanzhuDebugScenario.cardCollection:
        _preparePayout(stake: 15, multiplier: 2, elapsed: 19);
      case DanzhuDebugScenario.edgeChannels:
        break;
    }
  }

  void _preparePayout({
    int stake = 5,
    int multiplier = 2,
    double elapsed = 19,
  }) {
    setState(() {
      phase = RoundPhase.returning;
      this.stake = stake;
      selectedMultiplier = multiplier;
      landingGate = 0;
      this.elapsed = elapsed;
    });
  }

  void _prepareReserve(int remaining) {
    setState(() => _inventory.remaining = remaining < 0 ? 0 : remaining);
  }

  void _prepareReplay(Offset endingPosition) {
    setState(() {
      phase = RoundPhase.complete;
      ballX = endingPosition.dx;
      ballY = endingPosition.dy;
    });
  }

  void _startDebugPayout() {
    _audio.muted = true;
    setState(() {
      phase = RoundPhase.returning;
      stake = 15;
      selectedMultiplier = 6;
      landingGate = 3;
      ballX = MachinePhysics.shooterX;
      ballY = DanzhuWorld.cupRestY;
      ballVx = 0;
      ballVy = 0;
    });
    _beginPayout();
  }

  void _startDebugPlunger() {
    _audio.muted = true;
    setState(() {
      phase = RoundPhase.armed;
      stake = 5;
      selectedMultiplier = 6;
      leverStrength = 0.95;
    });
    _syncTicker();
  }

  void _schedule(Duration delay, VoidCallback action) {
    late final Timer timer;
    timer = Timer(delay, () {
      _scheduledTimers.remove(timer);
      if (mounted) action();
    });
    _scheduledTimers.add(timer);
  }

  void _tick() {
    if (!mounted ||
        _dialog ||
        _finishing ||
        !(ModalRoute.of(context)?.isCurrent ?? true)) {
      _lastTick = null;
      return;
    }
    final now = DateTime.now();
    final previous = _lastTick;
    _lastTick = now;
    if (previous == null) return;
    final dt = now.difference(previous).inMicroseconds / 1000000;
    final step = math.min(dt, 0.05);
    if (phase == RoundPhase.inserting || phase == RoundPhase.complete) {
      lampClock += step;
      _publishFrame();
      return;
    }
    if (phase != RoundPhase.launching &&
        phase != RoundPhase.returning &&
        phase != RoundPhase.payout) {
      return;
    }
    final phaseBefore = phase;
    _stepDebt += step;
    var guard = 0;
    while (_stepDebt >= DanzhuWorld.physicsStep && guard < 12) {
      _stepDebt -= DanzhuWorld.physicsStep;
      guard += 1;
      _stepPhysics(DanzhuWorld.physicsStep);
      if (phase != RoundPhase.launching &&
          phase != RoundPhase.returning &&
          phase != RoundPhase.payout) {
        _stepDebt = 0;
        break;
      }
    }
    if (phase != phaseBefore) {
      setState(_publishFrame);
      _syncTicker();
    } else {
      _publishFrame();
    }
  }

  void _publishFrame() {
    _frameTick.value++;
    _lampStep.value = _lampFlowIndex;
  }

  void _syncTicker() {
    final wantsFrames = phase != RoundPhase.armed && !_dialog && !_finishing;
    if (wantsFrames == _ticker.isAnimating) return;
    if (wantsFrames) {
      _lastTick = null;
      _ticker.repeat();
    } else {
      _ticker.stop();
    }
  }

  void _stepPhysics(double h) {
    elapsed += h;
    ballVy -= DanzhuWorld.gravity * h;
    final drag = 1 - DanzhuWorld.airDrag * h;
    ballVx *= drag;
    ballVy *= drag;
    ballX += ballVx * h;
    ballY += ballVy * h;
    for (final peg in _pegs) {
      final dx = ballX - peg.x;
      final dy = ballY - peg.y;
      final distance = math.sqrt(dx * dx + dy * dy);
      final contact = DanzhuWorld.ballRadius + peg.collisionRadius;
      if (distance < contact && distance > 0.0001) {
        final nx = dx / distance;
        final ny = dy / distance;
        ballX = peg.x + nx * contact;
        ballY = peg.y + ny * contact;
        final normalSpeed = ballVx * nx + ballVy * ny;
        if (normalSpeed < 0) {
          final rolling = -normalSpeed < 1.0;
          final restitution = rolling ? 0.0 : peg.restitution;
          final tangentialFriction = rolling ? 0.0 : peg.tangentialFriction;
          final tangentX = -ny;
          final tangentY = nx;
          final tangentSpeed = ballVx * tangentX + ballVy * tangentY;
          final bouncedNormal = -normalSpeed * restitution;
          final slowedTangent = tangentSpeed * (1 - tangentialFriction);
          ballVx = bouncedNormal * nx +
              slowedTangent * tangentX +
              (_random.nextDouble() - 0.5) * 0.5;
          ballVy = bouncedNormal * ny + slowedTangent * tangentY;
          if (elapsed - _lastImpactSoundAt > 0.07 && -normalSpeed > 2.5) {
            _lastImpactSoundAt = elapsed;
            _audio.play(SoundCue.impact, volume: 0.14);
          }
        }
      }
    }
    for (final rail in _rails) {
      _collideRail(rail);
    }
    if (!ballEscapedShooterLane && ballX < 8.6) {
      ballEscapedShooterLane = true;
    }
    if (phase == RoundPhase.returning || phase == RoundPhase.payout) {
      gateOpenProgress = ((8.65 - ballX) / 0.5).clamp(0.0, 1.0).toDouble();
    }
    if (phase == RoundPhase.launching &&
        ballEscapedShooterLane &&
        landingGate == null &&
        ballVy < 0 &&
        ballY < 2.05 &&
        ballX < 8.6) {
      landingGate = gateIndexForBallX(ballX);
      phase = RoundPhase.returning;
      gateOpenProgress = 1;
      _beginPayout();
    }
    if (elapsed > 18 &&
        (phase == RoundPhase.launching || phase == RoundPhase.returning)) {
      _debugSafetyFallbackExecuted = true;
      landingGate ??= gateIndexForBallX(
        ballX.clamp(DanzhuWorld.slopeLeft, DanzhuWorld.slopeRight),
      );
      phase = RoundPhase.returning;
      ballX = MachinePhysics.shooterX;
      ballY = DanzhuWorld.cupRestY;
      ballVx = 0;
      ballVy = 0;
      gateOpenProgress = 0;
      _beginPayout();
      return;
    }
    final speed = math.sqrt(ballVx * ballVx + ballVy * ballVy);
    if (elapsed > 0.6 && speed < 0.45 && ballX > 8.8 && ballY < 0.55) {
      ballVx = 0;
      ballVy = 0;
      ballX = MachinePhysics.shooterX;
      ballY = DanzhuWorld.cupRestY;
      gateOpenProgress = 0;
      if (phase == RoundPhase.returning && landingGate != null) {
        _beginPayout();
      } else if (phase == RoundPhase.payout) {
        _completeRoundIfReady();
      } else {
        phase = RoundPhase.armed;
        launchFailed = true;
        leverStrength = 0;
        elapsed = 0;
        ballX = MachinePhysics.shooterX;
        ballEscapedShooterLane = false;
      }
    }
  }

  void _collideRail(MachineRail rail) {
    final result = MachineRailCollision.resolve(
      position: Offset(ballX, ballY),
      velocity: Offset(ballVx, ballVy),
      rail: rail,
      ballRadius: DanzhuWorld.ballRadius,
      railPadding: DanzhuWorld.railPad,
      rollingStep: DanzhuWorld.physicsStep,
    );
    if (!result.collided) return;
    ballX = result.position.dx;
    ballY = result.position.dy;
    ballVx = result.velocity.dx;
    ballVy = result.velocity.dy;
    if (result.impactSpeed > 2.5 && elapsed - _lastImpactSoundAt > 0.07) {
      _lastImpactSoundAt = elapsed;
      _audio.play(SoundCue.impact, volume: 0.12);
    }
  }

  @visibleForTesting
  bool debugSeedEdgeProbe(int rowIndex, PegEdge side) {
    if (rowIndex < 0 || rowIndex >= pegRowCounts.length) return false;
    final row = _pegs.where((peg) => peg.rowIndex == rowIndex).toList()
      ..sort((a, b) => a.x.compareTo(b.x));
    if (row.isEmpty) return false;
    final peg = side == PegEdge.left ? row.first : row.last;
    const wallExclusion = DanzhuWorld.ballRadius + DanzhuWorld.railPad;
    final pegContact = DanzhuWorld.ballRadius + peg.collisionRadius;
    final probeX = side == PegEdge.left
        ? DanzhuWorld.leftWallX + wallExclusion
        : DanzhuWorld.rightWallX - wallExclusion;
    final horizontalOffset = (probeX - peg.x).abs();
    if (horizontalOffset >= pegContact) return false;
    phase = RoundPhase.launching;
    elapsed = 0;
    _stepDebt = 0;
    _debugSafetyFallbackExecuted = false;
    _debugTargetPegX = peg.x;
    landingGate = null;
    ballEscapedShooterLane = true;
    launchFailed = false;
    ballX = probeX;
    final contactY = math.sqrt(
      pegContact * pegContact - horizontalOffset * horizontalOffset,
    );
    ballY = peg.y + contactY + 0.01;
    ballVx = 0;
    ballVy = -1.0;
    _audio.muted = true;
    return true;
  }

  @visibleForTesting
  void debugStepPhysics() => _stepPhysics(DanzhuWorld.physicsStep);

  @visibleForTesting
  PhysicsDebugSnapshot debugPhysicsSnapshot() => PhysicsDebugSnapshot(
        position: Offset(ballX, ballY),
        velocity: Offset(ballVx, ballVy),
        elapsed: elapsed,
        phase: phase,
        safetyFallbackExecuted: _debugSafetyFallbackExecuted,
        targetPegX: _debugTargetPegX,
      );

  void _insert(int amount) {
    if (_dialog || _finishing) return;
    if (phase != RoundPhase.inserting && phase != RoundPhase.armed) return;
    final inserted =
        _inventory.withdraw(amount, roundCapacity: maxRoundStake - stake);
    if (inserted == 0) return;
    _audio.stopAttract();
    setState(() {
      stake += inserted;
    });
    Haptics.tap();
    _audio.play(SoundCue.insert, volume: 0.22);
  }

  void _refund() {
    if (_dialog || _finishing) return;
    if (phase != RoundPhase.inserting || stake == 0) return;
    setState(() {
      _inventory.refund(stake);
      stake = 0;
    });
    Haptics.tap();
    _audio.play(SoundCue.insert, volume: 0.14);
  }

  void _start() {
    if (_dialog || _finishing) return;
    if (phase == RoundPhase.complete) {
      if (!_inventory.canFundRound) {
        _announceEmptyInventory();
        return;
      }
      setState(() {
        phase = RoundPhase.inserting;
        stake = 0;
        reward = 0;
        paidBeads = 0;
        paidCards = 0;
        issuedCards = 0;
        landingGate = null;
        ballEscapedShooterLane = false;
        launchFailed = false;
        cards.clear();
        _collectingCardIds.clear();
        ballVx = 0;
        ballVy = 0;
        elapsed = 0;
        _stepDebt = 0;
        gateOpenProgress = 0;
      });
      Haptics.tap();
      _audio.startAttract();
      return;
    }
    if (phase != RoundPhase.inserting || !_inventory.canStartRound(stake)) {
      return;
    }
    final roll = _random.nextDouble();
    selectedMultiplier = multiplierForRoll(roll);
    setState(() {
      _roundsPlayed += 1;
      launchFailed = false;
      phase = RoundPhase.armed;
    });
    _syncTicker();
    Haptics.medium();
    _audio.stopAttract();
    _audio.play(SoundCue.multiplierReveal, volume: 0.24);
    _schedule(const Duration(milliseconds: 260), () {
      if (phase == RoundPhase.armed && !_dialog && !_finishing) {
        _audio.play(SoundCue.voiceReady, volume: 0.38);
      }
    });
  }

  void _setLever(double strength) {
    if (phase != RoundPhase.armed || _dialog || _finishing) return;
    final clampedStrength = strength.clamp(0, 1).toDouble();
    setState(() {
      launchFailed = false;
      leverStrength = clampedStrength;
    });
    final now = DateTime.now();
    if (clampedStrength > 0 &&
        now.difference(_lastTensionSoundAt ?? DateTime(2000)).inMilliseconds >
            90) {
      _lastTensionSoundAt = now;
      _audio.play(SoundCue.leverTension, volume: 0.12 + clampedStrength * 0.08);
    }
  }

  void _releaseLever() {
    if (phase != RoundPhase.armed || _dialog || _finishing) return;
    final strength = leverStrength == 0 ? 0.72 : leverStrength;
    setState(() {
      phase = RoundPhase.launching;
      leverStrength = 0;
      elapsed = 0;
      _stepDebt = 0;
      ballX = MachinePhysics.shooterX;
      ballY = DanzhuWorld.cupRestY;
      ballVx = (_random.nextDouble() - 0.5) * 0.2;
      gateOpenProgress = 0;
      ballVy = 32.0 + strength * strength * 40.0;
      ballEscapedShooterLane = false;
      launchFailed = false;
      landingGate = null;
    });
    _syncTicker();
    Haptics.medium();
    _audio.play(SoundCue.launch, volume: 0.24 + strength * 0.1);
  }

  void _handleWeakPull() {
    if (phase != RoundPhase.armed || _dialog || _finishing) return;
    setState(() {
      launchFailed = true;
      leverStrength = 0;
    });
    Haptics.light();
  }

  void _beginPayout() {
    if (phase != RoundPhase.returning || landingGate == null) return;
    final won = _litGateIndices(selectedMultiplier).contains(landingGate);
    reward = settleReward(
      lockedStake: stake,
      multiplier: selectedMultiplier,
      isLit: won,
    );
    phase = RoundPhase.payout;
    if (won) {
      Haptics.heavy();
      if (mounted) {
        _particles.rain(MediaQuery.sizeOf(context).width);
      }
    } else {
      Haptics.light();
    }
    _audio.play(won ? SoundCue.win : SoundCue.loss, volume: 0.24);
    _schedule(const Duration(milliseconds: 320), () {
      if (phase == RoundPhase.payout && !_dialog && !_finishing) {
        _audio.play(
          won ? SoundCue.voiceWin : SoundCue.voiceLoss,
          volume: 0.4,
        );
      }
    });
    paidBeads = 0;
    paidCards = 0;
    issuedCards = 0;
    _startPayoutTimer();
  }

  void _startPayoutTimer() {
    _payoutTimer?.cancel();
    _payoutTimer = Timer.periodic(const Duration(milliseconds: 90), (timer) {
      if (!mounted || phase != RoundPhase.payout || _dialog || _finishing) {
        if (!mounted || phase != RoundPhase.payout) timer.cancel();
        return;
      }
      var emittedBead = false;
      setState(() {
        if (paidBeads < reward) {
          final next = math.min<int>(
            reward,
            paidBeads + math.max(1, (reward / 12).ceil()),
          );
          final delta = next - paidBeads;
          _inventory.credit(delta);
          _totalWonBeads += delta;
          paidBeads = next;
          _audio.play(SoundCue.payoutBead, volume: 0.12);
          emittedBead = true;
        } else if (issuedCards < cardCountForReward(reward)) {
          final index = issuedCards++;
          final card = _FlyingCard(index);
          cards.add(card);
          _audio.play(SoundCue.payoutCard, volume: 0.18);
          _schedule(
            Duration(milliseconds: 1250 + index * 120),
            () => _autoCollectCard(card),
          );
        } else if (paidCards >= cardCountForReward(reward)) {
          timer.cancel();
          _completeRoundIfReady();
        }
      });
      if (emittedBead) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _emitPayoutBead();
        });
      }
    });
  }

  void _completeRoundIfReady() {
    final payoutFinished =
        paidBeads >= reward && paidCards >= cardCountForReward(reward);
    final ballSettled = ballX > 8.8 &&
        ballY == DanzhuWorld.cupRestY &&
        ballVx == 0 &&
        ballVy == 0;
    if (phase != RoundPhase.payout || !payoutFinished || !ballSettled) {
      return;
    }
    phase = RoundPhase.complete;
    _saveSession();
    if (!_inventory.canFundRound) {
      _announceEmptyInventory(delay: true);
      _schedule(const Duration(milliseconds: 1400), () {
        if (mounted &&
            !_finishing &&
            !_dialog &&
            phase == RoundPhase.complete &&
            !_inventory.canFundRound) {
          _finishSession(exhausted: true);
        }
      });
      return;
    }
    _schedule(const Duration(milliseconds: 3600), () {
      if (phase == RoundPhase.complete && !_dialog && !_finishing) {
        _audio.startAttract();
      }
    });
  }

  void _emitPayoutBead() {
    final mouthBox =
        _payoutMouthKey.currentContext?.findRenderObject() as RenderBox?;
    final trayBox =
        _prizeTrayKey.currentContext?.findRenderObject() as RenderBox?;
    final layerBox =
        _cardFlightLayerKey.currentContext?.findRenderObject() as RenderBox?;
    if (mouthBox == null ||
        trayBox == null ||
        layerBox == null ||
        !mouthBox.hasSize ||
        !trayBox.hasSize ||
        !layerBox.hasSize) {
      return;
    }
    final id = _nextPayoutBeadFlightId++;
    final start = layerBox.globalToLocal(
      mouthBox.localToGlobal(mouthBox.size.center(Offset.zero)),
    );
    final targetBase = layerBox.globalToLocal(
      trayBox.localToGlobal(trayBox.size.center(Offset.zero)),
    );
    final target = targetBase.translate((id % 5 - 2) * 9.0, 8);
    setState(() {
      _payoutBeadFlights[id] = _PayoutBeadPath(
        id: id,
        start: start,
        target: target,
        lane: id % 3,
      );
    });
  }

  void _finishPayoutBeadFlight(int id) {
    if (!mounted) return;
    setState(() => _payoutBeadFlights.remove(id));
  }

  void _announceEmptyInventory({bool delay = false}) {
    if (_emptyAnnounced) return;
    _emptyAnnounced = true;
    _schedule(
      delay ? const Duration(milliseconds: 600) : Duration.zero,
      () {
        if (!_inventory.canFundRound && !_dialog && !_finishing) {
          _audio.play(SoundCue.voiceEmpty, volume: 0.42);
        }
      },
    );
  }

  /// Persists remaining beads and accrued progress so exiting mid-session
  /// resumes smoothly next time.
  void _saveSession() {
    if (_finishing) {
      AppStore.instance.clearSession(GameCatalog.danzhu.id);
      return;
    }
    final int savedRemaining;
    final int savedWon;
    final int savedCards;
    if (phase == RoundPhase.inserting ||
        phase == RoundPhase.armed ||
        phase == RoundPhase.launching) {
      savedRemaining = _inventory.remaining + stake;
      savedWon = _totalWonBeads;
      savedCards = cumulativeCards;
    } else if (phase == RoundPhase.returning || phase == RoundPhase.payout) {
      final pendingBeads = math.max(0, reward - paidBeads);
      final pendingCards = math.max(0, cardCountForReward(reward) - paidCards);
      savedRemaining = _inventory.remaining + pendingBeads;
      savedWon = _totalWonBeads + pendingBeads;
      savedCards = cumulativeCards + pendingCards;
    } else {
      savedRemaining = _inventory.remaining;
      savedWon = _totalWonBeads;
      savedCards = cumulativeCards;
    }

    if (savedRemaining < minimumStake) {
      AppStore.instance.clearSession(GameCatalog.danzhu.id);
      return;
    }
    if (_roundsPlayed == 0 &&
        savedRemaining == initialBeadCount &&
        savedCards == 0 &&
        savedWon == 0) {
      return;
    }
    AppStore.instance.saveSession(
      GameCatalog.danzhu.id,
      DanzhuSessionData(
        remaining: savedRemaining,
        cumulativeCards: savedCards,
        totalWonBeads: savedWon,
        roundsPlayed: _roundsPlayed,
      ).toJson(),
    );
  }

  Future<void> _finishSession({bool exhausted = false}) async {
    if (_finishing) return;
    _finishing = true;
    _dialog = true;
    _payoutTimer?.cancel();
    _payoutTimer = null;
    _ticker.stop();
    _roundWatch.stop();
    _audio.stopAttract();

    if (phase == RoundPhase.inserting && stake > 0) {
      _inventory.refund(stake);
      stake = 0;
    }

    final score = _totalWonBeads;
    final stars = danzhuStarsFor(score);
    final elapsedSec = _roundWatch.elapsed.inSeconds;
    final l10n = AppLocalizations.of(context);
    final outcome = AppStore.instance.submit(
      GameCatalog.danzhu.id,
      stars: stars,
      win: stars > 0,
      score: score,
      outcome: stars > 0 ? RoundOutcome.win : RoundOutcome.lose,
      moves: _roundsPlayed,
      durationSeconds: elapsedSec > 0 ? elapsedSec : null,
      mode: _roundsPlayed > 0
          ? l10n.gameDanzhuModeRounds(_roundsPlayed)
          : GameCatalog.danzhu.copy(l10n).name,
      summary: l10n.gameDanzhuSummary(cumulativeCards, _inventory.remaining),
      stats: {
        'cards': cumulativeCards,
        'remaining': _inventory.remaining,
        'rounds': _roundsPlayed,
      },
    );
    await AppStore.instance.clearSession(GameCatalog.danzhu.id);
    if (!mounted) return;
    final best =
        AppStore.instance.record(GameCatalog.danzhu.id).bestScore ?? score;
    final compactResult = MediaQuery.sizeOf(context).height < 500;
    final action = await showResultOverlay(
      context,
      kind: stars > 0 ? ResultKind.win : ResultKind.lose,
      title: exhausted
          ? l10n.gameDanzhuResultOutOfBeads
          : l10n.gameDanzhuResultGain,
      message: compactResult
          ? null
          : l10n.gameDanzhuResultMessage(score, cumulativeCards),
      showStars: !compactResult,
      stars: stars,
      newRecord: outcome.newBestScore,
      bestRank: outcome.bestRank,
      stats: [
        if (compactResult) (l10n.commonStarsLabel, '$stars/3'),
        (l10n.gameDanzhuLabelWon, '$score'),
        (l10n.gameDanzhuLabelCards, '$cumulativeCards'),
        (l10n.gameDanzhuLabelRemaining, '${_inventory.remaining}'),
        (l10n.commonBestLabel, '$best'),
      ],
    );
    if (!mounted) return;
    _dialog = false;
    if (action == ResultAction.home) {
      Navigator.of(context).maybePop();
    } else {
      _resetSession();
    }
  }

  void _resetSession() {
    _payoutTimer?.cancel();
    _payoutTimer = null;
    _roundWatch
      ..reset()
      ..start();
    unawaited(AppStore.instance.clearSession(GameCatalog.danzhu.id));
    setState(() {
      _finishing = false;
      _dialog = false;
      _emptyAnnounced = false;
      _inventory = SessionBeadInventory.fresh();
      phase = RoundPhase.inserting;
      stake = 0;
      selectedMultiplier = 0;
      reward = 0;
      paidBeads = 0;
      paidCards = 0;
      issuedCards = 0;
      cumulativeCards = 0;
      _totalWonBeads = 0;
      _roundsPlayed = 0;
      leverStrength = 0;
      elapsed = 0;
      _stepDebt = 0;
      ballX = MachinePhysics.shooterX;
      ballY = DanzhuWorld.cupRestY;
      ballVx = 0;
      ballVy = 0;
      landingGate = null;
      ballEscapedShooterLane = false;
      launchFailed = false;
      gateOpenProgress = 0;
      cards.clear();
      _collectingCardIds.clear();
      _cardFlights.clear();
      _payoutBeadFlights.clear();
    });
    _syncTicker();
    _audio.startAttract();
  }

  Future<void> _showRules() async {
    _dialog = true;
    _ticker.stop();
    _roundWatch.stop();
    _audio.suspend();
    final copy = GameCatalog.danzhu.copy(AppLocalizations.of(context));
    await showRulesSheet(
      context,
      title: copy.name,
      rules: copy.rules,
    );
    if (!mounted) return;
    _dialog = false;
    _roundWatch.start();
    _audio.resume();
    _syncTicker();
    if (phase == RoundPhase.payout) _startPayoutTimer();
  }

  Future<void> _openRecords() async {
    _dialog = true;
    _ticker.stop();
    _roundWatch.stop();
    _payoutTimer?.cancel();
    _payoutTimer = null;
    _audio.suspend();
    await openGameRecords(context, GameCatalog.danzhu);
    if (!mounted) return;
    _dialog = false;
    _roundWatch.start();
    _audio.resume();
    _syncTicker();
    if (phase == RoundPhase.payout) _startPayoutTimer();
  }

  bool get _sessionOver =>
      !_inventory.canFundRound && !_inventory.canStartRound(stake);

  String _badgeFor(AppLocalizations l10n) => switch (phase) {
        RoundPhase.inserting => _sessionOver
            ? l10n.gameDanzhuBadgeEmpty
            : l10n.gameDanzhuBadgeInsert,
        RoundPhase.armed => launchFailed
            ? l10n.gameDanzhuBadgeWeakPull
            : l10n.gameDanzhuBadgeLocked,
        RoundPhase.launching => l10n.gameDanzhuBadgeRunning,
        RoundPhase.returning => l10n.gameDanzhuBadgeReturning,
        RoundPhase.payout => l10n.gameDanzhuLabelSettling,
        RoundPhase.complete => _inventory.canFundRound
            ? l10n.gameDanzhuBadgeDone
            : l10n.gameDanzhuBadgeEmpty,
      };

  String _statusFor(AppLocalizations l10n) => switch (phase) {
        RoundPhase.inserting => _sessionOver
            ? l10n.gameDanzhuStatusEmpty(minimumStake)
            : l10n.gameDanzhuStatusInsert(minimumStake),
        RoundPhase.armed => launchFailed
            ? l10n.gameDanzhuStatusWeakPull
            : l10n.gameDanzhuStatusLocked,
        RoundPhase.launching => l10n.gameDanzhuStatusLaunching,
        RoundPhase.returning => l10n.gameDanzhuStatusReturning,
        RoundPhase.payout => reward > 0
            ? l10n.gameDanzhuStatusWin(reward)
            : l10n.gameDanzhuStatusLose,
        RoundPhase.complete => _inventory.canFundRound
            ? l10n.gameDanzhuStatusComplete
            : l10n.gameDanzhuStatusCompleteEmpty,
      };

  int get _shownStake => phase == RoundPhase.complete ? 0 : stake;

  int get _lampFlowIndex => (lampClock * 6.67).floor() % resultSlotCount;

  double get _lampPulse => (math.sin(lampClock * math.pi * 8) + 1) / 2;

  MachinePresentationSnapshot _snapshotFor(AppLocalizations l10n) =>
      MachinePresentationSnapshot.fromState(
        l10n: l10n,
        remainingBeads: _inventory.remaining,
        stake: stake,
        selectedMultiplier: selectedMultiplier,
        phase: switch (phase) {
          RoundPhase.inserting => MachinePresentationPhase.inserting,
          RoundPhase.armed => MachinePresentationPhase.armed,
          RoundPhase.launching => MachinePresentationPhase.launching,
          RoundPhase.returning => MachinePresentationPhase.returning,
          RoundPhase.payout => MachinePresentationPhase.payout,
          RoundPhase.complete => MachinePresentationPhase.complete,
        },
        reward: paidBeads,
        paidBeads: paidBeads,
        paidCards: paidCards,
        issuedCards: issuedCards,
        leverStrength: leverStrength,
        muted: _audio.muted,
        litGateIndices:
            phase == RoundPhase.inserting || phase == RoundPhase.complete
                ? <int>[_lampFlowIndex, (_lampFlowIndex + 4) % 11]
                : _litGateIndices(selectedMultiplier),
        tickerIndex: _lampFlowIndex,
        tickerPulse: _lampPulse,
        ballX: ballX,
        ballY: ballY,
        landingGate:
            phase == RoundPhase.inserting || phase == RoundPhase.complete
                ? null
                : landingGate,
      );

  List<int> _litGateIndices(int multiplier) => litGateIndices(multiplier);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final best = AppStore.instance.record(GameCatalog.danzhu.id).bestScore ?? 0;
    final canSettle = !_finishing &&
        (phase == RoundPhase.inserting || phase == RoundPhase.complete);
    return GameScaffold(
      title: GameCatalog.danzhu.copy(l10n).name,
      scenery: Scenery.sunset,
      particles: _particles,
      actions: [
        CandyIconButton(
          icon: Icons.question_mark_rounded,
          candy: Candy.sun,
          onTap: _showRules,
        ),
      ],
      onRecords: _openRecords,
      onRestart: _resetSession,
      onConfirmRestart: () async {
        _dialog = true;
        _ticker.stop();
        _roundWatch.stop();
        _payoutTimer?.cancel();
        _payoutTimer = null;
        _audio.suspend();
        final shouldRestart = await showRestartGameDialog(context);
        if (!mounted) return false;
        _dialog = false;
        if (!shouldRestart) {
          _roundWatch.start();
          _audio.resume();
          _syncTicker();
          if (phase == RoundPhase.payout) _startPayoutTimer();
        }
        return shouldRestart;
      },
      isGameActive: () =>
          !_finishing &&
          (_roundsPlayed > 0 || stake > 0 || phase != RoundPhase.inserting),
      onConfirmExit: () async {
        _dialog = true;
        _ticker.stop();
        _payoutTimer?.cancel();
        _payoutTimer = null;
        _audio.suspend();
        final shouldExit = await showExitGameDialog(context);
        if (!mounted) return shouldExit;
        _dialog = false;
        if (!shouldExit) {
          _audio.resume();
          _syncTicker();
          if (phase == RoundPhase.payout) _startPayoutTimer();
        }
        return shouldExit;
      },
      onExit: _saveSession,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth <= 480;
          final machineWidth =
              math.min(constraints.maxWidth, compact ? 390.0 : 520.0);
          return Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.center,
              child: SizedBox(
                width: machineWidth,
                child: _machine(l10n: l10n, compact: compact),
              ),
            ),
          );
        },
      ),
      footer: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        runSpacing: 6,
        children: [
          CandyChip(
            label: l10n.gameDanzhuChipWon(_totalWonBeads),
            candy: Candy.sun,
            fontSize: 14,
          ),
          CandyChip(
            label: l10n.gameDanzhuChipBest(best),
            candy: Candy.cream,
            fontSize: 14,
          ),
          CandyButton(
            key: DanzhuTestInterface.settle,
            label: l10n.gameDanzhuButtonCashOut,
            icon: Icons.emoji_events_rounded,
            candy: Candy.mint,
            width: 132,
            height: 44,
            fontSize: 15,
            onTap: canSettle
                ? () => _finishSession(exhausted: _sessionOver)
                : null,
          ),
        ],
      ),
    );
  }

  Widget _machine({required AppLocalizations l10n, bool compact = false}) {
    final canInsert =
        phase == RoundPhase.inserting || phase == RoundPhase.armed;
    final gap = SizedBox(height: compact ? 6 : 8);
    return MachineCabinetShell(
      child: Stack(
        key: _cardFlightLayerKey,
        clipBehavior: Clip.none,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _lampDriven(
                (context) => DanzhuCabinetHeader(
                  cumulativeCards: cumulativeCards,
                  remainingBeads: _inventory.remaining,
                  canFundRound: _inventory.canFundRound,
                  lampFlowIndex: _lampFlowIndex,
                  cardCountKey: _cardCountTextKey,
                  remainingBeadsKey: DanzhuTestInterface.remainingBeads,
                  compact: compact,
                ),
              ),
              SizedBox(
                width: 0,
                height: 0,
                child: Opacity(
                  opacity: 0,
                  child: Text(
                    _badgeFor(l10n),
                    key: DanzhuTestInterface.phaseBadge,
                  ),
                ),
              ),
              gap,
              _lampDriven((context) => _multiplierBar()),
              gap,
              Semantics(
                container: true,
                label: l10n.gameDanzhuPanelField,
                key: DanzhuTestInterface.ticker,
                child: _playfield(l10n),
              ),
              gap,
              _lampDriven(
                (context) => MachineTicker(
                  snapshot: _snapshotFor(l10n),
                  message: _statusFor(l10n),
                ),
              ),
              gap,
              _console(canInsert: canInsert, l10n: l10n, compact: compact),
              gap,
              _outputs(compact: compact),
            ],
          ),
          ..._cardFlights.values.map(
            (flight) => MachineRewardCardFlight(
              key: ValueKey('flight-${flight.card.id}'),
              startRect: flight.startRect,
              targetRect: flight.targetRect,
              index: flight.card.index,
              onComplete: () => _finishCardCollection(flight.card),
            ),
          ),
          ..._payoutBeadFlights.values.map(
            (flight) => PayoutBeadFlight(
              key: ValueKey('payout-bead-${flight.id}'),
              start: flight.start,
              end: flight.target,
              lane: flight.lane,
              onComplete: () => _finishPayoutBeadFlight(flight.id),
            ),
          ),
        ],
      ),
    );
  }

  Widget _lampDriven(WidgetBuilder builder) => ValueListenableBuilder<int>(
        valueListenable: _lampStep,
        builder: (context, _, __) => builder(context),
      );

  Widget _playfield(AppLocalizations l10n) => LayoutBuilder(
        builder: (context, constraints) {
          final board = RepaintBoundary(
            child: ValueListenableBuilder<int>(
              valueListenable: _frameTick,
              builder: (context, _, __) => MachinePlayfieldView(
                snapshot: _snapshotFor(l10n),
                gateOpenProgress: gateOpenProgress,
              ),
            ),
          );
          final boardWidth = constraints.maxWidth;
          final boardHeight =
              (boardWidth - 6) / DanzhuCandyTokens.playfieldAspectRatio + 6;
          return Container(
            width: boardWidth,
            height: boardHeight,
            decoration: BoxDecoration(
              border: Border.all(color: Palette.ink, width: 3),
              borderRadius: BorderRadius.circular(18),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: board,
            ),
          );
        },
      );

  Widget _console({
    required bool canInsert,
    required AppLocalizations l10n,
    bool compact = false,
  }) {
    final isReplay = phase == RoundPhase.complete;
    final startEnabled = isReplay
        ? _inventory.canFundRound
        : phase == RoundPhase.inserting && _inventory.canStartRound(stake);
    return SizedBox(
      height: compact ? 156 : 190,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _panel(
              title: l10n.gameDanzhuPanelInsert,
              compact: compact,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  MachineBeadFeeder(
                    stake: _shownStake,
                    remaining: _inventory.remaining,
                    enabled: canInsert && stake < maxRoundStake,
                    canRefund: phase == RoundPhase.inserting && stake > 0,
                    onInsert: _insert,
                    onRefund: _refund,
                    compact: compact,
                  ),
                  SizedBox(height: compact ? 8 : 10),
                  Expanded(
                    child: _startButton(isReplay, startEnabled, compact, l10n),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: compact ? 8 : 10),
          SizedBox(
            width: compact ? 92 : 106,
            child: _panel(
              title: l10n.gameDanzhuPanelLever,
              compact: compact,
              centerTitle: true,
              child: Center(
                child: KeyedSubtree(
                  key: DanzhuTestInterface.lever,
                  child: MachinePlungerControl(
                    compact: compact,
                    enabled: phase == RoundPhase.armed,
                    defaultTapStrength: 0.72,
                    onStrengthChanged: _setLever,
                    onLaunch: (strength) {
                      _setLever(strength);
                      _releaseLever();
                    },
                    onWeakPull: _handleWeakPull,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _panel({
    required String title,
    required Widget child,
    bool compact = false,
    bool centerTitle = false,
  }) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        compact ? 8 : 10,
        compact ? 6 : 8,
        compact ? 8 : 10,
        compact ? 8 : 10,
      ),
      decoration: BoxDecoration(
        color: Palette.cream,
        border: Border.all(color: Palette.ink, width: 2.5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment:
            centerTitle ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: FunText.caption(
              color: Palette.inkSoft,
              size: compact ? 10 : 11.5,
            ).copyWith(letterSpacing: 3),
          ),
          SizedBox(height: compact ? 5 : 6),
          Expanded(child: child),
        ],
      ),
    );
  }

  Widget _startButton(
    bool isReplay,
    bool enabled,
    bool compact,
    AppLocalizations l10n,
  ) {
    final candy = isReplay ? Candy.mint : Candy.cherry;
    return ElevatedButton(
      key: DanzhuTestInterface.start,
      onPressed: enabled ? _start : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: candy.face,
        foregroundColor: isReplay ? Palette.ink : Colors.white,
        disabledBackgroundColor: candy.face.withOpacity(0.32),
        disabledForegroundColor: Palette.ink.withOpacity(0.42),
        padding: EdgeInsets.zero,
        minimumSize: Size.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(
            color: enabled ? Palette.ink : Palette.ink.withOpacity(0.35),
            width: 2.5,
          ),
        ),
        elevation: enabled ? 4 : 0,
        shadowColor: candy.shade,
      ),
      child: Text(
        isReplay ? l10n.commonPlayAgain : l10n.gameDanzhuButtonStart,
        textAlign: TextAlign.center,
        style: FunText.title(
          color: enabled
              ? (isReplay ? Palette.ink : Colors.white)
              : Palette.ink.withOpacity(0.45),
          size: compact ? 18 : 21,
        ).copyWith(letterSpacing: isReplay ? 3 : 6),
      ),
    );
  }

  Widget _outputs({bool compact = false}) {
    final slotWidth = compact
        ? MachineOutputTray.cardSlotWidthCompact
        : MachineOutputTray.cardSlotWidth;
    final trayRightInset = slotWidth + (compact ? 8.0 : 10.0);
    return KeyedSubtree(
      key: DanzhuTestInterface.tray,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          MachineOutputTray(
            beads: paidBeads,
            cards: 0,
            compact: compact,
          ),
          Positioned.fill(
            right: trayRightInset,
            child: IgnorePointer(
              child: KeyedSubtree(
                key: _prizeTrayKey,
                child: const SizedBox.expand(),
              ),
            ),
          ),
          Positioned.fill(
            right: trayRightInset,
            child: IgnorePointer(
              child: Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: EdgeInsets.only(top: compact ? 18 : 20),
                  child: PayoutMouth(key: _payoutMouthKey, compact: compact),
                ),
              ),
            ),
          ),
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            width: slotWidth,
            child: Stack(
              key: DanzhuTestInterface.cardSlot,
              clipBehavior: Clip.none,
              children: [
                ...cards
                    .where((card) => !_collectingCardIds.contains(card.id))
                    .map(_cardWidget),
                Positioned.fill(
                  child: IgnorePointer(
                    child: KeyedSubtree(
                      key: _cardSlotKey,
                      child: const SizedBox.expand(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _cardWidget(_FlyingCard card) => MachineRewardCard(
        key: card.key,
        index: card.index,
        onTap: (context) => _collectCard(card, context),
      );

  void _autoCollectCard(_FlyingCard card) {
    if (!mounted || _collectingCardIds.contains(card.id)) return;
    final cardContext = card.key.currentContext;
    if (cardContext != null) _collectCard(card, cardContext);
  }

  void _collectCard(_FlyingCard card, BuildContext cardContext) {
    if (_collectingCardIds.contains(card.id) || phase != RoundPhase.payout) {
      return;
    }
    final cardBox = cardContext.findRenderObject() as RenderBox?;
    final targetBox =
        _cardCountTextKey.currentContext?.findRenderObject() as RenderBox?;
    final flightLayerBox =
        _cardFlightLayerKey.currentContext?.findRenderObject() as RenderBox?;
    if (cardBox == null ||
        targetBox == null ||
        flightLayerBox == null ||
        !cardBox.hasSize ||
        !targetBox.hasSize ||
        !flightLayerBox.hasSize) {
      return;
    }

    final startCenter = flightLayerBox.globalToLocal(
      cardBox.localToGlobal(cardBox.size.center(Offset.zero)),
    );
    final targetCenter = flightLayerBox.globalToLocal(
      targetBox.localToGlobal(targetBox.size.center(Offset.zero)),
    );
    final flight = _CardFlight(
      card: card,
      startRect: Rect.fromCenter(
        center: startCenter,
        width: cardBox.size.width,
        height: cardBox.size.height,
      ),
      targetRect: Rect.fromCenter(
        center: targetCenter,
        width: targetBox.size.width,
        height: targetBox.size.height,
      ),
    );
    setState(() {
      _collectingCardIds.add(card.id);
      _cardFlights[card.id] = flight;
    });
    Haptics.light();
    _audio.play(SoundCue.payoutCard, volume: 0.22);
  }

  void _finishCardCollection(_FlyingCard card) {
    if (!mounted) return;
    setState(() {
      _cardFlights.remove(card.id);
      _collectingCardIds.remove(card.id);
      cards.removeWhere((item) => item.id == card.id);
      paidCards += 1;
      cumulativeCards += 1;
    });
  }

  Widget _multiplierBar() => KeyedSubtree(
        key: DanzhuTestInterface.multiplier,
        child: MultiplierRail(
          selectedMultiplier:
              phase == RoundPhase.inserting || phase == RoundPhase.complete
                  ? null
                  : selectedMultiplier,
          litGateIndices:
              phase == RoundPhase.inserting || phase == RoundPhase.complete
                  ? {_lampFlowIndex, (_lampFlowIndex + 4) % 11}
                  : _litGateIndices(selectedMultiplier).toSet(),
          enabled: phase == RoundPhase.inserting || phase == RoundPhase.armed,
          isSpinning: phase == RoundPhase.launching,
        ),
      );
}

class _FlyingCard {
  _FlyingCard(this.index)
      : id = DateTime.now().microsecondsSinceEpoch,
        key = GlobalKey();

  final int index;
  final int id;
  final GlobalKey key;
}

class _CardFlight {
  const _CardFlight({
    required this.card,
    required this.startRect,
    required this.targetRect,
  });

  final _FlyingCard card;
  final Rect startRect;
  final Rect targetRect;
}

class _PayoutBeadPath {
  const _PayoutBeadPath({
    required this.id,
    required this.start,
    required this.target,
    required this.lane,
  });

  final int id;
  final Offset start;
  final Offset target;
  final int lane;
}
