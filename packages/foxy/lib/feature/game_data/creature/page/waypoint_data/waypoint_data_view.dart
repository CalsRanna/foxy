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
    return FoxyFormSection(
      title: '移动与触发',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '移动速度',
                child: FoxyNumberInput<double>(
                  controller: viewModel.velocityController,
                  placeholder: 'velocity',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '停留时间',
                child: FoxyNumberInput<int>(
                  controller: viewModel.delayController,
                  placeholder: 'delay',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '触发动作',
                child: FoxyNumberInput<int>(
                  controller: viewModel.actionController,
                  placeholder: 'action',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '触发概率',
                child: FoxyNumberInput<int>(
                  controller: viewModel.actionChanceController,
                  placeholder: 'action_chance',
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
                label: '节点 GUID',
                child: FoxyNumberInput<int>(
                  controller: viewModel.wpguidController,
                  placeholder: 'wpguid',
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

  Widget _buildBasicSection() {
    return FoxyFormSection(
      title: '基本信息',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '路径 ID',
                child: FoxyNumberInput<int>(
                  controller: viewModel.idController,
                  placeholder: 'id',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '点序号',
                child: FoxyNumberInput<int>(
                  controller: viewModel.pointController,
                  placeholder: 'point',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '移动方式',
                child: FoxyEnumPicker<int>(
                  title: '移动方式',
                  controller: viewModel.moveTypeController,
                  options: WaypointConstants.moveTypes,
                  placeholder: 'move_type',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '平滑过渡',
                child: FoxyEnumPicker<int>(
                  title: '平滑过渡',
                  controller: viewModel.smoothTransitionController,
                  options: WaypointConstants.smoothTransitionOptions,
                  placeholder: 'smoothTransition',
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPositionSection() {
    return FoxyFormSection(
      title: '空间坐标',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: 'X 坐标',
                child: FoxyNumberInput<double>(
                  controller: viewModel.positionXController,
                  placeholder: 'position_x',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: 'Y 坐标',
                child: FoxyNumberInput<double>(
                  controller: viewModel.positionYController,
                  placeholder: 'position_y',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: 'Z 坐标',
                child: FoxyNumberInput<double>(
                  controller: viewModel.positionZController,
                  placeholder: 'position_z',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '朝向',
                child: FoxyStringInput(
                  controller: viewModel.orientationController,
                  placeholder: 'orientation',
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
