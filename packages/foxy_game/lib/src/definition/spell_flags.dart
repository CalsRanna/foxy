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
      FoxyGameGlossaryMessages.schoolsPhysical,
      FoxyGameSpellMessages.flagsSpellSchoolMaskOptionsValue1,
    ),
    FlagItem(
      0x02,
      FoxyGameGlossaryMessages.schoolsHoly,
      FoxyGameSpellMessages.flagsSpellSchoolMaskOptionsValue1,
    ),
    FlagItem(
      0x04,
      FoxyGameGlossaryMessages.schoolsFire,
      FoxyGameSpellMessages.flagsSpellSchoolMaskOptionsValue1,
    ),
    FlagItem(
      0x08,
      FoxyGameGlossaryMessages.schoolsNature,
      FoxyGameSpellMessages.flagsSpellSchoolMaskOptionsValue1,
    ),
    FlagItem(
      0x10,
      FoxyGameGlossaryMessages.schoolsFrost,
      FoxyGameSpellMessages.flagsSpellSchoolMaskOptionsValue1,
    ),
    FlagItem(
      0x20,
      FoxyGameGlossaryMessages.schoolsShadow,
      FoxyGameSpellMessages.flagsSpellSchoolMaskOptionsValue1,
    ),
    FlagItem(
      0x40,
      FoxyGameGlossaryMessages.schoolsArcane,
      FoxyGameSpellMessages.flagsSpellSchoolMaskOptionsValue1,
    ),
  ];

  /// Proc flags mask (ProcFlags)
  static const spellProcFlagsOptions = [
    FlagItem(
      0x00000001,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue512,
    ),
    FlagItem(
      0x00000400,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue1024,
    ),
    FlagItem(
      0x00000800,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue2048,
    ),
    FlagItem(
      0x00001000,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue4096,
    ),
    FlagItem(
      0x00002000,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue8192,
    ),
    FlagItem(
      0x00004000,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue16384,
    ),
    FlagItem(
      0x00008000,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue32768,
    ),
    FlagItem(
      0x00010000,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue65536,
    ),
    FlagItem(
      0x00020000,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyGameSpellMessages.flagsSpellProcFlagsOptionsValue16777216,
    ),
  ];

  /// Spell proc spell-type mask (SpellMgr.h ProcFlagsSpellType)
  static const spellProcTypeMaskOptions = [
    FlagItem(0x00000001, FoxyGameSpellMessages.flagsSpellModOpOptionsValue0),
    FlagItem(0x00000002, FoxyGameSpellMessages.flagsSpellEffectOptionsValue10),
    FlagItem(
      0x00000004,
      FoxyGameSpellMessages.flagsSpellProcTypeMaskOptionsValue4,
    ),
  ];

  /// Spell proc phase mask (SpellMgr.h ProcFlagsSpellPhase)
  static const spellProcPhaseMaskOptions = [
    FlagItem(
      0x00000001,
      FoxyGameSpellMessages.flagsSpellProcPhaseMaskOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyGameSpellMessages.flagsSpellProcPhaseMaskOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyGameSpellMessages.flagsSpellProcPhaseMaskOptionsValue4,
    ),
  ];

  /// Spell proc hit mask (SpellMgr.h ProcFlagsHit, also used by
  /// spell_enchant_proc_data.procEx)
  static const spellProcHitMaskOptions = [
    FlagItem(
      0x00000001,
      FoxyGameSpellMessages.flagsSpellProcHitMaskOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyGameSpellMessages.flagsSpellProcHitMaskOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyGameSpellMessages.flagsSpellProcHitMaskOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyGameSpellMessages.flagsSpellProcHitMaskOptionsValue8,
    ),
    FlagItem(0x00000010, FoxyGameSpellMessages.flagsSpellEffectOptionsValue20),
    FlagItem(0x00000020, FoxyGameSpellMessages.flagsSpellEffectOptionsValue22),
    FlagItem(0x00000040, FoxyGameSpellMessages.flagsSpellEffectOptionsValue23),
    FlagItem(
      0x00000080,
      FoxyGameSpellMessages.flagsSpellProcHitMaskOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyGameSpellMessages.flagsSpellProcHitMaskOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      FoxyGameSpellMessages.flagsSpellProcHitMaskOptionsValue512,
    ),
    FlagItem(
      0x00000400,
      FoxyGameSpellMessages.flagsSpellProcHitMaskOptionsValue1024,
    ),
    FlagItem(
      0x00000800,
      FoxyGameSpellMessages.flagsSpellProcHitMaskOptionsValue2048,
    ),
    FlagItem(
      0x00001000,
      FoxyGameSpellMessages.flagsSpellProcHitMaskOptionsValue4096,
    ),
    FlagItem(
      0x00002000,
      FoxyGameSpellMessages.flagsSpellProcHitMaskOptionsValue8192,
    ),
  ];

  /// Spell proc attribute mask (SpellMgr.h ProcAttributes)
  static const spellProcAttributesMaskOptions = [
    FlagItem(
      0x00000001,
      FoxyGameSpellMessages.flagsSpellProcAttributesMaskOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyGameSpellMessages.flagsSpellProcAttributesMaskOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyGameSpellMessages.flagsSpellProcAttributesMaskOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyGameSpellMessages.flagsSpellProcAttributesMaskOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyGameSpellMessages.flagsSpellProcAttributesMaskOptionsValue16,
    ),
    FlagItem(
      0x00000080,
      FoxyGameSpellMessages.flagsSpellProcAttributesMaskOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyGameSpellMessages.flagsSpellProcAttributesMaskOptionsValue256,
    ),
  ];

  /// Disabled spell-effect index bitmask (`spell_proc.DisableEffectsMask`).
  static const spellProcDisableEffectsMaskOptions = [
    FlagItem(
      0x01,
      FoxyGameSpellMessages.flagsSpellProcDisableEffectsMaskOptionsValue1,
    ),
    FlagItem(
      0x02,
      FoxyGameSpellMessages.flagsSpellProcDisableEffectsMaskOptionsValue2,
    ),
    FlagItem(
      0x04,
      FoxyGameSpellMessages.flagsSpellProcDisableEffectsMaskOptionsValue4,
    ),
  ];

  /// Enchantment proc attribute mask (SpellMgr.h EnchantProcAttributes)
  static const enchantProcAttributeMaskOptions = [
    FlagItem(
      0x00000001,
      FoxyGameSpellMessages.flagsEnchantProcAttributeMaskOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyGameSpellMessages.flagsEnchantProcAttributeMaskOptionsValue2,
    ),
  ];

  /// Interrupt flags (SpellInterruptFlags)
  static const spellInterruptFlagsOptions = [
    FlagItem(0x01, FoxyGameSpellMessages.flagsSpellInterruptFlagsOptionsValue1),
    FlagItem(0x02, FoxyGameSpellMessages.flagsSpellInterruptFlagsOptionsValue2),
    FlagItem(0x04, FoxyGameSpellMessages.flagsSpellInterruptFlagsOptionsValue4),
    FlagItem(0x08, FoxyGameSpellMessages.flagsSpellInterruptFlagsOptionsValue8),
    FlagItem(
      0x10,
      FoxyGameSpellMessages.flagsSpellInterruptFlagsOptionsValue16,
    ),
    FlagItem(
      0x20,
      FoxyGameSpellMessages.flagsSpellInterruptFlagsOptionsValue32,
    ),
  ];

  /// Facing flags (SpellFacingFlags)
  static const spellFacingFlagsOptions = [
    FlagItem(0x0001, FoxyGameSpellMessages.flagsSpellFacingFlagsOptionsValue1),
  ];

  /// Individual physical bits of SpellInfo.h SpellCustomAttributes.
  /// FORCE_AURA_SAVING (0x20000800) is a combined alias of two existing bits;
  /// not listed again as an option.
  static const spellCustomAttributeOptions = [
    FlagItem(
      0x00000001,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue512,
    ),
    FlagItem(0x00000400, FoxyGameSpellMessages.flagsSpellEffectOptionsValue71),
    FlagItem(
      0x00000800,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue2048,
    ),
    FlagItem(
      0x00001000,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue4096,
    ),
    FlagItem(
      0x00002000,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue8192,
    ),
    FlagItem(
      0x00004000,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue16384,
    ),
    FlagItem(0x00008000, FoxyGameSpellMessages.flagsSpellModOpOptionsValue13),
    FlagItem(
      0x00010000,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue65536,
    ),
    FlagItem(
      0x00020000,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue16777216,
    ),
    FlagItem(
      0x02000000,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue33554432,
    ),
    FlagItem(
      0x04000000,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue67108864,
    ),
    FlagItem(
      0x08000000,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue134217728,
    ),
    FlagItem(
      0x10000000,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue268435456,
    ),
    FlagItem(
      0x20000000,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue536870912,
    ),
    FlagItem(
      0x40000000,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue1073741824,
    ),
    FlagItem(
      0x80000000,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue2147483648,
    ),
  ];

  /// Category-mask bits (each bit maps to one spell within the spell family)
  static const spellClassMaskBits = [
    FlagItem(0x00000001, FoxyGameSpellMessages.flagsSpellClassMaskBitsValue1),
    FlagItem(0x00000002, FoxyGameSpellMessages.flagsSpellClassMaskBitsValue2),
    FlagItem(0x00000004, FoxyGameSpellMessages.flagsSpellClassMaskBitsValue4),
    FlagItem(0x00000008, FoxyGameSpellMessages.flagsSpellClassMaskBitsValue8),
    FlagItem(0x00000010, FoxyGameSpellMessages.flagsSpellClassMaskBitsValue16),
    FlagItem(0x00000020, FoxyGameSpellMessages.flagsSpellClassMaskBitsValue32),
    FlagItem(0x00000040, FoxyGameSpellMessages.flagsSpellClassMaskBitsValue64),
    FlagItem(0x00000080, FoxyGameSpellMessages.flagsSpellClassMaskBitsValue128),
    FlagItem(0x00000100, FoxyGameSpellMessages.flagsSpellClassMaskBitsValue256),
    FlagItem(0x00000200, FoxyGameSpellMessages.flagsSpellClassMaskBitsValue512),
    FlagItem(
      0x00000400,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue1024,
    ),
    FlagItem(
      0x00000800,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue2048,
    ),
    FlagItem(
      0x00001000,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue4096,
    ),
    FlagItem(
      0x00002000,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue8192,
    ),
    FlagItem(
      0x00004000,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue16384,
    ),
    FlagItem(
      0x00008000,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue32768,
    ),
    FlagItem(
      0x00010000,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue65536,
    ),
    FlagItem(
      0x00020000,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue16777216,
    ),
    FlagItem(
      0x02000000,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue33554432,
    ),
    FlagItem(
      0x04000000,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue67108864,
    ),
    FlagItem(
      0x08000000,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue134217728,
    ),
    FlagItem(
      0x10000000,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue268435456,
    ),
    FlagItem(
      0x20000000,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue536870912,
    ),
    FlagItem(
      0x40000000,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue1073741824,
    ),
    FlagItem(
      0x80000000,
      FoxyGameSpellMessages.flagsSpellClassMaskBitsValue2147483648,
    ),
  ];

  /// Channel interrupt flags (SpellChannelInterruptFlags)
  static const spellChannelInterruptFlagsOptions = [
    FlagItem(
      0x0008,
      FoxyGameSpellMessages.flagsSpellChannelInterruptFlagsOptionsValue8,
    ),
    FlagItem(0x4000, FoxyGameSpellMessages.flagsDelay),
  ];

  /// Target-limit flags (SpellCastTargetFlags)
  static const spellCastTargetFlagsOptions = [
    FlagItem(
      0x00000002,
      FoxyGameSpellMessages.flagsSpellCastTargetFlagsOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyGameSpellMessages.flagsSpellCastTargetFlagsOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyGameSpellMessages.flagsSpellCastTargetFlagsOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyGameSpellMessages.flagsSpellCastTargetFlagsOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyGameSpellMessages.flagsSpellCastTargetFlagsOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      FoxyGameSpellMessages.flagsSpellCastTargetFlagsOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      FoxyGameSpellMessages.flagsSpellCastTargetFlagsOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyGameSpellMessages.flagsSpellCastTargetFlagsOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      FoxyGameSpellMessages.flagsSpellCastTargetFlagsOptionsValue512,
    ),
    FlagItem(
      0x00000400,
      FoxyGameSpellMessages.flagsSpellCastTargetFlagsOptionsValue1024,
    ),
    FlagItem(
      0x00000800,
      FoxyGameSpellMessages.flagsSpellCastTargetFlagsOptionsValue2048,
    ),
    FlagItem(
      0x00001000,
      FoxyGameSpellMessages.flagsSpellCastTargetFlagsOptionsValue4096,
    ),
    FlagItem(
      0x00002000,
      FoxyGameSpellMessages.flagsSpellCastTargetFlagsOptionsValue8192,
    ),
    FlagItem(
      0x00004000,
      FoxyGameSpellMessages.flagsSpellCastTargetFlagsOptionsValue16384,
    ),
    FlagItem(
      0x00008000,
      FoxyGameSpellMessages.flagsSpellCastTargetFlagsOptionsValue32768,
    ),
    FlagItem(
      0x00010000,
      FoxyGameSpellMessages.flagsSpellImplicitTargetOptionsValue90,
    ),
    FlagItem(
      0x00020000,
      FoxyGameSpellMessages.flagsSpellCastTargetFlagsOptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyGameSpellMessages.flagsSpellImplicitTargetOptionsValue87,
    ),
    FlagItem(
      0x00100000,
      FoxyGameSpellMessages.flagsSpellCastTargetFlagsOptionsValue1048576,
    ),
  ];

  /// Aura interrupt flags (SpellAuraInterruptFlags)
  static const spellAuraInterruptFlagsOptions = [
    FlagItem(
      0x00000001,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue512,
    ),
    FlagItem(
      0x00000400,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue1024,
    ),
    FlagItem(
      0x00000800,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue2048,
    ),
    FlagItem(
      0x00001000,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue4096,
    ),
    FlagItem(
      0x00002000,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue8192,
    ),
    FlagItem(
      0x00004000,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue16384,
    ),
    FlagItem(
      0x00008000,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue32768,
    ),
    FlagItem(
      0x00010000,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue65536,
    ),
    FlagItem(
      0x00020000,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue256,
    ),
    FlagItem(
      0x02000000,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue33554432,
    ),
    FlagItem(
      0x80000000,
      FoxyGameSpellMessages.flagsSpellAuraInterruptFlagsOptionsValue21474836,
    ),
  ];

  /// AttributesExG (SpellAttr7)
  static const spellAttr7Options = [
    FlagItem(0x00000001, FoxyGameSpellMessages.flagsSpellAttr7OptionsValue1),
    FlagItem(0x00000002, FoxyGameSpellMessages.flagsSpellAttr7OptionsValue2),
    FlagItem(
      0x00000004,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue4,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00000008, FoxyGameSpellMessages.flagsSpellAttr7OptionsValue8),
    FlagItem(0x00000010, FoxyGameSpellMessages.flagsSpellAttr7OptionsValue16),
    FlagItem(0x00000020, FoxyGameSpellMessages.flagsSpellAttr7OptionsValue32),
    FlagItem(0x00000040, FoxyGameSpellMessages.flagsSpellAttr7OptionsValue64),
    FlagItem(0x00000080, FoxyGameSpellMessages.flagsSpellAttr7OptionsValue128),
    FlagItem(0x00000100, FoxyGameSpellMessages.flagsSpellAttr7OptionsValue256),
    FlagItem(0x00000200, FoxyGameSpellMessages.flagsSpellAttr7OptionsValue512),
    FlagItem(0x00000400, FoxyGameSpellMessages.flagsSpellAttr7OptionsValue1024),
    FlagItem(0x00000800, FoxyGameSpellMessages.flagsSpellAttr7OptionsValue2048),
    FlagItem(0x00001000, FoxyGameSpellMessages.flagsSpellAttr7OptionsValue4096),
    FlagItem(0x00002000, FoxyGameSpellMessages.flagsSpellAttr7OptionsValue8192),
    FlagItem(
      0x00004000,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue16384,
    ),
    FlagItem(
      0x00008000,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue32768,
    ),
    FlagItem(
      0x00010000,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue65536,
    ),
    FlagItem(
      0x00020000,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue16777216,
    ),
    FlagItem(
      0x02000000,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue33554432,
    ),
    FlagItem(
      0x04000000,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue67108864,
    ),
    FlagItem(
      0x08000000,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue134217728,
    ),
    FlagItem(
      0x10000000,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue268435456,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x20000000,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue536870912,
    ),
    FlagItem(
      0x40000000,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue1073741824,
    ),
    FlagItem(
      0x80000000,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue2147483648,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
  ];

  /// AttributesExF (SpellAttr6)
  static const spellAttr6Options = [
    FlagItem(
      0x00000001,
      FoxyGameSpellMessages.flagsSpellAttr6OptionsValue1,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00000002, FoxyGameSpellMessages.flagsSpellAttr6OptionsValue2),
    FlagItem(0x00000004, FoxyGameSpellMessages.flagsSpellAttr6OptionsValue4),
    FlagItem(0x00000008, FoxyGameSpellMessages.flagsSpellAttr6OptionsValue8),
    FlagItem(0x00000010, FoxyGameSpellMessages.flagsSpellAttr6OptionsValue16),
    FlagItem(0x00000020, FoxyGameSpellMessages.flagsSpellAttr6OptionsValue32),
    FlagItem(
      0x00000040,
      FoxyGameSpellMessages.flagsSpellAttr6OptionsValue64,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00000080, FoxyGameSpellMessages.flagsSpellAttr6OptionsValue128),
    FlagItem(0x00000100, FoxyGameSpellMessages.flagsSpellAttr6OptionsValue256),
    FlagItem(0x00000200, FoxyGameSpellMessages.flagsSpellAttr6OptionsValue512),
    FlagItem(0x00000400, FoxyGameSpellMessages.flagsSpellAttr6OptionsValue1024),
    FlagItem(0x00000800, FoxyGameSpellMessages.flagsSpellAttr6OptionsValue2048),
    FlagItem(0x00001000, FoxyGameSpellMessages.flagsSpellAttr6OptionsValue4096),
    FlagItem(0x00002000, FoxyGameSpellMessages.flagsSpellAttr6OptionsValue8192),
    FlagItem(
      0x00004000,
      FoxyGameSpellMessages.flagsSpellAttr6OptionsValue16384,
    ),
    FlagItem(0x00008000, FoxyGameSpellMessages.flagsSpellModOpOptionsValue9),
    FlagItem(
      0x00010000,
      FoxyGameSpellMessages.flagsSpellAttr6OptionsValue65536,
    ),
    FlagItem(
      0x00020000,
      FoxyGameSpellMessages.flagsSpellAttr6OptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyGameSpellMessages.flagsSpellAttr6OptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyGameSpellMessages.flagsSpellAttr6OptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyGameSpellMessages.flagsSpellAttr6OptionsValue1048576,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x00200000,
      FoxyGameSpellMessages.flagsSpellAttr6OptionsValue2097152,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x00400000,
      FoxyGameSpellMessages.flagsSpellAttr6OptionsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyGameSpellMessages.flagsSpellAttr6OptionsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyGameSpellMessages.flagsSpellAttr6OptionsValue16777216,
    ),
    FlagItem(
      0x02000000,
      FoxyGameSpellMessages.flagsSpellAttr6OptionsValue33554432,
    ),
    FlagItem(
      0x04000000,
      FoxyGameSpellMessages.flagsSpellAttr6OptionsValue67108864,
    ),
    FlagItem(
      0x08000000,
      FoxyGameSpellMessages.flagsSpellAttr6OptionsValue134217728,
    ),
    FlagItem(
      0x10000000,
      FoxyGameSpellMessages.flagsSpellAttr6OptionsValue268435456,
    ),
    FlagItem(
      0x20000000,
      FoxyGameSpellMessages.flagsSpellAttr6OptionsValue536870912,
    ),
    FlagItem(
      0x40000000,
      FoxyGameSpellMessages.flagsSpellAttr6OptionsValue1073741824,
    ),
    FlagItem(
      0x80000000,
      FoxyGameSpellMessages.flagsSpellAttr6OptionsValue2147483648,
    ),
  ];

  /// AttributesExE (SpellAttr5)
  static const spellAttr5Options = [
    FlagItem(0x00000001, FoxyGameSpellMessages.flagsSpellAttr5OptionsValue1),
    FlagItem(0x00000002, FoxyGameSpellMessages.flagsSpellAttr5OptionsValue2),
    FlagItem(0x00000004, FoxyGameSpellMessages.flagsSpellAttr5OptionsValue4),
    FlagItem(0x00000008, FoxyGameSpellMessages.flagsSpellAttr5OptionsValue8),
    FlagItem(0x00000010, FoxyGameSpellMessages.flagsSpellAttr5OptionsValue16),
    FlagItem(0x00000020, FoxyGameSpellMessages.flagsSpellAttr5OptionsValue32),
    FlagItem(0x00000040, FoxyGameSpellMessages.flagsSpellAttr5OptionsValue64),
    FlagItem(0x00000080, FoxyGameSpellMessages.flagsSpellAttr5OptionsValue128),
    FlagItem(0x00000100, FoxyGameSpellMessages.flagsSpellAttr5OptionsValue256),
    FlagItem(0x00000200, FoxyGameSpellMessages.flagsSpellAttr5OptionsValue512),
    FlagItem(0x00000400, FoxyGameSpellMessages.flagsSpellAttr5OptionsValue1024),
    FlagItem(
      0x00000800,
      FoxyGameSpellMessages.flagsSpellAttr5OptionsValue2048,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00001000, FoxyGameSpellMessages.flagsSpellAttr5OptionsValue4096),
    FlagItem(0x00002000, FoxyGameSpellMessages.flagsSpellAttr5OptionsValue8192),
    FlagItem(
      0x00004000,
      FoxyGameSpellMessages.flagsSpellAttr5OptionsValue16384,
    ),
    FlagItem(
      0x00008000,
      FoxyGameSpellMessages.flagsSpellAttr5OptionsValue32768,
    ),
    FlagItem(
      0x00010000,
      FoxyGameSpellMessages.flagsSpellAttr5OptionsValue65536,
    ),
    FlagItem(
      0x00020000,
      FoxyGameSpellMessages.flagsSpellAttr5OptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyGameSpellMessages.flagsSpellAttr5OptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyGameSpellMessages.flagsSpellAttr5OptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyGameSpellMessages.flagsSpellAttr5OptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyGameSpellMessages.flagsSpellAttr5OptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyGameSpellMessages.flagsSpellAttr5OptionsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyGameSpellMessages.flagsSpellAttr5OptionsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyGameSpellMessages.flagsSpellAttr5OptionsValue16777216,
    ),
    FlagItem(
      0x02000000,
      FoxyGameSpellMessages.flagsSpellAttr5OptionsValue33554432,
    ),
    FlagItem(
      0x04000000,
      FoxyGameSpellMessages.flagsSpellAttr5OptionsValue67108864,
    ),
    FlagItem(
      0x08000000,
      FoxyGameSpellMessages.flagsSpellAttr5OptionsValue134217728,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x10000000,
      FoxyGameSpellMessages.flagsSpellAttr5OptionsValue268435456,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x20000000,
      FoxyGameSpellMessages.flagsSpellAttr5OptionsValue536870912,
    ),
    FlagItem(
      0x40000000,
      FoxyGameSpellMessages.flagsSpellAttr5OptionsValue1073741824,
    ),
    FlagItem(
      0x80000000,
      FoxyGameSpellMessages.flagsSpellAttr5OptionsValue2147483648,
    ),
  ];

  /// AttributesExD (SpellAttr4)
  static const spellAttr4Options = [
    FlagItem(0x00000001, FoxyGameSpellMessages.flagsSpellAttr4OptionsValue1),
    FlagItem(0x00000002, FoxyGameSpellMessages.flagsSpellAttr4OptionsValue2),
    FlagItem(0x00000004, FoxyGameSpellMessages.flagsSpellAttr4OptionsValue4),
    FlagItem(0x00000008, FoxyGameSpellMessages.flagsSpellAttr4OptionsValue8),
    FlagItem(0x00000010, FoxyGameSpellMessages.flagsSpellAttr4OptionsValue16),
    FlagItem(0x00000020, FoxyGameSpellMessages.flagsSpellAttr4OptionsValue32),
    FlagItem(0x00000040, FoxyGameSpellMessages.flagsSpellAttr4OptionsValue64),
    FlagItem(0x00000080, FoxyGameSpellMessages.flagsSpellAttr4OptionsValue128),
    FlagItem(0x00000100, FoxyGameSpellMessages.flagsSpellAttr4OptionsValue256),
    FlagItem(
      0x00000200,
      FoxyGameSpellMessages.flagsSpellAttr4OptionsValue512,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00000400, FoxyGameSpellMessages.flagsSpellAttr4OptionsValue1024),
    FlagItem(0x00000800, FoxyGameSpellMessages.flagsSpellAttr4OptionsValue2048),
    FlagItem(0x00001000, FoxyGameSpellMessages.flagsSpellAttr4OptionsValue4096),
    FlagItem(0x00002000, FoxyGameSpellMessages.flagsSpellAttr4OptionsValue8192),
    FlagItem(
      0x00004000,
      FoxyGameSpellMessages.flagsSpellAttr4OptionsValue16384,
    ),
    FlagItem(0x0000_8000, FoxyGameSpellMessages.flagsNotInTheBookOfMagic),
    FlagItem(
      0x00010000,
      FoxyGameSpellMessages.flagsSpellAttr4OptionsValue65536,
    ),
    FlagItem(
      0x00020000,
      FoxyGameSpellMessages.flagsSpellAttr4OptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyGameSpellMessages.flagsSpellAttr4OptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyGameSpellMessages.flagsSpellAttr4OptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyGameSpellMessages.flagsSpellAttr4OptionsValue1048576,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x00200000,
      FoxyGameSpellMessages.flagsSpellAttr4OptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyGameSpellMessages.flagsSpellAttr4OptionsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyGameSpellMessages.flagsSpellAttr4OptionsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyGameSpellMessages.flagsSpellAttr4OptionsValue16777216,
    ),
    FlagItem(
      0x02000000,
      FoxyGameSpellMessages.flagsSpellAttr4OptionsValue33554432,
    ),
    FlagItem(
      0x04000000,
      FoxyGameSpellMessages.flagsSpellAttr4OptionsValue67108864,
    ),
    FlagItem(
      0x08000000,
      FoxyGameSpellMessages.flagsSpellAttr4OptionsValue134217728,
    ),
    FlagItem(
      0x10000000,
      FoxyGameSpellMessages.flagsSpellAttr4OptionsValue268435456,
    ),
    FlagItem(
      0x20000000,
      FoxyGameSpellMessages.flagsSpellAttr4OptionsValue536870912,
    ),
    FlagItem(
      0x80000000,
      FoxyGameSpellMessages.flagsSpellAttr4OptionsValue2147483648,
    ),
  ];

  /// AttributesExC (SpellAttr3)
  static const spellAttr3Options = [
    FlagItem(0x00000001, FoxyGameSpellMessages.flagsSpellAttr3OptionsValue1),
    FlagItem(0x00000002, FoxyGameSpellMessages.flagsSpellAttr3OptionsValue2),
    FlagItem(0x00000004, FoxyGameSpellMessages.flagsSpellAttr3OptionsValue4),
    FlagItem(0x00000008, FoxyGameSpellMessages.flagsSpellAttr3OptionsValue8),
    FlagItem(0x00000010, FoxyGameSpellMessages.flagsSpellAttr3OptionsValue16),
    FlagItem(0x00000020, FoxyGameSpellMessages.flagsSpellAttr3OptionsValue32),
    FlagItem(0x00000040, FoxyGameSpellMessages.flagsSpellAttr3OptionsValue64),
    FlagItem(0x00000080, FoxyGameSpellMessages.flagsSpellAttr3OptionsValue128),
    FlagItem(0x00000100, FoxyGameSpellMessages.flagsSpellAttr3OptionsValue256),
    FlagItem(0x00000200, FoxyGameSpellMessages.flagsSpellAttr3OptionsValue512),
    FlagItem(0x00000400, FoxyGameSpellMessages.flagsSpellAttr3OptionsValue1024),
    FlagItem(0x00000800, FoxyGameSpellMessages.flagsSpellAttr3OptionsValue2048),
    FlagItem(0x00001000, FoxyGameSpellMessages.flagsSpellAttr3OptionsValue4096),
    FlagItem(
      0x00002000,
      FoxyGameSpellMessages.flagsSpellAttr3OptionsValue8192,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x00004000,
      FoxyGameSpellMessages.flagsSpellAttr3OptionsValue16384,
    ),
    FlagItem(
      0x00008000,
      FoxyGameSpellMessages.flagsSpellAttr3OptionsValue32768,
    ),
    FlagItem(
      0x00010000,
      FoxyGameSpellMessages.flagsSpellAttr3OptionsValue65536,
    ),
    FlagItem(
      0x00020000,
      FoxyGameSpellMessages.flagsSpellAttr3OptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyGameSpellMessages.flagsSpellAttr3OptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyGameSpellMessages.flagsSpellAttr3OptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyGameSpellMessages.flagsSpellAttr3OptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyGameSpellMessages.flagsSpellAttr3OptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyGameSpellMessages.flagsSpellAttr3OptionsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyGameSpellMessages.flagsSpellAttr3OptionsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyGameSpellMessages.flagsSpellAttr3OptionsValue16777216,
    ),
    FlagItem(
      0x02000000,
      FoxyGameSpellMessages.flagsSpellAttr3OptionsValue33554432,
    ),
    FlagItem(
      0x04000000,
      FoxyGameSpellMessages.flagsSpellAttr3OptionsValue67108864,
    ),
    FlagItem(
      0x08000000,
      FoxyGameSpellMessages.flagsSpellAttr3OptionsValue134217728,
    ),
    FlagItem(
      0x10000000,
      FoxyGameSpellMessages.flagsSpellAttr3OptionsValue268435456,
    ),
    FlagItem(
      0x20000000,
      FoxyGameSpellMessages.flagsSpellAttr3OptionsValue536870912,
    ),
    FlagItem(
      0x40000000,
      FoxyGameSpellMessages.flagsSpellAttr3OptionsValue1073741824,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x80000000,
      FoxyGameSpellMessages.flagsSpellAttr3OptionsValue2147483648,
    ),
  ];

  /// AttributesExB (SpellAttr2)
  static const spellAttr2Options = [
    FlagItem(0x00000001, FoxyGameSpellMessages.flagsSpellAttr2OptionsValue1),
    FlagItem(0x00000002, FoxyGameSpellMessages.flagsSpellAttr2OptionsValue2),
    FlagItem(0x00000004, FoxyGameSpellMessages.flagsSpellAttr2OptionsValue4),
    FlagItem(0x00000008, FoxyGameSpellMessages.flagsSpellAttr2OptionsValue8),
    FlagItem(
      0x00000010,
      FoxyGameSpellMessages.flagsSpellAttr2OptionsValue16,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00000020, FoxyGameSpellMessages.flagsSpellAttr2OptionsValue32),
    FlagItem(0x00000040, FoxyGameSpellMessages.flagsSpellAttr2OptionsValue64),
    FlagItem(0x00000080, FoxyGameSpellMessages.flagsSpellAttr2OptionsValue128),
    FlagItem(0x00000200, FoxyGameSpellMessages.flagsSpellAttr2OptionsValue512),
    FlagItem(0x00000400, FoxyGameSpellMessages.flagsSpellAttr2OptionsValue1024),
    FlagItem(
      0x00000800,
      FoxyGameSpellMessages.flagsSpellAuraTypeOptionsValue62,
    ),
    FlagItem(0x00001000, FoxyGameSpellMessages.flagsSpellAttr2OptionsValue4096),
    FlagItem(0x00002000, FoxyGameSpellMessages.flagsSpellAttr2OptionsValue8192),
    FlagItem(
      0x00004000,
      FoxyGameSpellMessages.flagsSpellAttr2OptionsValue16384,
    ),
    FlagItem(
      0x00010000,
      FoxyGameSpellMessages.flagsSpellAttr2OptionsValue65536,
    ),
    FlagItem(
      0x00020000,
      FoxyGameSpellMessages.flagsSpellAttr2OptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyGameSpellMessages.flagsSpellAttr2OptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyGameSpellMessages.flagsSpellAttr2OptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyGameSpellMessages.flagsSpellAttr2OptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyGameSpellMessages.flagsSpellAttr2OptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue16,
    ),
    FlagItem(
      0x00800000,
      FoxyGameSpellMessages.flagsSpellAttr2OptionsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyGameSpellMessages.flagsSpellAttr2OptionsValue16777216,
    ),
    FlagItem(
      0x02000000,
      FoxyGameSpellMessages.flagsSpellAttr2OptionsValue33554432,
    ),
    FlagItem(
      0x04000000,
      FoxyGameSpellMessages.flagsSpellAttr2OptionsValue67108864,
    ),
    FlagItem(
      0x08000000,
      FoxyGameSpellMessages.flagsSpellAttr2OptionsValue134217728,
    ),
    FlagItem(
      0x10000000,
      FoxyGameSpellMessages.flagsSpellAttr2OptionsValue268435456,
    ),
    FlagItem(
      0x20000000,
      FoxyGameSpellMessages.flagsSpellAttr2OptionsValue536870912,
    ),
    FlagItem(
      0x40000000,
      FoxyGameSpellMessages.flagsSpellAttr2OptionsValue1073741824,
    ),
    FlagItem(
      0x80000000,
      FoxyGameSpellMessages.flagsSpellAttr2OptionsValue2147483648,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
  ];

  /// AttributesEx (SpellAttr1) — spell attribute Ex flags
  static const spellAttr1Options = [
    FlagItem(0x00000001, FoxyGameSpellMessages.flagsSpellAttr1OptionsValue1),
    FlagItem(0x00000002, FoxyGameSpellMessages.flagsSpellAttr1OptionsValue2),
    FlagItem(0x00000004, FoxyGameSpellMessages.flagsSpellAttr1OptionsValue4),
    FlagItem(0x00000008, FoxyGameSpellMessages.flagsSpellAttr1OptionsValue8),
    FlagItem(0x00000010, FoxyGameSpellMessages.flagsSpellAttr1OptionsValue16),
    FlagItem(
      0x00000020,
      FoxyGameSpellMessages.flagsSpellCustomAttributeOptionsValue64,
    ),
    FlagItem(0x00000040, FoxyGameSpellMessages.flagsSpellAttr1OptionsValue64),
    FlagItem(0x00000080, FoxyGameSpellMessages.flagsSpellAttr1OptionsValue128),
    FlagItem(0x00000100, FoxyGameSpellMessages.flagsSpellAttr1OptionsValue256),
    FlagItem(
      0x00000200,
      FoxyGameSpellMessages.flagsSpellAttr1OptionsValue512,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00000400, FoxyGameSpellMessages.flagsSpellAttr1OptionsValue1024),
    FlagItem(0x00000800, FoxyGameSpellMessages.flagsSpellAttr1OptionsValue2048),
    FlagItem(
      0x00001000,
      FoxyGameSpellMessages.flagsSpellEffectOptionsValue71,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x00002000,
      FoxyGameSpellMessages.flagsSpellEffectOptionsValue72,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x00004000,
      FoxyGameSpellMessages.flagsSpellAttr1OptionsValue16384,
    ),
    FlagItem(
      0x00008000,
      FoxyGameSpellMessages.flagsSpellAttr1OptionsValue32768,
    ),
    FlagItem(
      0x00010000,
      FoxyGameSpellMessages.flagsSpellAttr1OptionsValue65536,
    ),
    FlagItem(
      0x00020000,
      FoxyGameSpellMessages.flagsSpellAttr1OptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyGameSpellMessages.flagsSpellAttr1OptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyGameSpellMessages.flagsSpellAttr1OptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyGameSpellMessages.flagsSpellAttr1OptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyGameSpellMessages.flagsSpellAttr1OptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyGameSpellMessages.flagsSpellAttr1OptionsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyGameSpellMessages.flagsSpellAttr1OptionsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyGameSpellMessages.flagsFishing,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x02000000,
      FoxyGameSpellMessages.flagsSpellAttr1OptionsValue33554432,
    ),
    FlagItem(
      0x04000000,
      FoxyGameSpellMessages.flagsSpellAttr1OptionsValue67108864,
    ),
    FlagItem(
      0x08000000,
      FoxyGameSpellMessages.flagsSpellAttr1OptionsValue134217728,
    ),
    FlagItem(
      0x10000000,
      FoxyGameSpellMessages.flagsSpellAttr1OptionsValue268435456,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x20000000,
      FoxyGameSpellMessages.flagsSpellAttr1OptionsValue536870912,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x40000000,
      FoxyGameSpellMessages.flagsSpellAttr1OptionsValue1073741824,
    ),
    FlagItem(
      0x80000000,
      FoxyGameSpellMessages.flagsSpellAttr1OptionsValue2147483648,
    ),
  ];

  /// Attributes (SpellAttr0) — spell attribute flags
  static const spellAttr0Options = [
    FlagItem(0x00000001, FoxyGameSpellMessages.flagsSpellAttr0OptionsValue1),
    FlagItem(0x00000002, FoxyGameSpellMessages.flagsSpellAttr0OptionsValue2),
    FlagItem(0x00000004, FoxyGameSpellMessages.flagsSpellAttr0OptionsValue4),
    FlagItem(
      0x00000008,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue8,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00000010, FoxyGameSpellMessages.flagsSpellAttr0OptionsValue16),
    FlagItem(0x00000020, FoxyGameSpellMessages.flagsSpellAttr0OptionsValue32),
    FlagItem(0x00000040, FoxyGameSpellMessages.flagsSpellAttr0OptionsValue64),
    FlagItem(
      0x00000080,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue128,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x00000100,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue256,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x00000200,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue512,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(0x00000400, FoxyGameSpellMessages.flagsSpellAttr0OptionsValue1024),
    FlagItem(0x00000800, FoxyGameSpellMessages.flagsSpellAttr0OptionsValue2048),
    FlagItem(0x00002000, FoxyGameSpellMessages.flagsSpellAttr0OptionsValue8192),
    FlagItem(
      0x00004000,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue16384,
    ),
    FlagItem(
      0x00008000,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue32768,
    ),
    FlagItem(
      0x00010000,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue65536,
    ),
    FlagItem(
      0x00020000,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue262144,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x00080000,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue4194304,
      FoxyGameSpellMessages.flagsSpellAttr7OptionsValue42,
    ),
    FlagItem(
      0x00800000,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue16777216,
    ),
    FlagItem(
      0x02000000,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue33554432,
    ),
    FlagItem(
      0x04000000,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue67108864,
    ),
    FlagItem(
      0x08000000,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue134217728,
    ),
    FlagItem(
      0x10000000,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue268435456,
    ),
    FlagItem(
      0x20000000,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue536870912,
    ),
    FlagItem(
      0x40000000,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue1073741824,
    ),
    FlagItem(
      0x80000000,
      FoxyGameSpellMessages.flagsSpellAttr0OptionsValue2147483648,
    ),
  ];

  /// Bitmask of QuestDef.h QuestStatus; spell_area stores 1 << QuestStatus.
  static const spellAreaQuestStatusOptions = [
    FlagItem(
      0x01,
      FoxyGameSpellMessages.flagsSpellAreaQuestStatusOptionsValue1,
    ),
    FlagItem(
      0x02,
      FoxyGameSpellMessages.flagsSpellAreaQuestStatusOptionsValue2,
    ),
    FlagItem(
      0x08,
      FoxyGameSpellMessages.flagsSpellAreaQuestStatusOptionsValue8,
    ),
    FlagItem(
      0x20,
      FoxyGameSpellMessages.flagsSpellAreaQuestStatusOptionsValue32,
    ),
    FlagItem(
      0x40,
      FoxyGameSpellMessages.flagsSpellAreaQuestStatusOptionsValue64,
    ),
  ];

  /// Shapeshift mask (ShapeshiftForm)
  static const shapeshiftFormMaskOptions = [
    FlagItem(
      0x00000001,
      FoxyGameSpellMessages.flagsShapeshiftFormMaskOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyGameSpellMessages.flagsShapeshiftFormMaskOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyGameSpellMessages.flagsShapeshiftFormOptionsValue3,
    ),
    FlagItem(
      0x00000008,
      FoxyGameSpellMessages.flagsShapeshiftFormOptionsValue4,
    ),
    FlagItem(
      0x00000010,
      FoxyGameSpellMessages.flagsShapeshiftFormOptionsValue5,
    ),
    FlagItem(
      0x00000020,
      FoxyGameSpellMessages.flagsShapeshiftFormMaskOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      FoxyGameSpellMessages.flagsShapeshiftFormMaskOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      FoxyGameSpellMessages.flagsShapeshiftFormOptionsValue8,
    ),
    FlagItem(
      0x00000100,
      FoxyGameSpellMessages.flagsShapeshiftFormMaskOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      FoxyGameSpellMessages.flagsShapeshiftFormMaskOptionsValue512,
    ),
    FlagItem(
      0x00000400,
      FoxyGameSpellMessages.flagsShapeshiftFormOptionsValue11,
    ),
    FlagItem(
      0x00000800,
      FoxyGameSpellMessages.flagsShapeshiftFormOptionsValue12,
    ),
    FlagItem(
      0x00001000,
      FoxyGameSpellMessages.flagsShapeshiftFormMaskOptionsValue4096,
    ),
    FlagItem(
      0x00002000,
      FoxyGameSpellMessages.flagsShapeshiftFormMaskOptionsValue8192,
    ),
    FlagItem(
      0x00004000,
      FoxyGameSpellMessages.flagsShapeshiftFormMaskOptionsValue16384,
    ),
    FlagItem(
      0x00008000,
      FoxyGameSpellMessages.flagsShapeshiftFormMaskOptionsValue32768,
    ),
    FlagItem(
      0x00010000,
      FoxyGameSpellMessages.flagsShapeshiftFormOptionsValue17,
    ),
    FlagItem(
      0x00020000,
      FoxyGameSpellMessages.flagsShapeshiftFormOptionsValue18,
    ),
    FlagItem(
      0x00040000,
      FoxyGameSpellMessages.flagsShapeshiftFormOptionsValue19,
    ),
    FlagItem(
      0x00080000,
      FoxyGameSpellMessages.flagsShapeshiftFormMaskOptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyGameSpellMessages.flagsShapeshiftFormMaskOptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyGameSpellMessages.flagsShapeshiftFormOptionsValue22,
    ),
    FlagItem(0x01000000, FoxyGameGlossaryMessages.racesUndead),
    FlagItem(
      0x02000000,
      FoxyGameSpellMessages.flagsShapeshiftFormOptionsValue26,
    ),
    FlagItem(
      0x04000000,
      FoxyGameSpellMessages.flagsShapeshiftFormMaskOptionsValue67108864,
    ),
    FlagItem(0x08000000, FoxyGameGlossaryMessages.schoolsShadow),
    FlagItem(
      0x10000000,
      FoxyGameSpellMessages.flagsShapeshiftFormMaskOptionsValue268435456,
    ),
    FlagItem(0x20000000, FoxyGameSpellMessages.flagsDive),
    FlagItem(
      0x40000000,
      FoxyGameSpellMessages.flagsShapeshiftFormMaskOptionsValue1073741824,
    ),
    FlagItem(
      0x80000000,
      FoxyGameSpellMessages.flagsSpellAuraTypeOptionsValue176,
    ),
  ];

  /// Equipment-slot mask (`1 << InventoryType`, ItemTemplate.h 1..28).
  static const inventoryTypeOptions = [
    FlagItem(0x00000002, FoxyGameSpellMessages.flagsInventoryTypeOptionsValue2),
    FlagItem(0x00000004, FoxyGameSpellMessages.flagsInventoryTypeOptionsValue4),
    FlagItem(0x00000008, FoxyGameSpellMessages.flagsInventoryTypeOptionsValue8),
    FlagItem(
      0x00000010,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue512,
    ),
    FlagItem(
      0x00000400,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue1024,
    ),
    FlagItem(
      0x00000800,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue2048,
    ),
    FlagItem(
      0x00001000,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue4096,
    ),
    FlagItem(
      0x00002000,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue8192,
    ),
    FlagItem(
      0x00004000,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue16384,
    ),
    FlagItem(
      0x00008000,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue32768,
    ),
    FlagItem(
      0x00010000,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue65536,
    ),
    FlagItem(
      0x00020000,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue131072,
    ),
    FlagItem(0x00040000, FoxyGameSpellMessages.flagsBag),
    FlagItem(0x00080000, FoxyGameSpellMessages.flagsGossipOptionIconsValue8),
    FlagItem(
      0x00100000,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue16777216,
    ),
    FlagItem(
      0x02000000,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue33554432,
    ),
    FlagItem(
      0x04000000,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue67108864,
    ),
    FlagItem(0x08000000, FoxyGameSpellMessages.flagsQuiver),
    FlagItem(
      0x10000000,
      FoxyGameSpellMessages.flagsInventoryTypeOptionsValue268435456,
    ),
  ];

  /// TargetCreatureType mask (`1 << (CreatureType - 1)`, SharedDefines.h 1..13).
  static const targetCreatureTypeMaskOptions = [
    FlagItem(
      0x0001,
      FoxyGameSpellMessages.flagsTargetCreatureTypeMaskOptionsValue1,
    ),
    FlagItem(
      0x0002,
      FoxyGameSpellMessages.flagsTargetCreatureTypeMaskOptionsValue2,
    ),
    FlagItem(
      0x0004,
      FoxyGameSpellMessages.flagsTargetCreatureTypeMaskOptionsValue4,
    ),
    FlagItem(
      0x0008,
      FoxyGameSpellMessages.flagsTargetCreatureTypeMaskOptionsValue8,
    ),
    FlagItem(
      0x0010,
      FoxyGameSpellMessages.flagsTargetCreatureTypeMaskOptionsValue16,
    ),
    FlagItem(0x0020, FoxyGameGlossaryMessages.racesUndead),
    FlagItem(
      0x0040,
      FoxyGameSpellMessages.flagsTargetCreatureTypeMaskOptionsValue64,
    ),
    FlagItem(
      0x0080,
      FoxyGameSpellMessages.flagsTargetCreatureTypeMaskOptionsValue128,
    ),
    FlagItem(
      0x0100,
      FoxyGameSpellMessages.flagsTargetCreatureTypeMaskOptionsValue256,
    ),
    FlagItem(
      0x0200,
      FoxyGameSpellMessages.flagsTargetCreatureTypeMaskOptionsValue512,
    ),
    FlagItem(
      0x0400,
      FoxyGameSpellMessages.flagsTargetCreatureTypeMaskOptionsValue1024,
    ),
    FlagItem(
      0x0800,
      FoxyGameSpellMessages.flagsTargetCreatureTypeMaskOptionsValue2048,
    ),
    FlagItem(
      0x1000,
      FoxyGameSpellMessages.flagsTargetCreatureTypeMaskOptionsValue4096,
    ),
  ];

  /// Item::IsFitToSpellRequirements tests bit (1 << SubClass).
  static List<FlagItem> equippedItemSubclasses(int itemClass) => [
    for (final e in ItemConstants.itemSubclassOptions(itemClass).entries)
      FlagItem(1 << e.key, e.value),
  ];
}
