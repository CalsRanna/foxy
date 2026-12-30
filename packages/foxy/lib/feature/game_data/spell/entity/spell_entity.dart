import 'package:foxy/feature/game_data/spell/semantics/spell_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'spell_entity.g.dart';

/// Full spell model - maps to the foxy.dbc_spell table

@FoxyBriefEntity()
@FoxyBriefField.text('name')
@FoxyBriefField.text('subtext')
@FoxyBriefField.text('localeName')
@FoxyBriefField.text('localeSubtext')
@FoxyBriefField.text('description')
@FoxyBriefField.text('localeDescription')
@FoxyBriefField.text('auraDescription')
@FoxyBriefField.text('localeAuraDescription')
@FoxyBriefField.text('textureFilename')
@FoxyFullEntity(table: 'foxy.dbc_spell')
class SpellEntity with _SpellEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyFullField('Category')
  final int category;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellDispelType,
    values: SpellEnums.spellDispelTypeOptions,
  )
  @FoxyFullField('DispelType')
  final int dispelType;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellMechanic,
    values: SpellEnums.spellMechanicOptions,
  )
  @FoxyFullField('Mechanic')
  final int mechanic;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellAttributes,
    flags: SpellFlags.spellAttr0Options,
  )
  @FoxyFullField('Attributes')
  final int attributes;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellAttributesEx,
    flags: SpellFlags.spellAttr1Options,
  )
  @FoxyFullField('AttributesEx')
  final int attributesEx;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellAttributesExB,
    flags: SpellFlags.spellAttr2Options,
  )
  @FoxyFullField('AttributesExB')
  final int attributesExB;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellAttributesExC,
    flags: SpellFlags.spellAttr3Options,
  )
  @FoxyFullField('AttributesExC')
  final int attributesExC;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellAttributesExD,
    flags: SpellFlags.spellAttr4Options,
  )
  @FoxyFullField('AttributesExD')
  final int attributesExD;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellAttributesExE,
    flags: SpellFlags.spellAttr5Options,
  )
  @FoxyFullField('AttributesExE')
  final int attributesExE;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellAttributesExF,
    flags: SpellFlags.spellAttr6Options,
  )
  @FoxyFullField('AttributesExF')
  final int attributesExF;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellAttributesExG,
    flags: SpellFlags.spellAttr7Options,
  )
  @FoxyFullField('AttributesExG')
  final int attributesExG;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellShapeshiftMask0,
    flags: SpellFlags.shapeshiftFormMaskOptions,
  )
  @FoxyFullField('ShapeshiftMask0')
  final int shapeshiftMask0;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellShapeshiftMask1,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('ShapeshiftMask1')
  final int shapeshiftMask1;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellShapeshiftExclude0,
    flags: SpellFlags.shapeshiftFormMaskOptions,
  )
  @FoxyFullField('ShapeshiftExclude0')
  final int shapeshiftExclude0;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellShapeshiftExclude1,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('ShapeshiftExclude1')
  final int shapeshiftExclude1;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellTargets,
    flags: SpellFlags.spellCastTargetFlagsOptions,
  )
  @FoxyFullField('Targets')
  final int targets;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellTargetCreatureType,
    flags: SpellFlags.targetCreatureTypeMaskOptions,
  )
  @FoxyFullField('TargetCreatureType')
  final int targetCreatureType;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellRequiresSpellFocus,
    table: 'foxy.dbc_spell_focus_object',
    column: 'ID',
  )
  @FoxyFullField('RequiresSpellFocus')
  final int requiresSpellFocus;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellFacingCasterFlags,
    flags: SpellFlags.spellFacingFlagsOptions,
  )
  @FoxyFullField('FacingCasterFlags')
  final int facingCasterFlags;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellCasterAuraState,
    values: SpellEnums.auraStateTypeOptions,
  )
  @FoxyFullField('CasterAuraState')
  final int casterAuraState;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellTargetAuraState,
    values: SpellEnums.auraStateTypeOptions,
  )
  @FoxyFullField('TargetAuraState')
  final int targetAuraState;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellExcludeCasterAuraState,
    values: SpellEnums.auraStateTypeOptions,
  )
  @FoxyFullField('ExcludeCasterAuraState')
  final int excludeCasterAuraState;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellExcludeTargetAuraState,
    values: SpellEnums.auraStateTypeOptions,
  )
  @FoxyFullField('ExcludeTargetAuraState')
  final int excludeTargetAuraState;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellCasterAuraSpell,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('CasterAuraSpell')
  final int casterAuraSpell;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellTargetAuraSpell,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('TargetAuraSpell')
  final int targetAuraSpell;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellExcludeCasterAuraSpell,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('ExcludeCasterAuraSpell')
  final int excludeCasterAuraSpell;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellExcludeTargetAuraSpell,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('ExcludeTargetAuraSpell')
  final int excludeTargetAuraSpell;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellCastingTimeIndex,
    table: 'foxy.dbc_spell_cast_times',
    column: 'ID',
  )
  @FoxyFullField('CastingTimeIndex')
  final int castingTimeIndex;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellRecoveryTime,
    specialValues: {
      0: FoxyConstMessages.metadataSpellRecoveryTimeSpecialValues,
    },
    description: FoxyConstMessages.metadataSpellRecoveryTimeDescription,
  )
  @FoxyFullField('RecoveryTime')
  final int recoveryTime;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellCategoryRecoveryTime,
    specialValues: {
      0: FoxyConstMessages.metadataSpellCategoryRecoveryTimeSpecialValues,
    },
    description: FoxyConstMessages.metadataSpellCategoryRecoveryTimeDescription,
  )
  @FoxyFullField('CategoryRecoveryTime')
  final int categoryRecoveryTime;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellInterruptFlags,
    flags: SpellFlags.spellInterruptFlagsOptions,
  )
  @FoxyFullField('InterruptFlags')
  final int interruptFlags;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellAuraInterruptFlags,
    flags: SpellFlags.spellAuraInterruptFlagsOptions,
  )
  @FoxyFullField('AuraInterruptFlags')
  final int auraInterruptFlags;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellChannelInterruptFlags,
    flags: SpellFlags.spellChannelInterruptFlagsOptions,
  )
  @FoxyFullField('ChannelInterruptFlags')
  final int channelInterruptFlags;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellProcTypeMask,
    flags: SpellFlags.spellProcFlagsOptions,
  )
  @FoxyFullField('ProcTypeMask')
  final int procTypeMask;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellProcChance,
    description: FoxyConstMessages.metadataSpellProcChanceDescription,
  )
  @FoxyFullField('ProcChance')
  final int procChance;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellProcCharges,
    specialValues: {0: FoxyConstMessages.metadataSpellProcChargesSpecialValues},
    description: FoxyConstMessages.metadataSpellProcChargesDescription,
  )
  @FoxyFullField('ProcCharges')
  final int procCharges;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataActivityLogPresentationMaxLevel,
    specialValues: {0: FoxyConstMessages.metadataSpellMaxLevelSpecialValues},
    description: FoxyConstMessages.metadataSpellMaxLevelDescription,
  )
  @FoxyFullField('MaxLevel')
  final int maxLevel;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellBaseLevel,
    description: FoxyConstMessages.metadataSpellBaseLevelDescription,
  )
  @FoxyFullField('BaseLevel')
  final int baseLevel;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellSpellLevel,
    specialValues: {0: FoxyConstMessages.metadataSpellSpellLevelSpecialValues},
    description: FoxyConstMessages.metadataSpellSpellLevelDescription,
  )
  @FoxyFullField('SpellLevel')
  final int spellLevel;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellDurationIndex,
    table: 'foxy.dbc_spell_duration',
    column: 'ID',
  )
  @FoxyFullField('DurationIndex')
  final int durationIndex;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellPowerType,
    values: SpellEnums.spellPowerTypeOptions,
  )
  @FoxyFullField('PowerType')
  final int powerType;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellManaCost,
    description: FoxyConstMessages.metadataSpellManaCostDescription,
  )
  @FoxyFullField('ManaCost')
  final int manaCost;

  @FoxyFullField('ManaCostPerLevel')
  final int manaCostPerLevel;

  @FoxyFullField('ManaPerSecond')
  final int manaPerSecond;

  @FoxyFullField('ManaPerSecondPerLevel')
  final int manaPerSecondPerLevel;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellRangeIndex,
    table: 'foxy.dbc_spell_range',
    column: 'ID',
  )
  @FoxyFullField('RangeIndex')
  final int rangeIndex;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellSpeed,
    description: FoxyConstMessages.metadataSpellSpeedDescription,
  )
  @FoxyFullField('Speed')
  final double speed;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellModalNextSpell,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('ModalNextSpell')
  final int modalNextSpell;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellCumulativeAura,
    description: FoxyConstMessages.metadataSpellCumulativeAuraDescription,
  )
  @FoxyFullField('CumulativeAura')
  final int cumulativeAura;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellTotem0,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('Totem0')
  final int totem0;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellTotem1,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('Totem1')
  final int totem1;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellReagent0,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('Reagent0')
  final int reagent0;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellReagent1,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('Reagent1')
  final int reagent1;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellReagent2,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('Reagent2')
  final int reagent2;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellReagent3,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('Reagent3')
  final int reagent3;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellReagent4,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('Reagent4')
  final int reagent4;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellReagent5,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('Reagent5')
  final int reagent5;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellReagent6,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('Reagent6')
  final int reagent6;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellReagent7,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('Reagent7')
  final int reagent7;

  @FoxyFullField('ReagentCount0')
  final int reagentCount0;

  @FoxyFullField('ReagentCount1')
  final int reagentCount1;

  @FoxyFullField('ReagentCount2')
  final int reagentCount2;

  @FoxyFullField('ReagentCount3')
  final int reagentCount3;

  @FoxyFullField('ReagentCount4')
  final int reagentCount4;

  @FoxyFullField('ReagentCount5')
  final int reagentCount5;

  @FoxyFullField('ReagentCount6')
  final int reagentCount6;

  @FoxyFullField('ReagentCount7')
  final int reagentCount7;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellEquippedItemClass,
    values: SpellEnums.spellItemClassOptions,
  )
  @FoxyFullField('EquippedItemClass')
  final int equippedItemClass;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellEquippedItemSubclass,
    dependsOn: ['equippedItemClass'],
    branches: SpellFieldSemantics.equippedItemSubclass,
  )
  @FoxyFullField('EquippedItemSubclass')
  final int equippedItemSubclass;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellEquippedItemInvTypes,
    flags: SpellFlags.inventoryTypeOptions,
  )
  @FoxyFullField('EquippedItemInvTypes')
  final int equippedItemInvTypes;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellEffect0,
    values: SpellEnums.spellEffectOptions,
  )
  @FoxyFullField('Effect0')
  final int effect0;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellEffect1,
    values: SpellEnums.spellEffectOptions,
  )
  @FoxyFullField('Effect1')
  final int effect1;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellEffect2,
    values: SpellEnums.spellEffectOptions,
  )
  @FoxyFullField('Effect2')
  final int effect2;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellEffectDieSides0,
    description: FoxyConstMessages.metadataSpellEffectDieSides0Description,
  )
  @FoxyFullField('EffectDieSides0')
  final int effectDieSides0;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellEffectDieSides1,
    description: FoxyConstMessages.metadataSpellEffectDieSides0Description,
  )
  @FoxyFullField('EffectDieSides1')
  final int effectDieSides1;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellEffectDieSides2,
    description: FoxyConstMessages.metadataSpellEffectDieSides0Description,
  )
  @FoxyFullField('EffectDieSides2')
  final int effectDieSides2;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellEffectRealPointsPerLevel0,
    description:
        FoxyConstMessages.metadataSpellEffectRealPointsPerLevel0Description,
  )
  @FoxyFullField('EffectRealPointsPerLevel0')
  final double effectRealPointsPerLevel0;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellEffectRealPointsPerLevel1,
    description:
        FoxyConstMessages.metadataSpellEffectRealPointsPerLevel0Description,
  )
  @FoxyFullField('EffectRealPointsPerLevel1')
  final double effectRealPointsPerLevel1;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellEffectRealPointsPerLevel2,
    description:
        FoxyConstMessages.metadataSpellEffectRealPointsPerLevel0Description,
  )
  @FoxyFullField('EffectRealPointsPerLevel2')
  final double effectRealPointsPerLevel2;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellEffectBasePoints0,
    description: FoxyConstMessages.metadataSpellEffectBasePoints0Description,
  )
  @FoxyFullField('EffectBasePoints0')
  final int effectBasePoints0;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellEffectBasePoints1,
    description: FoxyConstMessages.metadataSpellEffectBasePoints0Description,
  )
  @FoxyFullField('EffectBasePoints1')
  final int effectBasePoints1;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellEffectBasePoints2,
    description: FoxyConstMessages.metadataSpellEffectBasePoints0Description,
  )
  @FoxyFullField('EffectBasePoints2')
  final int effectBasePoints2;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellEffectMechanic0,
    values: SpellEnums.spellMechanicOptions,
  )
  @FoxyFullField('EffectMechanic0')
  final int effectMechanic0;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellEffectMechanic1,
    values: SpellEnums.spellMechanicOptions,
  )
  @FoxyFullField('EffectMechanic1')
  final int effectMechanic1;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellEffectMechanic2,
    values: SpellEnums.spellMechanicOptions,
  )
  @FoxyFullField('EffectMechanic2')
  final int effectMechanic2;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellImplicitTargetA0,
    values: SpellEnums.spellImplicitTargetOptions,
  )
  @FoxyFullField('ImplicitTargetA0')
  final int implicitTargetA0;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellImplicitTargetA1,
    values: SpellEnums.spellImplicitTargetOptions,
  )
  @FoxyFullField('ImplicitTargetA1')
  final int implicitTargetA1;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellImplicitTargetA2,
    values: SpellEnums.spellImplicitTargetOptions,
  )
  @FoxyFullField('ImplicitTargetA2')
  final int implicitTargetA2;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellImplicitTargetB0,
    values: SpellEnums.spellImplicitTargetOptions,
  )
  @FoxyFullField('ImplicitTargetB0')
  final int implicitTargetB0;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellImplicitTargetB1,
    values: SpellEnums.spellImplicitTargetOptions,
  )
  @FoxyFullField('ImplicitTargetB1')
  final int implicitTargetB1;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellImplicitTargetB2,
    values: SpellEnums.spellImplicitTargetOptions,
  )
  @FoxyFullField('ImplicitTargetB2')
  final int implicitTargetB2;

  @FoxyFullField('EffectRadiusIndex0')
  final int effectRadiusIndex0;

  @FoxyFullField('EffectRadiusIndex1')
  final int effectRadiusIndex1;

  @FoxyFullField('EffectRadiusIndex2')
  final int effectRadiusIndex2;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellEffectAura0,
    values: SpellEnums.spellAuraTypeOptions,
  )
  @FoxyFullField('EffectAura0')
  final int effectAura0;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellEffectAura1,
    values: SpellEnums.spellAuraTypeOptions,
  )
  @FoxyFullField('EffectAura1')
  final int effectAura1;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellEffectAura2,
    values: SpellEnums.spellAuraTypeOptions,
  )
  @FoxyFullField('EffectAura2')
  final int effectAura2;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellEffectAuraPeriod0,
    description: FoxyConstMessages.metadataSpellEffectAuraPeriod0Description,
  )
  @FoxyFullField('EffectAuraPeriod0')
  final int effectAuraPeriod0;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellEffectAuraPeriod1,
    description: FoxyConstMessages.metadataSpellEffectAuraPeriod0Description,
  )
  @FoxyFullField('EffectAuraPeriod1')
  final int effectAuraPeriod1;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellEffectAuraPeriod2,
    description: FoxyConstMessages.metadataSpellEffectAuraPeriod0Description,
  )
  @FoxyFullField('EffectAuraPeriod2')
  final int effectAuraPeriod2;

  @FoxyFullField('EffectAmplitude0')
  final double effectAmplitude0;

  @FoxyFullField('EffectAmplitude1')
  final double effectAmplitude1;

  @FoxyFullField('EffectAmplitude2')
  final double effectAmplitude2;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellEffectChainTargets0,
    description: FoxyConstMessages.metadataSpellEffectChainTargets0Description,
  )
  @FoxyFullField('EffectChainTargets0')
  final int effectChainTargets0;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellEffectChainTargets1,
    description: FoxyConstMessages.metadataSpellEffectChainTargets0Description,
  )
  @FoxyFullField('EffectChainTargets1')
  final int effectChainTargets1;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellEffectChainTargets2,
    description: FoxyConstMessages.metadataSpellEffectChainTargets0Description,
  )
  @FoxyFullField('EffectChainTargets2')
  final int effectChainTargets2;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellEffectItemType0,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('EffectItemType0')
  final int effectItemType0;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellEffectItemType1,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('EffectItemType1')
  final int effectItemType1;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellEffectItemType2,
    table: 'item_template',
    column: 'entry',
  )
  @FoxyFullField('EffectItemType2')
  final int effectItemType2;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellEffectMiscValue0,
    dependsOn: ['effect0', 'effectAura0'],
    branches: SpellFieldSemantics.miscValue,
  )
  @FoxyFullField('EffectMiscValue0')
  final int effectMiscValue0;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellEffectMiscValue1,
    dependsOn: ['effect1', 'effectAura1'],
    branches: SpellFieldSemantics.miscValue,
  )
  @FoxyFullField('EffectMiscValue1')
  final int effectMiscValue1;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellEffectMiscValue2,
    dependsOn: ['effect2', 'effectAura2'],
    branches: SpellFieldSemantics.miscValue,
  )
  @FoxyFullField('EffectMiscValue2')
  final int effectMiscValue2;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellEffectMiscValueB0,
    dependsOn: ['effect0', 'effectAura0'],
    branches: SpellFieldSemantics.miscValueB,
  )
  @FoxyFullField('EffectMiscValueB0')
  final int effectMiscValueB0;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellEffectMiscValueB1,
    dependsOn: ['effect1', 'effectAura1'],
    branches: SpellFieldSemantics.miscValueB,
  )
  @FoxyFullField('EffectMiscValueB1')
  final int effectMiscValueB1;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSpellEffectMiscValueB2,
    dependsOn: ['effect2', 'effectAura2'],
    branches: SpellFieldSemantics.miscValueB,
  )
  @FoxyFullField('EffectMiscValueB2')
  final int effectMiscValueB2;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellEffectTriggerSpell0,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('EffectTriggerSpell0')
  final int effectTriggerSpell0;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellEffectTriggerSpell1,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('EffectTriggerSpell1')
  final int effectTriggerSpell1;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellEffectTriggerSpell2,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('EffectTriggerSpell2')
  final int effectTriggerSpell2;

  @FoxyFullField('EffectPointsPerCombo0')
  final double effectPointsPerCombo0;

  @FoxyFullField('EffectPointsPerCombo1')
  final double effectPointsPerCombo1;

  @FoxyFullField('EffectPointsPerCombo2')
  final double effectPointsPerCombo2;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellEffectSpellClassMaskA0,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('EffectSpellClassMaskA0')
  final int effectSpellClassMaskA0;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellEffectSpellClassMaskA1,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('EffectSpellClassMaskA1')
  final int effectSpellClassMaskA1;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellEffectSpellClassMaskA2,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('EffectSpellClassMaskA2')
  final int effectSpellClassMaskA2;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellEffectSpellClassMaskB0,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('EffectSpellClassMaskB0')
  final int effectSpellClassMaskB0;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellEffectSpellClassMaskB1,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('EffectSpellClassMaskB1')
  final int effectSpellClassMaskB1;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellEffectSpellClassMaskB2,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('EffectSpellClassMaskB2')
  final int effectSpellClassMaskB2;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellEffectSpellClassMaskC0,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('EffectSpellClassMaskC0')
  final int effectSpellClassMaskC0;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellEffectSpellClassMaskC1,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('EffectSpellClassMaskC1')
  final int effectSpellClassMaskC1;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellEffectSpellClassMaskC2,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('EffectSpellClassMaskC2')
  final int effectSpellClassMaskC2;

  @FoxyFullField('SpellVisualID0')
  final int spellVisualID0;

  @FoxyFullField('SpellVisualID1')
  final int spellVisualID1;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataGlyphPropertySpellIconId,
    table: 'foxy.dbc_spell_icon',
    column: 'ID',
  )
  @FoxyFullField('SpellIconID')
  final int spellIconID;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellActiveIconID,
    table: 'foxy.dbc_spell_icon',
    column: 'ID',
  )
  @FoxyFullField('ActiveIconID')
  final int activeIconID;

  @FoxyFullField('SpellPriority')
  final int spellPriority;

  @FoxyFullField('Name_lang_enUS')
  final String nameLangEnUS;

  @FoxyFullField('Name_lang_koKR')
  final String nameLangKoKR;

  @FoxyFullField('Name_lang_frFR')
  final String nameLangFrFR;

  @FoxyFullField('Name_lang_deDE')
  final String nameLangDeDE;

  @FoxyFullField('Name_lang_zhCN')
  final String nameLangZhCN;

  @FoxyFullField('Name_lang_zhTW')
  final String nameLangZhTW;

  @FoxyFullField('Name_lang_esES')
  final String nameLangEsES;

  @FoxyFullField('Name_lang_esMX')
  final String nameLangEsMX;

  @FoxyFullField('Name_lang_ruRU')
  final String nameLangRuRU;

  @FoxyFullField('Name_lang_jaJP')
  final String nameLangJaJP;

  @FoxyFullField('Name_lang_ptPT')
  final String nameLangPtPT;

  @FoxyFullField('Name_lang_ptBR')
  final String nameLangPtBR;

  @FoxyFullField('Name_lang_itIT')
  final String nameLangItIT;

  @FoxyFullField('Name_lang_unk1')
  final String nameLangUnk1;

  @FoxyFullField('Name_lang_unk2')
  final String nameLangUnk2;

  @FoxyFullField('Name_lang_unk3')
  final String nameLangUnk3;

  @FoxyFullField('Name_lang_Flags')
  final int nameLangFlags;

  @FoxyFullField('NameSubtext_lang_enUS')
  final String nameSubtextLangEnUS;

  @FoxyFullField('NameSubtext_lang_koKR')
  final String nameSubtextLangKoKR;

  @FoxyFullField('NameSubtext_lang_frFR')
  final String nameSubtextLangFrFR;

  @FoxyFullField('NameSubtext_lang_deDE')
  final String nameSubtextLangDeDE;

  @FoxyFullField('NameSubtext_lang_zhCN')
  final String nameSubtextLangZhCN;

  @FoxyFullField('NameSubtext_lang_zhTW')
  final String nameSubtextLangZhTW;

  @FoxyFullField('NameSubtext_lang_esES')
  final String nameSubtextLangEsES;

  @FoxyFullField('NameSubtext_lang_esMX')
  final String nameSubtextLangEsMX;

  @FoxyFullField('NameSubtext_lang_ruRU')
  final String nameSubtextLangRuRU;

  @FoxyFullField('NameSubtext_lang_jaJP')
  final String nameSubtextLangJaJP;

  @FoxyFullField('NameSubtext_lang_ptPT')
  final String nameSubtextLangPtPT;

  @FoxyFullField('NameSubtext_lang_ptBR')
  final String nameSubtextLangPtBR;

  @FoxyFullField('NameSubtext_lang_itIT')
  final String nameSubtextLangItIT;

  @FoxyFullField('NameSubtext_lang_unk1')
  final String nameSubtextLangUnk1;

  @FoxyFullField('NameSubtext_lang_unk2')
  final String nameSubtextLangUnk2;

  @FoxyFullField('NameSubtext_lang_unk3')
  final String nameSubtextLangUnk3;

  @FoxyFullField('NameSubtext_lang_Flags')
  final int nameSubtextLangFlags;

  @FoxyFullField('Description_lang_enUS')
  final String descriptionLangEnUS;

  @FoxyFullField('Description_lang_koKR')
  final String descriptionLangKoKR;

  @FoxyFullField('Description_lang_frFR')
  final String descriptionLangFrFR;

  @FoxyFullField('Description_lang_deDE')
  final String descriptionLangDeDE;

  @FoxyFullField('Description_lang_zhCN')
  final String descriptionLangZhCN;

  @FoxyFullField('Description_lang_zhTW')
  final String descriptionLangZhTW;

  @FoxyFullField('Description_lang_esES')
  final String descriptionLangEsES;

  @FoxyFullField('Description_lang_esMX')
  final String descriptionLangEsMX;

  @FoxyFullField('Description_lang_ruRU')
  final String descriptionLangRuRU;

  @FoxyFullField('Description_lang_jaJP')
  final String descriptionLangJaJP;

  @FoxyFullField('Description_lang_ptPT')
  final String descriptionLangPtPT;

  @FoxyFullField('Description_lang_ptBR')
  final String descriptionLangPtBR;

  @FoxyFullField('Description_lang_itIT')
  final String descriptionLangItIT;

  @FoxyFullField('Description_lang_unk1')
  final String descriptionLangUnk1;

  @FoxyFullField('Description_lang_unk2')
  final String descriptionLangUnk2;

  @FoxyFullField('Description_lang_unk3')
  final String descriptionLangUnk3;

  @FoxyFullField('Description_lang_Flags')
  final int descriptionLangFlags;

  @FoxyFullField('AuraDescription_lang_enUS')
  final String auraDescriptionLangEnUS;

  @FoxyFullField('AuraDescription_lang_koKR')
  final String auraDescriptionLangKoKR;

  @FoxyFullField('AuraDescription_lang_frFR')
  final String auraDescriptionLangFrFR;

  @FoxyFullField('AuraDescription_lang_deDE')
  final String auraDescriptionLangDeDE;

  @FoxyFullField('AuraDescription_lang_zhCN')
  final String auraDescriptionLangZhCN;

  @FoxyFullField('AuraDescription_lang_zhTW')
  final String auraDescriptionLangZhTW;

  @FoxyFullField('AuraDescription_lang_esES')
  final String auraDescriptionLangEsES;

  @FoxyFullField('AuraDescription_lang_esMX')
  final String auraDescriptionLangEsMX;

  @FoxyFullField('AuraDescription_lang_ruRU')
  final String auraDescriptionLangRuRU;

  @FoxyFullField('AuraDescription_lang_jaJP')
  final String auraDescriptionLangJaJP;

  @FoxyFullField('AuraDescription_lang_ptPT')
  final String auraDescriptionLangPtPT;

  @FoxyFullField('AuraDescription_lang_ptBR')
  final String auraDescriptionLangPtBR;

  @FoxyFullField('AuraDescription_lang_itIT')
  final String auraDescriptionLangItIT;

  @FoxyFullField('AuraDescription_lang_unk1')
  final String auraDescriptionLangUnk1;

  @FoxyFullField('AuraDescription_lang_unk2')
  final String auraDescriptionLangUnk2;

  @FoxyFullField('AuraDescription_lang_unk3')
  final String auraDescriptionLangUnk3;

  @FoxyFullField('AuraDescription_lang_Flags')
  final int auraDescriptionLangFlags;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellManaCostPct,
    description: FoxyConstMessages.metadataSpellManaCostPctDescription,
  )
  @FoxyFullField('ManaCostPct')
  final int manaCostPct;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellStartRecoveryCategory,
    description:
        FoxyConstMessages.metadataSpellStartRecoveryCategoryDescription,
  )
  @FoxyFullField('StartRecoveryCategory')
  final int startRecoveryCategory;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellStartRecoveryTime,
    specialValues: {
      0: FoxyConstMessages.metadataSpellStartRecoveryTimeSpecialValues,
    },
    description: FoxyConstMessages.metadataSpellStartRecoveryTimeDescription,
  )
  @FoxyFullField('StartRecoveryTime')
  final int startRecoveryTime;

  @FoxyFullField('MaxTargetLevel')
  final int maxTargetLevel;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellSpellClassSet,
    values: SpellEnums.spellFamilyNameOptions,
  )
  @FoxyFullField('SpellClassSet')
  final int spellClassSet;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellSpellClassMask0,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('SpellClassMask0')
  final int spellClassMask0;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellSpellClassMask1,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('SpellClassMask1')
  final int spellClassMask1;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSpellSpellClassMask2,
    flags: SpellFlags.spellClassMaskBits,
  )
  @FoxyFullField('SpellClassMask2')
  final int spellClassMask2;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellMaxTargets,
    specialValues: {0: FoxyConstMessages.metadataSpellMaxTargetsSpecialValues},
    description: FoxyConstMessages.metadataSpellMaxTargetsDescription,
  )
  @FoxyFullField('MaxTargets')
  final int maxTargets;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellDefenseType,
    values: SpellEnums.spellDmgClassOptions,
  )
  @FoxyFullField('DefenseType')
  final int defenseType;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellPreventionType,
    values: SpellEnums.spellPreventionTypeOptions,
  )
  @FoxyFullField('PreventionType')
  final int preventionType;

  @FoxyFullField('StanceBarOrder')
  final int stanceBarOrder;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellEffectChainAmplitude0,
    description:
        FoxyConstMessages.metadataSpellEffectChainAmplitude0Description,
  )
  @FoxyFullField('EffectChainAmplitude0')
  final double effectChainAmplitude0;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellEffectChainAmplitude1,
    description:
        FoxyConstMessages.metadataSpellEffectChainAmplitude0Description,
  )
  @FoxyFullField('EffectChainAmplitude1')
  final double effectChainAmplitude1;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellEffectChainAmplitude2,
    description:
        FoxyConstMessages.metadataSpellEffectChainAmplitude0Description,
  )
  @FoxyFullField('EffectChainAmplitude2')
  final double effectChainAmplitude2;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataQuestTemplateAddonRequiredMinRepFaction,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('MinFactionID')
  final int minFactionID;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellMinReputation,
    values: SpellEnums.spellReputationRankOptions,
  )
  @FoxyFullField('MinReputation')
  final int minReputation;

  @FoxyFullField('RequiredAuraVision')
  final int requiredAuraVision;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellRequiredTotemCategoryID0,
    table: 'foxy.dbc_totem_category',
    column: 'ID',
  )
  @FoxyFullField('RequiredTotemCategoryID0')
  final int requiredTotemCategoryID0;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellRequiredTotemCategoryID1,
    table: 'foxy.dbc_totem_category',
    column: 'ID',
  )
  @FoxyFullField('RequiredTotemCategoryID1')
  final int requiredTotemCategoryID1;

  @FoxyFullField('RequiredAreasID')
  final int requiredAreasID;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataCreatureImmunitySchoolMask,
    flags: SpellFlags.spellSchoolMaskOptions,
  )
  @FoxyFullField('SchoolMask')
  final int schoolMask;

  @FoxyFullField('RuneCostID')
  final int runeCostID;

  @FoxyFullField('SpellMissileID')
  final int spellMissileID;

  @FoxyFullField('PowerDisplayID')
  final int powerDisplayID;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellEffectBonusCoefficient0,
    description:
        FoxyConstMessages.metadataSpellEffectBonusCoefficient0Description,
  )
  @FoxyFullField('EffectBonusCoefficient0')
  final double effectBonusCoefficient0;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellEffectBonusCoefficient1,
    description:
        FoxyConstMessages.metadataSpellEffectBonusCoefficient0Description,
  )
  @FoxyFullField('EffectBonusCoefficient1')
  final double effectBonusCoefficient1;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSpellEffectBonusCoefficient2,
    description:
        FoxyConstMessages.metadataSpellEffectBonusCoefficient0Description,
  )
  @FoxyFullField('EffectBonusCoefficient2')
  final double effectBonusCoefficient2;

  @FoxyFullField('DescriptionVariablesID')
  final int spellDescriptionVariableID;

  @FoxyFullField('Difficulty')
  final int spellDifficultyID;

  const SpellEntity({
    this.id = 0,
    this.category = 0,
    this.dispelType = 0,
    this.mechanic = 0,
    this.attributes = 0,
    this.attributesEx = 0,
    this.attributesExB = 0,
    this.attributesExC = 0,
    this.attributesExD = 0,
    this.attributesExE = 0,
    this.attributesExF = 0,
    this.attributesExG = 0,
    this.shapeshiftMask0 = 0,
    this.shapeshiftMask1 = 0,
    this.shapeshiftExclude0 = 0,
    this.shapeshiftExclude1 = 0,
    this.targets = 0,
    this.targetCreatureType = 0,
    this.requiresSpellFocus = 0,
    this.facingCasterFlags = 0,
    this.casterAuraState = 0,
    this.targetAuraState = 0,
    this.excludeCasterAuraState = 0,
    this.excludeTargetAuraState = 0,
    this.casterAuraSpell = 0,
    this.targetAuraSpell = 0,
    this.excludeCasterAuraSpell = 0,
    this.excludeTargetAuraSpell = 0,
    this.castingTimeIndex = 0,
    this.recoveryTime = 0,
    this.categoryRecoveryTime = 0,
    this.interruptFlags = 0,
    this.auraInterruptFlags = 0,
    this.channelInterruptFlags = 0,
    this.procTypeMask = 0,
    this.procChance = 0,
    this.procCharges = 0,
    this.maxLevel = 0,
    this.baseLevel = 0,
    this.spellLevel = 0,
    this.durationIndex = 0,
    this.powerType = 0,
    this.manaCost = 0,
    this.manaCostPerLevel = 0,
    this.manaPerSecond = 0,
    this.manaPerSecondPerLevel = 0,
    this.rangeIndex = 0,
    this.speed = 0.0,
    this.modalNextSpell = 0,
    this.cumulativeAura = 0,
    this.totem0 = 0,
    this.totem1 = 0,
    this.reagent0 = 0,
    this.reagent1 = 0,
    this.reagent2 = 0,
    this.reagent3 = 0,
    this.reagent4 = 0,
    this.reagent5 = 0,
    this.reagent6 = 0,
    this.reagent7 = 0,
    this.reagentCount0 = 0,
    this.reagentCount1 = 0,
    this.reagentCount2 = 0,
    this.reagentCount3 = 0,
    this.reagentCount4 = 0,
    this.reagentCount5 = 0,
    this.reagentCount6 = 0,
    this.reagentCount7 = 0,
    this.equippedItemClass = 0,
    this.equippedItemSubclass = 0,
    this.equippedItemInvTypes = 0,
    this.effect0 = 0,
    this.effect1 = 0,
    this.effect2 = 0,
    this.effectDieSides0 = 0,
    this.effectDieSides1 = 0,
    this.effectDieSides2 = 0,
    this.effectRealPointsPerLevel0 = 0.0,
    this.effectRealPointsPerLevel1 = 0.0,
    this.effectRealPointsPerLevel2 = 0.0,
    this.effectBasePoints0 = 0,
    this.effectBasePoints1 = 0,
    this.effectBasePoints2 = 0,
    this.effectMechanic0 = 0,
    this.effectMechanic1 = 0,
    this.effectMechanic2 = 0,
    this.implicitTargetA0 = 0,
    this.implicitTargetA1 = 0,
    this.implicitTargetA2 = 0,
    this.implicitTargetB0 = 0,
    this.implicitTargetB1 = 0,
    this.implicitTargetB2 = 0,
    this.effectRadiusIndex0 = 0,
    this.effectRadiusIndex1 = 0,
    this.effectRadiusIndex2 = 0,
    this.effectAura0 = 0,
    this.effectAura1 = 0,
    this.effectAura2 = 0,
    this.effectAuraPeriod0 = 0,
    this.effectAuraPeriod1 = 0,
    this.effectAuraPeriod2 = 0,
    this.effectAmplitude0 = 0.0,
    this.effectAmplitude1 = 0.0,
    this.effectAmplitude2 = 0.0,
    this.effectChainTargets0 = 0,
    this.effectChainTargets1 = 0,
    this.effectChainTargets2 = 0,
    this.effectItemType0 = 0,
    this.effectItemType1 = 0,
    this.effectItemType2 = 0,
    this.effectMiscValue0 = 0,
    this.effectMiscValue1 = 0,
    this.effectMiscValue2 = 0,
    this.effectMiscValueB0 = 0,
    this.effectMiscValueB1 = 0,
    this.effectMiscValueB2 = 0,
    this.effectTriggerSpell0 = 0,
    this.effectTriggerSpell1 = 0,
    this.effectTriggerSpell2 = 0,
    this.effectPointsPerCombo0 = 0.0,
    this.effectPointsPerCombo1 = 0.0,
    this.effectPointsPerCombo2 = 0.0,
    this.effectSpellClassMaskA0 = 0,
    this.effectSpellClassMaskA1 = 0,
    this.effectSpellClassMaskA2 = 0,
    this.effectSpellClassMaskB0 = 0,
    this.effectSpellClassMaskB1 = 0,
    this.effectSpellClassMaskB2 = 0,
    this.effectSpellClassMaskC0 = 0,
    this.effectSpellClassMaskC1 = 0,
    this.effectSpellClassMaskC2 = 0,
    this.spellVisualID0 = 0,
    this.spellVisualID1 = 0,
    this.spellIconID = 0,
    this.activeIconID = 0,
    this.spellPriority = 0,
    this.nameLangEnUS = '',
    this.nameLangKoKR = '',
    this.nameLangFrFR = '',
    this.nameLangDeDE = '',
    this.nameLangZhCN = '',
    this.nameLangZhTW = '',
    this.nameLangEsES = '',
    this.nameLangEsMX = '',
    this.nameLangRuRU = '',
    this.nameLangJaJP = '',
    this.nameLangPtPT = '',
    this.nameLangPtBR = '',
    this.nameLangItIT = '',
    this.nameLangUnk1 = '',
    this.nameLangUnk2 = '',
    this.nameLangUnk3 = '',
    this.nameLangFlags = 0,
    this.nameSubtextLangEnUS = '',
    this.nameSubtextLangKoKR = '',
    this.nameSubtextLangFrFR = '',
    this.nameSubtextLangDeDE = '',
    this.nameSubtextLangZhCN = '',
    this.nameSubtextLangZhTW = '',
    this.nameSubtextLangEsES = '',
    this.nameSubtextLangEsMX = '',
    this.nameSubtextLangRuRU = '',
    this.nameSubtextLangJaJP = '',
    this.nameSubtextLangPtPT = '',
    this.nameSubtextLangPtBR = '',
    this.nameSubtextLangItIT = '',
    this.nameSubtextLangUnk1 = '',
    this.nameSubtextLangUnk2 = '',
    this.nameSubtextLangUnk3 = '',
    this.nameSubtextLangFlags = 0,
    this.descriptionLangEnUS = '',
    this.descriptionLangKoKR = '',
    this.descriptionLangFrFR = '',
    this.descriptionLangDeDE = '',
    this.descriptionLangZhCN = '',
    this.descriptionLangZhTW = '',
    this.descriptionLangEsES = '',
    this.descriptionLangEsMX = '',
    this.descriptionLangRuRU = '',
    this.descriptionLangJaJP = '',
    this.descriptionLangPtPT = '',
    this.descriptionLangPtBR = '',
    this.descriptionLangItIT = '',
    this.descriptionLangUnk1 = '',
    this.descriptionLangUnk2 = '',
    this.descriptionLangUnk3 = '',
    this.descriptionLangFlags = 0,
    this.auraDescriptionLangEnUS = '',
    this.auraDescriptionLangKoKR = '',
    this.auraDescriptionLangFrFR = '',
    this.auraDescriptionLangDeDE = '',
    this.auraDescriptionLangZhCN = '',
    this.auraDescriptionLangZhTW = '',
    this.auraDescriptionLangEsES = '',
    this.auraDescriptionLangEsMX = '',
    this.auraDescriptionLangRuRU = '',
    this.auraDescriptionLangJaJP = '',
    this.auraDescriptionLangPtPT = '',
    this.auraDescriptionLangPtBR = '',
    this.auraDescriptionLangItIT = '',
    this.auraDescriptionLangUnk1 = '',
    this.auraDescriptionLangUnk2 = '',
    this.auraDescriptionLangUnk3 = '',
    this.auraDescriptionLangFlags = 0,
    this.manaCostPct = 0,
    this.startRecoveryCategory = 0,
    this.startRecoveryTime = 0,
    this.maxTargetLevel = 0,
    this.spellClassSet = 0,
    this.spellClassMask0 = 0,
    this.spellClassMask1 = 0,
    this.spellClassMask2 = 0,
    this.maxTargets = 0,
    this.defenseType = 0,
    this.preventionType = 0,
    this.stanceBarOrder = 0,
    this.effectChainAmplitude0 = 0.0,
    this.effectChainAmplitude1 = 0.0,
    this.effectChainAmplitude2 = 0.0,
    this.minFactionID = 0,
    this.minReputation = 0,
    this.requiredAuraVision = 0,
    this.requiredTotemCategoryID0 = 0,
    this.requiredTotemCategoryID1 = 0,
    this.requiredAreasID = 0,
    this.schoolMask = 0,
    this.runeCostID = 0,
    this.spellMissileID = 0,
    this.powerDisplayID = 0,
    this.effectBonusCoefficient0 = 0.0,
    this.effectBonusCoefficient1 = 0.0,
    this.effectBonusCoefficient2 = 0.0,
    this.spellDescriptionVariableID = 0,
    this.spellDifficultyID = 0,
  });

  factory SpellEntity.fromJson(Map<String, dynamic> json) =>
      _SpellEntityMixin.fromJson(json);
}

extension BriefSpellEntityDisplay on BriefSpellEntity {
  String get displayAuraDescription => localeAuraDescription.isNotEmpty
      ? localeAuraDescription
      : auraDescription;

  String get displayDescription =>
      localeDescription.isNotEmpty ? localeDescription : description;

  String get displayName => localeName.isNotEmpty ? localeName : name;

  String get displaySubtext =>
      localeSubtext.isNotEmpty ? localeSubtext : subtext;
}
