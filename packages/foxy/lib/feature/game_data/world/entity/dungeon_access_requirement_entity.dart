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
    FoxyConstMessages.metadataDungeonAccessRequirementDungeonAccessId,
    table: 'dungeon_access_template',
    column: 'id',
  )
  @FoxyFullField('dungeon_access_id', key: true)
  final int dungeonAccessId;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataAchievementCriteriaType,
    values: DungeonAccessConstants.requirementTypes,
  )
  @FoxyFullField('requirement_type', key: true)
  final int requirementType;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataConditionConditionTarget,
    dependsOn: ['requirementType'],
    branches: DungeonAccessFieldSemantics.requirementId,
  )
  @FoxyFullField('requirement_id', key: true)
  final int requirementId;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataDungeonAccessRequirementRequirementNote,
    description: FoxyConstMessages
        .metadataDungeonAccessRequirementRequirementNoteDescription,
  )
  @FoxyFullField('requirement_note')
  final String? requirementNote;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataAreaTriggerTavernFaction,
    values: DungeonAccessConstants.factions,
  )
  @FoxyFullField('faction')
  final int faction;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataDungeonAccessRequirementPriority,
    description:
        FoxyConstMessages.metadataDungeonAccessRequirementPriorityDescription,
  )
  @FoxyFullField('priority')
  final int? priority;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataDungeonAccessRequirementLeaderOnly,
    values: CreatureEnums.booleanOptions,
    description:
        FoxyConstMessages.metadataDungeonAccessRequirementLeaderOnlyDescription,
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
