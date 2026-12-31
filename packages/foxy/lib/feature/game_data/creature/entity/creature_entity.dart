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
    FoxyMetadataMenuMessages.creatureTemplateTitle,
    table: 'creature_template',
    column: 'entry',
  )
  @FoxyFullField('id')
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureMapId,
    table: 'foxy.dbc_map',
    column: 'ID',
  )
  @FoxyFullField('map')
  final int mapId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMenuMessages.areaTableTitle,
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('zoneId')
  final int zoneId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureAreaId,
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('areaId')
  final int areaId;

  @FoxyFieldMeaning.flags(
    FoxyMetadataCreatureMessages.creatureSpawnMask,
    flags: ConditionValueConfig.conditionSpawnMaskFlags,
    description: FoxyMetadataCreatureMessages.creatureSpawnMaskDescription,
  )
  @FoxyFullField('spawnMask')
  final int spawnMask;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creaturePhaseMask,
    specialValues: {
      1: FoxyMetadataCreatureMessages.creaturePhaseMaskSpecialValues,
      65535: FoxyMetadataCreatureMessages.creatureVisibleInAllPhases,
    },
    description: FoxyMetadataCreatureMessages.creaturePhaseMaskDescription,
  )
  @FoxyFullField('phaseMask')
  final int phaseMask;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureEquipmentId,
    specialValues: {
      -1: FoxyMetadataCreatureMessages.creatureEquipmentIdSpecialValues,
      0: FoxyMetadataCreatureMessages.creatureUnarmed,
    },
    description: FoxyMetadataCreatureMessages.creatureEquipmentIdDescription,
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
    FoxyMetadataCreatureMessages.creatureOrientation,
    description: FoxyMetadataCreatureMessages.creatureOrientationDescription,
  )
  @FoxyFullField('orientation')
  final double orientation;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureSpawnTimeSecs,
    description: FoxyMetadataCreatureMessages.creatureSpawnTimeSecsDescription,
  )
  @FoxyFullField('spawntimesecs')
  final int spawnTimeSecs;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureWanderDistance,
    description: FoxyMetadataCreatureMessages.creatureWanderDistanceDescription,
  )
  @FoxyFullField('wander_distance')
  final double wanderDistance;

  @FoxyFullField('currentwaypoint')
  final int currentWaypoint;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureCurHealth,
    specialValues: {
      0: FoxyMetadataCreatureMessages.creatureCurHealthSpecialValues,
    },
    description: FoxyMetadataCreatureMessages.creatureCurHealthDescription,
  )
  @FoxyFullField('curhealth')
  final int curHealth;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureCurMana,
    specialValues: {
      0: FoxyMetadataCreatureMessages.creatureCurManaSpecialValues,
    },
    description: FoxyMetadataCreatureMessages.creatureCurManaDescription,
  )
  @FoxyFullField('curmana')
  final int curMana;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.creatureMovementType,
    values: CreatureEnums.movementTypeOptions,
  )
  @FoxyFullField('MovementType')
  final int movementType;

  @FoxyFieldMeaning.flags(
    FoxyMetadataCreatureMessages.creatureNpcFlag,
    flags: CreatureFlags.npcFlagOptions,
  )
  @FoxyFullField('npcflag')
  final int npcFlag;

  @FoxyFieldMeaning.flags(
    FoxyMetadataCreatureMessages.creatureUnitFlags,
    flags: CreatureFlags.unitFlagOptions,
  )
  @FoxyFullField('unit_flags')
  final int unitFlags;

  @FoxyFieldMeaning.flags(
    FoxyMetadataCreatureMessages.creatureDynamicFlags,
    flags: CreatureFlags.dynamicFlagOptions,
  )
  @FoxyFullField('dynamicflags')
  final int dynamicFlags;

  @FoxyFullField('ScriptName')
  final String? scriptName;

  @FoxyFullField('VerifiedBuild')
  final int? verifiedBuild;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.creatureCreateObject,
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
