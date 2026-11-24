import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'danzhu_rules.dart';

/// Shared world metrics for the pinball cabinet physics.
abstract final class DanzhuWorld {
  static const layoutLeft = 0.4;
  static const leftWallX = 0.55;
  static const rightWallX = 8.85;
  static const resultLampY = 2.55;
  static const slopeLeft = 0.62;
  static const slopeRight = 8.63;
  static const gravity = 70.0;
  static const airDrag = 0.15;
  static const ballRadius = 0.22;
  static const railPad = 0.04;
  static const physicsStep = 1.0 / 240;
  static const cupRestY = 0.18 + ballRadius + railPad;
  static const resultPostBottomClearance = 0.58;

  static double slopeYAt(double x) =>
      0.55 - (x - slopeLeft) / (slopeRight - slopeLeft) * (0.55 - 0.22);

  static List<MachineRail> buildCabinetRails() {
    final rails = <MachineRail>[
      // Cabinet walls and the fixed top cover.
      const MachineRail(leftWallX, 0.5, leftWallX, 9.58),
      const MachineRail(0.58, 9.58, 8.72, 9.58, restitution: 0.3, friction: 0.03),
      const MachineRail(9.55, 0.18, 9.55, 8.8),
      // Top-right launch arc: converts the vertical shot into a leftward
      // roll along the cover, like the rail loop of a real cabinet.
      const MachineRail(9.55, 8.8, 9.52, 9.01, restitution: 0.25, friction: 0.02),
      const MachineRail(9.52, 9.01, 9.44, 9.22, restitution: 0.25, friction: 0.02),
      const MachineRail(9.44, 9.22, 9.31, 9.39, restitution: 0.25, friction: 0.02),
      const MachineRail(9.31, 9.39, 9.14, 9.52, restitution: 0.25, friction: 0.02),
      const MachineRail(9.14, 9.52, 8.93, 9.58, restitution: 0.25, friction: 0.02),
      // Shooter-lane divider; open above 8.35 and below 1.05.
      const MachineRail(rightWallX, 1.05, rightWallX, 8.35, restitution: 0.4),
      // Inner guide funnelling balls off the arc into the playfield.
      const MachineRail(7.77, 8.35, 8.25, 8.58, restitution: 0.3, friction: 0.03),
      const MachineRail(8.25, 8.58, 8.55, 8.8, restitution: 0.3, friction: 0.03),
      const MachineRail(8.55, 8.8, 8.72, 8.95, restitution: 0.3, friction: 0.03),
      // Collection slope: gates drop onto it and it rolls balls back to the
      // shooter cup under gravity.
      const MachineRail(slopeLeft, 0.55, rightWallX, 0.185, restitution: 0.32),
      const MachineRail(
        rightWallX,
        0.18,
        9.55,
        0.18,
        restitution: 0.28,
        friction: 0.12,
      ),
    ];
    for (var i = 0; i <= resultSlotCount; i++) {
      final boundaryX =
          slopeLeft + i * (slopeRight - slopeLeft) / resultSlotCount;
      rails.add(MachineRail(
        boundaryX,
        slopeYAt(boundaryX) + resultPostBottomClearance,
        boundaryX,
        resultLampY - 0.18,
        restitution: 0.42,
      ));
    }
    return List.unmodifiable(rails);
  }
}

/// Pure launch and ball integration helper.
class MachinePhysics {
  const MachinePhysics({
    this.gravity = 70,
    this.airDrag = 0.15,
    this.fixedStep = 1 / 240,
  });

  static const defaultPull = 0.72;
  static const launchBaseVelocity = 32.0;
  static const launchEnergy = 40.0;
  static const shooterX = 9.22;
  static const cupRestY = 0.44;
  static const launchClearX = 8.6;

  final double gravity;
  final double airDrag;
  final double fixedStep;

  static double normalizedPull(double? pull) {
    if (pull == null || !pull.isFinite) return defaultPull;
    return pull.clamp(0.0, 1.0).toDouble();
  }

  static double launchVelocity(double? pull) {
    final strength = normalizedPull(pull);
    return launchBaseVelocity + strength * strength * launchEnergy;
  }

  void step(MachinePhysicsState state, double dt) {
    if (state.paused || state.disposed || !state.active) return;
    if (!dt.isFinite || dt <= 0) return;
    final h = math.min(dt, 0.05);
    state.elapsed += h;
    state.velocity = Offset(
      state.velocity.dx * (1 - airDrag * h),
      (state.velocity.dy - gravity * h) * (1 - airDrag * h),
    );
    state.position += state.velocity * h;

    if (state.position.dx < launchClearX) state.clearedShooterLane = true;
    if (!state.clearedShooterLane &&
        state.position.dy <= cupRestY &&
        state.elapsed > 0.6) {
      state.position = const Offset(shooterX, cupRestY);
      state.velocity = Offset.zero;
      state.launchFailed = true;
      state.active = false;
      return;
    }
    if (state.clearedShooterLane) {
      state.active = false;
    }
    if (state.elapsed > 18) {
      state.active = false;
    }
  }

