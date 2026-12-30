import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'game_event_seasonal_quest_relation_entity.g.dart';

/// Seasonal quest reset binding (`game_event_seasonal_questrelation`).
@FoxyBriefEntity()
@FoxyBriefField.text('questTitle')
@FoxyFullEntity(table: 'game_event_seasonal_questrelation')
class GameEventSeasonalQuestRelationEntity
    with _GameEventSeasonalQuestRelationEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureQuestEnderQuest,
    table: 'quest_template',
    column: 'ID',
  )
  @FoxyFullField('questId', key: true)
  final int questId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuGameEventTitle,
    table: 'game_event',
    column: 'eventEntry',
  )
  @FoxyFullField('eventEntry', key: true)
  final int eventEntry;

  const GameEventSeasonalQuestRelationEntity({
    this.questId = 0,
    this.eventEntry = 0,
  });

  factory GameEventSeasonalQuestRelationEntity.fromJson(
    Map<String, dynamic> json,
  ) => _GameEventSeasonalQuestRelationEntityMixin.fromJson(json);
}
