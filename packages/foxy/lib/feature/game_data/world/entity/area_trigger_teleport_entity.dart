import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'area_trigger_teleport_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'areatrigger_teleport')
class AreaTriggerTeleportEntity with _AreaTriggerTeleportEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataAreaTriggerQuestId,
    table: 'areatrigger',
    column: 'entry',
  )
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyFullField('Name')
  final String? name;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataAreaTriggerTeleportTargetMap,
    table: 'foxy.dbc_map',
    column: 'ID',
  )
  @FoxyFullField('target_map')
  final int targetMap;

  @FoxyFullField('target_position_x')
  final double targetPositionX;

  @FoxyFullField('target_position_y')
  final double targetPositionY;

  @FoxyFullField('target_position_z')
  final double targetPositionZ;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSmartScriptTargetO,
    description: FoxyConstMessages
        .metadataAreaTriggerTeleportTargetOrientationDescription,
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
