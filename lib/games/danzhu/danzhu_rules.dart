import 'dart:math' as math;

/// Pure business contracts, geometry, inventory and session model for the
/// pinball arcade game. Intentionally has zero Flutter imports so it stays
/// deterministic and unit-testable.
const int initialBeadCount = 500;
const int maxRoundStake = 99;
const int minimumStake = 5;
const int maxRewardCards = 5;

const List<int> resultGateMultipliers = <int>[
  2,
  4,
  2,
  6,
  4,
  8,
  10,
  2,
  6,
  4,
  2,
];

/// Selects a multiplier using strictly decreasing buckets:
/// 2x (45%), 4x (27%), 6x (15%), 8x (9%), 10x (4%).
int multiplierForRoll(double roll) {
  if (roll.isNaN || roll <= 0) return 2;
  if (roll.isInfinite || roll >= 1) return 10;
  if (roll < 0.45) return 2;
  if (roll < 0.72) return 4;
  if (roll < 0.87) return 6;
  if (roll < 0.96) return 8;
  return 10;
}

List<int> litGateIndices(int multiplier) {
  return <int>[
    for (var index = 0; index < resultGateMultipliers.length; index++)
      if (resultGateMultipliers[index] == multiplier) index,
  ];
}

/// Returns the number of beads that can be locked into this round.
int acceptedStake(
  int requested, {
  required int currentStake,
  required int remainingBeads,
}) {
  if (requested <= 0 || currentStake < 0 || remainingBeads <= 0) return 0;
  final capacity = maxRoundStake - currentStake;
  if (capacity <= 0) return 0;
  var accepted = requested;
  if (accepted > capacity) accepted = capacity;
  if (accepted > remainingBeads) accepted = remainingBeads;
  return accepted;
}

int settleReward({
  required int lockedStake,
  required int multiplier,
  required bool isLit,
}) {
  if (!isLit || lockedStake <= 0 || multiplier <= 0) return 0;
  return lockedStake * multiplier;
}

int cardCountForReward(int reward) {
  if (reward <= 0) return 0;
  final cards = reward ~/ 30;
  return cards > maxRewardCards ? maxRewardCards : cards;
}

/// Maps cumulative won beads to Funme's 0–3 star rating.
int danzhuStarsFor(int totalWonBeads) {
  if (totalWonBeads >= 300) return 3;
  if (totalWonBeads >= 120) return 2;
  if (totalWonBeads >= 30) return 1;
  return 0;
}

// ---- Result slots ---------------------------------------------------------

const resultMultipliers = resultGateMultipliers;
const resultSlotCount = 11;
const resultBoardLeft = 0.62;
const resultLauncherLeft = 8.63;

int gateIndexForBallX(double ballX) {
  final normalized =
      ((ballX - resultBoardLeft) / (resultLauncherLeft - resultBoardLeft))
          .clamp(0.0, 0.999999)
          .toDouble();
  return (normalized * resultSlotCount).floor();
}

double gateCenterX(int index) =>
    resultBoardLeft +
    (index + 0.5) * (resultLauncherLeft - resultBoardLeft) / resultSlotCount;

// ---- Peg geometry ---------------------------------------------------------

enum PegMaterial { metal, rubber }

enum PegEdge { left, right }

class PegMaterialProfile {
  const PegMaterialProfile({
    required this.scale,
    required this.baseCollisionRadius,
    required this.baseShadowRadius,
    required this.baseFillRadius,
    required this.baseCoreRadius,
    required this.baseSleeveRadius,
    required this.baseSleeveStrokeWidth,
    required this.restitution,
    required this.tangentialFriction,
  });

  final double scale;
  final double baseCollisionRadius;
  final double baseShadowRadius;
  final double baseFillRadius;
  final double baseCoreRadius;
  final double baseSleeveRadius;
  final double baseSleeveStrokeWidth;
  final double restitution;
  final double tangentialFriction;

