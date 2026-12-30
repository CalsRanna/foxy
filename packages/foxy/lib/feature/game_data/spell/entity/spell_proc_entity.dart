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
    FoxyConstMessages.metadataMenuSpellTitle,
    negativeMeaning: FoxyConstMessages.metadataSpellProcSpellIdNegativeMeaning,
    table: 'foxy.dbc_spell',
    column: 'ID',
    description: FoxyConstMessages.metadataSpellProcSpellIdDescription,
  )
  @FoxyFullField('SpellId', key: true)
  final int spellId;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataCreatureImmunitySchoolMask,
    flags: SpellFlags.spellSchoolMaskOptions,
  )
  @FoxyFullField('SchoolMask')
  final int schoolMask;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellSpellClassSet,
    values: SpellEnums.spellFamilyNameOptions,
  )
  @FoxyFullField('SpellFamilyName')
  final int spellFamilyName;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellProcSpellFamilyMask0,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('SpellFamilyMask0')
  final int spellFamilyMask0;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellProcSpellFamilyMask1,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('SpellFamilyMask1')
  final int spellFamilyMask1;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellProcSpellFamilyMask2,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('SpellFamilyMask2')
  final int spellFamilyMask2;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellProcTypeMask,
    flags: SpellFlags.spellProcFlagsOptions,
  )
  @FoxyFullField('ProcFlags')
  final int procFlags;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellProcSpellTypeMask,
    flags: SpellFlags.spellProcTypeMaskOptions,
  )
  @FoxyFullField('SpellTypeMask')
  final int spellTypeMask;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellProcSpellPhaseMask,
    flags: SpellFlags.spellProcPhaseMaskOptions,
  )
  @FoxyFullField('SpellPhaseMask')
  final int spellPhaseMask;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellEnchantProcDataProcEx,
    flags: SpellFlags.spellProcHitMaskOptions,
  )
  @FoxyFullField('HitMask')
  final int hitMask;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellProcAttributesMask,
    flags: SpellFlags.spellProcAttributesMaskOptions,
  )
  @FoxyFullField('AttributesMask')
  final int attributesMask;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellProcDisableEffectsMask,
    flags: SpellFlags.spellProcDisableEffectsMaskOptions,
  )
  @FoxyFullField('DisableEffectsMask')
  final int disableEffectsMask;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellProcProcsPerMinute,
    description: FoxyConstMessages.metadataSpellProcProcsPerMinuteDescription,
  )
  @FoxyFullField('ProcsPerMinute')
  final double procsPerMinute;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellProcChance,
    description: FoxyConstMessages.metadataSpellProcChanceDescription2,
  )
  @FoxyFullField('Chance')
  final double chance;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellProcCooldown,
    specialValues: {
      0: FoxyConstMessages.metadataSpellProcCooldownSpecialValues,
    },
    description: FoxyConstMessages.metadataSpellProcCooldownDescription,
  )
  @FoxyFullField('Cooldown')
  final int cooldown;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellProcCharges,
    specialValues: {
      0: FoxyConstMessages.metadataSpellProcChargesSpecialValues2,
    },
    description: FoxyConstMessages.metadataSpellProcChargesDescription2,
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
