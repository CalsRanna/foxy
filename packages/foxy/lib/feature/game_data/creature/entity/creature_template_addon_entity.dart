import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'creature_template_addon_entity.g.dart';

/// Creature template addon data

@FoxyBriefEntity()
@FoxyFullEntity()
class CreatureTemplateAddonEntity with _CreatureTemplateAddonEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMenuMessages.creatureTemplateTitle,
    table: 'creature_template',
    column: 'entry',
  )
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureAddonPathId,
    table: 'waypoint_data',
    column: 'id',
  )
  @FoxyFullField('path_id')
  final int pathId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureAddonMount,
    table: 'foxy.dbc_creature_display_info',
    column: 'ID',
  )
  @FoxyFullField('mount')
  final int mount;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureAddonEmote,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('emote')
  final int emote;

  @FoxyFullField('bytes1')
  final int bytes1;

  @FoxyFullField('bytes2')
  final int bytes2;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.creatureAddonVisibilityDistanceType,
    values: CreatureEnums.visibilityDistanceTypeOptions,
  )
  @FoxyFullField('visibilityDistanceType')
  final int visibilityDistanceType;

  @FoxyBriefField()
  @FoxyFullField('auras')
  final String auras;

  const CreatureTemplateAddonEntity({
    this.entry = 0,
    this.pathId = 0,
    this.mount = 0,
    this.emote = 0,
    this.bytes1 = 0,
    this.bytes2 = 0,
    this.visibilityDistanceType = 0,
    this.auras = '',
  });

  factory CreatureTemplateAddonEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureTemplateAddonEntityMixin.fromJson(json);
}
