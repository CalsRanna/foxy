import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/loot/picker/loot_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

class CreatureTemplateView extends StatelessWidget {
  final CreatureTemplateDetailViewModel viewModel;

  const CreatureTemplateView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    /// Basic
    final entryInput = FoxyFormItem(
      label: '模板编号',
      child: FoxyNumberInput<int>(
        controller: viewModel.entryController,
        placeholder: 'entry',
      ),
    );
    final nameInput = FoxyFormItem(
      label: '名称',
      child: FoxyLocalePicker(
        entry: viewModel.persistedKey.value,
        controller: viewModel.nameController,
        delegate: CreatureLocalePickerDelegates.creatureTemplateName,
        placeholder: 'name',
        title: '名称',
      ),
    );
    final subNameInput = FoxyFormItem(
      label: '称号',
      child: FoxyLocalePicker(
        entry: viewModel.persistedKey.value,
        controller: viewModel.subNameController,
        delegate: CreatureLocalePickerDelegates.creatureTemplateTitle,
        placeholder: 'subname',
        title: '称号',
      ),
    );
    final iconNameInput = FoxyFormItem(
      label: '鼠标悬停图标',
      child: FoxyStringInput(
        controller: viewModel.iconNameController,
        placeholder: 'IconName',
      ),
    );
    final minLevelInput = FoxyFormItem(
      label: '最低等级',
      child: FoxyNumberInput<int>(
        controller: viewModel.minLevelController,
        placeholder: 'minlevel',
      ),
    );
    final maxLevelInput = FoxyFormItem(
      label: '最高等级',
      child: FoxyNumberInput<int>(
        controller: viewModel.maxLevelController,
        placeholder: 'maxlevel',
      ),
    );
    final unitClassInput = FoxyFormItem(
      label: '单位职业',
      child: FoxyEnumPicker<int>(
        title: '单位职业',
        controller: viewModel.unitClassController,
        options: CreatureEnums.unitClassOptions,
        placeholder: 'unit_class',
      ),
    );
    final rankInput = FoxyFormItem(
      label: '稀有等级',
      child: FoxyEnumPicker<int>(
        title: '稀有等级',
        controller: viewModel.rankController,
        options: CreatureEnums.rankOptions,
        placeholder: 'rank',
      ),
    );
    final racialLeaderInput = FoxyFormItem(
      label: '种族领袖',
      child: FoxyEnumPicker<int>(
        title: '种族领袖',
        controller: viewModel.racialLeaderController,
        options: CreatureEnums.booleanOptions,
        placeholder: 'RacialLeader',
      ),
    );
    final factionInput = FoxyFormItem(
      label: '阵营模板',
      child: FoxyEntityPicker(
        delegate: WorldEntityPickerDelegates.dbcFactionTemplate,
        controller: viewModel.factionController,
        placeholder: 'faction',
      ),
    );
    final familyInput = FoxyFormItem(
      label: '生物族群',
      child: FoxyEnumPicker<int>(
        title: '生物族群',
        controller: viewModel.familyController,
        options: CreatureEnums.creatureFamilyOptions,
        placeholder: 'family',
      ),
    );
    final typeInput = FoxyFormItem(
      label: '生物类型',
      child: FoxyEnumPicker<int>(
        title: '生物类型',
        controller: viewModel.typeController,
        options: CreatureEnums.creatureTypeOptions,
        placeholder: 'type',
      ),
    );
    final regenerateHealthInput = FoxyFormItem(
      label: '自动回复生命',
      child: FoxyEnumPicker<int>(
        title: '自动回复生命',
        controller: viewModel.regenHealthController,
        options: CreatureEnums.booleanOptions,
        placeholder: 'RegenHealth',
      ),
    );
    final petSpellDataIdInput = FoxyFormItem(
      label: '宠物法术数据',
      child: FoxyEntityPicker(
        delegate: CreatureEntityPickerDelegates.creatureSpellData,
        controller: viewModel.petSpellDataIdController,
        placeholder: 'PetSpellDataId',
      ),
    );
    final vehicleIdInput = FoxyFormItem(
      label: '载具数据',
      child: FoxyEntityPicker(
        delegate: ReferenceEntityPickerDelegates.vehicle,
        controller: viewModel.vehicleIdController,
        placeholder: 'VehicleId',
      ),
    );
    final gossipMenuIdInput = FoxyFormItem(
      label: '对话菜单',
      child: FoxyEntityPicker(
        delegate: DialogueEntityPickerDelegates.gossipMenu,
        controller: viewModel.gossipMenuIdController,
        placeholder: 'gossip_menu_id',
      ),
    );

