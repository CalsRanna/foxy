import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/view_model/gem_property_detail_view_model.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

class GemPropertyView extends StatelessWidget {
  final GemPropertyDetailViewModel viewModel;

  const GemPropertyView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final idInput = FoxyFormItem(
      label: context.t.modules.gemProperty.fields.id,
      child: FoxyNumberInput<int>(
        placeholder: 'ID',
        controller: viewModel.idController,
      ),
    );
    final enchantIdInput = FoxyFormItem(
      label: context.t.modules.gemProperty.fields.enchantID,
      child: FoxyEntityPicker(
        placeholder: 'Enchant_ID',
        controller: viewModel.enchantIdController,
        delegate: SpellEntityPickerDelegates.spellItemEnchantment,
      ),
    );
    final maxcountInvInput = FoxyFormItem(
      label: context.t.modules.gemProperty.fields.maxcountinv,
      child: FoxyNumberInput<int>(
        placeholder: 'Maxcount_inv',
        controller: viewModel.maxCountInvController,
      ),
    );
    final maxcountItemInput = FoxyFormItem(
      label: context.t.modules.gemProperty.fields.maxcountitem,
      child: FoxyNumberInput<int>(
        placeholder: 'Maxcount_item',
        controller: viewModel.maxCountItemController,
      ),
    );
    final typeInput = FoxyFormItem(
      label: context.t.modules.gemProperty.fields.type,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.gemProperty.fields.type,
        controller: viewModel.typeController,
        options: GemPropertyConstants.gemPropertyColorOptions,
        placeholder: 'Type',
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
              title: context.t.common.basicInfo,
              children: [
                FoxyFormRow.detail(
                  children: [
                    idInput,
                    enchantIdInput,
                    maxcountInvInput,
                    maxcountItemInput,
                  ],
                ),
                FoxyFormRow.detail(children: [typeInput]),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
