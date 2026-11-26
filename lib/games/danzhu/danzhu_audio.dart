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

class _PooledEntry {
  _PooledEntry(this.player, this.loadedAsset);

  final AudioPlayer player;
  String? loadedAsset;
}

/// Bridges Danzhu audio cues to [audioplayers], recycling one-shot players
/// with asset affinity and capping concurrent native players for ohos limits.
class FunmeDanzhuAudioBackend implements AudioBackend {
  static const _maxPooledPlayers = 4;

  final List<_PooledEntry> _idlePlayers = <_PooledEntry>[];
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
      _PooledEntry? entry;
      if (!loop && _idlePlayers.isNotEmpty) {
        final matchIndex =
            _idlePlayers.indexWhere((e) => e.loadedAsset == asset);
        entry = matchIndex >= 0
            ? _idlePlayers.removeAt(matchIndex)
            : _idlePlayers.removeLast();
      }
      final player = entry?.player ?? AudioPlayer();
      final preparedAsset = entry?.loadedAsset;
      if (entry == null) {
        await player.setReleaseMode(loop ? ReleaseMode.loop : ReleaseMode.stop);
      }
      final subscription = onComplete == null
          ? null
          : player.onPlayerComplete.listen((_) => onComplete());
      return _AudioplayersChannel(
        player,
        AssetSource(asset),
        asset,
        preparedAsset == asset,
        volume,
        subscription,
        recycle: loop ? null : _recycle,
      );
    } catch (error) {
      debugPrint('DanzhuAudioBackend: open $asset failed: $error');
      return _NoopAudioChannel();
    }
  }

  Future<void> _recycle(_PooledEntry entry) async {
    if (_disposed || _idlePlayers.length >= _maxPooledPlayers) {
      try {
        await entry.player.dispose();
      } catch (error) {
        debugPrint('DanzhuAudioBackend: dispose failed: $error');
      }
      return;
    }
    _idlePlayers.add(entry);
  }

  @override
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    final entries = _idlePlayers.toList();
    _idlePlayers.clear();
    for (final entry in entries) {
      try {
        await entry.player.dispose();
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
    this._asset,
    this._sourcePrepared,
    this._volume,
    this._subscription, {
    Future<void> Function(_PooledEntry)? recycle,
  }) : _recycle = recycle;

  final AudioPlayer _player;
  final AssetSource _source;
  final String _asset;
  bool _sourcePrepared;
  double _volume;
  final StreamSubscription<void>? _subscription;
  final Future<void> Function(_PooledEntry)? _recycle;
  bool _disposed = false;

  @override
  Future<void> play() async {
    if (_disposed) return;
    try {
      if (!_sourcePrepared) {
        // Set source BEFORE setVolume so ohos AVPlayer reset() does not wipe
        // the requested volume back to 1.0.
        await _player.setSource(_source);
        _sourcePrepared = true;
      } else {
        await _player.seek(Duration.zero);
      }
      await _player.setVolume(_volume.clamp(0.0, 1.0));
      await _player.resume();
    } catch (error) {
      _sourcePrepared = false;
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
    await recycle(_PooledEntry(_player, _sourcePrepared ? _asset : null));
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
  static const int _maxActivePlayers = 4;

  SoundEffects({AudioBackend? backend, this.requiresWebUnlock = false})
      : _backend = backend ?? FunmeDanzhuAudioBackend();

  final AudioBackend _backend;
  final bool requiresWebUnlock;
  final Set<AudioChannel> _activePlayers = {};
  final Map<AudioChannel, double> _activeBaseVolumes = {};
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
    } else if (_attractRequested &&
        _musicEnabled &&
        !_suspended &&
        _volumeScale > 0) {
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

    if ((wasSoundEnabled && !soundEnabled) || !soundEnabled || nextVolume <= 0) {
      _generation++;
      for (final player in _activePlayers.toList()) {
        unawaited(_disposePlayer(player));
      }
    } else {
      for (final entry in _activeBaseVolumes.entries.toList()) {
        unawaited(
          entry.key.setVolume((entry.value * _volumeScale).clamp(0.0, 1.0)),
        );
      }
    }

    if ((wasMusicEnabled && !musicEnabled) || !musicEnabled || nextVolume <= 0) {
      _generation++;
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
      } else if (!_attractOpening) {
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
    if (_activePlayers.length >= _maxActivePlayers) {
      final oldest = _activePlayers.first;
      unawaited(_disposePlayer(oldest));
    }
    unawaited(_play(_assets[cue]!, volume, scaled));
  }

  void startAttract() {
    _attractRequested = true;
    if (!_muted &&
        _musicEnabled &&
        !_suspended &&
        _volumeScale > 0 &&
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
    if (_attractRequested &&
        !_muted &&
        _musicEnabled &&
        !_suspended &&
        _volumeScale > 0) {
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
        _volumeScale <= 0 ||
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
          _volumeScale <= 0 ||
          _disposeFuture != null) {
        await player.dispose();
        return;
      }
      _attractPlayer = player;
      await player.setVolume((_attractBaseVolume * _volumeScale).clamp(0.0, 1.0));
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

  Future<void> _play(String asset, double baseVolume, double volume) async {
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
          _suspended ||
          _volumeScale <= 0) {
        await player.dispose();
        return;
      }
      _activePlayers.add(player);
      _activeBaseVolumes[player] = baseVolume;
      await player.setVolume((baseVolume * _volumeScale).clamp(0.0, 1.0));
      await player.play();
    } catch (error, stackTrace) {
      debugPrint('Audio playback failed for $asset: $error\n$stackTrace');
      if (opened && player != null) await _disposePlayer(player);
    }
  }

  Future<void> _disposePlayer(AudioChannel player) async {
    _activeBaseVolumes.remove(player);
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
        _volumeScale > 0 &&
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
