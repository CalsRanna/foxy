import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'game_event_creature_quest_entity.g.dart';

/// Event-scoped creature quest giver (`game_event_creature_quest`).
@FoxyBriefEntity()
@FoxyBriefField.text('creatureName')
@FoxyBriefField.text('questTitle')
@FoxyFullEntity(table: 'game_event_creature_quest')
class GameEventCreatureQuestEntity with _GameEventCreatureQuestEntityMixin {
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
    FoxyConstMessages.metadataMenuCreatureTemplateTitle,
    table: 'creature_template',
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

  const GameEventCreatureQuestEntity({
    this.eventEntry = 0,
    this.id = 0,
    this.quest = 0,
  });

  factory GameEventCreatureQuestEntity.fromJson(Map<String, dynamic> json) =>
      _GameEventCreatureQuestEntityMixin.fromJson(json);
}
