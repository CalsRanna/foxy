// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'area_trigger_teleport_entity.dart';

final class BriefAreaTriggerTeleportEntity {
  final int id;

  const BriefAreaTriggerTeleportEntity({this.id = 0});

  factory BriefAreaTriggerTeleportEntity.fromJson(Map<String, dynamic> json) {
    return BriefAreaTriggerTeleportEntity(
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  int get hashCode => Object.hashAll([id]);

  int get key => id;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefAreaTriggerTeleportEntity && id == other.id;
  }

  @override
  String toString() {
    return 'BriefAreaTriggerTeleportEntity('
        'id: $id'
        ')';
  }
}

mixin _AreaTriggerTeleportEntityMixin {
  @override
  int get hashCode {
    final self = this as AreaTriggerTeleportEntity;
    return Object.hashAll([
      self.runtimeType,
      self.id,
      self.name,
      self.targetMap,
      self.targetPositionX,
      self.targetPositionY,
      self.targetPositionZ,
      self.targetOrientation,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as AreaTriggerTeleportEntity;
    return identical(self, other) ||
        other is AreaTriggerTeleportEntity &&
            self.runtimeType == other.runtimeType &&
            self.id == other.id &&
            self.name == other.name &&
            self.targetMap == other.targetMap &&
            self.targetPositionX == other.targetPositionX &&
            self.targetPositionY == other.targetPositionY &&
            self.targetPositionZ == other.targetPositionZ &&
            self.targetOrientation == other.targetOrientation;
  }

  AreaTriggerTeleportEntity copyWith({
    int? id,
    String? name,
    int? targetMap,
    double? targetPositionX,
    double? targetPositionY,
    double? targetPositionZ,
    double? targetOrientation,
  }) {
    final self = this as AreaTriggerTeleportEntity;
    return AreaTriggerTeleportEntity(
      id: id ?? self.id,
      name: name ?? self.name,
      targetMap: targetMap ?? self.targetMap,
      targetPositionX: targetPositionX ?? self.targetPositionX,
      targetPositionY: targetPositionY ?? self.targetPositionY,
      targetPositionZ: targetPositionZ ?? self.targetPositionZ,
      targetOrientation: targetOrientation ?? self.targetOrientation,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as AreaTriggerTeleportEntity;
    return {
      'ID': self.id,
      'Name': self.name,
      'target_map': self.targetMap,
      'target_position_x': self.targetPositionX,
      'target_position_y': self.targetPositionY,
      'target_position_z': self.targetPositionZ,
      'target_orientation': self.targetOrientation,
    };
  }

  @override
  String toString() {
    final self = this as AreaTriggerTeleportEntity;
    return 'AreaTriggerTeleportEntity('
        'id: ${self.id}, '
        'name: ${self.name}, '
        'targetMap: ${self.targetMap}, '
        'targetPositionX: ${self.targetPositionX}, '
        'targetPositionY: ${self.targetPositionY}, '
        'targetPositionZ: ${self.targetPositionZ}, '
        'targetOrientation: ${self.targetOrientation}'
        ')';
  }

  static AreaTriggerTeleportEntity fromJson(Map<String, dynamic> json) {
    return AreaTriggerTeleportEntity(
      id: json['ID'] == true
          ? 1
          : json['ID'] == false
          ? 0
          : (json['ID'] as num?)?.toInt() ?? 0,
      name: json['Name']?.toString(),
      targetMap: json['target_map'] == true
          ? 1
          : json['target_map'] == false
          ? 0
          : (json['target_map'] as num?)?.toInt() ?? 0,
      targetPositionX: (json['target_position_x'] as num?)?.toDouble() ?? 0.0,
      targetPositionY: (json['target_position_y'] as num?)?.toDouble() ?? 0.0,
      targetPositionZ: (json['target_position_z'] as num?)?.toDouble() ?? 0.0,
      targetOrientation:
          (json['target_orientation'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
