import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/view_model/waypoint_data_point_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

class WaypointDataDialogForm extends StatelessWidget {
  final WaypointDataPointDetailViewModel viewModel;

  const WaypointDataDialogForm({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final fields = _WaypointFields(viewModel);
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: FoxyTheme.spacingLg,
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(child: fields.id),
            Expanded(child: fields.point),
            Expanded(child: fields.wpguid),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(child: fields.positionX),
            Expanded(child: fields.positionY),
            Expanded(child: fields.positionZ),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(child: fields.orientation),
            Expanded(child: fields.velocity),
            Expanded(child: fields.delay),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(child: fields.moveType),
            Expanded(child: fields.smoothTransition),
            const Expanded(child: SizedBox()),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(child: fields.action),
            Expanded(child: fields.actionChance),
            const Expanded(child: SizedBox()),
          ],
        ),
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
      onSave: () => _persist(context),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingLg,
          children: [
            _buildBasicSection(),
            _buildPositionSection(),
            _buildActionSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildActionSection() {
    final fields = _WaypointFields(viewModel);
    return FoxyFormSection(
      title: '移动与触发',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(child: fields.velocity),
            Expanded(child: fields.delay),
            Expanded(child: fields.action),
            Expanded(child: fields.actionChance),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(child: fields.wpguid),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  Widget _buildBasicSection() {
    final fields = _WaypointFields(viewModel);
    return FoxyFormSection(
      title: '基本信息',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(child: fields.id),
            Expanded(child: fields.point),
            Expanded(child: fields.moveType),
            Expanded(child: fields.smoothTransition),
          ],
        ),
      ],
    );
  }

  Widget _buildPositionSection() {
    final fields = _WaypointFields(viewModel);
    return FoxyFormSection(
      title: '空间坐标',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(child: fields.positionX),
            Expanded(child: fields.positionY),
            Expanded(child: fields.positionZ),
            Expanded(child: fields.orientation),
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

class _WaypointFields {
  final WaypointDataPointDetailViewModel viewModel;

  const _WaypointFields(this.viewModel);

  FoxyFormItem get action => FoxyFormItem(
    label: '触发动作',
    child: FoxyNumberInput<int>(
      controller: viewModel.actionController,
      placeholder: 'action',
    ),
  );

  FoxyFormItem get actionChance => FoxyFormItem(
    label: '触发概率(%)',
    child: FoxyNumberInput<int>(
      controller: viewModel.actionChanceController,
      placeholder: 'action_chance',
    ),
  );

  FoxyFormItem get delay => FoxyFormItem(
    label: '停留时间(ms)',
    child: FoxyNumberInput<int>(
      controller: viewModel.delayController,
      placeholder: 'delay',
    ),
  );

  FoxyFormItem get id => FoxyFormItem(
    label: '路径 ID',
    child: FoxyNumberInput<int>(
      controller: viewModel.idController,
      placeholder: 'id',
    ),
  );

  FoxyFormItem get moveType => FoxyFormItem(
    label: '移动方式',
    child: FoxyEnumPicker<int>(
      title: '移动方式',
      controller: viewModel.moveTypeController,
      options: WaypointConstants.moveTypes,
      placeholder: 'move_type',
    ),
  );

  FoxyFormItem get orientation => FoxyFormItem(
    label: '朝向',
    child: FoxyStringInput(
      controller: viewModel.orientationController,
      placeholder: 'orientation',
    ),
  );

  FoxyFormItem get point => FoxyFormItem(
    label: '点序号',
    child: FoxyNumberInput<int>(
      controller: viewModel.pointController,
      placeholder: 'point',
    ),
  );

  FoxyFormItem get positionX => FoxyFormItem(
    label: 'X 坐标',
    child: FoxyNumberInput<double>(
      controller: viewModel.positionXController,
      placeholder: 'position_x',
    ),
  );

  FoxyFormItem get positionY => FoxyFormItem(
    label: 'Y 坐标',
    child: FoxyNumberInput<double>(
      controller: viewModel.positionYController,
      placeholder: 'position_y',
    ),
  );

  FoxyFormItem get positionZ => FoxyFormItem(
    label: 'Z 坐标',
    child: FoxyNumberInput<double>(
      controller: viewModel.positionZController,
      placeholder: 'position_z',
    ),
  );

  FoxyFormItem get smoothTransition => FoxyFormItem(
    label: '平滑过渡',
    child: FoxyEnumPicker<int>(
      title: '平滑过渡',
      controller: viewModel.smoothTransitionController,
      options: WaypointConstants.smoothTransitionOptions,
      placeholder: 'smoothTransition',
    ),
  );

  FoxyFormItem get velocity => FoxyFormItem(
    label: '移动速度',
    child: FoxyNumberInput<double>(
      controller: viewModel.velocityController,
      placeholder: 'velocity',
    ),
  );

  FoxyFormItem get wpguid => FoxyFormItem(
    label: '节点 GUID',
    child: FoxyNumberInput<int>(
      controller: viewModel.wpguidController,
      placeholder: 'wpguid',
    ),
  );
}
