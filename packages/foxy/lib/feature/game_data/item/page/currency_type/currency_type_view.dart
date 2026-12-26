import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/view_model/currency_type_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_ui/foxy_ui.dart';

class CurrencyTypeView extends StatelessWidget {
  final CurrencyTypeDetailViewModel viewModel;

  const CurrencyTypeView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final idInput = FoxyFormItem(
      label: '编号',
      child: FoxyNumberInput<int>(
        placeholder: 'ID',
        controller: viewModel.idController,
      ),
    );
    final itemIdInput = FoxyFormItem(
      label: '货币物品',
      child: FoxyEntityPicker(
        placeholder: 'ItemID',
        controller: viewModel.itemIdController,
        delegate: ItemEntityPickerDelegates.itemTemplate,
      ),
    );
    final categoryIdInput = FoxyFormItem(
      label: '货币分类',
      child: FoxyEntityPicker(
        placeholder: 'CategoryID',
        controller: viewModel.categoryIdController,
        delegate: ItemEntityPickerDelegates.currencyCategory,
      ),
    );
    final bitIndexInput = FoxyFormItem(
      label: '位索引',
      child: FoxyNumberInput<int>(
        placeholder: 'BitIndex',
        controller: viewModel.bitIndexController,
      ),
    );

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
              title: '基本信息',
              children: [
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(child: idInput),
                    Expanded(child: itemIdInput),
                    Expanded(child: categoryIdInput),
                    Expanded(child: bitIndexInput),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
