import { FlutterAbility, FlutterEngine } from '@ohos/flutter_ohos';
import { GeneratedPluginRegistrant } from '../plugins/GeneratedPluginRegistrant';
import VolumeKeysPlugin from '../plugins/VolumeKeysPlugin';

export default class EntryAbility extends FlutterAbility {
  private readonly volumeKeysPlugin = VolumeKeysPlugin.instance;

  configureFlutterEngine(flutterEngine: FlutterEngine) {
    super.configureFlutterEngine(flutterEngine)
    GeneratedPluginRegistrant.registerWith(flutterEngine)
    flutterEngine.getPlugins()?.add(this.volumeKeysPlugin)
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
