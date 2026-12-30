import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_group_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_group_stack_rule_entity.dart';
import 'package:foxy/feature/game_data/spell/page/spell_group/spell_group_detail_page.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  test('SpellGroupStackRuleEntity maps physical columns and stack labels', () {
    const entity = SpellGroupStackRuleEntity(
      groupId: 1001,
      stackRule: 1,
      description: 'Battle Elixirs',
    );
    expect(entity.toJson(), {
      'group_id': 1001,
      'stack_rule': 1,
      'description': 'Battle Elixirs',
    });
    expect(
      FoxyTexts.chinese.resolve(
        const BriefSpellGroupStackRuleEntity(
          groupId: 1001,
          stackRule: 1,
          description: 'Battle Elixirs',
        ).stackRuleLabel,
      ),
      '同组互斥',
    );
    expect(
      FoxyTexts.chinese.resolve(
        const BriefSpellGroupStackRuleEntity(
          groupId: 1012,
          hasStackRule: false,
          memberCount: 3,
        ).stackRuleLabel,
      ),
      '未配置',
    );
  });

  test(
    'BriefSpellGroupEntityDisplay distinguishes spells and nested groups',
    () {
      const spellMember = BriefSpellGroupEntity(
        id: 1001,
        spellId: 1459,
        spellName: 'Arcane Intellect',
        spellSubtext: 'Rank 1',
      );
      const subGroupMember = BriefSpellGroupEntity(id: 1001, spellId: -1002);

      expect(spellMember.isSubGroup, isFalse);
      expect(
        spellMember.displayNameFor(FoxyTexts.chinese),
        'Arcane Intellect - Rank 1',
      );
      expect(subGroupMember.isSubGroup, isTrue);
      expect(subGroupMember.displayNameFor(FoxyTexts.chinese), '子法术组 #1002');
    },
  );

  test('SpellGroupEntity serializes its composite primary key columns', () {
    const entity = SpellGroupEntity(id: 1001, spellId: -1002);
    expect(entity.toJson(), {'id': 1001, 'spell_id': -1002});
    expect(
      SpellGroupKey.fromEntity(entity),
      const SpellGroupKey(id: 1001, spellId: -1002),
    );
  });

  test('SpellGroupDetailPage disables member tab until group is persisted', () {
    expect(SpellGroupDetailPage.disabledTabIndexes(null, 2), {1});
    expect(SpellGroupDetailPage.disabledTabIndexes(0, 2), {1});
    expect(SpellGroupDetailPage.disabledTabIndexes(1001, 2), isEmpty);
  });
}
