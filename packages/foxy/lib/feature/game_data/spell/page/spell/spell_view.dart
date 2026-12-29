import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_effect_section_view.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_reagent_section_view.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class SpellView extends StatelessWidget {
  final SpellDetailViewModel viewModel;

  const SpellView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final vm = viewModel;

    final idInput = FoxyFormItem(
      label: context.t.modules.spell.fields.id,
      child: FoxyNumberInput<int>(
        controller: vm.idController,
        placeholder: 'ID',
      ),
    );

    // === Basic text (main form shows zhCN; globe button edits 16 languages) ===
    final nameInput = FoxyFormItem(
      label: context.t.modules.spell.fields.nameLangZhCN,
      child: SignalBuilder(
        builder: (_) {
          final entry = vm.persistedKey.value;
          return FoxyLocalePicker(
            entry: entry,
            controller: vm.nameLangZhCNController,
            title: context.t.modules.spell.titles.spellNameTranslations,
            placeholder: 'Name_lang_zhCN',
            delegate: SpellLocalePickerDelegates.dbcSpellName,
            onSaved: vm.applyNameLocales,
          );
        },
      ),
    );
    final subtextInput = FoxyFormItem(
      label: context.t.modules.spell.fields.nameSubtextLangZhCN,
      child: SignalBuilder(
        builder: (_) {
          final entry = vm.persistedKey.value;
          return FoxyLocalePicker(
            entry: entry,
            controller: vm.nameSubtextLangZhCNController,
            title: context.t.modules.spell.titles.spellSubtitleTranslations,
            placeholder: 'NameSubtext_lang_zhCN',
            delegate: SpellLocalePickerDelegates.dbcSpellNameSubtext,
            onSaved: vm.applyNameSubtextLocales,
          );
        },
      ),
    );
    final descriptionInput = FoxyFormItem(
      label: context.t.modules.spell.fields.descriptionLangZhCN,
      child: SignalBuilder(
        builder: (_) {
          final entry = vm.persistedKey.value;
          return FoxyLocalePicker(
            entry: entry,
            controller: vm.descriptionLangZhCNController,
            title: context.t.modules.spell.titles.spellDescriptionTranslations,
            placeholder: 'Description_lang_zhCN',
            delegate: SpellLocalePickerDelegates.dbcSpellDescription,
            onSaved: vm.applyDescriptionLocales,
          );
        },
      ),
    );
    final auraDescriptionInput = FoxyFormItem(
      label: context.t.modules.spell.fields.auraDescriptionLangZhCN,
      child: SignalBuilder(
        builder: (_) {
          final entry = vm.persistedKey.value;
          return FoxyLocalePicker(
            entry: entry,
            controller: vm.auraDescriptionLangZhCNController,
            title: context.t.modules.spell.titles.haloDescriptionLocalize,
            placeholder: 'AuraDescription_lang_zhCN',
            delegate: SpellLocalePickerDelegates.dbcSpellAuraDescription,
            onSaved: vm.applyAuraDescriptionLocales,
          );
        },
      ),
    );
    final nameLangFlagsInput = FoxyFormItem(
      label: context.t.modules.spell.fields.namelangFlags,
      child: FoxyNumberInput<int>(
        controller: vm.nameLangFlagsController,
        placeholder: 'Name_lang_Flags',
      ),
    );
    final nameSubtextLangFlagsInput = FoxyFormItem(
      label: context.t.modules.spell.fields.nameSubtextlangFlags,
      child: FoxyNumberInput<int>(
        controller: vm.nameSubtextLangFlagsController,
        placeholder: 'NameSubtext_lang_Flags',
      ),
    );
    final descriptionLangFlagsInput = FoxyFormItem(
      label: context.t.modules.spell.fields.descriptionlangFlags,
      child: FoxyNumberInput<int>(
        controller: vm.descriptionLangFlagsController,
        placeholder: 'Description_lang_Flags',
      ),
    );
    final auraDescriptionLangFlagsInput = FoxyFormItem(
      label: context.t.modules.spell.fields.auraDescriptionlangFlags,
      child: FoxyNumberInput<int>(
        controller: vm.auraDescriptionLangFlagsController,
        placeholder: 'AuraDescription_lang_Flags',
      ),
    );

    // === Icon/visual ===
    final spellIconIDInput = FoxyFormItem(
      label: context.t.modules.spell.fields.spellIconID,
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spellIcon,
        controller: vm.spellIconIDController,
        placeholder: 'SpellIconID',
      ),
    );
    final activeIconIDInput = FoxyFormItem(
      label: context.t.modules.spell.fields.activeIconID,
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spellIcon,
        controller: vm.activeIconIDController,
        placeholder: 'ActiveIconID',
      ),
    );
    final spellVisualID0Input = FoxyFormItem(
      label: context.t.modules.spell.fields.spellVisualID0,
      child: FoxyNumberInput<int>(
        placeholder: 'SpellVisualID0',
        controller: vm.spellVisualID0Controller,
      ),
    );
    final spellVisualID1Input = FoxyFormItem(
      label: context.t.modules.spell.fields.spellVisualID1,
      child: FoxyNumberInput<int>(
        placeholder: 'SpellVisualID1',
        controller: vm.spellVisualID1Controller,
      ),
    );

    // === Category/type ===
    final categoryInput = FoxyFormItem(
      label: context.t.modules.spell.fields.category,
      child: FoxyNumberInput<int>(
        placeholder: 'Category',
        controller: vm.categoryController,
      ),
    );
    final schoolMaskInput = FoxyFormItem(
      label: context.t.modules.spell.fields.schoolMask,
      child: FoxyFlagPicker(
        controller: vm.schoolMaskFlagController,
        flags: SpellFlags.spellSchoolMaskOptions,
        title: context.t.modules.spell.fields.schoolMask,
        placeholder: 'SchoolMask',
      ),
    );
    final mechanicInput = FoxyFormItem(
      label: context.t.modules.spell.fields.mechanic,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.spell.fields.mechanic,
        controller: vm.mechanicController,
        options: SpellEnums.spellMechanicOptions,
        placeholder: 'Mechanic',
      ),
    );
    final defenseTypeInput = FoxyFormItem(
      label: context.t.modules.spell.fields.defenseType,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.spell.fields.defenseType,
        controller: vm.defenseTypeController,
        options: SpellEnums.spellDmgClassOptions,
        placeholder: 'DefenseType',
      ),
    );
    final dispelTypeInput = FoxyFormItem(
      label: context.t.modules.spell.fields.dispelType,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.spell.fields.dispelType,
        controller: vm.dispelTypeController,
        options: SpellEnums.spellDispelTypeOptions,
        placeholder: 'DispelType',
      ),
    );
    final preventionTypeInput = FoxyFormItem(
      label: context.t.modules.spell.fields.preventionType,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.spell.fields.preventionType,
        controller: vm.preventionTypeController,
        options: SpellEnums.spellPreventionTypeOptions,
        placeholder: 'PreventionType',
      ),
    );

    // === Casting params ===
    final castingTimeIndexInput = FoxyFormItem(
      label: context.t.modules.spell.fields.castingTimeIndex,
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spellCastTime,
        controller: vm.castingTimeIndexController,
        placeholder: 'CastingTimeIndex',
      ),
    );
    final durationIndexInput = FoxyFormItem(
      label: context.t.modules.spell.fields.durationIndex,
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spellDuration,
        controller: vm.durationIndexController,
        placeholder: 'DurationIndex',
      ),
    );
    final rangeIndexInput = FoxyFormItem(
      label: context.t.modules.spell.fields.rangeIndex,
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spellRange,
        controller: vm.rangeIndexController,
        placeholder: 'RangeIndex',
      ),
    );
    final spellDescriptionVariableIDInput = FoxyFormItem(
      label: context.t.modules.spell.fields.descriptionVariablesID,
      child: FoxyNumberInput<int>(
        placeholder: 'DescriptionVariablesID',
        controller: vm.spellDescriptionVariableIDController,
      ),
    );

    // === Ranks ===
    final baseLevelInput = FoxyFormItem(
      label: context.t.modules.spell.fields.baseLevel,
      child: FoxyNumberInput<int>(
        placeholder: 'BaseLevel',
        controller: vm.baseLevelController,
      ),
    );
    final spellLevelInput = FoxyFormItem(
      label: context.t.modules.spell.fields.spellLevel,
      child: FoxyNumberInput<int>(
        placeholder: 'SpellLevel',
        controller: vm.spellLevelController,
      ),
    );
    final maxLevelInput = FoxyFormItem(
      label: context.t.modules.spell.fields.maxLevel,
      child: FoxyNumberInput<int>(
        placeholder: 'MaxLevel',
        controller: vm.maxLevelController,
      ),
    );
    final spellDifficultyIDInput = FoxyFormItem(
      label: context.t.modules.spell.fields.difficulty,
      child: FoxyNumberInput<int>(
        placeholder: 'Difficulty',
        controller: vm.spellDifficultyIDController,
      ),
    );

    // === Cooldown/recovery ===
    final startRecoveryCategoryInput = FoxyFormItem(
      label: context.t.modules.spell.fields.startRecoveryCategory,
      child: FoxyNumberInput<int>(
        placeholder: 'StartRecoveryCategory',
        controller: vm.startRecoveryCategoryController,
      ),
    );
    final startRecoveryTimeInput = FoxyFormItem(
      label: context.t.modules.spell.fields.startRecoveryTime,
      child: FoxyNumberInput<int>(
        placeholder: 'StartRecoveryTime',
        controller: vm.startRecoveryTimeController,
      ),
    );
    final recoveryTimeInput = FoxyFormItem(
      label: context.t.modules.spell.fields.recoveryTime,
      child: FoxyNumberInput<int>(
        placeholder: 'RecoveryTime',
        controller: vm.recoveryTimeController,
      ),
    );
    final categoryRecoveryTimeInput = FoxyFormItem(
      label: context.t.modules.spell.fields.categoryRecoveryTime,
      child: FoxyNumberInput<int>(
        placeholder: 'CategoryRecoveryTime',
        controller: vm.categoryRecoveryTimeController,
      ),
    );

    // === Targets ===
    final targetCreatureTypeInput = FoxyFormItem(
      label: context.t.modules.spell.fields.targetCreatureType,
      child: FoxyFlagPicker(
        controller: vm.targetCreatureTypeController,
        flags: SpellFlags.targetCreatureTypeMaskOptions,
        title: context.t.modules.spell.fields.targetCreatureType,
        placeholder: 'TargetCreatureType',
      ),
    );
    final targetsInput = FoxyFormItem(
      label: context.t.modules.spell.fields.targets,
      child: FoxyFlagPicker(
        controller: vm.targetsController,
        flags: SpellFlags.spellCastTargetFlagsOptions,
        title: context.t.modules.spell.fields.targets,
        placeholder: 'Targets',
      ),
    );
    final maxTargetsInput = FoxyFormItem(
      label: context.t.modules.spell.fields.maxTargets,
      child: FoxyNumberInput<int>(
        placeholder: 'MaxTargets',
        controller: vm.maxTargetsController,
      ),
    );
    final maxTargetLevelInput = FoxyFormItem(
      label: context.t.modules.spell.fields.maxTargetLevel,
      child: FoxyNumberInput<int>(
        placeholder: 'MaxTargetLevel',
        controller: vm.maxTargetLevelController,
      ),
    );

    // === States ===
    final casterAuraStateInput = FoxyFormItem(
      label: context.t.modules.spell.fields.casterAuraState,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.spell.fields.casterAuraState,
        controller: vm.casterAuraStateController,
        options: SpellEnums.auraStateTypeOptions,
        placeholder: 'CasterAuraState',
      ),
    );
    final targetAuraStateInput = FoxyFormItem(
      label: context.t.modules.spell.fields.targetAuraState,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.spell.fields.targetAuraState,
        controller: vm.targetAuraStateController,
        options: SpellEnums.auraStateTypeOptions,
        placeholder: 'TargetAuraState',
      ),
    );
    final spellMissileIDInput = FoxyFormItem(
      label: context.t.modules.spell.fields.spellMissileID,
      child: FoxyNumberInput<int>(
        placeholder: 'SpellMissileID',
        controller: vm.spellMissileIDController,
      ),
    );
    final speedInput = FoxyFormItem(
      label: context.t.modules.spell.fields.speed,
      child: FoxyNumberInput<double>(
        placeholder: 'Speed',
        controller: vm.speedController,
      ),
    );

    // === Requirements ===
    final requiredAreasIDInput = FoxyFormItem(
      label: context.t.modules.spell.fields.requiredAreasID,
      child: FoxyNumberInput<int>(
        controller: vm.requiredAreasIDController,
        placeholder: 'RequiredAreasID',
      ),
    );
    final requiresSpellFocusInput = FoxyFormItem(
      label: context.t.modules.spell.fields.requiresSpellFocus,
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spellFocusObject,
        placeholder: 'RequiresSpellFocus',
        controller: vm.requiresSpellFocusController,
      ),
    );
    final facingCasterFlagsInput = FoxyFormItem(
      label: context.t.modules.spell.fields.facingCasterFlags,
      child: FoxyFlagPicker(
        controller: vm.facingCasterFlagsController,
        flags: SpellFlags.spellFacingFlagsOptions,
        title: context.t.modules.spell.fields.facingCasterFlags,
        placeholder: 'FacingCasterFlags',
      ),
    );

    // === Power cost ===
    final powerDisplayIDInput = FoxyFormItem(
      label: context.t.modules.spell.fields.powerDisplayID,
      child: FoxyNumberInput<int>(
        placeholder: 'PowerDisplayID',
        controller: vm.powerDisplayIDController,
      ),
    );
    final powerTypeInput = FoxyFormItem(
      label: context.t.modules.spell.fields.powerType,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.spell.fields.powerType,
        controller: vm.powerTypeController,
        options: SpellEnums.spellPowerTypeOptions,
        placeholder: 'PowerType',
      ),
    );
    final runeCostIDInput = FoxyFormItem(
      label: context.t.modules.spell.fields.runeCostID,
      child: FoxyNumberInput<int>(
        placeholder: 'RuneCostID',
        controller: vm.runeCostIDController,
      ),
    );
    final manaCostInput = FoxyFormItem(
      label: context.t.modules.spell.fields.manaCost,
      child: FoxyNumberInput<int>(
        placeholder: 'ManaCost',
        controller: vm.manaCostController,
      ),
    );
    final manaCostPctInput = FoxyFormItem(
      label: context.t.modules.spell.fields.manaCostPct,
      child: FoxyNumberInput<int>(
        placeholder: 'ManaCostPct',
        controller: vm.manaCostPctController,
      ),
    );
    final manaCostPerLevelInput = FoxyFormItem(
      label: context.t.modules.spell.fields.manaCostPerLevel,
      child: FoxyNumberInput<int>(
        placeholder: 'ManaCostPerLevel',
        controller: vm.manaCostPerLevelController,
      ),
    );
    final manaPerSecondInput = FoxyFormItem(
      label: context.t.modules.spell.fields.manaPerSecond,
      child: FoxyNumberInput<int>(
        placeholder: 'ManaPerSecond',
        controller: vm.manaPerSecondController,
      ),
    );
    final manaPerSecondPerLevelInput = FoxyFormItem(
      label: context.t.modules.spell.fields.manaPerSecondPerLevel,
      child: FoxyNumberInput<int>(
        placeholder: 'ManaPerSecondPerLevel',
        controller: vm.manaPerSecondPerLevelController,
      ),
    );

    // === Flags (all attribute flags) ===
    final interruptFlagsInput = FoxyFormItem(
      label: context.t.modules.spell.fields.interruptFlags,
      child: FoxyFlagPicker(
        controller: vm.interruptFlagsController,
        flags: SpellFlags.spellInterruptFlagsOptions,
        title: context.t.modules.spell.fields.interruptFlags,
        placeholder: 'InterruptFlags',
      ),
    );
    final auraInterruptFlagsInput = FoxyFormItem(
      label: context.t.modules.spell.fields.auraInterruptFlags,
      child: FoxyFlagPicker(
        controller: vm.auraInterruptFlagsController,
        flags: SpellFlags.spellAuraInterruptFlagsOptions,
        title: context.t.modules.spell.fields.auraInterruptFlags,
        placeholder: 'AuraInterruptFlags',
      ),
    );
    final channelInterruptFlagsInput = FoxyFormItem(
      label: context.t.modules.spell.fields.channelInterruptFlags,
      child: FoxyFlagPicker(
        controller: vm.channelInterruptFlagsController,
        flags: SpellFlags.spellChannelInterruptFlagsOptions,
        title: context.t.modules.spell.fields.channelInterruptFlags,
        placeholder: 'ChannelInterruptFlags',
      ),
    );
    final attributesInput = FoxyFormItem(
      label: context.t.modules.spell.fields.attributes,
      child: FoxyFlagPicker(
        controller: vm.attributesController,
        flags: SpellFlags.spellAttr0Options,
        title: context.t.modules.spell.titles.value,
        placeholder: 'Attributes',
      ),
    );
    final attributesExInput = FoxyFormItem(
      label: context.t.modules.spell.fields.attributesEx,
      child: FoxyFlagPicker(
        controller: vm.attributesExController,
        flags: SpellFlags.spellAttr1Options,
        title: context.t.modules.spell.titles.attributesEx,
        placeholder: 'AttributesEx',
      ),
    );
    final attributesExBInput = FoxyFormItem(
      label: context.t.modules.spell.fields.attributesExB,
      child: FoxyFlagPicker(
        controller: vm.attributesExBController,
        flags: SpellFlags.spellAttr2Options,
        title: context.t.modules.spell.titles.attributesExB,
        placeholder: 'AttributesExB',
      ),
    );
    final attributesExCInput = FoxyFormItem(
      label: context.t.modules.spell.fields.attributesExC,
      child: FoxyFlagPicker(
        controller: vm.attributesExCController,
        flags: SpellFlags.spellAttr3Options,
        title: context.t.modules.spell.titles.attributesExC,
        placeholder: 'AttributesExC',
      ),
    );
    final attributesExDInput = FoxyFormItem(
      label: context.t.modules.spell.fields.attributesExD,
      child: FoxyFlagPicker(
        controller: vm.attributesExDController,
        flags: SpellFlags.spellAttr4Options,
        title: context.t.modules.spell.titles.attributesExD,
        placeholder: 'AttributesExD',
      ),
    );
    final attributesExEInput = FoxyFormItem(
      label: context.t.modules.spell.fields.attributesExE,
      child: FoxyFlagPicker(
        controller: vm.attributesExEController,
        flags: SpellFlags.spellAttr5Options,
        title: context.t.modules.spell.titles.attributesExE,
        placeholder: 'AttributesExE',
      ),
    );
    final attributesExFInput = FoxyFormItem(
      label: context.t.modules.spell.fields.attributesExF,
      child: FoxyFlagPicker(
        controller: vm.attributesExFController,
        flags: SpellFlags.spellAttr6Options,
        title: context.t.modules.spell.titles.attributesExF,
        placeholder: 'AttributesExF',
      ),
    );
    final attributesExGInput = FoxyFormItem(
      label: context.t.modules.spell.fields.attributesExG,
      child: FoxyFlagPicker(
        controller: vm.attributesExGController,
        flags: SpellFlags.spellAttr7Options,
        title: context.t.modules.spell.titles.attributesExG,
        placeholder: 'AttributesExG',
      ),
    );

    // === Procs ===
    final procTypeMaskInput = FoxyFormItem(
      label: context.t.modules.spell.fields.procTypeMask,
      child: FoxyFlagPicker(
        controller: vm.procTypeMaskController,
        flags: SpellFlags.spellProcFlagsOptions,
        title: context.t.modules.spell.fields.procTypeMask,
        placeholder: 'ProcTypeMask',
      ),
    );
    final procChanceInput = FoxyFormItem(
      label: context.t.modules.spell.fields.procChance,
      child: FoxyNumberInput<int>(
        placeholder: 'ProcChance',
        controller: vm.procChanceController,
      ),
    );
    final procChargesInput = FoxyFormItem(
      label: context.t.modules.spell.fields.procCharges,
      child: FoxyNumberInput<int>(
        placeholder: 'ProcCharges',
        controller: vm.procChargesController,
      ),
    );

    // === Spell-family mask ===
    final spellClassSetInput = FoxyFormItem(
      label: context.t.modules.spell.fields.spellClassSet,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.spell.fields.spellClassSet,
        controller: vm.spellClassSetController,
        options: SpellEnums.spellFamilyNameOptions,
        placeholder: 'SpellClassSet',
      ),
    );

    // Effect-area inputs have moved into the reactive _buildEffectSection
    // method

    // === Equip restrictions ===
    final equippedItemClassInput = FoxyFormItem(
      label: context.t.modules.spell.fields.equippedItemClass,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.spell.fields.equippedItemClass,
        controller: vm.equippedItemClassController,
        options: SpellEnums.spellItemClassOptions,
        placeholder: 'EquippedItemClass',
      ),
    );
    final equippedItemSubclassInput = FoxyFormItem(
      label: context.t.modules.spell.fields.subcaOfEquip,
      fieldKey: 'EquippedItemSubclass',
      child: ValueListenableBuilder(
        valueListenable: vm.equippedItemClassController.controller,
        builder: (context, itemClass, _) {
          final flags = SpellFlags.equippedItemSubclasses(itemClass ?? -1);
          final controller = vm.equippedItemSubclassController;
          final raw = controller.controller.text.trim();
          // Keep partial numeric input editable when the item class changes.
          if (flags.isEmpty || (raw.isNotEmpty && int.tryParse(raw) == null)) {
            return FoxyNumberInput<int>(
              controller: controller,
              placeholder: 'EquippedItemSubclass',
            );
          }
          return FoxyFlagPicker(
            controller: controller,
            flags: flags,
            title: context.t.modules.spell.titles.anyEquipmentSubclass,
            placeholder: 'EquippedItemSubclass',
          );
        },
      ),
    );
    final equippedItemInvTypesInput = FoxyFormItem(
      label: context.t.modules.spell.fields.equippedItemInvTypes,
      child: FoxyFlagPicker(
        controller: vm.equippedItemInvTypesController,
        flags: SpellFlags.inventoryTypeOptions,
        title: context.t.modules.spell.fields.equippedItemInvTypes,
        placeholder: 'EquippedItemInvTypes',
      ),
    );

    final basicRows = [
      FoxyFormRow.detail(children: [idInput, nameInput, subtextInput]),
      FoxyFormRow.detail(children: [descriptionInput, auraDescriptionInput]),
      FoxyFormRow.detail(
        children: [
          nameLangFlagsInput,
          nameSubtextLangFlagsInput,
          descriptionLangFlagsInput,
          auraDescriptionLangFlagsInput,
        ],
      ),
    ];

    final visualRows = [
      FoxyFormRow.detail(
        children: [
          spellIconIDInput,
          activeIconIDInput,
          spellVisualID0Input,
          spellVisualID1Input,
        ],
      ),
    ];

    final categoryRows = [
      FoxyFormRow.detail(
        children: [
          categoryInput,
          schoolMaskInput,
          mechanicInput,
          defenseTypeInput,
        ],
      ),
      FoxyFormRow.detail(
        children: [dispelTypeInput, preventionTypeInput, spellClassSetInput],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.spell.fields.spellClassMask0,
            child: FoxyFlagPicker(
              controller: vm.spellClassMask0Controller,
              flags: SpellFlags.spellClassMaskBits,
              title: context.t.modules.spell.fields.spellClassMask0,
              placeholder: 'SpellClassMask0',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.spell.fields.spellClassMask1,
            child: FoxyFlagPicker(
              controller: vm.spellClassMask1Controller,
              flags: SpellFlags.spellClassMaskBits,
              title: context.t.modules.spell.fields.spellClassMask1,
              placeholder: 'SpellClassMask1',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.spell.fields.spellClassMask2,
            child: FoxyFlagPicker(
              controller: vm.spellClassMask2Controller,
              flags: SpellFlags.spellClassMaskBits,
              title: context.t.modules.spell.fields.spellClassMask2,
              placeholder: 'SpellClassMask2',
            ),
          ),
        ],
      ),
    ];

    final castingRows = [
      FoxyFormRow.detail(
        children: [
          castingTimeIndexInput,
          durationIndexInput,
          rangeIndexInput,
          spellDescriptionVariableIDInput,
        ],
      ),
      FoxyFormRow.detail(
        children: [
          baseLevelInput,
          spellLevelInput,
          maxLevelInput,
          spellDifficultyIDInput,
        ],
      ),
    ];

    final recoveryRows = [
      FoxyFormRow.detail(
        children: [
          startRecoveryCategoryInput,
          startRecoveryTimeInput,
          recoveryTimeInput,
          categoryRecoveryTimeInput,
        ],
      ),
    ];

    final targetRows = [
      FoxyFormRow.detail(
        children: [
          targetCreatureTypeInput,
          targetsInput,
          maxTargetsInput,
          maxTargetLevelInput,
        ],
      ),
    ];

    final stateRows = [
      FoxyFormRow.detail(
        children: [
          casterAuraStateInput,
          targetAuraStateInput,
          spellMissileIDInput,
          speedInput,
        ],
      ),
    ];

    final requiredRows = [
      FoxyFormRow.detail(
        children: [
          requiredAreasIDInput,
          requiresSpellFocusInput,
          facingCasterFlagsInput,
        ],
      ),
    ];

    final powerRows = [
      FoxyFormRow.detail(
        children: [
          powerDisplayIDInput,
          powerTypeInput,
          runeCostIDInput,
          manaCostInput,
        ],
      ),
      FoxyFormRow.detail(
        children: [
          manaCostPctInput,
          manaCostPerLevelInput,
          manaPerSecondInput,
          manaPerSecondPerLevelInput,
        ],
      ),
    ];

    final attributeFlagRows = [
      FoxyFormRow.detail(
        children: [
          interruptFlagsInput,
          auraInterruptFlagsInput,
          channelInterruptFlagsInput,
        ],
      ),
      FoxyFormRow.detail(
        children: [
          attributesInput,
          attributesExInput,
          attributesExBInput,
          attributesExCInput,
        ],
      ),
      FoxyFormRow.detail(
        children: [
          attributesExDInput,
          attributesExEInput,
          attributesExFInput,
          attributesExGInput,
        ],
      ),
    ];

    final procRows = [
      FoxyFormRow.detail(
        children: [procTypeMaskInput, procChanceInput, procChargesInput],
      ),
    ];

    final equipRows = [
      FoxyFormRow.detail(
        children: [
          equippedItemClassInput,
          equippedItemSubclassInput,
          equippedItemInvTypesInput,
        ],
      ),
    ];

    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: viewModel.persist,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingLg,
          children: [
            FoxyFormSection(
              title: context.t.common.basicInfo,
              children: basicRows,
            ),
            FoxyFormSection(
              title: context.t.modules.spell.titles.iconVisual,
              children: visualRows,
            ),
            FoxyFormSection(
              title: context.t.modules.spell.titles.categoryType,
              children: categoryRows,
            ),
            FoxyFormSection(
              title: context.t.modules.spell.titles.castingAndCooldowns,
              children: [...castingRows, ...recoveryRows],
            ),
            FoxyFormSection(
              title: context.t.modules.spell.titles.targetsAndStatus,
              children: [...targetRows, ...stateRows],
            ),
            FoxyFormSection(
              title: context.t.modules.spell.titles.lawEnforcementNeeds,
              children: [...requiredRows, ...equipRows],
            ),
            FoxyFormSection(
              title: context.t.modules.spell.titles.resourceConsumption,
              children: powerRows,
            ),
            FoxyFormSection(
              title: context.t.modules.spell.titles.marker,
              children: attributeFlagRows,
            ),
            FoxyFormSection(
              title: context.t.modules.spell.titles.trigger,
              children: procRows,
            ),
            SpellEffectSectionView(
              viewModel: viewModel,
              title: context.t.modules.spell.titles.firstEffect,
              index: 0,
            ),
            SpellEffectSectionView(
              viewModel: viewModel,
              title: context.t.modules.spell.titles.secondEffect,
              index: 1,
            ),
            SpellEffectSectionView(
              viewModel: viewModel,
              title: context.t.modules.spell.titles.thirdEffect,
              index: 2,
            ),
            SpellReagentSectionView(viewModel: viewModel),
          ],
        ),
      ),
    );
  }
}
