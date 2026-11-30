import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/view_model/game_event_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_form_scope.dart';
import 'package:foxy/widget/form/foxy_nullable_string_input.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_entity_picker_delegates.dart';
import 'package:foxy/widget/picker/foxy_entity_picker.dart';
import 'package:foxy/widget/picker/foxy_enum_picker.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';
import 'package:foxy_widget/foxy_widget.dart';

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
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 16,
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
          spacing: 8,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '事件编号',
                child: FoxyNumberInput<int>(
                  controller: viewModel.eventEntryController,
                  placeholder: 'eventEntry (1-255)',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '关联节日',
                child: FoxyEntityPicker(
                  delegate: FoxyEntityPickerDelegates.holiday,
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
          spacing: 8,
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
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
        FoxyFormItem(
          label: '事件描述',
          child: FoxyStringInput(
            controller: viewModel.descriptionController,
            placeholder: 'description',
          ),
        ),
      ],
    );
  }

  Widget _buildScheduleSection() {
    return FoxyFormSection(
      title: '时间与周期',
      children: [
        Row(
          spacing: 8,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '开始时间',
                child: FoxyNullableStringInput(
                  controller: viewModel.startTimeController,
                  placeholder: 'YYYY-MM-DD HH:MM:SS',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '结束时间',
                child: FoxyNullableStringInput(
                  controller: viewModel.endTimeController,
                  placeholder: 'YYYY-MM-DD HH:MM:SS',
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
      DialogUtil.instance.success('世界事件数据已保存');
    } catch (error) {
      if (!context.mounted) return;
      DialogUtil.instance.error('保存失败：${FoxyExceptions.message(error)}');
    }
  }
}
