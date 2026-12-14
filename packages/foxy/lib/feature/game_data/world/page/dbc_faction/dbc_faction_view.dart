import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/dbc_faction_detail_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class DbcFactionView extends StatelessWidget {
  final DbcFactionDetailViewModel viewModel;

  const DbcFactionView({super.key, required this.viewModel});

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
          children: [
            _buildBasicSection(),
            _buildParentSection(),
            _buildReputationSection(),
          ],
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
                      title: '阵营名称本地化',
                      placeholder: 'Name_lang_zhCN',
                      delegate: WorldLocalePickerDelegates.dbcFactionName,
                      onSaved: viewModel.applyNameLocales,
                    );
                  },
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '父阵营',
                child: FoxyEntityPicker(
                  delegate: WorldEntityPickerDelegates.dbcFaction,
                  controller: viewModel.parentFactionIdController,
                  placeholder: 'ParentFactionID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '声望索引',
                child: FoxyNumberInput<int>(
                  controller: viewModel.reputationIndexController,
                  placeholder: 'ReputationIndex',
                ),
              ),
            ),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '阵营描述',
                child: SignalBuilder(
                  builder: (_) {
                    final id = viewModel.persistedKey.value;
                    return FoxyLocalePicker(
                      entry: id,
                      controller: viewModel.descriptionLangZhCNController,
                      title: '阵营描述本地化',
                      placeholder: 'Description_lang_zhCN',
                      delegate:
                          WorldLocalePickerDelegates.dbcFactionDescription,
                      onSaved: viewModel.applyDescriptionLocales,
                    );
                  },
                ),
              ),
            ),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  Widget _buildParentSection() {
    return FoxyFormSection(
      title: '父阵营联动',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '声望转入系数',
                child: FoxyNumberInput<double>(
                  controller: viewModel.parentFactionMod0Controller,
                  placeholder: 'ParentFactionMod0',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '声望转出系数',
                child: FoxyNumberInput<double>(
                  controller: viewModel.parentFactionMod1Controller,
                  placeholder: 'ParentFactionMod1',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '转入声望上限',
                child: FoxyNumberInput<int>(
                  controller: viewModel.parentFactionCap0Controller,
                  placeholder: 'ParentFactionCap0',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '转出声望上限',
                child: FoxyNumberInput<int>(
                  controller: viewModel.parentFactionCap1Controller,
                  placeholder: 'ParentFactionCap1',
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildReputationSection() {
    return FoxyFormSection(
      title: '初始声望配置',
      children: [
        _reputationRow(
          0,
          raceController: viewModel.reputationRaceMask0Controller,
          classController: viewModel.reputationClassMask0Controller,
          baseController: viewModel.reputationBase0Controller,
          flagsController: viewModel.reputationFlags0Controller,
        ),
        _reputationRow(
          1,
          raceController: viewModel.reputationRaceMask1Controller,
          classController: viewModel.reputationClassMask1Controller,
          baseController: viewModel.reputationBase1Controller,
          flagsController: viewModel.reputationFlags1Controller,
        ),
        _reputationRow(
          2,
          raceController: viewModel.reputationRaceMask2Controller,
          classController: viewModel.reputationClassMask2Controller,
          baseController: viewModel.reputationBase2Controller,
          flagsController: viewModel.reputationFlags2Controller,
        ),
        _reputationRow(
          3,
          raceController: viewModel.reputationRaceMask3Controller,
          classController: viewModel.reputationClassMask3Controller,
          baseController: viewModel.reputationBase3Controller,
          flagsController: viewModel.reputationFlags3Controller,
        ),
      ],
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

  Widget _reputationRow(
    int slot, {
    required TextBackedFieldController<int> raceController,
    required TextBackedFieldController<int> classController,
    required NumberFieldController<int> baseController,
    required TextBackedFieldController<int> flagsController,
  }) {
    final raceLabel = switch (slot) {
      0 => '种族掩码 0',
      1 => '种族掩码 1',
      2 => '种族掩码 2',
      _ => '种族掩码 3',
    };
    final classLabel = switch (slot) {
      0 => '职业掩码 0',
      1 => '职业掩码 1',
      2 => '职业掩码 2',
      _ => '职业掩码 3',
    };
    final baseLabel = switch (slot) {
      0 => '基础声望 0',
      1 => '基础声望 1',
      2 => '基础声望 2',
      _ => '基础声望 3',
    };
    final flagsLabel = switch (slot) {
      0 => '声望标志 0',
      1 => '声望标志 1',
      2 => '声望标志 2',
      _ => '声望标志 3',
    };
    return Row(
      spacing: FoxyTheme.spacingSm,
      children: [
        Expanded(
          child: FoxyFormItem(
            label: raceLabel,
            child: FoxyFlagPicker(
              title: raceLabel,
              controller: raceController,
              flags: PlayerCreateInfoConstants.playerCreateRaceMaskFlags,
              placeholder: 'ReputationRaceMask$slot',
            ),
          ),
        ),
        Expanded(
          child: FoxyFormItem(
            label: classLabel,
            child: FoxyFlagPicker(
              title: classLabel,
              controller: classController,
              flags: PlayerCreateInfoConstants.playerCreateClassMaskFlags,
              placeholder: 'ReputationClassMask$slot',
            ),
          ),
        ),
        Expanded(
          child: FoxyFormItem(
            label: baseLabel,
            child: FoxyNumberInput<int>(
              controller: baseController,
              placeholder: 'ReputationBase$slot',
            ),
          ),
        ),
        Expanded(
          child: FoxyFormItem(
            label: flagsLabel,
            child: FoxyFlagPicker(
              title: flagsLabel,
              controller: flagsController,
              flags: FactionConstants.reputationFlags,
              placeholder: 'ReputationFlags$slot',
            ),
          ),
        ),
      ],
    );
  }
}
