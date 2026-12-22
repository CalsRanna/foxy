import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_addon_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

class CreatureAddonView extends StatefulWidget {
  final int guid;

  const CreatureAddonView({super.key, required this.guid});

  @override
  State<CreatureAddonView> createState() => _CreatureAddonViewState();
}

class _CreatureAddonViewState extends State<CreatureAddonView>
    with DialogErrorState {
  final viewModel = GetIt.instance.get<CreatureAddonLinkedDetailViewModel>();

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
                title: '基本信息',
                children: [
                  Row(
                    spacing: FoxyTheme.spacingSm,
                    children: [
                      Expanded(
                        child: FoxyFormItem(
                          label: 'GUID',
                          child: FoxyNumberInput<int>(
                            controller: viewModel.guidController,
                            placeholder: 'guid',
                          ),
                        ),
                      ),
                      Expanded(
                        child: FoxyFormItem(
                          label: '路径编号',
                          child: FoxyEntityPicker(
                            delegate:
                                CreatureEntityPickerDelegates.waypointData,
                            controller: viewModel.pathIdController,
                            placeholder: 'path_id',
                          ),
                        ),
                      ),
                      Expanded(
                        child: FoxyFormItem(
                          label: '坐骑编号',
                          child: FoxyEntityPicker(
                            delegate: CreatureEntityPickerDelegates
                                .creatureDisplayInfo,
                            controller: viewModel.mountController,
                            placeholder: 'mount',
                          ),
                        ),
                      ),
                      Expanded(
                        child: FoxyFormItem(
                          label: '表情',
                          child: FoxyEntityPicker(
                            delegate: DialogueEntityPickerDelegates.dbcEmote,
                            controller: viewModel.emoteController,
                            placeholder: 'emote',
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
                          label: '可见距离类型',
                          child: FoxyEnumPicker<int>(
                            title: '可见距离类型',
                            controller:
                                viewModel.visibilityDistanceTypeController,
                            options:
                                CreatureEnums.visibilityDistanceTypeOptions,
                            placeholder: 'visibilityDistanceType',
                          ),
                        ),
                      ),
                      const Expanded(child: SizedBox()),
                      const Expanded(child: SizedBox()),
                      const Expanded(child: SizedBox()),
                    ],
                  ),
                ],
              ),
              FoxyFormSection(
                title: '覆盖数据',
                children: [
                  Row(
                    spacing: FoxyTheme.spacingSm,
                    children: [
                      Expanded(
                        child: FoxyFormItem(
                          label: '姿态覆盖',
                          child: FoxyNumberInput<int>(
                            controller: viewModel.bytes1Controller,
                            placeholder: 'bytes1',
                          ),
                        ),
                      ),
                      Expanded(
                        child: FoxyFormItem(
                          label: '武器收纳覆盖',
                          child: FoxyNumberInput<int>(
                            controller: viewModel.bytes2Controller,
                            placeholder: 'bytes2',
                          ),
                        ),
                      ),
                      Expanded(
                        child: FoxyFormItem(
                          label: '光环列表',
                          child: FoxyStringInput(
                            controller: viewModel.aurasController,
                            placeholder: 'auras',
                          ),
                        ),
                      ),
                      const Expanded(child: SizedBox()),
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
  void didUpdateWidget(covariant CreatureAddonView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.guid != widget.guid) {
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
    if (widget.guid <= 0) return;
    try {
      await viewModel.initSignals(linkKey: widget.guid);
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
