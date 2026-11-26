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
  private channel: MethodChannel | null = null;
  private volumeManager: audio.AudioVolumeManager | null = null;
  private minMediaVolume: number = 0;
  private maxMediaVolume: number = 15;
  private active = false;

  private readonly onVolumeChange = (event: audio.VolumeEvent): void => {
    if (event.volumeType !== audio.AudioVolumeType.MEDIA) {
      return;
    }
    this.refreshMediaBounds();
    const fraction = this.normalize(event.volume);
    const payload = new Map<string, Object>();
    payload.set('volume', fraction);
    payload.set('showUi', Boolean(event.updateUi));
    this.channel?.invokeMethod('systemVolume', payload);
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
    } catch (e) {
      Log.e(TAG, 'Could not observe system volume changes: ' + JSON.stringify(e));
      this.disable();
    }
    return initial;
  }

  private disable(): void {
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
