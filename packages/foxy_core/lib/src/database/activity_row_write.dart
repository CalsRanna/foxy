import 'package:foxy_core/src/activity/activity_log_details.dart';
import 'package:foxy_core/src/database/database_transaction.dart';
import 'package:foxy_core/src/database/mysql_error_util.dart';
import 'package:foxy_core/src/logging/logger_util.dart';
import 'package:laconic/laconic.dart';

final class ActivityRowWrite {
  static Future<T> capture<T>(
    Laconic laconic,
    String table, {
    Map<String, Object?>? beforeKey,
    Map<String, Object?>? afterKey,
    Iterable<String> columns = const [],
    Set<String> binaryKeyColumns = const {},
    void Function(Map<String, Object?>? row)? validateBefore,
    required Future<T> Function() write,
  }) {
    final capture = ActivityLogCapture.current;
    if (capture == null && validateBefore == null) return write();

    return DatabaseTransaction(laconic).execute(() async {
      final before = beforeKey == null
          ? null
          : await _readRow(laconic, table, beforeKey, binaryKeyColumns);
      validateBefore?.call(before);
      final result = await write();
      if (result == 0 || capture == null) return result;
      // Read back defaults, coercions and trigger changes before releasing
      // the write lock, including for a newly inserted or copied row.
      final after = afterKey == null
          ? null
          : await _readRow(laconic, table, afterKey, binaryKeyColumns);
      DatabaseTransaction.afterCommit(() {
        capture.record(
          table: table,
          beforeKey: beforeKey,
          afterKey: afterKey,
          before: before,
          after: after,
          columns: columns,
        );
      });
      return result;
    });
  }

  static Future<Map<String, Object?>?> _readRow(
    Laconic laconic,
    String table,
    Map<String, Object?> key,
    Set<String> binaryKeyColumns,
  ) async {
    final tableName = table.split('.').map((part) => '`$part`').join('.');
    final where = key.keys
        .map(
          (column) => binaryKeyColumns.contains(column)
              ? 'binary `$column` <=> binary ?'
              : '`$column` <=> ?',
        )
        .join(' and ');
    try {
      final rows = await laconic.select(
        'select * from $tableName where $where limit 1 for update',
        key.values.toList(),
      );
      return rows.firstOrNull?.toMap();
    } on LaconicException catch (error) {
      if (MysqlErrorUtil.isRetryableLockError(error)) rethrow;
      LoggerUtil.instance.e(
        'Failed to read activity log changes',
        error: error,
      );
      return null;
    }
  }
}
