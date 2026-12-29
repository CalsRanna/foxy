import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/view_model/item_random_properties_detail_view_model.dart';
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

class ItemRandomPropertiesView extends StatelessWidget {
  final ItemRandomPropertiesDetailViewModel viewModel;

  const ItemRandomPropertiesView({super.key, required this.viewModel});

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

  Widget _buildBasicSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.common.basicInfo,
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.itemRandomProperties.fields.id,
              child: FoxyNumberInput<int>(
                controller: viewModel.idController,
                placeholder: 'ID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.itemRandomProperties.fields.nameLangZhCN,
              child: SignalBuilder(
                builder: (_) {
                  final id = viewModel.persistedKey.value;
                  return FoxyLocalePicker(
                    entry: id,
                    controller: viewModel.nameLangZhCNController,
                    title: context
                        .t
                        .modules
                        .itemRandomProperties
                        .titles
                        .localizationOfRandomAttributeNames,
                    placeholder: 'Name_lang_zhCN',
                    delegate:
                        ItemLocalePickerDelegates.dbcItemRandomPropertiesName,
                    onSaved: viewModel.applyNameLocales,
                  );
                },
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.itemRandomProperties.fields.name,
              child: FoxyStringInput(
                controller: viewModel.nameController,
                placeholder: 'Name',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildEnchantmentSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.modules.itemRandomProperties.titles.auxiliaryEffect,
      children: [
        FoxyFormRow.detail(
          children: [
            _enchantmentField(
              context.t.modules.itemRandomProperties.fields.enchanting0,
              'Enchantment0',
              viewModel.enchantment0Controller,
            ),
            _enchantmentField(
              context.t.modules.itemRandomProperties.fields.enchanting1,
              'Enchantment1',
              viewModel.enchantment1Controller,
            ),
            _enchantmentField(
              context.t.modules.itemRandomProperties.fields.enchanting2,
              'Enchantment2',
              viewModel.enchantment2Controller,
            ),
            _enchantmentField(
              context.t.modules.itemRandomProperties.fields.enchanting3,
              'Enchantment3',
              viewModel.enchantment3Controller,
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            _enchantmentField(
              context.t.modules.itemRandomProperties.fields.enchanting4,
              'Enchantment4',
              viewModel.enchantment4Controller,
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
