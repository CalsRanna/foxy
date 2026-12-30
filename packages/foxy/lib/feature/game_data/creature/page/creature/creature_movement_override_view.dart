import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_movement_override_linked_detail_view_model.dart';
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

class CreatureMovementOverrideView extends StatefulWidget {
  final int spawnId;

  const CreatureMovementOverrideView({super.key, required this.spawnId});

  @override
  State<CreatureMovementOverrideView> createState() =>
      _CreatureMovementOverrideViewState();
}

class _CreatureMovementOverrideViewState
    extends State<CreatureMovementOverrideView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<CreatureMovementOverrideLinkedDetailViewModel>();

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
                  title: context.t.modules.creature.fields.movementType,
                  children: [
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label: context.t.modules.creature.fields.guid,
                          child: FoxyNumberInput<int>(
                            controller: viewModel.spawnIdController,
                            placeholder: 'SpawnId',
                          ),
                        ),
                        FoxyFormItem(
                          label: context.t.modules.creature.fields.ground,
                          child: FoxyEnumPicker<int>(
                            title: context.t.modules.creature.fields.ground,
                            controller: viewModel.groundController,
                            options:
                                CreatureEnums.creatureGroundMovementOptions,
                            placeholder: 'Ground',
                            nullable: true,
                          ),
                        ),
                        FoxyFormItem(
                          label: context.t.modules.creature.fields.swim,
                          child: FoxyEnumPicker<int>(
                            title: context.t.modules.creature.fields.swim,
                            controller: viewModel.swimController,
                            options: CreatureEnums.booleanOptions,
                            placeholder: 'Swim',
                            nullable: true,
                          ),
                        ),
                        FoxyFormItem(
                          label: context.t.modules.creature.fields.flight,
                          child: FoxyEnumPicker<int>(
                            title: context.t.modules.creature.fields.flight,
                            controller: viewModel.flightController,
                            options:
                                CreatureEnums.creatureFlightMovementOptions,
                            placeholder: 'Flight',
                            nullable: true,
                          ),
                        ),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label: context.t.modules.creature.fields.rooted,
                          child: FoxyEnumPicker<int>(
                            title: context.t.modules.creature.fields.rooted,
                            controller: viewModel.rootedController,
                            options: CreatureEnums.booleanOptions,
                            placeholder: 'Rooted',
                            nullable: true,
                          ),
                        ),
                        FoxyFormItem(
                          label: context.t.modules.creature.fields.chase,
                          child: FoxyEnumPicker<int>(
                            title: context.t.modules.creature.fields.chase,
                            controller: viewModel.chaseController,
                            options: CreatureEnums.creatureChaseMovementOptions,
                            placeholder: 'Chase',
                            nullable: true,
                          ),
                        ),
                        FoxyFormItem(
                          label: context.t.modules.creature.fields.random,
                          child: FoxyEnumPicker<int>(
                            title: context.t.modules.creature.fields.random,
                            controller: viewModel.randomController,
                            options:
                                CreatureEnums.creatureRandomMovementOptions,
                            placeholder: 'Random',
                            nullable: true,
                          ),
                        ),
                        FoxyFormItem(
                          label: context
                              .t
                              .modules
                              .creature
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
  void didUpdateWidget(covariant CreatureMovementOverrideView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.spawnId != widget.spawnId) {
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
    if (widget.spawnId <= 0) return;
    try {
      await viewModel.initSignals(linkKey: widget.spawnId);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
