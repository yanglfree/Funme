import common from '@ohos.app.ability.common';
import { AVVolumePanel } from '@kit.AudioKit';
import { KeyCode } from '@kit.InputKit';
import { FlutterPage } from '@ohos/flutter_ohos'
import VolumeKeysPlugin from '../plugins/VolumeKeysPlugin';

let storage = LocalStorage.getShared()
const EVENT_BACK_PRESS = 'EVENT_BACK_PRESS'

@Entry(storage)
@Component
struct Index {
  private context = getContext(this) as common.UIAbilityContext
  @LocalStorageLink('viewId') viewId: string = "";

  build() {
    Stack() {
      Column() {
        FlutterPage({ viewId: this.viewId })
      }
      .width('100%')
      .height('100%')

      // Keep the system volume HUD off-screen so hardware volume keys adjust
      // the real OS MEDIA stream while Flutter renders Funme's own volume bar.
      AVVolumePanel({
        volumeParameter: {
          position: { x: -1000, y: -1000 }
        }
      })
        .width(1)
        .height(1)
        .hitTestBehavior(HitTestMode.None)
    }
    .width('100%')
    .height('100%')
    .onKeyPreIme((event: KeyEvent): boolean => {
      if (event.type === KeyType.Down &&
        (event.keyCode === KeyCode.KEYCODE_VOLUME_UP || event.keyCode === KeyCode.KEYCODE_VOLUME_DOWN)) {
        VolumeKeysPlugin.instance.onHardwareVolumeKey(event.keyCode === KeyCode.KEYCODE_VOLUME_UP);
      }
      return false;
    })
  }

  onBackPress(): boolean {
    this.context.eventHub.emit(EVENT_BACK_PRESS)
    return true
  }
}
