import 'dart:io';

import 'package:foxy/feature/data_sync/model/dbc_export_table.dart';
import 'package:foxy/feature/data_sync/model/dbc_sync_progress.dart';
import 'package:foxy/feature/data_sync/repository/dbc_export_repository.dart';
import 'package:foxy/feature/data_sync/use_case/dbc_export_shared.dart';
import 'package:foxy/feature/data_sync/worker/dbc_sync_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/asset.dart';
import 'package:laconic_mysql/laconic_mysql.dart';

final class ExportDbcInput {
  final List<DbcDefinition> definitions;
  final String outputDirectory;
  final void Function(DbcSyncProgress progress)? onProgress;

  const ExportDbcInput({
    required this.definitions,
    required this.outputDirectory,
    this.onProgress,
  });
}

final class ExportDbcUseCase {
  final DbcExportRepository _repository;
  final DbcSyncUtil _dbcSyncUtil;
  final MysqlConfig Function()? _mysqlConfigProvider;

  ExportDbcUseCase({
    required this._repository,
    required this._dbcSyncUtil,
    this._mysqlConfigProvider,
  });

  bool get isRunning => _dbcSyncUtil.isRunning;

  Future<void> cancel() => _dbcSyncUtil.cancel();

  Future<DbcSyncResult> execute(ExportDbcInput input) async {
    final outputDirectory = input.outputDirectory.trim();
    if (outputDirectory.isEmpty) {
      throw ValidationException('select the DBC output directory first');
    }
    if (input.definitions.isEmpty) {
      throw ValidationException('select at least one DBC table to export');
    }
    if (_dbcSyncUtil.isRunning) {
      throw BusyException('another DBC task is already running');
    }
    final mysqlConfig =
        _mysqlConfigProvider?.call() ?? Database.instance.effectiveConfig;
    await DbcFileWriter.ensureWritableDirectory(outputDirectory);

    // Files are written into a temp directory first, then copied over:
    // nothing lands in the target before it is fully written, and the same
    // temp output is what a combined DBC+MPQ export reuses.
    final tempDir = await Directory.systemTemp.createTemp('foxy_dbc_export_');
    try {
      DbcSyncResult? result;
      await for (final progress in _dbcSyncUtil.export(
        definitions: List.unmodifiable(input.definitions),
        outputDirectory: tempDir.path,
        mysqlConfig: mysqlConfig,
      )) {
        input.onProgress?.call(progress);
        if (progress case DbcSyncResult()) {
          result = progress;
        }
      }

      final workerResult =
          result ??
          (throw StateError('DBC export task ended without a result'));
      input.onProgress?.call(
        DbcSyncStatus(
          operation: DbcSyncOperation.export,
          stage: DbcSyncStage.committing,
          message: '正在拷贝到 DBC 目录',
        ),
      );
      final copyErrors = await DbcFileWriter.copyDbcFiles(
        sourceDirectory: tempDir.path,
        targetDirectory: outputDirectory,
      );
      return DbcSyncResult(
        operation: DbcSyncOperation.export,
        completed: workerResult.completed,
        skipped: workerResult.skipped,
        errors: [
          ...workerResult.errors,
          ...copyErrors.map(
            (error) => DbcSyncError(
              fileName: error.fileName,
              stage: DbcSyncStage.committing,
              message: error.message,
            ),
          ),
        ],
        cancelled: workerResult.cancelled,
      );
    } finally {
      try {
        await tempDir.delete(recursive: true);
      } catch (_) {
        // A failed temp cleanup must not fail the export.
      }
    }
  }

  Future<List<DbcExportTable>> loadTables() =>
      DbcExportShared.loadDbcExportTables(_repository);
}
