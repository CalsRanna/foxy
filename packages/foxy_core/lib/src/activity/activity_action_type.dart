import 'package:foxy_i18n/message.dart';

/// Action kind recorded in `foxy.activity_log` and written-entity events.
enum ActivityActionType {
  create(FoxyMetadataMessages.activityActionTypeCreate),
  update(FoxyMetadataMessages.activityActionTypeUpdate),
  delete(FoxyMetadataMessages.activityActionTypeDelete),
  copy(FoxyMetadataMessages.activityActionTypeCopy);

  final FoxyMessage label;

  const ActivityActionType(this.label);

  static ActivityActionType fromString(String value) {
    return ActivityActionType.values.firstWhere(
      (e) => e.name == value,
      orElse: () => ActivityActionType.update,
    );
  }
}
