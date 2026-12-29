// Spell flag constant definitions
// Source: AzerothCore SharedDefines.h SpellAttr0-7, SpellDefines.h

import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_game/src/definition/item_constants.dart';
import 'package:foxy_i18n/message.dart';

abstract final class SpellFlags {
  /// Spell-school mask (SchoolMask)
  static const spellSchoolMaskOptions = [
    FlagItem(
      0x01,
      FoxyMsg.gameSpellFlagsDamageSchoolOptionsValue0,
      FoxyMsg.gameSpellFlagsSpellSchoolMaskOptionsValue1,
    ),
    FlagItem(
      0x02,
      FoxyMsg.gameSpellFlagsResistanceSchoolOptionsValue1,
      FoxyMsg.gameSpellFlagsSpellSchoolMaskOptionsValue1,
    ),
    FlagItem(
      0x04,
      FoxyMsg.gameSpellFlagsResistanceSchoolOptionsValue2,
      FoxyMsg.gameSpellFlagsSpellSchoolMaskOptionsValue1,
    ),
    FlagItem(
      0x08,
      FoxyMsg.gameSpellFlagsResistanceSchoolOptionsValue3,
      FoxyMsg.gameSpellFlagsSpellSchoolMaskOptionsValue1,
    ),
    FlagItem(
      0x10,
      FoxyMsg.gameSpellFlagsResistanceSchoolOptionsValue4,
      FoxyMsg.gameSpellFlagsSpellSchoolMaskOptionsValue1,
    ),
    FlagItem(
      0x20,
      FoxyMsg.gameSpellFlagsResistanceSchoolOptionsValue5,
      FoxyMsg.gameSpellFlagsSpellSchoolMaskOptionsValue1,
    ),
    FlagItem(
      0x40,
      FoxyMsg.gameSpellFlagsResistanceSchoolOptionsValue6,
      FoxyMsg.gameSpellFlagsSpellSchoolMaskOptionsValue1,
    ),
  ];

  /// Proc flags mask (ProcFlags)
  static const spellProcFlagsOptions = [
    FlagItem(0x00000001, FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue1),
    FlagItem(0x00000002, FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue2),
    FlagItem(0x00000004, FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue4),
    FlagItem(0x00000008, FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue8),
    FlagItem(0x00000010, FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue16),
    FlagItem(0x00000020, FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue32),
    FlagItem(0x00000040, FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue64),
    FlagItem(0x00000080, FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue128),
    FlagItem(0x00000100, FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue256),
    FlagItem(0x00000200, FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue512),
    FlagItem(0x00000400, FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue1024),
    FlagItem(0x00000800, FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue2048),
    FlagItem(0x00001000, FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue4096),
    FlagItem(0x00002000, FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue8192),
    FlagItem(0x00004000, FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue16384),
    FlagItem(0x00008000, FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue32768),
    FlagItem(0x00010000, FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue65536),
    FlagItem(
      0x00020000,
      FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyMsg.gameSpellFlagsSpellProcFlagsOptionsValue16777216,
    ),
  ];

  /// Spell proc spell-type mask (SpellMgr.h ProcFlagsSpellType)
  static const spellProcTypeMaskOptions = [
    FlagItem(0x00000001, FoxyMsg.gameSpellFlagsSpellModOpOptionsValue0),
    FlagItem(0x00000002, FoxyMsg.gameSpellFlagsSpellEffectOptionsValue10),
    FlagItem(0x00000004, FoxyMsg.gameSpellFlagsSpellProcTypeMaskOptionsValue4),
  ];

  /// Spell proc phase mask (SpellMgr.h ProcFlagsSpellPhase)
  static const spellProcPhaseMaskOptions = [
    FlagItem(0x00000001, FoxyMsg.gameSpellFlagsSpellProcPhaseMaskOptionsValue1),
    FlagItem(0x00000002, FoxyMsg.gameSpellFlagsSpellProcPhaseMaskOptionsValue2),
    FlagItem(0x00000004, FoxyMsg.gameSpellFlagsSpellProcPhaseMaskOptionsValue4),
  ];

  /// Spell proc hit mask (SpellMgr.h ProcFlagsHit, also used by
  /// spell_enchant_proc_data.procEx)
  static const spellProcHitMaskOptions = [
    FlagItem(0x00000001, FoxyMsg.gameSpellFlagsSpellProcHitMaskOptionsValue1),
    FlagItem(0x00000002, FoxyMsg.gameSpellFlagsSpellProcHitMaskOptionsValue2),
    FlagItem(0x00000004, FoxyMsg.gameSpellFlagsSpellProcHitMaskOptionsValue4),
    FlagItem(0x00000008, FoxyMsg.gameSpellFlagsSpellProcHitMaskOptionsValue8),
    FlagItem(0x00000010, FoxyMsg.gameSpellFlagsSpellEffectOptionsValue20),
    FlagItem(0x00000020, FoxyMsg.gameSpellFlagsSpellEffectOptionsValue22),
    FlagItem(0x00000040, FoxyMsg.gameSpellFlagsSpellEffectOptionsValue23),
    FlagItem(
      0x00000080,
      FoxyMsg.gameSpellFlagsConditionUnitStateFlagsValue4194304,
    ),
    FlagItem(0x00000100, FoxyMsg.gameSpellFlagsSpellProcHitMaskOptionsValue256),
    FlagItem(0x00000200, FoxyMsg.gameSpellFlagsSpellProcHitMaskOptionsValue512),
    FlagItem(
      0x00000400,
      FoxyMsg.gameSpellFlagsSpellProcHitMaskOptionsValue1024,
    ),
    FlagItem(
      0x00000800,
      FoxyMsg.gameSpellFlagsSpellProcHitMaskOptionsValue2048,
    ),
    FlagItem(
      0x00001000,
      FoxyMsg.gameSpellFlagsMechanicImmuneMaskOptionsValue67108864,
    ),
    FlagItem(
      0x00002000,
      FoxyMsg.gameSpellFlagsSpellProcHitMaskOptionsValue8192,
    ),
  ];