  double get collisionRadius => baseCollisionRadius * scale;
  double get shadowRadius => baseShadowRadius * scale;
  double get fillRadius => baseFillRadius * scale;
  double get coreRadius => baseCoreRadius * scale;
  double get sleeveRadius => baseSleeveRadius * scale;
  double get sleeveStrokeWidth => baseSleeveStrokeWidth * scale;
}

const metalPegProfile = PegMaterialProfile(
  scale: 0.5,
  baseCollisionRadius: 0.15,
  baseShadowRadius: 7,
  baseFillRadius: 0,
  baseCoreRadius: 6,
  baseSleeveRadius: 0,
  baseSleeveStrokeWidth: 0,
  restitution: 0.68,
  tangentialFriction: 0.08,
);

const rubberPegProfile = PegMaterialProfile(
  scale: 1,
  baseCollisionRadius: 0.22,
  baseShadowRadius: 0,
  baseFillRadius: 8,
  baseCoreRadius: 6,
  baseSleeveRadius: 10,
  baseSleeveStrokeWidth: 3,
  restitution: 0.58,
  tangentialFriction: 0.12,
);

extension PegMaterialProfileLookup on PegMaterial {
  PegMaterialProfile get profile => switch (this) {
        PegMaterial.metal => metalPegProfile,
        PegMaterial.rubber => rubberPegProfile,
      };
}

class PegGeometry {
  const PegGeometry({
    required this.rowIndex,
    required this.x,
    required this.y,
    required this.material,
    required this.isWallAdjacent,
  });

  final int rowIndex;
  final double x;
  final double y;
  final PegMaterial material;
  final bool isWallAdjacent;

  PegMaterialProfile get profile => material.profile;
  double get scale => profile.scale;
  double get collisionRadius => profile.collisionRadius;
  double get shadowRadius => profile.shadowRadius;
  double get fillRadius => profile.fillRadius;
  double get coreRadius => profile.coreRadius;
  double get sleeveRadius => material == PegMaterial.rubber && isWallAdjacent
      ? 9
      : profile.sleeveRadius;
  double get sleeveStrokeWidth =>
      material == PegMaterial.rubber && isWallAdjacent
          ? 1
          : profile.sleeveStrokeWidth;
  double get restitution => profile.restitution;
  double get tangentialFriction => profile.tangentialFriction;
}

class PegFieldMetrics {
  const PegFieldMetrics({
    required this.layoutLeft,
    required this.leftWallX,
    required this.rightWallX,
    required this.ballRadius,
    required this.railPadding,
    this.antiWedgeOverlap = 0.45,
  });

  final double layoutLeft;
  final double leftWallX;
  final double rightWallX;
  final double ballRadius;
  final double railPadding;
  final double antiWedgeOverlap;
}

const pegRowCounts = [7, 7, 7, 7, 7, 7];
const pegRowY = [3.25, 4.2, 5.15, 6.1, 7.05, 8.0];

List<PegGeometry> buildPegGeometry(PegFieldMetrics metrics) {
  final result = <PegGeometry>[];
  for (var rowIndex = 0; rowIndex < pegRowCounts.length; rowIndex++) {
    final count = pegRowCounts[rowIndex];
    final material = rowIndex < 4 ? PegMaterial.metal : PegMaterial.rubber;
    final profile = material.profile;
    final wallExclusion = metrics.ballRadius + metrics.railPadding;
    final pegContact = metrics.ballRadius + profile.collisionRadius;
    final edgeDistance = wallExclusion + pegContact - metrics.antiWedgeOverlap;

    final positions = material == PegMaterial.rubber
        ? _rubberRow(rowIndex, count, metrics, edgeDistance)
        : _metalRow(rowIndex, count, metrics, edgeDistance);
    for (final position in positions) {
      final wallGap = math.min(
              position.x - metrics.leftWallX, metrics.rightWallX - position.x) -
          profile.collisionRadius;
      result.add(PegGeometry(
        rowIndex: rowIndex,
        x: position.x,
        y: position.y,
        material: material,
        isWallAdjacent: wallGap < 0.2,
      ));
    }
  }
  return List.unmodifiable(result);
}

