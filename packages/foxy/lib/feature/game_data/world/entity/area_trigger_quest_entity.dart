import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'area_trigger_quest_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'areatrigger_involvedrelation')
class AreaTriggerQuestEntity with _AreaTriggerQuestEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataAreaTriggerQuestId,
    table: 'areatrigger',
    column: 'entry',
  )
  @FoxyFullField('id', key: true)
  final int id;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataAreaTriggerQuestQuest,
    table: 'quest_template',
    column: 'ID',
  )
  @FoxyFullField('quest')
  final int quest;

  const AreaTriggerQuestEntity({this.id = 0, this.quest = 0});

  factory AreaTriggerQuestEntity.fromJson(Map<String, dynamic> json) =>
      _AreaTriggerQuestEntityMixin.fromJson(json);
}
