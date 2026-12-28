import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/view_model/item_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

/// Combat, stat, spell, requirement, socket, and script sections of
/// [ItemTemplateView].
class ItemTemplateCombatSectionView extends StatelessWidget {
  final ItemTemplateDetailViewModel viewModel;

  const ItemTemplateCombatSectionView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    /// ==================== Card 4: Damage/armor ====================
    final delayInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.delay,
      child: FoxyNumberInput<int>(
        placeholder: 'delay',
        controller: viewModel.delayController,
      ),
    );
    final rangedModRangeInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.rangedModRange,
      child: FoxyNumberInput<double>(
        placeholder: 'RangedModRange',
        controller: viewModel.rangedModRangeController,
      ),
    );
    final armorDamageModifierInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.armorDamageModifier,
      child: FoxyNumberInput<double>(
        placeholder: 'ArmorDamageModifier',
        controller: viewModel.armorDamageModifierController,
      ),
    );
    final ammoTypeInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.ammoType,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.itemTemplate.fields.ammoType,
        controller: viewModel.ammoTypeController,
        options: ItemEnums.itemAmmoTypeOptions,
        placeholder: 'ammo_type',
      ),
    );
    final dmgType1Input = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.dmgType1,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.itemTemplate.fields.dmgType1,
        controller: viewModel.dmgType1Controller,
        options: CreatureEnums.damageSchoolOptions,
        placeholder: 'dmg_type1',
      ),
    );
    final dmgMin1Input = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.dmgmin1,
      child: FoxyNumberInput<double>(
        placeholder: 'dmg_min1',
        controller: viewModel.dmgMin1Controller,
      ),
    );
    final dmgMax1Input = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.dmgmax1,
      child: FoxyNumberInput<double>(
        placeholder: 'dmg_max1',
        controller: viewModel.dmgMax1Controller,
      ),
    );
    final dmgType2Input = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.dmgType2,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.itemTemplate.fields.dmgType2,
        controller: viewModel.dmgType2Controller,
        options: CreatureEnums.damageSchoolOptions,
        placeholder: 'dmg_type2',
      ),
    );
    final dmgMin2Input = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.dmgmin2,
      child: FoxyNumberInput<double>(
        placeholder: 'dmg_min2',
        controller: viewModel.dmgMin2Controller,
      ),
    );
    final dmgMax2Input = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.dmgmax2,
      child: FoxyNumberInput<double>(
        placeholder: 'dmg_max2',
        controller: viewModel.dmgMax2Controller,
      ),
    );
    final armorInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.armor,
      child: FoxyNumberInput<int>(
        placeholder: 'armor',
        controller: viewModel.armorController,
      ),
    );
    final blockInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.block,
      child: FoxyNumberInput<int>(
        placeholder: 'block',
        controller: viewModel.blockController,
      ),
    );

    final damageArmorRows = [
      FoxyFormRow.detail(children: [dmgType1Input, dmgMin1Input, dmgMax1Input]),
      FoxyFormRow.detail(children: [dmgType2Input, dmgMin2Input, dmgMax2Input]),
      FoxyFormRow.detail(
        children: [delayInput, ammoTypeInput, rangedModRangeInput],
      ),
      FoxyFormRow.detail(
        children: [armorInput, blockInput, armorDamageModifierInput],
      ),
    ];

    /// ==================== Card 5: Scaling ====================
    final scalingStatDistributionInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.scalingStatDistribution,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.scalingStatDistribution,
        controller: viewModel.scalingStatDistributionController,
        placeholder: 'ScalingStatDistribution',
      ),
    );
    final scalingStatValueInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.scalingStatValue,
      child: FoxyFlagPicker(
        controller: viewModel.scalingStatValueController,
        flags: ItemFlags.itemScalingStatValueOptions,
        title: context.t.modules.itemTemplate.fields.scalingStatValue,
        placeholder: 'ScalingStatValue',
      ),
    );

    final scalingRows = [
      FoxyFormRow.detail(
        children: [scalingStatDistributionInput, scalingStatValueInput],
      ),
    ];

    /// ==================== Card 7: Resistances ====================
    final holyResInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.holyres,
      child: FoxyNumberInput<int>(
        placeholder: 'holy_res',
        controller: viewModel.holyResController,
      ),
    );
    final fireResInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.fireres,
      child: FoxyNumberInput<int>(
        placeholder: 'fire_res',
        controller: viewModel.fireResController,
      ),
    );
    final natureResInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.natureres,
      child: FoxyNumberInput<int>(
        placeholder: 'nature_res',
        controller: viewModel.natureResController,
      ),
    );
    final shadowResInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.shadowres,
      child: FoxyNumberInput<int>(
        placeholder: 'shadow_res',
        controller: viewModel.shadowResController,
      ),
    );
    final frostResInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.frostres,
      child: FoxyNumberInput<int>(
        placeholder: 'frost_res',
        controller: viewModel.frostResController,
      ),
    );
    final arcaneResInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.arcaneres,
      child: FoxyNumberInput<int>(
        placeholder: 'arcane_res',
        controller: viewModel.arcaneResController,
      ),
    );

    final resistanceRows = [
      FoxyFormRow.detail(
        children: [holyResInput, fireResInput, natureResInput],
      ),
      FoxyFormRow.detail(
        children: [shadowResInput, frostResInput, arcaneResInput],
      ),
    ];

    /// ==================== Card 9: Requirements ====================
    final allowableClassInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.allowableClass,
      child: FoxyFlagPicker(
        controller: viewModel.allowableClassController,
        flags: ItemFlags.allowableClassOptions,
        title: context.t.modules.itemTemplate.fields.allowableClass,
        placeholder: 'AllowableClass',
      ),
    );
    final allowableRaceInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.allowableRace,
      child: FoxyFlagPicker(
        controller: viewModel.allowableRaceController,
        flags: ItemFlags.allowableRaceOptions,
        title: context.t.modules.itemTemplate.fields.allowableRace,
        placeholder: 'AllowableRace',
      ),
    );
    final itemLevelInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.itemLevel,
      child: FoxyNumberInput<int>(
        placeholder: 'ItemLevel',
        controller: viewModel.itemLevelController,
      ),
    );
    final requiredLevelInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.requiredLevel,
      child: FoxyNumberInput<int>(
        placeholder: 'RequiredLevel',
        controller: viewModel.requiredLevelController,
      ),
    );
    final requiredSkillInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.requiredSkill,
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.skillLine,
        placeholder: 'RequiredSkill',
        controller: viewModel.requiredSkillController,
      ),
    );
    final requiredSkillRankInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.requiredSkillRank,
      child: FoxyNumberInput<int>(
        placeholder: 'RequiredSkillRank',
        controller: viewModel.requiredSkillRankController,
      ),
    );
    final requiredSpellInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.requiredSpell,
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spell,
        controller: viewModel.requiredSpellController,
        placeholder: 'requiredspell',
      ),
    );
    final requiredHonorRankInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.requiredhonorrank,
      child: FoxyNumberInput<int>(
        placeholder: 'requiredhonorrank',
        controller: viewModel.requiredHonorRankController,
      ),
    );
    final requiredCityRankInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.requiredCityRank,
      child: FoxyNumberInput<int>(
        placeholder: 'RequiredCityRank',
        controller: viewModel.requiredCityRankController,
      ),
    );
    final requiredReputationFactionInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.requiredReputationFaction,
      child: FoxyEntityPicker(
        delegate: WorldEntityPickerDelegates.dbcFaction,
        placeholder: 'RequiredReputationFaction',
        controller: viewModel.requiredReputationFactionController,
      ),
    );
    final requiredReputationRankInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.requiredReputationRank,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.itemTemplate.fields.requiredReputationRank,
        options: ItemEnums.itemReputationRankOptions,
        placeholder: 'RequiredReputationRank',
        controller: viewModel.requiredReputationRankController,
      ),
    );
    final requiredDisenchantSkillInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.requiredDisenchantSkill,
      child: FoxyNumberInput<int>(
        placeholder: 'RequiredDisenchantSkill',
        controller: viewModel.requiredDisenchantSkillController,
      ),
    );
    final mapIdInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.mapId,
      child: FoxyEntityPicker(
        delegate: ReferenceEntityPickerDelegates.map,
        controller: viewModel.mapIdController,
        placeholder: 'Map',
      ),
    );
    final areaInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.area,
      child: FoxyEntityPicker(
        delegate: WorldEntityPickerDelegates.areaTable,
        controller: viewModel.areaController,
        placeholder: 'area',
      ),
    );
    final holidayIdInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.holidayId,
      child: FoxyEntityPicker(
        delegate: WorldEntityPickerDelegates.holiday,
        placeholder: 'HolidayId',
        controller: viewModel.holidayIdController,
      ),
    );
    final lockidInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.lockid,
      child: FoxyEntityPicker(
        delegate: ReferenceEntityPickerDelegates.lock,
        controller: viewModel.lockidController,
        placeholder: 'lockid',
      ),
    );

    final requirementRows = [
      FoxyFormRow.detail(
        children: [
          allowableClassInput,
          allowableRaceInput,
          itemLevelInput,
          requiredLevelInput,
        ],
      ),
      FoxyFormRow.detail(
        children: [
          requiredSkillInput,
          requiredSkillRankInput,
          requiredSpellInput,
          requiredHonorRankInput,
        ],
      ),
      FoxyFormRow.detail(
        children: [
          requiredCityRankInput,
          requiredReputationFactionInput,
          requiredReputationRankInput,
          requiredDisenchantSkillInput,
        ],
      ),
      FoxyFormRow.detail(
        children: [mapIdInput, areaInput, holidayIdInput, lockidInput],
      ),
    ];

    /// ============== Card 10: Sockets/gems ==============
    final gemPropertiesInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.gemProperties,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.gemProperty,
        placeholder: 'GemProperties',
        controller: viewModel.gemPropertiesController,
      ),
    );
    final socketBonusInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.socketBonus,
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spellItemEnchantment,
        placeholder: 'socketBonus',
        controller: viewModel.socketBonusController,
      ),
    );
    final socketColor1Input = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.socketColor1,
      child: FoxyFlagPicker(
        controller: viewModel.socketColor1Controller,
        flags: ItemFlags.itemSocketColorFlagOptions,
        title: context.t.modules.itemTemplate.fields.socketColor1,
        placeholder: 'socketColor_1',
      ),
    );
    final socketColor2Input = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.socketColor2,
      child: FoxyFlagPicker(
        controller: viewModel.socketColor2Controller,
        flags: ItemFlags.itemSocketColorFlagOptions,
        title: context.t.modules.itemTemplate.fields.socketColor2,
        placeholder: 'socketColor_2',
      ),
    );
    final socketColor3Input = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.socketColor3,
      child: FoxyFlagPicker(
        controller: viewModel.socketColor3Controller,
        flags: ItemFlags.itemSocketColorFlagOptions,
        title: context.t.modules.itemTemplate.fields.socketColor3,
        placeholder: 'socketColor_3',
      ),
    );
    final socketContent1Input = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.socketContent1,
      child: FoxyNumberInput<int>(
        placeholder: 'socketContent_1',
        controller: viewModel.socketContent1Controller,
      ),
    );
    final socketContent2Input = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.socketContent2,
      child: FoxyNumberInput<int>(
        placeholder: 'socketContent_2',
        controller: viewModel.socketContent2Controller,
      ),
    );
    final socketContent3Input = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.socketContent3,
      child: FoxyNumberInput<int>(
        placeholder: 'socketContent_3',
        controller: viewModel.socketContent3Controller,
      ),
    );

    final socketGemRows = [
      FoxyFormRow.detail(children: [gemPropertiesInput, socketBonusInput]),
      FoxyFormRow.detail(
        children: [socketColor1Input, socketColor2Input, socketColor3Input],
      ),
      FoxyFormRow.detail(
        children: [
          socketContent1Input,
          socketContent2Input,
          socketContent3Input,
        ],
      ),
    ];

    /// ============== Card 11: Other/scripts ==============
    final pageTextInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.pageText,
      child: FoxyEntityPicker(
        delegate: DialogueEntityPickerDelegates.pageText,
        controller: viewModel.pageTextController,
        placeholder: 'PageText',
      ),
    );
    final pageMaterialInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.pageMaterial,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.itemTemplate.fields.pageMaterial,
        controller: viewModel.pageMaterialController,
        options: ItemEnums.itemPageMaterialOptions,
        placeholder: 'PageMaterial',
      ),
    );
    final languageIdInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.languageId,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.itemTemplate.fields.languageId,
        controller: viewModel.languageIdController,
        options: GossipMenuOptionConstants.npcTextLanguages,
        placeholder: 'LanguageID',
      ),
    );
    final scriptNameInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.scriptName,
      child: FoxyStringInput(
        controller: viewModel.scriptNameController,
        placeholder: 'ScriptName',
      ),
    );
    final verifiedBuildInput = FoxyFormItem(
      label: context.t.modules.itemTemplate.fields.verifiedBuild,
      child: FoxyNumberInput<int>(
        placeholder: 'VerifiedBuild',
        controller: viewModel.verifiedBuildController,
      ),
    );

    final pageScriptRows = [
      FoxyFormRow.detail(
        children: [pageTextInput, pageMaterialInput, languageIdInput],
      ),
      FoxyFormRow.detail(children: [scriptNameInput, verifiedBuildInput]),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingLg,
      children: [
        FoxyFormSection(
          title: context.t.modules.itemTemplate.titles.hurtsAndArmor,
          children: damageArmorRows,
        ),
        FoxyFormSection(
          title: context.t.modules.itemTemplate.titles.propertiesAndScales,
          children: [
            ...scalingRows,
            _buildStatRow(
              context,
              firstNumber: 1,
              firstTypeController: viewModel.statType1Controller,
              firstValueController: viewModel.statValue1Controller,
              secondNumber: 2,
              secondTypeController: viewModel.statType2Controller,
              secondValueController: viewModel.statValue2Controller,
            ),
            _buildStatRow(
              context,
              firstNumber: 3,
              firstTypeController: viewModel.statType3Controller,
              firstValueController: viewModel.statValue3Controller,
              secondNumber: 4,
              secondTypeController: viewModel.statType4Controller,
              secondValueController: viewModel.statValue4Controller,
            ),
            _buildStatRow(
              context,
              firstNumber: 5,
              firstTypeController: viewModel.statType5Controller,
              firstValueController: viewModel.statValue5Controller,
              secondNumber: 6,
              secondTypeController: viewModel.statType6Controller,
              secondValueController: viewModel.statValue6Controller,
            ),
            _buildStatRow(
              context,
              firstNumber: 7,
              firstTypeController: viewModel.statType7Controller,
              firstValueController: viewModel.statValue7Controller,
              secondNumber: 8,
              secondTypeController: viewModel.statType8Controller,
              secondValueController: viewModel.statValue8Controller,
            ),
            _buildStatRow(
              context,
              firstNumber: 9,
              firstTypeController: viewModel.statType9Controller,
              firstValueController: viewModel.statValue9Controller,
              secondNumber: 10,
              secondTypeController: viewModel.statType10Controller,
              secondValueController: viewModel.statValue10Controller,
            ),
          ],
        ),
        FoxyFormSection(
          title: context.t.modules.itemTemplate.titles.resistances,
          children: resistanceRows,
        ),
        FoxyFormSection(
          title: context.t.modules.itemTemplate.titles.spell,
          children: [
            ..._buildSpellRows(
              context,
              number: 1,
              idController: viewModel.spellId1Controller,
              triggerController: viewModel.spellTrigger1Controller,
              chargesController: viewModel.spellCharges1Controller,
              ppmRateController: viewModel.spellPpmRate1Controller,
              cooldownController: viewModel.spellCooldown1Controller,
              categoryController: viewModel.spellCategory1Controller,
              categoryCooldownController:
                  viewModel.spellCategoryCooldown1Controller,
            ),
            ..._buildSpellRows(
              context,
              number: 2,
              idController: viewModel.spellId2Controller,
              triggerController: viewModel.spellTrigger2Controller,
              chargesController: viewModel.spellCharges2Controller,
              ppmRateController: viewModel.spellPpmRate2Controller,
              cooldownController: viewModel.spellCooldown2Controller,
              categoryController: viewModel.spellCategory2Controller,
              categoryCooldownController:
                  viewModel.spellCategoryCooldown2Controller,
            ),
            ..._buildSpellRows(
              context,
              number: 3,
              idController: viewModel.spellId3Controller,
              triggerController: viewModel.spellTrigger3Controller,
              chargesController: viewModel.spellCharges3Controller,
              ppmRateController: viewModel.spellPpmRate3Controller,
              cooldownController: viewModel.spellCooldown3Controller,
              categoryController: viewModel.spellCategory3Controller,
              categoryCooldownController:
                  viewModel.spellCategoryCooldown3Controller,
            ),
            ..._buildSpellRows(
              context,
              number: 4,
              idController: viewModel.spellId4Controller,
              triggerController: viewModel.spellTrigger4Controller,
              chargesController: viewModel.spellCharges4Controller,
              ppmRateController: viewModel.spellPpmRate4Controller,
              cooldownController: viewModel.spellCooldown4Controller,
              categoryController: viewModel.spellCategory4Controller,
              categoryCooldownController:
                  viewModel.spellCategoryCooldown4Controller,
            ),
            ..._buildSpellRows(
              context,
              number: 5,
              idController: viewModel.spellId5Controller,
              triggerController: viewModel.spellTrigger5Controller,
              chargesController: viewModel.spellCharges5Controller,
              ppmRateController: viewModel.spellPpmRate5Controller,
              cooldownController: viewModel.spellCooldown5Controller,
              categoryController: viewModel.spellCategory5Controller,
              categoryCooldownController:
                  viewModel.spellCategoryCooldown5Controller,
            ),
          ],
        ),
        FoxyFormSection(
          title: context.t.modules.itemTemplate.titles.needs,
          children: requirementRows,
        ),
        FoxyFormSection(
          title: context.t.modules.itemTemplate.titles.slotsAndGems,
          children: socketGemRows,
        ),
        FoxyFormSection(
          title: context.t.modules.itemTemplate.titles.booksAndScripts,
          children: pageScriptRows,
        ),
      ],
    );
  }

  List<Widget> _buildSpellRows(
    BuildContext context, {
    required int number,
    required IntFieldController idController,
    required EnumFieldController<int> triggerController,
    required IntFieldController chargesController,
    required DoubleFieldController ppmRateController,
    required IntFieldController cooldownController,
    required IntFieldController categoryController,
    required IntFieldController categoryCooldownController,
  }) {
    return [
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.itemTemplate.fields.spellNumber('$number'),
            child: FoxyEntityPicker(
              delegate: SpellEntityPickerDelegates.spell,
              controller: idController,
              placeholder: 'spellid_$number',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.itemTemplate.fields.trigger,
            fieldKey: 'spelltrigger_$number',
            child: ValueListenableBuilder(
              valueListenable: viewModel.spellId1Controller.controller,
              builder: (_, value, _) => FoxyEnumPicker<int>(
                title: context.t.modules.itemTemplate.titles.magicTriggerType(
                  '$number',
                ),
                controller: triggerController,
                options: ItemEnums.spellTriggers(
                  learning: ItemEnums.learningSpellIds.contains(
                    int.tryParse(value.text.trim()),
                  ),
                  secondSlot: number == 2,
                ),
                placeholder: 'spelltrigger_$number',
              ),
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.itemTemplate.fields.charges,
            child: FoxyNumberInput<int>(
              placeholder: 'spellcharges_$number',
              controller: chargesController,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.itemTemplate.fields.ppmRate,
            child: FoxyNumberInput<double>(
              placeholder: 'spellppmRate_$number',
              controller: ppmRateController,
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.itemTemplate.fields.cooldown,
            child: FoxyNumberInput<int>(
              placeholder: 'spellcooldown_$number',
              controller: cooldownController,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.itemTemplate.fields.category,
            child: FoxyNumberInput<int>(
              placeholder: 'spellcategory_$number',
              controller: categoryController,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.itemTemplate.fields.categoryCooldown,
            child: FoxyNumberInput<int>(
              placeholder: 'spellcategorycooldown_$number',
              controller: categoryCooldownController,
            ),
          ),
        ],
      ),
    ];
  }

  Widget _buildStatRow(
    BuildContext context, {
    required int firstNumber,
    required EnumFieldController<int> firstTypeController,
    required IntFieldController firstValueController,
    required int secondNumber,
    required EnumFieldController<int> secondTypeController,
    required IntFieldController secondValueController,
  }) {
    return FoxyFormRow.detail(
      children: [
        FoxyFormItem(
          label: context.t.modules.itemTemplate.fields.firstType(
            '$firstNumber',
          ),
          child: FoxyEnumPicker<int>(
            title: context.t.modules.itemTemplate.titles.propertiesType(
              '$firstNumber',
            ),
            controller: firstTypeController,
            options: ItemEnums.itemStatTypeOptions,
            placeholder: 'stat_type$firstNumber',
          ),
        ),
        FoxyFormItem(
          label: context.t.modules.itemTemplate.fields.firstValue(
            '$firstNumber',
          ),
          child: FoxyNumberInput<int>(
            placeholder: 'stat_value$firstNumber',
            controller: firstValueController,
          ),
        ),
        FoxyFormItem(
          label: context.t.modules.itemTemplate.fields.secondType(
            '$secondNumber',
          ),
          child: FoxyEnumPicker<int>(
            title: context.t.modules.itemTemplate.titles.propertiesType2(
              '$secondNumber',
            ),
            controller: secondTypeController,
            options: ItemEnums.itemStatTypeOptions,
            placeholder: 'stat_type$secondNumber',
          ),
        ),
        FoxyFormItem(
          label: context.t.modules.itemTemplate.fields.secondValue(
            '$secondNumber',
          ),
          child: FoxyNumberInput<int>(
            placeholder: 'stat_value$secondNumber',
            controller: secondValueController,
          ),
        ),
      ],
    );
  }
}
