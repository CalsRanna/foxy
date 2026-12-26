import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/game_object_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

class GameObjectDialogForm extends StatelessWidget {
  final GameObjectDetailViewModel viewModel;

  const GameObjectDialogForm({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final fields = _GameObjectFields(viewModel);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingLg,
      children: [
        FoxyFormRow.dialog(
          children: [fields.guid, fields.state, fields.animProgress],
        ),
        FoxyFormRow.dialog(
          children: [fields.mapId, fields.zoneId, fields.areaId],
        ),
        FoxyDialog.sectionTitle(context, '位置与旋转'),
        FoxyFormRow.dialog(
          children: [fields.positionX, fields.positionY, fields.positionZ],
        ),
        FoxyFormRow.dialog(
          children: [fields.rotation0, fields.rotation1, fields.rotation2],
        ),
        FoxyFormRow.dialog(children: [fields.rotation3, fields.orientation]),
        FoxyDialog.sectionTitle(context, '刷新与脚本'),
        FoxyFormRow.dialog(
          children: [fields.phaseMask, fields.spawnMask, fields.spawnTimeSecs],
        ),
        FoxyFormRow.dialog(children: [fields.scriptName, fields.spawnComment]),
      ],
    );
  }
}

class GameObjectView extends StatelessWidget {
  final GameObjectDetailViewModel viewModel;

  const GameObjectView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final fields = _GameObjectFields(viewModel);
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: viewModel.persist,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingLg,
          children: [
            FoxyFormSection(
              title: '基本信息',
              children: [
                FoxyFormRow.detail(
                  children: [
                    fields.guid,
                    fields.id,
                    fields.state,
                    fields.animProgress,
                  ],
                ),
                FoxyFormRow.detail(
                  children: [
                    fields.mapId,
                    fields.zoneId,
                    fields.areaId,
                    fields.phaseMask,
                  ],
                ),
              ],
            ),
            FoxyFormSection(
              title: '位置与旋转',
              children: [
                FoxyFormRow.detail(
                  children: [
                    fields.positionX,
                    fields.positionY,
                    fields.positionZ,
                    fields.orientation,
                  ],
                ),
                FoxyFormRow.detail(
                  children: [
                    fields.rotation0,
                    fields.rotation1,
                    fields.rotation2,
                    fields.rotation3,
                  ],
                ),
              ],
            ),
            FoxyFormSection(
              title: '刷新与脚本',
              children: [
                FoxyFormRow.detail(
                  children: [
                    fields.spawnMask,
                    fields.spawnTimeSecs,
                    fields.scriptName,
                    fields.spawnComment,
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _GameObjectFields {
  final GameObjectDetailViewModel viewModel;

  const _GameObjectFields(this.viewModel);

  FoxyFormItem get animProgress => FoxyFormItem(
    label: '动画进度',
    child: FoxyNumberInput<int>(
      controller: viewModel.animProgressController,
      placeholder: 'animprogress',
    ),
  );

  FoxyFormItem get areaId => FoxyFormItem(
    label: '子区域',
    child: FoxyEntityPicker(
      delegate: WorldEntityPickerDelegates.areaTable,
      controller: viewModel.areaIdController,
      placeholder: 'areaId',
    ),
  );

  FoxyFormItem get guid => FoxyFormItem(
    label: 'GUID',
    child: FoxyNumberInput<int>(
      controller: viewModel.guidController,
      placeholder: 'guid',
    ),
  );

  FoxyFormItem get id => FoxyFormItem(
    label: '游戏对象模板',
    child: FoxyEntityPicker(
      delegate: WorldEntityPickerDelegates.gameObjectTemplate,
      controller: viewModel.idController,
      placeholder: 'id',
    ),
  );

  FoxyFormItem get mapId => FoxyFormItem(
    label: '地图',
    child: FoxyEntityPicker(
      delegate: ReferenceEntityPickerDelegates.map,
      controller: viewModel.mapIdController,
      placeholder: 'map',
    ),
  );

  FoxyFormItem get orientation => FoxyFormItem(
    label: '朝向（弧度）',
    child: FoxyNumberInput<double>(
      controller: viewModel.orientationController,
      placeholder: 'orientation',
    ),
  );

  FoxyFormItem get phaseMask => FoxyFormItem(
    label: '相位掩码',
    child: FoxyNumberInput<int>(
      controller: viewModel.phaseMaskController,
      placeholder: 'phaseMask',
    ),
  );

  FoxyFormItem get positionX => FoxyFormItem(
    label: '坐标 X',
    child: FoxyNumberInput<double>(
      controller: viewModel.positionXController,
      placeholder: 'position_x',
    ),
  );

  FoxyFormItem get positionY => FoxyFormItem(
    label: '坐标 Y',
    child: FoxyNumberInput<double>(
      controller: viewModel.positionYController,
      placeholder: 'position_y',
    ),
  );

  FoxyFormItem get positionZ => FoxyFormItem(
    label: '坐标 Z',
    child: FoxyNumberInput<double>(
      controller: viewModel.positionZController,
      placeholder: 'position_z',
    ),
  );

  FoxyFormItem get rotation0 => FoxyFormItem(
    label: '旋转 X',
    child: FoxyNumberInput<double>(
      controller: viewModel.rotation0Controller,
      placeholder: 'rotation0',
    ),
  );

  FoxyFormItem get rotation1 => FoxyFormItem(
    label: '旋转 Y',
    child: FoxyNumberInput<double>(
      controller: viewModel.rotation1Controller,
      placeholder: 'rotation1',
    ),
  );

  FoxyFormItem get rotation2 => FoxyFormItem(
    label: '旋转 Z',
    child: FoxyNumberInput<double>(
      controller: viewModel.rotation2Controller,
      placeholder: 'rotation2',
    ),
  );

  FoxyFormItem get rotation3 => FoxyFormItem(
    label: '旋转 W',
    child: FoxyNumberInput<double>(
      controller: viewModel.rotation3Controller,
      placeholder: 'rotation3',
    ),
  );

  FoxyFormItem get scriptName => FoxyFormItem(
    label: '脚本名',
    child: FoxyStringInput(
      controller: viewModel.scriptNameController,
      placeholder: 'ScriptName',
    ),
  );

  FoxyFormItem get spawnComment => FoxyFormItem(
    label: '备注',
    child: FoxyStringInput(
      controller: viewModel.spawnCommentController,
      placeholder: 'Comment',
    ),
  );

  FoxyFormItem get spawnMask => FoxyFormItem(
    label: '刷新难度',
    child: FoxyFlagPicker(
      title: '刷新难度',
      flags: ConditionValueConfig.conditionSpawnMaskFlags,
      controller: viewModel.spawnMaskController,
      placeholder: 'spawnMask',
    ),
  );

  FoxyFormItem get spawnTimeSecs => FoxyFormItem(
    label: '刷新秒数',
    child: FoxyNumberInput<int>(
      controller: viewModel.spawnTimeSecsController,
      placeholder: 'spawntimesecs',
    ),
  );

  FoxyFormItem get state => FoxyFormItem(
    label: '对象状态',
    child: FoxyEnumPicker<int>(
      title: '对象状态',
      options: GameObjectConstants.stateOptions,
      controller: viewModel.stateController,
      placeholder: 'state',
    ),
  );

  FoxyFormItem get zoneId => FoxyFormItem(
    label: '区域',
    child: FoxyEntityPicker(
      delegate: WorldEntityPickerDelegates.areaTable,
      controller: viewModel.zoneIdController,
      placeholder: 'zoneId',
    ),
  );
}
