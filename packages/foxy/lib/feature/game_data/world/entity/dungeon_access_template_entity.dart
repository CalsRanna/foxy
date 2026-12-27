import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'dungeon_access_template_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('mapName')
@FoxyFullEntity()
class DungeonAccessTemplateEntity with _DungeonAccessTemplateEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('id', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference('副本地图', table: 'instance_template', column: 'map')
  @FoxyFullField('map_id')
  final int? mapId;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '难度',
    values: ConditionValueConfig.conditionDifficultyOptions,
  )
  @FoxyFullField('difficulty')
  final int difficulty;

  @FoxyBriefField()
  @FoxyFullField('min_level')
  final int? minLevel;

  @FoxyBriefField()
  @FoxyFullField('max_level')
  final int? maxLevel;

  @FoxyBriefField()
  @FoxyFullField('min_avg_item_level')
  final int? minAvgItemLevel;

  @FoxyBriefField()
  @FoxyFullField('comment')
  final String? comment;

  const DungeonAccessTemplateEntity({
    this.id = 0,
    this.mapId,
    this.difficulty = 0,
    this.minLevel,
    this.maxLevel,
    this.minAvgItemLevel,
    this.comment,
  });

  factory DungeonAccessTemplateEntity.fromJson(Map<String, dynamic> json) =>
      _DungeonAccessTemplateEntityMixin.fromJson(json);
}
