import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'waypoint_data_point_entity.g.dart';

/// Individual patrol waypoint row (`waypoint_data`).
@FoxyBriefEntity()
@FoxyFullEntity(table: 'waypoint_data')
class WaypointDataPointEntity with _WaypointDataPointEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('id', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFullField('point', key: true)
  final int point;

  @FoxyBriefField()
  @FoxyFullField('position_x')
  final double positionX;

  @FoxyBriefField()
  @FoxyFullField('position_y')
  final double positionY;

  @FoxyBriefField()
  @FoxyFullField('position_z')
  final double positionZ;

  /// Stored as nullable `float` in MySQL; empty string maps to SQL `NULL`
  /// (leaves creature orientation unchanged on arrival).
  @FoxyFieldMeaning.text(
    '朝向',
    description: '到达路径点后的面朝弧度（0–6.283）；留空（SQL NULL）表示保持到达时的朝向不变。',
  )
  @FoxyFullField('orientation')
  final String orientation;

  @FoxyFieldMeaning.number(
    '移动速度',
    description: '自定义移动速度（单位码/秒）；填 0 表示沿用生物模板默认移动速度。',
  )
  @FoxyFullField('velocity')
  final double velocity;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '停留时间',
    specialValues: {0: '到达后不停留'},
    description: '生物到达该路径点后停留等待的时间，单位为毫秒（例如 5000 表示停留 5 秒）。',
  )
  @FoxyFullField('delay')
  final int delay;

  @FoxyFieldMeaning.enumValues(
    '平滑过渡',
    values: WaypointConstants.smoothTransitionOptions,
  )
  @FoxyFullField('smoothTransition')
  final int smoothTransition;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues('移动方式', values: WaypointConstants.moveTypes)
  @FoxyFullField('move_type')
  final int moveType;

  @FoxyBriefField()
  @FoxyFullField('action')
  final int action;

  @FoxyFieldMeaning.number(
    '动作触发概率',
    description: '到达路径点时执行 waypoint_scripts 动作的触发概率百分比（0–100）。',
  )
  @FoxyFullField('action_chance')
  final int actionChance;

  @FoxyFullField('wpguid')
  final int wpguid;

  const WaypointDataPointEntity({
    this.id = 0,
    this.point = 1,
    this.positionX = 0.0,
    this.positionY = 0.0,
    this.positionZ = 0.0,
    this.orientation = '',
    this.velocity = 0.0,
    this.delay = 0,
    this.smoothTransition = 0,
    this.moveType = 0,
    this.action = 0,
    this.actionChance = 100,
    this.wpguid = 0,
  });

  factory WaypointDataPointEntity.fromJson(Map<String, dynamic> json) =>
      _WaypointDataPointEntityMixin.fromJson(json);
}
