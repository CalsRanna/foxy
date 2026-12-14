import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_on_kill_reputation_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// On-kill reputation tab
class CreatureOnKillReputationView extends StatefulWidget {
  final int creatureId;

  const CreatureOnKillReputationView({super.key, required this.creatureId});

  @override
  State<CreatureOnKillReputationView> createState() =>
      _CreatureOnKillReputationViewState();
}

class _CreatureOnKillReputationViewState
    extends State<CreatureOnKillReputationView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<CreatureOnKillReputationLinkedDetailViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: _persist,
      child: SignalBuilder(
        builder: (_) => SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: FoxyTheme.spacingLg,
            children: [
              FoxyFormSection(
                title: '击杀声望',
                children: [
                  Row(
                    spacing: FoxyTheme.spacingSm,
                    children: [
                      Expanded(
                        child: FoxyFormItem(
                          label: '编号',
                          child: FoxyNumberInput<int>(
                            controller: viewModel.creatureIDController,
                            placeholder: 'creature_id',
                          ),
                        ),
                      ),
                      Expanded(
                        child: FoxyFormItem(
                          label: '区分阵营',
                          child: FoxyEnumPicker<int>(
                            title: '区分阵营',
                            controller: viewModel.teamDependentController,
                            options: CreatureEnums.booleanOptions,
                            placeholder: 'TeamDependent',
                          ),
                        ),
                      ),
                      const Expanded(child: SizedBox()),
                      const Expanded(child: SizedBox()),
                    ],
                  ),
                  Row(
                    spacing: FoxyTheme.spacingSm,
                    children: [
                      Expanded(
                        child: FoxyFormItem(
                          label: '阵营 1',
                          child: FoxyEntityPicker(
                            delegate: WorldEntityPickerDelegates.dbcFaction,
                            controller:
                                viewModel.rewOnKillRepFaction1Controller,
                            placeholder: 'RewOnKillRepFaction1',
                          ),
                        ),
                      ),
                      Expanded(
                        child: FoxyFormItem(
                          label: '声望值 1',
                          child: FoxyNumberInput<double>(
                            controller: viewModel.rewOnKillRepValue1Controller,
                            placeholder: 'RewOnKillRepValue1',
                          ),
                        ),
                      ),
                      Expanded(
                        child: FoxyFormItem(
                          label: '最高声望 1',
                          child: FoxyEnumPicker<int>(
                            title: '最高声望 1',
                            controller: viewModel.maxStanding1Controller,
                            options: CreatureEnums.maxStandingOptions,
                            placeholder: 'MaxStanding1',
                          ),
                        ),
                      ),
                      Expanded(
                        child: FoxyFormItem(
                          label: '包括声望组 1',
                          child: FoxyEnumPicker<int>(
                            title: '包括声望组 1',
                            controller: viewModel.isTeamAward1Controller,
                            options: CreatureEnums.booleanOptions,
                            placeholder: 'IsTeamAward1',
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
                          label: '阵营 2',
                          child: FoxyEntityPicker(
                            delegate: WorldEntityPickerDelegates.dbcFaction,
                            controller:
                                viewModel.rewOnKillRepFaction2Controller,
                            placeholder: 'RewOnKillRepFaction2',
                          ),
                        ),
                      ),
                      Expanded(
                        child: FoxyFormItem(
                          label: '声望值 2',
                          child: FoxyNumberInput<double>(
                            controller: viewModel.rewOnKillRepValue2Controller,
                            placeholder: 'RewOnKillRepValue2',
                          ),
                        ),
                      ),
                      Expanded(
                        child: FoxyFormItem(
                          label: '最高声望 2',
                          child: FoxyEnumPicker<int>(
                            title: '最高声望 2',
                            controller: viewModel.maxStanding2Controller,
                            options: CreatureEnums.maxStandingOptions,
                            placeholder: 'MaxStanding2',
                          ),
                        ),
                      ),
                      Expanded(
                        child: FoxyFormItem(
                          label: '包括声望组 2',
                          child: FoxyEnumPicker<int>(
                            title: '包括声望组 2',
                            controller: viewModel.isTeamAward2Controller,
                            options: CreatureEnums.booleanOptions,
                            placeholder: 'IsTeamAward2',
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(covariant CreatureOnKillReputationView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.creatureId != widget.creatureId) {
      _initialize();
    }
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      await viewModel.initSignals(linkKey: widget.creatureId);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }

  Future<void> _persist() async {
    try {
      await viewModel.persist();
      if (!mounted) return;
      DialogUtil.instance.success('保存成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('保存失败：${FoxyExceptions.message(error)}');
    }
  }
}
