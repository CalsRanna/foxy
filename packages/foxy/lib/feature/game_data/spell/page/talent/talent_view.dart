import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/view_model/talent_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

class TalentView extends StatelessWidget {
  final TalentDetailViewModel viewModel;

  const TalentView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final idInput = FoxyFormItem(
      label: '编号',
      child: FoxyNumberInput<int>(
        placeholder: 'ID',
        controller: viewModel.idController,
      ),
    );
    final tabIdInput = FoxyFormItem(
      label: '天赋页',
      child: FoxyEntityPicker(
        placeholder: 'TabID',
        controller: viewModel.tabIdController,
        delegate: SpellEntityPickerDelegates.talentTab,
      ),
    );
    final tierIdInput = FoxyFormItem(
      label: '层',
      child: FoxyNumberInput<int>(
        placeholder: 'TierID',
        controller: viewModel.tierIdController,
      ),
    );
    final columnIndexInput = FoxyFormItem(
      label: '列',
      child: FoxyNumberInput<int>(
        placeholder: 'ColumnIndex',
        controller: viewModel.columnIndexController,
      ),
    );
    final flagsInput = FoxyFormItem(
      label: '加入法术书',
      child: FoxyEnumPicker<int>(
        title: '加入法术书',
        controller: viewModel.flagsController,
        options: TalentConstants.talentAddToSpellBookOptions,
        placeholder: 'Flags',
      ),
    );
    final requiredSpellIdInput = FoxyFormItem(
      label: '必需法术',
      child: FoxyEntityPicker(
        placeholder: 'RequiredSpellID',
        controller: viewModel.requiredSpellIdController,
        delegate: SpellEntityPickerDelegates.spell,
      ),
    );

    final spellRank0Input = FoxyFormItem(
      label: '法术等级 0',
      child: FoxyEntityPicker(
        placeholder: 'SpellRank0',
        controller: viewModel.spellRank0Controller,
        delegate: SpellEntityPickerDelegates.spell,
      ),
    );
    final spellRank1Input = FoxyFormItem(
      label: '法术等级 1',
      child: FoxyEntityPicker(
        placeholder: 'SpellRank1',
        controller: viewModel.spellRank1Controller,
        delegate: SpellEntityPickerDelegates.spell,
      ),
    );
    final spellRank2Input = FoxyFormItem(
      label: '法术等级 2',
      child: FoxyEntityPicker(
        placeholder: 'SpellRank2',
        controller: viewModel.spellRank2Controller,
        delegate: SpellEntityPickerDelegates.spell,
      ),
    );
    final spellRank3Input = FoxyFormItem(
      label: '法术等级 3',
      child: FoxyEntityPicker(
        placeholder: 'SpellRank3',
        controller: viewModel.spellRank3Controller,
        delegate: SpellEntityPickerDelegates.spell,
      ),
    );
    final spellRank4Input = FoxyFormItem(
      label: '法术等级 4',
      child: FoxyEntityPicker(
        placeholder: 'SpellRank4',
        controller: viewModel.spellRank4Controller,
        delegate: SpellEntityPickerDelegates.spell,
      ),
    );
    final spellRank5Input = FoxyFormItem(
      label: '法术等级 5',
      child: FoxyEntityPicker(
        placeholder: 'SpellRank5',
        controller: viewModel.spellRank5Controller,
        delegate: SpellEntityPickerDelegates.spell,
      ),
    );
    final spellRank6Input = FoxyFormItem(
      label: '法术等级 6',
      child: FoxyEntityPicker(
        placeholder: 'SpellRank6',
        controller: viewModel.spellRank6Controller,
        delegate: SpellEntityPickerDelegates.spell,
      ),
    );
    final spellRank7Input = FoxyFormItem(
      label: '法术等级 7',
      child: FoxyEntityPicker(
        placeholder: 'SpellRank7',
        controller: viewModel.spellRank7Controller,
        delegate: SpellEntityPickerDelegates.spell,
      ),
    );
    final spellRank8Input = FoxyFormItem(
      label: '法术等级 8',
      child: FoxyEntityPicker(
        placeholder: 'SpellRank8',
        controller: viewModel.spellRank8Controller,
        delegate: SpellEntityPickerDelegates.spell,
      ),
    );

