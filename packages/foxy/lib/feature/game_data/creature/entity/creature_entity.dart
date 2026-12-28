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
    description: '控制该刷新点在哪些副本难度下出现（按位叠加，如 1 为普通/10人普通，2 为英雄/25人普通）。',
  )
  @FoxyFullField('spawnMask')
  final int spawnMask;

  @FoxyFieldMeaning.number(
    '位面掩码',
    specialValues: {1: '默认主位面', 65535: '所有位面可见'},
    description: '生物所处的位面掩码（按位叠加）；常规世界填 1，所有位面均可见填 65535。',
  )
  @FoxyFullField('phaseMask')
  final int phaseMask;

  @FoxyFieldMeaning.number(
    '装备模板',
    specialValues: {-1: '随机选一套装备模板', 0: '不装备武器'},
    description: '引用 creature_equip_template 的装备套组编号；-1 随机选择，0 表示不装备武器。',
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
    '朝向',
    description: '出生面朝方向，单位为弧度（0–6.283，0 为正北，π/2 约 1.57 为正西，逆时针递增）。',
  )
  @FoxyFullField('orientation')
  final double orientation;

  @FoxyBriefField()
  @FoxyFieldMeaning.number('刷新时间', description: '被击杀后重新刷新的等待时间，单位为秒。')
  @FoxyFullField('spawntimesecs')
  final int spawnTimeSecs;

  @FoxyFieldMeaning.number(
    '漫游半径',
    description: '随机移动时的最大巡逻半径，单位为码；需将移动方式设为随机移动（1）才会生效。',
  )
  @FoxyFullField('wander_distance')
  final double wanderDistance;

  @FoxyFullField('currentwaypoint')
  final int currentWaypoint;

  @FoxyFieldMeaning.number(
    '当前生命',
    specialValues: {0: '出生时自动满血'},
    description: '出生时的初始生命值；填 0 表示按模板上限自动满血出生。',
  )
  @FoxyFullField('curhealth')
  final int curHealth;

  @FoxyFieldMeaning.number(
    '当前法力',
    specialValues: {0: '出生时自动满蓝'},
    description: '出生时的初始法力值；填 0 表示按模板上限自动满蓝出生。',
  )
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