  void pause(MachinePhysicsState state) => state.paused = true;

  void resume(MachinePhysicsState state) {
    if (!state.disposed) state.paused = false;
  }

  void dispose(MachinePhysicsState state) {
    state.disposed = true;
    state.active = false;
  }
}

@immutable
class MachinePhysicsSnapshot {
  const MachinePhysicsSnapshot({
    required this.position,
    required this.velocity,
    required this.elapsed,
    required this.launchFailed,
    required this.clearedShooterLane,
  });

  final Offset position;
  final Offset velocity;
  final double elapsed;
  final bool launchFailed;
  final bool clearedShooterLane;
}

class MachinePhysicsState {
  MachinePhysicsState._({
    required this.position,
    required this.velocity,
    required this.active,
  });

  factory MachinePhysicsState.resting() => MachinePhysicsState._(
        position:
            const Offset(MachinePhysics.shooterX, MachinePhysics.cupRestY),
        velocity: Offset.zero,
        active: true,
      );

  factory MachinePhysicsState.launch({double? pull}) => MachinePhysicsState._(
        position:
            const Offset(MachinePhysics.shooterX, MachinePhysics.cupRestY),
        velocity: () {
          final strength = MachinePhysics.normalizedPull(pull);
          final lateral = strength >= 0.4 ? -10 * strength : 0.0;
          return Offset(lateral, MachinePhysics.launchVelocity(strength));
        }(),
        active: true,
      );

  Offset position;
  Offset velocity;
  double elapsed = 0;
  bool active;
  bool paused = false;
  bool disposed = false;
  bool launchFailed = false;
  bool clearedShooterLane = false;

  MachinePhysicsSnapshot snapshot() {
    final values = <double>[
      position.dx,
      position.dy,
      velocity.dx,
      velocity.dy,
      elapsed,
    ];
    if (values.any((value) => !value.isFinite)) {
      throw const FormatException('Physics state contains non-finite values');
    }
    return MachinePhysicsSnapshot(
      position: position,
      velocity: velocity,
      elapsed: elapsed,
      launchFailed: launchFailed,
      clearedShooterLane: clearedShooterLane,
    );
  }
}

/// Immutable rail segment used by the cabinet integrator.
@immutable
class MachineRail {
  const MachineRail(
    this.x1,
    this.y1,
    this.x2,
    this.y2, {
    this.restitution = 0.45,
    this.friction = 0.05,
  });

  final double x1;
  final double y1;
  final double x2;
  final double y2;
  final double restitution;
  final double friction;
}

@immutable
class MachineRailCollision {
  const MachineRailCollision({
    required this.position,
    required this.velocity,
    required this.collided,
    required this.impactSpeed,
  });

  final Offset position;
  final Offset velocity;
  final bool collided;
  final double impactSpeed;

  static MachineRailCollision resolve({
    required Offset position,
    required Offset velocity,
    required MachineRail rail,
    double ballRadius = 0.22,
    double railPadding = 0.04,
    double rollingStep = 1 / 240,
  }) {
    final ex = rail.x2 - rail.x1;
    final ey = rail.y2 - rail.y1;
    final lengthSquared = ex * ex + ey * ey;
    var t = ((position.dx - rail.x1) * ex + (position.dy - rail.y1) * ey) /
        lengthSquared;
    t = t.clamp(0.0, 1.0).toDouble();
    final px = rail.x1 + ex * t;
    final py = rail.y1 + ey * t;
    var nx = position.dx - px;
    var ny = position.dy - py;
    final distance = math.sqrt(nx * nx + ny * ny);
    final contact = ballRadius + railPadding;
    if (distance >= contact || distance < 0.0001) {
      return MachineRailCollision(
        position: position,
        velocity: velocity,
        collided: false,
        impactSpeed: 0,
      );
    }
    nx /= distance;
    ny /= distance;
    final correctedPosition = Offset(px + nx * contact, py + ny * contact);
    final normalSpeed = velocity.dx * nx + velocity.dy * ny;
    if (normalSpeed >= 0) {
      return MachineRailCollision(
        position: correctedPosition,
        velocity: velocity,
        collided: true,
        impactSpeed: 0,
      );
    }
    final tangentX = -ny;
    final tangentY = nx;
    var tangentSpeed = velocity.dx * tangentX + velocity.dy * tangentY;
    final rolling = -normalSpeed < 1.0;
    var bouncedNormal = 0.0;
    if (rolling) {
      tangentSpeed *= 1 - rail.friction * 12 * rollingStep;
    } else {
      bouncedNormal = -normalSpeed * rail.restitution;
      tangentSpeed *= 1 - rail.friction;
    }
    return MachineRailCollision(
      position: correctedPosition,
      velocity: Offset(
        bouncedNormal * nx + tangentSpeed * tangentX,
        bouncedNormal * ny + tangentSpeed * tangentY,
      ),
      collided: true,
      impactSpeed: rolling ? 0 : -normalSpeed,
    );
  }
}
