import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_item_enchantment_detail_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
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
      label: '编号',
      child: FoxyNumberInput<int>(
        placeholder: 'ID',
        controller: viewModel.idController,
      ),
    );
    final nameInput = FoxyFormItem(
      label: '名称',
      child: SignalBuilder(
        builder: (_) {
          final id = viewModel.persistedKey.value;
          return FoxyLocalePicker(
            entry: id,
            controller: viewModel.nameController,
            title: '附魔名称本地化',
            placeholder: 'Name_lang_zhCN',
            delegate: SpellLocalePickerDelegates.dbcSpellItemEnchantmentName,
            onSaved: viewModel.applyNameLocales,
          );
        },
      ),
    );
    final chargesInput = FoxyFormItem(
      label: '充能次数',
      child: FoxyNumberInput<int>(
        placeholder: 'Charges',
        controller: viewModel.chargesController,
      ),
    );

    final effect0Input = _effectTypeInput(0, viewModel.effect0Controller);
    final effectPointsMin0Input = _effectAmountInput(
      0,
      viewModel.effect0Controller,
      viewModel.effectPointsMin0Controller,
    );
    final effectPointsMax0Input = _clientMaximumInput(
      0,
      viewModel.effectPointsMax0Controller,
    );
    final effectArg0Input = _effectArgumentInput(
      0,
      viewModel.effect0Controller,
      viewModel.effectArg0Controller,
    );

    final effect1Input = _effectTypeInput(1, viewModel.effect1Controller);
    final effectPointsMin1Input = _effectAmountInput(
      1,
      viewModel.effect1Controller,
      viewModel.effectPointsMin1Controller,
    );
    final effectPointsMax1Input = _clientMaximumInput(
      1,
      viewModel.effectPointsMax1Controller,
    );
    final effectArg1Input = _effectArgumentInput(
      1,
      viewModel.effect1Controller,
      viewModel.effectArg1Controller,
    );

    final effect2Input = _effectTypeInput(2, viewModel.effect2Controller);
    final effectPointsMin2Input = _effectAmountInput(
      2,
      viewModel.effect2Controller,
      viewModel.effectPointsMin2Controller,
    );
    final effectPointsMax2Input = _clientMaximumInput(
      2,
      viewModel.effectPointsMax2Controller,
    );
    final effectArg2Input = _effectArgumentInput(
      2,
      viewModel.effect2Controller,
      viewModel.effectArg2Controller,
    );

    final itemVisualInput = FoxyFormItem(
      label: '物品视觉',
      child: FoxyEntityPicker(
        controller: viewModel.itemVisualController,
        delegate: ItemEntityPickerDelegates.itemVisuals,
        placeholder: 'ItemVisual',
      ),
    );
    final flagsInput = FoxyFormItem(
      label: '附魔标志',
      child: FoxyFlagPicker(
        controller: viewModel.flagsController,
        flags: SpellItemEnchantmentConstants.spellItemEnchantmentFlagOptions,
        title: '附魔标志',
        placeholder: 'Flags',
      ),
    );
    final srcItemIdInput = FoxyFormItem(
      label: '来源宝石物品',
      child: FoxyEntityPicker(
        controller: viewModel.srcItemIdController,
        delegate: ItemEntityPickerDelegates.itemTemplate,
        placeholder: 'Src_itemID',
      ),
    );
    final conditionIdInput = FoxyFormItem(
      label: '附魔条件',
      child: FoxyEntityPicker(
        controller: viewModel.conditionIdController,
        delegate: SpellEntityPickerDelegates.spellItemEnchantmentCondition,
        placeholder: 'Condition_ID',
      ),
    );
    final requiredSkillIdInput = FoxyFormItem(
      label: '所需技能',
      child: FoxyEntityPicker(
        controller: viewModel.requiredSkillIdController,
        delegate: SpellEntityPickerDelegates.skillLine,
        placeholder: 'RequiredSkillID',
      ),
    );
    final requiredSkillRankInput = FoxyFormItem(
      label: '所需技能等级',
      child: FoxyNumberInput<int>(
        placeholder: 'RequiredSkillRank',
        controller: viewModel.requiredSkillRankController,
      ),
    );
    final minLevelInput = FoxyFormItem(
      label: '最低角色等级',
      child: FoxyNumberInput<int>(
        placeholder: 'MinLevel',
        controller: viewModel.minLevelController,
      ),
    );
    final nameLangFlagsInput = FoxyFormItem(
      label: '名称语言标志',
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
      onSave: () => _persist(context),
      child: SingleChildScrollView(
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
                    Expanded(child: idInput),
                    Expanded(child: nameInput),
                    Expanded(child: chargesInput),
                    const Expanded(child: SizedBox()),
                  ],
                ),
              ],
            ),
            FoxyFormSection(
              title: '效果信息',
              children: [
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(child: effect0Input),
                    Expanded(child: effectPointsMin0Input),
                    Expanded(child: effectPointsMax0Input),
                    Expanded(child: effectArg0Input),
                  ],
                ),
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(child: effect1Input),
                    Expanded(child: effectPointsMin1Input),
                    Expanded(child: effectPointsMax1Input),
                    Expanded(child: effectArg1Input),
                  ],
                ),
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(child: effect2Input),
                    Expanded(child: effectPointsMin2Input),
                    Expanded(child: effectPointsMax2Input),
                    Expanded(child: effectArg2Input),
                  ],
                ),
              ],
            ),
            FoxyFormSection(
              title: '其他',
              children: [
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(child: itemVisualInput),
                    Expanded(child: flagsInput),
                    Expanded(child: srcItemIdInput),
                    Expanded(child: conditionIdInput),
                  ],
                ),
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(child: requiredSkillIdInput),
                    Expanded(child: requiredSkillRankInput),
                    Expanded(child: minLevelInput),
                    Expanded(child: nameLangFlagsInput),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _amountLabel(int type, int slot) {
    return switch (type) {
      1 => '触发几率 $slot',
      2 => '武器伤害 $slot',
      3 => '法术数值 $slot',
      4 => '抗性数值 $slot',
      5 => '属性数值 $slot',
      6 => '武器伤害率 $slot',
      _ => '效果数值 $slot',
    };
  }

  FoxyFormItem _clientMaximumInput(int slot, IntFieldController controller) {
    return FoxyFormItem(
      label: '客户端效果 $slot',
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
          label: _amountLabel(type, slot),
          child: FoxyNumberInput<int>(
            placeholder: 'EffectPointsMin$slot',
            controller: amountController,
          ),
        );
      },
    );
  }

  Widget _effectArgumentInput(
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
            label: '法术 $slot',
            child: FoxyEntityPicker(
              controller: argumentController.numberController,
              delegate: SpellEntityPickerDelegates.spell,
              placeholder: 'EffectArg$slot',
            ),
          ),
          (IntegerFieldEditor.enumValue, 4) => FoxyFormItem(
            label: '抗性系别 $slot',
            child: FoxyEnumPicker<int>(
              title: '抗性系别 $slot',
              controller: argumentController.enumController,
              options: SpellItemEnchantmentConstants
                  .spellItemEnchantmentSchoolOptions,
              placeholder: 'EffectArg$slot',
            ),
          ),
          (IntegerFieldEditor.enumValue, 5) => FoxyFormItem(
            label: '附魔属性 $slot',
            child: FoxyEnumPicker<int>(
              title: '附魔属性 $slot',
              controller: argumentController.enumController,
              options:
                  SpellItemEnchantmentConstants.spellItemEnchantmentStatOptions,
              placeholder: 'EffectArg$slot',
            ),
          ),
          _ => FoxyFormItem(
            label: '效果参数 $slot',
            child: FoxyNumberInput<int>(
              placeholder: 'EffectArg$slot',
              controller: argumentController.numberController,
            ),
          ),
        };
      },
    );
  }

  FoxyFormItem _effectTypeInput(int slot, EnumFieldController<int> controller) {
    return FoxyFormItem(
      label: '效果类型 $slot',
      child: FoxyEnumPicker<int>(
        title: '效果类型 $slot',
        controller: controller,
        options:
            SpellItemEnchantmentConstants.spellItemEnchantmentEffectTypeOptions,
        placeholder: 'Effect$slot',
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
