import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/entity/item_enchantment_template_entity.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/view_model/item_enchantment_template_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class ItemEnchantmentTemplateView extends StatelessWidget {
  final ItemEnchantmentTemplateDetailViewModel viewModel;

  const ItemEnchantmentTemplateView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: () => _persist(context),
      child: SignalBuilder(builder: (_) => _buildBody()),
    );
  }

  Widget _buildBody() {
    final entryInput = FoxyFormItem(
      label: '附魔组 ID',
      child: FoxyNumberInput<int>(
        placeholder: 'entry',
        controller: viewModel.entryController,
      ),
    );
    final enchInput = _buildEnchInput(viewModel.referenceKind.value);
    final chanceInput = FoxyFormItem(
      label: '几率(%)',
      child: FoxyNumberInput<double>(
        placeholder: 'chance',
        controller: viewModel.chanceController,
      ),
    );

    return SingleChildScrollView(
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
                  Expanded(child: entryInput),
                  Expanded(child: enchInput),
                  Expanded(child: chanceInput),
                  const Expanded(child: SizedBox()),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEnchInput(ItemEnchantmentReferenceKind referenceKind) {
    return switch (referenceKind) {
      ItemEnchantmentReferenceKind.randomProperty => FoxyFormItem(
        label: '随机属性词缀',
        child: FoxyEntityPicker(
          key: const ValueKey(ItemEnchantmentReferenceKind.randomProperty),
          delegate: ItemEntityPickerDelegates.itemRandomProperties,
          controller: viewModel.enchController,
          placeholder: 'ench',
        ),
      ),
      ItemEnchantmentReferenceKind.randomSuffix => FoxyFormItem(
        label: '随机后缀词缀',
        child: FoxyEntityPicker(
          key: const ValueKey(ItemEnchantmentReferenceKind.randomSuffix),
          delegate: ItemEntityPickerDelegates.itemRandomSuffix,
          controller: viewModel.enchController,
          placeholder: 'ench',
        ),
      ),
      ItemEnchantmentReferenceKind.unbound ||
      ItemEnchantmentReferenceKind.conflict => FoxyFormItem(
        label: '词缀 ID',
        child: FoxyNumberInput<int>(
          placeholder: 'ench',
          controller: viewModel.enchController,
        ),
      ),
    };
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
