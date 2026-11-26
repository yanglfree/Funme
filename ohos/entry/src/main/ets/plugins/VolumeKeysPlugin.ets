import {
  FlutterPlugin,
  FlutterPluginBinding
} from '@ohos/flutter_ohos/src/main/ets/embedding/engine/plugins/FlutterPlugin';
import MethodChannel, { MethodResult } from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodChannel';
import MethodCall from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodCall';
import audio from '@ohos.multimedia.audio';
import { Log } from '@ohos/flutter_ohos';

const TAG = 'VolumeKeysPlugin';
const CHANNEL = 'funme/volume_keys';

/**
 * Observes HarmonyOS system MEDIA volume changes so Flutter can display its
 * cartoon volume overlay while hardware volume keys continue adjusting the
 * real OS MEDIA stream (hidden off-screen via AVVolumePanel in Index.ets).
 */
export default class VolumeKeysPlugin implements FlutterPlugin {
  static readonly instance: VolumeKeysPlugin = new VolumeKeysPlugin();

  private channel: MethodChannel | null = null;
  private volumeManager: audio.AudioVolumeManager | null = null;
  private minMediaVolume: number = 0;
  private maxMediaVolume: number = 15;
  private active = false;
  private isForeground = true;
  private lastEmitMs = 0;
  private endStopTimer: number = -1;

  private readonly onVolumeChange = (event: audio.VolumeEvent): void => {
    if (event.volumeType !== audio.AudioVolumeType.MEDIA) {
      return;
    }
    this.clearEndStopTimer();
    this.lastEmitMs = Date.now();
    this.refreshMediaBounds();
    const fraction = this.normalize(event.volume);
    Log.i(TAG, `MEDIA volumeChange raw=${event.volume} fraction=${fraction.toFixed(3)} fg=${this.isForeground}`);
    this.emitSystemVolume(fraction, this.isForeground);
  };

  getUniqueClassName(): string {
    return TAG;
  }

  onAttachedToEngine(binding: FlutterPluginBinding): void {
    this.channel = new MethodChannel(binding.getBinaryMessenger(), CHANNEL);
    this.channel.setMethodCallHandler({
      onMethodCall: (call: MethodCall, result: MethodResult) => {
        switch (call.method) {
          case 'enable':
            result.success(this.enable());
            break;
          case 'disable':
            this.disable();
            result.success(true);
            break;
          default:
            result.notImplemented();
        }
      }
    });
  }

  onDetachedFromEngine(_binding: FlutterPluginBinding): void {
    this.disable();
    this.channel?.setMethodCallHandler(null);
    this.channel = null;
  }

  setForeground(foreground: boolean): void {
    this.isForeground = foreground;
    if (foreground && this.active) {
      const current = this.readMediaVolume();
      if (current != null) {
        this.emitSystemVolume(current, false);
      }
    }
  }

  /**
   * Fallback for hardware volume key presses at an end stop (0% or 100%),
   * where HarmonyOS may not emit a new volumeChange event. Never consumes keys.
   */
  onHardwareVolumeKey(isUp: boolean): void {
    if (!this.isForeground || !this.active) {
      return;
    }
    this.clearEndStopTimer();
    this.endStopTimer = setTimeout(() => {
      this.endStopTimer = -1;
      if (!this.isForeground || !this.active) {
        return;
      }
      if (Date.now() - this.lastEmitMs >= 40) {
        const current = this.readMediaVolume();
        const fraction = current ?? (isUp ? 1.0 : 0.0);
        this.lastEmitMs = Date.now();
        Log.i(TAG, `End-stop volume key dir=${isUp ? 'up' : 'down'} fraction=${fraction.toFixed(3)}`);
        this.emitSystemVolume(fraction, true, isUp ? 'up' : 'down');
      }
    }, 45);
  }

  private emitSystemVolume(fraction: number, showUi: boolean, direction?: string): void {
    const payload = new Map<string, Object>();
    payload.set('volume', fraction);
    payload.set('showUi', showUi);
    if (direction !== undefined) {
      payload.set('direction', direction);
    }
    this.channel?.invokeMethod('systemVolume', payload);
  }

  private clearEndStopTimer(): void {
    if (this.endStopTimer !== -1) {
      clearTimeout(this.endStopTimer);
      this.endStopTimer = -1;
    }
  }

  private enable(): number | null {
    const initial = this.readMediaVolume();
    if (this.active) {
      return initial;
    }
    try {
      const vm = this.volumeManager ?? audio.getAudioManager().getVolumeManager();
      this.volumeManager = vm;
      vm.on('volumeChange', this.onVolumeChange);
      this.active = true;
      Log.i(TAG, `Volume observer enabled, initial=${initial}`);
    } catch (e) {
      Log.e(TAG, 'Could not observe system volume changes: ' + JSON.stringify(e));
      this.disable();
    }
    return initial;
  }

  private disable(): void {
    this.clearEndStopTimer();
    try {
      if (this.active && this.volumeManager != null) {
        this.volumeManager.off('volumeChange', this.onVolumeChange);
      }
    } catch (e) {
      Log.e(TAG, 'Could not unsubscribe system volume changes: ' + JSON.stringify(e));
    }
    this.active = false;
  }

  private refreshMediaBounds(): audio.AudioVolumeGroupManager | null {
    try {
      const vm = this.volumeManager ?? audio.getAudioManager().getVolumeManager();
      this.volumeManager = vm;
      const group = vm.getVolumeGroupManagerSync(audio.DEFAULT_VOLUME_GROUP_ID);
      const min = group.getMinVolumeSync(audio.AudioVolumeType.MEDIA);
      const max = group.getMaxVolumeSync(audio.AudioVolumeType.MEDIA);
      if (max > min) {
        this.minMediaVolume = min;
        this.maxMediaVolume = max;
      }
      return group;
    } catch (e) {
      Log.e(TAG, 'Could not read MEDIA volume bounds: ' + JSON.stringify(e));
      return null;
    }
  }

  private readMediaVolume(): number | null {
    try {
      const group = this.refreshMediaBounds();
      if (group == null) {
        return null;
      }
      const current = group.getVolumeSync(audio.AudioVolumeType.MEDIA);
      return this.normalize(current);
    } catch (e) {
      Log.e(TAG, 'Could not read MEDIA volume: ' + JSON.stringify(e));
      return null;
    }
  }

  private normalize(raw: number): number {
    const span = this.maxMediaVolume - this.minMediaVolume;
    if (span <= 0) {
      return 1.0;
    }
    const ratio = (raw - this.minMediaVolume) / span;
    return Math.max(0, Math.min(1, ratio));
  }
}
