import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/quest/picker/quest_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/rule/view_model/condition_detail_view_model.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_game/definition.dart';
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
      onSave: () => _persist(context),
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
            label: '来源模式',
            child: FoxyEnumPicker<int>(
              title: '来源模式',
              controller: viewModel.sourceModeController,
              options: ConditionDetailViewModel.modeOptions,
              placeholder: 'SourceTypeOrReferenceId',
            ),
          );
          final sourceTypeOrReferenceItem = FoxyFormItem(
            label: referenceTemplate ? '引用模板 ID' : '来源类型',
            child: referenceTemplate
                ? FoxyNumberInput<int>(
                    controller: viewModel.sourceReferenceIdController,
                    placeholder: 'SourceTypeOrReferenceId',
                  )
                : FoxyEnumPicker<int>(
                    title: '来源类型',
                    controller: viewModel.sourceTypeController,
                    options: ConditionSourceTypes.conditionSourceTypeOptions,
                    placeholder: 'SourceTypeOrReferenceId',
                  ),
          );
          final elseGroupItem = _numberItem(
            '逻辑分组',
            'ElseGroup',
            viewModel.elseGroupController,
          );
          final conditionModeItem = FoxyFormItem(
            label: '条件模式',
            child: FoxyEnumPicker<int>(
              title: '条件模式',
              controller: viewModel.conditionModeController,
              options: ConditionDetailViewModel.modeOptions,
              placeholder: 'ConditionTypeOrReference',
            ),
          );
          final conditionTypeOrReferenceItem = FoxyFormItem(
            label: referenceCondition ? '引用条件 ID' : '条件类型',
            child: referenceCondition
                ? FoxyNumberInput<int>(
                    controller: viewModel.conditionReferenceIdController,
                    placeholder: 'ConditionTypeOrReference',
                  )
                : FoxyEnumPicker<int>(
                    title: '条件类型',
                    controller: viewModel.conditionTypeController,
                    options: ConditionTypes.conditionTypeOptions,
                    placeholder: 'ConditionTypeOrReference',
                  ),
          );
          final negativeConditionItem = FoxyFormItem(
            label: '否定条件',
            child: FoxyEnumPicker<int>(
              title: '否定条件',
              controller: viewModel.negativeConditionController,
              options: ConditionValueConfig.conditionBooleanOptions,
              placeholder: 'NegativeCondition',
            ),
          );
          final errorTypeItem = FoxyFormItem(
            label: '法术失败类型',
            child: FoxyEnumPicker<int>(
              title: '法术失败类型',
              controller: viewModel.errorTypeController,
              options: ConditionErrorTypes.conditionErrorTypeOptions,
              placeholder: 'ErrorType',
            ),
          );
          final errorTextIdItem = FoxyFormItem(
            label: '自定义错误',
            child: FoxyEnumPicker<int>(
              title: '自定义错误',
              controller: viewModel.errorTextIdController,
              options: ConditionErrorTypes.conditionCustomErrorOptions,
              placeholder: 'ErrorTextId',
            ),
          );
          final scriptNameItem = FoxyFormItem(
            label: '脚本名称',
            child: FoxyStringInput(
              controller: viewModel.scriptNameController,
              placeholder: 'ScriptName',
            ),
          );
          final commentItem = FoxyFormItem(
            label: '备注',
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
                  title: '基本信息',
                  children: [
                    if (referenceTemplate)
                      _row(
                        sourceModeItem,
                        sourceTypeOrReferenceItem,
                        elseGroupItem,
                        const SizedBox(),
                      )
                    else ...[
                      _row(
                        sourceModeItem,
                        sourceTypeOrReferenceItem,
                        _sourceGroupItem(sourceType),
                        _sourceEntryItem(sourceType, sourceGroup),
                      ),
                      _row(
                        _sourceIdItem(sourceType),
                        elseGroupItem,
                        const SizedBox(),
                        const SizedBox(),
                      ),
                    ],
                  ],
                ),
                FoxyFormSection(
                  title: '条件信息',
                  children: [
                    if (referenceTemplate || referenceCondition)
                      _row(
                        conditionModeItem,
                        conditionTypeOrReferenceItem,
                        negativeConditionItem,
                        const SizedBox(),
                      )
                    else
                      _row(
                        conditionModeItem,
                        conditionTypeOrReferenceItem,
                        FoxyFormItem(
                          label: '条件目标',
                          child: FoxyEnumPicker<int>(
                            title: '条件目标',
                            controller: viewModel.conditionTargetController,
                            options: _targetOptions(
                              sourceType,
                              referenceTemplate: referenceTemplate,
                            ),
                            placeholder: 'ConditionTarget',
                          ),
                        ),
                        negativeConditionItem,
                      ),
                    _row(
                      _valueItem(
                        'ConditionValue1',
                        valueConfig.value1,
                        viewModel.conditionValue1Controller,
                      ),
                      _valueItem(
                        'ConditionValue2',
                        valueConfig.value2,
                        viewModel.conditionValue2Controller,
                      ),
                      _valueItem(
                        'ConditionValue3',
                        valueConfig.value3,
                        viewModel.conditionValue3Controller,
                      ),
                      const SizedBox(),
                    ),
                  ],
                ),
                FoxyFormSection(
                  title: '错误与脚本',
                  children: [
                    if (referenceTemplate)
                      _row(
                        scriptNameItem,
                        commentItem,
                        const SizedBox(),
                        const SizedBox(),
                      )
                    else
                      _row(
                        errorTypeItem,
                        errorTextIdItem,
                        scriptNameItem,
                        commentItem,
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

  FoxyFormItem _sourceEntryItem(int sourceType, int sourceGroup) {
    Widget entryPicker<T>(FoxyEntityPickerDelegate<T> delegate) {
      return FoxyEntityPicker<T>(
        controller: viewModel.sourceEntryController,
        delegate: delegate,
        placeholder: 'SourceEntry',
      );
    }

    final label = switch (sourceType) {
      >= 1 && <= 12 || 28 => '物品/引用',
      13 || 17 || 18 || 21 || 24 => '法术 ID',
      14 => 'NPC 文本 ID',
      15 => '选项 ID',
      16 || 20 || 29 => '生物 Entry',
      19 => '任务 ID',
      22 => 'SmartAI/GUID',
      23 => '物品 ID',
      30 => sourceGroup == 0 ? '生物 Entry' : '游戏对象',
      _ => '来源条目',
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

  FoxyFormItem _sourceGroupItem(int sourceType) {
    if (sourceType == 30) {
      return FoxyFormItem(
        label: '对象类型',
        child: FoxyEnumPicker<int>(
          title: '对象类型',
          controller: viewModel.sourceGroupController.enumController,
          options: const {0: '生物', 1: '游戏对象'},
          placeholder: 'SourceGroup',
        ),
      );
    }
    final label = switch (sourceType) {
      >= 1 && <= 12 || 28 => '掉落模板',
      13 => '效果掩码',
      14 => '对话菜单 ID',
      15 => '对话菜单 ID',
      18 || 21 => '生物 Entry',
      20 => '来源组 (0)',
      22 => 'SmartAI 事件',
      23 => '商人生物',
      _ => '来源组',
    };
    return _numberItem(
      label,
      'SourceGroup',
      viewModel.sourceGroupController.numberController,
    );
  }

  FoxyFormItem _sourceIdItem(int sourceType) {
    if (sourceType == 22) {
      return FoxyFormItem(
        label: 'SmartAI 类型',
        child: FoxyEnumPicker<int>(
          title: 'SmartAI 类型',
          controller: viewModel.sourceIdController.enumController,
          options: SmartScriptConstants.sourceTypes,
          placeholder: 'SourceId',
        ),
      );
    }
    return _numberItem(
      sourceType == 30 ? '生成 GUID' : '来源 ID',
      'SourceId',
      viewModel.sourceIdController.numberController,
    );
  }

  Map<int, String> _targetOptions(
    int sourceType, {
    required bool referenceTemplate,
  }) {
    final count = referenceTemplate || sourceType < 0
        ? 1
        : ConditionSourceTypes.targetCount(sourceType);
    return {0: '目标 0', if (count > 1) 1: '目标 1', if (count > 2) 2: '目标 2'};
  }

  Widget _valueEditor(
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
    String column,
    IntegerFieldSpec<ConditionValueReference> spec,
    IntFieldControllerGroup controllers,
  ) {
    return FoxyFormItem(
      label: spec.label,
      child: _valueEditor(column, spec, controllers),
    );
  }
}
