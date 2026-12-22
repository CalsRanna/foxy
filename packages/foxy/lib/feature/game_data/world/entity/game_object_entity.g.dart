// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_object_entity.dart';

final class BriefGameObjectEntity {
  final int guid;
  final int id;
  final int mapId;
  final int zoneId;
  final int areaId;
  final double positionX;
  final double positionY;
  final double positionZ;
  final int spawnTimeSecs;
  final String templateName;

  const BriefGameObjectEntity({
    this.guid = 0,
    this.id = 0,
    this.mapId = 0,
    this.zoneId = 0,
    this.areaId = 0,
    this.positionX = 0.0,
    this.positionY = 0.0,
    this.positionZ = 0.0,
    this.spawnTimeSecs = 0,
    this.templateName = '',
  });

  factory BriefGameObjectEntity.fromJson(Map<String, dynamic> json) {
    return BriefGameObjectEntity(
      guid: json['guid'] == true
          ? 1
          : json['guid'] == false
          ? 0
          : (json['guid'] as num?)?.toInt() ?? 0,
      id: json['id'] == true
          ? 1
          : json['id'] == false
          ? 0
          : (json['id'] as num?)?.toInt() ?? 0,
      mapId: json['map'] == true
          ? 1
          : json['map'] == false
          ? 0
          : (json['map'] as num?)?.toInt() ?? 0,
      zoneId: json['zoneId'] == true
          ? 1
          : json['zoneId'] == false
          ? 0
          : (json['zoneId'] as num?)?.toInt() ?? 0,
      areaId: json['areaId'] == true
          ? 1
          : json['areaId'] == false
          ? 0
          : (json['areaId'] as num?)?.toInt() ?? 0,
      positionX: (json['position_x'] as num?)?.toDouble() ?? 0.0,
      positionY: (json['position_y'] as num?)?.toDouble() ?? 0.0,
      positionZ: (json['position_z'] as num?)?.toDouble() ?? 0.0,
      spawnTimeSecs: json['spawntimesecs'] == true
          ? 1
          : json['spawntimesecs'] == false
          ? 0
          : (json['spawntimesecs'] as num?)?.toInt() ?? 0,
      templateName: json['templateName']?.toString() ?? '',
    );
  }

  @override
  int get hashCode => Object.hashAll([
    guid,
    id,
    mapId,
    zoneId,
    areaId,
    positionX,
    positionY,
    positionZ,
    spawnTimeSecs,
    templateName,
  ]);

  int get key => guid;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BriefGameObjectEntity &&
            guid == other.guid &&
            id == other.id &&
            mapId == other.mapId &&
            zoneId == other.zoneId &&
            areaId == other.areaId &&
            positionX == other.positionX &&
            positionY == other.positionY &&
            positionZ == other.positionZ &&
            spawnTimeSecs == other.spawnTimeSecs &&
            templateName == other.templateName;
  }

  @override
  String toString() {
    return 'BriefGameObjectEntity('
        'guid: $guid, '
        'id: $id, '
        'mapId: $mapId, '
        'zoneId: $zoneId, '
        'areaId: $areaId, '
        'positionX: $positionX, '
        'positionY: $positionY, '
        'positionZ: $positionZ, '
        'spawnTimeSecs: $spawnTimeSecs, '
        'templateName: $templateName'
        ')';
  }
}