  /// Spell proc attribute mask (SpellMgr.h ProcAttributes)
  static const spellProcAttributesMaskOptions = [
    FlagItem(
      0x00000001,
      FoxyMsg.gameSpellFlagsSpellProcAttributesMaskOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyMsg.gameSpellFlagsSpellProcAttributesMaskOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyMsg.gameSpellFlagsSpellProcAttributesMaskOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyMsg.gameSpellFlagsSpellProcAttributesMaskOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyMsg.gameSpellFlagsSpellProcAttributesMaskOptionsValue16,
    ),
    FlagItem(
      0x00000080,
      FoxyMsg.gameSpellFlagsSpellProcAttributesMaskOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyMsg.gameSpellFlagsSpellProcAttributesMaskOptionsValue256,
    ),
  ];

  /// Disabled spell-effect index bitmask (`spell_proc.DisableEffectsMask`).
  static const spellProcDisableEffectsMaskOptions = [
    FlagItem(
      0x01,
      FoxyMsg.gameSpellFlagsSpellProcDisableEffectsMaskOptionsValue1,
    ),
    FlagItem(
      0x02,
      FoxyMsg.gameSpellFlagsSpellProcDisableEffectsMaskOptionsValue2,
    ),
    FlagItem(
      0x04,
      FoxyMsg.gameSpellFlagsSpellProcDisableEffectsMaskOptionsValue4,
    ),
  ];

  /// Enchantment proc attribute mask (SpellMgr.h EnchantProcAttributes)
  static const enchantProcAttributeMaskOptions = [
    FlagItem(
      0x00000001,
      FoxyMsg.gameSpellFlagsEnchantProcAttributeMaskOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyMsg.gameSpellFlagsEnchantProcAttributeMaskOptionsValue2,
    ),
  ];

  /// Interrupt flags (SpellInterruptFlags)
  static const spellInterruptFlagsOptions = [
    FlagItem(0x01, FoxyMsg.gameSpellFlagsSpellInterruptFlagsOptionsValue1),
    FlagItem(0x02, FoxyMsg.gameSpellFlagsSpellInterruptFlagsOptionsValue2),
    FlagItem(0x04, FoxyMsg.gameSpellFlagsSpellInterruptFlagsOptionsValue4),
    FlagItem(
      0x08,
      FoxyMsg.gameSpellFlagsMechanicImmuneMaskOptionsValue67108864,
    ),
    FlagItem(0x10, FoxyMsg.gameSpellFlagsSpellInterruptFlagsOptionsValue16),
    FlagItem(0x20, FoxyMsg.gameSpellFlagsSpellInterruptFlagsOptionsValue32),
  ];

  /// Facing flags (SpellFacingFlags)
  static const spellFacingFlagsOptions = [
    FlagItem(0x0001, FoxyMsg.gameSpellFlagsSpellFacingFlagsOptionsValue1),
  ];

  /// Individual physical bits of SpellInfo.h SpellCustomAttributes.
  /// FORCE_AURA_SAVING (0x20000800) is a combined alias of two existing bits;
  /// not listed again as an option.
  static const spellCustomAttributeOptions = [
    FlagItem(
      0x00000001,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      FoxyMsg.gameSpellFlagsConditionUnitStateFlagsValue131072,
    ),
    FlagItem(0x00000400, FoxyMsg.gameSpellFlagsSpellEffectOptionsValue71),
    FlagItem(
      0x00000800,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue2048,
    ),
    FlagItem(
      0x00001000,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue4096,
    ),
    FlagItem(
      0x00002000,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue8192,
    ),
    FlagItem(
      0x00004000,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue16384,
    ),
    FlagItem(0x00008000, FoxyMsg.gameSpellFlagsSpellModOpOptionsValue13),
    FlagItem(
      0x00010000,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue65536,
    ),
    FlagItem(
      0x00020000,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue16777216,
    ),
    FlagItem(
      0x02000000,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue33554432,
    ),
    FlagItem(
      0x04000000,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue67108864,
    ),
    FlagItem(
      0x08000000,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue134217728,
    ),
    FlagItem(
      0x10000000,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue268435456,
    ),
    FlagItem(
      0x20000000,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue536870912,
    ),
    FlagItem(
      0x40000000,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue1073741824,
    ),
    FlagItem(
      0x80000000,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue2147483648,
    ),
  ];

