import 'dart:async';

import 'package:foxy_core/src/activity/activity_log_entity.dart';
import 'package:foxy_core/src/database/repository_mixin.dart';
import 'package:foxy_core/src/logging/logger_util.dart';

class ActivityLogRepository with RepositoryMixin {
  static const _table = 'foxy.activity_log';
  static const _visible =
      '(world_database = database() or world_database is null)';

  Future<int> countActivityLogs() async {
    return laconic.table(_table).whereRaw(_visible).count();
  }

  Future<List<ActivityLogEntity>> getActivityLogs({int limit = 20}) async {
    final rows = await laconic
        .table(_table)
        .select([
          'id',
          'world_database',
          'module',
          'action_type',
          'entity_name',
          'created_at',
          'details',
        ])
        .whereRaw(_visible)
        .orderBy('id', direction: 'desc')
        .limit(limit)
        .get();
    return rows.map((row) => ActivityLogEntity.fromJson(row.toMap())).toList();
  }

  /// Strict write; failures throw, for callers that need confirmation the
  /// log was persisted.
  Future<void> storeActivityLog(ActivityLogEntity log) async {
    await laconic.table(_table).insert([log.toJson()]);
  }

  /// Best-effort activity log: written asynchronously; failures are only
  /// logged and never affect the main business result.
  ///
  /// Use this when recording activity trails after a successful business
  /// operation, so fire-and-forget calls still have an error home.
  void storeActivityLogBestEffort(ActivityLogEntity log) {
    unawaited(_storeActivityLogSafe(log));
  }

  Future<void> _storeActivityLogSafe(ActivityLogEntity log) async {
    try {
      await storeActivityLog(log);
    } catch (e) {
      LoggerUtil.instance.e('Failed to write activity log: $e');
    }
  }
}
