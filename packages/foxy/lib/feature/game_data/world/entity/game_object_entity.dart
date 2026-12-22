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
  )
  @FoxyFullField('spawnMask')
  final int spawnMask;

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

  @FoxyFullField('orientation')
  final double orientation;

  @FoxyFullField('rotation0')
  final double rotation0;

  @FoxyFullField('rotation1')
  final double rotation1;

  @FoxyFullField('rotation2')
  final double rotation2;

  @FoxyFullField('rotation3')
  final double rotation3;

  @FoxyBriefField()
  @FoxyFullField('spawntimesecs')
  final int spawnTimeSecs;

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
