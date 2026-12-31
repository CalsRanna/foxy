import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'creature_immunity_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'creature_immunities')
class CreatureImmunityEntity with _CreatureImmunityEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyMetadataCreatureMessages.creatureImmunitySchoolMask,
    flags: SpellFlags.spellSchoolMaskOptions,
  )
  @FoxyFullField('SchoolMask')
  final int schoolMask;

  @FoxyFieldMeaning.flags(
    FoxyMetadataCreatureMessages.creatureImmunityDispelTypeMask,
    flags: CreatureFlags.dispelTypeMaskOptions,
  )
  @FoxyFullField('DispelTypeMask')
  final int dispelTypeMask;

  @FoxyBriefField()
  @FoxyFieldMeaning.flags(
    FoxyMetadataCreatureMessages.creatureImmunityMechanicsMask,
    flags: CreatureFlags.mechanicImmuneMaskOptions,
  )
  @FoxyFullField('MechanicsMask')
  final int mechanicsMask;

  @FoxyFieldMeaning.enumList(
    FoxyMetadataCreatureMessages.creatureImmunityEffects,
    values: SpellEnums.spellEffectOptions,
  )
  @FoxyFullField('Effects')
  final String effects;

  @FoxyFieldMeaning.enumList(
    FoxyMetadataCreatureMessages.creatureImmunityAuras,
    values: SpellEnums.spellAuraTypeOptions,
  )
  @FoxyFullField('Auras')
  final String auras;

  @FoxyBriefField()
  @FoxyFullField('ImmuneAoE')
  final int immuneAoE;

  @FoxyBriefField()
  @FoxyFullField('ImmuneChain')
  final int immuneChain;

  @FoxyBriefField()
  @FoxyFullField('Comment')
  final String comment;

  const CreatureImmunityEntity({
    this.id = 0,
    this.schoolMask = 0,
    this.dispelTypeMask = 0,
    this.mechanicsMask = 0,
    this.effects = '',
    this.auras = '',
    this.immuneAoE = 0,
    this.immuneChain = 0,
    this.comment = '',
  });

  factory CreatureImmunityEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureImmunityEntityMixin.fromJson(json);
}
