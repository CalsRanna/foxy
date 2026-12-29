import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_template_movement_linked_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Creature movement capabilities sub-tab (`creature_template_movement`).
class CreatureTemplateMovementView extends StatefulWidget {
  final int creatureId;

  const CreatureTemplateMovementView({super.key, required this.creatureId});

  @override
  State<CreatureTemplateMovementView> createState() =>
      _CreatureTemplateMovementViewState();
}

class _CreatureTemplateMovementViewState
    extends State<CreatureTemplateMovementView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<CreatureTemplateMovementLinkedDetailViewModel>();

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
        builder: (_) {
          viewModel.entity.value;
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: FoxyTheme.spacingLg,
              children: [
                FoxyFormSection(
                  title: context.t.modules.creatureTemplate.titles.movement,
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
                            controller: viewModel.creatureIdController,
                            placeholder: 'CreatureId',
                          ),
                        ),
                        FoxyFormItem(
                          label:
                              context.t.modules.creatureTemplate.fields.ground,
                          child: FoxyEnumPicker<int>(
                            title: context
                                .t
                                .modules
                                .creatureTemplate
                                .fields
                                .ground,
                            controller: viewModel.groundController,
                            options:
                                CreatureEnums.creatureGroundMovementOptions,
                            placeholder: 'Ground',
                          ),
                        ),
                        FoxyFormItem(
                          label: context.t.modules.creatureTemplate.fields.swim,
                          child: FoxyEnumPicker<int>(
                            title:
                                context.t.modules.creatureTemplate.fields.swim,
                            controller: viewModel.swimController,
                            options: CreatureEnums.booleanOptions,
                            placeholder: 'Swim',
                          ),
                        ),
                        FoxyFormItem(
                          label:
                              context.t.modules.creatureTemplate.fields.flight,
                          child: FoxyEnumPicker<int>(
                            title: context
                                .t
                                .modules
                                .creatureTemplate
                                .fields
                                .flight,
                            controller: viewModel.flightController,
                            options:
                                CreatureEnums.creatureFlightMovementOptions,
                            placeholder: 'Flight',
                          ),
                        ),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label:
                              context.t.modules.creatureTemplate.fields.rooted,
                          child: FoxyEnumPicker<int>(
                            title: context
                                .t
                                .modules
                                .creatureTemplate
                                .fields
                                .rooted,
                            controller: viewModel.rootedController,
                            options: CreatureEnums.booleanOptions,
                            placeholder: 'Rooted',
                          ),
                        ),
                        FoxyFormItem(
                          label:
                              context.t.modules.creatureTemplate.fields.chase,
                          child: FoxyEnumPicker<int>(
                            title:
                                context.t.modules.creatureTemplate.fields.chase,
                            controller: viewModel.chaseController,
                            options: CreatureEnums.creatureChaseMovementOptions,
                            placeholder: 'Chase',
                          ),
                        ),
                        FoxyFormItem(
                          label:
                              context.t.modules.creatureTemplate.fields.random,
                          child: FoxyEnumPicker<int>(
                            title: context
                                .t
                                .modules
                                .creatureTemplate
                                .fields
                                .random,
                            controller: viewModel.randomController,
                            options:
                                CreatureEnums.creatureRandomMovementOptions,
                            placeholder: 'Random',
                          ),
                        ),
                        FoxyFormItem(
                          label: context
                              .t
                              .modules
                              .creatureTemplate
                              .fields
                              .interactionPauseTimer,
                          child: FoxyNumberInput<int>(
                            controller:
                                viewModel.interactionPauseTimerController,
                            placeholder: 'InteractionPauseTimer',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  void didUpdateWidget(covariant CreatureTemplateMovementView oldWidget) {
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