List<({double x, double y})> _metalRow(
  int rowIndex,
  int count,
  PegFieldMetrics metrics,
  double edgeDistance,
) {
  final leftEdge = metrics.leftWallX + edgeDistance;
  final rightEdge = metrics.rightWallX - edgeDistance;
  final spacing = (rightEdge - leftEdge) / (count - 0.5);
  final phase = rowIndex.isOdd ? spacing / 2 : 0.0;
  return [
    for (var column = 0; column < count; column++)
      (x: leftEdge + phase + spacing * column, y: pegRowY[rowIndex]),
  ];
}

List<({double x, double y})> _rubberRow(
  int rowIndex,
  int count,
  PegFieldMetrics metrics,
  double edgeDistance,
) {
  final leftEdge = metrics.leftWallX + edgeDistance;
  final rightEdge = metrics.rightWallX - edgeDistance;
  final spacing = (rightEdge - leftEdge) / (count - 1);
  final y = pegRowY[rowIndex];
  if (rowIndex.isEven) {
    return [
      for (var column = 0; column < count; column++)
        (x: leftEdge + spacing * column, y: y),
    ];
  }
  return [
    (x: leftEdge, y: y + spacing / 2),
    for (var column = 0; column < count - 1; column++)
      (x: leftEdge + spacing * (column + 0.5), y: y),
  ];
}

// ---- Session inventory & persistence -------------------------------------

class SessionBeadInventory {
  SessionBeadInventory({required this.remaining});

  SessionBeadInventory.fresh() : remaining = initialBeads;

  static const int initialBeads = initialBeadCount;

  int remaining;

  bool get isExhausted => remaining == 0;

  /// Whether the reserve still holds enough beads to fund a fresh round.
  bool get canFundRound => remaining >= minimumStake;

  /// A round always needs the full [minimumStake].
  bool canStartRound(int stake) => stake >= minimumStake;

  int withdraw(int requested, {required int roundCapacity}) {
    if (requested <= 0 || roundCapacity <= 0 || isExhausted) return 0;
    final accepted = requested.clamp(0, roundCapacity).clamp(0, remaining);
    remaining -= accepted;
    return accepted;
  }

  /// Returns staked beads to the reserve before the multiplier is locked.
  void refund(int amount) {
    if (amount <= 0) return;
    remaining += amount;
  }

  /// Pays winnings into the reserve so they can be staked again.
  void credit(int amount) {
    if (amount <= 0) return;
    remaining += amount;
  }
}

/// Serializable session snapshot saved by [AppStore.saveSession].
class DanzhuSessionData {
  const DanzhuSessionData({
    required this.remaining,
    required this.cumulativeCards,
    required this.totalWonBeads,
    required this.roundsPlayed,
  });

  final int remaining;
  final int cumulativeCards;
  final int totalWonBeads;
  final int roundsPlayed;

  bool get isPlayable => remaining >= minimumStake;

  Map<String, dynamic> toJson() => {
        'r': remaining,
        'c': cumulativeCards,
        'w': totalWonBeads,
        'p': roundsPlayed,
      };

  static DanzhuSessionData? tryFromJson(Map<String, dynamic>? json) {
    if (json == null) return null;
    final remaining = json['r'];
    final cards = json['c'];
    final won = json['w'];
    final plays = json['p'];
    if (remaining is! int ||
        cards is! int ||
        won is! int ||
        plays is! int) {
      return null;
    }
    if (remaining < minimumStake || cards < 0 || won < 0 || plays < 0) {
      return null;
    }
    return DanzhuSessionData(
      remaining: remaining,
      cumulativeCards: cards,
      totalWonBeads: won,
      roundsPlayed: plays,
    );
  }
}
