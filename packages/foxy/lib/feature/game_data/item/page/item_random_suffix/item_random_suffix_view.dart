import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/view_model/item_random_suffix_detail_view_model.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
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
      onSave: () => _persist(context),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingLg,
          children: [_buildBasicSection(), _buildEnchantmentSection()],
        ),
      ),
    );
  }

  Widget _allocationField(
    String label,
    String placeholder,
    IntFieldController controller,
  ) {
    return Expanded(
      child: FoxyFormItem(
        label: label,
        child: FoxyNumberInput<int>(
          controller: controller,
          placeholder: placeholder,
        ),
      ),
    );
  }

  Widget _buildBasicSection() {
    return FoxyFormSection(
      title: '基本信息',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '编号',
                child: FoxyNumberInput<int>(
                  controller: viewModel.idController,
                  placeholder: 'ID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '名称',
                child: SignalBuilder(
                  builder: (_) {
                    final id = viewModel.persistedKey.value;
                    return FoxyLocalePicker(
                      entry: id,
                      controller: viewModel.nameLangZhCNController,
                      title: '随机后缀名称本地化',
                      placeholder: 'Name_lang_zhCN',
                      delegate:
                          ItemLocalePickerDelegates.dbcItemRandomSuffixName,
                      onSaved: viewModel.applyNameLocales,
                    );
                  },
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '内部名称',
                child: FoxyStringInput(
                  controller: viewModel.internalNameController,
                  placeholder: 'InternalName',
                ),
              ),
            ),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  Widget _buildEnchantmentSection() {
    return FoxyFormSection(
      title: '附魔与权重',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            _enchantmentField(
              '附魔 0',
              'Enchantment0',
              viewModel.enchantment0Controller,
            ),
            _allocationField(
              '权重 0',
              'AllocationPct0',
              viewModel.allocationPct0Controller,
            ),
            _enchantmentField(
              '附魔 1',
              'Enchantment1',
              viewModel.enchantment1Controller,
            ),
            _allocationField(
              '权重 1',
              'AllocationPct1',
              viewModel.allocationPct1Controller,
            ),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            _enchantmentField(
              '附魔 2',
              'Enchantment2',
              viewModel.enchantment2Controller,
            ),
            _allocationField(
              '权重 2',
              'AllocationPct2',
              viewModel.allocationPct2Controller,
            ),
            _enchantmentField(
              '附魔 3',
              'Enchantment3',
              viewModel.enchantment3Controller,
            ),
            _allocationField(
              '权重 3',
              'AllocationPct3',
              viewModel.allocationPct3Controller,
            ),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            _enchantmentField(
              '附魔 4',
              'Enchantment4',
              viewModel.enchantment4Controller,
            ),
            _allocationField(
              '权重 4',
              'AllocationPct4',
              viewModel.allocationPct4Controller,
            ),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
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
    return Expanded(
      child: FoxyFormItem(
        label: label,
        child: FoxyEntityPicker(
          delegate: SpellEntityPickerDelegates.spellItemEnchantment,
          controller: controller,
          placeholder: placeholder,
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
