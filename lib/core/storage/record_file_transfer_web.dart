import 'dart:async';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'record_file_transfer.dart';
import '../../l10n/gen/app_localizations.dart';

@JS('Blob')
extension type _JsBlob._(JSObject _) implements JSObject {
  external factory _JsBlob(JSArray<JSAny> parts, JSObject options);
}

@JS('URL')
extension type _JsUrl._(JSObject _) implements JSObject {
  external static String createObjectURL(_JsBlob blob);
  external static void revokeObjectURL(String url);
}

@JS('document')
external JSObject get _document;

@JS('FileReader')
extension type _JsFileReader._(JSObject _) implements JSObject {
  external factory _JsFileReader();
  external void readAsText(JSObject file, [String encoding]);
  external JSAny? get result;
}

Future<FileExportResult> exportJsonFileImpl({
  required String fileName,
  required String content,
  required AppLocalizations l10n,
}) async {
  try {
    final parts = <JSAny>[content.toJS].toJS;
    final opts = JSObject()..setProperty('type'.toJS, 'application/json;charset=utf-8'.toJS);
    final blob = _JsBlob(parts, opts);
    final url = _JsUrl.createObjectURL(blob);

    final anchor = _document.callMethod<JSObject>('createElement'.toJS, 'a'.toJS);
    anchor.setProperty('href'.toJS, url.toJS);
    anchor.setProperty('download'.toJS, fileName.toJS);
    anchor.callMethod<JSAny?>('click'.toJS);
    _JsUrl.revokeObjectURL(url);

    return FileExportResult(
      status: FileTransferStatus.success,
      message: l10n.recordsFileDownloadStarted,
    );
  } on Object catch (e) {
    return FileExportResult(
      status: FileTransferStatus.error,
      message: l10n.recordsFileBrowserExportFailed('$e'),
    );
  }
}

Future<FileImportResult> importJsonFileImpl({
  required AppLocalizations l10n,
}) async {
  try {
    final completer = Completer<FileImportResult>();
    final input = _document.callMethod<JSObject>('createElement'.toJS, 'input'.toJS);
    input.setProperty('type'.toJS, 'file'.toJS);
    input.setProperty('accept'.toJS, '.json,application/json,text/plain'.toJS);

    void finish(FileImportResult res) {
      if (!completer.isCompleted) completer.complete(res);
    }

    input.setProperty(
      'onchange'.toJS,
      (() {
        final files = input.getProperty<JSObject?>('files'.toJS);
        final length =
            (files?.getProperty<JSNumber?>('length'.toJS)?.toDartInt) ?? 0;
        if (files == null || length == 0) {
          finish(const FileImportResult(status: FileTransferStatus.cancelled));
          return;
        }
        final file = files.callMethod<JSObject?>('item'.toJS, 0.toJS);
        if (file == null) {
          finish(const FileImportResult(status: FileTransferStatus.cancelled));
          return;
        }
        final name = file.getProperty<JSString?>('name'.toJS)?.toDart;
        final reader = _JsFileReader();
        (reader as JSObject).setProperty(
          'onload'.toJS,
          (() {
            final text = (reader.result as JSString?)?.toDart;
            if (text == null) {
              finish(FileImportResult(
                status: FileTransferStatus.error,
                message: l10n.recordsFileBrowserReadFailed,
              ));
            } else {
              finish(FileImportResult(
                status: FileTransferStatus.success,
                content: text,
                fileName: name,
              ));
            }
          }).toJS,
        );
        (reader as JSObject).setProperty(
          'onerror'.toJS,
          (() {
            finish(FileImportResult(
              status: FileTransferStatus.error,
              message: l10n.recordsFileBrowserReadError,
            ));
          }).toJS,
        );
        reader.readAsText(file, 'utf-8');
      }).toJS,
    );

    input.setProperty(
      'oncancel'.toJS,
      (() {
        finish(const FileImportResult(status: FileTransferStatus.cancelled));
      }).toJS,
    );

    input.callMethod<JSAny?>('click'.toJS);
    return await completer.future;
  } on Object catch (e) {
    return FileImportResult(
      status: FileTransferStatus.error,
      message: l10n.recordsFileBrowserPickFailed('$e'),
    );
  }
}
