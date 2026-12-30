import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'game_event_game_object_quest_entity.g.dart';

/// Event-scoped GameObject quest giver (`game_event_gameobject_quest`).
@FoxyBriefEntity()
@FoxyBriefField.text('gameObjectName')
@FoxyBriefField.text('questTitle')
@FoxyFullEntity(table: 'game_event_gameobject_quest')
class GameEventGameObjectQuestEntity with _GameEventGameObjectQuestEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuGameEventTitle,
    table: 'game_event',
    column: 'eventEntry',
  )
  @FoxyFullField('eventEntry', key: true)
  final int eventEntry;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataGameEventGameObjectQuestId,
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

  const GameEventGameObjectQuestEntity({
    this.eventEntry = 0,
    this.id = 0,
    this.quest = 0,
  });

  factory GameEventGameObjectQuestEntity.fromJson(Map<String, dynamic> json) =>
      _GameEventGameObjectQuestEntityMixin.fromJson(json);
}
