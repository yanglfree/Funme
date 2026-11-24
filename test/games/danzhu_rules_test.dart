import 'package:flutter_test/flutter_test.dart';
import 'package:funme/games/danzhu/danzhu_audio.dart';
import 'package:funme/games/danzhu/danzhu_physics.dart';
import 'package:funme/games/danzhu/danzhu_rules.dart';

class _FakeChannel implements AudioChannel {
  bool played = false;
  bool stopped = false;
  bool disposed = false;
  double volume;

  _FakeChannel(this.volume);

  @override
  Future<void> dispose() async => disposed = true;

  @override
  Future<void> play() async => played = true;

  @override
  Future<void> setVolume(double volume) async => this.volume = volume;

  @override
  Future<void> stop() async => stopped = true;
}

class _FakeAudioBackend implements AudioBackend {
  final List<(String asset, double volume, bool loop, _FakeChannel channel)>
      opened = [];
  bool backendDisposed = false;

  @override
  Future<AudioChannel> open({
    required String asset,
    required double volume,
    required bool loop,
    AudioCompletion? onComplete,
  }) async {
    final channel = _FakeChannel(volume);
    opened.add((asset, volume, loop, channel));
    return channel;
  }

  @override
  Future<void> unlock() async {}

  @override
  Future<void> dispose() async => backendDisposed = true;
}

