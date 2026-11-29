import 'package:foxy_annotation/entity_annotations.dart';
import 'package:foxy_annotation/semantic_annotations.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';

part 'creature_template_movement_entity.g.dart';

/// Creature movement capabilities and behavior (`creature_template_movement`).
@FoxyBriefEntity()
@FoxyFullEntity()
class CreatureTemplateMovementEntity with _CreatureTemplateMovementEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    '生物模板',
    table: 'creature_template',
    column: 'entry',
  )
  @FoxyFullField('CreatureId', key: true)
  final int creatureId;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '地面移动',
    values: CreatureEnums.creatureGroundMovementOptions,
  )
  @FoxyFullField('Ground')
  final int ground;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues('游泳', values: CreatureEnums.booleanOptions)
  @FoxyFullField('Swim')
  final int swim;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '飞行',
    values: CreatureEnums.creatureFlightMovementOptions,
  )
  @FoxyFullField('Flight')
  final int flight;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues('定身', values: CreatureEnums.booleanOptions)
  @FoxyFullField('Rooted')
  final int rooted;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '追击移动',
    values: CreatureEnums.creatureChaseMovementOptions,
  )
  @FoxyFullField('Chase')
  final int chase;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '随机移动',
    values: CreatureEnums.creatureRandomMovementOptions,
  )
  @FoxyFullField('Random')
  final int random;

  @FoxyBriefField()
  @FoxyFullField('InteractionPauseTimer')
  final int interactionPauseTimer;

  const CreatureTemplateMovementEntity({
    this.creatureId = 0,
    this.ground = 1,
    this.swim = 1,
    this.flight = 0,
    this.rooted = 0,
    this.chase = 0,
    this.random = 0,
    this.interactionPauseTimer = 0,
  });

  factory CreatureTemplateMovementEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureTemplateMovementEntityMixin.fromJson(json);
}
