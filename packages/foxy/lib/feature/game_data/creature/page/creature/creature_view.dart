import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_detail_view_model.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';

class CreatureDialogForm extends StatelessWidget {
  final CreatureDetailViewModel viewModel;

  const CreatureDialogForm({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final fields = _CreatureFields(viewModel, context.t);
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
        FoxyDialog.sectionTitle(
          context,
          context.t.modules.creature.respawnAndMovement,
        ),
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
        FoxyDialog.sectionTitle(
          context,
          context.t.modules.creature.exampleOverwrite,
        ),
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
    final fields = _CreatureFields(viewModel, context.t);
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
              title: context.t.common.basicInfo,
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
              title: context.t.modules.creature.titles.respawnAndMovement,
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
              title: context.t.modules.creature.titles.exampleOverwrite,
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
  final FoxyTexts texts;
  final CreatureDetailViewModel viewModel;

  const _CreatureFields(this.viewModel, this.texts);

  FoxyFormItem get areaId => FoxyFormItem(
    label: texts.modules.creature.fields.areaId,
    child: FoxyEntityPicker(
      delegate: WorldEntityPickerDelegates.areaTable,
      controller: viewModel.areaIdController,
      placeholder: 'areaId',
    ),
  );

  FoxyFormItem get createObject => FoxyFormItem(
    label: texts.modules.creature.fields.createObject,
    child: FoxyEnumPicker<int>(
      title: texts.modules.creature.fields.createObject,
      options: CreatureEnums.booleanOptions,
      controller: viewModel.createObjectController,
      placeholder: 'CreateObject',
    ),
  );

  FoxyFormItem get curHealth => FoxyFormItem(
    label: texts.modules.creature.fields.curHealth,
    child: FoxyNumberInput<int>(
      controller: viewModel.curHealthController,
      placeholder: 'curhealth',
    ),
  );

  FoxyFormItem get curMana => FoxyFormItem(
    label: texts.modules.creature.fields.curMana,
    child: FoxyNumberInput<int>(
      controller: viewModel.curManaController,
      placeholder: 'curmana',
    ),
  );

  FoxyFormItem get currentWaypoint => FoxyFormItem(
    label: texts.modules.creature.fields.currentWaypoint,
    child: FoxyNumberInput<int>(
      controller: viewModel.currentWaypointController,
      placeholder: 'currentwaypoint',
    ),
  );

  FoxyFormItem get dynamicFlags => FoxyFormItem(
    label: texts.modules.creature.fields.dynamicFlags,
    child: FoxyFlagPicker(
      title: texts.modules.creature.fields.dynamicFlags,
      flags: CreatureFlags.dynamicFlagOptions,
      controller: viewModel.dynamicFlagsController,
      placeholder: 'dynamicflags',
    ),
  );

  FoxyFormItem get equipmentId => FoxyFormItem(
    label: texts.modules.creature.fields.equipmentId,
    child: FoxyNumberInput<int>(
      controller: viewModel.equipmentIdController,
      placeholder: 'equipment_id',
    ),
  );

  FoxyFormItem get guid => FoxyFormItem(
    label: texts.modules.creature.fields.guid,
    child: FoxyNumberInput<int>(
      controller: viewModel.guidController,
      placeholder: 'guid',
    ),
  );

  FoxyFormItem get id => FoxyFormItem(
    label: texts.modules.creature.fields.id,
    child: FoxyEntityPicker(
      delegate: CreatureEntityPickerDelegates.creatureTemplate,
      controller: viewModel.idController,
      placeholder: 'id',
    ),
  );

  FoxyFormItem get mapId => FoxyFormItem(
    label: texts.modules.creature.fields.mapId,
    child: FoxyEntityPicker(
      delegate: ReferenceEntityPickerDelegates.map,
      controller: viewModel.mapIdController,
      placeholder: 'map',
    ),
  );

  FoxyFormItem get movementType => FoxyFormItem(
    label: texts.modules.creature.fields.movementType,
    child: FoxyEnumPicker<int>(
      title: texts.modules.creature.fields.movementType,
      options: CreatureEnums.movementTypeOptions,
      controller: viewModel.movementTypeController,
      placeholder: 'MovementType',
    ),
  );

  FoxyFormItem get npcFlag => FoxyFormItem(
    label: texts.modules.creature.fields.npcFlag,
    child: FoxyFlagPicker(
      title: texts.modules.creature.fields.npcFlag,
      flags: CreatureFlags.npcFlagOptions,
      controller: viewModel.npcFlagController,
      placeholder: 'npcflag',
    ),
  );

  FoxyFormItem get orientation => FoxyFormItem(
    label: texts.modules.creature.fields.orientation,
    child: FoxyNumberInput<double>(
      controller: viewModel.orientationController,
      placeholder: 'orientation',
    ),
  );

  FoxyFormItem get phaseMask => FoxyFormItem(
    label: texts.modules.creature.fields.phaseMask,
    child: FoxyNumberInput<int>(
      controller: viewModel.phaseMaskController,
      placeholder: 'phaseMask',
    ),
  );

  FoxyFormItem get positionX => FoxyFormItem(
    label: texts.modules.creature.fields.positionX,
    child: FoxyNumberInput<double>(
      controller: viewModel.positionXController,
      placeholder: 'position_x',
    ),
  );

  FoxyFormItem get positionY => FoxyFormItem(
    label: texts.modules.creature.fields.positionY,
    child: FoxyNumberInput<double>(
      controller: viewModel.positionYController,
      placeholder: 'position_y',
    ),
  );

  FoxyFormItem get positionZ => FoxyFormItem(
    label: texts.modules.creature.fields.positionZ,
    child: FoxyNumberInput<double>(
      controller: viewModel.positionZController,
      placeholder: 'position_z',
    ),
  );

  FoxyFormItem get scriptName => FoxyFormItem(
    label: texts.modules.creature.fields.scriptName,
    child: FoxyStringInput(
      controller: viewModel.scriptNameController,
      placeholder: 'ScriptName',
    ),
  );

  FoxyFormItem get spawnComment => FoxyFormItem(
    label: texts.modules.creature.fields.spawnComment,
    child: FoxyStringInput(
      controller: viewModel.spawnCommentController,
      placeholder: 'Comment',
    ),
  );

  FoxyFormItem get spawnMask => FoxyFormItem(
    label: texts.modules.creature.fields.spawnMask,
    child: FoxyFlagPicker(
      title: texts.modules.creature.fields.spawnMask,
      flags: ConditionValueConfig.conditionSpawnMaskFlags,
      controller: viewModel.spawnMaskController,
      placeholder: 'spawnMask',
    ),
  );

  FoxyFormItem get spawnTimeSecs => FoxyFormItem(
    label: texts.modules.creature.fields.spawnTimeSecs,
    child: FoxyNumberInput<int>(
      controller: viewModel.spawnTimeSecsController,
      placeholder: 'spawntimesecs',
    ),
  );

  FoxyFormItem get unitFlags => FoxyFormItem(
    label: texts.modules.creature.fields.unitFlags,
    child: FoxyFlagPicker(
      title: texts.modules.creature.fields.unitFlags,
      flags: CreatureFlags.unitFlagOptions,
      controller: viewModel.unitFlagsController,
      placeholder: 'unit_flags',
    ),
  );

  FoxyFormItem get wanderDistance => FoxyFormItem(
    label: texts.modules.creature.fields.wanderDistance,
    child: FoxyNumberInput<double>(
      controller: viewModel.wanderDistanceController,
      placeholder: 'wander_distance',
    ),
  );

  FoxyFormItem get zoneId => FoxyFormItem(
    label: texts.modules.creature.fields.zoneId,
    child: FoxyEntityPicker(
      delegate: WorldEntityPickerDelegates.areaTable,
      controller: viewModel.zoneIdController,
      placeholder: 'zoneId',
    ),
  );
}
