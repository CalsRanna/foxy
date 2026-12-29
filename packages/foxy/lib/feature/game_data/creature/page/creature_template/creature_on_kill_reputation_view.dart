import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_on_kill_reputation_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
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
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: viewModel.persist,
      child: SignalBuilder(
        builder: (_) => SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: FoxyTheme.spacingLg,
            children: [
              FoxyFormSection(
                title: context.t.modules.creatureTemplate.titles.killReputation,
                children: [
                  FoxyFormRow.detail(
                    children: [
                      FoxyFormItem(
                        label: context
                            .t
                            .modules
                            .creatureTemplate
                            .fields
                            .creatureId,
                        child: FoxyNumberInput<int>(
                          controller: viewModel.creatureIDController,
                          placeholder: 'creature_id',
                        ),
                      ),
                      FoxyFormItem(
                        label: context
                            .t
                            .modules
                            .creatureTemplate
                            .fields
                            .teamDependent,
                        child: FoxyEnumPicker<int>(
                          title: context
                              .t
                              .modules
                              .creatureTemplate
                              .fields
                              .teamDependent,
                          controller: viewModel.teamDependentController,
                          options: CreatureEnums.booleanOptions,
                          placeholder: 'TeamDependent',
                        ),
                      ),
                    ],
                  ),
                  FoxyFormRow.detail(
                    children: [
                      FoxyFormItem(
                        label: context
                            .t
                            .modules
                            .creatureTemplate
                            .fields
                            .rewOnKillRepFaction1,
                        child: FoxyEntityPicker(
                          delegate: WorldEntityPickerDelegates.dbcFaction,
                          controller: viewModel.rewOnKillRepFaction1Controller,
                          placeholder: 'RewOnKillRepFaction1',
                        ),
                      ),
                      FoxyFormItem(
                        label: context
                            .t
                            .modules
                            .creatureTemplate
                            .fields
                            .rewOnKillRepValue1,
                        child: FoxyNumberInput<double>(
                          controller: viewModel.rewOnKillRepValue1Controller,
                          placeholder: 'RewOnKillRepValue1',
                        ),
                      ),
                      FoxyFormItem(
                        label: context
                            .t
                            .modules
                            .creatureTemplate
                            .fields
                            .maxStanding1,
                        child: FoxyEnumPicker<int>(
                          title: context
                              .t
                              .modules
                              .creatureTemplate
                              .fields
                              .maxStanding1,
                          controller: viewModel.maxStanding1Controller,
                          options: CreatureEnums.maxStandingOptions,
                          placeholder: 'MaxStanding1',
                        ),
                      ),
                      FoxyFormItem(
                        label: context
                            .t
                            .modules
                            .creatureTemplate
                            .fields
                            .isTeamAward1,
                        child: FoxyEnumPicker<int>(
                          title: context
                              .t
                              .modules
                              .creatureTemplate
                              .fields
                              .isTeamAward1,
                          controller: viewModel.isTeamAward1Controller,
                          options: CreatureEnums.booleanOptions,
                          placeholder: 'IsTeamAward1',
                        ),
                      ),
                    ],
                  ),
                  FoxyFormRow.detail(
                    children: [
                      FoxyFormItem(
                        label: context
                            .t
                            .modules
                            .creatureTemplate
                            .fields
                            .rewOnKillRepFaction2,
                        child: FoxyEntityPicker(
                          delegate: WorldEntityPickerDelegates.dbcFaction,
                          controller: viewModel.rewOnKillRepFaction2Controller,
                          placeholder: 'RewOnKillRepFaction2',
                        ),
                      ),
                      FoxyFormItem(
                        label: context
                            .t
                            .modules
                            .creatureTemplate
                            .fields
                            .rewOnKillRepValue2,
                        child: FoxyNumberInput<double>(
                          controller: viewModel.rewOnKillRepValue2Controller,
                          placeholder: 'RewOnKillRepValue2',
                        ),
                      ),
                      FoxyFormItem(
                        label: context
                            .t
                            .modules
                            .creatureTemplate
                            .fields
                            .maxStanding2,
                        child: FoxyEnumPicker<int>(
                          title: context
                              .t
                              .modules
                              .creatureTemplate
                              .fields
                              .maxStanding2,
                          controller: viewModel.maxStanding2Controller,
                          options: CreatureEnums.maxStandingOptions,
                          placeholder: 'MaxStanding2',
                        ),
                      ),
                      FoxyFormItem(
                        label: context
                            .t
                            .modules
                            .creatureTemplate
                            .fields
                            .isTeamAward2,
                        child: FoxyEnumPicker<int>(
                          title: context
                              .t
                              .modules
                              .creatureTemplate
                              .fields
                              .isTeamAward2,
                          controller: viewModel.isTeamAward2Controller,
                          options: CreatureEnums.booleanOptions,
                          placeholder: 'IsTeamAward2',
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
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