    final prereqTalent0Input = FoxyFormItem(
      label: '前置天赋 0',
      child: FoxyEntityPicker(
        placeholder: 'PrereqTalent0',
        controller: viewModel.prereqTalent0Controller,
        delegate: SpellEntityPickerDelegates.talent,
      ),
    );
    final prereqTalent1Input = FoxyFormItem(
      label: '前置天赋 1',
      child: FoxyEntityPicker(
        placeholder: 'PrereqTalent1',
        controller: viewModel.prereqTalent1Controller,
        delegate: SpellEntityPickerDelegates.talent,
      ),
    );
    final prereqTalent2Input = FoxyFormItem(
      label: '前置天赋 2',
      child: FoxyEntityPicker(
        placeholder: 'PrereqTalent2',
        controller: viewModel.prereqTalent2Controller,
        delegate: SpellEntityPickerDelegates.talent,
      ),
    );

    final prereqRank0Input = FoxyFormItem(
      label: '前置等级 0',
      child: FoxyNumberInput<int>(
        placeholder: 'PrereqRank0',
        controller: viewModel.prereqRank0Controller,
      ),
    );
    final prereqRank1Input = FoxyFormItem(
      label: '前置等级 1',
      child: FoxyNumberInput<int>(
        placeholder: 'PrereqRank1',
        controller: viewModel.prereqRank1Controller,
      ),
    );
    final prereqRank2Input = FoxyFormItem(
      label: '前置等级 2',
      child: FoxyNumberInput<int>(
        placeholder: 'PrereqRank2',
        controller: viewModel.prereqRank2Controller,
      ),
    );

    final categoryMask0Input = FoxyFormItem(
      label: '分类低 32 位',
      child: FoxyNumberInput<int>(
        placeholder: 'CategoryMask0',
        controller: viewModel.categoryMask0Controller,
      ),
    );
    final categoryMask1Input = FoxyFormItem(
      label: '分类高 32 位',
      child: FoxyNumberInput<int>(
        placeholder: 'CategoryMask1',
        controller: viewModel.categoryMask1Controller,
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
                    Expanded(child: tabIdInput),
                    Expanded(child: tierIdInput),
                    Expanded(child: columnIndexInput),
                  ],
                ),
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(child: flagsInput),
                    Expanded(child: requiredSpellIdInput),
                    const Expanded(child: SizedBox()),
                    const Expanded(child: SizedBox()),
                  ],
                ),
              ],
            ),
            FoxyFormSection(
              title: '法术等级',
              children: [
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(child: spellRank0Input),
                    Expanded(child: spellRank1Input),
                    Expanded(child: spellRank2Input),
                    Expanded(child: spellRank3Input),
                  ],
                ),
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(child: spellRank4Input),
                    Expanded(child: spellRank5Input),
                    Expanded(child: spellRank6Input),
                    Expanded(child: spellRank7Input),
                  ],
                ),
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(child: spellRank8Input),
                    const Expanded(child: SizedBox()),
                    const Expanded(child: SizedBox()),
                    const Expanded(child: SizedBox()),
                  ],
                ),
              ],
            ),
            FoxyFormSection(
              title: '前置条件',
              children: [
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(child: prereqTalent0Input),
                    Expanded(child: prereqRank0Input),
                    Expanded(child: prereqTalent1Input),
                    Expanded(child: prereqRank1Input),
                  ],
                ),
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(child: prereqTalent2Input),
                    Expanded(child: prereqRank2Input),
                    const Expanded(child: SizedBox()),
                    const Expanded(child: SizedBox()),
                  ],
                ),
              ],
            ),
            FoxyFormSection(
              title: '分类掩码',
              children: [
                Row(
                  spacing: FoxyTheme.spacingSm,
                  children: [
                    Expanded(child: categoryMask0Input),
                    Expanded(child: categoryMask1Input),
                    const Expanded(child: SizedBox()),
                    const Expanded(child: SizedBox()),
                  ],
                ),
              ],
            ),
            // Save + cancel buttons
          ],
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
