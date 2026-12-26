import 'package:foxy/feature/data_sync/model/dbc_sync_progress.dart';
import 'package:foxy_game/asset.dart';

/// Failure-summary formatting for the DBC/icon workflows.
abstract final class DbcSyncSummary {
  static String dbcSyncFailureSummary(DbcSyncResult result, String operation) {
    return '$operation结束，部分文件失败（成功 ${result.completed}，跳过 ${result.skipped}）：\n'
        '${_errorDetails(result)}';
  }

  /// Failure summary for the icon-extraction workflow (its result-type
  /// fields differ, so implemented separately).
  static String iconExtractionFailureSummary(GameIconExtractResult result) {
    final top = result.errors.take(5).join('\n');
    final suffix = result.errors.length > 5
        ? '\n等 ${result.errors.length} 个错误'
        : '';
    return '提取结束，部分文件失败（成功 ${result.extracted}，跳过 ${result.skipped}）：\n'
        '$top$suffix';
  }

  /// Only combined exports leave successful DBC copies on disk. The standalone
  /// worker counts staged tables, which are discarded on failure.
  static String mpqExportFailureSummary(
    DbcSyncResult result, {
    required bool combined,
  }) {
    return [
      '本次未生成 MPQ 补丁，已有补丁保持不变。',
      if (combined && result.completed > 0) '已拷贝 ${result.completed} 个 DBC 文件。',
      if (result.skipped > 0) '跳过 ${result.skipped} 个空表。',
      _errorDetails(result),
    ].join('\n');
  }

  static String _errorDetails(DbcSyncResult result) {
    final top = result.errors.take(5).join('\n');
    return '$top${result.errors.length > 5 ? '\n等 ${result.errors.length} 个错误' : ''}';
  }
}
