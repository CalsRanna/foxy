import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'game_event_game_object_entity.g.dart';

/// GameObject spawn linked to a world event (`game_event_gameobject`).
/// Positive `eventEntry` spawns during the event; negative removes during it.
@FoxyBriefEntity()
@FoxyBriefField.integer('gameObjectId')
@FoxyBriefField.text('gameObjectName')
@FoxyFullEntity(table: 'game_event_gameobject')
class GameEventGameObjectEntity with _GameEventGameObjectEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.menuGameEventTitle,
    table: 'game_event',
    column: 'eventEntry',
    negativeMeaning:
        FoxyMetadataMessages.gameEventCreatureEventEntryNegativeMeaning,
  )
  @FoxyFullField('eventEntry', key: true)
  final int eventEntry;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.menuGameObjectTitle,
    table: 'gameobject',
    column: 'guid',
  )
  @FoxyFullField('guid', key: true)
  final int guid;

  const GameEventGameObjectEntity({this.eventEntry = 0, this.guid = 0});

  factory GameEventGameObjectEntity.fromJson(Map<String, dynamic> json) =>
      _GameEventGameObjectEntityMixin.fromJson(json);
}
