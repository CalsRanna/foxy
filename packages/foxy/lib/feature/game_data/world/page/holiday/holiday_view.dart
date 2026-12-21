import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/view_model/holiday_detail_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_ui/foxy_ui.dart';

class HolidayView extends StatelessWidget {
  final HolidayDetailViewModel viewModel;

  const HolidayView({super.key, required this.viewModel});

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
            _buildDurationSection(),
            _buildCalendarFlagsSection(),
            _buildDateSection(),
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
                label: '节日名称 ID',
                child: FoxyNumberInput<int>(
                  controller: viewModel.holidayNameIdController,
                  placeholder: 'HolidayNameID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '节日描述 ID',
                child: FoxyNumberInput<int>(
                  controller: viewModel.holidayDescriptionIdController,
                  placeholder: 'HolidayDescriptionID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '日历纹理',
                child: FoxyStringInput(
                  controller: viewModel.textureFileNameController,
                  placeholder: 'TextureFileName',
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
                label: '区域',
                child: FoxyNumberInput<int>(
                  controller: viewModel.regionController,
                  placeholder: 'Region',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '循环模式',
                child: FoxyNumberInput<int>(
                  controller: viewModel.loopingController,
                  placeholder: 'Looping',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '优先级',
                child: FoxyNumberInput<int>(
                  controller: viewModel.priorityController,
                  placeholder: 'Priority',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '筛选类型',
                child: FoxyNumberInput<int>(
                  controller: viewModel.calendarFilterTypeController,
                  placeholder: 'CalendarFilterType',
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
                label: '标志',
                child: FoxyNumberInput<int>(
                  controller: viewModel.flagsController,
                  placeholder: 'Flags',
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

  Widget _buildCalendarFlagsSection() {
    return FoxyFormSection(
      title: '日历标志',
      children: [
        _intRow([
          ('标志 0', 'CalendarFlags0', viewModel.calendarFlags0Controller),
          ('标志 1', 'CalendarFlags1', viewModel.calendarFlags1Controller),
          ('标志 2', 'CalendarFlags2', viewModel.calendarFlags2Controller),
          ('标志 3', 'CalendarFlags3', viewModel.calendarFlags3Controller),
        ]),
        _intRow([
          ('标志 4', 'CalendarFlags4', viewModel.calendarFlags4Controller),
          ('标志 5', 'CalendarFlags5', viewModel.calendarFlags5Controller),
          ('标志 6', 'CalendarFlags6', viewModel.calendarFlags6Controller),
          ('标志 7', 'CalendarFlags7', viewModel.calendarFlags7Controller),
        ]),
        _intRow([
          ('标志 8', 'CalendarFlags8', viewModel.calendarFlags8Controller),
          ('标志 9', 'CalendarFlags9', viewModel.calendarFlags9Controller),
        ]),
      ],
    );
  }

  Widget _buildDateSection() {
    return FoxyFormSection(
      title: '触发日期编码',
      children: [
        _intRow([
          ('日期 0', 'Date0', viewModel.date0Controller),
          ('日期 1', 'Date1', viewModel.date1Controller),
          ('日期 2', 'Date2', viewModel.date2Controller),
          ('日期 3', 'Date3', viewModel.date3Controller),
        ]),
        _intRow([
          ('日期 4', 'Date4', viewModel.date4Controller),
          ('日期 5', 'Date5', viewModel.date5Controller),
          ('日期 6', 'Date6', viewModel.date6Controller),
          ('日期 7', 'Date7', viewModel.date7Controller),
        ]),
        _intRow([
          ('日期 8', 'Date8', viewModel.date8Controller),
          ('日期 9', 'Date9', viewModel.date9Controller),
          ('日期 10', 'Date10', viewModel.date10Controller),
          ('日期 11', 'Date11', viewModel.date11Controller),
        ]),
        _intRow([
          ('日期 12', 'Date12', viewModel.date12Controller),
          ('日期 13', 'Date13', viewModel.date13Controller),
          ('日期 14', 'Date14', viewModel.date14Controller),
          ('日期 15', 'Date15', viewModel.date15Controller),
        ]),
        _intRow([
          ('日期 16', 'Date16', viewModel.date16Controller),
          ('日期 17', 'Date17', viewModel.date17Controller),
          ('日期 18', 'Date18', viewModel.date18Controller),
          ('日期 19', 'Date19', viewModel.date19Controller),
        ]),
        _intRow([
          ('日期 20', 'Date20', viewModel.date20Controller),
          ('日期 21', 'Date21', viewModel.date21Controller),
          ('日期 22', 'Date22', viewModel.date22Controller),
          ('日期 23', 'Date23', viewModel.date23Controller),
        ]),
        _intRow([
          ('日期 24', 'Date24', viewModel.date24Controller),
          ('日期 25', 'Date25', viewModel.date25Controller),
        ]),
      ],
    );
  }

  Widget _buildDurationSection() {
    return FoxyFormSection(
      title: '阶段持续小时',
      children: [
        _intRow([
          ('时长 0', 'Duration0', viewModel.duration0Controller),
          ('时长 1', 'Duration1', viewModel.duration1Controller),
          ('时长 2', 'Duration2', viewModel.duration2Controller),
          ('时长 3', 'Duration3', viewModel.duration3Controller),
        ]),
        _intRow([
          ('时长 4', 'Duration4', viewModel.duration4Controller),
          ('时长 5', 'Duration5', viewModel.duration5Controller),
          ('时长 6', 'Duration6', viewModel.duration6Controller),
          ('时长 7', 'Duration7', viewModel.duration7Controller),
        ]),
        _intRow([
          ('时长 8', 'Duration8', viewModel.duration8Controller),
          ('时长 9', 'Duration9', viewModel.duration9Controller),
        ]),
      ],
    );
  }

  Widget _intRow(List<(String, String, NumberFieldController<int>)> fields) {
    assert(fields.length <= 4);

    Widget field(int index) {
      if (index >= fields.length) return const SizedBox();
      final entry = fields[index];
      return FoxyFormItem(
        label: entry.$1,
        child: FoxyNumberInput<int>(
          controller: entry.$3,
          placeholder: entry.$2,
        ),
      );
    }

    return Row(
      spacing: FoxyTheme.spacingSm,
      children: [
        Expanded(child: field(0)),
        Expanded(child: field(1)),
        Expanded(child: field(2)),
        Expanded(child: field(3)),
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
