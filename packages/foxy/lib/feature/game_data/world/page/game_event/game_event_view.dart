import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/game_event_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

class GameEventView extends StatelessWidget {
  final GameEventDetailViewModel viewModel;

  const GameEventView({super.key, required this.viewModel});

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
          children: [_buildBasicSection(), _buildScheduleSection()],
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
                label: '事件编号',
                child: FoxyNumberInput<int>(
                  controller: viewModel.eventEntryController,
                  placeholder: 'eventEntry',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '关联节日',
                child: FoxyEntityPicker(
                  delegate: WorldEntityPickerDelegates.holiday,
                  controller: viewModel.holidayController,
                  placeholder: 'holiday',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '节日阶段',
                child: FoxyNumberInput<int>(
                  controller: viewModel.holidayStageController,
                  placeholder: 'holidayStage',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '事件类型',
                child: FoxyEnumPicker<int>(
                  title: '事件类型',
                  controller: viewModel.worldEventController,
                  options: GameEventConstants.worldEventTypes,
                  placeholder: 'world_event',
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
                label: '公告模式',
                child: FoxyEnumPicker<int>(
                  title: '公告模式',
                  controller: viewModel.announceController,
                  options: GameEventConstants.announceModes,
                  placeholder: 'announce',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '事件描述',
                child: FoxyStringInput(
                  controller: viewModel.descriptionController,
                  placeholder: 'description',
                ),
              ),
            ),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  Widget _buildScheduleSection() {
    return FoxyFormSection(
      title: '时间与周期',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '开始时间',
                child: FoxyStringInput(
                  controller: viewModel.startTimeController,
                  placeholder: 'start_time',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '结束时间',
                child: FoxyStringInput(
                  controller: viewModel.endTimeController,
                  placeholder: 'end_time',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '周期 (分)',
                child: FoxyNumberInput<int>(
                  controller: viewModel.occurenceController,
                  placeholder: 'occurence',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '时长 (分)',
                child: FoxyNumberInput<int>(
                  controller: viewModel.lengthController,
                  placeholder: 'length',
                ),
              ),
            ),
          ],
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
}
