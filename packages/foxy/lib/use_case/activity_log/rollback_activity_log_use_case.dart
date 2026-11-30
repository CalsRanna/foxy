import 'package:collection/collection.dart';
import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/infrastructure/database/activity_row_write.dart';
import 'package:foxy/infrastructure/database/database.dart';
import 'package:foxy/infrastructure/database/database_transaction.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/model/activity_log_details.dart';
import 'package:foxy/use_case/activity_log/activity_sql_exporter.dart';
import 'package:get_it/get_it.dart';
import 'package:laconic/laconic.dart';

/// Reverts a recorded [ActivityLogEntity] inside a single transaction by
/// applying the inverse of each [ActivityRowChange] in reverse order.
class RollbackActivityLogUseCase {
  static const _equality = DeepCollectionEquality();

  final Laconic? _laconic;
  final EventBus? _eventBus;

  const RollbackActivityLogUseCase({this._laconic, this._eventBus});

  EventBus get _bus => _eventBus ?? GetIt.instance.get<EventBus>();
  Laconic get _database => _laconic ?? Database.instance.laconic;

  Future<void> execute(ActivityLogEntity activity) async {
    final eligibility = checkEligibility(activity);
    if (!eligibility.canRollback) {
      throw ValidationException('activity log cannot be rolled back');
    }

    final rows = activity.details!.rows;
    await EntityWrittenEvent.capture(() async {
      await DatabaseTransaction(_database).execute(() async {
        for (final row in rows.reversed) {
          await _revertRow(row);
        }
      });

      final label = activity.entityName.trim().isEmpty
          ? activity.module
          : activity.entityName.trim();
      final suffix = activity.id > 0 ? '#${activity.id} $label' : label;
      try {
        EntityWrittenEvent.publish(
          _bus,
          ActivityLogEntity(
            module: activity.module,
            actionType: _inverseActionType(activity.actionType),
            entityName: '撤销 $suffix',
            createdAt: DateTime.now(),
          ),
        );
      } catch (_) {
        // Activity logging is best-effort.
      }
    });
  }

  ActivityActionType _inverseActionType(ActivityActionType original) =>
      switch (original) {
        ActivityActionType.create ||
        ActivityActionType.copy => ActivityActionType.delete,
        ActivityActionType.delete => ActivityActionType.create,
        ActivityActionType.update => ActivityActionType.update,
      };

  Future<void> _revertDelete(ActivityRowChange row) async {
    final beforeKey = row.beforeKey!;
    final snapshot = row.beforeRow;
    if (snapshot == null || snapshot.isEmpty) {
      throw ValidationException('missing before-row snapshot for delete');
    }
    final tableSql = ActivitySqlExporter.quoteTable(row.table);
    final columns = snapshot.keys.map(ActivitySqlExporter.quoteColumn).toList();
    final placeholders = List.filled(columns.length, '?').join(', ');
    final values = snapshot.values.toList();

    await ActivityRowWrite.capture(
      _database,
      row.table,
      beforeKey: null,
      afterKey: beforeKey,
      write: () async {
        try {
          await _database.statement(
            'insert into $tableSql (${columns.join(', ')}) '
            'values ($placeholders)',
            values,
          );
          return 1;
        } catch (error) {
          if (MysqlErrorUtil.isDuplicateEntry(error)) {
            throw DuplicateKeyException('target row already exists');
          }
          rethrow;
        }
      },
    );
  }

  Future<void> _revertInsert(ActivityRowChange row) async {
    final afterKey = row.afterKey!;
    final tableSql = ActivitySqlExporter.quoteTable(row.table);
    final where = afterKey.keys
        .map((column) => '${ActivitySqlExporter.quoteColumn(column)} <=> ?')
        .join(' and ');
    final params = afterKey.values.toList();

    final deleted = await ActivityRowWrite.capture<int>(
      _database,
      row.table,
      beforeKey: afterKey,
      afterKey: null,
      write: () => _database.affectingStatement(
        'delete from $tableSql where $where',
        params,
      ),
    );
    if (deleted == 0) {
      throw RecordNotFoundException('record to delete no longer exists');
    }
  }

  Future<void> _revertRow(ActivityRowChange row) async {
    final beforeKey = row.beforeKey;
    final afterKey = row.afterKey;
    if (beforeKey == null && afterKey != null) {
      await _revertInsert(row);
      return;
    }
    if (beforeKey != null && afterKey == null) {
      await _revertDelete(row);
      return;
    }
    if (beforeKey != null && afterKey != null) {
      await _revertUpdate(row);
      return;
    }
    throw ValidationException('invalid activity row change');
  }

  Future<void> _revertUpdate(ActivityRowChange row) async {
    final beforeKey = row.beforeKey!;
    final afterKey = row.afterKey!;
    final revertValues = <String, Object?>{
      for (final entry in row.changes.entries) entry.key: entry.value.before,
    };
    if (!_equality.equals(beforeKey, afterKey)) {
      for (final entry in beforeKey.entries) {
        final existing = revertValues.keys.firstWhereOrNull(
          (key) => key.toLowerCase() == entry.key.toLowerCase(),
        );
        if (existing == null &&
            !_equality.equals(afterKey[entry.key], entry.value)) {
          revertValues[entry.key] = entry.value;
        }
      }
    }
    if (revertValues.isEmpty) return;

    final tableSql = ActivitySqlExporter.quoteTable(row.table);
    final setClause = revertValues.keys
        .map((column) => '${ActivitySqlExporter.quoteColumn(column)} = ?')
        .join(', ');
    final whereClause = afterKey.keys
        .map((column) => '${ActivitySqlExporter.quoteColumn(column)} <=> ?')
        .join(' and ');
    final params = [...revertValues.values, ...afterKey.values];

    final updated = await ActivityRowWrite.capture<int>(
      _database,
      row.table,
      beforeKey: afterKey,
      afterKey: beforeKey,
      columns: revertValues.keys,
      write: () async {
        try {
          return await _database.affectingStatement(
            'update $tableSql set $setClause where $whereClause',
            params,
          );
        } catch (error) {
          if (MysqlErrorUtil.isDuplicateEntry(error)) {
            throw DuplicateKeyException('rollback primary key already exists');
          }
          rethrow;
        }
      },
    );
    if (updated == 0) {
      throw RecordNotFoundException('record to revert no longer exists');
    }
  }

  static RollbackEligibility checkEligibility(ActivityLogEntity activity) {
    final rows = activity.details?.rows ?? const <ActivityRowChange>[];
    if (rows.isEmpty) {
      return const RollbackEligibility.ineligible('该条动态未记录变更明细，无法撤销');
    }
    for (final row in rows) {
      final beforeKey = row.beforeKey;
      final afterKey = row.afterKey;
      if (beforeKey == null && afterKey == null) {
        return const RollbackEligibility.ineligible('该条动态缺少主键信息，无法撤销');
      }
      if (beforeKey != null && afterKey == null) {
        if (row.beforeRow == null || row.beforeRow!.isEmpty) {
          return const RollbackEligibility.ineligible('该历史删除记录缺少删前快照，无法恢复');
        }
      }
      if (beforeKey != null &&
          afterKey != null &&
          row.changes.isEmpty &&
          _equality.equals(beforeKey, afterKey)) {
        return const RollbackEligibility.ineligible('该条动态没有可撤销的字段变更');
      }
    }
    return const RollbackEligibility.eligible();
  }
}

final class RollbackEligibility {
  final bool canRollback;
  final String? reason;

  const RollbackEligibility.eligible() : canRollback = true, reason = null;

  const RollbackEligibility.ineligible(this.reason) : canRollback = false;
}
