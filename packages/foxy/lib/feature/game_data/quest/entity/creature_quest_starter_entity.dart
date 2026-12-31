import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'creature_quest_starter_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('name')
@FoxyBriefField.text('localeName')
@FoxyFullEntity(table: 'creature_queststarter')
class CreatureQuestStarterEntity with _CreatureQuestStarterEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureDefaultTrainerCreatureId,
    table: 'creature_template',
    column: 'entry',
  )
  @FoxyFullField('id', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataQuestMessages.creatureQuestEnderQuest,
    table: 'quest_template',
    column: 'ID',
  )
  @FoxyFullField('quest', key: true)
  final int quest;

  const CreatureQuestStarterEntity({this.id = 0, this.quest = 0});

  factory CreatureQuestStarterEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureQuestStarterEntityMixin.fromJson(json);
}

extension BriefCreatureQuestStarterEntityDisplay
    on BriefCreatureQuestStarterEntity {
  String get displayName => localeName.isNotEmpty ? localeName : name;
}
