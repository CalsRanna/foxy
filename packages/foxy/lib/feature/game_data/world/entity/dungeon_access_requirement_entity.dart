import 'package:foxy/feature/game_data/world/semantics/dungeon_access_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'dungeon_access_requirement_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'dungeon_access_requirements')
class DungeonAccessRequirementEntity with _DungeonAccessRequirementEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    '准入模板',
    table: 'dungeon_access_template',
    column: 'id',
  )
  @FoxyFullField('dungeon_access_id', key: true)
  final int dungeonAccessId;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '条件类型',
    values: DungeonAccessConstants.requirementTypes,
  )
  @FoxyFullField('requirement_type', key: true)
  final int requirementType;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    '条件目标',
    dependsOn: ['requirementType'],
    branches: DungeonAccessFieldSemantics.requirementId,
  )
  @FoxyFullField('requirement_id', key: true)
  final int requirementId;

  @FoxyFullField('requirement_note')
  final String? requirementNote;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues('适用阵营', values: DungeonAccessConstants.factions)
  @FoxyFullField('faction')
  final int faction;

  @FoxyBriefField()
  @FoxyFullField('priority')
  final int? priority;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues('仅检查队长', values: CreatureEnums.booleanOptions)
  @FoxyFullField('leader_only')
  final int leaderOnly;

  @FoxyBriefField()
  @FoxyFullField('comment')
  final String? comment;

  const DungeonAccessRequirementEntity({
    this.dungeonAccessId = 0,
    this.requirementType = 0,
    this.requirementId = 0,
    this.requirementNote,
    this.faction = 2,
    this.priority,
    this.leaderOnly = 0,
    this.comment,
  });

  factory DungeonAccessRequirementEntity.fromJson(Map<String, dynamic> json) =>
      _DungeonAccessRequirementEntityMixin.fromJson(json);
}