void main() {
  group('Danzhu pure rules', () {
    test('multiplierForRoll maps probability buckets accurately', () {
      expect(multiplierForRoll(double.nan), 2);
      expect(multiplierForRoll(0.0), 2);
      expect(multiplierForRoll(0.44), 2);
      expect(multiplierForRoll(0.45), 4);
      expect(multiplierForRoll(0.71), 4);
      expect(multiplierForRoll(0.72), 6);
      expect(multiplierForRoll(0.86), 6);
      expect(multiplierForRoll(0.87), 8);
      expect(multiplierForRoll(0.95), 8);
      expect(multiplierForRoll(0.96), 10);
      expect(multiplierForRoll(1.0), 10);
    });

    test('litGateIndices returns matching gate slots', () {
      expect(litGateIndices(2), [0, 2, 7, 10]);
      expect(litGateIndices(4), [1, 4, 9]);
      expect(litGateIndices(6), [3, 8]);
      expect(litGateIndices(8), [5]);
      expect(litGateIndices(10), [6]);
    });

    test('acceptedStake clamps by round cap and remaining beads', () {
      expect(acceptedStake(10, currentStake: 95, remainingBeads: 100), 4);
      expect(acceptedStake(10, currentStake: 0, remainingBeads: 3), 3);
      expect(acceptedStake(-1, currentStake: 0, remainingBeads: 50), 0);
    });

    test('settleReward and cardCountForReward compute payouts cleanly', () {
      expect(settleReward(lockedStake: 10, multiplier: 6, isLit: true), 60);
      expect(settleReward(lockedStake: 10, multiplier: 6, isLit: false), 0);
      expect(cardCountForReward(0), 0);
      expect(cardCountForReward(29), 0);
      expect(cardCountForReward(30), 1);
      expect(cardCountForReward(60), 2);
      expect(cardCountForReward(300), maxRewardCards);
    });

    test('danzhuStarsFor awards 0..3 stars on cumulative won beads', () {
      expect(danzhuStarsFor(0), 0);
      expect(danzhuStarsFor(29), 0);
      expect(danzhuStarsFor(30), 1);
      expect(danzhuStarsFor(120), 2);
      expect(danzhuStarsFor(300), 3);
    });

    test('gateIndexForBallX and gateCenterX align across all 11 slots', () {
      for (var i = 0; i < resultSlotCount; i++) {
        expect(gateIndexForBallX(gateCenterX(i)), i);
      }
      expect(gateIndexForBallX(-5), 0);
      expect(gateIndexForBallX(20), resultSlotCount - 1);
    });
  });

  group('Peg geometry & inventory & session', () {
    test('buildPegGeometry produces 42 pegs with staggered metal/rubber rows',
        () {
      final pegs = buildPegGeometry(
        const PegFieldMetrics(
          layoutLeft: DanzhuWorld.layoutLeft,
          leftWallX: DanzhuWorld.leftWallX,
          rightWallX: DanzhuWorld.rightWallX,
          ballRadius: DanzhuWorld.ballRadius,
          railPadding: DanzhuWorld.railPad,
        ),
      );
      expect(pegs.length, 42);
      expect(pegs.where((p) => p.material == PegMaterial.metal).length, 28);
      expect(pegs.where((p) => p.material == PegMaterial.rubber).length, 14);
      for (final peg in pegs) {
        expect(peg.x, greaterThan(DanzhuWorld.leftWallX));
        expect(peg.x, lessThan(DanzhuWorld.rightWallX));
      }
    });

    test('SessionBeadInventory supports withdraw, refund, uncapped credit', () {
      final inv = SessionBeadInventory.fresh();
      expect(inv.remaining, 500);
      expect(inv.canFundRound, isTrue);
      expect(inv.withdraw(15, roundCapacity: maxRoundStake), 15);
      expect(inv.remaining, 485);
      inv.refund(15);
      expect(inv.remaining, 500);
      inv.credit(120);
      expect(inv.remaining, 620);
      final low = SessionBeadInventory(remaining: 4);
      expect(low.canFundRound, isFalse);
    });

    test('DanzhuSessionData round-trips valid JSON and rejects invalid data',
        () {
      const data = DanzhuSessionData(
        remaining: 420,
        cumulativeCards: 3,
        totalWonBeads: 150,
        roundsPlayed: 4,
      );
      final decoded = DanzhuSessionData.tryFromJson(data.toJson());
      expect(decoded, isNotNull);
      expect(decoded!.remaining, 420);
      expect(decoded.cumulativeCards, 3);
      expect(decoded.totalWonBeads, 150);
      expect(decoded.roundsPlayed, 4);

      expect(DanzhuSessionData.tryFromJson(null), isNull);
      expect(
        DanzhuSessionData.tryFromJson({'r': 3, 'c': 0, 'w': 0, 'p': 1}),
        isNull,
      );
      expect(
        DanzhuSessionData.tryFromJson({'r': 'bad', 'c': 0, 'w': 0, 'p': 1}),
        isNull,
      );
    });
  });

  group('Physics & audio bridge', () {
    test('MachineRailCollision bounces downward ball off horizontal rail', () {
      const rail = MachineRail(0, 0, 10, 0, restitution: 0.5, friction: 0.0);
      final res = MachineRailCollision.resolve(
        position: const Offset(5, 0.2),
        velocity: const Offset(0, -10),
        rail: rail,
      );
      expect(res.collided, isTrue);
      expect(res.position.dy, closeTo(0.26, 1e-6));
      expect(res.velocity.dy, closeTo(5.0, 1e-6));
    });

    test('SoundEffects honors settings, suspend/resume, and disposes backend',
        () async {
      final backend = _FakeAudioBackend();
      final sfx = SoundEffects(backend: backend);
      sfx.syncSettings(
        soundEnabled: true,
        musicEnabled: true,
        volumeScale: 0.5,
      );
      sfx.startAttract();
      await Future<void>.delayed(Duration.zero);
      expect(backend.opened.length, 1);
      expect(backend.opened.first.$1, 'audio/danzhu/attract.wav');
      expect(backend.opened.first.$2, closeTo(0.07, 1e-6));
      expect(backend.opened.first.$3, isTrue);
      expect(backend.opened.first.$4.played, isTrue);

      sfx.syncSettings(
        soundEnabled: false,
        musicEnabled: false,
        volumeScale: 0.5,
      );
      await Future<void>.delayed(Duration.zero);
      expect(backend.opened.first.$4.stopped, isTrue);

      sfx.play(SoundCue.insert);
      await Future<void>.delayed(Duration.zero);
      expect(backend.opened.length, 1);

      await sfx.dispose();
      expect(backend.backendDisposed, isTrue);
    });
  });
}
