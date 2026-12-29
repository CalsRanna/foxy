import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'dungeon_access_template_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('mapName')
@FoxyFullEntity()
class DungeonAccessTemplateEntity with _DungeonAccessTemplateEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('id', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMsg.metadataDungeonAccessTemplateMapId,
    table: 'instance_template',
    column: 'map',
  )
  @FoxyFullField('map_id')
  final int? mapId;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMsg.metadataDungeonAccessTemplateDifficulty,
    values: ConditionValueConfig.conditionDifficultyOptions,
  )
  @FoxyFullField('difficulty')
  final int difficulty;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMsg.metadataActivityLogPresentationMinLevel,
    description: FoxyMsg.metadataDungeonAccessTemplateMinLevelDescription,
  )
  @FoxyFullField('min_level')
  final int? minLevel;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMsg.metadataActivityLogPresentationMaxLevel,
    description: FoxyMsg.metadataDungeonAccessTemplateMaxLevelDescription,
  )
  @FoxyFullField('max_level')
  final int? maxLevel;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMsg.metadataDungeonAccessTemplateMinAvgItemLevel,
    description:
        FoxyMsg.metadataDungeonAccessTemplateMinAvgItemLevelDescription,
  )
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
