import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'instance_template_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('mapName')
@FoxyFullEntity()
class InstanceTemplateEntity with _InstanceTemplateEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataWorldMessages.dungeonAccessTemplateMapId,
    table: 'foxy.dbc_map',
    column: 'ID',
  )
  @FoxyFullField('map', key: true)
  final int map;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataWorldMessages.instanceTemplateParent,
    table: 'foxy.dbc_map',
    column: 'ID',
  )
  @FoxyFullField('parent')
  final int parent;

  @FoxyBriefField()
  @FoxyFullField('script')
  final String script;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataWorldMessages.instanceTemplateAllowMount,
    values: CreatureEnums.booleanOptions,
  )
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
