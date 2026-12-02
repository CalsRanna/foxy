import 'package:flutter/material.dart';
import 'package:foxy/entity/glyph_property_entity.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy/view_model/spell_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_form_scope.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_entity_picker_delegates.dart';
import 'package:foxy/widget/picker/delegate/foxy_locale_picker_delegates.dart';
import 'package:foxy/widget/picker/foxy_entity_picker.dart';
import 'package:foxy/widget/picker/foxy_enum_picker.dart';
import 'package:foxy/widget/picker/foxy_flag_picker.dart';
import 'package:foxy/widget/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:signals/signals_flutter.dart';

class SpellView extends StatelessWidget {
  final SpellDetailViewModel viewModel;

  const SpellView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final vm = viewModel;

    final idInput = FoxyFormItem(
      label: '编号',
      child: FoxyNumberInput<int>(
        controller: vm.idController,
        placeholder: 'ID',
      ),
    );

    // === Basic text (main form shows zhCN; globe button edits 16 languages) ===
    final nameInput = FoxyFormItem(
      label: '名称',
      child: SignalBuilder(
        builder: (_) {
          final entry = vm.persistedKey.value;
          return FoxyLocalePicker(
            entry: entry,
            controller: vm.nameLangZhCNController,
            title: '法术名称本地化',
            placeholder: 'Name_lang_zhCN',
            delegate: FoxyLocalePickerDelegates.dbcSpellName,
            onSaved: vm.applyNameLocales,
          );
        },
      ),
    );
    final subtextInput = FoxyFormItem(
      label: '子名称',
      child: SignalBuilder(
        builder: (_) {
          final entry = vm.persistedKey.value;
          return FoxyLocalePicker(
            entry: entry,
            controller: vm.nameSubtextLangZhCNController,
            title: '法术副标题本地化',
            placeholder: 'NameSubtext_lang_zhCN',
            delegate: FoxyLocalePickerDelegates.dbcSpellNameSubtext,
            onSaved: vm.applyNameSubtextLocales,
          );
        },
      ),
    );
    final descriptionInput = FoxyFormItem(
      label: '描述',
      child: SignalBuilder(
        builder: (_) {
          final entry = vm.persistedKey.value;
          return FoxyLocalePicker(
            entry: entry,
            controller: vm.descriptionLangZhCNController,
            title: '法术描述本地化',
            placeholder: 'Description_lang_zhCN',
            delegate: FoxyLocalePickerDelegates.dbcSpellDescription,
            onSaved: vm.applyDescriptionLocales,
          );
        },
      ),
    );
    final auraDescriptionInput = FoxyFormItem(
      label: 'Buff描述',
      child: SignalBuilder(
        builder: (_) {
          final entry = vm.persistedKey.value;
          return FoxyLocalePicker(
            entry: entry,
            controller: vm.auraDescriptionLangZhCNController,
            title: '光环描述本地化',
            placeholder: 'AuraDescription_lang_zhCN',
            delegate: FoxyLocalePickerDelegates.dbcSpellAuraDescription,
            onSaved: vm.applyAuraDescriptionLocales,
          );
        },
      ),
    );
    final nameLangFlagsInput = FoxyFormItem(
      label: '名称语言标志',
      child: FoxyNumberInput<int>(
        controller: vm.nameLangFlagsController,
        placeholder: 'Name_lang_Flags',
      ),
    );
    final nameSubtextLangFlagsInput = FoxyFormItem(
      label: '子名称语言',
      child: FoxyNumberInput<int>(
        controller: vm.nameSubtextLangFlagsController,
        placeholder: 'NameSubtext_lang_Flags',
      ),
    );
    final descriptionLangFlagsInput = FoxyFormItem(
      label: '描述语言标志',
      child: FoxyNumberInput<int>(
        controller: vm.descriptionLangFlagsController,
        placeholder: 'Description_lang_Flags',
      ),
    );
    final auraDescriptionLangFlagsInput = FoxyFormItem(
      label: '光环描述语言',
      child: FoxyNumberInput<int>(
        controller: vm.auraDescriptionLangFlagsController,
        placeholder: 'AuraDescription_lang_Flags',
      ),
    );

    // === Icon/visual ===
    final spellIconIDInput = FoxyFormItem(
      label: '图标',
      child: FoxyEntityPicker(
        delegate: FoxyEntityPickerDelegates.spellIcon,
        controller: vm.spellIconIDController,
        placeholder: 'SpellIconID',
      ),
    );
    final activeIconIDInput = FoxyFormItem(
      label: '激活图标',
      child: FoxyEntityPicker(
        delegate: FoxyEntityPickerDelegates.spellIcon,
        controller: vm.activeIconIDController,
        placeholder: 'ActiveIconID',
      ),
    );
    final spellVisualID0Input = FoxyFormItem(
      label: '视觉 0',
      child: FoxyNumberInput<int>(
        placeholder: 'SpellVisualID0',
        controller: vm.spellVisualID0Controller,
      ),
    );
    final spellVisualID1Input = FoxyFormItem(
      label: '视觉 1',
      child: FoxyNumberInput<int>(
        placeholder: 'SpellVisualID1',
        controller: vm.spellVisualID1Controller,
      ),
    );

    // === Category/type ===
    final categoryInput = FoxyFormItem(
      label: '分类',
      child: FoxyNumberInput<int>(
        placeholder: 'Category',
        controller: vm.categoryController,
      ),
    );
    final schoolMaskInput = FoxyFormItem(
      label: '法术类型掩码',
      child: FoxyFlagPicker(
        controller: vm.schoolMaskFlagController,
        flags: SpellFlags.spellSchoolMaskOptions,
        title: '法术类型掩码',
        placeholder: 'SchoolMask',
      ),
    );
    final mechanicInput = FoxyFormItem(
      label: '机制',
      child: FoxyEnumPicker<int>(
        title: '机制',
        controller: vm.mechanicController,
        options: SpellEnums.spellMechanicOptions,
        placeholder: 'Mechanic',
      ),
    );
    final defenseTypeInput = FoxyFormItem(
      label: '伤害类型',
      child: FoxyEnumPicker<int>(
        title: '伤害类型',
        controller: vm.defenseTypeController,
        options: SpellEnums.spellDmgClassOptions,
        placeholder: 'DefenseType',
      ),
    );
    final dispelTypeInput = FoxyFormItem(
      label: '驱散类型',
      child: FoxyEnumPicker<int>(
        title: '驱散类型',
        controller: vm.dispelTypeController,
        options: SpellEnums.spellDispelTypeOptions,
        placeholder: 'DispelType',
      ),
    );
    final preventionTypeInput = FoxyFormItem(
      label: '防止类型',
      child: FoxyEnumPicker<int>(
        title: '防止类型',
        controller: vm.preventionTypeController,
        options: SpellEnums.spellPreventionTypeOptions,
        placeholder: 'PreventionType',
      ),
    );

