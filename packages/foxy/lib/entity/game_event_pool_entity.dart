import 'package:foxy_annotation/entity_annotations.dart';
import 'package:foxy_annotation/semantic_annotations.dart';

part 'game_event_pool_entity.g.dart';

/// Spawn pool controlled by a world event (`game_event_pool`).
/// Positive `eventEntry` activates during the event; negative deactivates it.
@FoxyBriefEntity()
@FoxyBriefField.text('poolDescription')
@FoxyFullEntity(table: 'game_event_pool')
class GameEventPoolEntity with _GameEventPoolEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference('世界事件', table: 'game_event', column: 'eventEntry')
  @FoxyFullField('eventEntry', key: true)
  final int eventEntry;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference('刷新池', table: 'pool_template', column: 'entry')
  @FoxyFullField('pool_entry', key: true)
  final int poolEntry;

  const GameEventPoolEntity({this.eventEntry = 0, this.poolEntry = 0});

  factory GameEventPoolEntity.fromJson(Map<String, dynamic> json) =>
      _GameEventPoolEntityMixin.fromJson(json);
}
