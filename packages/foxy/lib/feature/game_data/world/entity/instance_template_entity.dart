import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'instance_template_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('mapName')
@FoxyFullEntity()
class InstanceTemplateEntity with _InstanceTemplateEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference('副本地图', table: 'foxy.dbc_map', column: 'ID')
  @FoxyFullField('map', key: true)
  final int map;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference('父地图', table: 'foxy.dbc_map', column: 'ID')
  @FoxyFullField('parent')
  final int parent;

  @FoxyBriefField()
  @FoxyFullField('script')
  final String script;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues('允许骑乘', values: CreatureEnums.booleanOptions)
  @FoxyFullField('allowMount')
  final int allowMount;

  const InstanceTemplateEntity({
    this.map = 0,
    this.parent = 0,
    this.script = '',
    this.allowMount = 0,
  });

  factory InstanceTemplateEntity.fromJson(Map<String, dynamic> json) =>
      _InstanceTemplateEntityMixin.fromJson(json);
}
