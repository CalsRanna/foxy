import 'package:foxy_core/src/activity/activity_action_type.dart';
import 'package:foxy_core/src/activity/activity_log_details.dart';
import 'package:foxy_core/src/activity/activity_log_entity.dart';
import 'package:foxy_core/src/database/database.dart';
import 'package:foxy_core/src/database/database_transaction.dart';
import 'package:foxy_core/src/event/event_bus.dart';
import 'package:foxy_core/src/logging/logger_util.dart';

/// Published after a business write (create/update/delete/copy) succeeded.
///
/// Carries the fully constructed [ActivityLogEntity] so every consumer of a
/// write gets the same log in one hop: the persistence aspect
/// ([ActivityLogListener]) writes it to `activity_log`, and the dashboard
/// prepends it to the recent-activity list without waiting for the write.
class EntityWrittenEvent {
  final ActivityLogEntity log;

  const EntityWrittenEvent(this.log);

  static Future<T> capture<T>(
    Future<T> Function() action, {
    Map<String, Object?>? sourceKey,
  }) => ActivityLogCapture.run(
    action,
    sourceKey: sourceKey,
    worldDatabase: Database.instance.config?.database,
  );

  static void dispatch(
    ActivityLogEntity log,
    void Function(ActivityLogEntity) deliver,
  ) {
    final capture = ActivityLogCapture.current;
    final world =
        log.worldDatabase ??
        capture?.worldDatabase ??
        Database.instance.config?.database;
    DatabaseTransaction.afterCommit(() {
      try {
        if (log.actionType == ActivityActionType.update &&
            capture?.isUnchanged == true) {
          return;
        }
        deliver(
          log.copyWith(
            worldDatabase: world,
            details: log.details ?? capture?.details,
          ),
        );
      } catch (error) {
        LoggerUtil.instance.e('Failed to publish activity log', error: error);
      }
    });
  }

  static void publish(EventBus bus, ActivityLogEntity log) =>
      dispatch(log, (activity) => bus.fire(EntityWrittenEvent(activity)));
}
