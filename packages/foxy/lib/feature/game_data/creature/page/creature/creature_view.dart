import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_detail_view_model.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

class CreatureDialogForm extends StatelessWidget {
  final CreatureDetailViewModel viewModel;

  const CreatureDialogForm({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final fields = _CreatureFields(viewModel);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingLg,
      children: [
        FoxyFormRow.dialog(
          children: [fields.guid, fields.equipmentId, fields.createObject],
        ),
        FoxyFormRow.dialog(
          children: [fields.mapId, fields.zoneId, fields.areaId],
        ),
        FoxyFormRow.dialog(
          children: [fields.positionX, fields.positionY, fields.positionZ],
        ),
        FoxyDialog.sectionTitle(context, '刷新与移动'),
        FoxyFormRow.dialog(
          children: [fields.phaseMask, fields.spawnMask, fields.spawnTimeSecs],
        ),
        FoxyFormRow.dialog(
          children: [
            fields.movementType,
            fields.wanderDistance,
            fields.orientation,
          ],
        ),
        FoxyFormRow.dialog(
          children: [fields.currentWaypoint, fields.curHealth, fields.curMana],
        ),
        FoxyDialog.sectionTitle(context, '实例覆盖'),
        FoxyFormRow.dialog(
          children: [fields.npcFlag, fields.unitFlags, fields.dynamicFlags],
        ),
        FoxyFormRow.dialog(children: [fields.scriptName, fields.spawnComment]),
      ],
    );
  }
}

class CreatureView extends StatelessWidget {
  final CreatureDetailViewModel viewModel;

  const CreatureView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final fields = _CreatureFields(viewModel);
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
                    fields.equipmentId,
                    fields.createObject,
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
                FoxyFormRow.detail(
                  children: [
                    fields.positionX,
                    fields.positionY,
                    fields.positionZ,
                    fields.orientation,
                  ],
                ),
              ],
            ),
            FoxyFormSection(
              title: '刷新与移动',
              children: [
                FoxyFormRow.detail(
                  children: [
                    fields.spawnMask,
                    fields.spawnTimeSecs,
                    fields.movementType,
                    fields.wanderDistance,
                  ],
                ),
                FoxyFormRow.detail(
                  children: [
                    fields.currentWaypoint,
                    fields.curHealth,
                    fields.curMana,
                  ],
                ),
              ],
            ),
            FoxyFormSection(
              title: '实例覆盖',
              children: [
                FoxyFormRow.detail(
                  children: [
                    fields.npcFlag,
                    fields.unitFlags,
                    fields.dynamicFlags,
                  ],
                ),
                FoxyFormRow.detail(
                  children: [fields.scriptName, fields.spawnComment],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CreatureFields {
  final CreatureDetailViewModel viewModel;

  const _CreatureFields(this.viewModel);

  FoxyFormItem get areaId => FoxyFormItem(
    label: '子区域',
    child: FoxyEntityPicker(
      delegate: WorldEntityPickerDelegates.areaTable,
      controller: viewModel.areaIdController,
      placeholder: 'areaId',
    ),
  );

  FoxyFormItem get createObject => FoxyFormItem(
    label: '创建对象',
    child: FoxyEnumPicker<int>(
      title: '创建对象',
      options: CreatureEnums.booleanOptions,
      controller: viewModel.createObjectController,
      placeholder: 'CreateObject',
    ),
  );

  FoxyFormItem get curHealth => FoxyFormItem(
    label: '当前生命值',
    child: FoxyNumberInput<int>(
      controller: viewModel.curHealthController,
      placeholder: 'curhealth',
    ),
  );

  FoxyFormItem get curMana => FoxyFormItem(
    label: '当前法力值',
    child: FoxyNumberInput<int>(
      controller: viewModel.curManaController,
      placeholder: 'curmana',
    ),
  );

  FoxyFormItem get currentWaypoint => FoxyFormItem(
    label: '当前路径点',
    child: FoxyNumberInput<int>(
      controller: viewModel.currentWaypointController,
      placeholder: 'currentwaypoint',
    ),
  );

  FoxyFormItem get dynamicFlags => FoxyFormItem(
    label: '动态标志',
    child: FoxyFlagPicker(
      title: '动态标志',
      flags: CreatureFlags.dynamicFlagOptions,
      controller: viewModel.dynamicFlagsController,
      placeholder: 'dynamicflags',
    ),
  );

  FoxyFormItem get equipmentId => FoxyFormItem(
    label: '装备编号',
    child: FoxyNumberInput<int>(
      controller: viewModel.equipmentIdController,
      placeholder: 'equipment_id',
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
    label: '生物模板',
    child: FoxyEntityPicker(
      delegate: CreatureEntityPickerDelegates.creatureTemplate,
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

  FoxyFormItem get movementType => FoxyFormItem(
    label: '移动方式',
    child: FoxyEnumPicker<int>(
      title: '移动方式',
      options: CreatureEnums.movementTypeOptions,
      controller: viewModel.movementTypeController,
      placeholder: 'MovementType',
    ),
  );

  FoxyFormItem get npcFlag => FoxyFormItem(
    label: 'NPC 标志',
    child: FoxyFlagPicker(
      title: 'NPC 标志',
      flags: CreatureFlags.npcFlagOptions,
      controller: viewModel.npcFlagController,
      placeholder: 'npcflag',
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

  FoxyFormItem get unitFlags => FoxyFormItem(
    label: '单位标志',
    child: FoxyFlagPicker(
      title: '单位标志',
      flags: CreatureFlags.unitFlagOptions,
      controller: viewModel.unitFlagsController,
      placeholder: 'unit_flags',
    ),
  );

  FoxyFormItem get wanderDistance => FoxyFormItem(
    label: '游荡距离',
    child: FoxyNumberInput<double>(
      controller: viewModel.wanderDistanceController,
      placeholder: 'wander_distance',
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
