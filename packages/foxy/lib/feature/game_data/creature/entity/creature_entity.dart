import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'creature_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('templateName')
@FoxyFullEntity()
class CreatureEntity with _CreatureEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('guid', key: true)
  final int guid;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataMenuCreatureTemplateTitle,
    table: 'creature_template',
    column: 'entry',
  )
  @FoxyFullField('id')
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataCreatureMapId,
    table: 'foxy.dbc_map',
    column: 'ID',
  )
  @FoxyFullField('map')
  final int mapId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataMenuAreaTableTitle,
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('zoneId')
  final int zoneId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataCreatureAreaId,
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('areaId')
  final int areaId;

  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataCreatureSpawnMask,
    flags: ConditionValueConfig.conditionSpawnMaskFlags,
    description: FoxyMsg.metadataCreatureSpawnMaskDescription,
  )
  @FoxyFullField('spawnMask')
  final int spawnMask;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreaturePhaseMask,
    specialValues: {
      1: FoxyMsg.metadataCreaturePhaseMaskSpecialValues,
      65535: FoxyMsg.metadataCreaturePhaseMaskSpecialValues2,
    },
    description: FoxyMsg.metadataCreaturePhaseMaskDescription,
  )
  @FoxyFullField('phaseMask')
  final int phaseMask;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureEquipmentId,
    specialValues: {
      -1: FoxyMsg.metadataCreatureEquipmentIdSpecialValues,
      0: FoxyMsg.metadataCreatureEquipmentIdSpecialValues2,
    },
    description: FoxyMsg.metadataCreatureEquipmentIdDescription,
  )
  @FoxyFullField('equipment_id')
  final int equipmentId;

  @FoxyBriefField()
  @FoxyFullField('position_x')
  final double positionX;

  @FoxyBriefField()
  @FoxyFullField('position_y')
  final double positionY;

  @FoxyBriefField()
  @FoxyFullField('position_z')
  final double positionZ;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureOrientation,
    description: FoxyMsg.metadataCreatureOrientationDescription,
  )
  @FoxyFullField('orientation')
  final double orientation;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureSpawnTimeSecs,
    description: FoxyMsg.metadataCreatureSpawnTimeSecsDescription,
  )
  @FoxyFullField('spawntimesecs')
  final int spawnTimeSecs;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureWanderDistance,
    description: FoxyMsg.metadataCreatureWanderDistanceDescription,
  )
  @FoxyFullField('wander_distance')
  final double wanderDistance;

  @FoxyFullField('currentwaypoint')
  final int currentWaypoint;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureCurHealth,
    specialValues: {0: FoxyMsg.metadataCreatureCurHealthSpecialValues},
    description: FoxyMsg.metadataCreatureCurHealthDescription,
  )
  @FoxyFullField('curhealth')
  final int curHealth;

  @FoxyFieldMeaning.number(
    FoxyMsg.metadataCreatureCurMana,
    specialValues: {0: FoxyMsg.metadataCreatureCurManaSpecialValues},
    description: FoxyMsg.metadataCreatureCurManaDescription,
  )
  @FoxyFullField('curmana')
  final int curMana;

  @FoxyFieldMeaning.enumValues(
    FoxyMsg.metadataCreatureMovementType,
    values: CreatureEnums.movementTypeOptions,
  )
  @FoxyFullField('MovementType')
  final int movementType;

  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataCreatureNpcFlag,
    flags: CreatureFlags.npcFlagOptions,
  )
  @FoxyFullField('npcflag')
  final int npcFlag;

  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataCreatureUnitFlags,
    flags: CreatureFlags.unitFlagOptions,
  )
  @FoxyFullField('unit_flags')
  final int unitFlags;

  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataCreatureDynamicFlags,
    flags: CreatureFlags.dynamicFlagOptions,
  )
  @FoxyFullField('dynamicflags')
  final int dynamicFlags;

  @FoxyFullField('ScriptName')
  final String? scriptName;

  @FoxyFullField('VerifiedBuild')
  final int? verifiedBuild;

  @FoxyFieldMeaning.enumValues(
    FoxyMsg.metadataCreatureCreateObject,
    values: CreatureEnums.booleanOptions,
  )
  @FoxyFullField('CreateObject')
  final int createObject;

  @FoxyFullField('Comment')
  final String? spawnComment;

  const CreatureEntity({
    this.guid = 0,
    this.id = 0,
    this.mapId = 0,
    this.zoneId = 0,
    this.areaId = 0,
    this.spawnMask = 1,
    this.phaseMask = 1,
    this.equipmentId = 0,
    this.positionX = 0,
    this.positionY = 0,
    this.positionZ = 0,
    this.orientation = 0,
    this.spawnTimeSecs = 120,
    this.wanderDistance = 0,
    this.currentWaypoint = 0,
    this.curHealth = 1,
    this.curMana = 0,
    this.movementType = 0,
    this.npcFlag = 0,
    this.unitFlags = 0,
    this.dynamicFlags = 0,
    this.scriptName,
    this.verifiedBuild,
    this.createObject = 0,
    this.spawnComment,
  });

  factory CreatureEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureEntityMixin.fromJson(json);
}
