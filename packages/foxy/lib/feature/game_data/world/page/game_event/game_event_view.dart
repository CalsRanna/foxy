import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/game_event_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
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
      onSave: viewModel.persist,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingLg,
          children: [
            _buildBasicSection(context),
            _buildScheduleSection(context),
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
              label: context.t.modules.gameEvent.fields.eventEntry,
              child: FoxyNumberInput<int>(
                controller: viewModel.eventEntryController,
                placeholder: 'eventEntry',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gameEvent.fields.holiday,
              child: FoxyEntityPicker(
                delegate: WorldEntityPickerDelegates.holiday,
                controller: viewModel.holidayController,
                placeholder: 'holiday',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gameEvent.fields.holidayStage,
              child: FoxyNumberInput<int>(
                controller: viewModel.holidayStageController,
                placeholder: 'holidayStage',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gameEvent.fields.worldEvent,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.gameEvent.fields.worldEvent,
                controller: viewModel.worldEventController,
                options: GameEventConstants.worldEventTypes,
                placeholder: 'world_event',
              ),
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.gameEvent.fields.announce,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.gameEvent.fields.announce,
                controller: viewModel.announceController,
                options: GameEventConstants.announceModes,
                placeholder: 'announce',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gameEvent.fields.description,
              child: FoxyStringInput(
                controller: viewModel.descriptionController,
                placeholder: 'description',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildScheduleSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.modules.gameEvent.titles.timeAndCycle,
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.gameEvent.fields.startTime,
              child: FoxyStringInput(
                controller: viewModel.startTimeController,
                placeholder: 'start_time',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gameEvent.fields.endTime,
              child: FoxyStringInput(
                controller: viewModel.endTimeController,
                placeholder: 'end_time',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gameEvent.fields.occurence,
              child: FoxyNumberInput<int>(
                controller: viewModel.occurenceController,
                placeholder: 'occurence',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gameEvent.fields.length,
              child: FoxyNumberInput<int>(
                controller: viewModel.lengthController,
                placeholder: 'length',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
