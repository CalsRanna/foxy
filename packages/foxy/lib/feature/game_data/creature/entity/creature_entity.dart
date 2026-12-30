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
    FoxyConstMessages.metadataMenuCreatureTemplateTitle,
    table: 'creature_template',
    column: 'entry',
  )
  @FoxyFullField('id')
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureMapId,
    table: 'foxy.dbc_map',
    column: 'ID',
  )
  @FoxyFullField('map')
  final int mapId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuAreaTableTitle,
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('zoneId')
  final int zoneId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureAreaId,
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('areaId')
  final int areaId;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataCreatureSpawnMask,
    flags: ConditionValueConfig.conditionSpawnMaskFlags,
    description: FoxyConstMessages.metadataCreatureSpawnMaskDescription,
  )
  @FoxyFullField('spawnMask')
  final int spawnMask;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreaturePhaseMask,
    specialValues: {
      1: FoxyConstMessages.metadataCreaturePhaseMaskSpecialValues,
      65535: FoxyConstMessages.metadataCreatureVisibleInAllPhases,
    },
    description: FoxyConstMessages.metadataCreaturePhaseMaskDescription,
  )
  @FoxyFullField('phaseMask')
  final int phaseMask;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureEquipmentId,
    specialValues: {
      -1: FoxyConstMessages.metadataCreatureEquipmentIdSpecialValues,
      0: FoxyConstMessages.metadataCreatureUnarmed,
    },
    description: FoxyConstMessages.metadataCreatureEquipmentIdDescription,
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
    FoxyConstMessages.metadataCreatureOrientation,
    description: FoxyConstMessages.metadataCreatureOrientationDescription,
  )
  @FoxyFullField('orientation')
  final double orientation;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureSpawnTimeSecs,
    description: FoxyConstMessages.metadataCreatureSpawnTimeSecsDescription,
  )
  @FoxyFullField('spawntimesecs')
  final int spawnTimeSecs;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureWanderDistance,
    description: FoxyConstMessages.metadataCreatureWanderDistanceDescription,
  )
  @FoxyFullField('wander_distance')
  final double wanderDistance;

  @FoxyFullField('currentwaypoint')
  final int currentWaypoint;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureCurHealth,
    specialValues: {
      0: FoxyConstMessages.metadataCreatureCurHealthSpecialValues,
    },
    description: FoxyConstMessages.metadataCreatureCurHealthDescription,
  )
  @FoxyFullField('curhealth')
  final int curHealth;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureCurMana,
    specialValues: {0: FoxyConstMessages.metadataCreatureCurManaSpecialValues},
    description: FoxyConstMessages.metadataCreatureCurManaDescription,
  )
  @FoxyFullField('curmana')
  final int curMana;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureMovementType,
    values: CreatureEnums.movementTypeOptions,
  )
  @FoxyFullField('MovementType')
  final int movementType;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataCreatureNpcFlag,
    flags: CreatureFlags.npcFlagOptions,
  )
  @FoxyFullField('npcflag')
  final int npcFlag;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataCreatureUnitFlags,
    flags: CreatureFlags.unitFlagOptions,
  )
  @FoxyFullField('unit_flags')
  final int unitFlags;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataCreatureDynamicFlags,
    flags: CreatureFlags.dynamicFlagOptions,
  )
  @FoxyFullField('dynamicflags')
  final int dynamicFlags;

  @FoxyFullField('ScriptName')
  final String? scriptName;

  @FoxyFullField('VerifiedBuild')
  final int? verifiedBuild;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureCreateObject,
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