  /// Category-mask bits (each bit maps to one spell within the spell family)
  static const spellClassMaskBits = [
    FlagItem(0x00000001, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue1),
    FlagItem(0x00000002, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue2),
    FlagItem(0x00000004, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue4),
    FlagItem(0x00000008, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue8),
    FlagItem(0x00000010, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue16),
    FlagItem(0x00000020, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue32),
    FlagItem(0x00000040, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue64),
    FlagItem(0x00000080, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue128),
    FlagItem(0x00000100, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue256),
    FlagItem(0x00000200, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue512),
    FlagItem(0x00000400, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue1024),
    FlagItem(0x00000800, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue2048),
    FlagItem(0x00001000, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue4096),
    FlagItem(0x00002000, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue8192),
    FlagItem(0x00004000, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue16384),
    FlagItem(0x00008000, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue32768),
    FlagItem(0x00010000, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue65536),
    FlagItem(0x00020000, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue131072),
    FlagItem(0x00040000, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue262144),
    FlagItem(0x00080000, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue524288),
    FlagItem(0x00100000, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue1048576),
    FlagItem(0x00200000, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue2097152),
    FlagItem(0x00400000, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue4194304),
    FlagItem(0x00800000, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue8388608),
    FlagItem(0x01000000, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue16777216),
    FlagItem(0x02000000, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue33554432),
    FlagItem(0x04000000, FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue67108864),
    FlagItem(
      0x08000000,
      FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue134217728,
    ),
    FlagItem(
      0x10000000,
      FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue268435456,
    ),
    FlagItem(
      0x20000000,
      FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue536870912,
    ),
    FlagItem(
      0x40000000,
      FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue1073741824,
    ),
    FlagItem(
      0x80000000,
      FoxyMsg.gameSpellFlagsSpellClassMaskBitsValue2147483648,
    ),
  ];

  /// Channel interrupt flags (SpellChannelInterruptFlags)
  static const spellChannelInterruptFlagsOptions = [
    FlagItem(
      0x0008,
      FoxyMsg.gameSpellFlagsMechanicImmuneMaskOptionsValue67108864,
    ),
    FlagItem(0x4000, FoxyMsg.gameSpellFlagsDelay),
  ];

  /// Target-limit flags (SpellCastTargetFlags)
  static const spellCastTargetFlagsOptions = [
    FlagItem(
      0x00000002,
      FoxyMsg.gameSpellFlagsConditionObjectTypeMaskFlagsValue8,
    ),
    FlagItem(
      0x00000004,
      FoxyMsg.gameSpellFlagsSpellCastTargetFlagsOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyMsg.gameSpellFlagsSpellCastTargetFlagsOptionsValue8,
    ),
    FlagItem(0x00000010, FoxyMsg.gameSpellFlagsConditionTypeOptionsValue2),
    FlagItem(
      0x00000020,
      FoxyMsg.gameSpellFlagsSpellCastTargetFlagsOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      FoxyMsg.gameSpellFlagsSpellCastTargetFlagsOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      FoxyMsg.gameSpellFlagsSpellCastTargetFlagsOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyMsg.gameSpellFlagsSpellCastTargetFlagsOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      FoxyMsg.gameSpellFlagsSpellCastTargetFlagsOptionsValue512,
    ),
    FlagItem(
      0x00000400,
      FoxyMsg.gameSpellFlagsSpellCastTargetFlagsOptionsValue1024,
    ),
    FlagItem(
      0x00000800,
      FoxyMsg.gameSpellFlagsConditionObjectTypeMaskFlagsValue32,
    ),
    FlagItem(
      0x00001000,
      FoxyMsg.gameSpellFlagsSpellCastTargetFlagsOptionsValue4096,
    ),
    FlagItem(
      0x00002000,
      FoxyMsg.gameSpellFlagsSpellCastTargetFlagsOptionsValue8192,
    ),
    FlagItem(
      0x00004000,
      FoxyMsg.gameSpellFlagsSpellCastTargetFlagsOptionsValue16384,
    ),
    FlagItem(
      0x00008000,
      FoxyMsg.gameSpellFlagsSpellCastTargetFlagsOptionsValue32768,
    ),
    FlagItem(
      0x00010000,
      FoxyMsg.gameSpellFlagsSpellImplicitTargetOptionsValue90,
    ),
    FlagItem(
      0x00020000,
      FoxyMsg.gameSpellFlagsSpellCastTargetFlagsOptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyMsg.gameSpellFlagsSpellImplicitTargetOptionsValue87,
    ),
    FlagItem(
      0x00100000,
      FoxyMsg.gameSpellFlagsSpellCastTargetFlagsOptionsValue1048576,
    ),
  ];

