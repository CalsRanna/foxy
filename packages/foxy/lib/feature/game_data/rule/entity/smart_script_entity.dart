import 'package:foxy/feature/game_data/rule/semantics/smart_script_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'smart_script_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'smart_scripts')
class SmartScriptEntity with _SmartScriptEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSmartScriptEntryOrGuid,
    dependsOn: ['sourceType', 'entryOrGuid'],
    branches: SmartScriptFieldSemantics.entryOrGuid,
    description: FoxyConstMessages.metadataSmartScriptEntryOrGuidDescription,
  )
  @FoxyFullField('entryorguid', key: true)
  final int entryOrGuid;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSmartScriptSourceType,
    values: SmartScriptConstants.sourceTypes,
  )
  @FoxyFullField('source_type', key: true)
  final int sourceType;

  @FoxyBriefField()
  @FoxyFullField('id', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSmartScriptLink,
    specialValues: {0: FoxyConstMessages.metadataSmartScriptLinkSpecialValues},
    description: FoxyConstMessages.metadataSmartScriptLinkDescription,
  )
  @FoxyFullField('link', key: true)
  final int link;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSmartScriptEventType,
    values: SmartScriptConstants.eventTypes,
  )
  @FoxyFullField('event_type')
  final int eventType;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSmartScriptEventPhaseMask,
    flags: SmartScriptConstants.eventPhaseFlagItems,
    description: FoxyConstMessages.metadataSmartScriptEventPhaseMaskDescription,
  )
  @FoxyFullField('event_phase_mask')
  final int eventPhaseMask;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTextProbability,
    description: FoxyConstMessages.metadataSmartScriptEventChanceDescription,
  )
  @FoxyFullField('event_chance')
  final int eventChance;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataSmartScriptEventFlags,
    flags: SmartScriptConstants.eventFlagItems,
  )
  @FoxyFullField('event_flags')
  final int eventFlags;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSmartScriptEventParam1,
    dependsOn: ['eventType'],
    branches: SmartScriptFieldSemantics.eventParam1,
  )
  @FoxyFullField('event_param1')
  final int eventParam1;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSmartScriptEventParam2,
    dependsOn: ['eventType'],
    branches: SmartScriptFieldSemantics.eventParam2,
  )
  @FoxyFullField('event_param2')
  final int eventParam2;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSmartScriptEventParam3,
    dependsOn: ['eventType'],
    branches: SmartScriptFieldSemantics.eventParam3,
  )
  @FoxyFullField('event_param3')
  final int eventParam3;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSmartScriptEventParam4,
    dependsOn: ['eventType'],
    branches: SmartScriptFieldSemantics.eventParam4,
  )
  @FoxyFullField('event_param4')
  final int eventParam4;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSmartScriptEventParam5,
    dependsOn: ['eventType'],
    branches: SmartScriptFieldSemantics.eventParam5,
  )
  @FoxyFullField('event_param5')
  final int eventParam5;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSmartScriptEventParam6,
    dependsOn: ['eventType'],
    branches: SmartScriptFieldSemantics.eventParam6,
  )
  @FoxyFullField('event_param6')
  final int eventParam6;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSmartScriptActionType,
    values: SmartScriptConstants.actionTypes,
  )
  @FoxyFullField('action_type')
  final int actionType;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSmartScriptActionParam1,
    dependsOn: ['actionType', 'actionParam2'],
    branches: SmartScriptFieldSemantics.actionParam1,
  )
  @FoxyFullField('action_param1')
  final int actionParam1;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSmartScriptActionParam2,
    dependsOn: ['actionType'],
    branches: SmartScriptFieldSemantics.actionParam2,
  )
  @FoxyFullField('action_param2')
  final int actionParam2;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSmartScriptActionParam3,
    dependsOn: ['actionType'],
    branches: SmartScriptFieldSemantics.actionParam3,
  )
  @FoxyFullField('action_param3')
  final int actionParam3;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSmartScriptActionParam4,
    dependsOn: ['actionType'],
    branches: SmartScriptFieldSemantics.actionParam4,
  )
  @FoxyFullField('action_param4')
  final int actionParam4;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSmartScriptActionParam5,
    dependsOn: ['actionType'],
    branches: SmartScriptFieldSemantics.actionParam5,
  )
  @FoxyFullField('action_param5')
  final int actionParam5;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSmartScriptActionParam6,
    dependsOn: ['actionType'],
    branches: SmartScriptFieldSemantics.actionParam6,
  )
  @FoxyFullField('action_param6')
  final int actionParam6;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSmartScriptTargetType,
    values: SmartScriptConstants.targetTypes,
  )
  @FoxyFullField('target_type')
  final int targetType;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSmartScriptTargetParam1,
    dependsOn: ['targetType'],
    branches: SmartScriptFieldSemantics.targetParam1,
  )
  @FoxyFullField('target_param1')
  final int targetParam1;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSmartScriptTargetParam2,
    dependsOn: ['targetType'],
    branches: SmartScriptFieldSemantics.targetParam2,
  )
  @FoxyFullField('target_param2')
  final int targetParam2;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSmartScriptTargetParam3,
    dependsOn: ['targetType'],
    branches: SmartScriptFieldSemantics.targetParam3,
  )
  @FoxyFullField('target_param3')
  final int targetParam3;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataSmartScriptTargetParam4,
    dependsOn: ['targetType'],
    branches: SmartScriptFieldSemantics.targetParam4,
  )
  @FoxyFullField('target_param4')
  final int targetParam4;

  @FoxyFullField('target_x')
  final double targetX;

  @FoxyFullField('target_y')
  final double targetY;

  @FoxyFullField('target_z')
  final double targetZ;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataSmartScriptTargetO,
    description: FoxyConstMessages.metadataSmartScriptTargetODescription,
  )
  @FoxyFullField('target_o')
  final double targetO;

  @FoxyBriefField()
  @FoxyFullField('comment')
  final String comment;

  const SmartScriptEntity({
    this.entryOrGuid = 0,
    this.sourceType = 0,
    this.id = 0,
    this.link = 0,
    this.eventType = 0,
    this.eventPhaseMask = 0,
    this.eventChance = 100,
    this.eventFlags = 0,
    this.eventParam1 = 0,
    this.eventParam2 = 0,
    this.eventParam3 = 0,
    this.eventParam4 = 0,
    this.eventParam5 = 0,
    this.eventParam6 = 0,
    this.actionType = 0,
    this.actionParam1 = 0,
    this.actionParam2 = 0,
    this.actionParam3 = 0,
    this.actionParam4 = 0,
    this.actionParam5 = 0,
    this.actionParam6 = 0,
    this.targetType = 0,
    this.targetParam1 = 0,
    this.targetParam2 = 0,
    this.targetParam3 = 0,
    this.targetParam4 = 0,
    this.targetX = 0,
    this.targetY = 0,
    this.targetZ = 0,
    this.targetO = 0,
    this.comment = '',
  });

  factory SmartScriptEntity.fromJson(Map<String, dynamic> json) =>
      _SmartScriptEntityMixin.fromJson(json);
}

extension BriefSmartScriptEntityDisplay on BriefSmartScriptEntity {
  String get displayName => comment;
}
