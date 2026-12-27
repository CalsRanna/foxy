import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'spell_proc_entity.g.dart';

/// Spell aura proc overrides (`spell_proc`).
@FoxyBriefEntity()
@FoxyFullEntity()
class SpellProcEntity with _SpellProcEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    '法术',
    negativeMeaning: '以首级法术为基础应用到所有等级',
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('SpellId', key: true)
  final int spellId;

  @FoxyFieldMeaning.flags('法术学派掩码', flags: SpellFlags.spellSchoolMaskOptions)
  @FoxyFullField('SchoolMask')
  final int schoolMask;

  @FoxyFieldMeaning.enumValues('法术族', values: SpellEnums.spellFamilyNameOptions)
  @FoxyFullField('SpellFamilyName')
  final int spellFamilyName;

  @FoxyFieldMeaning.flags('法术族掩码0', flags: SpellFlags.spellClassMaskBits)
  @FoxyFullField('SpellFamilyMask0')
  final int spellFamilyMask0;

  @FoxyFieldMeaning.flags('法术族掩码1', flags: SpellFlags.spellClassMaskBits)
  @FoxyFullField('SpellFamilyMask1')
  final int spellFamilyMask1;

  @FoxyFieldMeaning.flags('法术族掩码2', flags: SpellFlags.spellClassMaskBits)
  @FoxyFullField('SpellFamilyMask2')
  final int spellFamilyMask2;

  @FoxyFieldMeaning.flags('触发标志', flags: SpellFlags.spellProcFlagsOptions)
  @FoxyFullField('ProcFlags')
  final int procFlags;

  @FoxyFieldMeaning.flags('法术类型掩码', flags: SpellFlags.spellProcTypeMaskOptions)
  @FoxyFullField('SpellTypeMask')
  final int spellTypeMask;

  @FoxyFieldMeaning.flags('施法阶段掩码', flags: SpellFlags.spellProcPhaseMaskOptions)
  @FoxyFullField('SpellPhaseMask')
  final int spellPhaseMask;

  @FoxyFieldMeaning.flags('命中结果掩码', flags: SpellFlags.spellProcHitMaskOptions)
  @FoxyFullField('HitMask')
  final int hitMask;

  @FoxyFieldMeaning.flags(
    '触发属性掩码',
    flags: SpellFlags.spellProcAttributesMaskOptions,
  )
  @FoxyFullField('AttributesMask')
  final int attributesMask;

  @FoxyFieldMeaning.flags(
    '禁用效果掩码',
    flags: SpellFlags.spellProcDisableEffectsMaskOptions,
  )
  @FoxyFullField('DisableEffectsMask')
  final int disableEffectsMask;

  @FoxyBriefField()
  @FoxyFullField('ProcsPerMinute')
  final double procsPerMinute;

  @FoxyBriefField()
  @FoxyFullField('Chance')
  final double chance;

  @FoxyBriefField()
  @FoxyFullField('Cooldown')
  final int cooldown;

  @FoxyBriefField()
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
