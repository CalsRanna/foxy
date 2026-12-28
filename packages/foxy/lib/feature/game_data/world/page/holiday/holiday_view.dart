import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/view_model/holiday_detail_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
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
      onSave: viewModel.persist,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingLg,
          children: [
            _buildBasicSection(context),
            _buildDurationSection(context),
            _buildCalendarFlagsSection(context),
            _buildDateSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildBasicSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.common.basicInfo,
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.holiday.fields.id,
              child: FoxyNumberInput<int>(
                controller: viewModel.idController,
                placeholder: 'ID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.holiday.fields.holidayNameId,
              child: FoxyNumberInput<int>(
                controller: viewModel.holidayNameIdController,
                placeholder: 'HolidayNameID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.holiday.fields.holidayDescriptionId,
              child: FoxyNumberInput<int>(
                controller: viewModel.holidayDescriptionIdController,
                placeholder: 'HolidayDescriptionID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.holiday.fields.textureFileName,
              child: FoxyStringInput(
                controller: viewModel.textureFileNameController,
                placeholder: 'TextureFileName',
              ),
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.holiday.fields.region,
              child: FoxyNumberInput<int>(
                controller: viewModel.regionController,
                placeholder: 'Region',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.holiday.fields.looping,
              child: FoxyNumberInput<int>(
                controller: viewModel.loopingController,
                placeholder: 'Looping',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.holiday.fields.priority,
              child: FoxyNumberInput<int>(
                controller: viewModel.priorityController,
                placeholder: 'Priority',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.holiday.fields.calendarFilterType,
              child: FoxyNumberInput<int>(
                controller: viewModel.calendarFilterTypeController,
                placeholder: 'CalendarFilterType',
              ),
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.holiday.fields.flags,
              child: FoxyNumberInput<int>(
                controller: viewModel.flagsController,
                placeholder: 'Flags',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCalendarFlagsSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.modules.holiday.titles.organisation,
      children: [
        _intRow([
          (
            context.t.modules.holiday.flags0,
            'CalendarFlags0',
            viewModel.calendarFlags0Controller,
          ),
          (
            context.t.modules.holiday.flags1,
            'CalendarFlags1',
            viewModel.calendarFlags1Controller,
          ),
          (
            context.t.modules.holiday.flags2,
            'CalendarFlags2',
            viewModel.calendarFlags2Controller,
          ),
          (
            context.t.modules.holiday.flags3,
            'CalendarFlags3',
            viewModel.calendarFlags3Controller,
          ),
        ]),
        _intRow([
          (
            context.t.modules.holiday.flags4,
            'CalendarFlags4',
            viewModel.calendarFlags4Controller,
          ),
          (
            context.t.modules.holiday.flags5,
            'CalendarFlags5',
            viewModel.calendarFlags5Controller,
          ),
          (
            context.t.modules.holiday.flags6,
            'CalendarFlags6',
            viewModel.calendarFlags6Controller,
          ),
          (
            context.t.modules.holiday.flags7,
            'CalendarFlags7',
            viewModel.calendarFlags7Controller,
          ),
        ]),
        _intRow([
          (
            context.t.modules.holiday.flags8,
            'CalendarFlags8',
            viewModel.calendarFlags8Controller,
          ),
          (
            context.t.modules.holiday.flags9,
            'CalendarFlags9',
            viewModel.calendarFlags9Controller,
          ),
        ]),
      ],
    );
  }

  Widget _buildDateSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.modules.holiday.titles.triggerDateEncoding,
      children: [
        _intRow([
          (
            context.t.modules.holiday.value0,
            'Date0',
            viewModel.date0Controller,
          ),
          (
            context.t.modules.holiday.value1,
            'Date1',
            viewModel.date1Controller,
          ),
          (
            context.t.modules.holiday.value2,
            'Date2',
            viewModel.date2Controller,
          ),
          (
            context.t.modules.holiday.value3,
            'Date3',
            viewModel.date3Controller,
          ),
        ]),
        _intRow([
          (
            context.t.modules.holiday.value4,
            'Date4',
            viewModel.date4Controller,
          ),
          (
            context.t.modules.holiday.value5,
            'Date5',
            viewModel.date5Controller,
          ),
          (
            context.t.modules.holiday.value6,
            'Date6',
            viewModel.date6Controller,
          ),
          (
            context.t.modules.holiday.value7,
            'Date7',
            viewModel.date7Controller,
          ),
        ]),
        _intRow([
          (
            context.t.modules.holiday.value8,
            'Date8',
            viewModel.date8Controller,
          ),
          (
            context.t.modules.holiday.value9,
            'Date9',
            viewModel.date9Controller,
          ),
          (
            context.t.modules.holiday.value10,
            'Date10',
            viewModel.date10Controller,
          ),
          (
            context.t.modules.holiday.value11,
            'Date11',
            viewModel.date11Controller,
          ),
        ]),
        _intRow([
          (
            context.t.modules.holiday.value12,
            'Date12',
            viewModel.date12Controller,
          ),
          (
            context.t.modules.holiday.value13,
            'Date13',
            viewModel.date13Controller,
          ),
          (
            context.t.modules.holiday.value14,
            'Date14',
            viewModel.date14Controller,
          ),
          (
            context.t.modules.holiday.value15,
            'Date15',
            viewModel.date15Controller,
          ),
        ]),
        _intRow([
          (
            context.t.modules.holiday.value16,
            'Date16',
            viewModel.date16Controller,
          ),
          (
            context.t.modules.holiday.value17,
            'Date17',
            viewModel.date17Controller,
          ),
          (
            context.t.modules.holiday.value18,
            'Date18',
            viewModel.date18Controller,
          ),
          (
            context.t.modules.holiday.value19,
            'Date19',
            viewModel.date19Controller,
          ),
        ]),
        _intRow([
          (
            context.t.modules.holiday.value20,
            'Date20',
            viewModel.date20Controller,
          ),
          (
            context.t.modules.holiday.value21,
            'Date21',
            viewModel.date21Controller,
          ),
          (
            context.t.modules.holiday.value22,
            'Date22',
            viewModel.date22Controller,
          ),
          (
            context.t.modules.holiday.value23,
            'Date23',
            viewModel.date23Controller,
          ),
        ]),
        _intRow([
          (
            context.t.modules.holiday.value24,
            'Date24',
            viewModel.date24Controller,
          ),
          (
            context.t.modules.holiday.value25,
            'Date25',
            viewModel.date25Controller,
          ),
        ]),
      ],
    );
  }

  Widget _buildDurationSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.modules.holiday.titles.periodDurationHours,
      children: [
        _intRow([
          (
            context.t.modules.holiday.value02,
            'Duration0',
            viewModel.duration0Controller,
          ),
          (
            context.t.modules.holiday.value110,
            'Duration1',
            viewModel.duration1Controller,
          ),
          (
            context.t.modules.holiday.value26,
            'Duration2',
            viewModel.duration2Controller,
          ),
          (
            context.t.modules.holiday.value32,
            'Duration3',
            viewModel.duration3Controller,
          ),
        ]),
        _intRow([
          (
            context.t.modules.holiday.value42,
            'Duration4',
            viewModel.duration4Controller,
          ),
          (
            context.t.modules.holiday.value52,
            'Duration5',
            viewModel.duration5Controller,
          ),
          (
            context.t.modules.holiday.value62,
            'Duration6',
            viewModel.duration6Controller,
          ),
          (
            context.t.modules.holiday.value72,
            'Duration7',
            viewModel.duration7Controller,
          ),
        ]),
        _intRow([
          (
            context.t.modules.holiday.value82,
            'Duration8',
            viewModel.duration8Controller,
          ),
          (
            context.t.modules.holiday.value92,
            'Duration9',
            viewModel.duration9Controller,
          ),
        ]),
      ],
    );
  }

  Widget _intRow(List<(String, String, NumberFieldController<int>)> fields) {
    return FoxyFormRow.detail(
      children: [
        for (final (label, placeholder, controller) in fields)
          FoxyFormItem(
            label: label,
            child: FoxyNumberInput<int>(
              controller: controller,
              placeholder: placeholder,
            ),
          ),
      ],
    );
  }
}