    // === Casting params ===
    final castingTimeIndexInput = FoxyFormItem(
      label: '施法时间',
      child: FoxyNumberInput<int>(
        placeholder: 'CastingTimeIndex',
        controller: vm.castingTimeIndexController,
      ),
    );
    final durationIndexInput = FoxyFormItem(
      label: '持续时间',
      child: FoxyEntityPicker(
        delegate: FoxyEntityPickerDelegates.spellDuration,
        controller: vm.durationIndexController,
        placeholder: 'DurationIndex',
      ),
    );
    final rangeIndexInput = FoxyFormItem(
      label: '施法范围',
      child: FoxyEntityPicker(
        delegate: FoxyEntityPickerDelegates.spellRange,
        controller: vm.rangeIndexController,
        placeholder: 'RangeIndex',
      ),
    );
    final spellDescriptionVariableIDInput = FoxyFormItem(
      label: '描述变量',
      child: FoxyNumberInput<int>(
        placeholder: 'DescriptionVariablesID',
        controller: vm.spellDescriptionVariableIDController,
      ),
    );

    // === Ranks ===
    final baseLevelInput = FoxyFormItem(
      label: '基础等级',
      child: FoxyNumberInput<int>(
        placeholder: 'BaseLevel',
        controller: vm.baseLevelController,
      ),
    );
    final spellLevelInput = FoxyFormItem(
      label: '法术等级',
      child: FoxyNumberInput<int>(
        placeholder: 'SpellLevel',
        controller: vm.spellLevelController,
      ),
    );
    final maxLevelInput = FoxyFormItem(
      label: '最高等级',
      child: FoxyNumberInput<int>(
        placeholder: 'MaxLevel',
        controller: vm.maxLevelController,
      ),
    );
    final spellDifficultyIDInput = FoxyFormItem(
      label: '难度ID',
      child: FoxyNumberInput<int>(
        placeholder: 'Difficulty',
        controller: vm.spellDifficultyIDController,
      ),
    );

    // === Cooldown/recovery ===
    final startRecoveryCategoryInput = FoxyFormItem(
      label: '冷却分类',
      child: FoxyNumberInput<int>(
        placeholder: 'StartRecoveryCategory',
        controller: vm.startRecoveryCategoryController,
      ),
    );
    final startRecoveryTimeInput = FoxyFormItem(
      label: '冷却开始时间',
      child: FoxyNumberInput<int>(
        placeholder: 'StartRecoveryTime',
        controller: vm.startRecoveryTimeController,
      ),
    );
    final recoveryTimeInput = FoxyFormItem(
      label: '冷却时间',
      child: FoxyNumberInput<int>(
        placeholder: 'RecoveryTime',
        controller: vm.recoveryTimeController,
      ),
    );
    final categoryRecoveryTimeInput = FoxyFormItem(
      label: '分类冷却时间',
      child: FoxyNumberInput<int>(
        placeholder: 'CategoryRecoveryTime',
        controller: vm.categoryRecoveryTimeController,
      ),
    );

    // === Targets ===
    final targetCreatureTypeInput = FoxyFormItem(
      label: '目标生物类型',
      child: FoxyEnumPicker<int>(
        title: '目标生物类型',
        controller: vm.targetCreatureTypeController,
        options: CreatureEnums.creatureTypeOptions,
        placeholder: 'TargetCreatureType',
      ),
    );
    final targetsInput = FoxyFormItem(
      label: '目标限制',
      child: FoxyFlagPicker(
        controller: vm.targetsController,
        flags: SpellFlags.spellCastTargetFlagsOptions,
        title: '目标限制',
        placeholder: 'Targets',
      ),
    );
    final maxTargetsInput = FoxyFormItem(
      label: '最大目标数',
      child: FoxyNumberInput<int>(
        placeholder: 'MaxTargets',
        controller: vm.maxTargetsController,
      ),
    );
    final maxTargetLevelInput = FoxyFormItem(
      label: '最大目标等级',
      child: FoxyNumberInput<int>(
        placeholder: 'MaxTargetLevel',
        controller: vm.maxTargetLevelController,
      ),
    );

    // === States ===
    final casterAuraStateInput = FoxyFormItem(
      label: '施法者状态',
      child: FoxyEnumPicker<int>(
        title: '施法者状态',
        controller: vm.casterAuraStateController,
        options: SpellEnums.auraStateTypeOptions,
        placeholder: 'CasterAuraState',
      ),
    );
    final targetAuraStateInput = FoxyFormItem(
      label: '目标状态',
      child: FoxyEnumPicker<int>(
        title: '目标状态',
        controller: vm.targetAuraStateController,
        options: SpellEnums.auraStateTypeOptions,
        placeholder: 'TargetAuraState',
      ),
    );
    final spellMissileIDInput = FoxyFormItem(
      label: '弹道',
      child: FoxyNumberInput<int>(
        placeholder: 'SpellMissileID',
        controller: vm.spellMissileIDController,
      ),
    );
    final speedInput = FoxyFormItem(
      label: '弹道速度',
      child: FoxyNumberInput<double>(
        placeholder: 'Speed',
        controller: vm.speedController,
      ),
    );

    // === Requirements ===
    final requiredAreasIDInput = FoxyFormItem(
      label: '需求区域组',
      child: FoxyNumberInput<int>(
        controller: vm.requiredAreasIDController,
        placeholder: 'RequiredAreasID',
      ),
    );
    final requiresSpellFocusInput = FoxyFormItem(
      label: '需求法术焦点',
      child: FoxyNumberInput<int>(
        placeholder: 'RequiresSpellFocus',
        controller: vm.requiresSpellFocusController,
      ),
    );
    final facingCasterFlagsInput = FoxyFormItem(
      label: '施法朝向',
      child: FoxyFlagPicker(
        controller: vm.facingCasterFlagsController,
        flags: SpellFlags.spellFacingFlagsOptions,
        title: '施法朝向',
        placeholder: 'FacingCasterFlags',
      ),
    );

    // === Power cost ===
    final powerDisplayIDInput = FoxyFormItem(
      label: '能量显示',
      child: FoxyNumberInput<int>(
        placeholder: 'PowerDisplayID',
        controller: vm.powerDisplayIDController,
      ),
    );
    final powerTypeInput = FoxyFormItem(
      label: '能量类型',
      child: FoxyEnumPicker<int>(
        title: '能量类型',
        controller: vm.powerTypeController,
        options: SpellEnums.spellPowerTypeOptions,
        placeholder: 'PowerType',
      ),
    );
    final runeCostIDInput = FoxyFormItem(
      label: '符文消耗',
      child: FoxyNumberInput<int>(
        placeholder: 'RuneCostID',
        controller: vm.runeCostIDController,
      ),
    );
    final manaCostInput = FoxyFormItem(
      label: '法力消耗',
      child: FoxyNumberInput<int>(
        placeholder: 'ManaCost',
        controller: vm.manaCostController,
      ),
    );
    final manaCostPctInput = FoxyFormItem(
      label: '法力消耗率',
      child: FoxyNumberInput<int>(
        placeholder: 'ManaCostPct',
        controller: vm.manaCostPctController,
      ),
    );
    final manaCostPerLevelInput = FoxyFormItem(
      label: '每级法力消耗',
      child: FoxyNumberInput<int>(
        placeholder: 'ManaCostPerLevel',
        controller: vm.manaCostPerLevelController,
      ),
    );
    final manaPerSecondInput = FoxyFormItem(
      label: '每秒法力',
      child: FoxyNumberInput<int>(
        placeholder: 'ManaPerSecond',
        controller: vm.manaPerSecondController,
      ),
    );
    final manaPerSecondPerLevelInput = FoxyFormItem(
      label: '每秒每级法力',
      child: FoxyNumberInput<int>(
        placeholder: 'ManaPerSecondPerLevel',
        controller: vm.manaPerSecondPerLevelController,
      ),
    );

