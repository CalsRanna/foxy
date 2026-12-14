import 'package:foxy_core/src/activity/activity_action_type.dart';
import 'package:foxy_core/src/activity/activity_log_details.dart';
import 'package:foxy_core/src/logging/logger_util.dart';

class ActivityLogEntity {
  final int id;
  final String? worldDatabase;
  final String module;
  final ActivityActionType actionType;
  final String entityName;
  final DateTime createdAt;
  final ActivityLogDetails? details;

  const ActivityLogEntity({
    this.id = 0,
    this.worldDatabase,
    required this.module,
    required this.actionType,
    required this.entityName,
    required this.createdAt,
    this.details,
  });

  factory ActivityLogEntity.fromJson(Map<String, dynamic> json) {
    return ActivityLogEntity(
      id: json['id'] as int,
      worldDatabase: json['world_database'] as String?,
      module: json['module'] as String,
      actionType: ActivityActionType.fromString(json['action_type'] as String),
      entityName: (json['entity_name'] as String?) ?? '',
      createdAt: DateTime.parse(json['created_at'] as String),
      details: switch (json['details']) {
        final String details => _parseDetails(details),
        _ => null,
      },
    );
  }

  ActivityLogEntity copyWith({
    int? id,
    String? worldDatabase,
    String? module,
    ActivityActionType? actionType,
    String? entityName,
    DateTime? createdAt,
    ActivityLogDetails? details,
  }) {
    return ActivityLogEntity(
      id: id ?? this.id,
      worldDatabase: worldDatabase ?? this.worldDatabase,
      module: module ?? this.module,
      actionType: actionType ?? this.actionType,
      entityName: entityName ?? this.entityName,
      createdAt: createdAt ?? this.createdAt,
      details: details ?? this.details,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (worldDatabase != null) 'world_database': worldDatabase,
      'module': module,
      'action_type': actionType.name,
      'entity_name': entityName,
      if (details != null) 'details': details!.toJson(),
    };
  }

  /// Parses [value] leniently: one corrupted payload must not fail a whole
  /// activity log query, so malformed details degrade to no details.
  static ActivityLogDetails? _parseDetails(String value) {
    try {
      return ActivityLogDetails.fromJson(value);
    } catch (e) {
      LoggerUtil.instance.e('Failed to parse activity log details: $e');
      return null;
    }
  }
}
