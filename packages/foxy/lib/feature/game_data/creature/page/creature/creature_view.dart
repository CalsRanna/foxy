import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_detail_view_model.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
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
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(child: fields.guid),
            Expanded(child: fields.equipmentId),
            Expanded(child: fields.createObject),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(child: fields.mapId),
            Expanded(child: fields.zoneId),
            Expanded(child: fields.areaId),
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
        FoxyDialog.sectionTitle(context, '刷新与移动'),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(child: fields.phaseMask),
            Expanded(child: fields.spawnMask),
            Expanded(child: fields.spawnTimeSecs),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(child: fields.movementType),
            Expanded(child: fields.wanderDistance),
            Expanded(child: fields.orientation),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(child: fields.currentWaypoint),
            Expanded(child: fields.curHealth),
            Expanded(child: fields.curMana),
          ],
        ),
        FoxyDialog.sectionTitle(context, '实例覆盖'),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(child: fields.npcFlag),
            Expanded(child: fields.unitFlags),
            Expanded(child: fields.dynamicFlags),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(child: fields.scriptName),
            Expanded(child: fields.spawnComment),
            const Expanded(child: SizedBox()),
          ],
        ),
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
      onSave: () => _persist(context),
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
                _row(
                  fields.guid,
                  fields.id,
                  fields.equipmentId,
                  fields.createObject,
                ),
                _row(
                  fields.mapId,
                  fields.zoneId,
                  fields.areaId,
                  fields.phaseMask,
                ),
                _row(
                  fields.positionX,
                  fields.positionY,
                  fields.positionZ,
                  fields.orientation,
                ),
              ],
            ),
            FoxyFormSection(
              title: '刷新与移动',
              children: [
                _row(
                  fields.spawnMask,
                  fields.spawnTimeSecs,
                  fields.movementType,
                  fields.wanderDistance,
                ),
                _row(
                  fields.currentWaypoint,
                  fields.curHealth,
                  fields.curMana,
                  const SizedBox(),
                ),
              ],
            ),
            FoxyFormSection(
              title: '实例覆盖',
              children: [
                _row(
                  fields.npcFlag,
                  fields.unitFlags,
                  fields.dynamicFlags,
                  const SizedBox(),
                ),
                _row(
                  fields.scriptName,
                  fields.spawnComment,
                  const SizedBox(),
                  const SizedBox(),
                ),
              ],
            ),
          ],
        ),
      ),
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

  Widget _row(Widget first, Widget second, Widget third, Widget fourth) {
    return Row(
      spacing: FoxyTheme.spacingSm,
      children: [
        Expanded(child: first),
        Expanded(child: second),
        Expanded(child: third),
        Expanded(child: fourth),
      ],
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
    child: viewModel.persistedKey.value == null
        ? FoxyNumberInput<int>(
            controller: viewModel.guidController,
            placeholder: 'guid',
          )
        : SelectableText(viewModel.persistedKey.value.toString()),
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
