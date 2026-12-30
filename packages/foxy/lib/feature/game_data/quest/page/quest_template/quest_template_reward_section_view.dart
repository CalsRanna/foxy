import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

/// Reward, faction, text, and miscellaneous sections of [QuestTemplateView].
class QuestTemplateRewardSectionView extends StatelessWidget {
  final QuestTemplateDetailViewModel viewModel;

  const QuestTemplateRewardSectionView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final vm = viewModel;

    /// 3. Base rewards
    final basicRewardRows = [
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardNextQuest,
            child: FoxyEntityPicker(
              delegate: QuestEntityPickerDelegates.questTemplate,
              placeholder: 'RewardNextQuest',
              controller: vm.rewardNextQuestController,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardXPDifficulty,
            child: FoxyEnumPicker<int>(
              title: context.t.modules.questTemplate.fields.rewardXPDifficulty,
              controller: vm.rewardXpDifficultyController,
              options: QuestEnums.questRewardDifficultyOptions,
              placeholder: 'RewardXPDifficulty',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardMoney,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardMoney',
              controller: vm.rewardMoneyController,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardMoneyDifficulty,
            child: FoxyEnumPicker<int>(
              title:
                  context.t.modules.questTemplate.fields.rewardMoneyDifficulty,
              controller: vm.rewardMoneyDifficultyController,
              options: QuestEnums.questRewardDifficultyOptions,
              placeholder: 'RewardMoneyDifficulty',
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardDisplaySpell,
            child: FoxyEntityPicker(
              delegate: SpellEntityPickerDelegates.spell,
              placeholder: 'RewardDisplaySpell',
              controller: vm.rewardDisplaySpellController,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardSpell,
            child: FoxyEntityPicker(
              delegate: SpellEntityPickerDelegates.spell,
              placeholder: 'RewardSpell',
              controller: vm.rewardSpellController,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardHonor,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardHonor',
              controller: vm.rewardHonorController,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardKillHonor,
            child: FoxyNumberInput<double>(
              placeholder: 'RewardKillHonor',
              controller: vm.rewardKillHonorController,
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardTitle,
            child: FoxyEntityPicker(
              delegate: ReferenceEntityPickerDelegates.charTitle,
              controller: vm.rewardTitleController,
              placeholder: 'RewardTitle',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardTalents,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardTalents',
              controller: vm.rewardTalentsController,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardArenaPoints,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardArenaPoints',
              controller: vm.rewardArenaPointsController,
            ),
          ),
        ],
      ),
    ];

    /// 4. Reward items
    final rewardItemRows = [
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardItem1,
            child: FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              placeholder: 'RewardItem1',
              controller: vm.rewardItem1Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardAmount1,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardAmount1',
              controller: vm.rewardAmount1Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardItem2,
            child: FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              placeholder: 'RewardItem2',
              controller: vm.rewardItem2Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardAmount2,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardAmount2',
              controller: vm.rewardAmount2Controller,
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardItem3,
            child: FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              placeholder: 'RewardItem3',
              controller: vm.rewardItem3Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardAmount3,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardAmount3',
              controller: vm.rewardAmount3Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardItem4,
            child: FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              placeholder: 'RewardItem4',
              controller: vm.rewardItem4Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardAmount4,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardAmount4',
              controller: vm.rewardAmount4Controller,
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardChoiceItemID1,
            child: FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              placeholder: 'RewardChoiceItemID1',
              controller: vm.rewardChoiceItemId1Controller,
            ),
          ),
          FoxyFormItem(
            label: context
                .t
                .modules
                .questTemplate
                .fields
                .rewardChoiceItemQuantity1,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardChoiceItemQuantity1',
              controller: vm.rewardChoiceItemQuantity1Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardChoiceItemID2,
            child: FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              placeholder: 'RewardChoiceItemID2',
              controller: vm.rewardChoiceItemId2Controller,
            ),
          ),
          FoxyFormItem(
            label: context
                .t
                .modules
                .questTemplate
                .fields
                .rewardChoiceItemQuantity2,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardChoiceItemQuantity2',
              controller: vm.rewardChoiceItemQuantity2Controller,
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardChoiceItemID3,
            child: FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              placeholder: 'RewardChoiceItemID3',
              controller: vm.rewardChoiceItemId3Controller,
            ),
          ),
          FoxyFormItem(
            label: context
                .t
                .modules
                .questTemplate
                .fields
                .rewardChoiceItemQuantity3,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardChoiceItemQuantity3',
              controller: vm.rewardChoiceItemQuantity3Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardChoiceItemID4,
            child: FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              placeholder: 'RewardChoiceItemID4',
              controller: vm.rewardChoiceItemId4Controller,
            ),
          ),
          FoxyFormItem(
            label: context
                .t
                .modules
                .questTemplate
                .fields
                .rewardChoiceItemQuantity4,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardChoiceItemQuantity4',
              controller: vm.rewardChoiceItemQuantity4Controller,
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardChoiceItemID5,
            child: FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              placeholder: 'RewardChoiceItemID5',
              controller: vm.rewardChoiceItemId5Controller,
            ),
          ),
          FoxyFormItem(
            label: context
                .t
                .modules
                .questTemplate
                .fields
                .rewardChoiceItemQuantity5,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardChoiceItemQuantity5',
              controller: vm.rewardChoiceItemQuantity5Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardChoiceItemID6,
            child: FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              placeholder: 'RewardChoiceItemID6',
              controller: vm.rewardChoiceItemId6Controller,
            ),
          ),
          FoxyFormItem(
            label: context
                .t
                .modules
                .questTemplate
                .fields
                .rewardChoiceItemQuantity6,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardChoiceItemQuantity6',
              controller: vm.rewardChoiceItemQuantity6Controller,
            ),
          ),
        ],
      ),
    ];

    /// 5. Reward reputation
    final rewardFactionRows = [
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardFactionID1,
            child: FoxyEntityPicker(
              delegate: WorldEntityPickerDelegates.dbcFaction,
              placeholder: 'RewardFactionID1',
              controller: vm.rewardFactionId1Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardFactionValue1,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardFactionValue1',
              controller: vm.rewardFactionValue1Controller,
            ),
          ),
          FoxyFormItem(
            label:
                context.t.modules.questTemplate.fields.rewardFactionOverride1,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardFactionOverride1',
              controller: vm.rewardFactionOverride1Controller,
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardFactionID2,
            child: FoxyEntityPicker(
              delegate: WorldEntityPickerDelegates.dbcFaction,
              placeholder: 'RewardFactionID2',
              controller: vm.rewardFactionId2Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardFactionValue2,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardFactionValue2',
              controller: vm.rewardFactionValue2Controller,
            ),
          ),
          FoxyFormItem(
            label:
                context.t.modules.questTemplate.fields.rewardFactionOverride2,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardFactionOverride2',
              controller: vm.rewardFactionOverride2Controller,
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardFactionID3,
            child: FoxyEntityPicker(
              delegate: WorldEntityPickerDelegates.dbcFaction,
              placeholder: 'RewardFactionID3',
              controller: vm.rewardFactionId3Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardFactionValue3,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardFactionValue3',
              controller: vm.rewardFactionValue3Controller,
            ),
          ),
          FoxyFormItem(
            label:
                context.t.modules.questTemplate.fields.rewardFactionOverride3,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardFactionOverride3',
              controller: vm.rewardFactionOverride3Controller,
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardFactionID4,
            child: FoxyEntityPicker(
              delegate: WorldEntityPickerDelegates.dbcFaction,
              placeholder: 'RewardFactionID4',
              controller: vm.rewardFactionId4Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardFactionValue4,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardFactionValue4',
              controller: vm.rewardFactionValue4Controller,
            ),
          ),
          FoxyFormItem(
            label:
                context.t.modules.questTemplate.fields.rewardFactionOverride4,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardFactionOverride4',
              controller: vm.rewardFactionOverride4Controller,
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardFactionID5,
            child: FoxyEntityPicker(
              delegate: WorldEntityPickerDelegates.dbcFaction,
              placeholder: 'RewardFactionID5',
              controller: vm.rewardFactionId5Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.rewardFactionValue5,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardFactionValue5',
              controller: vm.rewardFactionValue5Controller,
            ),
          ),
          FoxyFormItem(
            label:
                context.t.modules.questTemplate.fields.rewardFactionOverride5,
            child: FoxyNumberInput<int>(
              placeholder: 'RewardFactionOverride5',
              controller: vm.rewardFactionOverride5Controller,
            ),
          ),
        ],
      ),
    ];

    /// 6. Quest text
    final textRows = [
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.logDescription,
            child: FoxyLocalePicker(
              entry: viewModel.persistedKey.value,
              controller: vm.logDescriptionController,
              delegate: QuestLocalePickerDelegates.questTemplateObjectives,
              placeholder: 'LogDescription',
              title: context.t.modules.questTemplate.fields.logDescription,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.questDescription,
            child: FoxyLocalePicker(
              entry: viewModel.persistedKey.value,
              controller: vm.questDescriptionController,
              delegate: QuestLocalePickerDelegates.questTemplateDetails,
              placeholder: 'QuestDescription',
              title: context.t.modules.questTemplate.fields.questDescription,
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.areaDescription,
            child: FoxyLocalePicker(
              entry: viewModel.persistedKey.value,
              controller: vm.areaDescriptionController,
              delegate: QuestLocalePickerDelegates.questTemplateEndText,
              placeholder: 'AreaDescription',
              title: context.t.modules.questTemplate.fields.areaDescription,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.questCompletionLog,
            child: FoxyLocalePicker(
              entry: viewModel.persistedKey.value,
              controller: vm.questCompletionLogController,
              delegate: QuestLocalePickerDelegates.questTemplateCompletedText,
              placeholder: 'QuestCompletionLog',
              title: context.t.modules.questTemplate.fields.questCompletionLog,
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.objectiveText1,
            child: FoxyLocalePicker(
              entry: viewModel.persistedKey.value,
              controller: vm.objectiveText1Controller,
              delegate: QuestLocalePickerDelegates.questTemplateObjectiveText1,
              placeholder: 'ObjectiveText1',
              title: context.t.modules.questTemplate.fields.objectiveText1,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.objectiveText2,
            child: FoxyLocalePicker(
              entry: viewModel.persistedKey.value,
              controller: vm.objectiveText2Controller,
              delegate: QuestLocalePickerDelegates.questTemplateObjectiveText2,
              placeholder: 'ObjectiveText2',
              title: context.t.modules.questTemplate.fields.objectiveText2,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.objectiveText3,
            child: FoxyLocalePicker(
              entry: viewModel.persistedKey.value,
              controller: vm.objectiveText3Controller,
              delegate: QuestLocalePickerDelegates.questTemplateObjectiveText3,
              placeholder: 'ObjectiveText3',
              title: context.t.modules.questTemplate.fields.objectiveText3,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.objectiveText4,
            child: FoxyLocalePicker(
              entry: viewModel.persistedKey.value,
              controller: vm.objectiveText4Controller,
              delegate: QuestLocalePickerDelegates.questTemplateObjectiveText4,
              placeholder: 'ObjectiveText4',
              title: context.t.modules.questTemplate.fields.objectiveText4,
            ),
          ),
        ],
      ),
    ];

    /// 7. Location & misc
    final miscRows = [
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.pOIContinent,
            child: FoxyEntityPicker(
              delegate: ReferenceEntityPickerDelegates.map,
              placeholder: 'POIContinent',
              controller: vm.poiContinentController,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.pOIX,
            child: FoxyNumberInput<double>(
              placeholder: 'POIx',
              controller: vm.poiXController,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.pOIY,
            child: FoxyNumberInput<double>(
              placeholder: 'POIy',
              controller: vm.poiYController,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.pOIPriority,
            child: FoxyNumberInput<int>(
              placeholder: 'POIPriority',
              controller: vm.poiPriorityController,
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.unknown0,
            child: FoxyNumberInput<int>(
              placeholder: 'Unknown0',
              controller: vm.unknown0Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.verifiedBuild,
            child: FoxyNumberInput<int>(
              controller: vm.verifiedBuildController,
              placeholder: 'VerifiedBuild',
            ),
          ),
        ],
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingLg,
      children: [
        FoxyFormSection(
          title: context.t.modules.questTemplate.titles.basicIncentives,
          children: basicRewardRows,
        ),
        FoxyFormSection(
          title: context.t.modules.questTemplate.titles.incentives,
          children: rewardItemRows,
        ),
        FoxyFormSection(
          title: context.t.modules.questTemplate.titles.reputationRewards,
          children: rewardFactionRows,
        ),
        FoxyFormSection(
          title: context.t.modules.questTemplate.titles.taskText,
          children: textRows,
        ),
        FoxyFormSection(
          title: context.t.modules.questTemplate.titles.locationAndOther,
          children: miscRows,
        ),
      ],
    );
  }
}
