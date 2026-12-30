import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'spell_group_stack_rule_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.integer('memberCount')
@FoxyBriefField.boolean('hasStackRule', defaultValue: true)
@FoxyFullEntity(table: 'spell_group_stack_rules')
class SpellGroupStackRuleEntity with _SpellGroupStackRuleEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataSpellGroupStackRuleGroupId,
    table: 'spell_group',
    column: 'id',
  )
  @FoxyFullField('group_id', key: true)
  final int groupId;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataSpellGroupStackRuleStackRule,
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
  FoxyMessage get stackRuleLabel {
    if (!hasStackRule) {
      return FoxyConstMessages.metadataSpellGroupStackRuleNotSet;
    }
    return SpellEnums.spellGroupStackRuleOptions[stackRule] ??
        FoxyMessage.literal(stackRule.toString());
  }
}
