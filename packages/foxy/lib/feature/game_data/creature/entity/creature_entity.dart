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
    FoxyMetadataMessages.menuCreatureTemplateTitle,
    table: 'creature_template',
    column: 'entry',
  )
  @FoxyFullField('id')
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.creatureMapId,
    table: 'foxy.dbc_map',
    column: 'ID',
  )
  @FoxyFullField('map')
  final int mapId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.menuAreaTableTitle,
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('zoneId')
  final int zoneId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.creatureAreaId,
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('areaId')
  final int areaId;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.creatureSpawnMask,
    flags: ConditionValueConfig.conditionSpawnMaskFlags,
    description: FoxyMetadataMessages.creatureSpawnMaskDescription,
  )
  @FoxyFullField('spawnMask')
  final int spawnMask;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creaturePhaseMask,
    specialValues: {
      1: FoxyMetadataMessages.creaturePhaseMaskSpecialValues,
      65535: FoxyMetadataMessages.creatureVisibleInAllPhases,
    },
    description: FoxyMetadataMessages.creaturePhaseMaskDescription,
  )
  @FoxyFullField('phaseMask')
  final int phaseMask;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureEquipmentId,
    specialValues: {
      -1: FoxyMetadataMessages.creatureEquipmentIdSpecialValues,
      0: FoxyMetadataMessages.creatureUnarmed,
    },
    description: FoxyMetadataMessages.creatureEquipmentIdDescription,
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
    FoxyMetadataMessages.creatureOrientation,
    description: FoxyMetadataMessages.creatureOrientationDescription,
  )
  @FoxyFullField('orientation')
  final double orientation;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureSpawnTimeSecs,
    description: FoxyMetadataMessages.creatureSpawnTimeSecsDescription,
  )
  @FoxyFullField('spawntimesecs')
  final int spawnTimeSecs;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureWanderDistance,
    description: FoxyMetadataMessages.creatureWanderDistanceDescription,
  )
  @FoxyFullField('wander_distance')
  final double wanderDistance;

  @FoxyFullField('currentwaypoint')
  final int currentWaypoint;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureCurHealth,
    specialValues: {0: FoxyMetadataMessages.creatureCurHealthSpecialValues},
    description: FoxyMetadataMessages.creatureCurHealthDescription,
  )
  @FoxyFullField('curhealth')
  final int curHealth;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureCurMana,
    specialValues: {0: FoxyMetadataMessages.creatureCurManaSpecialValues},
    description: FoxyMetadataMessages.creatureCurManaDescription,
  )
  @FoxyFullField('curmana')
  final int curMana;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureMovementType,
    values: CreatureEnums.movementTypeOptions,
  )
  @FoxyFullField('MovementType')
  final int movementType;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.creatureNpcFlag,
    flags: CreatureFlags.npcFlagOptions,
  )
  @FoxyFullField('npcflag')
  final int npcFlag;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.creatureUnitFlags,
    flags: CreatureFlags.unitFlagOptions,
  )
  @FoxyFullField('unit_flags')
  final int unitFlags;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.creatureDynamicFlags,
    flags: CreatureFlags.dynamicFlagOptions,
  )
  @FoxyFullField('dynamicflags')
  final int dynamicFlags;

  @FoxyFullField('ScriptName')
  final String? scriptName;

  @FoxyFullField('VerifiedBuild')
  final int? verifiedBuild;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureCreateObject,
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
