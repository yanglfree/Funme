
import common from '@ohos.app.ability.common';
import { AVVolumePanel } from '@kit.AudioKit';
import { FlutterPage } from '@ohos/flutter_ohos'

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
        .width(0)
        .height(0)
    }
    .width('100%')
    .height('100%')
  }

  onBackPress(): boolean {
    this.context.eventHub.emit(EVENT_BACK_PRESS)
    return true
  }
}