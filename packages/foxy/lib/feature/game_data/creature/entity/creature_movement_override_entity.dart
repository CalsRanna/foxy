import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'creature_movement_override_entity.g.dart';

/// Per-spawn movement overrides (`creature_movement_override`).
@FoxyBriefEntity()
@FoxyFullEntity()
class CreatureMovementOverrideEntity with _CreatureMovementOverrideEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference('生物实例', table: 'creature', column: 'guid')
  @FoxyFullField('SpawnId', key: true)
  final int spawnId;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '地面移动',
    values: CreatureEnums.creatureGroundMovementOptions,
  )
  @FoxyFullField('Ground')
  final int? ground;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues('游泳', values: CreatureEnums.booleanOptions)
  @FoxyFullField('Swim')
  final int? swim;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '飞行',
    values: CreatureEnums.creatureFlightMovementOptions,
  )
  @FoxyFullField('Flight')
  final int? flight;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues('定身', values: CreatureEnums.booleanOptions)
  @FoxyFullField('Rooted')
  final int? rooted;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '追击移动',
    values: CreatureEnums.creatureChaseMovementOptions,
  )
  @FoxyFullField('Chase')
  final int? chase;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '随机移动',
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