    /// 1. Basic info
    final basicRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: entryInput),
          Expanded(child: nameInput),
          Expanded(child: subNameInput),
          Expanded(child: iconNameInput),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: minLevelInput),
          Expanded(child: maxLevelInput),
          Expanded(child: unitClassInput),
          Expanded(child: rankInput),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: gossipMenuIdInput),
          const Expanded(child: SizedBox()),
          const Expanded(child: SizedBox()),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];

    /// Type/faction inputs
    final expInput = FoxyFormItem(
      label: '属性资料片',
      child: FoxyEnumPicker<int>(
        title: '属性资料片',
        controller: viewModel.expController,
        options: CreatureEnums.expansionOptions,
        placeholder: 'exp',
      ),
    );

    /// 2. Type & faction
    final typeRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: typeInput),
          Expanded(child: familyInput),
          Expanded(child: factionInput),
          Expanded(child: racialLeaderInput),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: expInput),
          Expanded(child: petSpellDataIdInput),
          Expanded(child: vehicleIdInput),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];

    /// Flag
    final npcFlagInput = FoxyFormItem(
      label: 'NPC 功能标志',
      child: FoxyFlagPicker(
        controller: viewModel.npcFlagController,
        flags: CreatureFlags.npcFlagOptions,
        title: 'NPC 功能标志',
        placeholder: 'npcflag',
      ),
    );
    final typeFlagInput = FoxyFormItem(
      label: '生物类型标志',
      child: FoxyFlagPicker(
        controller: viewModel.typeFlagsController,
        flags: CreatureFlags.creatureTypeFlagOptions,
        title: '生物类型标志',
        placeholder: 'type_flags',
      ),
    );
    final dynamicFlagInput = FoxyFormItem(
      label: '动态状态标志',
      child: FoxyFlagPicker(
        controller: viewModel.dynamicFlagsController,
        flags: CreatureFlags.dynamicFlagOptions,
        title: '动态状态标志',
        placeholder: 'dynamicflags',
      ),
    );
    final extraFlagInput = FoxyFormItem(
      label: '服务端标志',
      child: FoxyFlagPicker(
        controller: viewModel.flagsExtraController,
        flags: CreatureFlags.flagsExtraOptions,
        title: '服务端额外标志',
        placeholder: 'flags_extra',
      ),
    );
    final unitFlagInput = FoxyFormItem(
      label: '单位标志',
      child: FoxyFlagPicker(
        controller: viewModel.unitFlagsController,
        flags: CreatureFlags.unitFlagOptions,
        title: '单位标志',
        placeholder: 'unit_flags',
      ),
    );
    final unitFlag2Input = FoxyFormItem(
      label: '单位标志 2',
      child: FoxyFlagPicker(
        controller: viewModel.unitFlags2Controller,
        flags: CreatureFlags.unitFlag2Options,
        title: '单位标志 2',
        placeholder: 'unit_flags2',
      ),
    );

    /// Modifier
    final damageSchoolInput = FoxyFormItem(
      label: '近战伤害学派',
      child: FoxyEnumPicker<int>(
        title: '近战伤害学派',
        controller: viewModel.damageSchoolController,
        options: CreatureEnums.damageSchoolOptions,
        placeholder: 'dmgschool',
      ),
    );
    final damageModifierInput = FoxyFormItem(
      label: '伤害倍率',
      child: FoxyNumberInput<double>(
        controller: viewModel.damageModifierController,
        placeholder: 'DamageModifier',
      ),
    );
    final armorModifierInput = FoxyFormItem(
      label: '护甲倍率',
      child: FoxyNumberInput<double>(
        controller: viewModel.armorModifierController,
        placeholder: 'ArmorModifier',
      ),
    );
    final baseAttackTimeInput = FoxyFormItem(
      label: '近战间隔(ms)',
      child: FoxyNumberInput<int>(
        controller: viewModel.baseAttackTimeController,
        placeholder: 'BaseAttackTime',
      ),
    );
    final baseVarianceInput = FoxyFormItem(
      label: '近战伤害浮动',
      child: FoxyNumberInput<double>(
        controller: viewModel.baseVarianceController,
        placeholder: 'BaseVariance',
      ),
    );
    final rangeAttackTimeInput = FoxyFormItem(
      label: '远程间隔(ms)',
      child: FoxyNumberInput<int>(
        controller: viewModel.rangeAttackTimeController,
        placeholder: 'RangeAttackTime',
      ),
    );
    final rangeVarianceInput = FoxyFormItem(
      label: '远程伤害浮动',
      child: FoxyNumberInput<double>(
        controller: viewModel.rangeVarianceController,
        placeholder: 'RangeVariance',
      ),
    );
    final healthModifierInput = FoxyFormItem(
      label: '生命值倍率',
      child: FoxyNumberInput<double>(
        controller: viewModel.healthModifierController,
        placeholder: 'HealthModifier',
      ),
    );
    final manaModifierInput = FoxyFormItem(
      label: '法力值倍率',
      child: FoxyNumberInput<double>(
        controller: viewModel.manaModifierController,
        placeholder: 'ManaModifier',
      ),
    );
    final experienceModifierInput = FoxyFormItem(
      label: '经验值倍率',
      child: FoxyNumberInput<double>(
        controller: viewModel.experienceModifierController,
        placeholder: 'ExperienceModifier',
      ),
    );
    final speedWalkInput = FoxyFormItem(
      label: '行走速度倍率',
      child: FoxyNumberInput<double>(
        controller: viewModel.speedWalkController,
        placeholder: 'speed_walk',
      ),
    );
    final speedRunInput = FoxyFormItem(
      label: '奔跑速度倍率',
      child: FoxyNumberInput<double>(
        controller: viewModel.speedRunController,
        placeholder: 'speed_run',
      ),
    );
    final speedSwimInput = FoxyFormItem(
      label: '游泳速度倍率',
      child: FoxyNumberInput<double>(
        controller: viewModel.speedSwimController,
        placeholder: 'speed_swim',
      ),
    );
    final speedFlightInput = FoxyFormItem(
      label: '飞行速度倍率',
      child: FoxyNumberInput<double>(
        controller: viewModel.speedFlightController,
        placeholder: 'speed_flight',
      ),
    );

    /// 4. Combat stats (11 fields)
    final combatRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: healthModifierInput),
          Expanded(child: manaModifierInput),
          Expanded(child: armorModifierInput),
          Expanded(child: experienceModifierInput),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: damageSchoolInput),
          Expanded(child: damageModifierInput),
          Expanded(child: baseAttackTimeInput),
          Expanded(child: baseVarianceInput),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: rangeAttackTimeInput),
          Expanded(child: rangeVarianceInput),
          Expanded(child: regenerateHealthInput),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];

    /// Loot
    final minGoldInput = FoxyFormItem(
      label: '最小金钱掉落',
      child: FoxyNumberInput<int>(
        controller: viewModel.minGoldController,
        placeholder: 'mingold',
      ),
    );
    final maxGoldInput = FoxyFormItem(
      label: '最大金钱掉落',
      child: FoxyNumberInput<int>(
        controller: viewModel.maxGoldController,
        placeholder: 'maxgold',
      ),
    );
    final lootInput = FoxyFormItem(
      label: '击杀掉落模板',
      child: FoxyEntityPicker(
        delegate: LootEntityPickerDelegates.creatureLoot,
        controller: viewModel.lootIdController,
        placeholder: 'lootid',
      ),
    );
    final pickpocketLootInput = FoxyFormItem(
      label: '偷窃掉落模板',
      child: FoxyEntityPicker(
        delegate: LootEntityPickerDelegates.pickpocketLoot,
        controller: viewModel.pickpocketLootController,
        placeholder: 'pickpocketloot',
      ),
    );
    final skinLootInput = FoxyFormItem(
      label: '剥皮掉落模板',
      child: FoxyEntityPicker(
        delegate: LootEntityPickerDelegates.skinningLoot,
        controller: viewModel.skinLootController,
        placeholder: 'skinloot',
      ),
    );

    /// Movement-stat inputs
    final movementIdInput = FoxyFormItem(
      label: '生物移动信息',
      child: FoxyEntityPicker(
        delegate: CreatureEntityPickerDelegates.creatureMovementInfo,
        controller: viewModel.movementIdController,
        placeholder: 'movementId',
      ),
    );
    final movementTypeInput = FoxyFormItem(
      label: '默认移动方式',
      child: FoxyEnumPicker<int>(
        title: '默认移动方式',
        controller: viewModel.movementTypeController,
        options: CreatureEnums.movementTypeOptions,
        placeholder: 'MovementType',
      ),
    );
    final hoverHeightInput = FoxyFormItem(
      label: '悬浮高度',
      child: FoxyNumberInput<double>(
        controller: viewModel.hoverHeightController,
        placeholder: 'HoverHeight',
      ),
    );
    final detectionRangeInput = FoxyFormItem(
      label: '仇恨探测范围',
      child: FoxyNumberInput<double>(
        controller: viewModel.detectionRangeController,
        placeholder: 'detection_range',
      ),
    );

    /// 5. Movement
    final movementRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: movementIdInput),
          Expanded(child: movementTypeInput),
          Expanded(child: speedWalkInput),
          Expanded(child: speedRunInput),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: speedSwimInput),
          Expanded(child: speedFlightInput),
          Expanded(child: detectionRangeInput),
          Expanded(child: hoverHeightInput),
        ],
      ),
    ];

    /// Immunity inputs
    final creatureImmunitiesIdInput = FoxyFormItem(
      label: '生物免疫配置',
      child: FoxyEntityPicker(
        delegate: CreatureEntityPickerDelegates.creatureImmunity,
        controller: viewModel.creatureImmunitiesIdController,
        placeholder: 'CreatureImmunitiesId',
      ),
    );

    /// 6. Flags & immunities
    final flagImmuneRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: npcFlagInput),
          Expanded(child: unitFlagInput),
          Expanded(child: unitFlag2Input),
          Expanded(child: typeFlagInput),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: dynamicFlagInput),
          Expanded(child: extraFlagInput),
          Expanded(child: creatureImmunitiesIdInput),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];

    /// Difficulty/script inputs
    final killCredit1Input = FoxyFormItem(
      label: '击杀目标 1',
      child: FoxyEntityPicker(
        delegate: CreatureEntityPickerDelegates.creatureTemplate,
        controller: viewModel.killCredit1Controller,
        placeholder: 'KillCredit1',
      ),
    );
    final killCredit2input = FoxyFormItem(
      label: '击杀目标 2',
      child: FoxyEntityPicker(
        delegate: CreatureEntityPickerDelegates.creatureTemplate,
        controller: viewModel.killCredit2Controller,
        placeholder: 'KillCredit2',
      ),
    );
    final difficultyEntry1Input = FoxyFormItem(
      label: '难度模板 1',
      child: FoxyEntityPicker(
        delegate: CreatureEntityPickerDelegates.creatureTemplate,
        controller: viewModel.difficultyEntry1Controller,
        placeholder: 'difficulty_entry_1',
      ),
    );
    final difficultyEntry2Input = FoxyFormItem(
      label: '难度模板 2',
      child: FoxyEntityPicker(
        delegate: CreatureEntityPickerDelegates.creatureTemplate,
        controller: viewModel.difficultyEntry2Controller,
        placeholder: 'difficulty_entry_2',
      ),
    );
    final difficultyEntry3Input = FoxyFormItem(
      label: '难度模板 3',
      child: FoxyEntityPicker(
        delegate: CreatureEntityPickerDelegates.creatureTemplate,
        controller: viewModel.difficultyEntry3Controller,
        placeholder: 'difficulty_entry_3',
      ),
    );
    final aiNameInput = FoxyFormItem(
      label: 'AI 名称',
      child: FoxyStringInput(
        controller: viewModel.aiNameController,
        placeholder: 'AIName',
      ),
    );
    final scriptNameInput = FoxyFormItem(
      label: '脚本名称',
      child: FoxyStringInput(
        controller: viewModel.scriptNameController,
        placeholder: 'ScriptName',
      ),
    );
    final verifiedBuildInput = FoxyFormItem(
      label: '客户端构建号',
      child: FoxyNumberInput<int>(
        controller: viewModel.verifiedBuildController,
        placeholder: 'VerifiedBuild',
      ),
    );

    /// 7. Loot
    final lootRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: minGoldInput),
          Expanded(child: maxGoldInput),
          const Expanded(child: SizedBox()),
          const Expanded(child: SizedBox()),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: lootInput),
          Expanded(child: pickpocketLootInput),
          Expanded(child: skinLootInput),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];

    /// 8. Difficulty & scripts
    final difficultyScriptRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: killCredit1Input),
          Expanded(child: killCredit2input),
          const Expanded(child: SizedBox()),
          const Expanded(child: SizedBox()),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: difficultyEntry1Input),
          Expanded(child: difficultyEntry2Input),
          Expanded(child: difficultyEntry3Input),
          const Expanded(child: SizedBox()),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: aiNameInput),
          Expanded(child: scriptNameInput),
          Expanded(child: verifiedBuildInput),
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
            FoxyFormSection(title: '类型与阵营', children: typeRows),
            FoxyFormSection(title: '战斗属性', children: combatRows),
            FoxyFormSection(title: '移动属性', children: movementRows),
            FoxyFormSection(title: '标志与免疫', children: flagImmuneRows),
            FoxyFormSection(title: '掉落', children: lootRows),
            FoxyFormSection(title: '难度与脚本', children: difficultyScriptRows),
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
