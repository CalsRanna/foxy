import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/rule/view_model/smart_script_detail_view_model.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class SmartScriptView extends StatelessWidget {
  final SmartScriptDetailViewModel viewModel;

  const SmartScriptView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: viewModel.persist,
      child: SignalBuilder(
        builder: (_) {
          final eventConfig = SmartScriptConstants.eventParameterConfig(
            viewModel.selectedEventType.value,
          );
          final actionConfig = SmartScriptConstants.actionParameterConfig(
            viewModel.selectedActionType.value,
            param2: viewModel.selectedActionParam2.value,
          );
          final targetConfig = SmartScriptConstants.targetParameterConfig(
            viewModel.selectedTargetType.value,
          );

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: FoxyTheme.spacingLg,
              children: [
                FoxyFormSection(
                  title: '基本信息',
                  children: [
                    FoxyFormRow.detail(
                      children: [
                        _numberItem(
                          '实体编号',
                          'entryorguid',
                          viewModel.entryOrGuidController,
                        ),
                        FoxyFormItem(
                          label: '源类型',
                          child: FoxyEnumPicker<int>(
                            title: '源类型',
                            controller: viewModel.sourceTypeController,
                            options: SmartScriptConstants.sourceTypes,
                            placeholder: 'source_type',
                          ),
                        ),
                        _numberItem('ID', 'id', viewModel.idController),
                        _numberItem(
                          '链接事件 ID',
                          'link',
                          viewModel.linkController,
                        ),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label: '备注',
                          child: FoxyStringInput(
                            controller: viewModel.commentController,
                            placeholder: 'comment',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                FoxyFormSection(
                  title: '事件参数',
                  children: [
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label: '事件类型',
                          child: FoxyEnumPicker<int>(
                            title: '事件类型',
                            controller: viewModel.eventTypeController,
                            options: SmartScriptConstants.eventTypesForSource(
                              viewModel.selectedSourceType.value,
                            ),
                            placeholder: 'event_type',
                          ),
                        ),
                        FoxyFormItem(
                          label: '阶段掩码',
                          child: FoxyFlagPicker(
                            controller: viewModel.eventPhaseMaskController,
                            flags: SmartScriptConstants.eventPhaseFlagItems,
                            title: '事件阶段掩码',
                            placeholder: 'event_phase_mask',
                          ),
                        ),
                        _numberItem(
                          '触发几率',
                          'event_chance',
                          viewModel.eventChanceController,
                        ),
                        FoxyFormItem(
                          label: '事件标志',
                          child: FoxyFlagPicker(
                            controller: viewModel.eventFlagsController,
                            flags: SmartScriptConstants.eventFlagItems,
                            title: '事件标志',
                            placeholder: 'event_flags',
                          ),
                        ),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        _parameterItem(
                          'event_param1',
                          eventConfig.param1,
                          viewModel.eventParam1Controller,
                        ),
                        _parameterItem(
                          'event_param2',
                          eventConfig.param2,
                          viewModel.eventParam2Controller,
                        ),
                        _parameterItem(
                          'event_param3',
                          eventConfig.param3,
                          viewModel.eventParam3Controller,
                        ),
                        _parameterItem(
                          'event_param4',
                          eventConfig.param4,
                          viewModel.eventParam4Controller,
                        ),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        _parameterItem(
                          'event_param5',
                          eventConfig.param5,
                          viewModel.eventParam5Controller,
                        ),
                        _parameterItem(
                          'event_param6',
                          eventConfig.param6,
                          viewModel.eventParam6Controller,
                        ),
                      ],
                    ),
                  ],
                ),
                FoxyFormSection(
                  title: '动作参数',
                  children: [
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label: '动作类型',
                          child: FoxyEnumPicker<int>(
                            title: '动作类型',
                            controller: viewModel.actionTypeController,
                            options: SmartScriptConstants.actionTypes,
                            placeholder: 'action_type',
                          ),
                        ),
                        _parameterItem(
                          'action_param1',
                          actionConfig.param1,
                          viewModel.actionParam1Controller,
                        ),
                        _parameterItem(
                          'action_param2',
                          actionConfig.param2,
                          viewModel.actionParam2Controller,
                        ),
                        _parameterItem(
                          'action_param3',
                          actionConfig.param3,
                          viewModel.actionParam3Controller,
                        ),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        _parameterItem(
                          'action_param4',
                          actionConfig.param4,
                          viewModel.actionParam4Controller,
                        ),
                        _parameterItem(
                          'action_param5',
                          actionConfig.param5,
                          viewModel.actionParam5Controller,
                        ),
                        _parameterItem(
                          'action_param6',
                          actionConfig.param6,
                          viewModel.actionParam6Controller,
                        ),
                      ],
                    ),
                  ],
                ),
                FoxyFormSection(
                  title: '目标参数',
                  children: [
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label: '目标类型',
                          child: FoxyEnumPicker<int>(
                            title: '目标类型',
                            controller: viewModel.targetTypeController,
                            options: SmartScriptConstants.targetTypes,
                            placeholder: 'target_type',
                          ),
                        ),
                        _parameterItem(
                          'target_param1',
                          targetConfig.param1,
                          viewModel.targetParam1Controller,
                        ),
                        _parameterItem(
                          'target_param2',
                          targetConfig.param2,
                          viewModel.targetParam2Controller,
                        ),
                        _parameterItem(
                          'target_param3',
                          targetConfig.param3,
                          viewModel.targetParam3Controller,
                        ),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        _parameterItem(
                          'target_param4',
                          targetConfig.param4,
                          viewModel.targetParam4Controller,
                        ),
                        _doubleItem(
                          'X 坐标',
                          'target_x',
                          viewModel.targetXController,
                        ),
                        _doubleItem(
                          'Y 坐标',
                          'target_y',
                          viewModel.targetYController,
                        ),
                        _doubleItem(
                          'Z 坐标',
                          'target_z',
                          viewModel.targetZController,
                        ),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        _doubleItem(
                          '朝向',
                          'target_o',
                          viewModel.targetOController,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  FoxyFormItem _doubleItem(
    String label,
    String column,
    DoubleFieldController controller,
  ) {
    return FoxyFormItem(
      label: label,
      child: FoxyNumberInput<double>(
        placeholder: column,
        controller: controller,
      ),
    );
  }

  FoxyFormItem _numberItem(
    String label,
    String column,
    IntFieldController controller,
  ) {
    return FoxyFormItem(
      label: label,
      child: FoxyNumberInput<int>(placeholder: column, controller: controller),
    );
  }

  Widget _parameterEditor(
    String column,
    IntegerFieldSpec<SmartParameterReference> spec,
    IntFieldControllerGroup controllers,
  ) {
    return switch (spec) {
      IntegerNumberFieldSpec() => FoxyNumberInput<int>(
        controller: controllers.numberController,
        placeholder: column,
      ),
      IntegerEnumFieldSpec(:final options) => FoxyEnumPicker<int>(
        title: spec.label,
        controller: controllers.enumController,
        options: options,
        placeholder: column,
      ),
      IntegerFlagsFieldSpec(:final flags) => FoxyFlagPicker(
        controller: controllers.flagController,
        flags: flags,
        title: spec.label,
        placeholder: column,
      ),
      IntegerReferenceFieldSpec(:final reference) => switch (reference) {
        SmartParameterReference.area => _referencePicker(
          column,
          controllers,
          WorldEntityPickerDelegates.areaTable,
        ),
        SmartParameterReference.cinematicSequence => _referencePicker(
          column,
          controllers,
          ReferenceEntityPickerDelegates.cinematicSequence,
        ),
        SmartParameterReference.creature => _referencePicker(
          column,
          controllers,
          CreatureEntityPickerDelegates.creatureTemplate,
        ),
        SmartParameterReference.creatureDisplay => _referencePicker(
          column,
          controllers,
          CreatureEntityPickerDelegates.creatureDisplayInfo,
        ),
        SmartParameterReference.emote => _referencePicker(
          column,
          controllers,
          DialogueEntityPickerDelegates.dbcEmote,
        ),
        SmartParameterReference.factionTemplate => _referencePicker(
          column,
          controllers,
          WorldEntityPickerDelegates.dbcFactionTemplate,
        ),
        SmartParameterReference.gameObject => _referencePicker(
          column,
          controllers,
          WorldEntityPickerDelegates.gameObjectTemplate,
        ),
        SmartParameterReference.gossipMenu => _referencePicker(
          column,
          controllers,
          DialogueEntityPickerDelegates.gossipMenu,
        ),
        SmartParameterReference.item => _referencePicker(
          column,
          controllers,
          ItemEntityPickerDelegates.itemTemplate,
        ),
        SmartParameterReference.map => _referencePicker(
          column,
          controllers,
          ReferenceEntityPickerDelegates.map,
        ),
        SmartParameterReference.npcText => _referencePicker(
          column,
          controllers,
          DialogueEntityPickerDelegates.npcText,
        ),
        SmartParameterReference.quest => _referencePicker(
          column,
          controllers,
          QuestEntityPickerDelegates.questTemplate,
        ),
        SmartParameterReference.spell => _referencePicker(
          column,
          controllers,
          SpellEntityPickerDelegates.spell,
        ),
        SmartParameterReference.taxiPath => _referencePicker(
          column,
          controllers,
          ReferenceEntityPickerDelegates.taxiPath,
        ),
        SmartParameterReference.textEmote => _referencePicker(
          column,
          controllers,
          DialogueEntityPickerDelegates.emote,
        ),
        SmartParameterReference.waypointPath => _referencePicker(
          column,
          controllers,
          CreatureEntityPickerDelegates.waypointData,
        ),
      },
    };
  }

  FoxyFormItem _parameterItem(
    String column,
    IntegerFieldSpec<SmartParameterReference> spec,
    IntFieldControllerGroup controllers,
  ) {
    return FoxyFormItem(
      label: spec.label,
      child: _parameterEditor(column, spec, controllers),
    );
  }

  /// Reference-field picker built from [delegate]: the concrete row type
  /// follows from the delegate, so each reference branch instantiates the
  /// picker at the call site with no type erasure.
  Widget _referencePicker<T>(
    String column,
    IntFieldControllerGroup controllers,
    FoxyEntityPickerDelegate<T> delegate,
  ) {
    return FoxyEntityPicker<T>(
      controller: controllers.numberController,
      delegate: delegate,
      placeholder: column,
    );
  }
}
