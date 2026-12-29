import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/picker/item_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/view_model/item_set_detail_view_model.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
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
      onSave: viewModel.persist,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingLg,
          children: [
            _buildBasicInfo(context),
            _buildItemIds(context),
            _buildSetEffects(context),
          ],
        ),
      ),
    );
  }

  Widget _buildBasicInfo(BuildContext context) {
    return FoxyFormSection(
      title: context.t.common.basicInfo,
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.itemSet.fields.id,
              child: FoxyNumberInput<int>(
                placeholder: 'ID',
                controller: viewModel.idController,
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.itemSet.fields.nameLangZhCN,
              child: SignalBuilder(
                builder: (_) {
                  final id = viewModel.persistedKey.value;
                  return FoxyLocalePicker(
                    entry: id,
                    controller: viewModel.nameLangZhCNController,
                    title:
                        context.t.modules.itemSet.titles.localizePackageNames,
                    placeholder: 'Name_lang_zhCN',
                    delegate: ItemLocalePickerDelegates.dbcItemSetName,
                    onSaved: viewModel.applyNameLocales,
                  );
                },
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.itemSet.fields.requiredSkill,
              child: FoxyEntityPicker(
                delegate: SpellEntityPickerDelegates.skillLine,
                placeholder: 'RequiredSkill',
                controller: viewModel.requiredSkillController,
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.itemSet.fields.requiredSkillRank,
              child: FoxyNumberInput<int>(
                placeholder: 'RequiredSkillRank',
                controller: viewModel.requiredSkillRankController,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildItemIds(BuildContext context) {
    return FoxyFormSection(
      title: context.t.modules.itemSet.titles.packages,
      children: [
        FoxyFormRow.detail(
          children: [
            _itemField(
              context.t.modules.itemSet.fields.item0,
              'ItemID0',
              viewModel.itemId0Controller,
            ),
            _itemField(
              context.t.modules.itemSet.fields.item1,
              'ItemID1',
              viewModel.itemId1Controller,
            ),
            _itemField(
              context.t.modules.itemSet.fields.item2,
              'ItemID2',
              viewModel.itemId2Controller,
            ),
            _itemField(
              context.t.modules.itemSet.fields.item3,
              'ItemID3',
              viewModel.itemId3Controller,
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            _itemField(
              context.t.modules.itemSet.fields.item4,
              'ItemID4',
              viewModel.itemId4Controller,
            ),
            _itemField(
              context.t.modules.itemSet.fields.item5,
              'ItemID5',
              viewModel.itemId5Controller,
            ),
            _itemField(
              context.t.modules.itemSet.fields.item6,
              'ItemID6',
              viewModel.itemId6Controller,
            ),
            _itemField(
              context.t.modules.itemSet.fields.item7,
              'ItemID7',
              viewModel.itemId7Controller,
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            _itemField(
              context.t.modules.itemSet.fields.item8,
              'ItemID8',
              viewModel.itemId8Controller,
            ),
            _itemField(
              context.t.modules.itemSet.fields.item9,
              'ItemID9',
              viewModel.itemId9Controller,
            ),
            _itemField(
              context.t.modules.itemSet.fields.item10,
              'ItemID10',
              viewModel.itemId10Controller,
            ),
            _itemField(
              context.t.modules.itemSet.fields.item11,
              'ItemID11',
              viewModel.itemId11Controller,
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            _itemField(
              context.t.modules.itemSet.fields.item12,
              'ItemID12',
              viewModel.itemId12Controller,
            ),
            _itemField(
              context.t.modules.itemSet.fields.item13,
              'ItemID13',
              viewModel.itemId13Controller,
            ),
            _itemField(
              context.t.modules.itemSet.fields.item14,
              'ItemID14',
              viewModel.itemId14Controller,
            ),
            _itemField(
              context.t.modules.itemSet.fields.item15,
              'ItemID15',
              viewModel.itemId15Controller,
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            _itemField(
              context.t.modules.itemSet.fields.item16,
              'ItemID16',
              viewModel.itemId16Controller,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSetEffects(BuildContext context) {
    return FoxyFormSection(
      title: context.t.modules.itemSet.titles.packageEffects,
      children: [
        FoxyFormRow.detail(
          children: [
            _spellField(
              context.t.modules.itemSet.fields.spell0,
              'SetSpellID0',
              viewModel.setSpellId0Controller,
            ),
            _thresholdField(
              context.t.modules.itemSet.fields.value0,
              'SetThreshold0',
              viewModel.setThreshold0Controller,
            ),
            _spellField(
              context.t.modules.itemSet.fields.spell1,
              'SetSpellID1',
              viewModel.setSpellId1Controller,
            ),
            _thresholdField(
              context.t.modules.itemSet.fields.value1,
              'SetThreshold1',
              viewModel.setThreshold1Controller,
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            _spellField(
              context.t.modules.itemSet.fields.spell2,
              'SetSpellID2',
              viewModel.setSpellId2Controller,
            ),
            _thresholdField(
              context.t.modules.itemSet.fields.value2,
              'SetThreshold2',
              viewModel.setThreshold2Controller,
            ),
            _spellField(
              context.t.modules.itemSet.fields.spell3,
              'SetSpellID3',
              viewModel.setSpellId3Controller,
            ),
            _thresholdField(
              context.t.modules.itemSet.fields.value3,
              'SetThreshold3',
              viewModel.setThreshold3Controller,
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            _spellField(
              context.t.modules.itemSet.fields.spell4,
              'SetSpellID4',
              viewModel.setSpellId4Controller,
            ),
            _thresholdField(
              context.t.modules.itemSet.fields.value4,
              'SetThreshold4',
              viewModel.setThreshold4Controller,
            ),
            _spellField(
              context.t.modules.itemSet.fields.spell5,
              'SetSpellID5',
              viewModel.setSpellId5Controller,
            ),
            _thresholdField(
              context.t.modules.itemSet.fields.value5,
              'SetThreshold5',
              viewModel.setThreshold5Controller,
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            _spellField(
              context.t.modules.itemSet.fields.spell6,
              'SetSpellID6',
              viewModel.setSpellId6Controller,
            ),
            _thresholdField(
              context.t.modules.itemSet.fields.value6,
              'SetThreshold6',
              viewModel.setThreshold6Controller,
            ),
            _spellField(
              context.t.modules.itemSet.fields.spell7,
              'SetSpellID7',
              viewModel.setSpellId7Controller,
            ),
            _thresholdField(
              context.t.modules.itemSet.fields.value7,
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
    return FoxyFormItem(
      label: label,
      child: FoxyEntityPicker(
        delegate: ItemEntityPickerDelegates.itemTemplate,
        controller: controller,
        placeholder: placeholder,
      ),
    );
  }

  Widget _spellField(
    String label,
    String placeholder,
    IntFieldController controller,
  ) {
    return FoxyFormItem(
      label: label,
      child: FoxyEntityPicker(
        delegate: SpellEntityPickerDelegates.spell,
        controller: controller,
        placeholder: placeholder,
      ),
    );
  }

  Widget _thresholdField(
    String label,
    String placeholder,
    IntFieldController controller,
  ) {
    return FoxyFormItem(
      label: label,
      child: FoxyNumberInput<int>(
        placeholder: placeholder,
        controller: controller,
      ),
    );
  }
}
