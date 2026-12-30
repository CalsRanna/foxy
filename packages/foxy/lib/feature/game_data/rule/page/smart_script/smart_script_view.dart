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
import 'package:foxy/shared/ui/foxy_text_scope.dart';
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
                  title: context.t.common.basicInfo,
                  children: [
                    FoxyFormRow.detail(
                      children: [
                        _numberItem(
                          context.t.modules.smartScript.fields.entityNumber,
                          'entryorguid',
                          viewModel.entryOrGuidController,
                        ),
                        FoxyFormItem(
                          label:
                              context.t.modules.smartScript.fields.sourceType,
                          child: FoxyEnumPicker<int>(
                            title:
                                context.t.modules.smartScript.fields.sourceType,
                            controller: viewModel.sourceTypeController,
                            options: SmartScriptConstants.sourceTypes,
                            placeholder: 'source_type',
                          ),
                        ),
                        _numberItem(
                          context.t.modules.smartScript.fields.id,
                          'id',
                          viewModel.idController,
                        ),
                        _numberItem(
                          context.t.modules.smartScript.fields.linkEventId,
                          'link',
                          viewModel.linkController,
                        ),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label: context.t.modules.smartScript.fields.comment,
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
                  title: context.t.modules.smartScript.titles.eventParameters,
                  children: [
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label: context.t.modules.smartScript.fields.eventType,
                          child: FoxyEnumPicker<int>(
                            title:
                                context.t.modules.smartScript.fields.eventType,
                            controller: viewModel.eventTypeController,
                            options: SmartScriptConstants.eventTypesForSource(
                              viewModel.selectedSourceType.value,
                            ),
                            placeholder: 'event_type',
                          ),
                        ),
                        FoxyFormItem(
                          label: context
                              .t
                              .modules
                              .smartScript
                              .fields
                              .eventPhaseMask,
                          child: FoxyFlagPicker(
                            controller: viewModel.eventPhaseMaskController,
                            flags: SmartScriptConstants.eventPhaseFlagItems,
                            title: context
                                .t
                                .modules
                                .smartScript
                                .titles
                                .eventPhaseMask,
                            placeholder: 'event_phase_mask',
                          ),
                        ),
                        _numberItem(
                          context
                              .t
                              .modules
                              .smartScript
                              .fields
                              .triggerProbability,
                          'event_chance',
                          viewModel.eventChanceController,
                        ),
                        FoxyFormItem(
                          label:
                              context.t.modules.smartScript.fields.eventFlags,
                          child: FoxyFlagPicker(
                            controller: viewModel.eventFlagsController,
                            flags: SmartScriptConstants.eventFlagItems,
                            title:
                                context.t.modules.smartScript.fields.eventFlags,
                            placeholder: 'event_flags',
                          ),
                        ),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        _parameterItem(
                          context,
                          'event_param1',
                          eventConfig.param1,
                          viewModel.eventParam1Controller,
                        ),
                        _parameterItem(
                          context,
                          'event_param2',
                          eventConfig.param2,
                          viewModel.eventParam2Controller,
                        ),
                        _parameterItem(
                          context,
                          'event_param3',
                          eventConfig.param3,
                          viewModel.eventParam3Controller,
                        ),
                        _parameterItem(
                          context,
                          'event_param4',
                          eventConfig.param4,
                          viewModel.eventParam4Controller,
                        ),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        _parameterItem(
                          context,
                          'event_param5',
                          eventConfig.param5,
                          viewModel.eventParam5Controller,
                        ),
                        _parameterItem(
                          context,
                          'event_param6',
                          eventConfig.param6,
                          viewModel.eventParam6Controller,
                        ),
                      ],
                    ),
                  ],
                ),
                FoxyFormSection(
                  title: context.t.modules.smartScript.titles.actionParameters,
                  children: [
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label:
                              context.t.modules.smartScript.fields.actionType,
                          child: FoxyEnumPicker<int>(
                            title:
                                context.t.modules.smartScript.fields.actionType,
                            controller: viewModel.actionTypeController,
                            options: SmartScriptConstants.actionTypes,
                            placeholder: 'action_type',
                          ),
                        ),
                        _parameterItem(
                          context,
                          'action_param1',
                          actionConfig.param1,
                          viewModel.actionParam1Controller,
                        ),
                        _parameterItem(
                          context,
                          'action_param2',
                          actionConfig.param2,
                          viewModel.actionParam2Controller,
                        ),
                        _parameterItem(
                          context,
                          'action_param3',
                          actionConfig.param3,
                          viewModel.actionParam3Controller,
                        ),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        _parameterItem(
                          context,
                          'action_param4',
                          actionConfig.param4,
                          viewModel.actionParam4Controller,
                        ),
                        _parameterItem(
                          context,
                          'action_param5',
                          actionConfig.param5,
                          viewModel.actionParam5Controller,
                        ),
                        _parameterItem(
                          context,
                          'action_param6',
                          actionConfig.param6,
                          viewModel.actionParam6Controller,
                        ),
                      ],
                    ),
                  ],
                ),
                FoxyFormSection(
                  title: context.t.modules.smartScript.titles.targetParameters,
                  children: [
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label:
                              context.t.modules.smartScript.fields.targetType,
                          child: FoxyEnumPicker<int>(
                            title:
                                context.t.modules.smartScript.fields.targetType,
                            controller: viewModel.targetTypeController,
                            options: SmartScriptConstants.targetTypes,
                            placeholder: 'target_type',
                          ),
                        ),
                        _parameterItem(
                          context,
                          'target_param1',
                          targetConfig.param1,
                          viewModel.targetParam1Controller,
                        ),
                        _parameterItem(
                          context,
                          'target_param2',
                          targetConfig.param2,
                          viewModel.targetParam2Controller,
                        ),
                        _parameterItem(
                          context,
                          'target_param3',
                          targetConfig.param3,
                          viewModel.targetParam3Controller,
                        ),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        _parameterItem(
                          context,
                          'target_param4',
                          targetConfig.param4,
                          viewModel.targetParam4Controller,
                        ),
                        _doubleItem(
                          context.t.modules.smartScript.fields.xCoordinates,
                          'target_x',
                          viewModel.targetXController,
                        ),
                        _doubleItem(
                          context.t.modules.smartScript.fields.yCoordinates,
                          'target_y',
                          viewModel.targetYController,
                        ),
                        _doubleItem(
                          context.t.modules.smartScript.fields.zCoordinates,
                          'target_z',
                          viewModel.targetZController,
                        ),
                      ],
                    ),
                    FoxyFormRow.detail(
                      children: [
                        _doubleItem(
                          context.t.modules.smartScript.fields.orientation,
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
    BuildContext context,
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
        title: context.t.resolve(spec.label),
        controller: controllers.enumController,
        options: options,
        placeholder: column,
      ),
      IntegerFlagsFieldSpec(:final flags) => FoxyFlagPicker(
        controller: controllers.flagController,
        flags: flags,
        title: context.t.resolve(spec.label),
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
    BuildContext context,
    String column,
    IntegerFieldSpec<SmartParameterReference> spec,
    IntFieldControllerGroup controllers,
  ) {
    return FoxyFormItem(
      label: context.t.resolve(spec.label),
      child: _parameterEditor(context, column, spec, controllers),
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
