import 'package:foxy_core/src/activity/activity_action_type.dart';
import 'package:foxy_core/src/activity/activity_log_details.dart';
import 'package:foxy_core/src/activity/activity_log_entity.dart';
import 'package:foxy_core/src/database/database_transaction.dart';
import 'package:foxy_core/src/event/entity_written_event.dart';
import 'package:foxy_core/src/event/event_bus.dart';
import 'package:foxy_i18n/message.dart';

final class ApplyDatabaseLocaleChangesUseCase {
  final DatabaseTransaction _transaction;
  final EventBus? _eventBus;
  final String Function(FoxyMessage message)? _resolveMessage;

  const ApplyDatabaseLocaleChangesUseCase({
    required this._transaction,
    this._eventBus,
    this._resolveMessage,
  });

  Future<void> execute<K, E>({
    required List<E> creations,
    required List<K> deletions,
    required Map<K, E> updates,
    required Future<void> Function(K key) destroy,
    required Future<void> Function(K key, E entity) update,
    required Future<void> Function(E entity) store,
  }) => EntityWrittenEvent.capture(
    () => _transaction.execute(() async {
      // Deletions free keys that updates or creations may reuse.
      for (final key in deletions) {
        await destroy(key);
      }
      for (final change in updates.entries) {
        await update(change.key, change.value);
      }
      for (final entity in creations) {
        await store(entity);
      }
      final eventBus = _eventBus;
      if (eventBus == null) return;
      // Row writes register their capture callbacks first. Read the details
      // after them, even when a caller owns the outer transaction.
      final capture = ActivityLogCapture.current!;
      DatabaseTransaction.afterCommit(() {
        final details = capture.details;
        if (details == null || details.rows.isEmpty) return;
        final first = details.rows.first;
        EntityWrittenEvent.publish(
          eventBus,
          ActivityLogEntity(
            module: _stripFoxyPrefix(first.table),
            actionType: _inferAction(
              creations: creations.length,
              deletions: deletions.length,
              updates: updates.length,
            ),
            entityName: _describeKey(first.afterKey ?? first.beforeKey),
            createdAt: DateTime.now(),
            worldDatabase: capture.worldDatabase,
            details: details,
          ),
        );
      });
    }),
  );

  Future<void> saveDbcLocale({
    required String tableName,
    required int id,
    required FoxyMessage fieldLabel,
    required Future<void> Function() save,
  }) => EntityWrittenEvent.capture(
    () => _transaction.execute(() async {
      await save();
      final eventBus = _eventBus;
      if (eventBus == null) return;
      final label = _resolveMessage?.call(fieldLabel) ?? fieldLabel.key;
      EntityWrittenEvent.publish(
        eventBus,
        ActivityLogEntity(
          module: _stripFoxyPrefix(tableName),
          actionType: ActivityActionType.update,
          entityName: '#$id ($label)',
          createdAt: DateTime.now(),
        ),
      );
    }),
  );

  static String _describeKey(Map<String, Object?>? key) {
    if (key == null || key.isEmpty) return '';
    return key.entries.map((entry) => '${entry.key}=${entry.value}').join(', ');
  }

  static ActivityActionType _inferAction({
    required int creations,
    required int deletions,
    required int updates,
  }) {
    if (creations > 0 && deletions == 0 && updates == 0) {
      return ActivityActionType.create;
    }
    if (deletions > 0 && creations == 0 && updates == 0) {
      return ActivityActionType.delete;
    }
    return ActivityActionType.update;
  }

  static String _stripFoxyPrefix(String table) =>
      table.startsWith('foxy.') ? table.substring('foxy.'.length) : table;
}
