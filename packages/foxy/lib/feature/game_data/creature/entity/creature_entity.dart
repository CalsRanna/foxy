import 'package:foxy_annotation/foxy_annotation.dart';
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
    '生物模板',
    table: 'creature_template',
    column: 'entry',
  )
  @FoxyFullField('id')
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference('地图', table: 'foxy.dbc_map', column: 'ID')
  @FoxyFullField('map')
  final int mapId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference('区域', table: 'foxy.dbc_area_table', column: 'ID')
  @FoxyFullField('zoneId')
  final int zoneId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference('子区域', table: 'foxy.dbc_area_table', column: 'ID')
  @FoxyFullField('areaId')
  final int areaId;

  @FoxyFieldMeaning.flags(
    '刷新难度',
    flags: ConditionValueConfig.conditionSpawnMaskFlags,
  )
  @FoxyFullField('spawnMask')
  final int spawnMask;

  @FoxyFullField('phaseMask')
  final int phaseMask;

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

  @FoxyFullField('orientation')
  final double orientation;

  @FoxyBriefField()
  @FoxyFullField('spawntimesecs')
  final int spawnTimeSecs;

  @FoxyFullField('wander_distance')
  final double wanderDistance;

  @FoxyFullField('currentwaypoint')
  final int currentWaypoint;

  @FoxyFullField('curhealth')
  final int curHealth;

  @FoxyFullField('curmana')
  final int curMana;

  @FoxyFieldMeaning.enumValues(
    '移动方式',
    values: CreatureEnums.movementTypeOptions,
  )
  @FoxyFullField('MovementType')
  final int movementType;

  @FoxyFieldMeaning.flags('NPC 标志', flags: CreatureFlags.npcFlagOptions)
  @FoxyFullField('npcflag')
  final int npcFlag;

  @FoxyFieldMeaning.flags('单位标志', flags: CreatureFlags.unitFlagOptions)
  @FoxyFullField('unit_flags')
  final int unitFlags;

  @FoxyFieldMeaning.flags('动态标志', flags: CreatureFlags.dynamicFlagOptions)
  @FoxyFullField('dynamicflags')
  final int dynamicFlags;

  @FoxyFullField('ScriptName')
  final String? scriptName;

  @FoxyFullField('VerifiedBuild')
  final int? verifiedBuild;

  @FoxyFieldMeaning.enumValues('创建对象', values: CreatureEnums.booleanOptions)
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
