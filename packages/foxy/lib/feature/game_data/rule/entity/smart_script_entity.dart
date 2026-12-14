import 'package:foxy/feature/game_data/rule/semantics/smart_script_agent_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'smart_script_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'smart_scripts')
class SmartScriptEntity with _SmartScriptEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    '脚本宿主实体',
    dependsOn: ['sourceType', 'entryOrGuid'],
    branches: SmartScriptAgentFieldSemantics.entryOrGuid,
  )
  @FoxyFullField('entryorguid', key: true)
  final int entryOrGuid;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '脚本来源类型',
    values: SmartScriptConstants.sourceTypes,
  )
  @FoxyFullField('source_type', key: true)
  final int sourceType;

  @FoxyBriefField()
  @FoxyFullField('id', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFullField('link', key: true)
  final int link;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues('事件类型', values: SmartScriptConstants.eventTypes)
  @FoxyFullField('event_type')
  final int eventType;

  @FoxyFieldMeaning.flags(
    '事件阶段掩码',
    flags: SmartScriptConstants.eventPhaseFlagItems,
  )
  @FoxyFullField('event_phase_mask')
  final int eventPhaseMask;

  @FoxyFullField('event_chance')
  final int eventChance;

  @FoxyFieldMeaning.flags('事件标志', flags: SmartScriptConstants.eventFlagItems)
  @FoxyFullField('event_flags')
  final int eventFlags;

  @FoxyFieldMeaning.conditional(
    '事件参数 1',
    dependsOn: ['eventType'],
    branches: SmartScriptAgentFieldSemantics.eventParam1,
  )
  @FoxyFullField('event_param1')
  final int eventParam1;

  @FoxyFieldMeaning.conditional(
    '事件参数 2',
    dependsOn: ['eventType'],
    branches: SmartScriptAgentFieldSemantics.eventParam2,
  )
  @FoxyFullField('event_param2')
  final int eventParam2;

  @FoxyFieldMeaning.conditional(
    '事件参数 3',
    dependsOn: ['eventType'],
    branches: SmartScriptAgentFieldSemantics.eventParam3,
  )
  @FoxyFullField('event_param3')
  final int eventParam3;

  @FoxyFieldMeaning.conditional(
    '事件参数 4',
    dependsOn: ['eventType'],
    branches: SmartScriptAgentFieldSemantics.eventParam4,
  )
  @FoxyFullField('event_param4')
  final int eventParam4;

  @FoxyFieldMeaning.conditional(
    '事件参数 5',
    dependsOn: ['eventType'],
    branches: SmartScriptAgentFieldSemantics.eventParam5,
  )
  @FoxyFullField('event_param5')
  final int eventParam5;

  @FoxyFieldMeaning.conditional(
    '事件参数 6',
    dependsOn: ['eventType'],
    branches: SmartScriptAgentFieldSemantics.eventParam6,
  )
  @FoxyFullField('event_param6')
  final int eventParam6;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues('动作类型', values: SmartScriptConstants.actionTypes)
  @FoxyFullField('action_type')
  final int actionType;

  @FoxyFieldMeaning.conditional(
    '动作参数 1',
    dependsOn: ['actionType', 'actionParam2'],
    branches: SmartScriptAgentFieldSemantics.actionParam1,
  )
  @FoxyFullField('action_param1')
  final int actionParam1;

  @FoxyFieldMeaning.conditional(
    '动作参数 2',
    dependsOn: ['actionType'],
    branches: SmartScriptAgentFieldSemantics.actionParam2,
  )
  @FoxyFullField('action_param2')
  final int actionParam2;

  @FoxyFieldMeaning.conditional(
    '动作参数 3',
    dependsOn: ['actionType'],
    branches: SmartScriptAgentFieldSemantics.actionParam3,
  )
  @FoxyFullField('action_param3')
  final int actionParam3;

  @FoxyFieldMeaning.conditional(
    '动作参数 4',
    dependsOn: ['actionType'],
    branches: SmartScriptAgentFieldSemantics.actionParam4,
  )
  @FoxyFullField('action_param4')
  final int actionParam4;

  @FoxyFieldMeaning.conditional(
    '动作参数 5',
    dependsOn: ['actionType'],
    branches: SmartScriptAgentFieldSemantics.actionParam5,
  )
  @FoxyFullField('action_param5')
  final int actionParam5;

  @FoxyFieldMeaning.conditional(
    '动作参数 6',
    dependsOn: ['actionType'],
    branches: SmartScriptAgentFieldSemantics.actionParam6,
  )
  @FoxyFullField('action_param6')
  final int actionParam6;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues('目标类型', values: SmartScriptConstants.targetTypes)
  @FoxyFullField('target_type')
  final int targetType;

  @FoxyFieldMeaning.conditional(
    '目标参数 1',
    dependsOn: ['targetType'],
    branches: SmartScriptAgentFieldSemantics.targetParam1,
  )
  @FoxyFullField('target_param1')
  final int targetParam1;

  @FoxyFieldMeaning.conditional(
    '目标参数 2',
    dependsOn: ['targetType'],
    branches: SmartScriptAgentFieldSemantics.targetParam2,
  )
  @FoxyFullField('target_param2')
  final int targetParam2;

  @FoxyFieldMeaning.conditional(
    '目标参数 3',
    dependsOn: ['targetType'],
    branches: SmartScriptAgentFieldSemantics.targetParam3,
  )
  @FoxyFullField('target_param3')
  final int targetParam3;

  @FoxyFieldMeaning.conditional(
    '目标参数 4',
    dependsOn: ['targetType'],
    branches: SmartScriptAgentFieldSemantics.targetParam4,
  )
  @FoxyFullField('target_param4')
  final int targetParam4;

  @FoxyFullField('target_x')
  final double targetX;

  @FoxyFullField('target_y')
  final double targetY;

  @FoxyFullField('target_z')
  final double targetZ;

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
