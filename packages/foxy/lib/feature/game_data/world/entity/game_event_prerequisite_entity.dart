import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'game_event_prerequisite_entity.g.dart';

/// Event dependency relation (`game_event_prerequisite`).
@FoxyBriefEntity()
@FoxyBriefField.text('prerequisiteDescription')
@FoxyFullEntity(table: 'game_event_prerequisite')
class GameEventPrerequisiteEntity with _GameEventPrerequisiteEntityMixin {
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
    FoxyConstMessages.metadataGameEventPrerequisitePrerequisiteEvent,
    table: 'game_event',
    column: 'eventEntry',
  )
  @FoxyFullField('prerequisite_event', key: true)
  final int prerequisiteEvent;

  const GameEventPrerequisiteEntity({
    this.eventEntry = 0,
    this.prerequisiteEvent = 0,
  });

  factory GameEventPrerequisiteEntity.fromJson(Map<String, dynamic> json) =>
      _GameEventPrerequisiteEntityMixin.fromJson(json);
}
