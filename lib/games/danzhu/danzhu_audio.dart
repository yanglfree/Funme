import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

enum SoundCue {
  insert,
  attract,
  multiplierReveal,
  leverTension,
  launch,
  impact,
  win,
  loss,
  payoutBead,
  payoutCard,
  voiceWelcome,
  voiceReady,
  voiceWin,
  voiceLoss,
  voiceEmpty,
}

typedef AudioCompletion = void Function();

abstract interface class AudioChannel {
  Future<void> play();
  Future<void> stop();
  Future<void> setVolume(double volume);
  Future<void> dispose();
}

abstract interface class AudioBackend {
  Future<AudioChannel> open({
    required String asset,
    required double volume,
    required bool loop,
    AudioCompletion? onComplete,
  });

  Future<void> unlock() async {}

  Future<void> dispose() async {}
}

/// Bridges Danzhu audio cues to [audioplayers], recycling one-shot players
/// and disposing pooled players when the game page exits.
class FunmeDanzhuAudioBackend implements AudioBackend {
  static const _maxPooledPlayers = 6;

  final List<AudioPlayer> _idlePlayers = <AudioPlayer>[];
  bool _disposed = false;

  @override
  Future<void> unlock() async {}

  @override
  Future<AudioChannel> open({
    required String asset,
    required double volume,
    required bool loop,
    AudioCompletion? onComplete,
  }) async {
    if (_disposed) return _NoopAudioChannel();
    try {
      final pooled = !loop && _idlePlayers.isNotEmpty;
      final player = pooled ? _idlePlayers.removeLast() : AudioPlayer();
      await player.setReleaseMode(loop ? ReleaseMode.loop : ReleaseMode.stop);
      final subscription = onComplete == null
          ? null
          : player.onPlayerComplete.listen((_) => onComplete());
      return _AudioplayersChannel(
        player,
        AssetSource(asset),
        volume,
        subscription,
        recycle: loop ? null : _recycle,
      );
    } catch (error) {
      debugPrint('DanzhuAudioBackend: open $asset failed: $error');
      return _NoopAudioChannel();
    }
  }

  Future<void> _recycle(AudioPlayer player) async {
    if (_disposed || _idlePlayers.length >= _maxPooledPlayers) {
      try {
        await player.dispose();
      } catch (error) {
        debugPrint('DanzhuAudioBackend: dispose failed: $error');
      }
      return;
    }
    _idlePlayers.add(player);
  }

  @override
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    final players = _idlePlayers.toList();
    _idlePlayers.clear();
    for (final player in players) {
      try {
        await player.dispose();
      } catch (error) {
        debugPrint('DanzhuAudioBackend: pool dispose failed: $error');
      }
    }
  }
}

class _NoopAudioChannel implements AudioChannel {
  @override
  Future<void> dispose() async {}

  @override
  Future<void> play() async {}

  @override
  Future<void> setVolume(double volume) async {}

  @override
  Future<void> stop() async {}
}

class _AudioplayersChannel implements AudioChannel {
  _AudioplayersChannel(
    this._player,
    this._source,
    this._volume,
    this._subscription, {
    Future<void> Function(AudioPlayer)? recycle,
  }) : _recycle = recycle;

  final AudioPlayer _player;
  final AssetSource _source;
  double _volume;
  final StreamSubscription<void>? _subscription;
  final Future<void> Function(AudioPlayer)? _recycle;
  bool _disposed = false;

  @override
  Future<void> play() async {
    if (_disposed) return;
    try {
      await _player.play(_source, volume: _volume.clamp(0.0, 1.0));
    } catch (error) {
      debugPrint('DanzhuAudioBackend: play failed: $error');
    }
  }

  @override
  Future<void> stop() async {
    if (_disposed) return;
    try {
      await _player.stop();
    } catch (error) {
      debugPrint('DanzhuAudioBackend: stop failed: $error');
    }
  }

  @override
  Future<void> setVolume(double volume) async {
    if (_disposed) return;
    _volume = volume.clamp(0.0, 1.0);
    try {
      await _player.setVolume(_volume);
    } catch (error) {
      debugPrint('DanzhuAudioBackend: setVolume failed: $error');
    }
  }