    // === Flags (all attribute flags) ===
    final interruptFlagsInput = FoxyFormItem(
      label: '打断标志',
      child: FoxyFlagPicker(
        controller: vm.interruptFlagsController,
        flags: SpellFlags.spellInterruptFlagsOptions,
        title: '打断标志',
        placeholder: 'InterruptFlags',
      ),
    );
    final auraInterruptFlagsInput = FoxyFormItem(
      label: '光环打断标志',
      child: FoxyFlagPicker(
        controller: vm.auraInterruptFlagsController,
        flags: SpellFlags.spellAuraInterruptFlagsOptions,
        title: '光环打断标志',
        placeholder: 'AuraInterruptFlags',
      ),
    );
    final channelInterruptFlagsInput = FoxyFormItem(
      label: '引导打断标志',
      child: FoxyFlagPicker(
        controller: vm.channelInterruptFlagsController,
        flags: SpellFlags.spellChannelInterruptFlagsOptions,
        title: '引导打断标志',
        placeholder: 'ChannelInterruptFlags',
      ),
    );
    final attributesInput = FoxyFormItem(
      label: '属性',
      child: FoxyFlagPicker(
        controller: vm.attributesController,
        flags: SpellFlags.spellAttr0Options,
        title: '属性 (Attributes)',
        placeholder: 'Attributes',
      ),
    );
    final attributesExInput = FoxyFormItem(
      label: '属性Ex',
      child: FoxyFlagPicker(
        controller: vm.attributesExController,
        flags: SpellFlags.spellAttr1Options,
        title: '属性Ex (AttributesEx)',
        placeholder: 'AttributesEx',
      ),
    );
    final attributesExBInput = FoxyFormItem(
      label: '属性ExB',
      child: FoxyFlagPicker(
        controller: vm.attributesExBController,
        flags: SpellFlags.spellAttr2Options,
        title: '属性ExB (AttributesExB)',
        placeholder: 'AttributesExB',
      ),
    );
    final attributesExCInput = FoxyFormItem(
      label: '属性ExC',
      child: FoxyFlagPicker(
        controller: vm.attributesExCController,
        flags: SpellFlags.spellAttr3Options,
        title: '属性ExC (AttributesExC)',
        placeholder: 'AttributesExC',
      ),
    );
    final attributesExDInput = FoxyFormItem(
      label: '属性ExD',
      child: FoxyFlagPicker(
        controller: vm.attributesExDController,
        flags: SpellFlags.spellAttr4Options,
        title: '属性ExD (AttributesExD)',
        placeholder: 'AttributesExD',
      ),
    );
    final attributesExEInput = FoxyFormItem(
      label: '属性ExE',
      child: FoxyFlagPicker(
        controller: vm.attributesExEController,
        flags: SpellFlags.spellAttr5Options,
        title: '属性ExE (AttributesExE)',
        placeholder: 'AttributesExE',
      ),
    );
    final attributesExFInput = FoxyFormItem(
      label: '属性ExF',
      child: FoxyFlagPicker(
        controller: vm.attributesExFController,
        flags: SpellFlags.spellAttr6Options,
        title: '属性ExF (AttributesExF)',
        placeholder: 'AttributesExF',
      ),
    );
    final attributesExGInput = FoxyFormItem(
      label: '属性ExG',
      child: FoxyFlagPicker(
        controller: vm.attributesExGController,
        flags: SpellFlags.spellAttr7Options,
        title: '属性ExG (AttributesExG)',
        placeholder: 'AttributesExG',
      ),
    );

    // === Procs ===
    final procTypeMaskInput = FoxyFormItem(
      label: '触发类型掩码',
      child: FoxyFlagPicker(
        controller: vm.procTypeMaskController,
        flags: SpellFlags.spellProcFlagsOptions,
        title: '触发类型掩码',
        placeholder: 'ProcTypeMask',
      ),
    );
    final procChanceInput = FoxyFormItem(
      label: '触发几率',
      child: FoxyNumberInput<int>(
        placeholder: 'ProcChance',
        controller: vm.procChanceController,
      ),
    );
    final procChargesInput = FoxyFormItem(
      label: '触发次数',
      child: FoxyNumberInput<int>(
        placeholder: 'ProcCharges',
        controller: vm.procChargesController,
      ),
    );

    // === Spell-family mask ===
    final spellClassSetInput = FoxyFormItem(
      label: '法术族',
      child: FoxyEnumPicker<int>(
        title: '法术族',
        controller: vm.spellClassSetController,
        options: SpellEnums.spellFamilyNameOptions,
        placeholder: 'SpellClassSet',
      ),
    );

    // Effect-area inputs have moved into the reactive _buildEffectSection
    // method

    // === Equip restrictions ===
    final equippedItemClassInput = FoxyFormItem(
      label: '装备类型',
      child: FoxyEnumPicker<int>(
        title: '装备类型',
        controller: vm.equippedItemClassController,
        options: SpellEnums.spellItemClassOptions,
        placeholder: 'EquippedItemClass',
      ),
    );
    final equippedItemSubclassInput = FoxyFormItem(
      label: '装备子类',
      child: FoxyNumberInput<int>(
        placeholder: 'EquippedItemSubclass',
        controller: vm.equippedItemSubclassController,
      ),
    );
    final equippedItemInvTypesInput = FoxyFormItem(
      label: '装备栏位',
      child: FoxyFlagPicker(
        controller: vm.equippedItemInvTypesController,
        flags: SpellFlags.inventoryTypeOptions,
        title: '装备栏位',
        placeholder: 'EquippedItemInvTypes',
      ),
    );

