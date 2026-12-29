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
    FoxyDefaults.metadataMenuCreatureTitle,
    table: 'creature',
    column: 'guid',
  )
  @FoxyFullField('SpawnId', key: true)
  final int spawnId;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataCreatureMovementOverrideGround,
    values: CreatureEnums.creatureGroundMovementOptions,
  )
  @FoxyFullField('Ground')
  final int? ground;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataCreatureMovementOverrideSwim,
    values: CreatureEnums.booleanOptions,
  )
  @FoxyFullField('Swim')
  final int? swim;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataCreatureMovementOverrideFlight,
    values: CreatureEnums.creatureFlightMovementOptions,
  )
  @FoxyFullField('Flight')
  final int? flight;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataCreatureMovementOverrideRooted,
    values: CreatureEnums.booleanOptions,
  )
  @FoxyFullField('Rooted')
  final int? rooted;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataCreatureMovementOverrideChase,
    values: CreatureEnums.creatureChaseMovementOptions,
  )
  @FoxyFullField('Chase')
  final int? chase;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataCreatureMovementOverrideRandom,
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
