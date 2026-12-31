import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'creature_quest_ender_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('name')
@FoxyBriefField.text('localeName')
@FoxyFullEntity(table: 'creature_questender')
class CreatureQuestEnderEntity with _CreatureQuestEnderEntityMixin {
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

  const CreatureQuestEnderEntity({this.id = 0, this.quest = 0});

  factory CreatureQuestEnderEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureQuestEnderEntityMixin.fromJson(json);
}

extension BriefCreatureQuestEnderEntityDisplay
    on BriefCreatureQuestEnderEntity {
  String get displayName => localeName.isNotEmpty ? localeName : name;
}
