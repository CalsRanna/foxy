import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'area_trigger_tavern_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'areatrigger_tavern')
class AreaTriggerTavernEntity with _AreaTriggerTavernEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataAreaTriggerQuestId,
    table: 'areatrigger',
    column: 'entry',
  )
  @FoxyFullField('id', key: true)
  final int id;

  @FoxyFullField('name')
  final String? name;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataAreaTriggerTavernFaction,
    values: AreaTableConstants.areaTeamOptions,
  )
  @FoxyFullField('faction')
  final int faction;

  const AreaTriggerTavernEntity({this.id = 0, this.name, this.faction = 0});

  factory AreaTriggerTavernEntity.fromJson(Map<String, dynamic> json) =>
      _AreaTriggerTavernEntityMixin.fromJson(json);
}
