import {
  FlutterPlugin,
  FlutterPluginBinding
} from '@ohos/flutter_ohos/src/main/ets/embedding/engine/plugins/FlutterPlugin';
import MethodChannel, { MethodResult } from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodChannel';
import MethodCall from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodCall';
import { Log } from '@ohos/flutter_ohos';
import common from '@ohos.app.ability.common';
import picker from '@ohos.file.picker';
import fs from '@ohos.file.fs';
import util from '@ohos.util';

const TAG = 'RecordFilePlugin';
const CHANNEL = 'funme/record_files';
const MAX_IMPORT_BYTES = 10 * 1024 * 1024;

/**
 * Provides HarmonyOS system document picker export/import for game record JSON files.
 */
export default class RecordFilePlugin implements FlutterPlugin {
  private channel: MethodChannel | null = null;
  private abilityContext: common.UIAbilityContext | null = null;
  private busy = false;

  setContext(context: common.UIAbilityContext): void {
    this.abilityContext = context;
  }

  getUniqueClassName(): string {
    return TAG;
  }

  onAttachedToEngine(binding: FlutterPluginBinding): void {
    this.channel = new MethodChannel(binding.getBinaryMessenger(), CHANNEL);
    this.channel.setMethodCallHandler({
      onMethodCall: (call: MethodCall, result: MethodResult) => {
        switch (call.method) {
          case 'exportJson': {
            const fileName = (call.argument('fileName') as string | undefined) ?? 'funme_records.json';
            const content = call.argument('content') as string | undefined;
            if (content === undefined) {
              result.error('INVALID_ARGS', 'Missing JSON content', null);
              return;
            }
            this.exportJson(fileName, content, result);
            break;
          }
          case 'importJson':
            this.importJson(result);
            break;
          default:
            result.notImplemented();
        }
      }
    });
  }

  onDetachedFromEngine(_binding: FlutterPluginBinding): void {
    this.channel?.setMethodCallHandler(null);
    this.channel = null;
  }

  private async exportJson(fileName: string, content: string, result: MethodResult): Promise<void> {
    if (this.busy) {
      result.error('BUSY', 'Another file operation is in progress', null);
      return;
    }
    const ctx = this.abilityContext;
    if (ctx === null) {
      result.error('NO_CONTEXT', 'Ability context is unavailable', null);
      return;
    }
    this.busy = true;
    try {
      const documentPicker = new picker.DocumentViewPicker(ctx);
      const saveOptions = new picker.DocumentSaveOptions();
      saveOptions.newFileNames = [fileName];
      saveOptions.fileSuffixChoices = ['.json'];

      const uris = await documentPicker.save(saveOptions);
      if (!uris || uris.length === 0) {
        result.success(false);
        return;
      }

      const uri = uris[0];
      const file = fs.openSync(uri, fs.OpenMode.WRITE_ONLY | fs.OpenMode.TRUNC | fs.OpenMode.CREATE);
      try {
        const encoder = new util.TextEncoder();
        const encoded = encoder.encodeInto(content);
        fs.writeSync(file.fd, encoded.buffer);
      } finally {
        fs.closeSync(file);
      }
      result.success(true);
    } catch (err) {
      Log.e(TAG, 'exportJson failed: ' + JSON.stringify(err));
      result.error('WRITE_ERROR', 'Failed to export JSON file', JSON.stringify(err));
    } finally {
      this.busy = false;
    }
  }

  private async importJson(result: MethodResult): Promise<void> {
    if (this.busy) {
      result.error('BUSY', 'Another file operation is in progress', null);
      return;
    }
    const ctx = this.abilityContext;
    if (ctx === null) {
      result.error('NO_CONTEXT', 'Ability context is unavailable', null);
      return;
    }
    this.busy = true;
    try {
      const documentPicker = new picker.DocumentViewPicker(ctx);
      const selectOptions = new picker.DocumentSelectOptions();
      selectOptions.maxSelectNumber = 1;
      selectOptions.fileSuffixFilters = ['.json', '.txt'];

      const uris = await documentPicker.select(selectOptions);
      if (!uris || uris.length === 0) {
        result.success(null);
        return;
      }

      const uri = uris[0];
      const file = fs.openSync(uri, fs.OpenMode.READ_ONLY);
      const chunks: Uint8Array[] = [];
      let totalBytes = 0;
      try {
        const chunkSize = 8192;
        while (true) {
          const buf = new ArrayBuffer(chunkSize);
          const readLen = fs.readSync(file.fd, buf);
          if (readLen <= 0) {
            break;
          }
          totalBytes += readLen;
          if (totalBytes > MAX_IMPORT_BYTES) {
            result.error('FILE_TOO_LARGE', 'JSON file exceeds 10MB limit', null);
            return;
          }
          chunks.push(new Uint8Array(buf, 0, readLen));
        }
      } finally {
        fs.closeSync(file);
      }

      const merged = new Uint8Array(totalBytes);
      let offset = 0;
      for (const chunk of chunks) {
        merged.set(chunk, offset);
        offset += chunk.byteLength;
      }

      const decoder = util.TextDecoder.create('utf-8');
      const text = decoder.decodeToString(merged);
      const fileName = this.extractFileName(uri);

      const payload = new Map<string, Object>();
      payload.set('content', text);
      if (fileName.length > 0) {
        payload.set('fileName', fileName);
      }
      result.success(payload);
    } catch (err) {
      Log.e(TAG, 'importJson failed: ' + JSON.stringify(err));
      result.error('READ_ERROR', 'Failed to import JSON file', JSON.stringify(err));
    } finally {
      this.busy = false;
    }
  }

  private extractFileName(uri: string): string {
    const slash = uri.lastIndexOf('/');
    const raw = slash >= 0 ? uri.substring(slash + 1) : uri;
    try {
      return decodeURIComponent(raw);
    } catch (_) {
      return raw;
    }
  }
}
