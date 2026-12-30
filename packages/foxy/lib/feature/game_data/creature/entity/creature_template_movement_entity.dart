import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'creature_template_movement_entity.g.dart';

/// Creature movement capabilities and behavior (`creature_template_movement`).
@FoxyBriefEntity()
@FoxyFullEntity()
class CreatureTemplateMovementEntity with _CreatureTemplateMovementEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.menuCreatureTemplateTitle,
    table: 'creature_template',
    column: 'entry',
  )
  @FoxyFullField('CreatureId', key: true)
  final int creatureId;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureMovementOverrideGround,
    values: CreatureEnums.creatureGroundMovementOptions,
  )
  @FoxyFullField('Ground')
  final int ground;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureMovementOverrideSwim,
    values: CreatureEnums.booleanOptions,
  )
  @FoxyFullField('Swim')
  final int swim;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureMovementOverrideFlight,
    values: CreatureEnums.creatureFlightMovementOptions,
  )
  @FoxyFullField('Flight')
  final int flight;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureMovementOverrideRooted,
    values: CreatureEnums.booleanOptions,
  )
  @FoxyFullField('Rooted')
  final int rooted;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureMovementOverrideChase,
    values: CreatureEnums.creatureChaseMovementOptions,
  )
  @FoxyFullField('Chase')
  final int chase;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureMovementOverrideRandom,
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
