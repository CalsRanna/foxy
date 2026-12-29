import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/rule/view_model/condition_detail_view_model.dart';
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
import 'package:foxy_i18n/message.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class ConditionView extends StatelessWidget {
  final ConditionDetailViewModel viewModel;

  const ConditionView({super.key, required this.viewModel});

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
          final sourceType = viewModel.selectedSourceType.value;
          final sourceGroup = viewModel.selectedSourceGroup.value;
          final conditionType = viewModel.selectedConditionType.value;
          final conditionValue1 = viewModel.selectedConditionValue1.value;
          final referenceTemplate = viewModel.selectedSourceMode.value == 1;
          final referenceCondition = viewModel.selectedConditionMode.value == 1;
          final valueConfig = ConditionValueConfig.forType(
            referenceCondition ? -1 : conditionType,
            value1: conditionValue1,
          );

          final sourceModeItem = FoxyFormItem(
            label: context.t.modules.condition.fields.sourceMode,
            child: FoxyEnumPicker<int>(
              title: context.t.modules.condition.fields.sourceMode,
              controller: viewModel.sourceModeController,
              options: ConditionDetailViewModel.modeOptions,
              placeholder: 'SourceTypeOrReferenceId',
            ),
          );
          final sourceTypeOrReferenceItem = FoxyFormItem(
            label: referenceTemplate
                ? context.t.modules.condition.fields.sourceReferenceId
                : context.t.modules.condition.fields.sourceReferenceId2,
            child: referenceTemplate
                ? FoxyNumberInput<int>(
                    controller: viewModel.sourceReferenceIdController,
                    placeholder: 'SourceTypeOrReferenceId',
                  )
                : FoxyEnumPicker<int>(
                    title:
                        context.t.modules.condition.fields.sourceReferenceId2,
                    controller: viewModel.sourceTypeController,
                    options: ConditionSourceTypes.conditionSourceTypeOptions,
                    placeholder: 'SourceTypeOrReferenceId',
                  ),
          );
          final elseGroupItem = _numberItem(
            context.t.modules.condition.fields.logicalGrouping,
            'ElseGroup',
            viewModel.elseGroupController,
          );
          final conditionModeItem = FoxyFormItem(
            label: context.t.modules.condition.fields.conditionMode,
            child: FoxyEnumPicker<int>(
              title: context.t.modules.condition.fields.conditionMode,
              controller: viewModel.conditionModeController,
              options: ConditionDetailViewModel.modeOptions,
              placeholder: 'ConditionTypeOrReference',
            ),
          );
          final conditionTypeOrReferenceItem = FoxyFormItem(
            label: referenceCondition
                ? context.t.modules.condition.fields.conditionReferenceId
                : context.t.modules.condition.fields.conditionReferenceId2,
            child: referenceCondition
                ? FoxyNumberInput<int>(
                    controller: viewModel.conditionReferenceIdController,
                    placeholder: 'ConditionTypeOrReference',
                  )
                : FoxyEnumPicker<int>(
                    title: context
                        .t
                        .modules
                        .condition
                        .fields
                        .conditionReferenceId2,
                    controller: viewModel.conditionTypeController,
                    options: ConditionTypes.conditionTypeOptions,
                    placeholder: 'ConditionTypeOrReference',
                  ),
          );
          final negativeConditionItem = FoxyFormItem(
            label: context.t.modules.condition.fields.negativeCondition,
            child: FoxyEnumPicker<int>(
              title: context.t.modules.condition.fields.negativeCondition,
              controller: viewModel.negativeConditionController,
              options: ConditionValueConfig.conditionBooleanOptions,
              placeholder: 'NegativeCondition',
            ),
          );
          final errorTypeItem = FoxyFormItem(
            label: context.t.modules.condition.fields.errorType,
            child: FoxyEnumPicker<int>(
              title: context.t.modules.condition.fields.errorType,
              controller: viewModel.errorTypeController,
              options: ConditionErrorTypes.conditionErrorTypeOptions,
              placeholder: 'ErrorType',
            ),
          );
          final errorTextIdItem = FoxyFormItem(
            label: context.t.modules.condition.fields.errorTextId,
            child: FoxyEnumPicker<int>(
              title: context.t.modules.condition.fields.errorTextId,
              controller: viewModel.errorTextIdController,
              options: ConditionErrorTypes.conditionCustomErrorOptions,
              placeholder: 'ErrorTextId',
            ),
          );
          final scriptNameItem = FoxyFormItem(
            label: context.t.modules.condition.fields.scriptName,
            child: FoxyStringInput(
              controller: viewModel.scriptNameController,
              placeholder: 'ScriptName',
            ),
          );
          final commentItem = FoxyFormItem(
            label: context.t.modules.condition.fields.comment,
            child: FoxyStringInput(
              controller: viewModel.commentController,
              placeholder: 'Comment',
            ),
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
                    if (referenceTemplate)
                      FoxyFormRow.detail(
                        children: [
                          sourceModeItem,
                          sourceTypeOrReferenceItem,
                          elseGroupItem,
                        ],
                      )
                    else ...[
                      FoxyFormRow.detail(
                        children: [
                          sourceModeItem,
                          sourceTypeOrReferenceItem,
                          _sourceGroupItem(context, sourceType),
                          _sourceEntryItem(context, sourceType, sourceGroup),
                        ],
                      ),
                      FoxyFormRow.detail(
                        children: [
                          _sourceIdItem(context, sourceType),
                          elseGroupItem,
                        ],
                      ),
                    ],
                  ],
                ),
                FoxyFormSection(
                  title:
                      context.t.modules.condition.titles.conditionalInformation,
                  children: [
                    if (referenceTemplate || referenceCondition)
                      FoxyFormRow.detail(
                        children: [
                          conditionModeItem,
                          conditionTypeOrReferenceItem,
                          negativeConditionItem,
                        ],
                      )
                    else
                      FoxyFormRow.detail(
                        children: [
                          conditionModeItem,
                          conditionTypeOrReferenceItem,
                          FoxyFormItem(
                            label: context
                                .t
                                .modules
                                .condition
                                .fields
                                .conditionTarget,
                            child: FoxyEnumPicker<int>(
                              title: context
                                  .t
                                  .modules
                                  .condition
                                  .fields
                                  .conditionTarget,
                              controller: viewModel.conditionTargetController,
                              options: _targetOptions(
                                context,
                                sourceType,
                                referenceTemplate: referenceTemplate,
                              ),
                              placeholder: 'ConditionTarget',
                            ),
                          ),
                          negativeConditionItem,
                        ],
                      ),
                    FoxyFormRow.detail(
                      children: [
                        _valueItem(
                          context,
                          'ConditionValue1',
                          valueConfig.value1,
                          viewModel.conditionValue1Controller,
                        ),
                        _valueItem(
                          context,
                          'ConditionValue2',
                          valueConfig.value2,
                          viewModel.conditionValue2Controller,
                        ),
                        _valueItem(
                          context,
                          'ConditionValue3',
                          valueConfig.value3,
                          viewModel.conditionValue3Controller,
                        ),
                      ],
                    ),
                  ],
                ),
                FoxyFormSection(
                  title: context.t.modules.condition.titles.errorsAndScripts,
                  children: [
                    if (referenceTemplate)
                      FoxyFormRow.detail(
                        children: [scriptNameItem, commentItem],
                      )
                    else
                      FoxyFormRow.detail(
                        children: [
                          errorTypeItem,
                          errorTextIdItem,
                          scriptNameItem,
                          commentItem,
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

  FoxyFormItem _sourceEntryItem(
    BuildContext context,
    int sourceType,
    int sourceGroup,
  ) {
    Widget entryPicker<T>(FoxyEntityPickerDelegate<T> delegate) {
      return FoxyEntityPicker<T>(
        controller: viewModel.sourceEntryController,
        delegate: delegate,
        placeholder: 'SourceEntry',
      );
    }

    final label = switch (sourceType) {
      >= 1 && <= 12 ||
      28 => context.t.modules.condition.fields.articlesReferences,
      13 || 17 || 18 || 21 || 24 => context.t.modules.condition.fields.spellId,
      14 => context.t.modules.condition.fields.npcTextId,
      15 => context.t.modules.condition.fields.optionId,
      16 || 20 || 29 => context.t.modules.condition.fields.creatureId,
      19 => context.t.modules.condition.fields.questId,
      22 => 'SmartAI/GUID',
      23 => context.t.modules.condition.fields.itemId,
      30 =>
        sourceGroup == 0
            ? context.t.modules.condition.fields.creatureId
            : context.t.modules.condition.fields.gameObject,
      _ => context.t.modules.condition.fields.sourceEntry,
    };
    // Dispatch by source type to the concrete-row-type picker; no erasure.
    final editor = switch (sourceType) {
      13 ||
      17 ||
      18 ||
      21 ||
      24 => entryPicker(SpellEntityPickerDelegates.spell),
      16 ||
      20 ||
      29 => entryPicker(CreatureEntityPickerDelegates.creatureTemplate),
      19 => entryPicker(QuestEntityPickerDelegates.questTemplate),
      23 => entryPicker(ItemEntityPickerDelegates.itemTemplate),
      30 when sourceGroup == 0 => entryPicker(
        CreatureEntityPickerDelegates.creatureTemplate,
      ),
      30 when sourceGroup == 1 => entryPicker(
        WorldEntityPickerDelegates.gameObjectTemplate,
      ),
      _ => FoxyNumberInput<int>(
        controller: viewModel.sourceEntryController,
        placeholder: 'SourceEntry',
      ),
    };
    return FoxyFormItem(label: label, child: editor);
  }

  FoxyFormItem _sourceGroupItem(BuildContext context, int sourceType) {
    if (sourceType == 30) {
      return FoxyFormItem(
        label: context.t.modules.condition.fields.sourceGroup,
        child: FoxyEnumPicker<int>(
          title: context.t.modules.condition.fields.sourceGroup,
          controller: viewModel.sourceGroupController.enumController,
          options: const {
            0: FoxyMsg.modulesConditionCreature,
            1: FoxyMsg.modulesConditionFieldsGameObject,
          },
          placeholder: 'SourceGroup',
        ),
      );
    }
    final label = switch (sourceType) {
      >= 1 && <= 12 || 28 => context.t.modules.condition.fields.lootTemplates,
      13 => context.t.modules.condition.fields.effectMask,
      14 => context.t.modules.condition.fields.dialogueMenuId,
      15 => context.t.modules.condition.fields.dialogueMenuId,
      18 || 21 => context.t.modules.condition.fields.creatureId,
      20 => context.t.modules.condition.fields.value,
      22 => context.t.modules.condition.fields.conditionSourceTypeSmartEvent,
      23 => context.t.modules.condition.fields.businessmanBiologicals,
      _ => context.t.modules.condition.fields.defaultSourceGroup,
    };
    return _numberItem(
      label,
      'SourceGroup',
      viewModel.sourceGroupController.numberController,
    );
  }

  FoxyFormItem _sourceIdItem(BuildContext context, int sourceType) {
    if (sourceType == 22) {
      return FoxyFormItem(
        label: context.t.modules.condition.fields.sourceId,
        child: FoxyEnumPicker<int>(
          title: context.t.modules.condition.fields.sourceId,
          controller: viewModel.sourceIdController.enumController,
          options: SmartScriptConstants.sourceTypes,
          placeholder: 'SourceId',
        ),
      );
    }
    return _numberItem(
      sourceType == 30
          ? context.t.modules.condition.fields.generateGuid
          : context.t.modules.condition.fields.defaultSourceId,
      'SourceId',
      viewModel.sourceIdController.numberController,
    );
  }

  Map<int, FoxyMessage> _targetOptions(
    BuildContext context,
    int sourceType, {
    required bool referenceTemplate,
  }) {
    final count = referenceTemplate || sourceType < 0
        ? 1
        : ConditionSourceTypes.targetCount(sourceType);
    return {
      0: FoxyMsg.modulesConditionObjective0,
      if (count > 1) 1: FoxyMsg.modulesConditionObjective1,
      if (count > 2) 2: FoxyMsg.modulesConditionObjective2,
    };
  }

  Widget _valueEditor(
    BuildContext context,
    String column,
    IntegerFieldSpec<ConditionValueReference> spec,
    IntFieldControllerGroup controllers,
  ) {
    return switch (spec) {
      IntegerNumberFieldSpec() => FoxyNumberInput<int>(
        controller: controllers.numberController,
        placeholder: column,
      ),
      IntegerEnumFieldSpec(:final options) => FoxyEnumPicker<int>(
        title: context.t.resolveField(spec.label),
        controller: controllers.enumController,
        options: options,
        placeholder: column,
      ),
      IntegerFlagsFieldSpec(:final flags) => FoxyFlagPicker(
        controller: controllers.flagController,
        flags: flags,
        title: context.t.resolveField(spec.label),
        placeholder: column,
      ),
      IntegerReferenceFieldSpec(:final reference) => switch (reference) {
        ConditionValueReference.achievement => _referencePicker(
          column,
          controllers,
          WorldEntityPickerDelegates.achievement,
        ),
        ConditionValueReference.area => _referencePicker(
          column,
          controllers,
          WorldEntityPickerDelegates.areaTable,
        ),
        ConditionValueReference.creature => _referencePicker(
          column,
          controllers,
          CreatureEntityPickerDelegates.creatureTemplate,
        ),
        ConditionValueReference.faction => _referencePicker(
          column,
          controllers,
          WorldEntityPickerDelegates.dbcFaction,
        ),
        ConditionValueReference.gameObject => _referencePicker(
          column,
          controllers,
          WorldEntityPickerDelegates.gameObjectTemplate,
        ),
        ConditionValueReference.item => _referencePicker(
          column,
          controllers,
          ItemEntityPickerDelegates.itemTemplate,
        ),
        ConditionValueReference.map => _referencePicker(
          column,
          controllers,
          ReferenceEntityPickerDelegates.map,
        ),
        ConditionValueReference.quest => _referencePicker(
          column,
          controllers,
          QuestEntityPickerDelegates.questTemplate,
        ),
        ConditionValueReference.skill => _referencePicker(
          column,
          controllers,
          SpellEntityPickerDelegates.skillLine,
        ),
        ConditionValueReference.spell => _referencePicker(
          column,
          controllers,
          SpellEntityPickerDelegates.spell,
        ),
        ConditionValueReference.title => _referencePicker(
          column,
          controllers,
          ReferenceEntityPickerDelegates.charTitle,
        ),
      },
    };
  }

  FoxyFormItem _valueItem(
    BuildContext context,
    String column,
    IntegerFieldSpec<ConditionValueReference> spec,
    IntFieldControllerGroup controllers,
  ) {
    return FoxyFormItem(
      label: context.t.resolveField(spec.label),
      child: _valueEditor(context, column, spec, controllers),
    );
  }
}
