import 'package:foxy_core/foxy_defaults.dart';

/// Action kind recorded in `foxy.activity_log` and written-entity events.
enum ActivityActionType {
  create(FoxyDefaults.metadataActivityActionTypeCreate),
  update(FoxyDefaults.metadataActivityActionTypeUpdate),
  delete(FoxyDefaults.metadataActivityActionTypeDelete),
  copy(FoxyDefaults.metadataActivityActionTypeCopy);

  final String label;

  const ActivityActionType(this.label);

  static ActivityActionType fromString(String value) {
    return ActivityActionType.values.firstWhere(
      (e) => e.name == value,
      orElse: () => ActivityActionType.update,
    );
  }
}
