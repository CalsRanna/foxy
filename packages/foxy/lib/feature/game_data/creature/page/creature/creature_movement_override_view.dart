import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_movement_override_linked_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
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
        builder: (_) {
          viewModel.entity.value;
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: FoxyTheme.spacingLg,
              children: [
                FoxyFormSection(
                  title: '移动方式',
                  children: [
                    Row(
                      spacing: FoxyTheme.spacingSm,
                      children: [
                        Expanded(
                          child: FoxyFormItem(
                            label: 'GUID',
                            child: FoxyNumberInput<int>(
                              controller: viewModel.spawnIdController,
                              placeholder: 'SpawnId',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '地面移动',
                            child: FoxyEnumPicker<int>(
                              title: '地面移动',
                              controller: viewModel.groundController,
                              options:
                                  CreatureEnums.creatureGroundMovementOptions,
                              placeholder: 'Ground',
                              nullable: true,
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '允许游泳',
                            child: FoxyEnumPicker<int>(
                              title: '允许游泳',
                              controller: viewModel.swimController,
                              options: CreatureEnums.booleanOptions,
                              placeholder: 'Swim',
                              nullable: true,
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '飞行模式',
                            child: FoxyEnumPicker<int>(
                              title: '飞行模式',
                              controller: viewModel.flightController,
                              options:
                                  CreatureEnums.creatureFlightMovementOptions,
                              placeholder: 'Flight',
                              nullable: true,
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
                            label: '定身不可移动',
                            child: FoxyEnumPicker<int>(
                              title: '定身不可移动',
                              controller: viewModel.rootedController,
                              options: CreatureEnums.booleanOptions,
                              placeholder: 'Rooted',
                              nullable: true,
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '追击移动',
                            child: FoxyEnumPicker<int>(
                              title: '追击移动',
                              controller: viewModel.chaseController,
                              options:
                                  CreatureEnums.creatureChaseMovementOptions,
                              placeholder: 'Chase',
                              nullable: true,
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '随机移动',
                            child: FoxyEnumPicker<int>(
                              title: '随机移动',
                              controller: viewModel.randomController,
                              options:
                                  CreatureEnums.creatureRandomMovementOptions,
                              placeholder: 'Random',
                              nullable: true,
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '交互停顿时长',
                            child: FoxyNumberInput<int>(
                              controller:
                                  viewModel.interactionPauseTimerController,
                              placeholder: 'InteractionPauseTimer',
                            ),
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
