import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/view_model/item_extended_cost_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

class ItemExtendedCostView extends StatelessWidget {
  final ItemExtendedCostDetailViewModel viewModel;

  const ItemExtendedCostView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    /// Basic
    final idInput = FoxyFormItem(
      label: context.t.modules.itemExtendedCost.fields.id,
      child: FoxyNumberInput<int>(
        placeholder: 'ID',
        controller: viewModel.idController,
      ),
    );
    final honorPointsInput = FoxyFormItem(
      label: context.t.modules.itemExtendedCost.fields.honorPoints,
      child: FoxyNumberInput<int>(
        placeholder: 'HonorPoints',
        controller: viewModel.honorPointsController,
      ),
    );
    final arenaPointsInput = FoxyFormItem(
      label: context.t.modules.itemExtendedCost.fields.arenaPoints,
      child: FoxyNumberInput<int>(
        placeholder: 'ArenaPoints',
        controller: viewModel.arenaPointsController,
      ),
    );
    final arenaBracketInput = FoxyFormItem(
      label: context.t.modules.itemExtendedCost.fields.arenaBracket,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.itemExtendedCost.fields.arenaBracket,
        controller: viewModel.arenaBracketController,
        options: ItemExtendedCostConstants.arenaSlotOptions,
        placeholder: 'ArenaBracket',
      ),
    );

    /// Other
    final requiredArenaRatingInput = FoxyFormItem(
      label: context.t.modules.itemExtendedCost.fields.requiredArenaRating,
      child: FoxyNumberInput<int>(
        placeholder: 'RequiredArenaRating',
        controller: viewModel.requiredArenaRatingController,
      ),
    );
    final itemPurchaseGroupInput = FoxyFormItem(
      label: context.t.modules.itemExtendedCost.fields.itemPurchaseGroup,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemPurchaseGroup,
        controller: viewModel.itemPurchaseGroupController,
        placeholder: 'ItemPurchaseGroup',
      ),
    );

    /// ItemID + ItemCount
    final itemID0Input = FoxyFormItem(
      label: context.t.modules.itemExtendedCost.fields.itemID0,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        controller: viewModel.itemID0Controller,
        placeholder: 'ItemID0',
      ),
    );
    final itemCount0Input = FoxyFormItem(
      label: context.t.modules.itemExtendedCost.fields.itemCount0,
      child: FoxyNumberInput<int>(
        placeholder: 'ItemCount0',
        controller: viewModel.itemCount0Controller,
      ),
    );
    final itemID1Input = FoxyFormItem(
      label: context.t.modules.itemExtendedCost.fields.itemID1,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        controller: viewModel.itemID1Controller,
        placeholder: 'ItemID1',
      ),
    );
    final itemCount1Input = FoxyFormItem(
      label: context.t.modules.itemExtendedCost.fields.itemCount1,
      child: FoxyNumberInput<int>(
        placeholder: 'ItemCount1',
        controller: viewModel.itemCount1Controller,
      ),
    );
    final itemID2Input = FoxyFormItem(
      label: context.t.modules.itemExtendedCost.fields.itemID2,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        controller: viewModel.itemID2Controller,
        placeholder: 'ItemID2',
      ),
    );
    final itemCount2Input = FoxyFormItem(
      label: context.t.modules.itemExtendedCost.fields.itemCount2,
      child: FoxyNumberInput<int>(
        placeholder: 'ItemCount2',
        controller: viewModel.itemCount2Controller,
      ),
    );
    final itemID3Input = FoxyFormItem(
      label: context.t.modules.itemExtendedCost.fields.itemID3,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        controller: viewModel.itemID3Controller,
        placeholder: 'ItemID3',
      ),
    );
    final itemCount3Input = FoxyFormItem(
      label: context.t.modules.itemExtendedCost.fields.itemCount3,
      child: FoxyNumberInput<int>(
        placeholder: 'ItemCount3',
        controller: viewModel.itemCount3Controller,
      ),
    );
    final itemID4Input = FoxyFormItem(
      label: context.t.modules.itemExtendedCost.fields.itemID4,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        controller: viewModel.itemID4Controller,
        placeholder: 'ItemID4',
      ),
    );
    final itemCount4Input = FoxyFormItem(
      label: context.t.modules.itemExtendedCost.fields.itemCount4,
      child: FoxyNumberInput<int>(
        placeholder: 'ItemCount4',
        controller: viewModel.itemCount4Controller,
      ),
    );

    /// 1. Basic info
    final basicRows = [
      FoxyFormRow.detail(
        children: [
          idInput,
          honorPointsInput,
          arenaPointsInput,
          arenaBracketInput,
        ],
      ),
    ];

    /// 2. Required items
    final itemRows = [
      FoxyFormRow.detail(
        children: [
          itemID0Input,
          itemCount0Input,
          itemID1Input,
          itemCount1Input,
        ],
      ),
      FoxyFormRow.detail(
        children: [
          itemID2Input,
          itemCount2Input,
          itemID3Input,
          itemCount3Input,
        ],
      ),
      FoxyFormRow.detail(children: [itemID4Input, itemCount4Input]),
    ];

    /// 3. Arena requirements & purchase group
    final requirementRows = [
      FoxyFormRow.detail(
        children: [requiredArenaRatingInput, itemPurchaseGroupInput],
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
              title: context.t.modules.itemExtendedCost.titles.itemsRequired,
              children: itemRows,
            ),
            FoxyFormSection(
              title: context
                  .t
                  .modules
                  .itemExtendedCost
                  .titles
                  .restrictionsAndPurchaseGroup,
              children: requirementRows,
            ),
          ],
        ),
      ),
    );
  }
}