  /// Aura interrupt flags (SpellAuraInterruptFlags)
  static const spellAuraInterruptFlagsOptions = [
    FlagItem(
      0x00000001,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyMsg.gameSpellFlagsAchievementCriteriaTimedTypeOptionsValue5,
    ),
    FlagItem(
      0x00000008,
      FoxyMsg.gameSpellFlagsConditionUnitStateFlagsValue1048576,
    ),
    FlagItem(
      0x00000010,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue512,
    ),
    FlagItem(
      0x00000400,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue1024,
    ),
    FlagItem(
      0x00000800,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue2048,
    ),
    FlagItem(0x00001000, FoxyMsg.gameSpellFlagsConditionUnitStateFlagsValue2),
    FlagItem(
      0x00002000,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue8192,
    ),
    FlagItem(
      0x00004000,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue16384,
    ),
    FlagItem(
      0x00008000,
      FoxyMsg.gameSpellFlagsMechanicImmuneMaskOptionsValue131072,
    ),
    FlagItem(
      0x00010000,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue65536,
    ),
    FlagItem(
      0x00020000,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue256,
    ),
    FlagItem(
      0x02000000,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue33554432,
    ),
    FlagItem(
      0x80000000,
      FoxyMsg.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue21474836,
    ),
  ];

