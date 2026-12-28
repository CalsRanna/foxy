import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'game_object_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('templateName')
@FoxyFullEntity(table: 'gameobject')
class GameObjectEntity with _GameObjectEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('guid', key: true)
  final int guid;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    '游戏对象模板',
    table: 'gameobject_template',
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
    description: '控制该游戏对象在哪些副本难度下出现（按位叠加，如 1 为普通/10人普通，2 为英雄/25人普通）。',
  )
  @FoxyFullField('spawnMask')
  final int spawnMask;

  @FoxyFieldMeaning.number(
    '位面掩码',
    specialValues: {1: '默认主位面', 65535: '所有位面可见'},
    description: '游戏对象所处的位面掩码（按位叠加）；常规世界填 1，所有位面均可见填 65535。',
  )
  @FoxyFullField('phaseMask')
  final int phaseMask;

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
    description: '水平面朝方向，单位为弧度（0–6.283，0 为正北，逆时针递增）。',
  )
  @FoxyFullField('orientation')
  final double orientation;

  @FoxyFieldMeaning.number(
    '旋转分量 0',
    description: '三维姿态四元数 X 分量；水平放置时填 0，通常由客户端或 GM 命令自动写入。',
  )
  @FoxyFullField('rotation0')
  final double rotation0;

  @FoxyFieldMeaning.number('旋转分量 1', description: '三维姿态四元数 Y 分量；水平放置时填 0。')
  @FoxyFullField('rotation1')
  final double rotation1;

  @FoxyFieldMeaning.number(
    '旋转分量 2',
    description: '三维姿态四元数 Z 分量；水平放置时通常为 sin(orientation / 2)。',
  )
  @FoxyFullField('rotation2')
  final double rotation2;

  @FoxyFieldMeaning.number(
    '旋转分量 3',
    description: '三维姿态四元数 W 分量；水平放置时通常为 cos(orientation / 2)。',
  )
  @FoxyFullField('rotation3')
  final double rotation3;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '刷新时间',
    description: '单位为秒；正数表示被开启/使用后重新刷新的等待秒数，负数表示默认不刷新、由脚本激活后持续的秒数。',
  )
  @FoxyFullField('spawntimesecs')
  final int spawnTimeSecs;

  @FoxyFieldMeaning.number(
    '动画进度',
    description: '对象初始动画进度（0–255）；多数静态物体填 0，门或可开启物体常填 100 或 255。',
  )
  @FoxyFullField('animprogress')
  final int animProgress;

  @FoxyFieldMeaning.enumValues('对象状态', values: GameObjectConstants.stateOptions)
  @FoxyFullField('state')
  final int state;

  @FoxyFullField('ScriptName')
  final String? scriptName;

  @FoxyFullField('VerifiedBuild')
  final int? verifiedBuild;

  @FoxyFullField('Comment')
  final String? spawnComment;

  const GameObjectEntity({
    this.guid = 0,
    this.id = 0,
    this.mapId = 0,
    this.zoneId = 0,
    this.areaId = 0,
    this.spawnMask = 1,
    this.phaseMask = 1,
    this.positionX = 0,
    this.positionY = 0,
    this.positionZ = 0,
    this.orientation = 0,
    this.rotation0 = 0,
    this.rotation1 = 0,
    this.rotation2 = 0,
    this.rotation3 = 0,
    this.spawnTimeSecs = 0,
    this.animProgress = 0,
    this.state = 0,
    this.scriptName,
    this.verifiedBuild,
    this.spawnComment,
  });

  factory GameObjectEntity.fromJson(Map<String, dynamic> json) =>
      _GameObjectEntityMixin.fromJson(json);
}