mixin _GameObjectEntityMixin {
  @override
  int get hashCode {
    final self = this as GameObjectEntity;
    return Object.hashAll([
      self.runtimeType,
      self.guid,
      self.id,
      self.mapId,
      self.zoneId,
      self.areaId,
      self.spawnMask,
      self.phaseMask,
      self.positionX,
      self.positionY,
      self.positionZ,
      self.orientation,
      self.rotation0,
      self.rotation1,
      self.rotation2,
      self.rotation3,
      self.spawnTimeSecs,
      self.animProgress,
      self.state,
      self.scriptName,
      self.verifiedBuild,
      self.spawnComment,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as GameObjectEntity;
    return identical(self, other) ||
        other is GameObjectEntity &&
            self.runtimeType == other.runtimeType &&
            self.guid == other.guid &&
            self.id == other.id &&
            self.mapId == other.mapId &&
            self.zoneId == other.zoneId &&
            self.areaId == other.areaId &&
            self.spawnMask == other.spawnMask &&
            self.phaseMask == other.phaseMask &&
            self.positionX == other.positionX &&
            self.positionY == other.positionY &&
            self.positionZ == other.positionZ &&
            self.orientation == other.orientation &&
            self.rotation0 == other.rotation0 &&
            self.rotation1 == other.rotation1 &&
            self.rotation2 == other.rotation2 &&
            self.rotation3 == other.rotation3 &&
            self.spawnTimeSecs == other.spawnTimeSecs &&
            self.animProgress == other.animProgress &&
            self.state == other.state &&
            self.scriptName == other.scriptName &&
            self.verifiedBuild == other.verifiedBuild &&
            self.spawnComment == other.spawnComment;
  }

  GameObjectEntity copyWith({
    int? guid,
    int? id,
    int? mapId,
    int? zoneId,
    int? areaId,
    int? spawnMask,
    int? phaseMask,
    double? positionX,
    double? positionY,
    double? positionZ,
    double? orientation,
    double? rotation0,
    double? rotation1,
    double? rotation2,
    double? rotation3,
    int? spawnTimeSecs,
    int? animProgress,
    int? state,
    String? scriptName,
    int? verifiedBuild,
    String? spawnComment,
  }) {
    final self = this as GameObjectEntity;
    return GameObjectEntity(
      guid: guid ?? self.guid,
      id: id ?? self.id,
      mapId: mapId ?? self.mapId,
      zoneId: zoneId ?? self.zoneId,
      areaId: areaId ?? self.areaId,
      spawnMask: spawnMask ?? self.spawnMask,
      phaseMask: phaseMask ?? self.phaseMask,
      positionX: positionX ?? self.positionX,
      positionY: positionY ?? self.positionY,
      positionZ: positionZ ?? self.positionZ,
      orientation: orientation ?? self.orientation,
      rotation0: rotation0 ?? self.rotation0,
      rotation1: rotation1 ?? self.rotation1,
      rotation2: rotation2 ?? self.rotation2,
      rotation3: rotation3 ?? self.rotation3,
      spawnTimeSecs: spawnTimeSecs ?? self.spawnTimeSecs,
      animProgress: animProgress ?? self.animProgress,
      state: state ?? self.state,
      scriptName: scriptName ?? self.scriptName,
      verifiedBuild: verifiedBuild ?? self.verifiedBuild,
      spawnComment: spawnComment ?? self.spawnComment,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as GameObjectEntity;
    return {
      'guid': self.guid,
      'id': self.id,
      'map': self.mapId,
      'zoneId': self.zoneId,
      'areaId': self.areaId,
      'spawnMask': self.spawnMask,
      'phaseMask': self.phaseMask,
      'position_x': self.positionX,
      'position_y': self.positionY,
      'position_z': self.positionZ,
      'orientation': self.orientation,
      'rotation0': self.rotation0,
      'rotation1': self.rotation1,
      'rotation2': self.rotation2,
      'rotation3': self.rotation3,
      'spawntimesecs': self.spawnTimeSecs,
      'animprogress': self.animProgress,
      'state': self.state,
      'ScriptName': self.scriptName,
      'VerifiedBuild': self.verifiedBuild,
      'Comment': self.spawnComment,
    };
  }

  @override
  String toString() {
    final self = this as GameObjectEntity;
    return 'GameObjectEntity('
        'guid: ${self.guid}, '
        'id: ${self.id}, '
        'mapId: ${self.mapId}, '
        'zoneId: ${self.zoneId}, '
        'areaId: ${self.areaId}, '
        'spawnMask: ${self.spawnMask}, '
        'phaseMask: ${self.phaseMask}, '
        'positionX: ${self.positionX}, '
        'positionY: ${self.positionY}, '
        'positionZ: ${self.positionZ}, '
        'orientation: ${self.orientation}, '
        'rotation0: ${self.rotation0}, '
        'rotation1: ${self.rotation1}, '
        'rotation2: ${self.rotation2}, '
        'rotation3: ${self.rotation3}, '
        'spawnTimeSecs: ${self.spawnTimeSecs}, '
        'animProgress: ${self.animProgress}, '
        'state: ${self.state}, '
        'scriptName: ${self.scriptName}, '
        'verifiedBuild: ${self.verifiedBuild}, '
        'spawnComment: ${self.spawnComment}'
        ')';
  }

  static GameObjectEntity fromJson(Map<String, dynamic> json) {
    return GameObjectEntity(
      guid: json['guid'] == true
          ? 1
          : json['guid'] == false
          ? 0
          : (json['guid'] as num?)?.toInt() ?? 0,
      id: json['id'] == true
          ? 1
          : json['id'] == false
          ? 0
          : (json['id'] as num?)?.toInt() ?? 0,
      mapId: json['map'] == true
          ? 1
          : json['map'] == false
          ? 0
          : (json['map'] as num?)?.toInt() ?? 0,
      zoneId: json['zoneId'] == true
          ? 1
          : json['zoneId'] == false
          ? 0
          : (json['zoneId'] as num?)?.toInt() ?? 0,
      areaId: json['areaId'] == true
          ? 1
          : json['areaId'] == false
          ? 0
          : (json['areaId'] as num?)?.toInt() ?? 0,
      spawnMask: json['spawnMask'] == true
          ? 1
          : json['spawnMask'] == false
          ? 0
          : (json['spawnMask'] as num?)?.toInt() ?? 1,
      phaseMask: json['phaseMask'] == true
          ? 1
          : json['phaseMask'] == false
          ? 0
          : (json['phaseMask'] as num?)?.toInt() ?? 1,
      positionX: (json['position_x'] as num?)?.toDouble() ?? 0.0,
      positionY: (json['position_y'] as num?)?.toDouble() ?? 0.0,
      positionZ: (json['position_z'] as num?)?.toDouble() ?? 0.0,
      orientation: (json['orientation'] as num?)?.toDouble() ?? 0.0,
      rotation0: (json['rotation0'] as num?)?.toDouble() ?? 0.0,
      rotation1: (json['rotation1'] as num?)?.toDouble() ?? 0.0,
      rotation2: (json['rotation2'] as num?)?.toDouble() ?? 0.0,
      rotation3: (json['rotation3'] as num?)?.toDouble() ?? 0.0,
      spawnTimeSecs: json['spawntimesecs'] == true
          ? 1
          : json['spawntimesecs'] == false
          ? 0
          : (json['spawntimesecs'] as num?)?.toInt() ?? 0,
      animProgress: json['animprogress'] == true
          ? 1
          : json['animprogress'] == false
          ? 0
          : (json['animprogress'] as num?)?.toInt() ?? 0,
      state: json['state'] == true
          ? 1
          : json['state'] == false
          ? 0
          : (json['state'] as num?)?.toInt() ?? 0,
      scriptName: json['ScriptName']?.toString(),
      verifiedBuild: json['VerifiedBuild'] == true
          ? 1
          : json['VerifiedBuild'] == false
          ? 0
          : (json['VerifiedBuild'] as num?)?.toInt(),
      spawnComment: json['Comment']?.toString(),
    );
  }
}
