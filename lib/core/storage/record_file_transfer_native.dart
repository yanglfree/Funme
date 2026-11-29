import 'package:flutter/services.dart';

import 'record_file_transfer.dart';

const _channel = MethodChannel('funme/record_files');

Future<FileExportResult> exportJsonFileImpl({
  required String fileName,
  required String content,
}) async {
  try {
    final saved = await _channel.invokeMethod<bool>('exportJson', {
      'fileName': fileName,
      'content': content,
    });
    if (saved == true) {
      return const FileExportResult(
        status: FileTransferStatus.success,
        message: '已保存 JSON 文件',
      );
    }
    return const FileExportResult(status: FileTransferStatus.cancelled);
  } on MissingPluginException {
    return const FileExportResult(
      status: FileTransferStatus.unsupported,
      message: '当前平台暂不支持系统文件导出，请使用复制 JSON',
    );
  } on PlatformException catch (e) {
    return FileExportResult(
      status: FileTransferStatus.error,
      message: e.message ?? '导出文件失败',
    );
  }
}

Future<FileImportResult> importJsonFileImpl() async {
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
    return const FileImportResult(
      status: FileTransferStatus.error,
      message: '读取 JSON 文件内容失败',
    );
  } on MissingPluginException {
    return const FileImportResult(
      status: FileTransferStatus.unsupported,
      message: '当前平台暂不支持系统文件选择，请使用粘贴 JSON',
    );
  } on PlatformException catch (e) {
    return FileImportResult(
      status: FileTransferStatus.error,
      message: e.message ?? '导入文件失败',
    );
  }
}