    // === Totems/casting materials ===
    final requiredTotemCategoryID0Input = FoxyFormItem(
      label: '图腾 0 类型',
      child: FoxyEntityPicker(
        delegate: FoxyEntityPickerDelegates.totemCategory,
        placeholder: 'RequiredTotemCategoryID0',
        controller: vm.requiredTotemCategoryID0Controller,
      ),
    );
    final totem0Input = FoxyFormItem(
      label: '图腾 0',
      child: FoxyEntityPicker(
        delegate: FoxyEntityPickerDelegates.itemTemplate,
        placeholder: 'Totem0',
        controller: vm.totem0Controller,
      ),
    );
    final requiredTotemCategoryID1Input = FoxyFormItem(
      label: '图腾 1 类型',
      child: FoxyEntityPicker(
        delegate: FoxyEntityPickerDelegates.totemCategory,
        placeholder: 'RequiredTotemCategoryID1',
        controller: vm.requiredTotemCategoryID1Controller,
      ),
    );
    final totem1Input = FoxyFormItem(
      label: '图腾 1',
      child: FoxyEntityPicker(
        delegate: FoxyEntityPickerDelegates.itemTemplate,
        placeholder: 'Totem1',
        controller: vm.totem1Controller,
      ),
    );
    final reagent0Input = FoxyFormItem(
      label: '施法材料 0',
      child: FoxyNumberInput<int>(
        placeholder: 'Reagent0',
        controller: vm.reagent0Controller,
      ),
    );
    final reagentCount0Input = FoxyFormItem(
      label: '材料 0 数量',
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount0',
        controller: vm.reagentCount0Controller,
      ),
    );
    final reagent1Input = FoxyFormItem(
      label: '施法材料 1',
      child: FoxyNumberInput<int>(
        placeholder: 'Reagent1',
        controller: vm.reagent1Controller,
      ),
    );
    final reagentCount1Input = FoxyFormItem(
      label: '材料 1 数量',
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount1',
        controller: vm.reagentCount1Controller,
      ),
    );
    final reagent2Input = FoxyFormItem(
      label: '施法材料 2',
      child: FoxyNumberInput<int>(
        placeholder: 'Reagent2',
        controller: vm.reagent2Controller,
      ),
    );
    final reagentCount2Input = FoxyFormItem(
      label: '材料 2 数量',
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount2',
        controller: vm.reagentCount2Controller,
      ),
    );
    final reagent3Input = FoxyFormItem(
      label: '施法材料 3',
      child: FoxyNumberInput<int>(
        placeholder: 'Reagent3',
        controller: vm.reagent3Controller,
      ),
    );
    final reagentCount3Input = FoxyFormItem(
      label: '材料 3 数量',
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount3',
        controller: vm.reagentCount3Controller,
      ),
    );
    final reagent4Input = FoxyFormItem(
      label: '施法材料 4',
      child: FoxyNumberInput<int>(
        placeholder: 'Reagent4',
        controller: vm.reagent4Controller,
      ),
    );
    final reagentCount4Input = FoxyFormItem(
      label: '材料 4 数量',
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount4',
        controller: vm.reagentCount4Controller,
      ),
    );
    final reagent5Input = FoxyFormItem(
      label: '施法材料 5',
      child: FoxyNumberInput<int>(
        placeholder: 'Reagent5',
        controller: vm.reagent5Controller,
      ),
    );
    final reagentCount5Input = FoxyFormItem(
      label: '材料 5 数量',
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount5',
        controller: vm.reagentCount5Controller,
      ),
    );
    final reagent6Input = FoxyFormItem(
      label: '施法材料 6',
      child: FoxyNumberInput<int>(
        placeholder: 'Reagent6',
        controller: vm.reagent6Controller,
      ),
    );
    final reagentCount6Input = FoxyFormItem(
      label: '材料 6 数量',
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount6',
        controller: vm.reagentCount6Controller,
      ),
    );
    final reagent7Input = FoxyFormItem(
      label: '施法材料 7',
      child: FoxyNumberInput<int>(
        placeholder: 'Reagent7',
        controller: vm.reagent7Controller,
      ),
    );
    final reagentCount7Input = FoxyFormItem(
      label: '材料 7 数量',
      child: FoxyNumberInput<int>(
        placeholder: 'ReagentCount7',
        controller: vm.reagentCount7Controller,
      ),
    );

    // === Other advanced props ===
    final casterAuraSpellInput = FoxyFormItem(
      label: '自身光环法术',
      child: FoxyEntityPicker(
        delegate: FoxyEntityPickerDelegates.spell,
        placeholder: 'CasterAuraSpell',
        controller: vm.casterAuraSpellController,
      ),
    );
    final cumulativeAuraInput = FoxyFormItem(
      label: '累积光环',
      child: FoxyNumberInput<int>(
        placeholder: 'CumulativeAura',
        controller: vm.cumulativeAuraController,
      ),
    );
    final minFactionIDInput = FoxyFormItem(
      label: '最低声望阵营',
      child: FoxyNumberInput<int>(
        placeholder: 'MinFactionID',
        controller: vm.minFactionIDController,
      ),
    );
    final minReputationInput = FoxyFormItem(
      label: '最低声望等级',
      child: FoxyEnumPicker<int>(
        title: '最低声望等级',
        controller: vm.minReputationController,
        options: SpellEnums.spellReputationRankOptions,
        placeholder: 'MinReputation',
      ),
    );
    final spellPriorityInput = FoxyFormItem(
      label: '法术优先级',
      child: FoxyNumberInput<int>(
        placeholder: 'SpellPriority',
        controller: vm.spellPriorityController,
      ),
    );
    final modalNextSpellInput = FoxyFormItem(
      label: '下个模态法术',
      child: FoxyNumberInput<int>(
        placeholder: 'ModalNextSpell',
        controller: vm.modalNextSpellController,
      ),
    );
    final requiredAuraVisionInput = FoxyFormItem(
      label: '需求光环视野',
      child: FoxyNumberInput<int>(
        placeholder: 'RequiredAuraVision',
        controller: vm.requiredAuraVisionController,
      ),
    );
    final targetAuraSpellInput = FoxyFormItem(
      label: '目标光环法术',
      child: FoxyEntityPicker(
        delegate: FoxyEntityPickerDelegates.spell,
        placeholder: 'TargetAuraSpell',
        controller: vm.targetAuraSpellController,
      ),
    );
    final stanceBarOrderInput = FoxyFormItem(
      label: '姿态栏顺序',
      child: FoxyNumberInput<int>(
        placeholder: 'StanceBarOrder',
        controller: vm.stanceBarOrderController,
      ),
    );
    final shapeshiftMask0Input = FoxyFormItem(
      label: '变形低32位',
      child: FoxyFlagPicker(
        controller: vm.shapeshiftMask0Controller,
        flags: SpellFlags.shapeshiftFormMaskOptions,
        title: '变形掩码',
        placeholder: 'ShapeshiftMask0',
      ),
    );
    final shapeshiftMask1Input = FoxyFormItem(
      label: '变形高32位',
      child: FoxyFlagPicker(
        controller: vm.shapeshiftMask1Controller,
        flags: SpellFlags.spellClassMaskBits,
        title: '变形掩码高32位',
        placeholder: 'ShapeshiftMask1',
      ),
    );
    final shapeshiftExclude0Input = FoxyFormItem(
      label: '排除低32位',
      child: FoxyFlagPicker(
        controller: vm.shapeshiftExclude0Controller,
        flags: SpellFlags.shapeshiftFormMaskOptions,
        title: '变形排除',
        placeholder: 'ShapeshiftExclude0',
      ),
    );
    final shapeshiftExclude1Input = FoxyFormItem(
      label: '排除高32位',
      child: FoxyFlagPicker(
        controller: vm.shapeshiftExclude1Controller,
        flags: SpellFlags.spellClassMaskBits,
        title: '变形排除高32位',
        placeholder: 'ShapeshiftExclude1',
      ),
    );
    final excludeCasterAuraStateInput = FoxyFormItem(
      label: '排除自身状态',
      child: FoxyEnumPicker<int>(
        title: '排除自身状态',
        controller: vm.excludeCasterAuraStateController,
        options: SpellEnums.auraStateTypeOptions,
        placeholder: 'ExcludeCasterAuraState',
      ),
    );
    final excludeTargetAuraStateInput = FoxyFormItem(
      label: '排除目标状态',
      child: FoxyEnumPicker<int>(
        title: '排除目标状态',
        controller: vm.excludeTargetAuraStateController,
        options: SpellEnums.auraStateTypeOptions,
        placeholder: 'ExcludeTargetAuraState',
      ),
    );
    final excludeCasterAuraSpellInput = FoxyFormItem(
      label: '排除自身法术',
      child: FoxyEntityPicker(
        delegate: FoxyEntityPickerDelegates.spell,
        controller: vm.excludeCasterAuraSpellController,
        placeholder: 'ExcludeCasterAuraSpell',
      ),
    );
    final excludeTargetAuraSpellInput = FoxyFormItem(
      label: '排除目标法术',
      child: FoxyEntityPicker(
        delegate: FoxyEntityPickerDelegates.spell,
        controller: vm.excludeTargetAuraSpellController,
        placeholder: 'ExcludeTargetAuraSpell',
      ),
    );

    final basicRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: idInput),
          Expanded(child: nameInput),
          Expanded(child: subtextInput),
          const Expanded(child: SizedBox()),
        ],
      ),
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: descriptionInput),
          Expanded(child: auraDescriptionInput),
          const Expanded(child: SizedBox()),
          const Expanded(child: SizedBox()),
        ],
      ),
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: nameLangFlagsInput),
          Expanded(child: nameSubtextLangFlagsInput),
          Expanded(child: descriptionLangFlagsInput),
          Expanded(child: auraDescriptionLangFlagsInput),
        ],
      ),
    ];

    final visualRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: spellIconIDInput),
          Expanded(child: activeIconIDInput),
          Expanded(child: spellVisualID0Input),
          Expanded(child: spellVisualID1Input),
        ],
      ),
    ];

    final categoryRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: categoryInput),
          Expanded(child: schoolMaskInput),
          Expanded(child: mechanicInput),
          Expanded(child: defenseTypeInput),
        ],
      ),
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: dispelTypeInput),
          Expanded(child: preventionTypeInput),
          Expanded(child: spellClassSetInput),
          const Expanded(child: SizedBox()),
        ],
      ),
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '分类掩码 0',
              child: FoxyFlagPicker(
                controller: vm.spellClassMask0Controller,
                flags: SpellFlags.spellClassMaskBits,
                title: '分类掩码 0',
                placeholder: 'SpellClassMask0',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '分类掩码 1',
              child: FoxyFlagPicker(
                controller: vm.spellClassMask1Controller,
                flags: SpellFlags.spellClassMaskBits,
                title: '分类掩码 1',
                placeholder: 'SpellClassMask1',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '分类掩码 2',
              child: FoxyFlagPicker(
                controller: vm.spellClassMask2Controller,
                flags: SpellFlags.spellClassMaskBits,
                title: '分类掩码 2',
                placeholder: 'SpellClassMask2',
              ),
            ),
          ),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];

    final castingRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: castingTimeIndexInput),
          Expanded(child: durationIndexInput),
          Expanded(child: rangeIndexInput),
          Expanded(child: spellDescriptionVariableIDInput),
        ],
      ),
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: baseLevelInput),
          Expanded(child: spellLevelInput),
          Expanded(child: maxLevelInput),
          Expanded(child: spellDifficultyIDInput),
        ],
      ),
    ];

    final recoveryRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: startRecoveryCategoryInput),
          Expanded(child: startRecoveryTimeInput),
          Expanded(child: recoveryTimeInput),
          Expanded(child: categoryRecoveryTimeInput),
        ],
      ),
    ];

    final targetRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: targetCreatureTypeInput),
          Expanded(child: targetsInput),
          Expanded(child: maxTargetsInput),
          Expanded(child: maxTargetLevelInput),
        ],
      ),
    ];

    final stateRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: casterAuraStateInput),
          Expanded(child: targetAuraStateInput),
          Expanded(child: spellMissileIDInput),
          Expanded(child: speedInput),
        ],
      ),
    ];

    final requiredRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: requiredAreasIDInput),
          Expanded(child: requiresSpellFocusInput),
          Expanded(child: facingCasterFlagsInput),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];

    final powerRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: powerDisplayIDInput),
          Expanded(child: powerTypeInput),
          Expanded(child: runeCostIDInput),
          Expanded(child: manaCostInput),
        ],
      ),
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: manaCostPctInput),
          Expanded(child: manaCostPerLevelInput),
          Expanded(child: manaPerSecondInput),
          Expanded(child: manaPerSecondPerLevelInput),
        ],
      ),
    ];

    final attributeFlagRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: interruptFlagsInput),
          Expanded(child: auraInterruptFlagsInput),
          Expanded(child: channelInterruptFlagsInput),
          const Expanded(child: SizedBox()),
        ],
      ),
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: attributesInput),
          Expanded(child: attributesExInput),
          Expanded(child: attributesExBInput),
          Expanded(child: attributesExCInput),
        ],
      ),
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: attributesExDInput),
          Expanded(child: attributesExEInput),
          Expanded(child: attributesExFInput),
          Expanded(child: attributesExGInput),
        ],
      ),
    ];

    final procRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: procTypeMaskInput),
          Expanded(child: procChanceInput),
          Expanded(child: procChargesInput),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];

    final equipRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: equippedItemClassInput),
          Expanded(child: equippedItemSubclassInput),
          Expanded(child: equippedItemInvTypesInput),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];

    final totemRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: requiredTotemCategoryID0Input),
          Expanded(child: totem0Input),
          Expanded(child: requiredTotemCategoryID1Input),
          Expanded(child: totem1Input),
        ],
      ),
    ];

    final reagentRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: reagent0Input),
          Expanded(child: reagentCount0Input),
          Expanded(child: reagent1Input),
          Expanded(child: reagentCount1Input),
        ],
      ),
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: reagent2Input),
          Expanded(child: reagentCount2Input),
          Expanded(child: reagent3Input),
          Expanded(child: reagentCount3Input),
        ],
      ),
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: reagent4Input),
          Expanded(child: reagentCount4Input),
          Expanded(child: reagent5Input),
          Expanded(child: reagentCount5Input),
        ],
      ),
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: reagent6Input),
          Expanded(child: reagentCount6Input),
          Expanded(child: reagent7Input),
          Expanded(child: reagentCount7Input),
        ],
      ),
    ];

    final otherRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: casterAuraSpellInput),
          Expanded(child: targetAuraSpellInput),
          Expanded(child: cumulativeAuraInput),
          Expanded(child: requiredAuraVisionInput),
        ],
      ),
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: excludeCasterAuraStateInput),
          Expanded(child: excludeTargetAuraStateInput),
          Expanded(child: excludeCasterAuraSpellInput),
          Expanded(child: excludeTargetAuraSpellInput),
        ],
      ),
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: shapeshiftMask0Input),
          Expanded(child: shapeshiftMask1Input),
          Expanded(child: shapeshiftExclude0Input),
          Expanded(child: shapeshiftExclude1Input),
        ],
      ),
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: minFactionIDInput),
          Expanded(child: minReputationInput),
          const Expanded(child: SizedBox()),
          const Expanded(child: SizedBox()),
        ],
      ),
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(child: spellPriorityInput),
          Expanded(child: modalNextSpellInput),
          Expanded(child: stanceBarOrderInput),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];

    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: () => _persist(context),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxySpacing.md,
          children: [
            FoxyFormSection(title: '基本信息', children: basicRows),
            FoxyFormSection(title: '图标视觉', children: visualRows),
            FoxyFormSection(title: '分类类型', children: categoryRows),
            FoxyFormSection(
              title: '施法与冷却',
              children: [...castingRows, ...recoveryRows],
            ),
            FoxyFormSection(
              title: '目标与状态',
              children: [...targetRows, ...stateRows],
            ),
            FoxyFormSection(
              title: '施法需求',
              children: [...requiredRows, ...equipRows],
            ),
            FoxyFormSection(title: '能量消耗', children: powerRows),
            FoxyFormSection(title: '标志位', children: attributeFlagRows),
            FoxyFormSection(title: '触发', children: procRows),
            _buildEffectSection('效果 0', 0),
            _buildEffectSection('效果 1', 1),
            _buildEffectSection('效果 2', 2),
            FoxyFormSection(
              title: '图腾与材料',
              children: [...totemRows, ...reagentRows],
            ),
            FoxyFormSection(title: '其他高级属性', children: otherRows),
          ],
        ),
      ),
    );
  }

  /// Builds the reactive effect section
  Widget _buildEffectSection(String title, int i) {
    return SignalBuilder(
      builder: (_) {
        final effectValue = switch (i) {
          0 => viewModel.effect0Signal.value,
          1 => viewModel.effect1Signal.value,
          2 => viewModel.effect2Signal.value,
          _ => 0,
        };
        final auraValue = switch (i) {
          0 => viewModel.effectAura0Signal.value,
          1 => viewModel.effectAura1Signal.value,
          2 => viewModel.effectAura2Signal.value,
          _ => 0,
        };
        final miscOptions = _miscValueOptions(effectValue, auraValue);
        final miscBOptions = _miscValueBOptions(effectValue, auraValue);

        // Controllers by index
        final effCtrl = switch (i) {
          0 => viewModel.effect0Controller,
          1 => viewModel.effect1Controller,
          2 => viewModel.effect2Controller,
          _ => viewModel.effect0Controller,
        };
        final basePointsCtrl = switch (i) {
          0 => viewModel.effectBasePoints0Controller,
          1 => viewModel.effectBasePoints1Controller,
          2 => viewModel.effectBasePoints2Controller,
          _ => viewModel.effectBasePoints0Controller,
        };
        final dieSidesCtrl = switch (i) {
          0 => viewModel.effectDieSides0Controller,
          1 => viewModel.effectDieSides1Controller,
          2 => viewModel.effectDieSides2Controller,
          _ => viewModel.effectDieSides0Controller,
        };
        final pointsPerLevelCtrl = switch (i) {
          0 => viewModel.effectRealPointsPerLevel0Controller,
          1 => viewModel.effectRealPointsPerLevel1Controller,
          2 => viewModel.effectRealPointsPerLevel2Controller,
          _ => viewModel.effectRealPointsPerLevel0Controller,
        };
        final mechanicCtrl = switch (i) {
          0 => viewModel.effectMechanic0Controller,
          1 => viewModel.effectMechanic1Controller,
          2 => viewModel.effectMechanic2Controller,
          _ => viewModel.effectMechanic0Controller,
        };
        final chainTargetsCtrl = switch (i) {
          0 => viewModel.effectChainTargets0Controller,
          1 => viewModel.effectChainTargets1Controller,
          2 => viewModel.effectChainTargets2Controller,
          _ => viewModel.effectChainTargets0Controller,
        };
        final auraCtrl = switch (i) {
          0 => viewModel.effectAura0Controller,
          1 => viewModel.effectAura1Controller,
          2 => viewModel.effectAura2Controller,
          _ => viewModel.effectAura0Controller,
        };
        final auraPeriodCtrl = switch (i) {
          0 => viewModel.effectAuraPeriod0Controller,
          1 => viewModel.effectAuraPeriod1Controller,
          2 => viewModel.effectAuraPeriod2Controller,
          _ => viewModel.effectAuraPeriod0Controller,
        };
        final amplitudeCtrl = switch (i) {
          0 => viewModel.effectAmplitude0Controller,
          1 => viewModel.effectAmplitude1Controller,
          2 => viewModel.effectAmplitude2Controller,
          _ => viewModel.effectAmplitude0Controller,
        };
        final targetACtrl = switch (i) {
          0 => viewModel.implicitTargetA0Controller,
          1 => viewModel.implicitTargetA1Controller,
          2 => viewModel.implicitTargetA2Controller,
          _ => viewModel.implicitTargetA0Controller,
        };
        final targetBCtrl = switch (i) {
          0 => viewModel.implicitTargetB0Controller,
          1 => viewModel.implicitTargetB1Controller,
          2 => viewModel.implicitTargetB2Controller,
          _ => viewModel.implicitTargetB0Controller,
        };
        final miscValueCtrl = switch (i) {
          0 => viewModel.effectMiscValue0Controller,
          1 => viewModel.effectMiscValue1Controller,
          2 => viewModel.effectMiscValue2Controller,
          _ => viewModel.effectMiscValue0Controller,
        };
        final miscValueBCtrl = switch (i) {
          0 => viewModel.effectMiscValueB0Controller,
          1 => viewModel.effectMiscValueB1Controller,
          2 => viewModel.effectMiscValueB2Controller,
          _ => viewModel.effectMiscValueB0Controller,
        };
        final radiusCtrl = switch (i) {
          0 => viewModel.effectRadiusIndex0Controller,
          1 => viewModel.effectRadiusIndex1Controller,
          2 => viewModel.effectRadiusIndex2Controller,
          _ => viewModel.effectRadiusIndex0Controller,
        };
        final chainAmpCtrl = switch (i) {
          0 => viewModel.effectChainAmplitude0Controller,
          1 => viewModel.effectChainAmplitude1Controller,
          2 => viewModel.effectChainAmplitude2Controller,
          _ => viewModel.effectChainAmplitude0Controller,
        };
        final bonusCoefCtrl = switch (i) {
          0 => viewModel.effectBonusCoefficient0Controller,
          1 => viewModel.effectBonusCoefficient1Controller,
          2 => viewModel.effectBonusCoefficient2Controller,
          _ => viewModel.effectBonusCoefficient0Controller,
        };
        final itemTypeCtrl = switch (i) {
          0 => viewModel.effectItemType0Controller,
          1 => viewModel.effectItemType1Controller,
          2 => viewModel.effectItemType2Controller,
          _ => viewModel.effectItemType0Controller,
        };
        final triggerSpellCtrl = switch (i) {
          0 => viewModel.effectTriggerSpell0Controller,
          1 => viewModel.effectTriggerSpell1Controller,
          2 => viewModel.effectTriggerSpell2Controller,
          _ => viewModel.effectTriggerSpell0Controller,
        };
        final comboCtrl = switch (i) {
          0 => viewModel.effectPointsPerCombo0Controller,
          1 => viewModel.effectPointsPerCombo1Controller,
          2 => viewModel.effectPointsPerCombo2Controller,
          _ => viewModel.effectPointsPerCombo0Controller,
        };
        final maskAController = switch (i) {
          0 => viewModel.effectSpellClassMaskA0Controller,
          1 => viewModel.effectSpellClassMaskA1Controller,
          2 => viewModel.effectSpellClassMaskA2Controller,
          _ => viewModel.effectSpellClassMaskA0Controller,
        };
        final maskBController = switch (i) {
          0 => viewModel.effectSpellClassMaskB0Controller,
          1 => viewModel.effectSpellClassMaskB1Controller,
          2 => viewModel.effectSpellClassMaskB2Controller,
          _ => viewModel.effectSpellClassMaskB0Controller,
        };
        final maskCController = switch (i) {
          0 => viewModel.effectSpellClassMaskC0Controller,
          1 => viewModel.effectSpellClassMaskC1Controller,
          2 => viewModel.effectSpellClassMaskC2Controller,
          _ => viewModel.effectSpellClassMaskC0Controller,
        };

        return FoxyFormSection(
          title: title,
          children: [
            Row(
              spacing: FoxySpacing.sm,
              children: [
                Expanded(
                  child: FoxyFormItem(
                    label: '类型',
                    child: FoxyEnumPicker<int>(
                      title: '$title · 类型',
                      controller: effCtrl,
                      options: SpellEnums.spellEffectOptions,
                      placeholder: 'Effect$i',
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '基础值',
                    child: FoxyNumberInput<int>(
                      placeholder: 'EffectBasePoints$i',
                      controller: basePointsCtrl,
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '波动值',
                    child: FoxyNumberInput<int>(
                      placeholder: 'EffectDieSides$i',
                      controller: dieSidesCtrl,
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '每级加成',
                    child: FoxyNumberInput<double>(
                      placeholder: 'EffectRealPointsPerLevel$i',
                      controller: pointsPerLevelCtrl,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              spacing: FoxySpacing.sm,
              children: [
                Expanded(
                  child: FoxyFormItem(
                    label: '机制',
                    child: FoxyEnumPicker<int>(
                      title: '$title · 机制',
                      controller: mechanicCtrl,
                      options: SpellEnums.spellMechanicOptions,
                      placeholder: 'EffectMechanic$i',
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '连锁目标',
                    child: FoxyNumberInput<int>(
                      placeholder: 'EffectChainTargets$i',
                      controller: chainTargetsCtrl,
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '光环',
                    child: FoxyEnumPicker<int>(
                      title: '$title · 光环',
                      controller: auraCtrl,
                      options: SpellEnums.spellAuraTypeOptions,
                      placeholder: 'EffectAura$i',
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '光环周期',
                    child: FoxyNumberInput<int>(
                      placeholder: 'EffectAuraPeriod$i',
                      controller: auraPeriodCtrl,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              spacing: FoxySpacing.sm,
              children: [
                Expanded(
                  child: FoxyFormItem(
                    label: '目标A',
                    child: FoxyEnumPicker<int>(
                      title: '$title · 目标A',
                      controller: targetACtrl,
                      options: SpellEnums.spellImplicitTargetOptions,
                      placeholder: 'ImplicitTargetA$i',
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '目标B',
                    child: FoxyEnumPicker<int>(
                      title: '$title · 目标B',
                      controller: targetBCtrl,
                      options: SpellEnums.spellImplicitTargetOptions,
                      placeholder: 'ImplicitTargetB$i',
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '半径',
                    child: FoxyNumberInput<int>(
                      placeholder: 'EffectRadiusIndex$i',
                      controller: radiusCtrl,
                    ),
                  ),
                ),
                const Expanded(child: SizedBox()),
              ],
            ),
            Row(
              spacing: FoxySpacing.sm,
              children: [
                Expanded(
                  child: FoxyFormItem(
                    label: _miscValueLabel(effectValue, auraValue),
                    child: _MiscValueInput(
                      title:
                          '$title · ${_miscValueLabel(effectValue, auraValue)}',
                      placeholder: 'EffectMiscValue$i',
                      controller: miscValueCtrl,
                      options: miscOptions,
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: _miscValueBLabel(effectValue, auraValue),
                    child: _MiscValueInput(
                      title:
                          '$title · ${_miscValueBLabel(effectValue, auraValue)}',
                      placeholder: 'EffectMiscValueB$i',
                      controller: miscValueBCtrl,
                      options: miscBOptions,
                    ),
                  ),
                ),
                const Expanded(child: SizedBox()),
                const Expanded(child: SizedBox()),
              ],
            ),
            Row(
              spacing: FoxySpacing.sm,
              children: [
                Expanded(
                  child: FoxyFormItem(
                    label: '效果值倍率',
                    child: FoxyNumberInput<double>(
                      placeholder: 'EffectAmplitude$i',
                      controller: amplitudeCtrl,
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '效果伤害倍率',
                    child: FoxyNumberInput<double>(
                      placeholder: 'EffectChainAmplitude$i',
                      controller: chainAmpCtrl,
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '效果加成倍率',
                    child: FoxyNumberInput<double>(
                      placeholder: 'EffectBonusCoefficient$i',
                      controller: bonusCoefCtrl,
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '连击点数',
                    child: FoxyNumberInput<double>(
                      placeholder: 'EffectPointsPerCombo$i',
                      controller: comboCtrl,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              spacing: FoxySpacing.sm,
              children: [
                Expanded(
                  child: FoxyFormItem(
                    label: '物品类型',
                    child: FoxyEntityPicker(
                      delegate: FoxyEntityPickerDelegates.itemTemplate,
                      controller: itemTypeCtrl,
                      placeholder: 'EffectItemType$i',
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '触发法术',
                    child: FoxyEntityPicker(
                      delegate: FoxyEntityPickerDelegates.spell,
                      placeholder: 'EffectTriggerSpell$i',
                      controller: triggerSpellCtrl,
                    ),
                  ),
                ),
                const Expanded(child: SizedBox()),
                const Expanded(child: SizedBox()),
              ],
            ),
            Row(
              spacing: FoxySpacing.sm,
              children: [
                Expanded(
                  child: FoxyFormItem(
                    label: '分类掩码A',
                    child: FoxyFlagPicker(
                      controller: maskAController,
                      flags: SpellFlags.spellClassMaskBits,
                      title: '分类掩码A',
                      placeholder: 'EffectSpellClassMaskA$i',
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '分类掩码B',
                    child: FoxyFlagPicker(
                      controller: maskBController,
                      flags: SpellFlags.spellClassMaskBits,
                      title: '分类掩码B',
                      placeholder: 'EffectSpellClassMaskB$i',
                    ),
                  ),
                ),
                Expanded(
                  child: FoxyFormItem(
                    label: '分类掩码C',
                    child: FoxyFlagPicker(
                      controller: maskCController,
                      flags: SpellFlags.spellClassMaskBits,
                      title: '分类掩码C',
                      placeholder: 'EffectSpellClassMaskC$i',
                    ),
                  ),
                ),
                const Expanded(child: SizedBox()),
              ],
            ),
          ],
        );
      },
    );
  }

  /// Dynamic label for MiscValueB
  String _miscValueBLabel(int effect, int aura) {
    if (effect == 0) return '杂项值B';
    return switch (effect) {
      6 => switch (aura) {
        30 => '技能步进值',
        174 => '属性ID',
        _ => '杂项值B',
      },
      _ => '杂项值B',
    };
  }

  /// Returns the enum options for MiscValueB
  _MiscValueOptions? _miscValueBOptions(int effect, int aura) {
    if (effect == 0) return null;
    return switch (effect) {
      6 => switch (aura) {
        174 => _MiscValueEnumPicker(
          SpellEnums.statsEnumOptions,
        ), // MOD_SPELL_DAMAGE_OF_STAT_PERCENT — uses the Stats enum!
        _ => null,
      },
      _ => null,
    };
  }

  /// Returns the dynamic MiscValue label for the Effect/EffectAura pair
  String _miscValueLabel(int effect, int aura) {
    if (effect == 0) return '杂项值';
    switch (effect) {
      case 6: // APPLY_AURA - decided by Aura
        return switch (aura) {
          13 || 87 || 174 || 237 || 238 => '法术类型掩码',
          22 || 83 => '抗性类型',
          29 || 137 || 175 || 182 || 212 || 268 => '属性ID',
          30 || 98 => '技能ID',
          31 => '速度类型',
          36 => '变形形态',
          75 => '语言ID',
          78 => '坐骑显示ID',
          82 => '水下呼吸类型',
          99 => '攻击强度类型',
          107 || 108 => 'SpellModOp',
          287 => '偏转几率%',
          _ => '杂项值',
        };
      case 24:
        return '物品ID';
      case 28:
        return '生物ID';
      case 30:
        return '能量类型';
      case 36:
        return '法术ID';
      case 38:
        return '驱散掩码';
      case 44:
        return '技能ID';
      case 56:
        return '宠物ID';
      case 64:
        return '触发法术ID';
      case 74:
        return '雕文ID';
      case 77:
        return '脚本参数';
      case 80:
        return '连击点数';
      case 83:
        return '决斗类型';
      case 118:
        return '技能ID';
      default:
        return '杂项值';
    }
  }

  /// Returns the enum options for MiscValue.
  _MiscValueOptions? _miscValueOptions(int effect, int aura) {
    if (effect == 0) return null;
    if (effect == 6) {
      return switch (aura) {
        13 || 87 || 174 || 237 || 238 => _MiscValueFlagPicker(
          SpellFlags.spellSchoolMaskOptions,
        ), // school mask → FlagPicker!
        22 || 83 => _MiscValueEnumPicker(
          CreatureEnums.damageSchoolOptions,
        ), // single resistance → enum picker
        29 || 137 || 175 || 182 || 212 || 268 => _MiscValueEnumPicker(
          SpellEnums.statTypeOptions,
        ), // single stat → enum picker
        30 || 98 => null, // spell ID → number
        31 => _MiscValueEnumPicker(SpellEnums.speedTypeOptions),
        36 => _MiscValueEnumPicker(SpellEnums.shapeshiftFormOptions),
        99 => _MiscValueEnumPicker(SpellEnums.attackPowerTypeOptions),
        107 || 108 => _MiscValueEnumPicker(SpellEnums.spellModOpOptions),
        _ => null,
      };
    }
    return switch (effect) {
      30 => _MiscValueEnumPicker(
        SpellEnums.energizePowerTypeOptions,
      ), // ENERGIZE
      74 => _MiscValueEntityPicker(
        // APPLY_GLYPH — GlyphProperties.dbc ID
        FoxyEntityPickerDelegates.glyphProperty,
      ),
      _ => null,
    };
  }

  Future<void> _persist(BuildContext context) async {
    try {
      await viewModel.persist();
      if (!context.mounted) return;
      DialogUtil.instance.success('保存成功');
    } catch (error) {
      if (!context.mounted) return;
      DialogUtil.instance.error('保存失败：${FoxyExceptions.message(error)}');
    }
  }
}

class _MiscValueEntityPicker extends _MiscValueOptions {
  final FoxyEntityPickerDelegate<BriefGlyphPropertyEntity> delegate;
  const _MiscValueEntityPicker(this.delegate);
}

class _MiscValueEnumPicker extends _MiscValueOptions {
  final Map<int, String> items;
  const _MiscValueEnumPicker(this.items);
}

class _MiscValueFlagPicker extends _MiscValueOptions {
  final List<FlagItem> flags;
  const _MiscValueFlagPicker(this.flags);
}

/// Dynamically switches between number input / EnumPicker / FlagPicker by
/// context.
///
/// The data source is always the VM's [IntFieldController]; Enum/Flag
/// modes use a local adapter controller that writes the int back through a
/// listener.
class _MiscValueInput extends StatefulWidget {
  final String title;
  final IntFieldController controller;
  final _MiscValueOptions? options;
  final String placeholder;

  const _MiscValueInput({
    required this.title,
    required this.placeholder,
    required this.controller,
    this.options,
  });

  @override
  State<_MiscValueInput> createState() => _MiscValueInputState();
}

class _MiscValueInputState extends State<_MiscValueInput> {
  EnumFieldController<int>? _enumController;
  FlagFieldController? _flagController;

  bool get _isEnumMode => widget.options is _MiscValueEnumPicker;

  bool get _isFlagMode => widget.options is _MiscValueFlagPicker;

  @override
  Widget build(BuildContext context) {
    if (_isFlagMode) {
      return FoxyFlagPicker(
        controller: _flagController!,
        flags: (widget.options! as _MiscValueFlagPicker).flags,
        title: '杂项值',
        placeholder: widget.placeholder,
      );
    }
    if (_isEnumMode) {
      return FoxyEnumPicker<int>(
        title: widget.title,
        controller: _enumController!,
        options: (widget.options! as _MiscValueEnumPicker).items,
        placeholder: widget.placeholder,
      );
    }
    if (widget.options is _MiscValueEntityPicker) {
      final options = widget.options! as _MiscValueEntityPicker;
      return FoxyEntityPicker<BriefGlyphPropertyEntity>(
        controller: widget.controller,
        delegate: options.delegate,
        placeholder: widget.placeholder,
      );
    }
    return FoxyNumberInput<int>(
      placeholder: widget.placeholder,
      controller: widget.controller,
    );
  }

  @override
  void didUpdateWidget(_MiscValueInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.options.runtimeType != widget.options.runtimeType ||
        oldWidget.controller != widget.controller) {
      _disposeAdapters();
      _ensureAdapters();
    }
  }

  @override
  void dispose() {
    _disposeAdapters();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _ensureAdapters();
  }

  void _disposeAdapters() {
    _enumController?.removeListener(_onEnumChanged);
    _enumController?.dispose();
    _enumController = null;
    _flagController?.removeListener(_onFlagChanged);
    _flagController?.dispose();
    _flagController = null;
  }

  void _ensureAdapters() {
    if (_isEnumMode && _enumController == null) {
      _enumController = EnumFieldController<int>(fallback: 0);
      _enumController!.init(widget.controller.collect());
      _enumController!.addListener(_onEnumChanged);
    }
    if (_isFlagMode && _flagController == null) {
      _flagController = FlagFieldController();
      _flagController!.init(widget.controller.collect());
      _flagController!.addListener(_onFlagChanged);
    }
  }

  void _onEnumChanged() {
    final enumController = _enumController;
    if (enumController == null) return;
    widget.controller.init(enumController.collect());
  }

  void _onFlagChanged() {
    final flag = _flagController;
    if (flag == null) return;
    widget.controller.init(flag.collect());
  }
}

/// Tri-state input modes for MiscValue.
sealed class _MiscValueOptions {
  const _MiscValueOptions();
}
