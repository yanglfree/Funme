import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:funme/core/audio/sound_service.dart';
import 'package:funme/core/storage/app_store.dart';
import 'package:funme/games/danzhu/danzhu_audio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeChannel implements AudioChannel {
  _FakeChannel(this.asset, this.initialVolume, this.loop, this.onComplete);

  final String asset;
  final double initialVolume;
  final bool loop;
  final AudioCompletion? onComplete;
  final List<double> volumes = [];
  int playCalls = 0;
  int stopCalls = 0;
  int disposeCalls = 0;

  @override
  Future<void> dispose() async {
    disposeCalls++;
  }

  @override
  Future<void> play() async {
    playCalls++;
  }

  @override
  Future<void> setVolume(double volume) async {
    volumes.add(volume);
  }

  @override
  Future<void> stop() async {
    stopCalls++;
  }
}

class _FakeBackend implements AudioBackend {
  final List<_FakeChannel> opened = [];
  Completer<void>? openGate;

  @override
  Future<void> dispose() async {}

  @override
  Future<AudioChannel> open({
    required String asset,
    required double volume,
    required bool loop,
    AudioCompletion? onComplete,
  }) async {
    if (openGate != null) {
      await openGate!.future;
    }
    final ch = _FakeChannel(asset, volume, loop, onComplete);
    opened.add(ch);
    return ch;
  }

  @override
  Future<void> unlock() async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Danzhu SoundEffects volume control', () {
    test('syncSettings updates active one-shot channels and stops on zero',
        () async {
      final backend = _FakeBackend();
      final sfx = SoundEffects(backend: backend);

      sfx.play(SoundCue.win, volume: 0.5);
      await Future<void>.delayed(Duration.zero);
      expect(backend.opened, hasLength(1));
      final winChannel = backend.opened.single;
      expect(winChannel.volumes, [closeTo(0.5, 1e-9)]);
      expect(winChannel.playCalls, 1);

      sfx.syncSettings(
        soundEnabled: true,
        musicEnabled: true,
        volumeScale: 0.4,
      );
      await Future<void>.delayed(Duration.zero);
      expect(winChannel.volumes.last, closeTo(0.2, 1e-9));

      sfx.syncSettings(
        soundEnabled: true,
        musicEnabled: true,
        volumeScale: 0.0,
      );
      await Future<void>.delayed(Duration.zero);
      expect(winChannel.stopCalls, 1);
      expect(winChannel.disposeCalls, 1);
    });

    test('attract loop stops at volume 0 and resumes with latest volume',
        () async {
      final backend = _FakeBackend();
      final sfx = SoundEffects(backend: backend);

      backend.openGate = Completer<void>();
      sfx.startAttract();
      // Volume changes while attract open() is still pending.
      sfx.syncSettings(
        soundEnabled: true,
        musicEnabled: true,
        volumeScale: 0.5,
      );
      backend.openGate!.complete();
      backend.openGate = null;
      await Future<void>.delayed(Duration.zero);

      expect(backend.opened, hasLength(1));
      final attract1 = backend.opened.single;
      expect(attract1.volumes.last, closeTo(0.07, 1e-9));
      expect(attract1.playCalls, 1);

      // Mute via volumeScale = 0 -> stops attract.
      sfx.syncSettings(
        soundEnabled: true,
        musicEnabled: true,
        volumeScale: 0.0,
      );
      await Future<void>.delayed(Duration.zero);
      expect(attract1.disposeCalls, 1);

      // Raise volume above 0 -> restarts attract automatically.
      sfx.syncSettings(
        soundEnabled: true,
        musicEnabled: true,
        volumeScale: 0.5,
      );
      await Future<void>.delayed(Duration.zero);
      expect(backend.opened, hasLength(2));
      expect(backend.opened.last.volumes.last, closeTo(0.07, 1e-9));
    });
  });

  group('SoundService audioplayers IPC ordering and reuse', () {
    const channel = MethodChannel('xyz.luan/audioplayers');
    const globalChannel = MethodChannel('xyz.luan/audioplayers.global');
    final calls = <MethodCall>[];

    /// The cue loads asynchronously; wait for the IPC instead of assuming a
    /// fixed delay is enough on a loaded machine.
    Future<void> waitForCalls(bool Function() done) async {
      final deadline = DateTime.now().add(const Duration(seconds: 2));
      while (!done() && DateTime.now().isBefore(deadline)) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
    }

    setUp(() async {
      calls.clear();
      SharedPreferences.setMockInitialValues({});
      await AppStore.load();
      await SoundService.instance.resetForTest();

      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(globalChannel, (call) async => 1);
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        if (call.method == 'setSourceUrl') {
          final playerId =
              (call.arguments as Map<Object?, Object?>)['playerId'] as String;
          // Emit prepared event on the player's event channel.
          const codec = StandardMethodCodec();
          await messenger.handlePlatformMessage(
            'xyz.luan/audioplayers/events/$playerId',
            codec.encodeSuccessEnvelope(
              <String, Object?>{'event': 'audio.onPrepared', 'value': true},
            ),
            (_) {},
          );
        }
        return 1;
      });
      // Mock path_provider & rootBundle asset loading via AudioCache temp dir.
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'),
        (call) async => '/tmp',
      );
    });

    tearDown(() async {
      await SoundService.instance.resetForTest();
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, null);
      messenger.setMockMethodCallHandler(globalChannel, null);
      messenger.setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'),
        null,
      );
    });

    test('sets source BEFORE volume and reuses loaded cue slot', () async {
      AppStore.instance.musicOn = false;
      AppStore.instance.volume = 0.5;
      await SoundService.instance.init();
      calls.clear();

      SoundService.instance.play(Sfx.tap, volume: 0.8);
      await waitForCalls(() => calls.any((c) => c.method == 'resume'));

      final methods = calls.map((c) => c.method).toList();
      final sourceIdx = methods.indexOf('setSourceUrl');
      final volIdx = methods.indexOf('setVolume');
      final resumeIdx = methods.indexOf('resume');
      expect(sourceIdx, isNonNegative);
      expect(volIdx, greaterThan(sourceIdx));
      expect(resumeIdx, greaterThan(volIdx));
      expect(
        (calls[volIdx].arguments as Map<Object?, Object?>)['volume'],
        closeTo(0.4, 1e-9),
      );

      // Playing the same cue again after completion reuses the slot without
      // calling setSourceUrl again.
      final playerId =
          (calls[sourceIdx].arguments as Map<Object?, Object?>)['playerId']
              as String;
      await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .handlePlatformMessage(
        'xyz.luan/audioplayers/events/$playerId',
        const StandardMethodCodec().encodeSuccessEnvelope(
          <String, Object?>{'event': 'audio.onComplete'},
        ),
        (_) {},
      );
      await Future<void>.delayed(Duration.zero);

      calls.clear();
      AppStore.instance.volume = 0.25;
      SoundService.instance.play(Sfx.tap, volume: 0.8);
      await waitForCalls(() => calls.any((c) => c.method == 'resume'));

      final replayMethods = calls.map((c) => c.method).toList();
      expect(replayMethods, isNot(contains('setSourceUrl')));
      expect(replayMethods, containsAllInOrder(['seek', 'setVolume', 'resume']));
      final replayVolCall = calls.firstWhere((c) => c.method == 'setVolume');
      expect(
        (replayVolCall.arguments as Map<Object?, Object?>)['volume'],
        closeTo(0.2, 1e-9),
      );
    });
  });
}
