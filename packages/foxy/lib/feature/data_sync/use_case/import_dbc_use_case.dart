import 'dart:io';

import 'package:foxy/feature/data_sync/model/dbc_sync_progress.dart';
import 'package:foxy/feature/data_sync/worker/dbc_sync_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic_mysql/laconic_mysql.dart';

final class ImportDbcInput {
  final String directory;
  final void Function(DbcSyncProgress progress)? onProgress;

  const ImportDbcInput({required this.directory, this.onProgress});
}

final class ImportDbcUseCase {
  static const _cancelledResult = DbcSyncResult(
    operation: DbcSyncOperation.import,
    completed: 0,
    skipped: 0,
    errors: [],
    cancelled: true,
  );
  final ConfigUtil _configUtil;

  final DbcSyncUtil _dbcSyncUtil;
  final MysqlConfig Function()? _mysqlConfigProvider;
  final void Function()? _onTablesChanged;
  var _cancelGeneration = 0;

  var _executing = false;

  ImportDbcUseCase({
    required this._configUtil,
    required this._dbcSyncUtil,
    this._mysqlConfigProvider,
    this._onTablesChanged,
  });

  bool get isRunning => _executing || _dbcSyncUtil.isRunning;

  Future<void> cancel() async {
    _cancelGeneration++;
    await _dbcSyncUtil.cancel();
  }

  Future<List<DbcTableCheckResult>> checkTables() {
    return _dbcSyncUtil.checkTables();
  }

  Future<DbcSyncResult> execute(ImportDbcInput input) async {
    if (_executing || _dbcSyncUtil.isRunning) {
      throw BusyException('another DBC task is already running');
    }

    final directory = input.directory.trim();
    if (directory.isEmpty) {
      throw ValidationException('select the DBC file directory first');
    }
    if (!await Directory(directory).exists()) {
      throw ValidationException('DBC directory does not exist: $directory');
    }

    final mysqlConfig =
        _mysqlConfigProvider?.call() ?? Database.instance.effectiveConfig;
    final cancelGeneration = _cancelGeneration;
    _executing = true;
    try {
      await _configUtil.update({'dbc_dir': directory});
      if (cancelGeneration != _cancelGeneration) {
        return _cancelledResult;
      }

      DbcSyncResult? result;
      await for (final progress in _dbcSyncUtil.import(
        directory: directory,
        mysqlConfig: mysqlConfig,
      )) {
        input.onProgress?.call(progress);
        if (progress case DbcSyncResult()) {
          result = progress;
          // Each file commits separately, even if a later file fails.
          if (progress.completed > 0) _onTablesChanged?.call();
        }
      }
      return result ??
          (throw StateError('DBC import task ended without a result'));
    } finally {
      _executing = false;
    }
  }
}
