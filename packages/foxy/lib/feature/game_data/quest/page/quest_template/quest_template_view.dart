import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/page/quest_template/quest_template_reward_section_view.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/picker/signed_entity_sources.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_signed_entity_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

class QuestTemplateView extends StatelessWidget {
  final QuestTemplateDetailViewModel viewModel;

  const QuestTemplateView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final vm = viewModel;

    /// 1. Basic info
    final basicRows = [
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.itemEntry,
            child: FoxyNumberInput<int>(
              controller: vm.idController,
              placeholder: 'ID',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.logTitle,
            child: FoxyLocalePicker(
              entry: viewModel.persistedKey.value,
              controller: vm.logTitleController,
              delegate: QuestLocalePickerDelegates.questTemplateTitle,
              placeholder: 'LogTitle',
              title: context.t.modules.questTemplate.fields.logTitle,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.questType,
            child: FoxyEnumPicker<int>(
              title: context.t.modules.questTemplate.fields.questType,
              controller: vm.questTypeController,
              options: QuestEnums.questMethodOptions,
              placeholder: 'QuestType',
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.questLevel,
            child: FoxyNumberInput<int>(
              placeholder: 'QuestLevel',
              controller: vm.questLevelController,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.minLevel,
            child: FoxyNumberInput<int>(
              placeholder: 'MinLevel',
              controller: vm.minLevelController,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.suggestedGroupNum,
            child: FoxyNumberInput<int>(
              placeholder: 'SuggestedGroupNum',
              controller: vm.suggestedGroupNumController,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.flags,
            child: FoxyFlagPicker(
              placeholder: 'Flags',
              controller: vm.flagsController,
              flags: QuestFlags.questFlagOptions,
              title: context.t.modules.questTemplate.titles.taskMarker,
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.questSortID,
            // AzerothCore convention: QuestSortID positive = area
            // (AreaTable), negative = quest sort (QuestSort).
            child: FoxySignedEntityPicker(
              controller: vm.questSortIdController,
              placeholder: 'QuestSortID',
              positiveSource: SignedEntitySources.areaTable,
              negativeSource: SignedEntitySources.questSort,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.questInfoID,
            child: FoxyEntityPicker(
              delegate: QuestEntityPickerDelegates.questInfo,
              controller: vm.questInfoIdController,
              placeholder: 'QuestInfoID',
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.startItem,
            child: FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              placeholder: 'StartItem',
              controller: vm.startItemController,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.timeAllowed,
            child: FoxyNumberInput<int>(
              placeholder: 'TimeAllowed',
              controller: vm.timeAllowedController,
            ),
          ),
        ],
      ),
    ];

    /// 1b. Accept conditions
    final acceptConditionRows = [
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.allowableRaces,
            child: FoxyFlagPicker(
              placeholder: 'AllowableRaces',
              controller: vm.allowableRacesController,
              flags: ItemFlags.allowableRaceOptions,
              title: context.t.modules.questTemplate.fields.allowableRaces,
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredFactionId1,
            child: FoxyEntityPicker(
              delegate: WorldEntityPickerDelegates.dbcFaction,
              placeholder: 'RequiredFactionId1',
              controller: vm.requiredFactionId1Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredFactionValue1,
            child: FoxyNumberInput<int>(
              placeholder: 'RequiredFactionValue1',
              controller: vm.requiredFactionValue1Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredFactionId2,
            child: FoxyEntityPicker(
              delegate: WorldEntityPickerDelegates.dbcFaction,
              placeholder: 'RequiredFactionId2',
              controller: vm.requiredFactionId2Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredFactionValue2,
            child: FoxyNumberInput<int>(
              placeholder: 'RequiredFactionValue2',
              controller: vm.requiredFactionValue2Controller,
            ),
          ),
        ],
      ),
    ];

    /// 2. Quest objectives
    final objectiveRows = [
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredNpcOrGo1,
            child: FoxySignedEntityPicker(
              controller: vm.requiredNpcOrGo1Controller,
              placeholder: 'RequiredNpcOrGo1',
              positiveSource: SignedEntitySources.creature,
              negativeSource: SignedEntitySources.gameObject,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredNpcOrGoCount1,
            child: FoxyNumberInput<int>(
              placeholder: 'RequiredNpcOrGoCount1',
              controller: vm.requiredNpcOrGoCount1Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredNpcOrGo2,
            child: FoxySignedEntityPicker(
              controller: vm.requiredNpcOrGo2Controller,
              placeholder: 'RequiredNpcOrGo2',
              positiveSource: SignedEntitySources.creature,
              negativeSource: SignedEntitySources.gameObject,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredNpcOrGoCount2,
            child: FoxyNumberInput<int>(
              placeholder: 'RequiredNpcOrGoCount2',
              controller: vm.requiredNpcOrGoCount2Controller,
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredNpcOrGo3,
            child: FoxySignedEntityPicker(
              controller: vm.requiredNpcOrGo3Controller,
              placeholder: 'RequiredNpcOrGo3',
              positiveSource: SignedEntitySources.creature,
              negativeSource: SignedEntitySources.gameObject,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredNpcOrGoCount3,
            child: FoxyNumberInput<int>(
              placeholder: 'RequiredNpcOrGoCount3',
              controller: vm.requiredNpcOrGoCount3Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredNpcOrGo4,
            child: FoxySignedEntityPicker(
              controller: vm.requiredNpcOrGo4Controller,
              placeholder: 'RequiredNpcOrGo4',
              positiveSource: SignedEntitySources.creature,
              negativeSource: SignedEntitySources.gameObject,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredNpcOrGoCount4,
            child: FoxyNumberInput<int>(
              placeholder: 'RequiredNpcOrGoCount4',
              controller: vm.requiredNpcOrGoCount4Controller,
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredItemId1,
            child: FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              placeholder: 'RequiredItemId1',
              controller: vm.requiredItemId1Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredItemCount1,
            child: FoxyNumberInput<int>(
              placeholder: 'RequiredItemCount1',
              controller: vm.requiredItemCount1Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredItemId2,
            child: FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              placeholder: 'RequiredItemId2',
              controller: vm.requiredItemId2Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredItemCount2,
            child: FoxyNumberInput<int>(
              placeholder: 'RequiredItemCount2',
              controller: vm.requiredItemCount2Controller,
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredItemId3,
            child: FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              placeholder: 'RequiredItemId3',
              controller: vm.requiredItemId3Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredItemCount3,
            child: FoxyNumberInput<int>(
              placeholder: 'RequiredItemCount3',
              controller: vm.requiredItemCount3Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredItemId4,
            child: FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              placeholder: 'RequiredItemId4',
              controller: vm.requiredItemId4Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredItemCount4,
            child: FoxyNumberInput<int>(
              placeholder: 'RequiredItemCount4',
              controller: vm.requiredItemCount4Controller,
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredItemId5,
            child: FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              placeholder: 'RequiredItemId5',
              controller: vm.requiredItemId5Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredItemCount5,
            child: FoxyNumberInput<int>(
              placeholder: 'RequiredItemCount5',
              controller: vm.requiredItemCount5Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredItemId6,
            child: FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              placeholder: 'RequiredItemId6',
              controller: vm.requiredItemId6Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredItemCount6,
            child: FoxyNumberInput<int>(
              placeholder: 'RequiredItemCount6',
              controller: vm.requiredItemCount6Controller,
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.requiredPlayerKills,
            child: FoxyNumberInput<int>(
              placeholder: 'RequiredPlayerKills',
              controller: vm.requiredPlayerKillsController,
            ),
          ),
        ],
      ),
    ];

    /// 4b. Quest item drops
    final itemDropRows = [
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.itemDrop1,
            child: FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              placeholder: 'ItemDrop1',
              controller: vm.itemDrop1Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.itemDropQuantity1,
            child: FoxyNumberInput<int>(
              placeholder: 'ItemDropQuantity1',
              controller: vm.itemDropQuantity1Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.itemDrop2,
            child: FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              placeholder: 'ItemDrop2',
              controller: vm.itemDrop2Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.itemDropQuantity2,
            child: FoxyNumberInput<int>(
              placeholder: 'ItemDropQuantity2',
              controller: vm.itemDropQuantity2Controller,
            ),
          ),
        ],
      ),
      FoxyFormRow.detail(
        children: [
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.itemDrop3,
            child: FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              placeholder: 'ItemDrop3',
              controller: vm.itemDrop3Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.itemDropQuantity3,
            child: FoxyNumberInput<int>(
              placeholder: 'ItemDropQuantity3',
              controller: vm.itemDropQuantity3Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.itemDrop4,
            child: FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemTemplate,
              placeholder: 'ItemDrop4',
              controller: vm.itemDrop4Controller,
            ),
          ),
          FoxyFormItem(
            label: context.t.modules.questTemplate.fields.itemDropQuantity4,
            child: FoxyNumberInput<int>(
              placeholder: 'ItemDropQuantity4',
              controller: vm.itemDropQuantity4Controller,
            ),
          ),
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
              title: context.t.modules.questTemplate.titles.accessConditions,
              children: acceptConditionRows,
            ),
            FoxyFormSection(
              title: context.t.modules.questTemplate.titles.missionObjective,
              children: objectiveRows,
            ),
            FoxyFormSection(
              title: context.t.modules.questTemplate.titles.missionSDown,
              children: itemDropRows,
            ),
            QuestTemplateRewardSectionView(viewModel: viewModel),
          ],
        ),
      ),
    );
  }
}
