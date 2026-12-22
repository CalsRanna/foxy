import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_effect_section_view.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_reagent_section_view.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_detail_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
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
            delegate: SpellLocalePickerDelegates.dbcSpellName,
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
            delegate: SpellLocalePickerDelegates.dbcSpellNameSubtext,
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
            delegate: SpellLocalePickerDelegates.dbcSpellDescription,
            onSaved: vm.applyDescriptionLocales,
          );
        },
      ),
    );
    final auraDescriptionInput = FoxyFormItem(
      label: '光环描述',
      child: SignalBuilder(
        builder: (_) {
          final entry = vm.persistedKey.value;
          return FoxyLocalePicker(
            entry: entry,
            controller: vm.auraDescriptionLangZhCNController,
            title: '光环描述本地化',
            placeholder: 'AuraDescription_lang_zhCN',
            delegate: SpellLocalePickerDelegates.dbcSpellAuraDescription,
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
        delegate: SpellEntityPickerDelegates.spellIcon,
        controller: vm.spellIconIDController,
        placeholder: 'SpellIconID',
      ),
    );
    final activeIconIDInput = FoxyFormItem(
      label: '激活图标',
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spellIcon,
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
      label: '法术学派掩码',
      child: FoxyFlagPicker(
        controller: vm.schoolMaskFlagController,
        flags: SpellFlags.spellSchoolMaskOptions,
        title: '法术学派掩码',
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
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spellCastTime,
        controller: vm.castingTimeIndexController,
        placeholder: 'CastingTimeIndex',
      ),
    );
    final durationIndexInput = FoxyFormItem(
      label: '持续时间',
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spellDuration,
        controller: vm.durationIndexController,
        placeholder: 'DurationIndex',
      ),
    );
    final rangeIndexInput = FoxyFormItem(
      label: '施法范围',
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spellRange,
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
      label: '公共冷却分类',
      child: FoxyNumberInput<int>(
        placeholder: 'StartRecoveryCategory',
        controller: vm.startRecoveryCategoryController,
      ),
    );
    final startRecoveryTimeInput = FoxyFormItem(
      label: '公共冷却时间',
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
      child: FoxyFlagPicker(
        controller: vm.targetCreatureTypeController,
        flags: SpellFlags.targetCreatureTypeMaskOptions,
        title: '目标生物类型',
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
      label: '资源显示',
      child: FoxyNumberInput<int>(
        placeholder: 'PowerDisplayID',
        controller: vm.powerDisplayIDController,
      ),
    );
    final powerTypeInput = FoxyFormItem(
      label: '资源类型',
      child: FoxyEnumPicker<int>(
        title: '资源类型',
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
      label: '基础消耗',
      child: FoxyNumberInput<int>(
        placeholder: 'ManaCost',
        controller: vm.manaCostController,
      ),
    );
    final manaCostPctInput = FoxyFormItem(
      label: '消耗百分比',
      child: FoxyNumberInput<int>(
        placeholder: 'ManaCostPct',
        controller: vm.manaCostPctController,
      ),
    );
    final manaCostPerLevelInput = FoxyFormItem(
      label: '每级消耗',
      child: FoxyNumberInput<int>(
        placeholder: 'ManaCostPerLevel',
        controller: vm.manaCostPerLevelController,
      ),
    );
    final manaPerSecondInput = FoxyFormItem(
      label: '每秒消耗',
      child: FoxyNumberInput<int>(
        placeholder: 'ManaPerSecond',
        controller: vm.manaPerSecondController,
      ),
    );
    final manaPerSecondPerLevelInput = FoxyFormItem(
      label: '每秒每级消耗',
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
      label: '触发标志',
      child: ShadTooltip(
        builder: (_) => const Text('按默认规则，玩家击杀能提供经验或荣誉的目标才会触发“击杀目标”。'),
        child: FoxyFlagPicker(
          controller: vm.procTypeMaskController,
          flags: SpellFlags.spellProcFlagsOptions,
          title: '触发标志',
          placeholder: 'ProcTypeMask',
        ),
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

    final basicRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: idInput),
          Expanded(child: nameInput),
          Expanded(child: subtextInput),
          const Expanded(child: SizedBox()),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: descriptionInput),
          Expanded(child: auraDescriptionInput),
          const Expanded(child: SizedBox()),
          const Expanded(child: SizedBox()),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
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
        spacing: FoxyTheme.spacingSm,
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
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: categoryInput),
          Expanded(child: schoolMaskInput),
          Expanded(child: mechanicInput),
          Expanded(child: defenseTypeInput),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: dispelTypeInput),
          Expanded(child: preventionTypeInput),
          Expanded(child: spellClassSetInput),
          const Expanded(child: SizedBox()),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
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
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: castingTimeIndexInput),
          Expanded(child: durationIndexInput),
          Expanded(child: rangeIndexInput),
          Expanded(child: spellDescriptionVariableIDInput),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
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
        spacing: FoxyTheme.spacingSm,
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
        spacing: FoxyTheme.spacingSm,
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
        spacing: FoxyTheme.spacingSm,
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
        spacing: FoxyTheme.spacingSm,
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
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: powerDisplayIDInput),
          Expanded(child: powerTypeInput),
          Expanded(child: runeCostIDInput),
          Expanded(child: manaCostInput),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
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
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: interruptFlagsInput),
          Expanded(child: auraInterruptFlagsInput),
          Expanded(child: channelInterruptFlagsInput),
          const Expanded(child: SizedBox()),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: attributesInput),
          Expanded(child: attributesExInput),
          Expanded(child: attributesExBInput),
          Expanded(child: attributesExCInput),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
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
        spacing: FoxyTheme.spacingSm,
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
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: equippedItemClassInput),
          Expanded(child: equippedItemSubclassInput),
          Expanded(child: equippedItemInvTypesInput),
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
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingLg,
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
            FoxyFormSection(title: '资源消耗', children: powerRows),
            FoxyFormSection(title: '标志位', children: attributeFlagRows),
            FoxyFormSection(title: '触发', children: procRows),
            SpellEffectSectionView(
              viewModel: viewModel,
              title: '效果 0',
              index: 0,
            ),
            SpellEffectSectionView(
              viewModel: viewModel,
              title: '效果 1',
              index: 1,
            ),
            SpellEffectSectionView(
              viewModel: viewModel,
              title: '效果 2',
              index: 2,
            ),
            SpellReagentSectionView(viewModel: viewModel),
          ],
        ),
      ),
    );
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
