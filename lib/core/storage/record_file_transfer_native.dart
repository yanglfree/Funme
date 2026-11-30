import 'package:flutter/services.dart';

import 'record_file_transfer.dart';
import '../../l10n/gen/app_localizations.dart';

const _channel = MethodChannel('funme/record_files');

Future<FileExportResult> exportJsonFileImpl({
  required String fileName,
  required String content,
  required AppLocalizations l10n,
}) async {
  try {
    final saved = await _channel.invokeMethod<bool>('exportJson', {
      'fileName': fileName,
      'content': content,
    });
    if (saved == true) {
      return FileExportResult(
        status: FileTransferStatus.success,
        message: l10n.recordsFileSaved,
      );
    }
    return const FileExportResult(status: FileTransferStatus.cancelled);
  } on MissingPluginException {
    return FileExportResult(
      status: FileTransferStatus.unsupported,
      message: l10n.recordsFileExportUnsupported,
    );
  } on PlatformException catch (e) {
    return FileExportResult(
      status: FileTransferStatus.error,
      message: e.message ?? l10n.recordsFileExportFailed,
    );
  }
}

Future<FileImportResult> importJsonFileImpl({
  required AppLocalizations l10n,
}) async {
  try {
    final raw = await _channel.invokeMethod<Object?>('importJson');
    if (raw == null) {
      return const FileImportResult(status: FileTransferStatus.cancelled);
    }
    if (raw is Map) {
      final content = raw['content'];
      final fileName = raw['fileName'];
      if (content is String) {
        return FileImportResult(
          status: FileTransferStatus.success,
          content: content,
          fileName: fileName is String ? fileName : null,
        );
      }
    } else if (raw is String) {
      return FileImportResult(
        status: FileTransferStatus.success,
        content: raw,
      );
    }
    return FileImportResult(
      status: FileTransferStatus.error,
      message: l10n.recordsFileReadFailed,
    );
  } on MissingPluginException {
    return FileImportResult(
      status: FileTransferStatus.unsupported,
      message: l10n.recordsFileImportUnsupported,
    );
  } on PlatformException catch (e) {
    return FileImportResult(
      status: FileTransferStatus.error,
      message: e.message ?? l10n.recordsFileImportFailed,
    );
  }
}
