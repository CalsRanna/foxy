// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_addon_entity.dart';

final class BriefCreatureAddonEntity {
  final int guid;
  final int pathId;
  final int mount;
  final int emote;

  const BriefCreatureAddonEntity({
    this.guid = 0,
    this.pathId = 0,
    this.mount = 0,
    this.emote = 0,
  });

  factory BriefCreatureAddonEntity.fromJson(Map<String, dynamic> json) {
    return BriefCreatureAddonEntity(
      guid: json['guid'] == true
          ? 1
          : json['guid'] == false
          ? 0
          : (json['guid'] as num?)?.toInt() ?? 0,
      pathId: json['path_id'] == true
          ? 1
          : json['path_id'] == false
          ? 0
          : (json['path_id'] as num?)?.toInt() ?? 0,
      mount: json['mount'] == true
          ? 1
          : json['mount'] == false
          ? 0
          : (json['mount'] as num?)?.toInt() ?? 0,
      emote: json['emote'] == true
          ? 1
          : json['emote'] == false
          ? 0
          : (json['emote'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  int get hashCode => Object.hashAll([guid, pathId, mount, emote]);

  int get key => guid;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefCreatureAddonEntity &&
            guid == other.guid &&
            pathId == other.pathId &&
            mount == other.mount &&
            emote == other.emote;
  }

  @override
  String toString() {
    return 'BriefCreatureAddonEntity('
        'guid: $guid, '
        'pathId: $pathId, '
        'mount: $mount, '
        'emote: $emote'
        ')';
  }
}

mixin _CreatureAddonEntityMixin {
  @override
  int get hashCode {
    final self = this as CreatureAddonEntity;
    return Object.hashAll([
      self.runtimeType,
      self.guid,
      self.pathId,
      self.mount,
      self.bytes1,
      self.bytes2,
      self.emote,
      self.visibilityDistanceType,
      self.auras,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as CreatureAddonEntity;
    return identical(self, other) ||
        other is CreatureAddonEntity &&
            self.runtimeType == other.runtimeType &&
            self.guid == other.guid &&
            self.pathId == other.pathId &&
            self.mount == other.mount &&
            self.bytes1 == other.bytes1 &&
            self.bytes2 == other.bytes2 &&
            self.emote == other.emote &&
            self.visibilityDistanceType == other.visibilityDistanceType &&
            self.auras == other.auras;
  }

  CreatureAddonEntity copyWith({
    int? guid,
    int? pathId,
    int? mount,
    int? bytes1,
    int? bytes2,
    int? emote,
    int? visibilityDistanceType,
    String? auras,
  }) {
    final self = this as CreatureAddonEntity;
    return CreatureAddonEntity(
      guid: guid ?? self.guid,
      pathId: pathId ?? self.pathId,
      mount: mount ?? self.mount,
      bytes1: bytes1 ?? self.bytes1,
      bytes2: bytes2 ?? self.bytes2,
      emote: emote ?? self.emote,
      visibilityDistanceType:
          visibilityDistanceType ?? self.visibilityDistanceType,
      auras: auras ?? self.auras,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as CreatureAddonEntity;
    return {
      'guid': self.guid,
      'path_id': self.pathId,
      'mount': self.mount,
      'bytes1': self.bytes1,
      'bytes2': self.bytes2,
      'emote': self.emote,
      'visibilityDistanceType': self.visibilityDistanceType,
      'auras': self.auras,
    };
  }

  @override
  String toString() {
    final self = this as CreatureAddonEntity;
    return 'CreatureAddonEntity('
        'guid: ${self.guid}, '
        'pathId: ${self.pathId}, '
        'mount: ${self.mount}, '
        'bytes1: ${self.bytes1}, '
        'bytes2: ${self.bytes2}, '
        'emote: ${self.emote}, '
        'visibilityDistanceType: ${self.visibilityDistanceType}, '
        'auras: ${self.auras}'
        ')';
  }

  static CreatureAddonEntity fromJson(Map<String, dynamic> json) {
    return CreatureAddonEntity(
      guid: json['guid'] == true
          ? 1
          : json['guid'] == false
          ? 0
          : (json['guid'] as num?)?.toInt() ?? 0,
      pathId: json['path_id'] == true
          ? 1
          : json['path_id'] == false
          ? 0
          : (json['path_id'] as num?)?.toInt() ?? 0,
      mount: json['mount'] == true
          ? 1
          : json['mount'] == false
          ? 0
          : (json['mount'] as num?)?.toInt() ?? 0,
      bytes1: json['bytes1'] == true
          ? 1
          : json['bytes1'] == false
          ? 0
          : (json['bytes1'] as num?)?.toInt() ?? 0,
      bytes2: json['bytes2'] == true
          ? 1
          : json['bytes2'] == false
          ? 0
          : (json['bytes2'] as num?)?.toInt() ?? 0,
      emote: json['emote'] == true
          ? 1
          : json['emote'] == false
          ? 0
          : (json['emote'] as num?)?.toInt() ?? 0,
      visibilityDistanceType: json['visibilityDistanceType'] == true
          ? 1
          : json['visibilityDistanceType'] == false
          ? 0
          : (json['visibilityDistanceType'] as num?)?.toInt() ?? 0,
      auras: json['auras']?.toString(),
    );
  }
}
