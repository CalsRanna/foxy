import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/view_model/item_random_suffix_detail_view_model.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class ItemRandomSuffixView extends StatelessWidget {
  final ItemRandomSuffixDetailViewModel viewModel;

  const ItemRandomSuffixView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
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
            _buildBasicSection(context),
            _buildEnchantmentSection(context),
          ],
        ),
      ),
    );
  }

  Widget _allocationField(
    String label,
    String placeholder,
    IntFieldController controller,
  ) {
    return FoxyFormItem(
      label: label,
      child: FoxyNumberInput<int>(
        controller: controller,
        placeholder: placeholder,
      ),
    );
  }

  Widget _buildBasicSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.common.basicInfo,
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.itemRandomSuffix.fields.id,
              child: FoxyNumberInput<int>(
                controller: viewModel.idController,
                placeholder: 'ID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.itemRandomSuffix.fields.nameLangZhCN,
              child: SignalBuilder(
                builder: (_) {
                  final id = viewModel.persistedKey.value;
                  return FoxyLocalePicker(
                    entry: id,
                    controller: viewModel.nameLangZhCNController,
                    title: context
                        .t
                        .modules
                        .itemRandomSuffix
                        .titles
                        .randomSuffixNameLocalizes,
                    placeholder: 'Name_lang_zhCN',
                    delegate: ItemLocalePickerDelegates.dbcItemRandomSuffixName,
                    onSaved: viewModel.applyNameLocales,
                  );
                },
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.itemRandomSuffix.fields.internalName,
              child: FoxyStringInput(
                controller: viewModel.internalNameController,
                placeholder: 'InternalName',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildEnchantmentSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.modules.itemRandomSuffix.titles.enchantmentsAndWeights,
      children: [
        FoxyFormRow.detail(
          children: [
            _enchantmentField(
              context.t.modules.itemRandomSuffix.fields.enchanting0,
              'Enchantment0',
              viewModel.enchantment0Controller,
            ),
            _allocationField(
              context.t.modules.itemRandomSuffix.fields.value0,
              'AllocationPct0',
              viewModel.allocationPct0Controller,
            ),
            _enchantmentField(
              context.t.modules.itemRandomSuffix.fields.enchanting1,
              'Enchantment1',
              viewModel.enchantment1Controller,
            ),
            _allocationField(
              context.t.modules.itemRandomSuffix.fields.value1,
              'AllocationPct1',
              viewModel.allocationPct1Controller,
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            _enchantmentField(
              context.t.modules.itemRandomSuffix.fields.enchanting2,
              'Enchantment2',
              viewModel.enchantment2Controller,
            ),
            _allocationField(
              context.t.modules.itemRandomSuffix.fields.value2,
              'AllocationPct2',
              viewModel.allocationPct2Controller,
            ),
            _enchantmentField(
              context.t.modules.itemRandomSuffix.fields.enchanting3,
              'Enchantment3',
              viewModel.enchantment3Controller,
            ),
            _allocationField(
              context.t.modules.itemRandomSuffix.fields.value3,
              'AllocationPct3',
              viewModel.allocationPct3Controller,
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            _enchantmentField(
              context.t.modules.itemRandomSuffix.fields.enchanting4,
              'Enchantment4',
              viewModel.enchantment4Controller,
            ),
            _allocationField(
              context.t.modules.itemRandomSuffix.fields.value4,
              'AllocationPct4',
              viewModel.allocationPct4Controller,
            ),
          ],
        ),
      ],
    );
  }

  Widget _enchantmentField(
    String label,
    String placeholder,
    IntFieldController controller,
  ) {
    return FoxyFormItem(
      label: label,
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spellItemEnchantment,
        controller: controller,
        placeholder: placeholder,
      ),
    );
  }
}
