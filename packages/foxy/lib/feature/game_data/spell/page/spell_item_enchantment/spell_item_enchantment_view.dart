import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_item_enchantment_detail_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class SpellItemEnchantmentView extends StatelessWidget {
  final SpellItemEnchantmentDetailViewModel viewModel;

  const SpellItemEnchantmentView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final idInput = FoxyFormItem(
      label: context.t.modules.spellItemEnchantment.fields.id,
      child: FoxyNumberInput<int>(
        placeholder: 'ID',
        controller: viewModel.idController,
      ),
    );
    final nameInput = FoxyFormItem(
      label: context.t.modules.spellItemEnchantment.fields.name,
      child: SignalBuilder(
        builder: (_) {
          final id = viewModel.persistedKey.value;
          return FoxyLocalePicker(
            entry: id,
            controller: viewModel.nameController,
            title: context
                .t
                .modules
                .spellItemEnchantment
                .titles
                .localizeTheApproximationName,
            placeholder: 'Name_lang_zhCN',
            delegate: SpellLocalePickerDelegates.dbcSpellItemEnchantmentName,
            onSaved: viewModel.applyNameLocales,
          );
        },
      ),
    );
    final chargesInput = FoxyFormItem(
      label: context.t.modules.spellItemEnchantment.fields.charges,
      child: FoxyNumberInput<int>(
        placeholder: 'Charges',
        controller: viewModel.chargesController,
      ),
    );

    final effect0Input = _effectTypeInput(
      context,
      0,
      viewModel.effect0Controller,
    );
    final effectPointsMin0Input = _effectAmountInput(
      0,
      viewModel.effect0Controller,
      viewModel.effectPointsMin0Controller,
    );
    final effectPointsMax0Input = _clientMaximumInput(
      context,
      0,
      viewModel.effectPointsMax0Controller,
    );
    final effectArg0Input = _effectArgumentInput(
      context,
      0,
      viewModel.effect0Controller,
      viewModel.effectArg0Controller,
    );

    final effect1Input = _effectTypeInput(
      context,
      1,
      viewModel.effect1Controller,
    );
    final effectPointsMin1Input = _effectAmountInput(
      1,
      viewModel.effect1Controller,
      viewModel.effectPointsMin1Controller,
    );
    final effectPointsMax1Input = _clientMaximumInput(
      context,
      1,
      viewModel.effectPointsMax1Controller,
    );
    final effectArg1Input = _effectArgumentInput(
      context,
      1,
      viewModel.effect1Controller,
      viewModel.effectArg1Controller,
    );

    final effect2Input = _effectTypeInput(
      context,
      2,
      viewModel.effect2Controller,
    );
    final effectPointsMin2Input = _effectAmountInput(
      2,
      viewModel.effect2Controller,
      viewModel.effectPointsMin2Controller,
    );
    final effectPointsMax2Input = _clientMaximumInput(
      context,
      2,
      viewModel.effectPointsMax2Controller,
    );
    final effectArg2Input = _effectArgumentInput(
      context,
      2,
      viewModel.effect2Controller,
      viewModel.effectArg2Controller,
    );

    final itemVisualInput = FoxyFormItem(
      label: context.t.modules.spellItemEnchantment.fields.itemVisual,
      child: FoxyEntityPicker(
        controller: viewModel.itemVisualController,
        delegate: ItemEntityPickerDelegates.itemVisuals,
        placeholder: 'ItemVisual',
      ),
    );
    final flagsInput = FoxyFormItem(
      label: context.t.modules.spellItemEnchantment.fields.flags,
      child: FoxyFlagPicker(
        controller: viewModel.flagsController,
        flags: SpellItemEnchantmentConstants.spellItemEnchantmentFlagOptions,
        title: context.t.modules.spellItemEnchantment.fields.flags,
        placeholder: 'Flags',
      ),
    );
    final srcItemIdInput = FoxyFormItem(
      label: context.t.modules.spellItemEnchantment.fields.srcItemId,
      child: FoxyEntityPicker(
        controller: viewModel.srcItemIdController,
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Src_itemID',
      ),
    );
    final conditionIdInput = FoxyFormItem(
      label: context.t.modules.spellItemEnchantment.fields.conditionId,
      child: FoxyEntityPicker(
        controller: viewModel.conditionIdController,
        delegate: SpellEntityPickerDelegates.spellItemEnchantmentCondition,
        placeholder: 'Condition_ID',
      ),
    );
    final requiredSkillIdInput = FoxyFormItem(
      label: context.t.modules.spellItemEnchantment.fields.requiredSkillId,
      child: FoxyEntityPicker(
        controller: viewModel.requiredSkillIdController,
        delegate: SpellEntityPickerDelegates.skillLine,
        placeholder: 'RequiredSkillID',
      ),
    );
    final requiredSkillRankInput = FoxyFormItem(
      label: context.t.modules.spellItemEnchantment.fields.requiredSkillRank,
      child: FoxyNumberInput<int>(
        placeholder: 'RequiredSkillRank',
        controller: viewModel.requiredSkillRankController,
      ),
    );
    final minLevelInput = FoxyFormItem(
      label: context.t.modules.spellItemEnchantment.fields.minLevel,
      child: FoxyNumberInput<int>(
        placeholder: 'MinLevel',
        controller: viewModel.minLevelController,
      ),
    );
    final nameLangFlagsInput = FoxyFormItem(
      label: context.t.modules.spellItemEnchantment.fields.namelangFlags,
      child: FoxyNumberInput<int>(
        placeholder: 'Name_lang_Flags',
        controller: viewModel.nameLangFlagsController,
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
                  children: [idInput, nameInput, chargesInput],
                ),
              ],
            ),
            FoxyFormSection(
              title: context
                  .t
                  .modules
                  .spellItemEnchantment
                  .titles
                  .effectInformation,
              children: [
                FoxyFormRow.detail(
                  children: [
                    effect0Input,
                    effectPointsMin0Input,
                    effectPointsMax0Input,
                    effectArg0Input,
                  ],
                ),
                FoxyFormRow.detail(
                  children: [
                    effect1Input,
                    effectPointsMin1Input,
                    effectPointsMax1Input,
                    effectArg1Input,
                  ],
                ),
                FoxyFormRow.detail(
                  children: [
                    effect2Input,
                    effectPointsMin2Input,
                    effectPointsMax2Input,
                    effectArg2Input,
                  ],
                ),
              ],
            ),
            FoxyFormSection(
              title: context.t.modules.spellItemEnchantment.titles.other,
              children: [
                FoxyFormRow.detail(
                  children: [
                    itemVisualInput,
                    flagsInput,
                    srcItemIdInput,
                    conditionIdInput,
                  ],
                ),
                FoxyFormRow.detail(
                  children: [
                    requiredSkillIdInput,
                    requiredSkillRankInput,
                    minLevelInput,
                    nameLangFlagsInput,
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _amountLabel(BuildContext context, int type, int slot) {
    return switch (type) {
      1 => context.t.modules.spellItemEnchantment.fields.triggerProbability(
        '$slot',
      ),
      2 => context.t.modules.spellItemEnchantment.fields.weaponDamage('$slot'),
      3 => context.t.modules.spellItemEnchantment.fields.spellValue('$slot'),
      4 => context.t.modules.spellItemEnchantment.fields.resistance('$slot'),
      5 => context.t.modules.spellItemEnchantment.fields.attributeValue(
        '$slot',
      ),
      6 => context.t.modules.spellItemEnchantment.fields.weaponDps('$slot'),
      _ => context.t.modules.spellItemEnchantment.fields.effectValue('$slot'),
    };
  }

  FoxyFormItem _clientMaximumInput(
    BuildContext context,
    int slot,
    IntFieldController controller,
  ) {
    return FoxyFormItem(
      label: context.t.modules.spellItemEnchantment.fields.clientEffects(
        '$slot',
      ),
      child: FoxyNumberInput<int>(
        placeholder: 'EffectPointsMax$slot',
        controller: controller,
      ),
    );
  }

  Widget _effectAmountInput(
    int slot,
    EnumFieldController<int> typeController,
    IntFieldController amountController,
  ) {
    return ListenableBuilder(
      listenable: typeController.controller,
      builder: (context, child) {
        final type = typeController.collect();
        return FoxyFormItem(
          label: _amountLabel(context, type, slot),
          child: FoxyNumberInput<int>(
            placeholder: 'EffectPointsMin$slot',
            controller: amountController,
          ),
        );
      },
    );
  }

  Widget _effectArgumentInput(
    BuildContext context,
    int slot,
    EnumFieldController<int> typeController,
    IntFieldControllerGroup argumentController,
  ) {
    return ListenableBuilder(
      listenable: typeController.controller,
      builder: (context, child) {
        final type = typeController.collect();
        return switch ((argumentController.editor, type)) {
          (IntegerFieldEditor.reference, _) => FoxyFormItem(
            label: context.t.modules.spellItemEnchantment.fields.spell('$slot'),
            child: FoxyEntityPicker(
              controller: argumentController.numberController,
              delegate: SpellEntityPickerDelegates.spell,
              placeholder: 'EffectArg$slot',
            ),
          ),
          (IntegerFieldEditor.enumValue, 4) => FoxyFormItem(
            label: context.t.modules.spellItemEnchantment.fields.resistanceType(
              '$slot',
            ),
            child: FoxyEnumPicker<int>(
              title: context.t.modules.spellItemEnchantment.titles
                  .theResistanceIsDifferent('$slot'),
              controller: argumentController.enumController,
              options: SpellItemEnchantmentConstants
                  .spellItemEnchantmentSchoolOptions,
              placeholder: 'EffectArg$slot',
            ),
          ),
          (IntegerFieldEditor.enumValue, 5) => FoxyFormItem(
            label: context.t.modules.spellItemEnchantment.fields.stat('$slot'),
            child: FoxyEnumPicker<int>(
              title: context.t.modules.spellItemEnchantment.titles
                  .auxiliaryProperties('$slot'),
              controller: argumentController.enumController,
              options:
                  SpellItemEnchantmentConstants.spellItemEnchantmentStatOptions,
              placeholder: 'EffectArg$slot',
            ),
          ),
          _ => FoxyFormItem(
            label: context.t.modules.spellItemEnchantment.fields.parameter(
              '$slot',
            ),
            child: FoxyNumberInput<int>(
              placeholder: 'EffectArg$slot',
              controller: argumentController.numberController,
            ),
          ),
        };
      },
    );
  }

  FoxyFormItem _effectTypeInput(
    BuildContext context,
    int slot,
    EnumFieldController<int> controller,
  ) {
    return FoxyFormItem(
      label: context.t.modules.spellItemEnchantment.fields.effectType('$slot'),
      child: FoxyEnumPicker<int>(
        title: context.t.modules.spellItemEnchantment.titles.effectType(
          '$slot',
        ),
        controller: controller,
        options:
            SpellItemEnchantmentConstants.spellItemEnchantmentEffectTypeOptions,
        placeholder: 'Effect$slot',
      ),
    );
  }
}
