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
    FoxyDefaults.metadataMenuSpellTitle,
    negativeMeaning: FoxyDefaults.metadataSpellProcSpellIdNegativeMeaning,
    table: 'foxy.dbc_spell',
    column: 'ID',
    description: FoxyDefaults.metadataSpellProcSpellIdDescription,
  )
  @FoxyFullField('SpellId', key: true)
  final int spellId;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataCreatureImmunitySchoolMask,
    flags: SpellFlags.spellSchoolMaskOptions,
  )
  @FoxyFullField('SchoolMask')
  final int schoolMask;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataSpellSpellClassSet,
    values: SpellEnums.spellFamilyNameOptions,
  )
  @FoxyFullField('SpellFamilyName')
  final int spellFamilyName;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataSpellProcSpellFamilyMask0,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('SpellFamilyMask0')
  final int spellFamilyMask0;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataSpellProcSpellFamilyMask1,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('SpellFamilyMask1')
  final int spellFamilyMask1;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataSpellProcSpellFamilyMask2,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('SpellFamilyMask2')
  final int spellFamilyMask2;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataSpellProcTypeMask,
    flags: SpellFlags.spellProcFlagsOptions,
  )
  @FoxyFullField('ProcFlags')
  final int procFlags;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataSpellProcSpellTypeMask,
    flags: SpellFlags.spellProcTypeMaskOptions,
  )
  @FoxyFullField('SpellTypeMask')
  final int spellTypeMask;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataSpellProcSpellPhaseMask,
    flags: SpellFlags.spellProcPhaseMaskOptions,
  )
  @FoxyFullField('SpellPhaseMask')
  final int spellPhaseMask;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataSpellEnchantProcDataProcEx,
    flags: SpellFlags.spellProcHitMaskOptions,
  )
  @FoxyFullField('HitMask')
  final int hitMask;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataSpellProcAttributesMask,
    flags: SpellFlags.spellProcAttributesMaskOptions,
  )
  @FoxyFullField('AttributesMask')
  final int attributesMask;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataSpellProcDisableEffectsMask,
    flags: SpellFlags.spellProcDisableEffectsMaskOptions,
  )
  @FoxyFullField('DisableEffectsMask')
  final int disableEffectsMask;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataSpellProcProcsPerMinute,
    description: FoxyDefaults.metadataSpellProcProcsPerMinuteDescription,
  )
  @FoxyFullField('ProcsPerMinute')
  final double procsPerMinute;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataSpellProcChance,
    description: FoxyDefaults.metadataSpellProcChanceDescription2,
  )
  @FoxyFullField('Chance')
  final double chance;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataSpellProcCooldown,
    specialValues: {0: FoxyDefaults.metadataSpellProcCooldownSpecialValues},
    description: FoxyDefaults.metadataSpellProcCooldownDescription,
  )
  @FoxyFullField('Cooldown')
  final int cooldown;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataSpellProcCharges,
    specialValues: {0: FoxyDefaults.metadataSpellProcChargesSpecialValues2},
    description: FoxyDefaults.metadataSpellProcChargesDescription2,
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
