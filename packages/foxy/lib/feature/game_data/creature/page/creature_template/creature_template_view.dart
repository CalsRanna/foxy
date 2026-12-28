import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/loot/picker/loot_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

class CreatureTemplateView extends StatelessWidget {
  final CreatureTemplateDetailViewModel viewModel;

  const CreatureTemplateView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    /// Basic
    final entryInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.entry3,
      child: FoxyNumberInput<int>(
        controller: viewModel.entryController,
        placeholder: 'entry',
      ),
    );
    final nameInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.name,
      child: FoxyLocalePicker(
        entry: viewModel.persistedKey.value,
        controller: viewModel.nameController,
        delegate: CreatureLocalePickerDelegates.creatureTemplateName,
        placeholder: 'name',
        title: context.t.modules.creatureTemplate.fields.name,
      ),
    );
    final subNameInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.subName,
      child: FoxyLocalePicker(
        entry: viewModel.persistedKey.value,
        controller: viewModel.subNameController,
        delegate: CreatureLocalePickerDelegates.creatureTemplateTitle,
        placeholder: 'subname',
        title: context.t.modules.creatureTemplate.fields.subName,
      ),
    );
    final iconNameInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.iconName,
      child: FoxyStringInput(
        controller: viewModel.iconNameController,
        placeholder: 'IconName',
      ),
    );
    final minLevelInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.minLevel,
      child: FoxyNumberInput<int>(
        controller: viewModel.minLevelController,
        placeholder: 'minlevel',
      ),
    );
    final maxLevelInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.maxLevel,
      child: FoxyNumberInput<int>(
        controller: viewModel.maxLevelController,
        placeholder: 'maxlevel',
      ),
    );
    final unitClassInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.unitClass,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.creatureTemplate.fields.unitClass,
        controller: viewModel.unitClassController,
        options: CreatureEnums.unitClassOptions,
        placeholder: 'unit_class',
      ),
    );
    final rankInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.rank,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.creatureTemplate.fields.rank,
        controller: viewModel.rankController,
        options: CreatureEnums.rankOptions,
        placeholder: 'rank',
      ),
    );
    final racialLeaderInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.racialLeader,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.creatureTemplate.fields.racialLeader,
        controller: viewModel.racialLeaderController,
        options: CreatureEnums.booleanOptions,
        placeholder: 'RacialLeader',
      ),
    );
    final factionInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.faction,
      child: FoxyEntityPicker(
        delegate: WorldEntityPickerDelegates.dbcFactionTemplate,
        controller: viewModel.factionController,
        placeholder: 'faction',
      ),
    );
    final familyInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.family,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.creatureTemplate.fields.family,
        controller: viewModel.familyController,
        options: CreatureEnums.creatureFamilyOptions,
        placeholder: 'family',
      ),
    );
    final typeInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.type2,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.creatureTemplate.fields.type2,
        controller: viewModel.typeController,
        options: CreatureEnums.creatureTypeOptions,
        placeholder: 'type',
      ),
    );
    final regenerateHealthInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.regenHealth,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.creatureTemplate.fields.regenHealth,
        controller: viewModel.regenHealthController,
        options: CreatureEnums.booleanOptions,
        placeholder: 'RegenHealth',
      ),
    );
    final petSpellDataIdInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.petSpellDataId,
      child: FoxyEntityPicker(
        delegate: CreatureEntityPickerDelegates.creatureSpellData,
        controller: viewModel.petSpellDataIdController,
        placeholder: 'PetSpellDataId',
      ),
    );
    final vehicleIdInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.vehicleId,
      child: FoxyEntityPicker(
        delegate: ReferenceEntityPickerDelegates.vehicle,
        controller: viewModel.vehicleIdController,
        placeholder: 'VehicleId',
      ),
    );
    final gossipMenuIdInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.gossipMenuId,
      child: FoxyEntityPicker(
        delegate: DialogueEntityPickerDelegates.gossipMenu,
        controller: viewModel.gossipMenuIdController,
        placeholder: 'gossip_menu_id',
      ),
    );

    /// 1. Basic info
    final basicRows = [
      FoxyFormRow.detail(
        children: [entryInput, nameInput, subNameInput, iconNameInput],
      ),
      FoxyFormRow.detail(
        children: [minLevelInput, maxLevelInput, unitClassInput, rankInput],
      ),
      FoxyFormRow.detail(children: [gossipMenuIdInput]),
    ];

    /// Type/faction inputs
    final expInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.exp,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.creatureTemplate.fields.exp,
        controller: viewModel.expController,
        options: CreatureEnums.expansionOptions,
        placeholder: 'exp',
      ),
    );

    /// 2. Type & faction
    final typeRows = [
      FoxyFormRow.detail(
        children: [typeInput, familyInput, factionInput, racialLeaderInput],
      ),
      FoxyFormRow.detail(
        children: [expInput, petSpellDataIdInput, vehicleIdInput],
      ),
    ];

    /// Flag
    final npcFlagInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.npcFlag,
      child: FoxyFlagPicker(
        controller: viewModel.npcFlagController,
        flags: CreatureFlags.npcFlagOptions,
        title: context.t.modules.creatureTemplate.fields.npcFlag,
        placeholder: 'npcflag',
      ),
    );
    final typeFlagInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.typeFlags,
      child: FoxyFlagPicker(
        controller: viewModel.typeFlagsController,
        flags: CreatureFlags.creatureTypeFlagOptions,
        title: context.t.modules.creatureTemplate.fields.typeFlags,
        placeholder: 'type_flags',
      ),
    );
    final dynamicFlagInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.dynamicFlags,
      child: FoxyFlagPicker(
        controller: viewModel.dynamicFlagsController,
        flags: CreatureFlags.dynamicFlagOptions,
        title: context.t.modules.creatureTemplate.fields.dynamicFlags,
        placeholder: 'dynamicflags',
      ),
    );
    final extraFlagInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.flagsExtra,
      child: FoxyFlagPicker(
        controller: viewModel.flagsExtraController,
        flags: CreatureFlags.flagsExtraOptions,
        title: context.t.modules.creatureTemplate.titles.serviceendExtraMarker,
        placeholder: 'flags_extra',
      ),
    );
    final unitFlagInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.unitFlags,
      child: FoxyFlagPicker(
        controller: viewModel.unitFlagsController,
        flags: CreatureFlags.unitFlagOptions,
        title: context.t.modules.creatureTemplate.fields.unitFlags,
        placeholder: 'unit_flags',
      ),
    );
    final unitFlag2Input = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.unitFlags2,
      child: FoxyFlagPicker(
        controller: viewModel.unitFlags2Controller,
        flags: CreatureFlags.unitFlag2Options,
        title: context.t.modules.creatureTemplate.fields.unitFlags2,
        placeholder: 'unit_flags2',
      ),
    );

    /// Modifier
    final damageSchoolInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.damageSchool,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.creatureTemplate.fields.damageSchool,
        controller: viewModel.damageSchoolController,
        options: CreatureEnums.damageSchoolOptions,
        placeholder: 'dmgschool',
      ),
    );
    final damageModifierInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.damageModifier,
      child: FoxyNumberInput<double>(
        controller: viewModel.damageModifierController,
        placeholder: 'DamageModifier',
      ),
    );
    final armorModifierInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.armorModifier,
      child: FoxyNumberInput<double>(
        controller: viewModel.armorModifierController,
        placeholder: 'ArmorModifier',
      ),
    );
    final baseAttackTimeInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.baseAttackTime,
      child: FoxyNumberInput<int>(
        controller: viewModel.baseAttackTimeController,
        placeholder: 'BaseAttackTime',
      ),
    );
    final baseVarianceInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.baseVariance,
      child: FoxyNumberInput<double>(
        controller: viewModel.baseVarianceController,
        placeholder: 'BaseVariance',
      ),
    );
    final rangeAttackTimeInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.rangeAttackTime,
      child: FoxyNumberInput<int>(
        controller: viewModel.rangeAttackTimeController,
        placeholder: 'RangeAttackTime',
      ),
    );
    final rangeVarianceInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.rangeVariance,
      child: FoxyNumberInput<double>(
        controller: viewModel.rangeVarianceController,
        placeholder: 'RangeVariance',
      ),
    );
    final healthModifierInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.healthModifier,
      child: FoxyNumberInput<double>(
        controller: viewModel.healthModifierController,
        placeholder: 'HealthModifier',
      ),
    );
    final manaModifierInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.manaModifier,
      child: FoxyNumberInput<double>(
        controller: viewModel.manaModifierController,
        placeholder: 'ManaModifier',
      ),
    );
    final experienceModifierInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.experienceModifier,
      child: FoxyNumberInput<double>(
        controller: viewModel.experienceModifierController,
        placeholder: 'ExperienceModifier',
      ),
    );
    final speedWalkInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.speedWalk,
      child: FoxyNumberInput<double>(
        controller: viewModel.speedWalkController,
        placeholder: 'speed_walk',
      ),
    );
    final speedRunInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.speedRun,
      child: FoxyNumberInput<double>(
        controller: viewModel.speedRunController,
        placeholder: 'speed_run',
      ),
    );
    final speedSwimInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.speedSwim,
      child: FoxyNumberInput<double>(
        controller: viewModel.speedSwimController,
        placeholder: 'speed_swim',
      ),
    );
    final speedFlightInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.speedFlight,
      child: FoxyNumberInput<double>(
        controller: viewModel.speedFlightController,
        placeholder: 'speed_flight',
      ),
    );

    /// 4. Combat stats (11 fields)
    final combatRows = [
      FoxyFormRow.detail(
        children: [
          healthModifierInput,
          manaModifierInput,
          armorModifierInput,
          experienceModifierInput,
        ],
      ),
      FoxyFormRow.detail(
        children: [
          damageSchoolInput,
          damageModifierInput,
          baseAttackTimeInput,
          baseVarianceInput,
        ],
      ),
      FoxyFormRow.detail(
        children: [
          rangeAttackTimeInput,
          rangeVarianceInput,
          regenerateHealthInput,
        ],
      ),
    ];

    /// Loot
    final minGoldInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.minGold,
      child: FoxyNumberInput<int>(
        controller: viewModel.minGoldController,
        placeholder: 'mingold',
      ),
    );
    final maxGoldInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.maxGold,
      child: FoxyNumberInput<int>(
        controller: viewModel.maxGoldController,
        placeholder: 'maxgold',
      ),
    );
    final lootInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.lootId,
      child: FoxyEntityPicker(
        delegate: LootEntityPickerDelegates.creatureLoot,
        controller: viewModel.lootIdController,
        placeholder: 'lootid',
      ),
    );
    final pickpocketLootInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.pickpocketLoot,
      child: FoxyEntityPicker(
        delegate: LootEntityPickerDelegates.pickpocketLoot,
        controller: viewModel.pickpocketLootController,
        placeholder: 'pickpocketloot',
      ),
    );
    final skinLootInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.skinLoot,
      child: FoxyEntityPicker(
        delegate: LootEntityPickerDelegates.skinningLoot,
        controller: viewModel.skinLootController,
        placeholder: 'skinloot',
      ),
    );

    /// Movement-stat inputs
    final movementIdInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.movementId,
      child: FoxyEntityPicker(
        delegate: CreatureEntityPickerDelegates.creatureMovementInfo,
        controller: viewModel.movementIdController,
        placeholder: 'movementId',
      ),
    );
    final movementTypeInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.movementType,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.creatureTemplate.fields.movementType,
        controller: viewModel.movementTypeController,
        options: CreatureEnums.movementTypeOptions,
        placeholder: 'MovementType',
      ),
    );
    final hoverHeightInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.hoverHeight,
      child: FoxyNumberInput<double>(
        controller: viewModel.hoverHeightController,
        placeholder: 'HoverHeight',
      ),
    );
    final detectionRangeInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.detectionRange,
      child: FoxyNumberInput<double>(
        controller: viewModel.detectionRangeController,
        placeholder: 'detection_range',
      ),
    );

    /// 5. Movement
    final movementRows = [
      FoxyFormRow.detail(
        children: [
          movementIdInput,
          movementTypeInput,
          speedWalkInput,
          speedRunInput,
        ],
      ),
      FoxyFormRow.detail(
        children: [
          speedSwimInput,
          speedFlightInput,
          detectionRangeInput,
          hoverHeightInput,
        ],
      ),
    ];

    /// Immunity inputs
    final creatureImmunitiesIdInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.creatureImmunitiesId,
      child: FoxyEntityPicker(
        delegate: CreatureEntityPickerDelegates.creatureImmunity,
        controller: viewModel.creatureImmunitiesIdController,
        placeholder: 'CreatureImmunitiesId',
      ),
    );

    /// 6. Flags & immunities
    final flagImmuneRows = [
      FoxyFormRow.detail(
        children: [npcFlagInput, unitFlagInput, unitFlag2Input, typeFlagInput],
      ),
      FoxyFormRow.detail(
        children: [dynamicFlagInput, extraFlagInput, creatureImmunitiesIdInput],
      ),
    ];

    /// Difficulty/script inputs
    final killCredit1Input = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.killCredit1,
      child: FoxyEntityPicker(
        delegate: CreatureEntityPickerDelegates.creatureTemplate,
        controller: viewModel.killCredit1Controller,
        placeholder: 'KillCredit1',
      ),
    );
    final killCredit2input = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.killCredit2,
      child: FoxyEntityPicker(
        delegate: CreatureEntityPickerDelegates.creatureTemplate,
        controller: viewModel.killCredit2Controller,
        placeholder: 'KillCredit2',
      ),
    );
    final difficultyEntry1Input = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.difficultyEntry1,
      child: FoxyEntityPicker(
        delegate: CreatureEntityPickerDelegates.creatureTemplate,
        controller: viewModel.difficultyEntry1Controller,
        placeholder: 'difficulty_entry_1',
      ),
    );
    final difficultyEntry2Input = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.difficultyEntry2,
      child: FoxyEntityPicker(
        delegate: CreatureEntityPickerDelegates.creatureTemplate,
        controller: viewModel.difficultyEntry2Controller,
        placeholder: 'difficulty_entry_2',
      ),
    );
    final difficultyEntry3Input = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.difficultyEntry3,
      child: FoxyEntityPicker(
        delegate: CreatureEntityPickerDelegates.creatureTemplate,
        controller: viewModel.difficultyEntry3Controller,
        placeholder: 'difficulty_entry_3',
      ),
    );
    final aiNameInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.aiName,
      child: FoxyStringInput(
        controller: viewModel.aiNameController,
        placeholder: 'AIName',
      ),
    );
    final scriptNameInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.scriptName,
      child: FoxyStringInput(
        controller: viewModel.scriptNameController,
        placeholder: 'ScriptName',
      ),
    );
    final verifiedBuildInput = FoxyFormItem(
      label: context.t.modules.creatureTemplate.fields.verifiedBuild2,
      child: FoxyNumberInput<int>(
        controller: viewModel.verifiedBuildController,
        placeholder: 'VerifiedBuild',
      ),
    );

    /// 7. Loot
    final lootRows = [
      FoxyFormRow.detail(children: [minGoldInput, maxGoldInput]),
      FoxyFormRow.detail(
        children: [lootInput, pickpocketLootInput, skinLootInput],
      ),
    ];

    /// 8. Difficulty & scripts
    final difficultyScriptRows = [
      FoxyFormRow.detail(children: [killCredit1Input, killCredit2input]),
      FoxyFormRow.detail(
        children: [
          difficultyEntry1Input,
          difficultyEntry2Input,
          difficultyEntry3Input,
        ],
      ),
      FoxyFormRow.detail(
        children: [aiNameInput, scriptNameInput, verifiedBuildInput],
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
              title: context.t.modules.creatureTemplate.titles.typeAndCamp,
              children: typeRows,
            ),
            FoxyFormSection(
              title: context.t.modules.creatureTemplate.titles.combatProperties,
              children: combatRows,
            ),
            FoxyFormSection(
              title: context.t.modules.creatureTemplate.titles.moveProperties,
              children: movementRows,
            ),
            FoxyFormSection(
              title: context
                  .t
                  .modules
                  .creatureTemplate
                  .titles
                  .markingAndImmunization,
              children: flagImmuneRows,
            ),
            FoxyFormSection(
              title: context.t.modules.creatureTemplate.titles.drop,
              children: lootRows,
            ),
            FoxyFormSection(
              title: context
                  .t
                  .modules
                  .creatureTemplate
                  .titles
                  .difficultyAndScripts,
              children: difficultyScriptRows,
            ),
          ],
        ),
      ),
    );
  }
}
