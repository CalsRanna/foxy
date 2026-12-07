import 'package:foxy_core/src/activity/activity_log_entity.dart';
import 'package:foxy_core/src/activity/activity_log_repository.dart';
import 'package:foxy_core/src/event/entity_written_event.dart';
import 'package:foxy_core/src/event/event_bus.dart';

final class ActivityLogService {
  final ActivityLogRepository _repository;
  final EventBus? _eventBus;

  ActivityLogService(this._repository, [this._eventBus]);

  void publishBestEffort(ActivityLogEntity log) {
    final bus = _eventBus;
    if (bus == null) {
      EntityWrittenEvent.dispatch(log, recordBestEffort);
    } else {
      EntityWrittenEvent.publish(bus, log);
    }
  }

  void recordBestEffort(ActivityLogEntity log) {
    try {
      _repository.storeActivityLogBestEffort(log);
    } catch (_) {
      // Activity logging must never turn a completed primary write into failure.
    }
  }
}
