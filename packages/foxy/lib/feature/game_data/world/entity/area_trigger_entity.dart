import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'area_trigger_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('mapName')
@FoxyFullEntity(table: 'areatrigger')
class AreaTriggerEntity with _AreaTriggerEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureMapId,
    table: 'foxy.dbc_map',
    column: 'ID',
  )
  @FoxyFullField('map')
  final int map;

  @FoxyBriefField()
  @FoxyFullField('x')
  final double x;

  @FoxyBriefField()
  @FoxyFullField('y')
  final double y;

  @FoxyBriefField()
  @FoxyFullField('z')
  final double z;

  @FoxyBriefField()
  @FoxyFullField('radius')
  final double radius;

  @FoxyFullField('length')
  final double length;

  @FoxyFullField('width')
  final double width;

  @FoxyFullField('height')
  final double height;

  @FoxyFullField('orientation')
  final double orientation;

  const AreaTriggerEntity({
    this.entry = 0,
    this.map = 0,
    this.x = 0,
    this.y = 0,
    this.z = 0,
    this.radius = 0,
    this.length = 0,
    this.width = 0,
    this.height = 0,
    this.orientation = 0,
  });

  factory AreaTriggerEntity.fromJson(Map<String, dynamic> json) =>
      _AreaTriggerEntityMixin.fromJson(json);
}
