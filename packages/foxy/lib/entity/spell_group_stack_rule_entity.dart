import 'package:foxy_annotation/entity_annotations.dart';
import 'package:foxy_annotation/semantic_annotations.dart';
import 'package:foxy_game_definition/foxy_game_definition.dart';

part 'spell_group_stack_rule_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'spell_group_stack_rules')
class SpellGroupStackRuleEntity with _SpellGroupStackRuleEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('group_id', key: true)
  final int groupId;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    '叠加规则',
    values: SpellEnums.spellGroupStackRuleOptions,
  )
  @FoxyFullField('stack_rule')
  final int stackRule;

  @FoxyBriefField()
  @FoxyFullField('description')
  final String description;

  const SpellGroupStackRuleEntity({
    this.groupId = 0,
    this.stackRule = 0,
    this.description = '',
  });

  factory SpellGroupStackRuleEntity.fromJson(Map<String, dynamic> json) =>
      _SpellGroupStackRuleEntityMixin.fromJson(json);
}

extension BriefSpellGroupStackRuleEntityLabel
    on BriefSpellGroupStackRuleEntity {
  String get stackRuleLabel =>
      SpellEnums.spellGroupStackRuleOptions[stackRule] ?? stackRule.toString();
}
