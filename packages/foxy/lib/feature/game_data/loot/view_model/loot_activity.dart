import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';

abstract final class LootActivity {
  static void log(
    String module,
    ActivityActionType action,
    int entry,
    int item,
  ) {
    if (!GetIt.instance.isRegistered<EventBus>()) return;
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: module,
        actionType: action,
        entityName: '$entry:$item',
        createdAt: DateTime.now(),
      ),
    );
  }
}
