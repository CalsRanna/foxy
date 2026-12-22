import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Reward, faction, text, and miscellaneous sections of [QuestTemplateView].
class QuestTemplateRewardSectionView extends StatelessWidget {
  final QuestTemplateDetailViewModel viewModel;

  const QuestTemplateRewardSectionView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final vm = viewModel;

    /// 3. Base rewards
    final basicRewardRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '下一个任务',
              child: FoxyEntityPicker(
                delegate: QuestEntityPickerDelegates.questTemplate,
                placeholder: 'RewardNextQuest',
                controller: vm.rewardNextQuestController,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '经验奖励档位',
              child: FoxyEnumPicker<int>(
                title: '经验奖励档位',
                controller: vm.rewardXpDifficultyController,
                options: QuestEnums.questRewardDifficultyOptions,
                placeholder: 'RewardXPDifficulty',
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '铜币收支',
              child: ShadTooltip(
                builder: (_) => const Text('正数表示奖励铜币，负数表示玩家需支付的铜币。'),
                child: FoxyNumberInput<int>(
                  placeholder: 'RewardMoney',
                  controller: vm.rewardMoneyController,
                ),
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '金钱奖励档位',
              child: FoxyEnumPicker<int>(
                title: '金钱奖励档位',
                controller: vm.rewardMoneyDifficultyController,
                options: QuestEnums.questRewardDifficultyOptions,
                placeholder: 'RewardMoneyDifficulty',
              ),
            ),
          ),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '展示法术',
              child: FoxyEntityPicker(
                delegate: SpellEntityPickerDelegates.spell,
                placeholder: 'RewardDisplaySpell',
                controller: vm.rewardDisplaySpellController,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '法术奖励',
              child: FoxyEntityPicker(
                delegate: SpellEntityPickerDelegates.spell,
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
              label: '荣誉击杀数',
              child: FoxyNumberInput<double>(
                placeholder: 'RewardKillHonor',
                controller: vm.rewardKillHonorController,
              ),
            ),
          ),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '奖励头衔',
              child: FoxyEntityPicker(
                delegate: ReferenceEntityPickerDelegates.charTitle,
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
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '奖励物品 1',
              child: FoxyEntityPicker(
                delegate: ItemEntityPickerDelegates.itemTemplate,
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
                delegate: ItemEntityPickerDelegates.itemTemplate,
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
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '奖励物品 3',
              child: FoxyEntityPicker(
                delegate: ItemEntityPickerDelegates.itemTemplate,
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
                delegate: ItemEntityPickerDelegates.itemTemplate,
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
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '可选奖励 1',
              child: FoxyEntityPicker(
                delegate: ItemEntityPickerDelegates.itemTemplate,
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
                delegate: ItemEntityPickerDelegates.itemTemplate,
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
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '可选奖励 3',
              child: FoxyEntityPicker(
                delegate: ItemEntityPickerDelegates.itemTemplate,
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
                delegate: ItemEntityPickerDelegates.itemTemplate,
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
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '可选奖励 5',
              child: FoxyEntityPicker(
                delegate: ItemEntityPickerDelegates.itemTemplate,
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
                delegate: ItemEntityPickerDelegates.itemTemplate,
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

    /// 5. Reward reputation
    final rewardFactionRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '声望阵营 1',
              child: FoxyEntityPicker(
                delegate: WorldEntityPickerDelegates.dbcFaction,
                placeholder: 'RewardFactionID1',
                controller: vm.rewardFactionId1Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '档位 1 (-9~9)',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardFactionValue1',
                controller: vm.rewardFactionValue1Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '覆盖 1 (×100)',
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
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '声望阵营 2',
              child: FoxyEntityPicker(
                delegate: WorldEntityPickerDelegates.dbcFaction,
                placeholder: 'RewardFactionID2',
                controller: vm.rewardFactionId2Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '档位 2 (-9~9)',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardFactionValue2',
                controller: vm.rewardFactionValue2Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '覆盖 2 (×100)',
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
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '声望阵营 3',
              child: FoxyEntityPicker(
                delegate: WorldEntityPickerDelegates.dbcFaction,
                placeholder: 'RewardFactionID3',
                controller: vm.rewardFactionId3Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '档位 3 (-9~9)',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardFactionValue3',
                controller: vm.rewardFactionValue3Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '覆盖 3 (×100)',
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
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '声望阵营 4',
              child: FoxyEntityPicker(
                delegate: WorldEntityPickerDelegates.dbcFaction,
                placeholder: 'RewardFactionID4',
                controller: vm.rewardFactionId4Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '档位 4 (-9~9)',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardFactionValue4',
                controller: vm.rewardFactionValue4Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '覆盖 4 (×100)',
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
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '声望阵营 5',
              child: FoxyEntityPicker(
                delegate: WorldEntityPickerDelegates.dbcFaction,
                placeholder: 'RewardFactionID5',
                controller: vm.rewardFactionId5Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '档位 5 (-9~9)',
              child: FoxyNumberInput<int>(
                placeholder: 'RewardFactionValue5',
                controller: vm.rewardFactionValue5Controller,
              ),
            ),
          ),
          Expanded(
            child: FoxyFormItem(
              label: '覆盖 5 (×100)',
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
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '日志描述',
              child: FoxyLocalePicker(
                entry: viewModel.persistedKey.value,
                controller: vm.logDescriptionController,
                delegate: QuestLocalePickerDelegates.questTemplateObjectives,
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
                delegate: QuestLocalePickerDelegates.questTemplateDetails,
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
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '区域描述',
              child: FoxyLocalePicker(
                entry: viewModel.persistedKey.value,
                controller: vm.areaDescriptionController,
                delegate: QuestLocalePickerDelegates.questTemplateEndText,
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
                delegate: QuestLocalePickerDelegates.questTemplateCompletedText,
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
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: '目标文本 1',
              child: FoxyLocalePicker(
                entry: viewModel.persistedKey.value,
                controller: vm.objectiveText1Controller,
                delegate:
                    QuestLocalePickerDelegates.questTemplateObjectiveText1,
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
                delegate:
                    QuestLocalePickerDelegates.questTemplateObjectiveText2,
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
                delegate:
                    QuestLocalePickerDelegates.questTemplateObjectiveText3,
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
                delegate:
                    QuestLocalePickerDelegates.questTemplateObjectiveText4,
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
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: FoxyFormItem(
              label: 'POI大陆',
              child: FoxyEntityPicker(
                delegate: ReferenceEntityPickerDelegates.map,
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
        spacing: FoxyTheme.spacingSm,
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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingLg,
      children: [
        FoxyFormSection(title: '基础奖励', children: basicRewardRows),
        FoxyFormSection(title: '奖励物品', children: rewardItemRows),
        FoxyFormSection(title: '奖励声望', children: rewardFactionRows),
        FoxyFormSection(title: '任务文本', children: textRows),
        FoxyFormSection(title: '位置与其他', children: miscRows),
      ],
    );
  }
}
