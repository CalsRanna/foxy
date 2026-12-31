import 'package:foxy/feature/game_data/world/semantics/dungeon_access_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'dungeon_access_requirement_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'dungeon_access_requirements')
class DungeonAccessRequirementEntity with _DungeonAccessRequirementEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataWorldMessages.dungeonAccessRequirementDungeonAccessId,
    table: 'dungeon_access_template',
    column: 'id',
  )
  @FoxyFullField('dungeon_access_id', key: true)
  final int dungeonAccessId;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataWorldMessages.achievementCriteriaType,
    values: DungeonAccessConstants.requirementTypes,
  )
  @FoxyFullField('requirement_type', key: true)
  final int requirementType;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    FoxyMetadataRuleMessages.conditionConditionTarget,
    dependsOn: ['requirementType'],
    branches: DungeonAccessFieldSemantics.requirementId,
  )
  @FoxyFullField('requirement_id', key: true)
  final int requirementId;

  @FoxyFieldMeaning.text(
    FoxyMetadataWorldMessages.dungeonAccessRequirementRequirementNote,
    description: FoxyMetadataWorldMessages
        .dungeonAccessRequirementRequirementNoteDescription,
  )
  @FoxyFullField('requirement_note')
  final String? requirementNote;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataWorldMessages.areaTriggerTavernFaction,
    values: DungeonAccessConstants.factions,
  )
  @FoxyFullField('faction')
  final int faction;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataWorldMessages.dungeonAccessRequirementPriority,
    description:
        FoxyMetadataWorldMessages.dungeonAccessRequirementPriorityDescription,
  )
  @FoxyFullField('priority')
  final int? priority;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataWorldMessages.dungeonAccessRequirementLeaderOnly,
    values: CreatureEnums.booleanOptions,
    description:
        FoxyMetadataWorldMessages.dungeonAccessRequirementLeaderOnlyDescription,
  )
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
