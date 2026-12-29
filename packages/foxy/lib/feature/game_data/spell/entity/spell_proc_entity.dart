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
    FoxyMsg.metadataMenuSpellTitle,
    negativeMeaning: FoxyMsg.metadataSpellProcSpellIdNegativeMeaning,
    table: 'foxy.dbc_spell',
    column: 'ID',
    description: FoxyMsg.metadataSpellProcSpellIdDescription,
  )
  @FoxyFullField('SpellId', key: true)
  final int spellId;

  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataCreatureImmunitySchoolMask,
    flags: SpellFlags.spellSchoolMaskOptions,
  )
  @FoxyFullField('SchoolMask')
  final int schoolMask;

  @FoxyFieldMeaning.enumValues(
    FoxyMsg.metadataSpellSpellClassSet,
    values: SpellEnums.spellFamilyNameOptions,
  )
  @FoxyFullField('SpellFamilyName')
  final int spellFamilyName;

  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataSpellProcSpellFamilyMask0,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('SpellFamilyMask0')
  final int spellFamilyMask0;

  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataSpellProcSpellFamilyMask1,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('SpellFamilyMask1')
  final int spellFamilyMask1;

  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataSpellProcSpellFamilyMask2,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('SpellFamilyMask2')
  final int spellFamilyMask2;

  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataSpellProcTypeMask,
    flags: SpellFlags.spellProcFlagsOptions,
  )
  @FoxyFullField('ProcFlags')
  final int procFlags;

  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataSpellProcSpellTypeMask,
    flags: SpellFlags.spellProcTypeMaskOptions,
  )
  @FoxyFullField('SpellTypeMask')
  final int spellTypeMask;

  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataSpellProcSpellPhaseMask,
    flags: SpellFlags.spellProcPhaseMaskOptions,
  )
  @FoxyFullField('SpellPhaseMask')
  final int spellPhaseMask;

  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataSpellEnchantProcDataProcEx,
    flags: SpellFlags.spellProcHitMaskOptions,
  )
  @FoxyFullField('HitMask')
  final int hitMask;

  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataSpellProcAttributesMask,
    flags: SpellFlags.spellProcAttributesMaskOptions,
  )
  @FoxyFullField('AttributesMask')
  final int attributesMask;

  @FoxyFieldMeaning.flags(
    FoxyMsg.metadataSpellProcDisableEffectsMask,
    flags: SpellFlags.spellProcDisableEffectsMaskOptions,
  )
  @FoxyFullField('DisableEffectsMask')
  final int disableEffectsMask;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMsg.metadataSpellProcProcsPerMinute,
    description: FoxyMsg.metadataSpellProcProcsPerMinuteDescription,
  )
  @FoxyFullField('ProcsPerMinute')
  final double procsPerMinute;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMsg.metadataSpellProcChance,
    description: FoxyMsg.metadataSpellProcChanceDescription2,
  )
  @FoxyFullField('Chance')
  final double chance;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMsg.metadataSpellProcCooldown,
    specialValues: {0: FoxyMsg.metadataSpellProcCooldownSpecialValues},
    description: FoxyMsg.metadataSpellProcCooldownDescription,
  )
  @FoxyFullField('Cooldown')
  final int cooldown;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMsg.metadataSpellProcCharges,
    specialValues: {0: FoxyMsg.metadataSpellProcChargesSpecialValues2},
    description: FoxyMsg.metadataSpellProcChargesDescription2,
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
