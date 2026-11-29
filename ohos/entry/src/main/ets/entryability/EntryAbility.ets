import { FlutterAbility, FlutterEngine } from '@ohos/flutter_ohos';
import { GeneratedPluginRegistrant } from '../plugins/GeneratedPluginRegistrant';
import RecordFilePlugin from '../plugins/RecordFilePlugin';
import VolumeKeysPlugin from '../plugins/VolumeKeysPlugin';

export default class EntryAbility extends FlutterAbility {
  private readonly volumeKeysPlugin = VolumeKeysPlugin.instance;
  private readonly recordFilePlugin = new RecordFilePlugin();

  configureFlutterEngine(flutterEngine: FlutterEngine) {
    super.configureFlutterEngine(flutterEngine)
    GeneratedPluginRegistrant.registerWith(flutterEngine)
    this.recordFilePlugin.setContext(this.context)
    flutterEngine.getPlugins()?.add(this.volumeKeysPlugin)
    flutterEngine.getPlugins()?.add(this.recordFilePlugin)
  }

  onForeground(): void {
    super.onForeground();
    this.volumeKeysPlugin.setForeground(true);
  }

  onBackground(): void {
    super.onBackground();
    this.volumeKeysPlugin.setForeground(false);
  }
}
