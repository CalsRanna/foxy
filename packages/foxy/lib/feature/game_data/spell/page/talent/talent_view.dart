import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/view_model/talent_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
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
      onSave: viewModel.persist,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingLg,
          children: [
            FoxyFormSection(
              title: '基本信息',
              children: [
                FoxyFormRow.detail(
                  children: [
                    idInput,
                    tabIdInput,
                    tierIdInput,
                    columnIndexInput,
                  ],
                ),
                FoxyFormRow.detail(
                  children: [flagsInput, requiredSpellIdInput],
                ),
              ],
            ),
            FoxyFormSection(
              title: '法术等级',
              children: [
                FoxyFormRow.detail(
                  children: [
                    spellRank0Input,
                    spellRank1Input,
                    spellRank2Input,
                    spellRank3Input,
                  ],
                ),
                FoxyFormRow.detail(
                  children: [
                    spellRank4Input,
                    spellRank5Input,
                    spellRank6Input,
                    spellRank7Input,
                  ],
                ),
                FoxyFormRow.detail(children: [spellRank8Input]),
              ],
            ),
            FoxyFormSection(
              title: '前置条件',
              children: [
                FoxyFormRow.detail(
                  children: [
                    prereqTalent0Input,
                    prereqRank0Input,
                    prereqTalent1Input,
                    prereqRank1Input,
                  ],
                ),
                FoxyFormRow.detail(
                  children: [prereqTalent2Input, prereqRank2Input],
                ),
              ],
            ),
            FoxyFormSection(
              title: '分类掩码',
              children: [
                FoxyFormRow.detail(
                  children: [categoryMask0Input, categoryMask1Input],
                ),
              ],
            ),
            // Save + cancel buttons
          ],
        ),
      ),
    );
  }
}
