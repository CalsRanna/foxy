import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';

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
    FoxyDefaults.metadataMenuCreatureTemplateTitle,
    table: 'creature_template',
    column: 'entry',
  )
  @FoxyFullField('id')
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataCreatureMapId,
    table: 'foxy.dbc_map',
    column: 'ID',
  )
  @FoxyFullField('map')
  final int mapId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataMenuAreaTableTitle,
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('zoneId')
  final int zoneId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataCreatureAreaId,
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('areaId')
  final int areaId;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataCreatureSpawnMask,
    flags: ConditionValueConfig.conditionSpawnMaskFlags,
    description: FoxyDefaults.metadataCreatureSpawnMaskDescription,
  )
  @FoxyFullField('spawnMask')
  final int spawnMask;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreaturePhaseMask,
    specialValues: {
      1: FoxyDefaults.metadataCreaturePhaseMaskSpecialValues,
      65535: FoxyDefaults.metadataCreaturePhaseMaskSpecialValues2,
    },
    description: FoxyDefaults.metadataCreaturePhaseMaskDescription,
  )
  @FoxyFullField('phaseMask')
  final int phaseMask;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureEquipmentId,
    specialValues: {
      -1: FoxyDefaults.metadataCreatureEquipmentIdSpecialValues,
      0: FoxyDefaults.metadataCreatureEquipmentIdSpecialValues2,
    },
    description: FoxyDefaults.metadataCreatureEquipmentIdDescription,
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
    FoxyDefaults.metadataCreatureOrientation,
    description: FoxyDefaults.metadataCreatureOrientationDescription,
  )
  @FoxyFullField('orientation')
  final double orientation;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureSpawnTimeSecs,
    description: FoxyDefaults.metadataCreatureSpawnTimeSecsDescription,
  )
  @FoxyFullField('spawntimesecs')
  final int spawnTimeSecs;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureWanderDistance,
    description: FoxyDefaults.metadataCreatureWanderDistanceDescription,
  )
  @FoxyFullField('wander_distance')
  final double wanderDistance;

  @FoxyFullField('currentwaypoint')
  final int currentWaypoint;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureCurHealth,
    specialValues: {0: FoxyDefaults.metadataCreatureCurHealthSpecialValues},
    description: FoxyDefaults.metadataCreatureCurHealthDescription,
  )
  @FoxyFullField('curhealth')
  final int curHealth;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureCurMana,
    specialValues: {0: FoxyDefaults.metadataCreatureCurManaSpecialValues},
    description: FoxyDefaults.metadataCreatureCurManaDescription,
  )
  @FoxyFullField('curmana')
  final int curMana;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataCreatureMovementType,
    values: CreatureEnums.movementTypeOptions,
  )
  @FoxyFullField('MovementType')
  final int movementType;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataCreatureNpcFlag,
    flags: CreatureFlags.npcFlagOptions,
  )
  @FoxyFullField('npcflag')
  final int npcFlag;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataCreatureUnitFlags,
    flags: CreatureFlags.unitFlagOptions,
  )
  @FoxyFullField('unit_flags')
  final int unitFlags;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataCreatureDynamicFlags,
    flags: CreatureFlags.dynamicFlagOptions,
  )
  @FoxyFullField('dynamicflags')
  final int dynamicFlags;

  @FoxyFullField('ScriptName')
  final String? scriptName;

  @FoxyFullField('VerifiedBuild')
  final int? verifiedBuild;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataCreatureCreateObject,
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
