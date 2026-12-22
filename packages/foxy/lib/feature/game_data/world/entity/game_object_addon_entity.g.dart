// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_object_addon_entity.dart';

final class BriefGameObjectAddonEntity {
  final int guid;
  final int invisibilityType;
  final int invisibilityValue;

  const BriefGameObjectAddonEntity({
    this.guid = 0,
    this.invisibilityType = 0,
    this.invisibilityValue = 0,
  });

  factory BriefGameObjectAddonEntity.fromJson(Map<String, dynamic> json) {
    return BriefGameObjectAddonEntity(
      guid: json['guid'] == true
          ? 1
          : json['guid'] == false
          ? 0
          : (json['guid'] as num?)?.toInt() ?? 0,
      invisibilityType: json['invisibilityType'] == true
          ? 1
          : json['invisibilityType'] == false
          ? 0
          : (json['invisibilityType'] as num?)?.toInt() ?? 0,
      invisibilityValue: json['invisibilityValue'] == true
          ? 1
          : json['invisibilityValue'] == false
          ? 0
          : (json['invisibilityValue'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  int get hashCode =>
      Object.hashAll([guid, invisibilityType, invisibilityValue]);

  int get key => guid;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefGameObjectAddonEntity &&
            guid == other.guid &&
            invisibilityType == other.invisibilityType &&
            invisibilityValue == other.invisibilityValue;
  }

  @override
  String toString() {
    return 'BriefGameObjectAddonEntity('
        'guid: $guid, '
        'invisibilityType: $invisibilityType, '
        'invisibilityValue: $invisibilityValue'
        ')';
  }
}

mixin _GameObjectAddonEntityMixin {
  @override
  int get hashCode {
    final self = this as GameObjectAddonEntity;
    return Object.hashAll([
      self.runtimeType,
      self.guid,
      self.parentRotation0,
      self.parentRotation1,
      self.parentRotation2,
      self.parentRotation3,
      self.invisibilityType,
      self.invisibilityValue,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as GameObjectAddonEntity;
    return identical(self, other) ||
        other is GameObjectAddonEntity &&
            self.runtimeType == other.runtimeType &&
            self.guid == other.guid &&
            self.parentRotation0 == other.parentRotation0 &&
            self.parentRotation1 == other.parentRotation1 &&
            self.parentRotation2 == other.parentRotation2 &&
            self.parentRotation3 == other.parentRotation3 &&
            self.invisibilityType == other.invisibilityType &&
            self.invisibilityValue == other.invisibilityValue;
  }

  GameObjectAddonEntity copyWith({
    int? guid,
    double? parentRotation0,
    double? parentRotation1,
    double? parentRotation2,
    double? parentRotation3,
    int? invisibilityType,
    int? invisibilityValue,
  }) {
    final self = this as GameObjectAddonEntity;
    return GameObjectAddonEntity(
      guid: guid ?? self.guid,
      parentRotation0: parentRotation0 ?? self.parentRotation0,
      parentRotation1: parentRotation1 ?? self.parentRotation1,
      parentRotation2: parentRotation2 ?? self.parentRotation2,
      parentRotation3: parentRotation3 ?? self.parentRotation3,
      invisibilityType: invisibilityType ?? self.invisibilityType,
      invisibilityValue: invisibilityValue ?? self.invisibilityValue,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as GameObjectAddonEntity;
    return {
      'guid': self.guid,
      'parent_rotation0': self.parentRotation0,
      'parent_rotation1': self.parentRotation1,
      'parent_rotation2': self.parentRotation2,
      'parent_rotation3': self.parentRotation3,
      'invisibilityType': self.invisibilityType,
      'invisibilityValue': self.invisibilityValue,
    };
  }

  @override
  String toString() {
    final self = this as GameObjectAddonEntity;
    return 'GameObjectAddonEntity('
        'guid: ${self.guid}, '
        'parentRotation0: ${self.parentRotation0}, '
        'parentRotation1: ${self.parentRotation1}, '
        'parentRotation2: ${self.parentRotation2}, '
        'parentRotation3: ${self.parentRotation3}, '
        'invisibilityType: ${self.invisibilityType}, '
        'invisibilityValue: ${self.invisibilityValue}'
        ')';
  }

  static GameObjectAddonEntity fromJson(Map<String, dynamic> json) {
    return GameObjectAddonEntity(
      guid: json['guid'] == true
          ? 1
          : json['guid'] == false
          ? 0
          : (json['guid'] as num?)?.toInt() ?? 0,
      parentRotation0: (json['parent_rotation0'] as num?)?.toDouble() ?? 0.0,
      parentRotation1: (json['parent_rotation1'] as num?)?.toDouble() ?? 0.0,
      parentRotation2: (json['parent_rotation2'] as num?)?.toDouble() ?? 0.0,
      parentRotation3: (json['parent_rotation3'] as num?)?.toDouble() ?? 1.0,
      invisibilityType: json['invisibilityType'] == true
          ? 1
          : json['invisibilityType'] == false
          ? 0
          : (json['invisibilityType'] as num?)?.toInt() ?? 0,
      invisibilityValue: json['invisibilityValue'] == true
          ? 1
          : json['invisibilityValue'] == false
          ? 0
          : (json['invisibilityValue'] as num?)?.toInt() ?? 0,
    );
  }
}
