import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/picker/item_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/view_model/item_set_detail_view_model.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class ItemSetView extends StatelessWidget {
  final ItemSetDetailViewModel viewModel;

  const ItemSetView({super.key, required this.viewModel});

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
          children: [_buildBasicInfo(), _buildItemIds(), _buildSetEffects()],
        ),
      ),
    );
  }

  Widget _buildBasicInfo() {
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
                  placeholder: 'ID',
                  controller: viewModel.idController,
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
                      title: '套装名称本地化',
                      placeholder: 'Name_lang_zhCN',
                      delegate: ItemLocalePickerDelegates.dbcItemSetName,
                      onSaved: viewModel.applyNameLocales,
                    );
                  },
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '需求技能',
                child: FoxyEntityPicker(
                  delegate: SpellEntityPickerDelegates.skillLine,
                  placeholder: 'RequiredSkill',
                  controller: viewModel.requiredSkillController,
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '需求技能等级',
                child: FoxyNumberInput<int>(
                  placeholder: 'RequiredSkillRank',
                  controller: viewModel.requiredSkillRankController,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildItemIds() {
    return FoxyFormSection(
      title: '套装物品',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            _itemField('物品 0', 'ItemID0', viewModel.itemId0Controller),
            _itemField('物品 1', 'ItemID1', viewModel.itemId1Controller),
            _itemField('物品 2', 'ItemID2', viewModel.itemId2Controller),
            _itemField('物品 3', 'ItemID3', viewModel.itemId3Controller),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            _itemField('物品 4', 'ItemID4', viewModel.itemId4Controller),
            _itemField('物品 5', 'ItemID5', viewModel.itemId5Controller),
            _itemField('物品 6', 'ItemID6', viewModel.itemId6Controller),
            _itemField('物品 7', 'ItemID7', viewModel.itemId7Controller),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            _itemField('物品 8', 'ItemID8', viewModel.itemId8Controller),
            _itemField('物品 9', 'ItemID9', viewModel.itemId9Controller),
            _itemField('物品 10', 'ItemID10', viewModel.itemId10Controller),
            _itemField('物品 11', 'ItemID11', viewModel.itemId11Controller),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            _itemField('物品 12', 'ItemID12', viewModel.itemId12Controller),
            _itemField('物品 13', 'ItemID13', viewModel.itemId13Controller),
            _itemField('物品 14', 'ItemID14', viewModel.itemId14Controller),
            _itemField('物品 15', 'ItemID15', viewModel.itemId15Controller),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            _itemField('物品 16', 'ItemID16', viewModel.itemId16Controller),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  Widget _buildSetEffects() {
    return FoxyFormSection(
      title: '套装效果',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            _spellField('法术 0', 'SetSpellID0', viewModel.setSpellId0Controller),
            _thresholdField(
              '触发件数 0',
              'SetThreshold0',
              viewModel.setThreshold0Controller,
            ),
            _spellField('法术 1', 'SetSpellID1', viewModel.setSpellId1Controller),
            _thresholdField(
              '触发件数 1',
              'SetThreshold1',
              viewModel.setThreshold1Controller,
            ),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            _spellField('法术 2', 'SetSpellID2', viewModel.setSpellId2Controller),
            _thresholdField(
              '触发件数 2',
              'SetThreshold2',
              viewModel.setThreshold2Controller,
            ),
            _spellField('法术 3', 'SetSpellID3', viewModel.setSpellId3Controller),
            _thresholdField(
              '触发件数 3',
              'SetThreshold3',
              viewModel.setThreshold3Controller,
            ),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            _spellField('法术 4', 'SetSpellID4', viewModel.setSpellId4Controller),
            _thresholdField(
              '触发件数 4',
              'SetThreshold4',
              viewModel.setThreshold4Controller,
            ),
            _spellField('法术 5', 'SetSpellID5', viewModel.setSpellId5Controller),
            _thresholdField(
              '触发件数 5',
              'SetThreshold5',
              viewModel.setThreshold5Controller,
            ),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            _spellField('法术 6', 'SetSpellID6', viewModel.setSpellId6Controller),
            _thresholdField(
              '触发件数 6',
              'SetThreshold6',
              viewModel.setThreshold6Controller,
            ),
            _spellField('法术 7', 'SetSpellID7', viewModel.setSpellId7Controller),
            _thresholdField(
              '触发件数 7',
              'SetThreshold7',
              viewModel.setThreshold7Controller,
            ),
          ],
        ),
      ],
    );
  }

  Widget _itemField(
    String label,
    String placeholder,
    IntFieldController controller,
  ) {
    return Expanded(
      child: FoxyFormItem(
        label: label,
        child: FoxyEntityPicker(
          delegate: ItemEntityPickerDelegates.itemTemplate,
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

  Widget _spellField(
    String label,
    String placeholder,
    IntFieldController controller,
  ) {
    return Expanded(
      child: FoxyFormItem(
        label: label,
        child: FoxyEntityPicker(
          delegate: SpellEntityPickerDelegates.spell,
          controller: controller,
          placeholder: placeholder,
        ),
      ),
    );
  }

  Widget _thresholdField(
    String label,
    String placeholder,
    IntFieldController controller,
  ) {
    return Expanded(
      child: FoxyFormItem(
        label: label,
        child: FoxyNumberInput<int>(
          placeholder: placeholder,
          controller: controller,
        ),
      ),
    );
  }
}
