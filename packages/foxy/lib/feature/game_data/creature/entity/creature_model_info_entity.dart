import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'creature_model_info_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity()
class CreatureModelInfoEntity with _CreatureModelInfoEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureModelInfoDisplayId,
    table: 'foxy.dbc_creature_display_info',
    column: 'ID',
  )
  @FoxyFullField('DisplayID', key: true)
  final int displayId;

  @FoxyBriefField()
  @FoxyFullField('BoundingRadius')
  final double boundingRadius;

  @FoxyBriefField()
  @FoxyFullField('CombatReach')
  final double combatReach;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.creatureModelInfoGender,
    values: SpellEnums.spellAreaGenderOptions,
  )
  @FoxyFullField('Gender')
  final int gender;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureModelInfoDisplayIdOtherGender,
    table: 'foxy.dbc_creature_display_info',
    column: 'ID',
  )
  @FoxyFullField('DisplayID_Other_Gender')
  final int displayIdOtherGender;

  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  const CreatureModelInfoEntity({
    this.displayId = 0,
    this.boundingRadius = 0.0,
    this.combatReach = 0.0,
    this.gender = 0,
    this.displayIdOtherGender = 0,
    this.verifiedBuild = 0,
  });

  factory CreatureModelInfoEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureModelInfoEntityMixin.fromJson(json);
}
