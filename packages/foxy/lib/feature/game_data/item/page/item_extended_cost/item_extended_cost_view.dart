import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/view_model/item_extended_cost_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

class ItemExtendedCostView extends StatelessWidget {
  final ItemExtendedCostDetailViewModel viewModel;

  const ItemExtendedCostView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    /// Basic
    final idInput = FoxyFormItem(
      label: '编号',
      child: FoxyNumberInput<int>(
        placeholder: 'ID',
        controller: viewModel.idController,
      ),
    );
    final honorPointsInput = FoxyFormItem(
      label: '荣誉点数',
      child: FoxyNumberInput<int>(
        placeholder: 'HonorPoints',
        controller: viewModel.honorPointsController,
      ),
    );
    final arenaPointsInput = FoxyFormItem(
      label: '竞技场点数',
      child: FoxyNumberInput<int>(
        placeholder: 'ArenaPoints',
        controller: viewModel.arenaPointsController,
      ),
    );
    final arenaBracketInput = FoxyFormItem(
      label: '竞技场赛制',
      child: FoxyEnumPicker<int>(
        title: '竞技场赛制',
        controller: viewModel.arenaBracketController,
        options: ItemExtendedCostConstants.arenaSlotOptions,
        placeholder: 'ArenaBracket',
      ),
    );

    /// Other
    final requiredArenaRatingInput = FoxyFormItem(
      label: '所需评级',
      child: FoxyNumberInput<int>(
        placeholder: 'RequiredArenaRating',
        controller: viewModel.requiredArenaRatingController,
      ),
    );
    final itemPurchaseGroupInput = FoxyFormItem(
      label: '物品购买组',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemPurchaseGroup,
        controller: viewModel.itemPurchaseGroupController,
        placeholder: 'ItemPurchaseGroup',
      ),
    );

    /// ItemID + ItemCount
    final itemID0Input = FoxyFormItem(
      label: '物品 ID 0',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        controller: viewModel.itemID0Controller,
        placeholder: 'ItemID0',
      ),
    );
    final itemCount0Input = FoxyFormItem(
      label: '物品计数 0',
      child: FoxyNumberInput<int>(
        placeholder: 'ItemCount0',
        controller: viewModel.itemCount0Controller,
      ),
    );
    final itemID1Input = FoxyFormItem(
      label: '物品 ID 1',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        controller: viewModel.itemID1Controller,
        placeholder: 'ItemID1',
      ),
    );
    final itemCount1Input = FoxyFormItem(
      label: '物品计数 1',
      child: FoxyNumberInput<int>(
        placeholder: 'ItemCount1',
        controller: viewModel.itemCount1Controller,
      ),
    );
    final itemID2Input = FoxyFormItem(
      label: '物品 ID 2',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        controller: viewModel.itemID2Controller,
        placeholder: 'ItemID2',
      ),
    );
    final itemCount2Input = FoxyFormItem(
      label: '物品计数 2',
      child: FoxyNumberInput<int>(
        placeholder: 'ItemCount2',
        controller: viewModel.itemCount2Controller,
      ),
    );
    final itemID3Input = FoxyFormItem(
      label: '物品 ID 3',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        controller: viewModel.itemID3Controller,
        placeholder: 'ItemID3',
      ),
    );
    final itemCount3Input = FoxyFormItem(
      label: '物品计数 3',
      child: FoxyNumberInput<int>(
        placeholder: 'ItemCount3',
        controller: viewModel.itemCount3Controller,
      ),
    );
    final itemID4Input = FoxyFormItem(
      label: '物品 ID 4',
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        controller: viewModel.itemID4Controller,
        placeholder: 'ItemID4',
      ),
    );
    final itemCount4Input = FoxyFormItem(
      label: '物品计数 4',
      child: FoxyNumberInput<int>(
        placeholder: 'ItemCount4',
        controller: viewModel.itemCount4Controller,
      ),
    );

    /// 1. Basic info
    final basicRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: idInput),
          Expanded(child: honorPointsInput),
          Expanded(child: arenaPointsInput),
          Expanded(child: arenaBracketInput),
        ],
      ),
    ];

    /// 2. Required items
    final itemRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: itemID0Input),
          Expanded(child: itemCount0Input),
          Expanded(child: itemID1Input),
          Expanded(child: itemCount1Input),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: itemID2Input),
          Expanded(child: itemCount2Input),
          Expanded(child: itemID3Input),
          Expanded(child: itemCount3Input),
        ],
      ),
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: itemID4Input),
          Expanded(child: itemCount4Input),
          const Expanded(child: SizedBox()),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];

    /// 3. Arena requirements & purchase group
    final requirementRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: requiredArenaRatingInput),
          Expanded(child: itemPurchaseGroupInput),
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
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingLg,
          children: [
            FoxyFormSection(title: '基本信息', children: basicRows),
            FoxyFormSection(title: '所需物品', children: itemRows),
            FoxyFormSection(title: '限制与购买组', children: requirementRows),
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
