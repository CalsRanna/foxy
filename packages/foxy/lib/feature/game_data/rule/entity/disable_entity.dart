import 'package:foxy/feature/game_data/rule/semantics/disable_agent_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';

part 'disable_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'disables')
class DisableEntity with _DisableEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues('禁用类型', values: DisableConstants.sourceTypes)
  @FoxyFullField('sourceType', key: true)
  final int sourceType;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    '目标编号',
    dependsOn: ['sourceType'],
    branches: DisableAgentFieldSemantics.entry,
  )
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    '禁用标志',
    dependsOn: ['sourceType'],
    branches: DisableAgentFieldSemantics.flags,
  )
  @FoxyFullField('flags')
  final int flags;

  @FoxyBriefField()
  @FoxyFullField('params_0')
  final String params0;

  @FoxyBriefField()
  @FoxyFullField('params_1')
  final String params1;

  @FoxyBriefField()
  @FoxyFullField('comment')
  final String comment;

  const DisableEntity({
    this.sourceType = 0,
    this.entry = 0,
    this.flags = 0,
    this.params0 = '',
    this.params1 = '',
    this.comment = '',
  });

  factory DisableEntity.fromJson(Map<String, dynamic> json) =>
      _DisableEntityMixin.fromJson(json);
}
