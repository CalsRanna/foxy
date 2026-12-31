import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'creature_addon_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity()
class CreatureAddonEntity with _CreatureAddonEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMenuMessages.creatureTitle,
    table: 'creature',
    column: 'guid',
  )
  @FoxyFullField('guid', key: true)
  final int guid;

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

  @FoxyFullField('bytes1')
  final int bytes1;

  @FoxyFullField('bytes2')
  final int bytes2;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureAddonEmote,
    table: 'foxy.dbc_emotes',
    column: 'ID',
  )
  @FoxyFullField('emote')
  final int emote;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.creatureAddonVisibilityDistanceType,
    values: CreatureEnums.visibilityDistanceTypeOptions,
  )
  @FoxyFullField('visibilityDistanceType')
  final int visibilityDistanceType;

  @FoxyFullField('auras')
  final String? auras;

  const CreatureAddonEntity({
    this.guid = 0,
    this.pathId = 0,
    this.mount = 0,
    this.bytes1 = 0,
    this.bytes2 = 0,
    this.emote = 0,
    this.visibilityDistanceType = 0,
    this.auras,
  });

  factory CreatureAddonEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureAddonEntityMixin.fromJson(json);
}
