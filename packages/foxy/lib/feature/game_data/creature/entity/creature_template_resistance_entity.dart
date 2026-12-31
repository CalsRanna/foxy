import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'creature_template_resistance_entity.g.dart';

/// Creature template resistances

@FoxyBriefEntity()
@FoxyFullEntity()
class CreatureTemplateResistanceEntity
    with _CreatureTemplateResistanceEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureDefaultTrainerCreatureId,
    table: 'creature_template',
    column: 'entry',
  )
  @FoxyFullField('CreatureID', key: true)
  final int creatureID;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.creatureTemplateResistanceSchool,
    values: CreatureEnums.resistanceSchoolOptions,
  )
  @FoxyFullField('School', key: true)
  final int school;

  @FoxyBriefField()
  @FoxyFullField('Resistance')
  final int resistance;

  @FoxyBriefField()
  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  const CreatureTemplateResistanceEntity({
    this.creatureID = 0,
    this.school = 0,
    this.resistance = 0,
    this.verifiedBuild = 0,
  });

  factory CreatureTemplateResistanceEntity.fromJson(
    Map<String, dynamic> json,
  ) => _CreatureTemplateResistanceEntityMixin.fromJson(json);
}
