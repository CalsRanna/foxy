import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'creature_movement_override_entity.g.dart';

/// Per-spawn movement overrides (`creature_movement_override`).
@FoxyBriefEntity()
@FoxyFullEntity()
class CreatureMovementOverrideEntity with _CreatureMovementOverrideEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuCreatureTitle,
    table: 'creature',
    column: 'guid',
  )
  @FoxyFullField('SpawnId', key: true)
  final int spawnId;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureMovementOverrideGround,
    values: CreatureEnums.creatureGroundMovementOptions,
  )
  @FoxyFullField('Ground')
  final int? ground;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureMovementOverrideSwim,
    values: CreatureEnums.booleanOptions,
  )
  @FoxyFullField('Swim')
  final int? swim;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureMovementOverrideFlight,
    values: CreatureEnums.creatureFlightMovementOptions,
  )
  @FoxyFullField('Flight')
  final int? flight;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureMovementOverrideRooted,
    values: CreatureEnums.booleanOptions,
  )
  @FoxyFullField('Rooted')
  final int? rooted;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureMovementOverrideChase,
    values: CreatureEnums.creatureChaseMovementOptions,
  )
  @FoxyFullField('Chase')
  final int? chase;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureMovementOverrideRandom,
    values: CreatureEnums.creatureRandomMovementOptions,
  )
  @FoxyFullField('Random')
  final int? random;

  @FoxyBriefField()
  @FoxyFullField('InteractionPauseTimer')
  final int? interactionPauseTimer;

  const CreatureMovementOverrideEntity({
    this.spawnId = 0,
    this.ground,
    this.swim,
    this.flight,
    this.rooted,
    this.chase,
    this.random,
    this.interactionPauseTimer,
  });

  factory CreatureMovementOverrideEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureMovementOverrideEntityMixin.fromJson(json);
}
