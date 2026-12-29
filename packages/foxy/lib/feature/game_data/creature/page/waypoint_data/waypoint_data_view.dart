import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/view_model/waypoint_data_point_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';

class WaypointDataDialogForm extends StatelessWidget {
  final WaypointDataPointDetailViewModel viewModel;

  const WaypointDataDialogForm({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final fields = _WaypointFields(viewModel, context.t);
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: FoxyTheme.spacingLg,
      children: [
        FoxyFormRow.dialog(children: [fields.id, fields.point, fields.wpguid]),
        FoxyFormRow.dialog(
          children: [fields.positionX, fields.positionY, fields.positionZ],
        ),
        FoxyFormRow.dialog(
          children: [fields.orientation, fields.velocity, fields.delay],
        ),
        FoxyFormRow.dialog(
          children: [fields.moveType, fields.smoothTransition],
        ),
        FoxyFormRow.dialog(children: [fields.action, fields.actionChance]),
      ],
    );
  }
}

class WaypointDataView extends StatelessWidget {
  final WaypointDataPointDetailViewModel viewModel;

  const WaypointDataView({super.key, required this.viewModel});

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
            _buildPositionSection(context),
            _buildActionSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildActionSection(BuildContext context) {
    final fields = _WaypointFields(viewModel, context.t);
    return FoxyFormSection(
      title: context.t.modules.waypointData.titles.movementAndTriggers,
      children: [
        FoxyFormRow.detail(
          children: [
            fields.velocity,
            fields.delay,
            fields.action,
            fields.actionChance,
          ],
        ),
        FoxyFormRow.detail(children: [fields.wpguid]),
      ],
    );
  }

  Widget _buildBasicSection(BuildContext context) {
    final fields = _WaypointFields(viewModel, context.t);
    return FoxyFormSection(
      title: context.t.common.basicInfo,
      children: [
        FoxyFormRow.detail(
          children: [
            fields.id,
            fields.point,
            fields.moveType,
            fields.smoothTransition,
          ],
        ),
      ],
    );
  }

  Widget _buildPositionSection(BuildContext context) {
    final fields = _WaypointFields(viewModel, context.t);
    return FoxyFormSection(
      title: context.t.modules.waypointData.titles.spaceCoordinates,
      children: [
        FoxyFormRow.detail(
          children: [
            fields.positionX,
            fields.positionY,
            fields.positionZ,
            fields.orientation,
          ],
        ),
      ],
    );
  }
}

class _WaypointFields {
  final FoxyTexts texts;
  final WaypointDataPointDetailViewModel viewModel;

  const _WaypointFields(this.viewModel, this.texts);

  FoxyFormItem get action => FoxyFormItem(
    label: texts.modules.waypointData.fields.action,
    child: FoxyNumberInput<int>(
      controller: viewModel.actionController,
      placeholder: 'action',
    ),
  );

  FoxyFormItem get actionChance => FoxyFormItem(
    label: texts.modules.waypointData.fields.actionChance,
    child: FoxyNumberInput<int>(
      controller: viewModel.actionChanceController,
      placeholder: 'action_chance',
    ),
  );

  FoxyFormItem get delay => FoxyFormItem(
    label: texts.modules.waypointData.fields.delay,
    child: FoxyNumberInput<int>(
      controller: viewModel.delayController,
      placeholder: 'delay',
    ),
  );

  FoxyFormItem get id => FoxyFormItem(
    label: texts.modules.waypointData.fields.id,
    child: FoxyNumberInput<int>(
      controller: viewModel.idController,
      placeholder: 'id',
    ),
  );

  FoxyFormItem get moveType => FoxyFormItem(
    label: texts.modules.waypointData.fields.moveType,
    child: FoxyEnumPicker<int>(
      title: texts.modules.waypointData.fields.moveType,
      controller: viewModel.moveTypeController,
      options: WaypointConstants.moveTypes,
      placeholder: 'move_type',
    ),
  );

  FoxyFormItem get orientation => FoxyFormItem(
    label: texts.modules.waypointData.fields.orientation,
    child: FoxyStringInput(
      controller: viewModel.orientationController,
      placeholder: 'orientation',
    ),
  );

  FoxyFormItem get point => FoxyFormItem(
    label: texts.modules.waypointData.fields.point,
    child: FoxyNumberInput<int>(
      controller: viewModel.pointController,
      placeholder: 'point',
    ),
  );

  FoxyFormItem get positionX => FoxyFormItem(
    label: texts.modules.waypointData.fields.positionX,
    child: FoxyNumberInput<double>(
      controller: viewModel.positionXController,
      placeholder: 'position_x',
    ),
  );

  FoxyFormItem get positionY => FoxyFormItem(
    label: texts.modules.waypointData.fields.positionY,
    child: FoxyNumberInput<double>(
      controller: viewModel.positionYController,
      placeholder: 'position_y',
    ),
  );

  FoxyFormItem get positionZ => FoxyFormItem(
    label: texts.modules.waypointData.fields.positionZ,
    child: FoxyNumberInput<double>(
      controller: viewModel.positionZController,
      placeholder: 'position_z',
    ),
  );

  FoxyFormItem get smoothTransition => FoxyFormItem(
    label: texts.modules.waypointData.fields.smoothTransition,
    child: FoxyEnumPicker<int>(
      title: texts.modules.waypointData.fields.smoothTransition,
      controller: viewModel.smoothTransitionController,
      options: WaypointConstants.smoothTransitionOptions,
      placeholder: 'smoothTransition',
    ),
  );

  FoxyFormItem get velocity => FoxyFormItem(
    label: texts.modules.waypointData.fields.velocity,
    child: FoxyNumberInput<double>(
      controller: viewModel.velocityController,
      placeholder: 'velocity',
    ),
  );

  FoxyFormItem get wpguid => FoxyFormItem(
    label: texts.modules.waypointData.fields.wpguid,
    child: FoxyNumberInput<int>(
      controller: viewModel.wpguidController,
      placeholder: 'wpguid',
    ),
  );
}
