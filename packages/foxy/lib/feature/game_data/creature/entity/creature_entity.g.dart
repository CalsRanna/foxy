// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_entity.dart';

final class BriefCreatureEntity {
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

  const BriefCreatureEntity({
    this.guid = 0,
    this.id = 0,
    this.mapId = 0,
    this.zoneId = 0,
    this.areaId = 0,
    this.positionX = 0.0,
    this.positionY = 0.0,
    this.positionZ = 0.0,
    this.spawnTimeSecs = 120,
    this.templateName = '',
  });

  factory BriefCreatureEntity.fromJson(Map<String, dynamic> json) {
    return BriefCreatureEntity(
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
          : (json['spawntimesecs'] as num?)?.toInt() ?? 120,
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
        other is BriefCreatureEntity &&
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
    return 'BriefCreatureEntity('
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

mixin _CreatureEntityMixin {
  @override
  int get hashCode {
    final self = this as CreatureEntity;
    return Object.hashAll([
      self.runtimeType,
      self.guid,
      self.id,
      self.mapId,
      self.zoneId,
      self.areaId,
      self.spawnMask,
      self.phaseMask,
      self.equipmentId,
      self.positionX,
      self.positionY,
      self.positionZ,
      self.orientation,
      self.spawnTimeSecs,
      self.wanderDistance,
      self.currentWaypoint,
      self.curHealth,
      self.curMana,
      self.movementType,
      self.npcFlag,
      self.unitFlags,
      self.dynamicFlags,
      self.scriptName,
      self.verifiedBuild,
      self.createObject,
      self.spawnComment,
    ]);
  }

  @override
  bool operator ==(Object other) {
    final self = this as CreatureEntity;
    return identical(self, other) ||
        other is CreatureEntity &&
            self.runtimeType == other.runtimeType &&
            self.guid == other.guid &&
            self.id == other.id &&
            self.mapId == other.mapId &&
            self.zoneId == other.zoneId &&
            self.areaId == other.areaId &&
            self.spawnMask == other.spawnMask &&
            self.phaseMask == other.phaseMask &&
            self.equipmentId == other.equipmentId &&
            self.positionX == other.positionX &&
            self.positionY == other.positionY &&
            self.positionZ == other.positionZ &&
            self.orientation == other.orientation &&
            self.spawnTimeSecs == other.spawnTimeSecs &&
            self.wanderDistance == other.wanderDistance &&
            self.currentWaypoint == other.currentWaypoint &&
            self.curHealth == other.curHealth &&
            self.curMana == other.curMana &&
            self.movementType == other.movementType &&
            self.npcFlag == other.npcFlag &&
            self.unitFlags == other.unitFlags &&
            self.dynamicFlags == other.dynamicFlags &&
            self.scriptName == other.scriptName &&
            self.verifiedBuild == other.verifiedBuild &&
            self.createObject == other.createObject &&
            self.spawnComment == other.spawnComment;
  }

  CreatureEntity copyWith({
    int? guid,
    int? id,
    int? mapId,
    int? zoneId,
    int? areaId,
    int? spawnMask,
    int? phaseMask,
    int? equipmentId,
    double? positionX,
    double? positionY,
    double? positionZ,
    double? orientation,
    int? spawnTimeSecs,
    double? wanderDistance,
    int? currentWaypoint,
    int? curHealth,
    int? curMana,
    int? movementType,
    int? npcFlag,
    int? unitFlags,
    int? dynamicFlags,
    String? scriptName,
    int? verifiedBuild,
    int? createObject,
    String? spawnComment,
  }) {
    final self = this as CreatureEntity;
    return CreatureEntity(
      guid: guid ?? self.guid,
      id: id ?? self.id,
      mapId: mapId ?? self.mapId,
      zoneId: zoneId ?? self.zoneId,
      areaId: areaId ?? self.areaId,
      spawnMask: spawnMask ?? self.spawnMask,
      phaseMask: phaseMask ?? self.phaseMask,
      equipmentId: equipmentId ?? self.equipmentId,
      positionX: positionX ?? self.positionX,
      positionY: positionY ?? self.positionY,
      positionZ: positionZ ?? self.positionZ,
      orientation: orientation ?? self.orientation,
      spawnTimeSecs: spawnTimeSecs ?? self.spawnTimeSecs,
      wanderDistance: wanderDistance ?? self.wanderDistance,
      currentWaypoint: currentWaypoint ?? self.currentWaypoint,
      curHealth: curHealth ?? self.curHealth,
      curMana: curMana ?? self.curMana,
      movementType: movementType ?? self.movementType,
      npcFlag: npcFlag ?? self.npcFlag,
      unitFlags: unitFlags ?? self.unitFlags,
      dynamicFlags: dynamicFlags ?? self.dynamicFlags,
      scriptName: scriptName ?? self.scriptName,
      verifiedBuild: verifiedBuild ?? self.verifiedBuild,
      createObject: createObject ?? self.createObject,
      spawnComment: spawnComment ?? self.spawnComment,
    );
  }

  Map<String, dynamic> toJson() {
    final self = this as CreatureEntity;
    return {
      'guid': self.guid,
      'id': self.id,
      'map': self.mapId,
      'zoneId': self.zoneId,
      'areaId': self.areaId,
      'spawnMask': self.spawnMask,
      'phaseMask': self.phaseMask,
      'equipment_id': self.equipmentId,
      'position_x': self.positionX,
      'position_y': self.positionY,
      'position_z': self.positionZ,
      'orientation': self.orientation,
      'spawntimesecs': self.spawnTimeSecs,
      'wander_distance': self.wanderDistance,
      'currentwaypoint': self.currentWaypoint,
      'curhealth': self.curHealth,
      'curmana': self.curMana,
      'MovementType': self.movementType,
      'npcflag': self.npcFlag,
      'unit_flags': self.unitFlags,
      'dynamicflags': self.dynamicFlags,
      'ScriptName': self.scriptName,
      'VerifiedBuild': self.verifiedBuild,
      'CreateObject': self.createObject,
      'Comment': self.spawnComment,
    };
  }

  @override
  String toString() {
    final self = this as CreatureEntity;
    return 'CreatureEntity('
        'guid: ${self.guid}, '
        'id: ${self.id}, '
        'mapId: ${self.mapId}, '
        'zoneId: ${self.zoneId}, '
        'areaId: ${self.areaId}, '
        'spawnMask: ${self.spawnMask}, '
        'phaseMask: ${self.phaseMask}, '
        'equipmentId: ${self.equipmentId}, '
        'positionX: ${self.positionX}, '
        'positionY: ${self.positionY}, '
        'positionZ: ${self.positionZ}, '
        'orientation: ${self.orientation}, '
        'spawnTimeSecs: ${self.spawnTimeSecs}, '
        'wanderDistance: ${self.wanderDistance}, '
        'currentWaypoint: ${self.currentWaypoint}, '
        'curHealth: ${self.curHealth}, '
        'curMana: ${self.curMana}, '
        'movementType: ${self.movementType}, '
        'npcFlag: ${self.npcFlag}, '
        'unitFlags: ${self.unitFlags}, '
        'dynamicFlags: ${self.dynamicFlags}, '
        'scriptName: ${self.scriptName}, '
        'verifiedBuild: ${self.verifiedBuild}, '
        'createObject: ${self.createObject}, '
        'spawnComment: ${self.spawnComment}'
        ')';
  }

  static CreatureEntity fromJson(Map<String, dynamic> json) {
    return CreatureEntity(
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
      equipmentId: json['equipment_id'] == true
          ? 1
          : json['equipment_id'] == false
          ? 0
          : (json['equipment_id'] as num?)?.toInt() ?? 0,
      positionX: (json['position_x'] as num?)?.toDouble() ?? 0.0,
      positionY: (json['position_y'] as num?)?.toDouble() ?? 0.0,
      positionZ: (json['position_z'] as num?)?.toDouble() ?? 0.0,
      orientation: (json['orientation'] as num?)?.toDouble() ?? 0.0,
      spawnTimeSecs: json['spawntimesecs'] == true
          ? 1
          : json['spawntimesecs'] == false
          ? 0
          : (json['spawntimesecs'] as num?)?.toInt() ?? 120,
      wanderDistance: (json['wander_distance'] as num?)?.toDouble() ?? 0.0,
      currentWaypoint: json['currentwaypoint'] == true
          ? 1
          : json['currentwaypoint'] == false
          ? 0
          : (json['currentwaypoint'] as num?)?.toInt() ?? 0,
      curHealth: json['curhealth'] == true
          ? 1
          : json['curhealth'] == false
          ? 0
          : (json['curhealth'] as num?)?.toInt() ?? 1,
      curMana: json['curmana'] == true
          ? 1
          : json['curmana'] == false
          ? 0
          : (json['curmana'] as num?)?.toInt() ?? 0,
      movementType: json['MovementType'] == true
          ? 1
          : json['MovementType'] == false
          ? 0
          : (json['MovementType'] as num?)?.toInt() ?? 0,
      npcFlag: json['npcflag'] == true
          ? 1
          : json['npcflag'] == false
          ? 0
          : (json['npcflag'] as num?)?.toInt() ?? 0,
      unitFlags: json['unit_flags'] == true
          ? 1
          : json['unit_flags'] == false
          ? 0
          : (json['unit_flags'] as num?)?.toInt() ?? 0,
      dynamicFlags: json['dynamicflags'] == true
          ? 1
          : json['dynamicflags'] == false
          ? 0
          : (json['dynamicflags'] as num?)?.toInt() ?? 0,
      scriptName: json['ScriptName']?.toString(),
      verifiedBuild: json['VerifiedBuild'] == true
          ? 1
          : json['VerifiedBuild'] == false
          ? 0
          : (json['VerifiedBuild'] as num?)?.toInt(),
      createObject: json['CreateObject'] == true
          ? 1
          : json['CreateObject'] == false
          ? 0
          : (json['CreateObject'] as num?)?.toInt() ?? 0,
      spawnComment: json['Comment']?.toString(),
    );
  }
}
