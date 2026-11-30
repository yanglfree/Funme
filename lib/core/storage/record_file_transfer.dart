import 'package:flutter/foundation.dart';

import '../../l10n/gen/app_localizations.dart';

import 'record_file_transfer_native.dart'
    if (dart.library.js_interop) 'record_file_transfer_web.dart' as platform;

enum FileTransferStatus {
  success,
  cancelled,
  unsupported,
  error,
}

@immutable
class FileExportResult {
  const FileExportResult({
    required this.status,
    this.message,
  });

  final FileTransferStatus status;
  final String? message;
}

@immutable
class FileImportResult {
  const FileImportResult({
    required this.status,
    this.content,
    this.fileName,
    this.message,
  });

  final FileTransferStatus status;
  final String? content;
  final String? fileName;
  final String? message;
}

/// Cross-platform `.json` file export/import bridge backed by native document
/// pickers on iOS, Android and HarmonyOS, and browser file APIs on Web.
abstract final class RecordFileTransfer {
  static Future<FileExportResult> exportJsonFile({
    required String fileName,
    required String content,
    required AppLocalizations l10n,
  }) =>
      platform.exportJsonFileImpl(
          fileName: fileName, content: content, l10n: l10n);

  static Future<FileImportResult> importJsonFile({
    required AppLocalizations l10n,
  }) =>
      platform.importJsonFileImpl(l10n: l10n);

  /// Builds a clean timestamped `.json` filename such as
  /// `funme_records_snake_20261129.json`.
  static String defaultFileName({String? gameId, DateTime? now}) {
    final t = now ?? DateTime.now();
    final stamp = '${t.year.toString().padLeft(4, '0')}'
        '${t.month.toString().padLeft(2, '0')}'
        '${t.day.toString().padLeft(2, '0')}';
    final scope = (gameId == null || gameId.isEmpty) ? 'all' : gameId;
    return 'funme_records_${scope}_$stamp.json';
  }
}
