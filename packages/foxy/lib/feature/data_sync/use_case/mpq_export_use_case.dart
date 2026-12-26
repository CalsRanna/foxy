import 'dart:io';

import 'package:foxy/feature/data_sync/model/dbc_export_table.dart';
import 'package:foxy/feature/data_sync/model/dbc_sync_progress.dart';
import 'package:foxy/feature/data_sync/repository/dbc_export_repository.dart';
import 'package:foxy/feature/data_sync/use_case/dbc_export_shared.dart';
import 'package:foxy/feature/data_sync/worker/dbc_sync_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/asset.dart';
import 'package:laconic_mysql/laconic_mysql.dart';
import 'package:path/path.dart' as p;

final class MpqExportInput {
  final List<DbcDefinition> definitions;
  final String mpqFilePath;
  final void Function(DbcSyncProgress progress)? onProgress;

  const MpqExportInput({
    required this.definitions,
    required this.mpqFilePath,
    this.onProgress,
  });
}

/// Exports selected DBC tables as a WoW patch MPQ (default file name
/// `patch-zhCN-5.mpq`) into the client's MPQ directory.
///
/// Table statistics for the picker come from [loadTables]; the actual work
/// runs on a dedicated isolate via [DbcSyncUtil.exportMpq], using the active
/// MySQL connection parameters from [Database.effectiveConfig].
class MpqExportUseCase {
  late final DbcExportRepository _repository;
  late final DbcSyncUtil _dbcSyncUtil;
  late final MysqlConfig Function()? _mysqlConfigProvider;

  MpqExportUseCase({
    required this._repository,
    required this._dbcSyncUtil,
    this._mysqlConfigProvider,
  });

  /// For test subclasses that stub [execute]/[loadTables] and never touch
  /// the injected fields (late-final fields stay uninitialized until read).
  MpqExportUseCase.protected();

  bool get isRunning => _dbcSyncUtil.isRunning;

  Future<void> cancel() => _dbcSyncUtil.cancel();

  Future<DbcSyncResult> execute(MpqExportInput input) async {
    final mpqFilePath = input.mpqFilePath.trim();
    if (mpqFilePath.isEmpty) {
      throw ValidationException('select the MPQ output path first');
    }
    if (!mpqFilePath.toLowerCase().endsWith('.mpq')) {
      throw ValidationException('the MPQ file name must end with .mpq');
    }
    final outputDirectory = p.dirname(mpqFilePath);
    if (outputDirectory.isEmpty || !await Directory(outputDirectory).exists()) {
      throw ValidationException('the MPQ output directory does not exist');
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

    DbcSyncResult? result;
    await for (final progress in _dbcSyncUtil.exportMpq(
      definitions: List.unmodifiable(input.definitions),
      mpqFilePath: mpqFilePath,
      mysqlConfig: mysqlConfig,
    )) {
      input.onProgress?.call(progress);
      if (progress case DbcSyncResult()) {
        result = progress;
      }
    }
    return result ??
        (throw StateError('MPQ export task ended without a result'));
  }

  Future<List<DbcExportTable>> loadTables() =>
      DbcExportShared.loadDbcExportTables(_repository);
}