  /// AttributesExG (SpellAttr7)
  static const spellAttr7Options = [
    FlagItem(0x00000001, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue1),
    FlagItem(0x00000002, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue2),
    FlagItem(
      0x00000004,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue4,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00000008, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue8),
    FlagItem(0x00000010, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue16),
    FlagItem(0x00000020, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue32),
    FlagItem(0x00000040, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue64),
    FlagItem(0x00000080, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue128),
    FlagItem(0x00000100, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue256),
    FlagItem(0x00000200, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue512),
    FlagItem(0x00000400, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue1024),
    FlagItem(0x00000800, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue2048),
    FlagItem(0x00001000, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue4096),
    FlagItem(0x00002000, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue8192),
    FlagItem(0x00004000, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue16384),
    FlagItem(0x00008000, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue32768),
    FlagItem(0x00010000, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue65536),
    FlagItem(0x00020000, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue131072),
    FlagItem(0x00040000, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue262144),
    FlagItem(0x00080000, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue524288),
    FlagItem(0x00100000, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue1048576),
    FlagItem(0x00200000, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue2097152),
    FlagItem(0x00400000, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue4194304),
    FlagItem(0x00800000, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue8388608),
    FlagItem(0x01000000, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue16777216),
    FlagItem(0x02000000, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue33554432),
    FlagItem(0x04000000, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue67108864),
    FlagItem(0x08000000, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue134217728),
    FlagItem(
      0x10000000,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue268435456,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x20000000, FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue536870912),
    FlagItem(
      0x40000000,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue1073741824,
    ),
    FlagItem(
      0x80000000,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue2147483648,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
  ];

  /// AttributesExF (SpellAttr6)
  static const spellAttr6Options = [
    FlagItem(
      0x00000001,
      FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue1,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00000002, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue2),
    FlagItem(0x00000004, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue4),
    FlagItem(0x00000008, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue8),
    FlagItem(0x00000010, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue16),
    FlagItem(0x00000020, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue32),
    FlagItem(
      0x00000040,
      FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue64,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00000080, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue128),
    FlagItem(0x00000100, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue256),
    FlagItem(0x00000200, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue512),
    FlagItem(0x00000400, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue1024),
    FlagItem(0x00000800, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue2048),
    FlagItem(0x00001000, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue4096),
    FlagItem(0x00002000, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue8192),
    FlagItem(0x00004000, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue16384),
    FlagItem(0x00008000, FoxyMsg.gameSpellFlagsSpellModOpOptionsValue9),
    FlagItem(0x00010000, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue65536),
    FlagItem(0x00020000, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue131072),
    FlagItem(0x00040000, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue262144),
    FlagItem(0x00080000, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue524288),
    FlagItem(
      0x00100000,
      FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue1048576,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x00200000,
      FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue2097152,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00400000, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue4194304),
    FlagItem(0x00800000, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue8388608),
    FlagItem(0x01000000, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue16777216),
    FlagItem(0x02000000, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue33554432),
    FlagItem(0x04000000, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue67108864),
    FlagItem(0x08000000, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue134217728),
    FlagItem(0x10000000, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue268435456),
    FlagItem(0x20000000, FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue536870912),
    FlagItem(
      0x40000000,
      FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue1073741824,
    ),
    FlagItem(
      0x80000000,
      FoxyMsg.gameSpellFlagsSpellAttr6OptionsValue2147483648,
    ),
  ];

  /// AttributesExE (SpellAttr5)
  static const spellAttr5Options = [
    FlagItem(0x00000001, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue1),
    FlagItem(0x00000002, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue2),
    FlagItem(0x00000004, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue4),
    FlagItem(0x00000008, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue8),
    FlagItem(0x00000010, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue16),
    FlagItem(0x00000020, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue32),
    FlagItem(0x00000040, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue64),
    FlagItem(0x00000080, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue128),
    FlagItem(0x00000100, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue256),
    FlagItem(0x00000200, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue512),
    FlagItem(0x00000400, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue1024),
    FlagItem(
      0x00000800,
      FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue2048,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00001000, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue4096),
    FlagItem(0x00002000, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue8192),
    FlagItem(0x00004000, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue16384),
    FlagItem(0x00008000, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue32768),
    FlagItem(0x00010000, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue65536),
    FlagItem(0x00020000, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue131072),
    FlagItem(0x00040000, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue262144),
    FlagItem(0x00080000, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue524288),
    FlagItem(0x00100000, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue1048576),
    FlagItem(0x00200000, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue2097152),
    FlagItem(0x00400000, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue4194304),
    FlagItem(0x00800000, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue8388608),
    FlagItem(0x01000000, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue16777216),
    FlagItem(0x02000000, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue33554432),
    FlagItem(0x04000000, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue67108864),
    FlagItem(
      0x08000000,
      FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue134217728,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x10000000,
      FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue268435456,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x20000000, FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue536870912),
    FlagItem(
      0x40000000,
      FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue1073741824,
    ),
    FlagItem(
      0x80000000,
      FoxyMsg.gameSpellFlagsSpellAttr5OptionsValue2147483648,
    ),
  ];

  /// AttributesExD (SpellAttr4)
  static const spellAttr4Options = [
    FlagItem(0x00000001, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue1),
    FlagItem(0x00000002, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue2),
    FlagItem(0x00000004, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue4),
    FlagItem(0x00000008, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue8),
    FlagItem(0x00000010, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue16),
    FlagItem(0x00000020, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue32),
    FlagItem(0x00000040, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue64),
    FlagItem(0x00000080, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue128),
    FlagItem(0x00000100, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue256),
    FlagItem(
      0x00000200,
      FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue512,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00000400, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue1024),
    FlagItem(0x00000800, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue2048),
    FlagItem(0x00001000, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue4096),
    FlagItem(0x00002000, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue8192),
    FlagItem(0x00004000, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue16384),
    FlagItem(0x0000_8000, FoxyMsg.gameSpellFlagsNotInTheBookOfMagic),
    FlagItem(0x00010000, FoxyMsg.gameSpellFlagsItemFlagOptionsValue67108864),
    FlagItem(0x00020000, FoxyMsg.gameSpellFlagsItemFlagOptionsValue2097152),
    FlagItem(0x00040000, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue262144),
    FlagItem(0x00080000, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue524288),
    FlagItem(
      0x00100000,
      FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue1048576,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00200000, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue2097152),
    FlagItem(0x00400000, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue4194304),
    FlagItem(0x00800000, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue8388608),
    FlagItem(0x01000000, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue16777216),
    FlagItem(0x02000000, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue33554432),
    FlagItem(0x04000000, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue67108864),
    FlagItem(0x08000000, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue134217728),
    FlagItem(0x10000000, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue268435456),
    FlagItem(0x20000000, FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue536870912),
    FlagItem(
      0x80000000,
      FoxyMsg.gameSpellFlagsSpellAttr4OptionsValue2147483648,
    ),
  ];

  /// AttributesExC (SpellAttr3)
  static const spellAttr3Options = [
    FlagItem(0x00000001, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue1),
    FlagItem(0x00000002, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue2),
    FlagItem(0x00000004, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue4),
    FlagItem(0x00000008, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue8),
    FlagItem(0x00000010, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue16),
    FlagItem(0x00000020, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue32),
    FlagItem(0x00000040, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue64),
    FlagItem(0x00000080, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue128),
    FlagItem(0x00000100, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue256),
    FlagItem(0x00000200, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue512),
    FlagItem(0x00000400, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue1024),
    FlagItem(0x00000800, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue2048),
    FlagItem(0x00001000, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue4096),
    FlagItem(
      0x00002000,
      FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue8192,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00004000, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue16384),
    FlagItem(0x00008000, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue32768),
    FlagItem(0x00010000, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue65536),
    FlagItem(0x00020000, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue131072),
    FlagItem(0x00040000, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue262144),
    FlagItem(0x00080000, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue524288),
    FlagItem(0x00100000, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue1048576),
    FlagItem(0x00200000, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue2097152),
    FlagItem(0x00400000, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue4194304),
    FlagItem(0x00800000, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue8388608),
    FlagItem(0x01000000, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue16777216),
    FlagItem(0x02000000, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue33554432),
    FlagItem(0x04000000, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue67108864),
    FlagItem(0x08000000, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue134217728),
    FlagItem(0x10000000, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue268435456),
    FlagItem(0x20000000, FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue536870912),
    FlagItem(
      0x40000000,
      FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue1073741824,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x80000000,
      FoxyMsg.gameSpellFlagsSpellAttr3OptionsValue2147483648,
    ),
  ];

  /// AttributesExB (SpellAttr2)
  static const spellAttr2Options = [
    FlagItem(0x00000001, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue1),
    FlagItem(0x00000002, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue2),
    FlagItem(0x00000004, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue4),
    FlagItem(0x00000008, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue8),
    FlagItem(
      0x00000010,
      FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue16,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00000020, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue32),
    FlagItem(0x00000040, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue64),
    FlagItem(0x00000080, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue128),
    FlagItem(0x00000200, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue512),
    FlagItem(0x00000400, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue1024),
    FlagItem(0x00000800, FoxyMsg.gameSpellFlagsSpellAuraTypeOptionsValue62),
    FlagItem(0x00001000, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue4096),
    FlagItem(0x00002000, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue8192),
    FlagItem(0x00004000, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue16384),
    FlagItem(0x00010000, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue65536),
    FlagItem(0x00020000, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue131072),
    FlagItem(0x00040000, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue262144),
    FlagItem(0x00080000, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue524288),
    FlagItem(0x00100000, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue1048576),
    FlagItem(0x00200000, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue2097152),
    FlagItem(
      0x00400000,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue16,
    ),
    FlagItem(0x00800000, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue8388608),
    FlagItem(0x01000000, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue16777216),
    FlagItem(0x02000000, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue33554432),
    FlagItem(0x04000000, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue67108864),
    FlagItem(0x08000000, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue134217728),
    FlagItem(0x10000000, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue268435456),
    FlagItem(0x20000000, FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue536870912),
    FlagItem(
      0x40000000,
      FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue1073741824,
    ),
    FlagItem(
      0x80000000,
      FoxyMsg.gameSpellFlagsSpellAttr2OptionsValue2147483648,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
  ];

  /// AttributesEx (SpellAttr1) — spell attribute Ex flags
  static const spellAttr1Options = [
    FlagItem(0x00000001, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue1),
    FlagItem(0x00000002, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue2),
    FlagItem(0x00000004, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue4),
    FlagItem(0x00000008, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue8),
    FlagItem(0x00000010, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue16),
    FlagItem(
      0x00000020,
      FoxyMsg.gameSpellFlagsSpellCustomAttributeOptionsValue64,
    ),
    FlagItem(0x00000040, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue64),
    FlagItem(0x00000080, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue128),
    FlagItem(0x00000100, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue256),
    FlagItem(
      0x00000200,
      FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue512,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00000400, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue1024),
    FlagItem(0x00000800, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue2048),
    FlagItem(
      0x00001000,
      FoxyMsg.gameSpellFlagsSpellEffectOptionsValue71,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x00002000,
      FoxyMsg.gameSpellFlagsSpellEffectOptionsValue72,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00004000, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue16384),
    FlagItem(0x00008000, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue32768),
    FlagItem(0x00010000, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue65536),
    FlagItem(0x00020000, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue131072),
    FlagItem(0x00040000, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue262144),
    FlagItem(0x00080000, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue524288),
    FlagItem(0x00100000, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue1048576),
    FlagItem(0x00200000, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue2097152),
    FlagItem(0x00400000, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue4194304),
    FlagItem(0x00800000, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue8388608),
    FlagItem(
      0x01000000,
      FoxyMsg.gameSpellFlagsFishing,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x02000000, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue33554432),
    FlagItem(0x04000000, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue67108864),
    FlagItem(0x08000000, FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue134217728),
    FlagItem(
      0x10000000,
      FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue268435456,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x20000000,
      FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue536870912,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x40000000,
      FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue1073741824,
    ),
    FlagItem(
      0x80000000,
      FoxyMsg.gameSpellFlagsSpellAttr1OptionsValue2147483648,
    ),
  ];

  /// Attributes (SpellAttr0) — spell attribute flags
  static const spellAttr0Options = [
    FlagItem(0x00000001, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue1),
    FlagItem(0x00000002, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue2),
    FlagItem(0x00000004, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue4),
    FlagItem(
      0x00000008,
      FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue8,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00000010, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue16),
    FlagItem(0x00000020, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue32),
    FlagItem(0x00000040, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue64),
    FlagItem(
      0x00000080,
      FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue128,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x00000100,
      FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue256,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x00000200,
      FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue512,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00000400, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue1024),
    FlagItem(0x00000800, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue2048),
    FlagItem(0x00002000, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue8192),
    FlagItem(0x00004000, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue16384),
    FlagItem(0x00008000, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue32768),
    FlagItem(0x00010000, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue65536),
    FlagItem(0x00020000, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue131072),
    FlagItem(
      0x00040000,
      FoxyMsg.gameSpellFlagsCreatureTypeFlagOptionsValue268435456,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00080000, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue524288),
    FlagItem(0x00100000, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue1048576),
    FlagItem(0x00200000, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue2097152),
    FlagItem(
      0x00400000,
      FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue4194304,
      FoxyMsg.gameSpellFlagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00800000, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue8388608),
    FlagItem(0x01000000, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue16777216),
    FlagItem(0x02000000, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue33554432),
    FlagItem(0x04000000, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue67108864),
    FlagItem(0x08000000, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue134217728),
    FlagItem(0x10000000, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue268435456),
    FlagItem(0x20000000, FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue536870912),
    FlagItem(
      0x40000000,
      FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue1073741824,
    ),
    FlagItem(
      0x80000000,
      FoxyMsg.gameSpellFlagsSpellAttr0OptionsValue2147483648,
    ),
  ];

  /// Bitmask of QuestDef.h QuestStatus; spell_area stores 1 << QuestStatus.
  static const spellAreaQuestStatusOptions = [
    FlagItem(0x01, FoxyMsg.gameSpellFlagsSpellAreaQuestStatusOptionsValue1),
    FlagItem(0x02, FoxyMsg.gameSpellFlagsConditionQuestStatusFlagsValue2),
    FlagItem(0x08, FoxyMsg.gameSpellFlagsSpellAreaQuestStatusOptionsValue8),
    FlagItem(0x20, FoxyMsg.gameSpellFlagsConditionQuestStatusFlagsValue32),
    FlagItem(0x40, FoxyMsg.gameSpellFlagsConditionQuestStatusFlagsValue64),
  ];

  /// Shapeshift mask (ShapeshiftForm)
  static const shapeshiftFormMaskOptions = [
    FlagItem(0x00000001, FoxyMsg.gameSpellFlagsShapeshiftFormMaskOptionsValue1),
    FlagItem(0x00000002, FoxyMsg.gameSpellFlagsShapeshiftFormMaskOptionsValue2),
    FlagItem(0x00000004, FoxyMsg.gameSpellFlagsShapeshiftFormOptionsValue3),
    FlagItem(0x00000008, FoxyMsg.gameSpellFlagsShapeshiftFormOptionsValue4),
    FlagItem(0x00000010, FoxyMsg.gameSpellFlagsShapeshiftFormOptionsValue5),
    FlagItem(
      0x00000020,
      FoxyMsg.gameSpellFlagsShapeshiftFormMaskOptionsValue32,
    ),
    FlagItem(0x00000040, FoxyMsg.gameSpellFlagsCreatureFamilyOptionsValue40),
    FlagItem(0x00000080, FoxyMsg.gameSpellFlagsShapeshiftFormOptionsValue8),
    FlagItem(
      0x00000100,
      FoxyMsg.gameSpellFlagsShapeshiftFormMaskOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      FoxyMsg.gameSpellFlagsShapeshiftFormMaskOptionsValue512,
    ),
    FlagItem(0x00000400, FoxyMsg.gameSpellFlagsShapeshiftFormOptionsValue11),
    FlagItem(0x00000800, FoxyMsg.gameSpellFlagsShapeshiftFormOptionsValue12),
    FlagItem(
      0x00001000,
      FoxyMsg.gameSpellFlagsShapeshiftFormMaskOptionsValue4096,
    ),
    FlagItem(
      0x00002000,
      FoxyMsg.gameSpellFlagsShapeshiftFormMaskOptionsValue8192,
    ),
    FlagItem(
      0x00004000,
      FoxyMsg.gameSpellFlagsShapeshiftFormMaskOptionsValue16384,
    ),
    FlagItem(
      0x00008000,
      FoxyMsg.gameSpellFlagsShapeshiftFormMaskOptionsValue32768,
    ),
    FlagItem(0x00010000, FoxyMsg.gameSpellFlagsShapeshiftFormOptionsValue17),
    FlagItem(0x00020000, FoxyMsg.gameSpellFlagsShapeshiftFormOptionsValue18),
    FlagItem(0x00040000, FoxyMsg.gameSpellFlagsShapeshiftFormOptionsValue19),
    FlagItem(
      0x00080000,
      FoxyMsg.gameSpellFlagsShapeshiftFormMaskOptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyMsg.gameSpellFlagsShapeshiftFormMaskOptionsValue1048576,
    ),
    FlagItem(0x00200000, FoxyMsg.gameSpellFlagsShapeshiftFormOptionsValue22),
    FlagItem(0x01000000, FoxyMsg.gameSpellFlagsConditionRaceFlagsValue16),
    FlagItem(0x02000000, FoxyMsg.gameSpellFlagsShapeshiftFormOptionsValue26),
    FlagItem(
      0x04000000,
      FoxyMsg.gameSpellFlagsShapeshiftFormMaskOptionsValue67108864,
    ),
    FlagItem(0x08000000, FoxyMsg.gameSpellFlagsResistanceSchoolOptionsValue5),
    FlagItem(0x10000000, FoxyMsg.gameSpellFlagsConditionTypeOptionsValue46),
    FlagItem(0x20000000, FoxyMsg.gameSpellFlagsDive),
    FlagItem(
      0x40000000,
      FoxyMsg.gameSpellFlagsShapeshiftFormMaskOptionsValue1073741824,
    ),
    FlagItem(0x80000000, FoxyMsg.gameSpellFlagsSpellAuraTypeOptionsValue176),
  ];

  /// Equipment-slot mask (`1 << InventoryType`, ItemTemplate.h 1..28).
  static const inventoryTypeOptions = [
    FlagItem(0x00000002, FoxyMsg.gameSpellFlagsItemInventoryTypeOptionsValue1),
    FlagItem(0x00000004, FoxyMsg.gameSpellFlagsItemInventoryTypeOptionsValue2),
    FlagItem(0x00000008, FoxyMsg.gameSpellFlagsItemInventoryTypeOptionsValue3),
    FlagItem(0x00000010, FoxyMsg.gameSpellFlagsItemInventoryTypeOptionsValue4),
    FlagItem(0x00000020, FoxyMsg.gameSpellFlagsItemInventoryTypeOptionsValue5),
    FlagItem(0x00000040, FoxyMsg.gameSpellFlagsItemInventoryTypeOptionsValue6),
    FlagItem(0x00000080, FoxyMsg.gameSpellFlagsItemInventoryTypeOptionsValue7),
    FlagItem(0x00000100, FoxyMsg.gameSpellFlagsInventoryTypeOptionsValue256),
    FlagItem(0x00000200, FoxyMsg.gameSpellFlagsItemInventoryTypeOptionsValue9),
    FlagItem(0x00000400, FoxyMsg.gameSpellFlagsInventoryTypeOptionsValue1024),
    FlagItem(0x00000800, FoxyMsg.gameSpellFlagsItemInventoryTypeOptionsValue11),
    FlagItem(0x00001000, FoxyMsg.gameSpellFlagsItemInventoryTypeOptionsValue12),
    FlagItem(0x00002000, FoxyMsg.gameSpellFlagsItemSheathOptionsValue3),
    FlagItem(0x00004000, FoxyMsg.gameSpellFlagsItemSheathOptionsValue4),
    FlagItem(0x00008000, FoxyMsg.gameSpellFlagsItemInventoryTypeOptionsValue15),
    FlagItem(0x00010000, FoxyMsg.gameSpellFlagsItemInventoryTypeOptionsValue16),
    FlagItem(0x00020000, FoxyMsg.gameSpellFlagsInventoryTypeOptionsValue131072),
    FlagItem(0x00040000, FoxyMsg.gameSpellFlagsBag),
    FlagItem(0x00080000, FoxyMsg.gameSpellFlagsGossipOptionIconsValue8),
    FlagItem(0x00100000, FoxyMsg.gameSpellFlagsItemInventoryTypeOptionsValue20),
    FlagItem(
      0x00200000,
      FoxyMsg.gameSpellFlagsInventoryTypeOptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyMsg.gameSpellFlagsInventoryTypeOptionsValue4194304,
    ),
    FlagItem(0x00800000, FoxyMsg.gameSpellFlagsItemInventoryTypeOptionsValue23),
    FlagItem(0x01000000, FoxyMsg.gameSpellFlagsItemClassOptionsValue6),
    FlagItem(
      0x02000000,
      FoxyMsg.gameSpellFlagsInventoryTypeOptionsValue33554432,
    ),
    FlagItem(0x04000000, FoxyMsg.gameSpellFlagsItemInventoryTypeOptionsValue26),
    FlagItem(0x08000000, FoxyMsg.gameSpellFlagsQuiver),
    FlagItem(0x10000000, FoxyMsg.gameSpellFlagsItemInventoryTypeOptionsValue28),
  ];

  /// TargetCreatureType mask (`1 << (CreatureType - 1)`, SharedDefines.h 1..13).
  static const targetCreatureTypeMaskOptions = [
    FlagItem(0x0001, FoxyMsg.gameSpellFlagsCreatureTypeOptionsValue1),
    FlagItem(0x0002, FoxyMsg.gameSpellFlagsCreatureTypeOptionsValue2),
    FlagItem(0x0004, FoxyMsg.gameSpellFlagsCreatureTypeOptionsValue3),
    FlagItem(0x0008, FoxyMsg.gameSpellFlagsCreatureTypeOptionsValue4),
    FlagItem(0x0010, FoxyMsg.gameSpellFlagsCreatureTypeOptionsValue5),
    FlagItem(0x0020, FoxyMsg.gameSpellFlagsConditionRaceFlagsValue16),
    FlagItem(0x0040, FoxyMsg.gameSpellFlagsCreatureTypeOptionsValue7),
    FlagItem(0x0080, FoxyMsg.gameSpellFlagsCreatureTypeOptionsValue8),
    FlagItem(0x0100, FoxyMsg.gameSpellFlagsCreatureTypeOptionsValue9),
    FlagItem(0x0200, FoxyMsg.gameSpellFlagsCreatureTypeOptionsValue10),
    FlagItem(0x0400, FoxyMsg.gameSpellFlagsCreatureTypeOptionsValue11),
    FlagItem(0x0800, FoxyMsg.gameSpellFlagsCreatureTypeOptionsValue12),
    FlagItem(0x1000, FoxyMsg.gameSpellFlagsCreatureTypeOptionsValue13),
  ];

  /// Item::IsFitToSpellRequirements tests bit (1 << SubClass).
  static List<FlagItem> equippedItemSubclasses(int itemClass) => [
    for (final e in ItemConstants.itemSubclassOptions(itemClass).entries)
      FlagItem(1 << e.key, e.value),
  ];
}