  @override
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    await _subscription?.cancel();
    final recycle = _recycle;
    if (recycle == null) {
      try {
        await _player.dispose();
      } catch (error) {
        debugPrint('DanzhuAudioBackend: dispose failed: $error');
      }
      return;
    }
    try {
      await _player.stop();
    } catch (error) {
      debugPrint('DanzhuAudioBackend: stop before recycle failed: $error');
    }
    await recycle(_player);
  }
}

/// Manages Danzhu's 15 sound and voice cues plus its attract loop, honoring
/// Funme's global sound/music toggles and master volume.
class SoundEffects {
  static const _assets = <SoundCue, String>{
    SoundCue.insert: 'audio/danzhu/insert.wav',
    SoundCue.attract: 'audio/danzhu/attract.wav',
    SoundCue.multiplierReveal: 'audio/danzhu/multiplier-reveal.wav',
    SoundCue.leverTension: 'audio/danzhu/lever-tension.wav',
    SoundCue.launch: 'audio/danzhu/launch.wav',
    SoundCue.impact: 'audio/danzhu/impact.wav',
    SoundCue.win: 'audio/danzhu/win.wav',
    SoundCue.loss: 'audio/danzhu/loss.wav',
    SoundCue.payoutBead: 'audio/danzhu/payout-bead.wav',
    SoundCue.payoutCard: 'audio/danzhu/payout-card.wav',
    SoundCue.voiceWelcome: 'audio/danzhu/voice-welcome.wav',
    SoundCue.voiceReady: 'audio/danzhu/voice-ready.wav',
    SoundCue.voiceWin: 'audio/danzhu/voice-win.wav',
    SoundCue.voiceLoss: 'audio/danzhu/voice-loss.wav',
    SoundCue.voiceEmpty: 'audio/danzhu/voice-empty.wav',
  };

  static const double _attractBaseVolume = 0.14;

  SoundEffects({AudioBackend? backend, this.requiresWebUnlock = false})
      : _backend = backend ?? FunmeDanzhuAudioBackend();

  final AudioBackend _backend;
  final bool requiresWebUnlock;
  final Set<AudioChannel> _activePlayers = {};
  AudioChannel? _attractPlayer;
  bool _attractOpening = false;
  bool _muted = false;
  bool _soundEnabled = true;
  bool _musicEnabled = true;
  double _volumeScale = 1.0;
  bool _attractRequested = false;
  bool _suspended = false;
  bool _webAudioUnlocked = false;
  int _generation = 0;
  Future<void>? _disposeFuture;

  bool get muted => _muted;
  bool get soundEnabled => _soundEnabled;
  bool get musicEnabled => _musicEnabled;
  double get volumeScale => _volumeScale;
  bool get suspended => _suspended;
  bool get webAudioUnlocked => _webAudioUnlocked;
  bool get attractRequested => _attractRequested;

  set muted(bool value) {
    if (_muted == value) return;
    _muted = value;
    if (value) {
      _generation++;
      unawaited(_stopAttractPlayback());
      for (final player in _activePlayers.toList()) {
        unawaited(_disposePlayer(player));
      }
    } else if (_attractRequested && _musicEnabled && !_suspended) {
      unawaited(_startAttractPlayback());
    }
  }

  /// Syncs Funme [AppStore] sound/music/volume preferences into this player.
  void syncSettings({
    required bool soundEnabled,
    required bool musicEnabled,
    required double volumeScale,
  }) {
    final nextVolume = volumeScale.isFinite
        ? volumeScale.clamp(0.0, 1.0).toDouble()
        : 1.0;
    final wasSoundEnabled = _soundEnabled;
    final wasMusicEnabled = _musicEnabled;
    _soundEnabled = soundEnabled;
    _musicEnabled = musicEnabled;
    _volumeScale = nextVolume;

    if (wasSoundEnabled && !soundEnabled) {
      _generation++;
      for (final player in _activePlayers.toList()) {
        unawaited(_disposePlayer(player));
      }
    }

    if (wasMusicEnabled && !musicEnabled) {
      _generation++;
      unawaited(_stopAttractPlayback());
    } else if (!musicEnabled) {
      unawaited(_stopAttractPlayback());
    } else if (_attractRequested &&
        !_muted &&
        !_suspended &&
        (!requiresWebUnlock || _webAudioUnlocked)) {
      if (_attractPlayer != null) {
        unawaited(
          _attractPlayer!.setVolume(
            (_attractBaseVolume * _volumeScale).clamp(0.0, 1.0),
          ),
        );
      } else {
        unawaited(_startAttractPlayback());
      }
    }
  }

