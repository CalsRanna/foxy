import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'game_event_creature_entity.g.dart';

/// Creature spawn linked to a world event (`game_event_creature`).
/// Positive `eventEntry` spawns during the event; negative removes during it.
@FoxyBriefEntity()
@FoxyBriefField.integer('creatureId')
@FoxyBriefField.text('creatureName')
@FoxyFullEntity(table: 'game_event_creature')
class GameEventCreatureEntity with _GameEventCreatureEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuGameEventTitle,
    table: 'game_event',
    column: 'eventEntry',
    negativeMeaning:
        FoxyConstMessages.metadataGameEventCreatureEventEntryNegativeMeaning,
  )
  @FoxyFullField('eventEntry', key: true)
  final int eventEntry;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuCreatureTitle,
    table: 'creature',
    column: 'guid',
  )
  @FoxyFullField('guid', key: true)
  final int guid;

  const GameEventCreatureEntity({this.eventEntry = 0, this.guid = 0});

  factory GameEventCreatureEntity.fromJson(Map<String, dynamic> json) =>
      _GameEventCreatureEntityMixin.fromJson(json);
}
