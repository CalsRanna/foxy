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
      label: '攻击间隔(ms)',
      child: FoxyNumberInput<int>(
        placeholder: 'delay',
        controller: viewModel.delayController,
      ),
    );
    final rangedModRangeInput = FoxyFormItem(
      label: '远程射程修正',
      child: FoxyNumberInput<double>(
        placeholder: 'RangedModRange',
        controller: viewModel.rangedModRangeController,
      ),
    );
    final armorDamageModifierInput = FoxyFormItem(
      label: '额外护甲',
      child: FoxyNumberInput<double>(
        placeholder: 'ArmorDamageModifier',
        controller: viewModel.armorDamageModifierController,
      ),
    );
    final ammoTypeInput = FoxyFormItem(
      label: '弹药类型',
      child: FoxyEnumPicker<int>(
        title: '弹药类型',
        controller: viewModel.ammoTypeController,
        options: ItemEnums.itemAmmoTypeOptions,
        placeholder: 'ammo_type',
      ),
    );
    final dmgType1Input = FoxyFormItem(
      label: '伤害类型 1',
      child: FoxyEnumPicker<int>(
        title: '伤害类型 1',
        controller: viewModel.dmgType1Controller,
        options: CreatureEnums.damageSchoolOptions,
        placeholder: 'dmg_type1',
      ),
    );
    final dmgMin1Input = FoxyFormItem(
      label: '最小伤害 1',
      child: FoxyNumberInput<double>(
        placeholder: 'dmg_min1',
        controller: viewModel.dmgMin1Controller,
      ),
    );
    final dmgMax1Input = FoxyFormItem(
      label: '最大伤害 1',
      child: FoxyNumberInput<double>(
        placeholder: 'dmg_max1',
        controller: viewModel.dmgMax1Controller,
      ),
    );
    final dmgType2Input = FoxyFormItem(
      label: '伤害类型 2',
      child: FoxyEnumPicker<int>(
        title: '伤害类型 2',
        controller: viewModel.dmgType2Controller,
        options: CreatureEnums.damageSchoolOptions,
        placeholder: 'dmg_type2',
      ),
    );
    final dmgMin2Input = FoxyFormItem(
      label: '最小伤害 2',
      child: FoxyNumberInput<double>(
        placeholder: 'dmg_min2',
        controller: viewModel.dmgMin2Controller,
      ),
    );
    final dmgMax2Input = FoxyFormItem(
      label: '最大伤害 2',
      child: FoxyNumberInput<double>(
        placeholder: 'dmg_max2',
        controller: viewModel.dmgMax2Controller,
      ),
    );
    final armorInput = FoxyFormItem(
      label: '护甲',
      child: FoxyNumberInput<int>(
        placeholder: 'armor',
        controller: viewModel.armorController,
      ),
    );
    final blockInput = FoxyFormItem(
      label: '格挡',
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
      label: '装备属性分配',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.scalingStatDistribution,
        controller: viewModel.scalingStatDistributionController,
        placeholder: 'ScalingStatDistribution',
      ),
    );
    final scalingStatValueInput = FoxyFormItem(
      label: '缩放标志',
      child: FoxyFlagPicker(
        controller: viewModel.scalingStatValueController,
        flags: ItemFlags.itemScalingStatValueOptions,
        title: '缩放标志',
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
      label: '神圣抗性',
      child: FoxyNumberInput<int>(
        placeholder: 'holy_res',
        controller: viewModel.holyResController,
      ),
    );
    final fireResInput = FoxyFormItem(
      label: '火焰抗性',
      child: FoxyNumberInput<int>(
        placeholder: 'fire_res',
        controller: viewModel.fireResController,
      ),
    );
    final natureResInput = FoxyFormItem(
      label: '自然抗性',
      child: FoxyNumberInput<int>(
        placeholder: 'nature_res',
        controller: viewModel.natureResController,
      ),
    );
    final shadowResInput = FoxyFormItem(
      label: '暗影抗性',
      child: FoxyNumberInput<int>(
        placeholder: 'shadow_res',
        controller: viewModel.shadowResController,
      ),
    );
    final frostResInput = FoxyFormItem(
      label: '冰霜抗性',
      child: FoxyNumberInput<int>(
        placeholder: 'frost_res',
        controller: viewModel.frostResController,
      ),
    );
    final arcaneResInput = FoxyFormItem(
      label: '奥术抗性',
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
      label: '允许职业',
      child: FoxyFlagPicker(
        controller: viewModel.allowableClassController,
        flags: ItemFlags.allowableClassOptions,
        title: '允许职业',
        placeholder: 'AllowableClass',
      ),
    );
    final allowableRaceInput = FoxyFormItem(
      label: '允许种族',
      child: FoxyFlagPicker(
        controller: viewModel.allowableRaceController,
        flags: ItemFlags.allowableRaceOptions,
        title: '允许种族',
        placeholder: 'AllowableRace',
      ),
    );
    final itemLevelInput = FoxyFormItem(
      label: '物品等级',
      child: FoxyNumberInput<int>(
        placeholder: 'ItemLevel',
        controller: viewModel.itemLevelController,
      ),
    );
    final requiredLevelInput = FoxyFormItem(
      label: '需求等级',
      child: FoxyNumberInput<int>(
        placeholder: 'RequiredLevel',
        controller: viewModel.requiredLevelController,
      ),
    );
    final requiredSkillInput = FoxyFormItem(
      label: '需求技能',
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.skillLine,
        placeholder: 'RequiredSkill',
        controller: viewModel.requiredSkillController,
      ),
    );
    final requiredSkillRankInput = FoxyFormItem(
      label: '技能等级',
      child: FoxyNumberInput<int>(
        placeholder: 'RequiredSkillRank',
        controller: viewModel.requiredSkillRankController,
      ),
    );
    final requiredSpellInput = FoxyFormItem(
      label: '需求法术',
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spell,
        controller: viewModel.requiredSpellController,
        placeholder: 'requiredspell',
      ),
    );
    final requiredHonorRankInput = FoxyFormItem(
      label: '荣誉等级',
      child: FoxyNumberInput<int>(
        placeholder: 'requiredhonorrank',
        controller: viewModel.requiredHonorRankController,
      ),
    );
    final requiredCityRankInput = FoxyFormItem(
      label: '城市等级',
      child: FoxyNumberInput<int>(
        placeholder: 'RequiredCityRank',
        controller: viewModel.requiredCityRankController,
      ),
    );
    final requiredReputationFactionInput = FoxyFormItem(
      label: '声望阵营',
      child: FoxyEntityPicker(
        delegate: WorldEntityPickerDelegates.dbcFaction,
        placeholder: 'RequiredReputationFaction',
        controller: viewModel.requiredReputationFactionController,
      ),
    );
    final requiredReputationRankInput = FoxyFormItem(
      label: '声望等级',
      child: FoxyEnumPicker<int>(
        title: '声望等级',
        options: ItemEnums.itemReputationRankOptions,
        placeholder: 'RequiredReputationRank',
        controller: viewModel.requiredReputationRankController,
      ),
    );
    final requiredDisenchantSkillInput = FoxyFormItem(
      label: '分解附魔等级',
      child: FoxyNumberInput<int>(
        placeholder: 'RequiredDisenchantSkill',
        controller: viewModel.requiredDisenchantSkillController,
      ),
    );
    final mapIdInput = FoxyFormItem(
      label: '地图',
      child: FoxyEntityPicker(
        delegate: ReferenceEntityPickerDelegates.map,
        controller: viewModel.mapIdController,
        placeholder: 'Map',
      ),
    );
    final areaInput = FoxyFormItem(
      label: '区域',
      child: FoxyEntityPicker(
        delegate: WorldEntityPickerDelegates.areaTable,
        controller: viewModel.areaController,
        placeholder: 'area',
      ),
    );
    final holidayIdInput = FoxyFormItem(
      label: '节日ID',
      child: FoxyEntityPicker(
        delegate: WorldEntityPickerDelegates.holiday,
        placeholder: 'HolidayId',
        controller: viewModel.holidayIdController,
      ),
    );
    final lockidInput = FoxyFormItem(
      label: '锁定ID',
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
      label: '宝石属性',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.gemProperty,
        placeholder: 'GemProperties',
        controller: viewModel.gemPropertiesController,
      ),
    );
    final socketBonusInput = FoxyFormItem(
      label: '插槽奖励',
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spellItemEnchantment,
        placeholder: 'socketBonus',
        controller: viewModel.socketBonusController,
      ),
    );
    final socketColor1Input = FoxyFormItem(
      label: '插槽颜色 1',
      child: FoxyFlagPicker(
        controller: viewModel.socketColor1Controller,
        flags: ItemFlags.itemSocketColorFlagOptions,
        title: '插槽颜色 1',
        placeholder: 'socketColor_1',
      ),
    );
    final socketColor2Input = FoxyFormItem(
      label: '插槽颜色 2',
      child: FoxyFlagPicker(
        controller: viewModel.socketColor2Controller,
        flags: ItemFlags.itemSocketColorFlagOptions,
        title: '插槽颜色 2',
        placeholder: 'socketColor_2',
      ),
    );
    final socketColor3Input = FoxyFormItem(
      label: '插槽颜色 3',
      child: FoxyFlagPicker(
        controller: viewModel.socketColor3Controller,
        flags: ItemFlags.itemSocketColorFlagOptions,
        title: '插槽颜色 3',
        placeholder: 'socketColor_3',
      ),
    );
    final socketContent1Input = FoxyFormItem(
      label: '插槽内容 1',
      child: FoxyNumberInput<int>(
        placeholder: 'socketContent_1',
        controller: viewModel.socketContent1Controller,
      ),
    );
    final socketContent2Input = FoxyFormItem(
      label: '插槽内容 2',
      child: FoxyNumberInput<int>(
        placeholder: 'socketContent_2',
        controller: viewModel.socketContent2Controller,
      ),
    );
    final socketContent3Input = FoxyFormItem(
      label: '插槽内容 3',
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
      label: '页面文本',
      child: FoxyEntityPicker(
        delegate: DialogueEntityPickerDelegates.pageText,
        controller: viewModel.pageTextController,
        placeholder: 'PageText',
      ),
    );
    final pageMaterialInput = FoxyFormItem(
      label: '页面材质',
      child: FoxyEnumPicker<int>(
        title: '页面材质',
        controller: viewModel.pageMaterialController,
        options: ItemEnums.itemPageMaterialOptions,
        placeholder: 'PageMaterial',
      ),
    );
    final languageIdInput = FoxyFormItem(
      label: '语言',
      child: FoxyEnumPicker<int>(
        title: '语言',
        controller: viewModel.languageIdController,
        options: GossipMenuOptionConstants.npcTextLanguages,
        placeholder: 'LanguageID',
      ),
    );
    final scriptNameInput = FoxyFormItem(
      label: '脚本',
      child: FoxyStringInput(
        controller: viewModel.scriptNameController,
        placeholder: 'ScriptName',
      ),
    );
    final verifiedBuildInput = FoxyFormItem(
      label: '验证版本',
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
        FoxyFormSection(title: '伤害与护甲', children: damageArmorRows),
        FoxyFormSection(
          title: '属性与缩放',
          children: [
            ...scalingRows,
            _buildStatRow(
              firstNumber: 1,
              firstTypeController: viewModel.statType1Controller,
              firstValueController: viewModel.statValue1Controller,
              secondNumber: 2,
              secondTypeController: viewModel.statType2Controller,
              secondValueController: viewModel.statValue2Controller,
            ),
            _buildStatRow(
              firstNumber: 3,
              firstTypeController: viewModel.statType3Controller,
              firstValueController: viewModel.statValue3Controller,
              secondNumber: 4,
              secondTypeController: viewModel.statType4Controller,
              secondValueController: viewModel.statValue4Controller,
            ),
            _buildStatRow(
              firstNumber: 5,
              firstTypeController: viewModel.statType5Controller,
              firstValueController: viewModel.statValue5Controller,
              secondNumber: 6,
              secondTypeController: viewModel.statType6Controller,
              secondValueController: viewModel.statValue6Controller,
            ),
            _buildStatRow(
              firstNumber: 7,
              firstTypeController: viewModel.statType7Controller,
              firstValueController: viewModel.statValue7Controller,
              secondNumber: 8,
              secondTypeController: viewModel.statType8Controller,
              secondValueController: viewModel.statValue8Controller,
            ),
            _buildStatRow(
              firstNumber: 9,
              firstTypeController: viewModel.statType9Controller,
              firstValueController: viewModel.statValue9Controller,
              secondNumber: 10,
              secondTypeController: viewModel.statType10Controller,
              secondValueController: viewModel.statValue10Controller,
            ),
          ],
        ),
        FoxyFormSection(title: '抗性', children: resistanceRows),
        FoxyFormSection(
          title: '法术',
          children: [
            ..._buildSpellRows(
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
        FoxyFormSection(title: '需求', children: requirementRows),
        FoxyFormSection(title: '插槽与宝石', children: socketGemRows),
        FoxyFormSection(title: '书本与脚本', children: pageScriptRows),
      ],
    );
  }

  List<Widget> _buildSpellRows({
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
            label: '法术 $number',
            child: FoxyEntityPicker(
              delegate: SpellEntityPickerDelegates.spell,
              controller: idController,
              placeholder: 'spellid_$number',
            ),
          ),
          FoxyFormItem(
            label: '触发类型',
            fieldKey: 'spelltrigger_$number',
            child: ValueListenableBuilder(
              valueListenable: viewModel.spellId1Controller.controller,
              builder: (_, value, _) => FoxyEnumPicker<int>(
                title: '法术 $number · 触发类型',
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
            label: '充能',
            child: FoxyNumberInput<int>(
              placeholder: 'spellcharges_$number',
              controller: chargesController,
            ),
          ),
          FoxyFormItem(
            label: 'PPM率',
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
            label: '法术冷却(ms)',
            child: FoxyNumberInput<int>(
              placeholder: 'spellcooldown_$number',
              controller: cooldownController,
            ),
          ),
          FoxyFormItem(
            label: '类别',
            child: FoxyNumberInput<int>(
              placeholder: 'spellcategory_$number',
              controller: categoryController,
            ),
          ),
          FoxyFormItem(
            label: '类别冷却(ms)',
            child: FoxyNumberInput<int>(
              placeholder: 'spellcategorycooldown_$number',
              controller: categoryCooldownController,
            ),
          ),
        ],
      ),
    ];
  }

  Widget _buildStatRow({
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
          label: '属性类型 $firstNumber',
          child: FoxyEnumPicker<int>(
            title: '属性类型 $firstNumber',
            controller: firstTypeController,
            options: ItemEnums.itemStatTypeOptions,
            placeholder: 'stat_type$firstNumber',
          ),
        ),
        FoxyFormItem(
          label: '属性值 $firstNumber',
          child: FoxyNumberInput<int>(
            placeholder: 'stat_value$firstNumber',
            controller: firstValueController,
          ),
        ),
        FoxyFormItem(
          label: '属性类型 $secondNumber',
          child: FoxyEnumPicker<int>(
            title: '属性类型 $secondNumber',
            controller: secondTypeController,
            options: ItemEnums.itemStatTypeOptions,
            placeholder: 'stat_type$secondNumber',
          ),
        ),
        FoxyFormItem(
          label: '属性值 $secondNumber',
          child: FoxyNumberInput<int>(
            placeholder: 'stat_value$secondNumber',
            controller: secondValueController,
          ),
        ),
      ],
    );
  }
}
