import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/view_model/quest_template_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_form_scope.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_entity_picker_delegates.dart';
import 'package:foxy/widget/picker/delegate/foxy_locale_picker_delegates.dart';
import 'package:foxy/widget/picker/delegate/signed_entity_sources.dart';
import 'package:foxy/widget/picker/foxy_entity_picker.dart';
import 'package:foxy/widget/picker/foxy_enum_picker.dart';
import 'package:foxy/widget/picker/foxy_flag_picker.dart';
import 'package:foxy/widget/picker/foxy_signed_entity_picker.dart';
import 'package:foxy/widget/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:foxy_widget/foxy_widget.dart';

class QuestTemplateView extends StatelessWidget {
  final QuestTemplateDetailViewModel viewModel;

  const QuestTemplateView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final vm = viewModel;

    /// 1. Basic info
    final basicRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '编号',
              child: FoxyNumberInput<int>(
                controller: vm.idController,
                placeholder: 'ID',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '日志标题',
              child: FoxyLocalePicker(
                entry: viewModel.persistedKey.value,
                controller: vm.logTitleController,
                delegate: FoxyLocalePickerDelegates.questTemplateTitle,
                placeholder: 'LogTitle',
                title: '日志标题',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '任务方式',
              child: FoxyEnumPicker<int>(
                title: '任务方式',
                controller: vm.questTypeController,
                options: QuestEnums.questMethodOptions,
                placeholder: 'QuestType',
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
              label: '任务等级',
              child: FoxyNumberInput<int>(
                placeholder: 'QuestLevel',
                controller: vm.questLevelController,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '最低等级',
              child: FoxyNumberInput<int>(
                placeholder: 'MinLevel',
                controller: vm.minLevelController,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '建议组人数',
              child: FoxyNumberInput<int>(
                placeholder: 'SuggestedGroupNum',
                controller: vm.suggestedGroupNumController,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '标志',
              child: FoxyFlagPicker(
                placeholder: 'Flags',
                controller: vm.flagsController,
                flags: QuestFlags.questFlagOptions,
                title: '任务标志',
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
              label: '任务分类',
              // AzerothCore convention: QuestSortID positive = area
              // (AreaTable), negative = quest sort (QuestSort).
              child: FoxySignedEntityPicker(
                controller: vm.questSortIdController,
                placeholder: 'QuestSortID',
                positiveSource: SignedEntitySources.areaTable,
                negativeSource: SignedEntitySources.questSort,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '任务信息',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.questInfo,
                controller: vm.questInfoIdController,
                placeholder: 'QuestInfoID',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '起始物品',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.itemTemplate,
                placeholder: 'StartItem',
                controller: vm.startItemController,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '允许时间',
              child: FoxyNumberInput<int>(
                placeholder: 'TimeAllowed',
                controller: vm.timeAllowedController,
              ),
            ),
          ),
        ],
      ),
    ];

    /// 1b. Accept conditions
    final acceptConditionRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '允许种族',
              child: FoxyFlagPicker(
                placeholder: 'AllowableRaces',
                controller: vm.allowableRacesController,
                flags: ItemFlags.allowableRaceOptions,
                title: '允许种族',
              ),
            ),
          ),
          const Expanded(child: SizedBox()),
          const Expanded(child: SizedBox()),
          const Expanded(child: SizedBox()),
        ],
      ),
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '需要阵营 1',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.dbcFaction,
                placeholder: 'RequiredFactionId1',
                controller: vm.requiredFactionId1Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '阵营值 1',
              child: FoxyNumberInput<int>(
                placeholder: 'RequiredFactionValue1',
                controller: vm.requiredFactionValue1Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '需要阵营 2',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.dbcFaction,
                placeholder: 'RequiredFactionId2',
                controller: vm.requiredFactionId2Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '阵营值 2',
              child: FoxyNumberInput<int>(
                placeholder: 'RequiredFactionValue2',
                controller: vm.requiredFactionValue2Controller,
              ),
            ),
          ),
        ],
      ),
    ];

    /// 2. Quest objectives
    final objectiveRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '需要NPC/GO 1',
              child: FoxySignedEntityPicker(
                controller: vm.requiredNpcOrGo1Controller,
                placeholder: 'RequiredNpcOrGo1',
                positiveSource: SignedEntitySources.creature,
                negativeSource: SignedEntitySources.gameObject,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '需要数量 1',
              child: FoxyNumberInput<int>(
                placeholder: 'RequiredNpcOrGoCount1',
                controller: vm.requiredNpcOrGoCount1Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '需要NPC/GO 2',
              child: FoxySignedEntityPicker(
                controller: vm.requiredNpcOrGo2Controller,
                placeholder: 'RequiredNpcOrGo2',
                positiveSource: SignedEntitySources.creature,
                negativeSource: SignedEntitySources.gameObject,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '需要数量 2',
              child: FoxyNumberInput<int>(
                placeholder: 'RequiredNpcOrGoCount2',
                controller: vm.requiredNpcOrGoCount2Controller,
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
              label: '需要NPC/GO 3',
              child: FoxySignedEntityPicker(
                controller: vm.requiredNpcOrGo3Controller,
                placeholder: 'RequiredNpcOrGo3',
                positiveSource: SignedEntitySources.creature,
                negativeSource: SignedEntitySources.gameObject,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '需要数量 3',
              child: FoxyNumberInput<int>(
                placeholder: 'RequiredNpcOrGoCount3',
                controller: vm.requiredNpcOrGoCount3Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '需要NPC/GO 4',
              child: FoxySignedEntityPicker(
                controller: vm.requiredNpcOrGo4Controller,
                placeholder: 'RequiredNpcOrGo4',
                positiveSource: SignedEntitySources.creature,
                negativeSource: SignedEntitySources.gameObject,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '需要数量 4',
              child: FoxyNumberInput<int>(
                placeholder: 'RequiredNpcOrGoCount4',
                controller: vm.requiredNpcOrGoCount4Controller,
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
              label: '需要物品 1',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.itemTemplate,
                placeholder: 'RequiredItemId1',
                controller: vm.requiredItemId1Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '物品数量 1',
              child: FoxyNumberInput<int>(
                placeholder: 'RequiredItemCount1',
                controller: vm.requiredItemCount1Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '需要物品 2',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.itemTemplate,
                placeholder: 'RequiredItemId2',
                controller: vm.requiredItemId2Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '物品数量 2',
              child: FoxyNumberInput<int>(
                placeholder: 'RequiredItemCount2',
                controller: vm.requiredItemCount2Controller,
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
              label: '需要物品 3',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.itemTemplate,
                placeholder: 'RequiredItemId3',
                controller: vm.requiredItemId3Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '物品数量 3',
              child: FoxyNumberInput<int>(
                placeholder: 'RequiredItemCount3',
                controller: vm.requiredItemCount3Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '需要物品 4',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.itemTemplate,
                placeholder: 'RequiredItemId4',
                controller: vm.requiredItemId4Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '物品数量 4',
              child: FoxyNumberInput<int>(
                placeholder: 'RequiredItemCount4',
                controller: vm.requiredItemCount4Controller,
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
              label: '需要物品 5',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.itemTemplate,
                placeholder: 'RequiredItemId5',
                controller: vm.requiredItemId5Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '物品数量 5',
              child: FoxyNumberInput<int>(
                placeholder: 'RequiredItemCount5',
                controller: vm.requiredItemCount5Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '需要物品 6',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.itemTemplate,
                placeholder: 'RequiredItemId6',
                controller: vm.requiredItemId6Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '物品数量 6',
              child: FoxyNumberInput<int>(
                placeholder: 'RequiredItemCount6',
                controller: vm.requiredItemCount6Controller,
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
              label: '需要击杀',
              child: FoxyNumberInput<int>(
                placeholder: 'RequiredPlayerKills',
                controller: vm.requiredPlayerKillsController,
              ),
            ),
          ),
          const Expanded(child: SizedBox()),
          const Expanded(child: SizedBox()),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];

    /// 3. Base rewards
    final basicRewardRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '下一个任务',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.questTemplate,
                placeholder: 'RewardNextQuest',
                controller: vm.rewardNextQuestController,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '经验难度',
              child: FoxyEnumPicker<int>(
                title: '经验难度',
                controller: vm.rewardXpDifficultyController,
                options: QuestEnums.questRewardDifficultyOptions,
                placeholder: 'RewardXPDifficulty',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '金币奖励',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardMoney',
                controller: vm.rewardMoneyController,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '金币难度',
              child: FoxyEnumPicker<int>(
                title: '金币难度',
                controller: vm.rewardMoneyDifficultyController,
                options: QuestEnums.questRewardDifficultyOptions,
                placeholder: 'RewardMoneyDifficulty',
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
              label: '展示法术',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.spell,
                placeholder: 'RewardDisplaySpell',
                controller: vm.rewardDisplaySpellController,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '法术奖励',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.spell,
                placeholder: 'RewardSpell',
                controller: vm.rewardSpellController,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '荣誉奖励',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardHonor',
                controller: vm.rewardHonorController,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '杀敌荣誉',
              child: FoxyNumberInput<double>(
                placeholder: 'RewardKillHonor',
                controller: vm.rewardKillHonorController,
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
              label: '奖励头衔',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.charTitle,
                controller: vm.rewardTitleController,
                placeholder: 'RewardTitle',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '奖励天赋',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardTalents',
                controller: vm.rewardTalentsController,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '竞技场点数',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardArenaPoints',
                controller: vm.rewardArenaPointsController,
              ),
            ),
          ),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];

    /// 4. Reward items
    final rewardItemRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '奖励物品 1',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.itemTemplate,
                placeholder: 'RewardItem1',
                controller: vm.rewardItem1Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '奖励数量 1',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardAmount1',
                controller: vm.rewardAmount1Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '奖励物品 2',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.itemTemplate,
                placeholder: 'RewardItem2',
                controller: vm.rewardItem2Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '奖励数量 2',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardAmount2',
                controller: vm.rewardAmount2Controller,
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
              label: '奖励物品 3',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.itemTemplate,
                placeholder: 'RewardItem3',
                controller: vm.rewardItem3Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '奖励数量 3',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardAmount3',
                controller: vm.rewardAmount3Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '奖励物品 4',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.itemTemplate,
                placeholder: 'RewardItem4',
                controller: vm.rewardItem4Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '奖励数量 4',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardAmount4',
                controller: vm.rewardAmount4Controller,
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
              label: '可选奖励 1',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.itemTemplate,
                placeholder: 'RewardChoiceItemID1',
                controller: vm.rewardChoiceItemId1Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '可选数量 1',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardChoiceItemQuantity1',
                controller: vm.rewardChoiceItemQuantity1Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '可选奖励 2',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.itemTemplate,
                placeholder: 'RewardChoiceItemID2',
                controller: vm.rewardChoiceItemId2Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '可选数量 2',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardChoiceItemQuantity2',
                controller: vm.rewardChoiceItemQuantity2Controller,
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
              label: '可选奖励 3',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.itemTemplate,
                placeholder: 'RewardChoiceItemID3',
                controller: vm.rewardChoiceItemId3Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '可选数量 3',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardChoiceItemQuantity3',
                controller: vm.rewardChoiceItemQuantity3Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '可选奖励 4',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.itemTemplate,
                placeholder: 'RewardChoiceItemID4',
                controller: vm.rewardChoiceItemId4Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '可选数量 4',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardChoiceItemQuantity4',
                controller: vm.rewardChoiceItemQuantity4Controller,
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
              label: '可选奖励 5',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.itemTemplate,
                placeholder: 'RewardChoiceItemID5',
                controller: vm.rewardChoiceItemId5Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '可选数量 5',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardChoiceItemQuantity5',
                controller: vm.rewardChoiceItemQuantity5Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '可选奖励 6',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.itemTemplate,
                placeholder: 'RewardChoiceItemID6',
                controller: vm.rewardChoiceItemId6Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '可选数量 6',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardChoiceItemQuantity6',
                controller: vm.rewardChoiceItemQuantity6Controller,
              ),
            ),
          ),
        ],
      ),
    ];

    /// 4b. Quest item drops
    final itemDropRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '掉落物品 1',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.itemTemplate,
                placeholder: 'ItemDrop1',
                controller: vm.itemDrop1Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '掉落数量 1',
              child: FoxyNumberInput<int>(
                placeholder: 'ItemDropQuantity1',
                controller: vm.itemDropQuantity1Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '掉落物品 2',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.itemTemplate,
                placeholder: 'ItemDrop2',
                controller: vm.itemDrop2Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '掉落数量 2',
              child: FoxyNumberInput<int>(
                placeholder: 'ItemDropQuantity2',
                controller: vm.itemDropQuantity2Controller,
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
              label: '掉落物品 3',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.itemTemplate,
                placeholder: 'ItemDrop3',
                controller: vm.itemDrop3Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '掉落数量 3',
              child: FoxyNumberInput<int>(
                placeholder: 'ItemDropQuantity3',
                controller: vm.itemDropQuantity3Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '掉落物品 4',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.itemTemplate,
                placeholder: 'ItemDrop4',
                controller: vm.itemDrop4Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '掉落数量 4',
              child: FoxyNumberInput<int>(
                placeholder: 'ItemDropQuantity4',
                controller: vm.itemDropQuantity4Controller,
              ),
            ),
          ),
        ],
      ),
    ];

    /// 5. Reward reputation
    final rewardFactionRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '声望阵营 1',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.dbcFaction,
                placeholder: 'RewardFactionID1',
                controller: vm.rewardFactionId1Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '声望值 1',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardFactionValue1',
                controller: vm.rewardFactionValue1Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '声望覆盖 1',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardFactionOverride1',
                controller: vm.rewardFactionOverride1Controller,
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
              label: '声望阵营 2',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.dbcFaction,
                placeholder: 'RewardFactionID2',
                controller: vm.rewardFactionId2Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '声望值 2',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardFactionValue2',
                controller: vm.rewardFactionValue2Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '声望覆盖 2',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardFactionOverride2',
                controller: vm.rewardFactionOverride2Controller,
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
              label: '声望阵营 3',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.dbcFaction,
                placeholder: 'RewardFactionID3',
                controller: vm.rewardFactionId3Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '声望值 3',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardFactionValue3',
                controller: vm.rewardFactionValue3Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '声望覆盖 3',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardFactionOverride3',
                controller: vm.rewardFactionOverride3Controller,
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
              label: '声望阵营 4',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.dbcFaction,
                placeholder: 'RewardFactionID4',
                controller: vm.rewardFactionId4Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '声望值 4',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardFactionValue4',
                controller: vm.rewardFactionValue4Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '声望覆盖 4',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardFactionOverride4',
                controller: vm.rewardFactionOverride4Controller,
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
              label: '声望阵营 5',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.dbcFaction,
                placeholder: 'RewardFactionID5',
                controller: vm.rewardFactionId5Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '声望值 5',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardFactionValue5',
                controller: vm.rewardFactionValue5Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '声望覆盖 5',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardFactionOverride5',
                controller: vm.rewardFactionOverride5Controller,
              ),
            ),
          ),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];

    /// 6. Quest text
    final textRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '日志描述',
              child: FoxyLocalePicker(
                entry: viewModel.persistedKey.value,
                controller: vm.logDescriptionController,
                delegate: FoxyLocalePickerDelegates.questTemplateDetails,
                placeholder: 'LogDescription',
                title: '日志描述',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '任务描述',
              child: FoxyLocalePicker(
                entry: viewModel.persistedKey.value,
                controller: vm.questDescriptionController,
                delegate: FoxyLocalePickerDelegates.questTemplateObjectives,
                placeholder: 'QuestDescription',
                title: '任务描述',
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
              label: '区域描述',
              child: FoxyLocalePicker(
                entry: viewModel.persistedKey.value,
                controller: vm.areaDescriptionController,
                delegate: FoxyLocalePickerDelegates.questTemplateEndText,
                placeholder: 'AreaDescription',
                title: '区域描述',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '完成日志',
              child: FoxyLocalePicker(
                entry: viewModel.persistedKey.value,
                controller: vm.questCompletionLogController,
                delegate: FoxyLocalePickerDelegates.questTemplateCompletedText,
                placeholder: 'QuestCompletionLog',
                title: '完成日志',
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
              label: '目标文本 1',
              child: FoxyLocalePicker(
                entry: viewModel.persistedKey.value,
                controller: vm.objectiveText1Controller,
                delegate: FoxyLocalePickerDelegates.questTemplateObjectiveText1,
                placeholder: 'ObjectiveText1',
                title: '目标文本 1',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '目标文本 2',
              child: FoxyLocalePicker(
                entry: viewModel.persistedKey.value,
                controller: vm.objectiveText2Controller,
                delegate: FoxyLocalePickerDelegates.questTemplateObjectiveText2,
                placeholder: 'ObjectiveText2',
                title: '目标文本 2',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '目标文本 3',
              child: FoxyLocalePicker(
                entry: viewModel.persistedKey.value,
                controller: vm.objectiveText3Controller,
                delegate: FoxyLocalePickerDelegates.questTemplateObjectiveText3,
                placeholder: 'ObjectiveText3',
                title: '目标文本 3',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '目标文本 4',
              child: FoxyLocalePicker(
                entry: viewModel.persistedKey.value,
                controller: vm.objectiveText4Controller,
                delegate: FoxyLocalePickerDelegates.questTemplateObjectiveText4,
                placeholder: 'ObjectiveText4',
                title: '目标文本 4',
              ),
            ),
          ),
        ],
      ),
    ];

    /// 7. Location & misc
    final miscRows = [
      Row(
        spacing: FoxySpacing.sm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: 'POI大陆',
              child: FoxyEntityPicker(
                delegate: FoxyEntityPickerDelegates.map,
                placeholder: 'POIContinent',
                controller: vm.poiContinentController,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: 'POI X',
              child: FoxyNumberInput<double>(
                placeholder: 'POIx',
                controller: vm.poiXController,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: 'POI Y',
              child: FoxyNumberInput<double>(
                placeholder: 'POIy',
                controller: vm.poiYController,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: 'POI优先级',
              child: FoxyNumberInput<int>(
                placeholder: 'POIPriority',
                controller: vm.poiPriorityController,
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
              label: '未知 0',
              child: FoxyNumberInput<int>(
                placeholder: 'Unknown0',
                controller: vm.unknown0Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '验证版本',
              child: FoxyNumberInput<int>(
                controller: vm.verifiedBuildController,
                placeholder: 'VerifiedBuild',
              ),
            ),
          ),
          const Expanded(child: SizedBox()),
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
            FoxyFormSection(title: '接取条件', children: acceptConditionRows),
            FoxyFormSection(title: '任务目标', children: objectiveRows),
            FoxyFormSection(title: '任务掉落', children: itemDropRows),
            FoxyFormSection(title: '基础奖励', children: basicRewardRows),
            FoxyFormSection(title: '奖励物品', children: rewardItemRows),
            FoxyFormSection(title: '奖励声望', children: rewardFactionRows),
            FoxyFormSection(title: '任务文本', children: textRows),
            FoxyFormSection(title: '位置与其他', children: miscRows),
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
