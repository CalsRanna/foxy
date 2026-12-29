import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/entity/item_enchantment_template_entity.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/view_model/item_enchantment_template_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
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
      onSave: viewModel.persist,
      child: SignalBuilder(builder: (_) => _buildBody(context)),
    );
  }

  Widget _buildBody(BuildContext context) {
    final entryInput = FoxyFormItem(
      label: context.t.modules.itemEnchantmentTemplate.fields.entry,
      child: FoxyNumberInput<int>(
        placeholder: 'entry',
        controller: viewModel.entryController,
      ),
    );
    final enchInput = _buildEnchInput(context, viewModel.referenceKind.value);
    final chanceInput = FoxyFormItem(
      label: context.t.modules.itemEnchantmentTemplate.fields.chance,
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
            title: context.t.common.basicInfo,
            children: [
              FoxyFormRow.detail(
                children: [entryInput, enchInput, chanceInput],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEnchInput(
    BuildContext context,
    ItemEnchantmentReferenceKind referenceKind,
  ) {
    return switch (referenceKind) {
      ItemEnchantmentReferenceKind.randomProperty => FoxyFormItem(
        label: context.t.modules.itemEnchantmentTemplate.fields.ench,
        // The owning item's RandomProperty selects this DBC, outside this row.
        // ignore: foxy_lint/picker_field_requires_meaning
        child: FoxyEntityPicker(
          key: const ValueKey(ItemEnchantmentReferenceKind.randomProperty),
          delegate: ItemEntityPickerDelegates.itemRandomProperties,
          controller: viewModel.enchController,
          placeholder: 'ench',
        ),
      ),
      ItemEnchantmentReferenceKind.randomSuffix => FoxyFormItem(
        label: context.t.modules.itemEnchantmentTemplate.fields.randomSuffix,
        // The owning item's RandomSuffix selects this DBC, outside this row.
        // ignore: foxy_lint/picker_field_requires_meaning
        child: FoxyEntityPicker(
          key: const ValueKey(ItemEnchantmentReferenceKind.randomSuffix),
          delegate: ItemEntityPickerDelegates.itemRandomSuffix,
          controller: viewModel.enchController,
          placeholder: 'ench',
        ),
      ),
      ItemEnchantmentReferenceKind.unbound ||
      ItemEnchantmentReferenceKind.conflict => FoxyFormItem(
        label: context.t.modules.itemEnchantmentTemplate.fields.affixId,
        child: FoxyNumberInput<int>(
          placeholder: 'ench',
          controller: viewModel.enchController,
        ),
      ),
    };
  }
}
