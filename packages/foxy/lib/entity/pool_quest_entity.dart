import 'package:foxy_annotation/entity_annotations.dart';
import 'package:foxy_annotation/semantic_annotations.dart';

part 'pool_quest_entity.g.dart';

/// Daily/weekly quest membership in a pool (`pool_quest`).
@FoxyBriefEntity()
@FoxyBriefField.text('questTitle')
@FoxyFullEntity(table: 'pool_quest')
class PoolQuestEntity with _PoolQuestEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference('任务', table: 'quest_template', column: 'ID')
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference('刷新池', table: 'pool_template', column: 'entry')
  @FoxyFullField('pool_entry', key: true)
  final int poolEntry;

  @FoxyBriefField()
  @FoxyFullField('description')
  final String description;

  const PoolQuestEntity({
    this.entry = 0,
    this.poolEntry = 0,
    this.description = '',
  });

  factory PoolQuestEntity.fromJson(Map<String, dynamic> json) =>
      _PoolQuestEntityMixin.fromJson(json);
}
