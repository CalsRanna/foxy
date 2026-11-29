import 'package:flutter/material.dart';
import 'package:foxy/entity/item_enchantment_template_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/view_model/item_enchantment_template_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_form_scope.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_entity_picker_delegates.dart';
import 'package:foxy/widget/picker/foxy_entity_picker.dart';
import 'package:foxy/widget/picker/foxy_enum_picker.dart';
import 'package:foxy_widget/foxy_widget.dart';

class ItemEnchantmentTemplateView extends StatelessWidget {
  static const _kindOptions = <int, String>{0: '随机属性', 1: '随机后缀'};

  final ItemEnchantmentTemplateDetailViewModel viewModel;

  const ItemEnchantmentTemplateView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final entryInput = FoxyFormItem(
      label: '附魔组 ID',
      child: FoxyNumberInput<int>(
        placeholder: 'entry',
        controller: viewModel.entryController,
      ),
    );
    final kindInput = FoxyFormItem(
      label: '词缀类型',
      child: FoxyEnumPicker<int>(
        title: '附魔词缀类型',
        controller: viewModel.kindController,
        options: _kindOptions,
        placeholder: 'ItemRandomProperties / ItemRandomSuffix',
      ),
    );
    final enchInput = ListenableBuilder(
      listenable: viewModel.kindController.controller,
      builder: (_, _) {
        final kind = viewModel.kind;
        return FoxyFormItem(
          label: kind == ItemEnchantmentKind.randomProperty
              ? '随机属性词缀'
              : '随机后缀词缀',
          child: kind == ItemEnchantmentKind.randomProperty
              ? FoxyEntityPicker(
                  key: const ValueKey(ItemEnchantmentKind.randomProperty),
                  delegate: FoxyEntityPickerDelegates.itemRandomProperties,
                  controller: viewModel.enchController,
                  placeholder: 'ench',
                )
              : FoxyEntityPicker(
                  key: const ValueKey(ItemEnchantmentKind.randomSuffix),
                  delegate: FoxyEntityPickerDelegates.itemRandomSuffix,
                  controller: viewModel.enchController,
                  placeholder: 'ench',
                ),
        );
      },
    );
    final chanceInput = FoxyFormItem(
      label: '几率',
      child: FoxyNumberInput<double>(
        placeholder: 'chance',
        controller: viewModel.chanceController,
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
          spacing: 16,
          children: [
            FoxyFormSection(
              title: '基本信息',
              children: [
                Row(
                  spacing: 8,
                  children: [
                    Expanded(child: entryInput),
                    Expanded(child: kindInput),
                    Expanded(child: enchInput),
                    Expanded(child: chanceInput),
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
      DialogUtil.instance.success('随机附魔数据已保存');
    } catch (error) {
      if (!context.mounted) return;
      DialogUtil.instance.error('保存失败：${FoxyExceptions.message(error)}');
    }
  }
}
