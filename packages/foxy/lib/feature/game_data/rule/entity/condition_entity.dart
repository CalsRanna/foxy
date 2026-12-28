import 'package:foxy/feature/game_data/rule/semantics/condition_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'condition_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'conditions')
class ConditionEntity with _ConditionEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '来源类型（负数表示引用条件模板）',
    values: ConditionSourceTypes.conditionSourceTypeOptions,
    description: '条件生效的目标来源类型；填负数表示引用可复用的条件模板。',
  )
  @FoxyFullField('SourceTypeOrReferenceId', key: true)
  final int sourceTypeOrReferenceId;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    '来源分组',
    dependsOn: ['sourceTypeOrReferenceId'],
    branches: ConditionFieldSemantics.sourceGroup,
  )
  @FoxyFullField('SourceGroup', key: true)
  final int sourceGroup;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    '来源条目',
    dependsOn: ['sourceTypeOrReferenceId', 'sourceId', 'sourceEntry'],
    branches: ConditionFieldSemantics.sourceEntry,
  )
  @FoxyFullField('SourceEntry', key: true)
  final int sourceEntry;

  @FoxyBriefField()
  @FoxyFullField('SourceId', key: true)
  final int sourceId;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    '或条件组',
    description:
        '逻辑分组编号；同一 ElseGroup 内的多条条件为「且（AND）」关系，不同 ElseGroup 之间为「或（OR）」关系。',
  )
  @FoxyFullField('ElseGroup', key: true)
  final int elseGroup;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '条件类型（负数表示引用其他条件）',
    values: ConditionTypes.conditionTypeOptions,
    description: '具体判断的条件类型；填负数表示复用另一组条件模板。',
  )
  @FoxyFullField('ConditionTypeOrReference', key: true)
  final int conditionTypeOrReference;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '条件目标',
    values: ConditionSourceTypes.conditionTargetOptions,
  )
  @FoxyFullField('ConditionTarget', key: true)
  final int conditionTarget;

  @FoxyBriefField()
  @FoxyFullField('ConditionValue1', key: true)
  @FoxyFieldMeaning.conditional(
    '条件参数 1',
    dependsOn: ['conditionTypeOrReference'],
    branches: ConditionFieldSemantics.value1,
  )
  final int conditionValue1;

  @FoxyBriefField()
  @FoxyFullField('ConditionValue2', key: true)
  @FoxyFieldMeaning.conditional(
    '条件参数 2',
    dependsOn: ['conditionTypeOrReference', 'conditionValue1'],
    branches: ConditionFieldSemantics.value2,
  )
  final int conditionValue2;

  @FoxyBriefField()
  @FoxyFullField('ConditionValue3', key: true)
  @FoxyFieldMeaning.conditional(
    '条件参数 3',
    dependsOn: ['conditionTypeOrReference'],
    branches: ConditionFieldSemantics.value3,
  )
  final int conditionValue3;

  @FoxyFieldMeaning.enumValues(
    '否定条件',
    values: ConditionValueConfig.conditionBooleanOptions,
    description: '勾选后对条件判断结果取反（原本不满足时才视为通过）。',
  )
  @FoxyFullField('NegativeCondition')
  final int negativeCondition;

  @FoxyFieldMeaning.enumValues(
    '法术失败类型',
    values: ConditionErrorTypes.conditionErrorTypeOptions,
  )
  @FoxyFullField('ErrorType')
  final int errorType;

  @FoxyFieldMeaning.enumValues(
    '自定义错误',
    values: ConditionErrorTypes.conditionCustomErrorOptions,
  )
  @FoxyFullField('ErrorTextId')
  final int errorTextId;

  @FoxyFieldMeaning.text('脚本名称', description: '绑定服务端 C++ 自定义条件脚本名称；常规条件留空即可。')
  @FoxyFullField('ScriptName')
  final String scriptName;

  @FoxyBriefField()
  @FoxyFullField('Comment')
  final String comment;

  const ConditionEntity({
    this.sourceTypeOrReferenceId = 0,
    this.sourceGroup = 0,
    this.sourceEntry = 0,
    this.sourceId = 0,
    this.elseGroup = 0,
    this.conditionTypeOrReference = 0,
    this.conditionTarget = 0,
    this.conditionValue1 = 0,
    this.conditionValue2 = 0,
    this.conditionValue3 = 0,
    this.negativeCondition = 0,
    this.errorType = 0,
    this.errorTextId = 0,
    this.scriptName = '',
    this.comment = '',
  });

  factory ConditionEntity.fromJson(Map<String, dynamic> json) =>
      _ConditionEntityMixin.fromJson(json);
}

extension BriefConditionEntityLabel on BriefConditionEntity {
  /// Condition-type labels: non-negative values map to enums, negative
  /// values mean a reference.
  String get conditionTypeLabel {
    final id = conditionTypeOrReference;
    if (id < 0) return '引用 $id';
    return ConditionTypes.conditionTypeOptions[id] ?? id.toString();
  }

  /// Display label for parameter 1, using the field spec for the condition type.
  ///
  /// Negative condition types are references and use the raw number.
  /// Select specs show the option label, and flag specs list the matching labels.
  /// Other specs use the raw number.
  String get conditionValue1Label {
    final type = conditionTypeOrReference;
    if (type < 0) return conditionValue1.toString();
    final spec = ConditionValueConfig.forType(
      type,
      value1: conditionValue1,
    ).value1;
    return switch (spec) {
      IntegerEnumFieldSpec(:final options) =>
        options[conditionValue1] ?? conditionValue1.toString(),
      IntegerFlagsFieldSpec(:final flags) => FlagItem.maskLabel(
        conditionValue1,
        flags,
      ),
      IntegerNumberFieldSpec() => conditionValue1.toString(),
      IntegerReferenceFieldSpec() => conditionValue1.toString(),
    };
  }

  /// Source-type labels: non-negative values map to enums, negative values
  /// mean a reference.
  String get sourceTypeLabel {
    final id = sourceTypeOrReferenceId;
    if (id < 0) return '引用 $id';
    return ConditionSourceTypes.conditionSourceTypeOptions[id] ?? id.toString();
  }
}
