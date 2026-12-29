import 'package:collection/collection.dart';
import 'package:foxy/feature/activity_log/use_case/activity_sql_exporter.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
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

  Future<void> execute(ActivityLogEntity activity, {FoxyTexts? texts}) async {
    if (activity.worldDatabase == null || activity.worldDatabase!.isEmpty) {
      throw const ActivityDatabaseException('missing activity world database');
    }
    final eligibility = checkEligibility(activity);
    if (!eligibility.canRollback) {
      throw ValidationException('activity log cannot be rolled back');
    }

    final rows = activity.details!.rows;
    final database = _database;
    await EntityWrittenEvent.capture(() async {
      await DatabaseTransaction(database).execute(() async {
        final world = await database.select('select database() as world_db');
        if (world.single['world_db'] != activity.worldDatabase) {
          throw const ActivityDatabaseException('different world database');
        }
        for (final row in rows.reversed) {
          await _revertRow(database, row);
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
            worldDatabase: activity.worldDatabase,
            module: activity.module,
            actionType: _inverseActionType(activity.actionType),
            entityName: (texts ?? FoxyTexts.chinese)
                .activity
                .rollbackActivityLogUseCase
                .undo(suffix),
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

  Future<void> _revertDelete(Laconic database, ActivityRowChange row) async {
    final beforeKey = row.beforeKey!;
    final snapshot = row.beforeRow;
    if (snapshot == null || snapshot.isEmpty) {
      throw ValidationException('missing before-row snapshot for delete');
    }
    final tableSql = ActivitySqlExporter.quoteTable(row.table);
    final quotedSnapshot = {
      for (final entry in snapshot.entries)
        ActivitySqlExporter.quoteColumn(entry.key): entry.value,
    };

    await ActivityRowWrite.capture(
      database,
      row.table,
      beforeKey: null,
      afterKey: beforeKey,
      write: () async {
        try {
          await database.table(tableSql).insert([quotedSnapshot]);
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

  Future<void> _revertInsert(Laconic database, ActivityRowChange row) async {
    final afterKey = row.afterKey!;
    final tableSql = ActivitySqlExporter.quoteTable(row.table);

    final deleted = await ActivityRowWrite.capture<int>(
      database,
      row.table,
      beforeKey: afterKey,
      afterKey: null,
      validateBefore: (current) => _verifyCurrent(row, current),
      write: () => _whereKey(database.table(tableSql), afterKey).delete(),
    );
    if (deleted == 0) {
      throw RecordNotFoundException('record to delete no longer exists');
    }
  }

  Future<void> _revertRow(Laconic database, ActivityRowChange row) async {
    final beforeKey = row.beforeKey;
    final afterKey = row.afterKey;
    if (beforeKey == null && afterKey != null) {
      await _revertInsert(database, row);
      return;
    }
    if (beforeKey != null && afterKey == null) {
      await _revertDelete(database, row);
      return;
    }
    if (beforeKey != null && afterKey != null) {
      await _revertUpdate(database, row);
      return;
    }
    throw ValidationException('invalid activity row change');
  }

  Future<void> _revertUpdate(Laconic database, ActivityRowChange row) async {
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
    final quotedValues = {
      for (final entry in revertValues.entries)
        ActivitySqlExporter.quoteColumn(entry.key): entry.value,
    };

    final updated = await ActivityRowWrite.capture<int>(
      database,
      row.table,
      beforeKey: afterKey,
      afterKey: beforeKey,
      columns: revertValues.keys,
      validateBefore: (current) => _verifyCurrent(row, current),
      write: () async {
        try {
          return await _whereKey(
            database.table(tableSql),
            afterKey,
          ).update(quotedValues);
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

  // Called while ActivityRowWrite holds the row lock. Deleting a creation
  // affects the entire row. Undoing an update only touches its changed fields.
  void _verifyCurrent(ActivityRowChange row, Map<String, Object?>? current) {
    if (current == null) {
      throw const RecordNotFoundException('rollback target unavailable');
    }
    final actual = current.map(
      (key, value) => MapEntry(key.toLowerCase(), value),
    );
    final expected = row.beforeKey == null
        ? row.afterRow!
        : <String, Object?>{
            ...row.afterKey!,
            for (final field in row.changes.entries)
              field.key: field.value.after,
          };
    if ((row.beforeKey == null && current.length != expected.length) ||
        expected.entries.any((field) {
          final key = field.key.toLowerCase();
          return !actual.containsKey(key) ||
              !_equality.equals(actual[key], field.value);
        })) {
      throw ActivityConflictException('changed rollback target: ${row.table}');
    }
  }

  QueryBuilder _whereKey(QueryBuilder query, Map<String, Object?> key) {
    var result = query;
    for (final entry in key.entries) {
      result = result.where(
        ActivitySqlExporter.quoteColumn(entry.key),
        entry.value,
        comparator: '<=>',
      );
    }
    return result;
  }

  static RollbackEligibility checkEligibility(ActivityLogEntity activity) {
    final rows = activity.details?.rows ?? const <ActivityRowChange>[];
    if (rows.isEmpty) {
      return const RollbackEligibility.ineligible(
        FoxyDefaults
            .metadataRollbackActivityLogUseCaseThisDevelopmentIsNotRecordedIn,
      );
    }
    if (activity.worldDatabase == null || activity.worldDatabase!.isEmpty) {
      return const RollbackEligibility.ineligible(
        FoxyDefaults
            .metadataRollbackActivityLogUseCaseHistoricalDynamicUnrecordedSourceWorldBank,
      );
    }
    for (final row in rows) {
      final beforeKey = row.beforeKey;
      final afterKey = row.afterKey;
      if ((beforeKey == null && afterKey == null) ||
          beforeKey?.isEmpty == true ||
          afterKey?.isEmpty == true) {
        return const RollbackEligibility.ineligible(
          FoxyDefaults
              .metadataRollbackActivityLogUseCaseThisDynamicLacksPrimaryKeyInformation,
        );
      }
      if (beforeKey == null &&
          (row.afterRow == null || row.afterRow!.isEmpty)) {
        return const RollbackEligibility.ineligible(
          FoxyDefaults
              .metadataRollbackActivityLogUseCaseTheDynamicsOfTheArticleLacked,
        );
      }
      if (beforeKey != null && afterKey == null) {
        if (row.beforeRow == null || row.beforeRow!.isEmpty) {
          return const RollbackEligibility.ineligible(
            FoxyDefaults
                .metadataRollbackActivityLogUseCaseTheHistoryDeletesTheRecordWithout,
          );
        }
      }
      if (beforeKey != null &&
          afterKey != null &&
          row.changes.isEmpty &&
          _equality.equals(beforeKey, afterKey)) {
        return const RollbackEligibility.ineligible(
          FoxyDefaults
              .metadataRollbackActivityLogUseCaseNoRevocableFieldChangesToThis,
        );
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
