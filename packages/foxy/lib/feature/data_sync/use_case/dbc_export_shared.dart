import 'package:foxy/feature/data_sync/model/dbc_export_table.dart';
import 'package:foxy/feature/data_sync/model/dbc_sync_progress.dart';
import 'package:foxy/feature/data_sync/repository/dbc_export_repository.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/asset.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Shared helpers for the standalone and combined DBC export use cases.
abstract final class DbcExportShared {
  /// Tables counted per batch in [loadDbcExportTables]. Each table costs one
  /// COUNT round-trip.
  static const int countBatchSize = 8;

  /// Worker counts refer to temporary files. Report only committed files.
  static Future<DbcSyncResult> commitDbcFiles({
    required DbcSyncResult workerResult,
    required String sourceDirectory,
    required String targetDirectory,
    required bool Function() isCancelled,
    required void Function(DbcSyncProgress)? onProgress,
  }) async {
    var completed = 0;
    final errors = [...workerResult.errors];
    if (!workerResult.cancelled &&
        !isCancelled() &&
        workerResult.completed > 0) {
      onProgress?.call(
        DbcSyncStatus(
          operation: DbcSyncOperation.export,
          stage: DbcSyncStage.committing,
          statusText: FoxyMsg.metadataDbcExportSharedCopyingToDbcDirectory,
          message: FoxyTexts.chinese.resolve(
            FoxyMsg.metadataDbcExportSharedCopyingToDbcDirectory,
          ),
        ),
      );
      final copy = await DbcFileWriter.copyDbcFiles(
        sourceDirectory: sourceDirectory,
        targetDirectory: targetDirectory,
        isCancelled: isCancelled,
      );
      completed = copy.copied;
      for (final error in copy.errors) {
        errors.add(
          DbcSyncError(
            fileName: error.fileName,
            stage: DbcSyncStage.committing,
            message: error.message,
          ),
        );
      }
    }
    return DbcSyncResult(
      operation: DbcSyncOperation.export,
      completed: completed,
      skipped: workerResult.skipped,
      errors: errors,
      warnings: workerResult.warnings,
      cancelled: workerResult.cancelled || isCancelled(),
    );
  }

  /// Loads the row-count view of every DBC table for the export-selection
  /// dialog. Shared by the standalone, combined and MPQ export use cases.
  ///
  /// Counts run in bounded batches; each table's success or failure is kept
  /// per row, so a failing table only disables itself.
  static Future<List<DbcExportTable>> loadDbcExportTables(
    DbcExportRepository repository,
  ) async {
    final definitions = DbcDefinitions.all;
    final tables = <DbcExportTable>[];
    for (var start = 0; start < definitions.length; start += countBatchSize) {
      final end = start + countBatchSize;
      final batch = definitions.sublist(
        start,
        end < definitions.length ? end : definitions.length,
      );
      tables.addAll(
        await Future.wait(
          batch.map((definition) async {
            try {
              final count = await repository.countRows(definition.tableName);
              return DbcExportTable(definition: definition, recordCount: count);
            } catch (error) {
              return DbcExportTable(definition: definition, countError: error);
            }
          }),
        ),
      );
    }
    tables.sort(
      (left, right) =>
          left.definition.fileName.compareTo(right.definition.fileName),
    );
    return tables;
  }
}
