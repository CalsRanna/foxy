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
            context.t.modules.holiday.fields.flags0,
            'CalendarFlags0',
            viewModel.calendarFlags0Controller,
          ),
          (
            context.t.modules.holiday.fields.flags1,
            'CalendarFlags1',
            viewModel.calendarFlags1Controller,
          ),
          (
            context.t.modules.holiday.fields.flags2,
            'CalendarFlags2',
            viewModel.calendarFlags2Controller,
          ),
          (
            context.t.modules.holiday.fields.flags3,
            'CalendarFlags3',
            viewModel.calendarFlags3Controller,
          ),
        ]),
        _intRow([
          (
            context.t.modules.holiday.fields.flags4,
            'CalendarFlags4',
            viewModel.calendarFlags4Controller,
          ),
          (
            context.t.modules.holiday.fields.flags5,
            'CalendarFlags5',
            viewModel.calendarFlags5Controller,
          ),
          (
            context.t.modules.holiday.fields.flags6,
            'CalendarFlags6',
            viewModel.calendarFlags6Controller,
          ),
          (
            context.t.modules.holiday.fields.flags7,
            'CalendarFlags7',
            viewModel.calendarFlags7Controller,
          ),
        ]),
        _intRow([
          (
            context.t.modules.holiday.fields.flags8,
            'CalendarFlags8',
            viewModel.calendarFlags8Controller,
          ),
          (
            context.t.modules.holiday.fields.flags9,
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
            context.t.modules.holiday.fields.value0,
            'Date0',
            viewModel.date0Controller,
          ),
          (
            context.t.modules.holiday.fields.value1,
            'Date1',
            viewModel.date1Controller,
          ),
          (
            context.t.modules.holiday.fields.value2,
            'Date2',
            viewModel.date2Controller,
          ),
          (
            context.t.modules.holiday.fields.value3,
            'Date3',
            viewModel.date3Controller,
          ),
        ]),
        _intRow([
          (
            context.t.modules.holiday.fields.value4,
            'Date4',
            viewModel.date4Controller,
          ),
          (
            context.t.modules.holiday.fields.value5,
            'Date5',
            viewModel.date5Controller,
          ),
          (
            context.t.modules.holiday.fields.value6,
            'Date6',
            viewModel.date6Controller,
          ),
          (
            context.t.modules.holiday.fields.value7,
            'Date7',
            viewModel.date7Controller,
          ),
        ]),
        _intRow([
          (
            context.t.modules.holiday.fields.value8,
            'Date8',
            viewModel.date8Controller,
          ),
          (
            context.t.modules.holiday.fields.value9,
            'Date9',
            viewModel.date9Controller,
          ),
          (
            context.t.modules.holiday.fields.value10,
            'Date10',
            viewModel.date10Controller,
          ),
          (
            context.t.modules.holiday.fields.value11,
            'Date11',
            viewModel.date11Controller,
          ),
        ]),
        _intRow([
          (
            context.t.modules.holiday.fields.value12,
            'Date12',
            viewModel.date12Controller,
          ),
          (
            context.t.modules.holiday.fields.value13,
            'Date13',
            viewModel.date13Controller,
          ),
          (
            context.t.modules.holiday.fields.value14,
            'Date14',
            viewModel.date14Controller,
          ),
          (
            context.t.modules.holiday.fields.value15,
            'Date15',
            viewModel.date15Controller,
          ),
        ]),
        _intRow([
          (
            context.t.modules.holiday.fields.value16,
            'Date16',
            viewModel.date16Controller,
          ),
          (
            context.t.modules.holiday.fields.value17,
            'Date17',
            viewModel.date17Controller,
          ),
          (
            context.t.modules.holiday.fields.value18,
            'Date18',
            viewModel.date18Controller,
          ),
          (
            context.t.modules.holiday.fields.value19,
            'Date19',
            viewModel.date19Controller,
          ),
        ]),
        _intRow([
          (
            context.t.modules.holiday.fields.value20,
            'Date20',
            viewModel.date20Controller,
          ),
          (
            context.t.modules.holiday.fields.value21,
            'Date21',
            viewModel.date21Controller,
          ),
          (
            context.t.modules.holiday.fields.value22,
            'Date22',
            viewModel.date22Controller,
          ),
          (
            context.t.modules.holiday.fields.value23,
            'Date23',
            viewModel.date23Controller,
          ),
        ]),
        _intRow([
          (
            context.t.modules.holiday.fields.value24,
            'Date24',
            viewModel.date24Controller,
          ),
          (
            context.t.modules.holiday.fields.value25,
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
            context.t.modules.holiday.fields.value02,
            'Duration0',
            viewModel.duration0Controller,
          ),
          (
            context.t.modules.holiday.fields.value110,
            'Duration1',
            viewModel.duration1Controller,
          ),
          (
            context.t.modules.holiday.fields.value26,
            'Duration2',
            viewModel.duration2Controller,
          ),
          (
            context.t.modules.holiday.fields.value32,
            'Duration3',
            viewModel.duration3Controller,
          ),
        ]),
        _intRow([
          (
            context.t.modules.holiday.fields.value42,
            'Duration4',
            viewModel.duration4Controller,
          ),
          (
            context.t.modules.holiday.fields.value52,
            'Duration5',
            viewModel.duration5Controller,
          ),
          (
            context.t.modules.holiday.fields.value62,
            'Duration6',
            viewModel.duration6Controller,
          ),
          (
            context.t.modules.holiday.fields.value72,
            'Duration7',
            viewModel.duration7Controller,
          ),
        ]),
        _intRow([
          (
            context.t.modules.holiday.fields.value82,
            'Duration8',
            viewModel.duration8Controller,
          ),
          (
            context.t.modules.holiday.fields.value92,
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
