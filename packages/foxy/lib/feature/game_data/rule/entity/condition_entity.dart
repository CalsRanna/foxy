import 'package:foxy/feature/game_data/rule/semantics/condition_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'condition_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'conditions')
class ConditionEntity with _ConditionEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataConditionSourceTypeOrReferenceId,
    values: ConditionSourceTypes.conditionSourceTypeOptions,
    description:
        FoxyConstMessages.metadataConditionSourceTypeOrReferenceIdDescription,
  )
  @FoxyFullField('SourceTypeOrReferenceId', key: true)
  final int sourceTypeOrReferenceId;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataConditionSourceGroup,
    dependsOn: ['sourceTypeOrReferenceId'],
    branches: ConditionFieldSemantics.sourceGroup,
  )
  @FoxyFullField('SourceGroup', key: true)
  final int sourceGroup;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataConditionSourceEntry,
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
    FoxyConstMessages.metadataConditionElseGroup,
    description: FoxyConstMessages.metadataConditionElseGroupDescription,
  )
  @FoxyFullField('ElseGroup', key: true)
  final int elseGroup;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataConditionConditionTypeOrReference,
    values: ConditionTypes.conditionTypeOptions,
    description:
        FoxyConstMessages.metadataConditionConditionTypeOrReferenceDescription,
  )
  @FoxyFullField('ConditionTypeOrReference', key: true)
  final int conditionTypeOrReference;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataConditionConditionTarget,
    values: ConditionSourceTypes.conditionTargetOptions,
  )
  @FoxyFullField('ConditionTarget', key: true)
  final int conditionTarget;

  @FoxyBriefField()
  @FoxyFullField('ConditionValue1', key: true)
  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataConditionConditionValue1,
    dependsOn: ['conditionTypeOrReference'],
    branches: ConditionFieldSemantics.value1,
  )
  final int conditionValue1;

  @FoxyBriefField()
  @FoxyFullField('ConditionValue2', key: true)
  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataConditionConditionValue2,
    dependsOn: ['conditionTypeOrReference', 'conditionValue1'],
    branches: ConditionFieldSemantics.value2,
  )
  final int conditionValue2;

  @FoxyBriefField()
  @FoxyFullField('ConditionValue3', key: true)
  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataConditionConditionValue3,
    dependsOn: ['conditionTypeOrReference'],
    branches: ConditionFieldSemantics.value3,
  )
  final int conditionValue3;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataConditionNegativeCondition,
    values: ConditionValueConfig.conditionBooleanOptions,
    description:
        FoxyConstMessages.metadataConditionNegativeConditionDescription,
  )
  @FoxyFullField('NegativeCondition')
  final int negativeCondition;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataConditionErrorType,
    values: ConditionErrorTypes.conditionErrorTypeOptions,
  )
  @FoxyFullField('ErrorType')
  final int errorType;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataConditionErrorTextId,
    values: ConditionErrorTypes.conditionCustomErrorOptions,
  )
  @FoxyFullField('ErrorTextId')
  final int errorTextId;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataCreatureTemplateScriptName,
    description: FoxyConstMessages.metadataConditionScriptNameDescription,
  )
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
  String conditionTypeText(FoxyTexts texts) {
    final id = conditionTypeOrReference;
    if (id < 0) {
      return texts.shared.conditionEntity.reference('$id');
    }
    return texts.resolveOr(
      ConditionTypes.conditionTypeOptions[id],
      id.toString(),
    );
  }

  String conditionValue1Text(FoxyTexts texts) {
    final type = conditionTypeOrReference;
    if (type < 0) return conditionValue1.toString();
    final spec = ConditionValueConfig.forType(
      type,
      value1: conditionValue1,
    ).value1;
    return switch (spec) {
      IntegerEnumFieldSpec(:final options) => texts.resolveOr(
        options[conditionValue1],
        conditionValue1.toString(),
      ),
      IntegerFlagsFieldSpec(:final flags) => FlagItem.maskLabel(
        conditionValue1,
        flags,
        translate: texts.resolve,
      ),
      IntegerNumberFieldSpec() => conditionValue1.toString(),
      IntegerReferenceFieldSpec() => conditionValue1.toString(),
    };
  }

  String sourceTypeText(FoxyTexts texts) {
    final id = sourceTypeOrReferenceId;
    if (id < 0) {
      return texts.shared.conditionEntity.reference('$id');
    }
    return texts.resolveOr(
      ConditionSourceTypes.conditionSourceTypeOptions[id],
      id.toString(),
    );
  }
}
