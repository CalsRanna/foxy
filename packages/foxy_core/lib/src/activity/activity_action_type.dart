import 'package:foxy_i18n/foxy_i18n.dart';

/// Action kind recorded in `foxy.activity_log` and written-entity events.
enum ActivityActionType {
  create(FoxyMsg.metadataActivityActionTypeCreate),
  update(FoxyMsg.metadataActivityActionTypeUpdate),
  delete(FoxyMsg.metadataActivityActionTypeDelete),
  copy(FoxyMsg.metadataActivityActionTypeCopy);

  final FoxyMessage label;

  const ActivityActionType(this.label);

  static ActivityActionType fromString(String value) {
    return ActivityActionType.values.firstWhere(
      (e) => e.name == value,
      orElse: () => ActivityActionType.update,
    );
  }
}
