import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../storage/app_store.dart';
import 'sound_service.dart';

/// Bridges OS volume changes (on HarmonyOS via `AVVolumePanel` +
/// `AudioVolumeManager`) and in-app volume adjustments to [VolumeOverlay].
///
/// Hardware volume keys always drive the real OS media stream rather than being
/// swallowed, preventing dual-volume deadlocks where the overlay shows 100%
/// while OS media volume is 0.
class VolumeKeys extends ChangeNotifier {
  VolumeKeys._();

  static final VolumeKeys instance = VolumeKeys._();

  static const _channel = MethodChannel('funme/volume_keys');

  /// One step of the volume panel (ten notches).
  static const step = 0.1;

  /// Bumped on every change so the panel can pop up even when the volume is
  /// already at an end stop.
  final ValueNotifier<int> changes = ValueNotifier(0);

  double? _systemVolume;

  /// Latest normalized OS media volume (0–1) reported by the native side, or
  /// `null` on platforms where the OS controls volume directly.
  double? get systemVolume => _systemVolume;

  /// True when both SFX and BGM are switched off in the parent center.
  bool get isAudioSwitchedOff =>
      !AppStore.instance.soundOn && !AppStore.instance.musicOn;

  /// Effective normalized level (0–1) shown in [VolumeOverlay].
  double get displayVolume => isAudioSwitchedOff
      ? 0.0
      : ((_systemVolume ?? 1.0) * AppStore.instance.volume).clamp(0.0, 1.0);

  bool get _isForeground {
    final state = WidgetsBinding.instance.lifecycleState;
    return state == null || state == AppLifecycleState.resumed;
  }

  void install() {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'press') {
        nudge(call.arguments == 'up' ? step : -step);
      } else if (call.method == 'systemVolume') {
        _handleSystemVolume(call.arguments);
      }
      return null;
    });
    _channel.invokeMethod<Object?>('enable').then((initial) {
      if (initial is num && initial.isFinite) {
        _systemVolume = initial.toDouble().clamp(0.0, 1.0);
        notifyListeners();
      }
    }).catchError((Object error) {
      // No native side (iOS, Android, tests): the system keys keep working.
      debugPrint('VolumeKeys: not observing system volume: $error');
    });
  }

  void _handleSystemVolume(Object? arguments) {
    if (arguments is! Map) return;
    final raw = arguments['volume'];
    if (raw is! num || !raw.isFinite) return;
    final nextSys = raw.toDouble().clamp(0.0, 1.0);
    final prevSys = _systemVolume;
    final showUi = arguments['showUi'] != false;
    final direction = arguments['direction'];

    // Raising hardware volume recovers sound if in-app volume was left at 0.
    final store = AppStore.instance;
    final raised = (prevSys != null && nextSys > prevSys + 1e-4) ||
        (direction == 'up' && nextSys > 0.0);
    if (raised && store.volume <= 0.0) {
      store.volume = 1.0;
    }

    _systemVolume = nextSys;
    notifyListeners();
    if (showUi && _isForeground) {
      changes.value++;
      if (displayVolume > 0 && store.soundOn) {
        SoundService.instance.play(Sfx.tap, volume: 0.8);
      }
    }
  }

  /// Moves the app volume by [delta], snapped to the panel's notches.
  void nudge(double delta) {
    final store = AppStore.instance;
    final nextSteps = ((store.volume + delta) / step).round().clamp(0, 10);
    store.volume = nextSteps / 10.0;
    changes.value++;
    if (store.volume > 0 && store.soundOn) {
      SoundService.instance.play(Sfx.tap, volume: 0.8);
    }
  }

  @visibleForTesting
  void resetForTest() {
    _systemVolume = null;
  }
}
