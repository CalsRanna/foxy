import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'game_object_quest_ender_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('name')
@FoxyBriefField.text('localeName')
@FoxyFullEntity(table: 'gameobject_questender')
class GameObjectQuestEnderEntity with _GameObjectQuestEnderEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataGameObjectQuestEnderId,
    table: 'gameobject_template',
    column: 'entry',
  )
  @FoxyFullField('id', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureQuestEnderQuest,
    table: 'quest_template',
    column: 'ID',
  )
  @FoxyFullField('quest', key: true)
  final int quest;

  const GameObjectQuestEnderEntity({this.id = 0, this.quest = 0});

  factory GameObjectQuestEnderEntity.fromJson(Map<String, dynamic> json) =>
      _GameObjectQuestEnderEntityMixin.fromJson(json);
}

extension BriefGameObjectQuestEnderEntityDisplay
    on BriefGameObjectQuestEnderEntity {
  String get displayName => localeName.isNotEmpty ? localeName : name;
}
