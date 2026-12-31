import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'spell_proc_entity.g.dart';

/// Spell aura proc overrides (`spell_proc`).
@FoxyBriefEntity()
@FoxyFullEntity()
class SpellProcEntity with _SpellProcEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMenuMessages.spellTitle,
    negativeMeaning: FoxyMetadataSpellMessages.spellProcSpellIdNegativeMeaning,
    table: 'foxy.dbc_spell',
    column: 'ID',
    description: FoxyMetadataSpellMessages.spellProcSpellIdDescription,
  )
  @FoxyFullField('SpellId', key: true)
  final int spellId;

  @FoxyFieldMeaning.flags(
    FoxyMetadataCreatureMessages.creatureImmunitySchoolMask,
    flags: SpellFlags.spellSchoolMaskOptions,
  )
  @FoxyFullField('SchoolMask')
  final int schoolMask;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataSpellMessages.spellSpellClassSet,
    values: SpellEnums.spellFamilyNameOptions,
  )
  @FoxyFullField('SpellFamilyName')
  final int spellFamilyName;

  @FoxyFieldMeaning.flags(
    FoxyMetadataSpellMessages.spellProcSpellFamilyMask0,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('SpellFamilyMask0')
  final int spellFamilyMask0;

  @FoxyFieldMeaning.flags(
    FoxyMetadataSpellMessages.spellProcSpellFamilyMask1,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('SpellFamilyMask1')
  final int spellFamilyMask1;

  @FoxyFieldMeaning.flags(
    FoxyMetadataSpellMessages.spellProcSpellFamilyMask2,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('SpellFamilyMask2')
  final int spellFamilyMask2;

  @FoxyFieldMeaning.flags(
    FoxyMetadataSpellMessages.spellProcTypeMask,
    flags: SpellFlags.spellProcFlagsOptions,
  )
  @FoxyFullField('ProcFlags')
  final int procFlags;

  @FoxyFieldMeaning.flags(
    FoxyMetadataSpellMessages.spellProcSpellTypeMask,
    flags: SpellFlags.spellProcTypeMaskOptions,
  )
  @FoxyFullField('SpellTypeMask')
  final int spellTypeMask;

  @FoxyFieldMeaning.flags(
    FoxyMetadataSpellMessages.spellProcSpellPhaseMask,
    flags: SpellFlags.spellProcPhaseMaskOptions,
  )
  @FoxyFullField('SpellPhaseMask')
  final int spellPhaseMask;

  @FoxyFieldMeaning.flags(
    FoxyMetadataSpellMessages.spellEnchantProcDataProcEx,
    flags: SpellFlags.spellProcHitMaskOptions,
  )
  @FoxyFullField('HitMask')
  final int hitMask;

  @FoxyFieldMeaning.flags(
    FoxyMetadataSpellMessages.spellProcAttributesMask,
    flags: SpellFlags.spellProcAttributesMaskOptions,
  )
  @FoxyFullField('AttributesMask')
  final int attributesMask;

  @FoxyFieldMeaning.flags(
    FoxyMetadataSpellMessages.spellProcDisableEffectsMask,
    flags: SpellFlags.spellProcDisableEffectsMaskOptions,
  )
  @FoxyFullField('DisableEffectsMask')
  final int disableEffectsMask;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataSpellMessages.spellProcProcsPerMinute,
    description: FoxyMetadataSpellMessages.spellProcProcsPerMinuteDescription,
  )
  @FoxyFullField('ProcsPerMinute')
  final double procsPerMinute;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataSpellMessages.spellProcChance,
    description: FoxyMetadataSpellMessages.spellProcChanceDescription2,
  )
  @FoxyFullField('Chance')
  final double chance;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataSpellMessages.spellProcCooldown,
    specialValues: {
      0: FoxyMetadataSpellMessages.spellProcCooldownSpecialValues,
    },
    description: FoxyMetadataSpellMessages.spellProcCooldownDescription,
  )
  @FoxyFullField('Cooldown')
  final int cooldown;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataSpellMessages.spellProcCharges,
    specialValues: {
      0: FoxyMetadataSpellMessages.spellProcChargesSpecialValues2,
    },
    description: FoxyMetadataSpellMessages.spellProcChargesDescription2,
  )
  @FoxyFullField('Charges')
  final int charges;

  const SpellProcEntity({
    this.spellId = 0,
    this.schoolMask = 0,
    this.spellFamilyName = 0,
    this.spellFamilyMask0 = 0,
    this.spellFamilyMask1 = 0,
    this.spellFamilyMask2 = 0,
    this.procFlags = 0,
    this.spellTypeMask = 0,
    this.spellPhaseMask = 0,
    this.hitMask = 0,
    this.attributesMask = 0,
    this.disableEffectsMask = 0,
    this.procsPerMinute = 0,
    this.chance = 0,
    this.cooldown = 0,
    this.charges = 0,
  });

  factory SpellProcEntity.fromJson(Map<String, dynamic> json) =>
      _SpellProcEntityMixin.fromJson(json);
}
