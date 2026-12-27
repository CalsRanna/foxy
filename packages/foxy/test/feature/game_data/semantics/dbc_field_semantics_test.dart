import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/semantics/game_data_field_semantics.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';

void main() {
  final spell = GameDataFieldSemantics.values['foxy.dbc_spell']!;
  final criteria =
      GameDataFieldSemantics.values['foxy.dbc_achievement_criteria']!;
  final item = GameDataFieldSemantics.values['foxy.dbc_item']!;

  test('lock indexes identify the key while skill values are thresholds', () {
    final lock = GameDataFieldSemantics.values['foxy.dbc_lock']!;
    for (var i = 0; i < 8; i++) {
      final type = 'Type$i';
      final index = 'Index$i';
      expect(lock['Skill$i']?.reference, isNull);
      expect(lock[type]!.values.keys, [0, 1, 2, 3]);
      expect(lock[index]!.dependsOn, [type]);
      expect(_resolve(lock[index]!, {type: 0}).kind, ColumnSemanticKind.unused);
      expect(
        _resolve(lock[index]!, {type: 1}).reference?.table,
        'item_template',
      );
      expect(_resolve(lock[index]!, {type: 2}).values[3], '采矿');
      expect(
        _resolve(lock[index]!, {type: 3}).reference?.table,
        'foxy.dbc_spell',
      );
      expect(
        _resolve(lock['Skill$i']!, {type: 2, index: 3}).kind,
        ColumnSemanticKind.number,
      );
      expect(
        _resolve(lock['Skill$i']!, {type: 2, index: 5}).kind,
        ColumnSemanticKind.unused,
      );
      expect(
        lock[index]!.describeForRow(index, {type: 99, index: 42})['status'],
        'unknown',
      );
    }
  });

  test('each physical spell mask has one word of flags', () {
    for (final part in ['A', 'B', 'C']) {
      for (var i = 0; i < 3; i++) {
        expect(spell['EffectSpellClassMask$part$i']?.flags.length, 32);
      }
    }
  });

  test('spell effects resolve the same ID independently in three slots', () {
    const row = {
      'Effect0': 28,
      'Effect1': 74,
      'Effect2': 77,
      'EffectAura0': 29,
      'EffectAura1': 30,
      'EffectAura2': 78,
      'EffectMiscValue0': 42,
      'EffectMiscValue1': 42,
      'EffectMiscValue2': 42,
    };
    for (var i = 0; i < 3; i++) {
      expect(spell['Effect$i']!.values, SpellEnums.spellEffectOptions);
      expect(spell['EffectAura$i']!.values, SpellEnums.spellAuraTypeOptions);
      expect(
        spell['EffectMechanic$i']!.values,
        SpellEnums.spellMechanicOptions,
      );
      for (final side in ['A', 'B']) {
        expect(
          spell['ImplicitTarget$side$i']!.values,
          SpellEnums.spellImplicitTargetOptions,
        );
      }
      final field = spell['EffectMiscValue$i']!;
      expect(field.dependsOn, ['Effect$i', 'EffectAura$i']);
      expect(
        _resolve(field, row).reference?.table,
        ['creature_template', 'foxy.dbc_glyph_properties', null][i],
      );
      final unknown = field.describeForRow('EffectMiscValue$i', {
        ...row,
        'Effect$i': 9999,
      });
      expect(unknown['status'], 'unknown');
      expect(unknown['value'], 42);
    }
  });

  test('aura parameter meanings require the matching effect and slot', () {
    for (var i = 0; i < 3; i++) {
      final field = spell['EffectMiscValue$i']!;
      final second = spell['EffectMiscValueB$i']!;
      expect(second.dependsOn, ['Effect$i', 'EffectAura$i']);
      Map<String, int> aura(int id) => {'Effect$i': 6, 'EffectAura$i': id};
      expect(_resolve(field, aura(29)).values, contains(-2));
      expect(_resolve(field, aura(80)).values, isNot(contains(-2)));
      expect(_resolve(field, aura(174)).kind, ColumnSemanticKind.flags);
      expect(_resolve(second, aura(174)).values, SpellEnums.statsEnumOptions);
      expect(_resolve(field, aura(78)).reference?.table, 'creature_template');
      expect(_resolve(field, aura(30)).reference?.table, 'foxy.dbc_skill_line');
      expect(
        field.describeForRow('EffectMiscValue$i', {'Effect$i': 6})['status'],
        'needsContext',
      );
    }
  });

  test(
    'criteria use Type zero and leave unknown client types uninterpreted',
    () {
      final field = criteria['Asset_ID']!;
      expect(criteria['Type']!.values[0], '击杀生物');
      expect(
        AchievementConstants.achievementCriteriaStoredTypes.difference(
          criteria['Type']!.values.keys.toSet(),
        ),
        {118, 120, 121, 122, 123},
      );
      for (final entry in const {
        0: 'creature_template',
        1: 'foxy.dbc_map',
        7: 'foxy.dbc_skill_line',
        8: 'foxy.dbc_achievement',
        27: 'quest_template',
        29: 'foxy.dbc_spell',
        36: 'item_template',
      }.entries) {
        expect(
          _resolve(field, {'Type': entry.key}).reference?.table,
          entry.value,
        );
      }
      expect(_resolve(field, {'Type': 5}).kind, ColumnSemanticKind.unused);
      final unknown = field.describeForRow('Asset_ID', {
        'Type': 999,
        'Asset_ID': 88,
      });
      expect(unknown['status'], 'unknown');
      expect(unknown['value'], 88);
    },
  );

  test(
    'client items keep all equipment slots and exclude unused glyph subtypes',
    () {
      expect(item['ID'], isNull);
      expect(
        item['ClassID']!.values.keys,
        orderedEquals(List.generate(17, (i) => i)),
      );
      expect(
        item['InventoryType']!.values.keys,
        orderedEquals(List.generate(29, (i) => i)),
      );
      expect(
        item['DisplayInfoID']!.reference?.table,
        'foxy.dbc_item_display_info',
      );
      final field = item['SubclassID']!;
      expect(_resolve(field, {'ClassID': 16}).values.keys, [
        1,
        2,
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        11,
      ]);
      expect(_resolve(field, {'ClassID': 2}).values, contains(0));
      expect(
        field.describeForRow('SubclassID', {'ClassID': 99})['status'],
        'unknown',
      );
    },
  );
}

ColumnSemantics _resolve(ColumnSemantics field, Map<String, Object?> row) =>
    field.branches
        .singleWhere(
          (branch) => branch.when.every((condition) => condition.matches(row)),
        )
        .semantics;
