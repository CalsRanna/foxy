import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/view_model/currency_type_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_form_scope.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_entity_picker_delegates.dart';
import 'package:foxy/widget/picker/foxy_entity_picker.dart';
import 'package:foxy_widget/foxy_widget.dart';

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
        delegate: FoxyEntityPickerDelegates.itemTemplate,
      ),
    );
    final categoryIdInput = FoxyFormItem(
      label: '货币分类',
      child: FoxyEntityPicker(
        placeholder: 'CategoryID',
        controller: viewModel.categoryIdController,
        delegate: FoxyEntityPickerDelegates.currencyCategory,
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
      onSave: () => _persist(context),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxySpacing.md,
          children: [
            FoxyFormSection(
              title: '基本信息',
              children: [
                Row(
                  spacing: FoxySpacing.sm,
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
