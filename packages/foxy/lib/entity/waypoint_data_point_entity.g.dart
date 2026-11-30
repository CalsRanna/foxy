// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'waypoint_data_point_entity.dart';

final class BriefWaypointDataPointEntity {
  final int id;
  final int point;
  final double positionX;
  final double positionY;
  final double positionZ;
  final int delay;
  final int moveType;
  final int action;

  const BriefWaypointDataPointEntity({
    this.id = 0,
    this.point = 1,
    this.positionX = 0.0,
    this.positionY = 0.0,
    this.positionZ = 0.0,
    this.delay = 0,
    this.moveType = 0,
    this.action = 0,
  });

  factory BriefWaypointDataPointEntity.fromJson(Map<String, dynamic> json) {
    return BriefWaypointDataPointEntity(
      id: json['id'] == true
          ? 1
          : json['id'] == false
          ? 0
          : (json['id'] as num?)?.toInt() ?? 0,
      point: json['point'] == true
          ? 1
          : json['point'] == false
          ? 0
          : (json['point'] as num?)?.toInt() ?? 1,
      positionX: (json['position_x'] as num?)?.toDouble() ?? 0.0,
      positionY: (json['position_y'] as num?)?.toDouble() ?? 0.0,
      positionZ: (json['position_z'] as num?)?.toDouble() ?? 0.0,
      delay: json['delay'] == true
          ? 1
          : json['delay'] == false
          ? 0
          : (json['delay'] as num?)?.toInt() ?? 0,
      moveType: json['move_type'] == true
          ? 1
          : json['move_type'] == false
          ? 0
          : (json['move_type'] as num?)?.toInt() ?? 0,
      action: json['action'] == true
          ? 1
          : json['action'] == false
          ? 0
          : (json['action'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    point,
    positionX,
    positionY,
    positionZ,
    delay,
    moveType,
    action,
  ]);

  WaypointDataPointKey get key {
    return WaypointDataPointKey(id: id, point: point);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefWaypointDataPointEntity &&
            id == other.id &&
            point == other.point &&
            positionX == other.positionX &&
            positionY == other.positionY &&
            positionZ == other.positionZ &&
            delay == other.delay &&
            moveType == other.moveType &&
            action == other.action;
  }

  @override
  String toString() {
    return 'BriefWaypointDataPointEntity('
        'id: $id, '
        'point: $point, '
        'positionX: $positionX, '
        'positionY: $positionY, '
        'positionZ: $positionZ, '
        'delay: $delay, '
        'moveType: $moveType, '
        'action: $action'
        ')';
  }
}

final class WaypointDataPointKey {
  final int id;
  final int point;

  const WaypointDataPointKey({required this.id, required this.point});

  factory WaypointDataPointKey.fromEntity(WaypointDataPointEntity entity) {
    return WaypointDataPointKey(id: entity.id, point: entity.point);
  }

  @override
  int get hashCode => Object.hashAll([id, point]);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is WaypointDataPointKey && id == other.id && point == other.point;
  }

  @override
  String toString() {
    return 'WaypointDataPointKey('
        'id: $id, '
        'point: $point'
        ')';
  }
}

mixin _WaypointDataPointEntityMixin {
  @override
  int get hashCode {
    final self = this as WaypointDataPointEntity;
    return Object.hashAll([
      self.runtimeType,
      self.id,
      self.point,
      self.positionX,
      self.positionY,
      self.positionZ,
      self.orientation,
      self.velocity,
      self.delay,
      self.smoothTransition,
      self.moveType,
      self.action,
      self.actionChance,
      self.wpguid,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as WaypointDataPointEntity;
    return identical(self, other) ||
        other is WaypointDataPointEntity &&
            self.runtimeType == other.runtimeType &&
            self.id == other.id &&
            self.point == other.point &&
            self.positionX == other.positionX &&
            self.positionY == other.positionY &&
            self.positionZ == other.positionZ &&
            self.orientation == other.orientation &&
            self.velocity == other.velocity &&
            self.delay == other.delay &&
            self.smoothTransition == other.smoothTransition &&
            self.moveType == other.moveType &&
            self.action == other.action &&
            self.actionChance == other.actionChance &&
            self.wpguid == other.wpguid;
  }

  WaypointDataPointEntity copyWith({
    int? id,
    int? point,
    double? positionX,
    double? positionY,
    double? positionZ,
    String? orientation,
    double? velocity,
    int? delay,
    int? smoothTransition,
    int? moveType,
    int? action,
    int? actionChance,
    int? wpguid,
  }) {
    final self = this as WaypointDataPointEntity;
    return WaypointDataPointEntity(
      id: id ?? self.id,
      point: point ?? self.point,
      positionX: positionX ?? self.positionX,
      positionY: positionY ?? self.positionY,
      positionZ: positionZ ?? self.positionZ,
      orientation: orientation ?? self.orientation,
      velocity: velocity ?? self.velocity,
      delay: delay ?? self.delay,
      smoothTransition: smoothTransition ?? self.smoothTransition,
      moveType: moveType ?? self.moveType,
      action: action ?? self.action,
      actionChance: actionChance ?? self.actionChance,
      wpguid: wpguid ?? self.wpguid,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as WaypointDataPointEntity;
    return {
      'id': self.id,
      'point': self.point,
      'position_x': self.positionX,
      'position_y': self.positionY,
      'position_z': self.positionZ,
      'orientation': self.orientation,
      'velocity': self.velocity,
      'delay': self.delay,
      'smoothTransition': self.smoothTransition,
      'move_type': self.moveType,
      'action': self.action,
      'action_chance': self.actionChance,
      'wpguid': self.wpguid,
    };
  }

  @override
  String toString() {
    final self = this as WaypointDataPointEntity;
    return 'WaypointDataPointEntity('
        'id: ${self.id}, '
        'point: ${self.point}, '
        'positionX: ${self.positionX}, '
        'positionY: ${self.positionY}, '
        'positionZ: ${self.positionZ}, '
        'orientation: ${self.orientation}, '
        'velocity: ${self.velocity}, '
        'delay: ${self.delay}, '
        'smoothTransition: ${self.smoothTransition}, '
        'moveType: ${self.moveType}, '
        'action: ${self.action}, '
        'actionChance: ${self.actionChance}, '
        'wpguid: ${self.wpguid}'
        ')';
  }

  static WaypointDataPointEntity fromJson(Map<String, dynamic> json) {
    return WaypointDataPointEntity(
      id: json['id'] == true
          ? 1
          : json['id'] == false
          ? 0
          : (json['id'] as num?)?.toInt() ?? 0,
      point: json['point'] == true
          ? 1
          : json['point'] == false
          ? 0
          : (json['point'] as num?)?.toInt() ?? 1,
      positionX: (json['position_x'] as num?)?.toDouble() ?? 0.0,
      positionY: (json['position_y'] as num?)?.toDouble() ?? 0.0,
      positionZ: (json['position_z'] as num?)?.toDouble() ?? 0.0,
      orientation: json['orientation']?.toString() ?? '',
      velocity: (json['velocity'] as num?)?.toDouble() ?? 0.0,
      delay: json['delay'] == true
          ? 1
          : json['delay'] == false
          ? 0
          : (json['delay'] as num?)?.toInt() ?? 0,
      smoothTransition: json['smoothTransition'] == true
          ? 1
          : json['smoothTransition'] == false
          ? 0
          : (json['smoothTransition'] as num?)?.toInt() ?? 0,
      moveType: json['move_type'] == true
          ? 1
          : json['move_type'] == false
          ? 0
          : (json['move_type'] as num?)?.toInt() ?? 0,
      action: json['action'] == true
          ? 1
          : json['action'] == false
          ? 0
          : (json['action'] as num?)?.toInt() ?? 0,
      actionChance: json['action_chance'] == true
          ? 1
          : json['action_chance'] == false
          ? 0
          : (json['action_chance'] as num?)?.toInt() ?? 100,
      wpguid: json['wpguid'] == true
          ? 1
          : json['wpguid'] == false
          ? 0
          : (json['wpguid'] as num?)?.toInt() ?? 0,
    );
  }
}
