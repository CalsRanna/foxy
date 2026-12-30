import 'package:foxy_i18n/foxy_i18n.dart';

class DbcSyncCount extends DbcSyncProgress {
  final DbcSyncOperation operation;
  final String fileName;
  final FoxyMessage? label;
  final int completedFiles;
  final int totalFiles;
  final int processedRows;
  final int? totalRows;

  const DbcSyncCount({
    required this.operation,
    required this.fileName,
    this.label,
    required this.completedFiles,
    required this.totalFiles,
    this.processedRows = 0,
    this.totalRows,
  });
}

class DbcSyncError {
  final String? tableName;
  final String? fileName;
  final DbcSyncStage stage;
  final String? _plainMessage;
  final FoxyMessage? failure;

  const DbcSyncError({
    this.tableName,
    this.fileName,
    required this.stage,
    required String message,
  }) : _plainMessage = message,
       failure = null;

  const DbcSyncError.localized({
    this.tableName,
    this.fileName,
    required this.stage,
    required FoxyMessage this.failure,
  }) : _plainMessage = null;

  String get message => _plainMessage ?? failure!.key;

  String messageFor(FoxyTexts texts) =>
      failure == null ? _plainMessage! : texts.resolve(failure!);

  @override
  String toString() {
    final source = fileName ?? tableName;
    return source == null ? message : '$source: $message';
  }
}

enum DbcSyncOperation { import, export }

sealed class DbcSyncProgress {
  const DbcSyncProgress();
}

class DbcSyncResult extends DbcSyncProgress {
  final DbcSyncOperation operation;
  final int completed;
  final int skipped;
  final List<DbcSyncError> errors;
  final List<DbcSyncWarning> warnings;
  final bool cancelled;

  const DbcSyncResult({
    required this.operation,
    required this.completed,
    required this.skipped,
    required this.errors,
    this.warnings = const [],
    this.cancelled = false,
  });

  bool get success => !cancelled && errors.isEmpty;
}

enum DbcSyncStage {
  preparing,
  scanning,
  reading,
  writing,
  validating,
  committing,
}

class DbcSyncStatus extends DbcSyncProgress {
  final DbcSyncOperation operation;
  final DbcSyncStage stage;
  final String? fileName;
  final FoxyMessage statusText;

  const DbcSyncStatus({
    required this.statusText,
    required this.operation,
    required this.stage,
    this.fileName,
  });
}

/// Non-fatal DBC sync note (e.g. exported tables missing row-order data).
///
/// Unlike [DbcSyncError], a warning does not make [DbcSyncResult.success]
/// false — the export itself completed, but the user may want to re-import
/// the DBC to restore original row order.
class DbcSyncWarning {
  final String? tableName;
  final String? fileName;
  final FoxyMessage warningText;

  const DbcSyncWarning({
    required this.warningText,
    this.tableName,
    this.fileName,
  });

  @override
  String toString() => warningText.toString();
}

class DbcTableCheckResult {
  final String tableName;
  final DbcTableState state;
  final String? message;
  final FoxyMessage? failure;

  const DbcTableCheckResult({
    required this.tableName,
    required this.state,
    this.message,
    this.failure,
  });
}

enum DbcTableState { missing, empty, ready, incompatible, error }