  void play(SoundCue cue, {double volume = 0.18}) {
    if (_muted ||
        !_soundEnabled ||
        _suspended ||
        (requiresWebUnlock && !_webAudioUnlocked)) {
      return;
    }
    final scaled = (volume * _volumeScale).clamp(0.0, 1.0);
    if (scaled <= 0) return;
    unawaited(_play(_assets[cue]!, scaled));
  }

  void startAttract() {
    _attractRequested = true;
    if (!_muted &&
        _musicEnabled &&
        !_suspended &&
        (!requiresWebUnlock || _webAudioUnlocked)) {
      unawaited(_startAttractPlayback());
    }
  }

  void stopAttract() {
    _attractRequested = false;
    _generation++;
    unawaited(_stopAttractPlayback());
  }

  Future<void> unlockWebAudio() async {
    if (_disposeFuture != null) return;
    _webAudioUnlocked = true;
    await _backend.unlock();
    if (_attractRequested && !_muted && _musicEnabled && !_suspended) {
      await _startAttractPlayback();
    }
  }

  Future<void> _startAttractPlayback() async {
    if (_attractPlayer != null ||
        _attractOpening ||
        _muted ||
        !_musicEnabled ||
        _suspended ||
        !_attractRequested ||
        (requiresWebUnlock && !_webAudioUnlocked)) {
      return;
    }
    final generation = ++_generation;
    _attractOpening = true;
    AudioChannel? player;
    var opened = false;
    try {
      player = await _backend.open(
        asset: _assets[SoundCue.attract]!,
        volume: (_attractBaseVolume * _volumeScale).clamp(0.0, 1.0),
        loop: true,
      );
      opened = true;
      if (generation != _generation ||
          !_attractRequested ||
          _muted ||
          !_musicEnabled ||
          _suspended ||
          _disposeFuture != null) {
        await player.dispose();
        return;
      }
      _attractPlayer = player;
      await player.play();
    } catch (error, stackTrace) {
      debugPrint('Attract audio playback failed: $error\n$stackTrace');
      if (opened) await player?.dispose();
    } finally {
      _attractOpening = false;
    }
  }

  Future<void> _stopAttractPlayback() async {
    final player = _attractPlayer;
    _attractPlayer = null;
    if (player == null) return;
    await player.stop();
    await player.dispose();
  }

  Future<void> _play(String asset, double volume) async {
    if (_disposeFuture != null) return;
    final generation = _generation;
    AudioChannel? player;
    var opened = false;
    try {
      player = await _backend.open(
        asset: asset,
        volume: volume,
        loop: false,
        onComplete: () {
          if (player != null) unawaited(_disposePlayer(player));
        },
      );
      opened = true;
      if (generation != _generation ||
          _disposeFuture != null ||
          _muted ||
          !_soundEnabled ||
          _suspended) {
        await player.dispose();
        return;
      }
      _activePlayers.add(player);
      await player.play();
    } catch (error, stackTrace) {
      debugPrint('Audio playback failed for $asset: $error\n$stackTrace');
      if (opened && player != null) await _disposePlayer(player);
    }
  }

  Future<void> _disposePlayer(AudioChannel player) async {
    if (!_activePlayers.remove(player)) return;
    await player.stop();
    await player.dispose();
  }

  void suspend() {
    if (_suspended) return;
    _suspended = true;
    _generation++;
    unawaited(_stopAttractPlayback());
    for (final player in _activePlayers.toList()) {
      unawaited(_disposePlayer(player));
    }
  }

  void resume() {
    if (!_suspended) return;
    _suspended = false;
    if (_attractRequested &&
        !_muted &&
        _musicEnabled &&
        (!requiresWebUnlock || _webAudioUnlocked)) {
      unawaited(_startAttractPlayback());
    }
  }

  Future<void> dispose() {
    return _disposeFuture ??= _disposeAll();
  }

  Future<void> _disposeAll() async {
    _suspended = true;
    _attractRequested = false;
    _generation++;
    await _stopAttractPlayback();
    await Future.wait(_activePlayers.toList().map(_disposePlayer));
    await _backend.dispose();
  }
}
