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
    FoxyMetadataMessages.menuSpellTitle,
    negativeMeaning: FoxyMetadataMessages.spellProcSpellIdNegativeMeaning,
    table: 'foxy.dbc_spell',
    column: 'ID',
    description: FoxyMetadataMessages.spellProcSpellIdDescription,
  )
  @FoxyFullField('SpellId', key: true)
  final int spellId;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.creatureImmunitySchoolMask,
    flags: SpellFlags.spellSchoolMaskOptions,
  )
  @FoxyFullField('SchoolMask')
  final int schoolMask;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.spellSpellClassSet,
    values: SpellEnums.spellFamilyNameOptions,
  )
  @FoxyFullField('SpellFamilyName')
  final int spellFamilyName;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.spellProcSpellFamilyMask0,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('SpellFamilyMask0')
  final int spellFamilyMask0;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.spellProcSpellFamilyMask1,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('SpellFamilyMask1')
  final int spellFamilyMask1;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.spellProcSpellFamilyMask2,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('SpellFamilyMask2')
  final int spellFamilyMask2;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.spellProcTypeMask,
    flags: SpellFlags.spellProcFlagsOptions,
  )
  @FoxyFullField('ProcFlags')
  final int procFlags;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.spellProcSpellTypeMask,
    flags: SpellFlags.spellProcTypeMaskOptions,
  )
  @FoxyFullField('SpellTypeMask')
  final int spellTypeMask;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.spellProcSpellPhaseMask,
    flags: SpellFlags.spellProcPhaseMaskOptions,
  )
  @FoxyFullField('SpellPhaseMask')
  final int spellPhaseMask;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.spellEnchantProcDataProcEx,
    flags: SpellFlags.spellProcHitMaskOptions,
  )
  @FoxyFullField('HitMask')
  final int hitMask;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.spellProcAttributesMask,
    flags: SpellFlags.spellProcAttributesMaskOptions,
  )
  @FoxyFullField('AttributesMask')
  final int attributesMask;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.spellProcDisableEffectsMask,
    flags: SpellFlags.spellProcDisableEffectsMaskOptions,
  )
  @FoxyFullField('DisableEffectsMask')
  final int disableEffectsMask;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.spellProcProcsPerMinute,
    description: FoxyMetadataMessages.spellProcProcsPerMinuteDescription,
  )
  @FoxyFullField('ProcsPerMinute')
  final double procsPerMinute;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.spellProcChance,
    description: FoxyMetadataMessages.spellProcChanceDescription2,
  )
  @FoxyFullField('Chance')
  final double chance;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.spellProcCooldown,
    specialValues: {0: FoxyMetadataMessages.spellProcCooldownSpecialValues},
    description: FoxyMetadataMessages.spellProcCooldownDescription,
  )
  @FoxyFullField('Cooldown')
  final int cooldown;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.spellProcCharges,
    specialValues: {0: FoxyMetadataMessages.spellProcChargesSpecialValues2},
    description: FoxyMetadataMessages.spellProcChargesDescription2,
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
