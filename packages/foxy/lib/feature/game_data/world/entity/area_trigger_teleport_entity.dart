import 'package:foxy_annotation/foxy_annotation.dart';

part 'area_trigger_teleport_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'areatrigger_teleport')
class AreaTriggerTeleportEntity with _AreaTriggerTeleportEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference('触发器', table: 'areatrigger', column: 'entry')
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyFullField('Name')
  final String? name;

  @FoxyFieldMeaning.reference('目标地图', table: 'foxy.dbc_map', column: 'ID')
  @FoxyFullField('target_map')
  final int targetMap;

  @FoxyFullField('target_position_x')
  final double targetPositionX;

  @FoxyFullField('target_position_y')
  final double targetPositionY;

  @FoxyFullField('target_position_z')
  final double targetPositionZ;

  @FoxyFieldMeaning.number(
    '目标朝向',
    description: '传送落地后的面朝方向，单位为弧度（0–6.283，0 为正北，逆时针递增）。',
  )
  @FoxyFullField('target_orientation')
  final double targetOrientation;

  const AreaTriggerTeleportEntity({
    this.id = 0,
    this.name,
    this.targetMap = 0,
    this.targetPositionX = 0,
    this.targetPositionY = 0,
    this.targetPositionZ = 0,
    this.targetOrientation = 0,
  });

  factory AreaTriggerTeleportEntity.fromJson(Map<String, dynamic> json) =>
      _AreaTriggerTeleportEntityMixin.fromJson(json);
}
