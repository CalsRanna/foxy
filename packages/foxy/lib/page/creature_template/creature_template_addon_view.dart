import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/view_model/creature_template_addon_linked_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_form_scope.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_entity_picker_delegates.dart';
import 'package:foxy/widget/picker/foxy_entity_picker.dart';
import 'package:foxy/widget/picker/foxy_enum_picker.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Creature-template addon tab
class CreatureTemplateAddonView extends StatefulWidget {
  final int creatureId;

  const CreatureTemplateAddonView({super.key, required this.creatureId});

  @override
  State<CreatureTemplateAddonView> createState() =>
      _CreatureTemplateAddonViewState();
}

class _CreatureTemplateAddonViewState extends State<CreatureTemplateAddonView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<CreatureTemplateAddonLinkedDetailViewModel>();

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
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: FoxySpacing.md,
            children: [
              FoxyFormSection(
                title: '基本信息',
                children: [
                  Row(
                    spacing: FoxySpacing.sm,
                    children: [
                      Expanded(
                        child: FoxyFormItem(
                          label: '编号',
                          child: FoxyNumberInput<int>(
                            controller: viewModel.entryController,
                            placeholder: 'entry',
                          ),
                        ),
                      ),
                      Expanded(
                        child: FoxyFormItem(
                          label: '路径ID',
                          child: FoxyEntityPicker(
                            delegate: FoxyEntityPickerDelegates.waypointData,
                            controller: viewModel.pathIdController,
                            placeholder: 'path_id',
                          ),
                        ),
                      ),
                      Expanded(
                        child: FoxyFormItem(
                          label: '坐骑编号',
                          child: FoxyEntityPicker(
                            delegate:
                                FoxyEntityPickerDelegates.creatureDisplayInfo,
                            controller: viewModel.mountController,
                            placeholder: 'mount',
                          ),
                        ),
                      ),
                      Expanded(
                        child: FoxyFormItem(
                          label: '表情',
                          child: FoxyEntityPicker(
                            delegate: FoxyEntityPickerDelegates.dbcEmote,
                            controller: viewModel.emoteController,
                            placeholder: 'emote',
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    spacing: FoxySpacing.sm,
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
                    spacing: FoxySpacing.sm,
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
  void didUpdateWidget(covariant CreatureTemplateAddonView oldWidget) {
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
