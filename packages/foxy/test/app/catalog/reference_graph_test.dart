import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/feature/game_data/semantics/game_data_field_semantics.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  group('ReferenceGraph table normalization', () {
    test('normalizes world and dbc table names consistently', () {
      expect(
        ReferenceGraph.normalizeTableName('item_template'),
        'item_template',
      );
      expect(
        ReferenceGraph.normalizeTableName('  WORLD.Item_Template  '),
        'item_template',
      );
      expect(ReferenceGraph.normalizeTableName('dbc_spell'), 'foxy.dbc_spell');
      expect(
        ReferenceGraph.normalizeTableName('FOXY.DBC_Spell'),
        'foxy.dbc_spell',
      );
      expect(ReferenceGraph.isDbcTableName('dbc_item'), isTrue);
      expect(ReferenceGraph.isDbcTableName('foxy.dbc_item'), isTrue);
      expect(ReferenceGraph.isDbcTableName('item_template'), isFalse);
    });
  });

  group('ReferenceGraph synthetic semantics', () {
    test('map zero is only valid for references to the ID column', () {
      final graph = ReferenceGraph.fromSemantics(const {
        'source': {
          'map': ColumnSemantics.reference(
            label: FoxyMessage.literal('地图'),
            reference: ColumnReference(table: 'dbc_map', column: 'ID'),
          ),
          'other': ColumnSemantics.reference(
            label: FoxyMessage.literal('其他编号'),
            reference: ColumnReference(table: 'dbc_map', column: 'OtherID'),
          ),
        },
      });

      expect(
        graph.canQueryTarget('dbc_map', id: 0, targetColumn: 'id'),
        isTrue,
      );
      expect(
        graph.canQueryTarget('dbc_map', id: 0, targetColumn: 'OtherID'),
        isFalse,
      );
      expect(graph.canQueryTarget('dbc_map', id: 0), isFalse);
      expect(
        graph.canQueryTarget('dbc_map', id: 1, targetColumn: 'OtherID'),
        isTrue,
      );
    });

    test(
      'indexes static and conditional edges and applies match overrides',
      () {
        final graph = ReferenceGraph.fromSemantics(
          {
            'quest_template': {
              'RewardItem1': const ColumnSemantics.reference(
                label: FoxyMessage.literal('奖励物品 1'),
                reference: ColumnReference(
                  table: 'item_template',
                  column: 'entry',
                ),
              ),
              'RewardItem2': const ColumnSemantics.reference(
                label: FoxyMessage.literal('奖励物品 2'),
                reference: ColumnReference(
                  table: 'item_template',
                  column: 'entry',
                ),
              ),
            },
            'foxy.dbc_currency_types': {
              'ItemID': const ColumnSemantics.reference(
                label: FoxyMessage.literal('货币物品'),
                reference: ColumnReference(
                  table: 'item_template',
                  column: 'entry',
                ),
              ),
            },
            'creature_loot_template': {
              'Item': ColumnSemantics.conditional(
                label: FoxyMessage.literal('掉落物品'),
                dependsOn: const ['Reference'],
                branches: (_) => [
                  const ColumnSemanticBranch(
                    label: FoxyMessage.literal('直接掉落'),
                    when: [ColumnSemanticCondition.equals('Reference', 0)],
                    semantics: ColumnSemantics.reference(
                      label: FoxyMessage.literal('物品'),
                      reference: ColumnReference(
                        table: 'item_template',
                        column: 'entry',
                      ),
                    ),
                  ),
                  const ColumnSemanticBranch(
                    label: FoxyMessage.literal('引用槽位'),
                    when: [ColumnSemanticCondition.greaterThan('Reference', 0)],
                    semantics: ColumnSemantics.number(
                      label: FoxyMessage.literal('槽位'),
                    ),
                  ),
                ],
              ),
            },
            'game_event_creature': {
              'eventEntry': const ColumnSemantics.reference(
                label: FoxyMessage.literal('世界事件'),
                reference: ColumnReference(
                  table: 'game_event',
                  column: 'eventEntry',
                ),
              ),
            },
          },
          supplementalEdges: const [],
          matchModeOverrides: const {
            ('game_event_creature', 'eventEntry'): ReferenceMatchMode.signed,
          },
        );

        expect(graph.hasIncomingReferences('item_template'), isTrue);
        expect(
          graph.hasIncomingReferences('ITEM_TEMPLATE', targetColumn: 'ENTRY'),
          isTrue,
        );
        expect(
          graph.hasIncomingReferences('item_template', targetColumn: 'missing'),
          isFalse,
        );
        expect(graph.hasIncomingReferences('unknown_table'), isFalse);

        final itemEdges = graph.incomingEdges(
          'item_template',
          targetColumn: 'entry',
        );
        expect(itemEdges, hasLength(4));

        final lootEdge = itemEdges.singleWhere(
          (edge) => edge.sourceTable == 'creature_loot_template',
        );
        expect(lootEdge.isConditional, isTrue);
        expect(FoxyTexts.chinese.resolve(lootEdge.branchLabel!), '直接掉落');
        expect(lootEdge.conditions, hasLength(1));
        expect(lootEdge.conditions.single.column, 'Reference');
        expect(lootEdge.conditions.single.operator, FilterOperator.equals);
        expect(lootEdge.conditions.single.value, 0);

        // World tables must come before optional DBC tables, sorted by name.
        final groups = graph.incomingBySourceTable(
          'item_template',
          targetColumn: 'entry',
        );
        expect(groups.map((group) => group.sourceTable), [
          'creature_loot_template',
          'quest_template',
          'foxy.dbc_currency_types',
        ]);
        expect(groups[1].sourceColumns, ['RewardItem1', 'RewardItem2']);
        expect(groups[1].isDbcTable, isFalse);
        expect(groups[2].isDbcTable, isTrue);

        final eventEdge = graph.incomingEdges('game_event').single;
        expect(eventEdge.matchMode, ReferenceMatchMode.signed);

        expect(graph.outgoingEdges('quest_template'), hasLength(2));
        expect(graph.outgoingEdges('unknown_table'), isEmpty);
      },
    );

    test('deduplicates identical supplemental edges over generated edges', () {
      final graph = ReferenceGraph.fromSemantics(
        const {
          'spell_bonus_data': {
            'entry': ColumnSemantics.reference(
              label: FoxyMessage.literal('法术'),
              reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
            ),
          },
        },
        supplementalEdges: const [
          ReferenceEdge(
            sourceTable: 'spell_bonus_data',
            sourceColumn: 'entry',
            fieldLabel: FoxyMessage.literal('法术（补充）'),
            targetTable: 'dbc_spell',
            targetColumn: 'id',
            matchMode: ReferenceMatchMode.signed,
          ),
        ],
        matchModeOverrides: const {},
      );

      final edges = graph.incomingEdges('dbc_spell');
      expect(edges, hasLength(1));
      expect(FoxyTexts.chinese.resolve(edges.single.fieldLabel), '法术（补充）');
      expect(edges.single.matchMode, ReferenceMatchMode.signed);
    });

    test(
      'infers negated match mode for negative-only conditional branches',
      () {
        final graph = ReferenceGraph.fromSemantics({
          'spell_group': {
            'spell_id': ColumnSemantics.conditional(
              label: FoxyMessage.literal('法术或子法术组'),
              dependsOn: const ['spell_id'],
              branches: (_) => const [
                ColumnSemanticBranch(
                  label: FoxyMessage.literal('正数：法术成员'),
                  when: [ColumnSemanticCondition.greaterThan('spell_id', 0)],
                  semantics: ColumnSemantics.reference(
                    label: FoxyMessage.literal('法术'),
                    reference: ColumnReference(
                      table: 'foxy.dbc_spell',
                      column: 'ID',
                    ),
                  ),
                ),
                ColumnSemanticBranch(
                  label: FoxyMessage.literal('负数：嵌套子组'),
                  when: [ColumnSemanticCondition.lessThan('spell_id', 0)],
                  semantics: ColumnSemantics.reference(
                    label: FoxyMessage.literal('子法术组'),
                    reference: ColumnReference(
                      table: 'spell_group',
                      column: 'id',
                    ),
                  ),
                ),
              ],
            ),
          },
        }, matchModeOverrides: const {});

        final spellEdge = graph.incomingEdges('dbc_spell').single;
        expect(spellEdge.matchMode, ReferenceMatchMode.exact);

        final subgroupEdge = graph.incomingEdges('spell_group').single;
        expect(subgroupEdge.matchMode, ReferenceMatchMode.negated);
      },
    );
  });

  group('ReferenceGraph production semantics integration', () {
    late ReferenceGraph graph;

    setUpAll(() {
      graph = ReferenceGraph.fromSemantics(GameDataFieldSemantics.values);
    });

    test('map zero is valid for locations but not an item restriction', () {
      final edges = graph.incomingEdges('dbc_map', targetColumn: 'ID');
      final item = edges.singleWhere(
        (e) => e.sourceTable == 'item_template' && e.sourceColumn == 'Map',
      );
      bool matches(int map) =>
          item.conditions.every((condition) => condition.matches({'Map': map}));
      expect(matches(0), isFalse);
      expect(matches(530), isTrue);
      for (final table in [
        'playercreateinfo',
        'foxy.dbc_area_table',
        'foxy.dbc_achievement',
      ]) {
        final edge = edges.singleWhere((e) => e.sourceTable == table);
        expect(
          edge.conditions.every(
            (condition) => condition.matches({edge.sourceColumn: 0}),
          ),
          isTrue,
          reason: table,
        );
      }
    });

    test(
      'negative vendor items reference lists and preserve the source key',
      () {
        final items = graph
            .outgoingEdges('npc_vendor')
            .where((edge) => edge.sourceColumn == 'item');
        Iterable<ReferenceEdge> matches(int item) => items.where(
          (edge) => edge.conditions.every(
            (condition) => condition.matches({'item': item}),
          ),
        );
        expect(matches(0), isEmpty);
        final product = matches(34040).single;
        expect(
          (product.targetTable, product.targetColumn, product.matchMode),
          ('item_template', 'entry', ReferenceMatchMode.exact),
        );
        final list = matches(-34040).single;
        expect(
          (list.targetTable, list.targetColumn, list.matchMode),
          ('npc_vendor', 'entry', ReferenceMatchMode.negated),
        );
      },
    );

    test(
      'shared loot groups and client item keys are not parent references',
      () {
        for (final table in [
          'creature_loot_template',
          'pickpocketing_loot_template',
          'skinning_loot_template',
          'gameobject_loot_template',
          'foxy.dbc_item',
        ]) {
          final column = table == 'foxy.dbc_item' ? 'ID' : 'Entry';
          expect(
            graph
                .outgoingEdges(table)
                .where((edge) => edge.sourceColumn == column),
            isEmpty,
            reason: table,
          );
        }
      },
    );

    test('indexes fixed world and DBC references in both directions', () {
      void check(String source, Map<String, String> targets) {
        final edges = graph.outgoingEdges(source);
        for (final MapEntry(key: column, value: target) in targets.entries) {
          final matches = edges.where((edge) => edge.sourceColumn == column);
          expect(matches, hasLength(1), reason: '$source.$column');
          final edge = matches.single;
          expect(
            '${edge.targetTable}.${edge.targetColumn}',
            target,
            reason: '$source.$column',
          );
          expect(edge.isConditional, isFalse);
          expect(edge.matchMode, ReferenceMatchMode.exact);
          expect(
            graph.incomingEdges(
              edge.targetTable,
              targetColumn: edge.targetColumn,
            ),
            contains(edge),
          );
        }
      }

      check('gameobject_template_addon', {
        'entry': 'gameobject_template.entry',
      });
      for (final table in [
        'item_loot_template',
        'milling_loot_template',
        'prospecting_loot_template',
      ]) {
        check(table, {'Entry': 'item_template.entry'});
      }
      check('spell_loot_template', {'Entry': 'foxy.dbc_spell.ID'});
      check('creature_template_addon', {
        'entry': 'creature_template.entry',
        'path_id': 'waypoint_data.id',
        'mount': 'foxy.dbc_creature_display_info.ID',
        'emote': 'foxy.dbc_emotes.ID',
      });
      check('creature_template', {
        'PetSpellDataId': 'foxy.dbc_creature_spell_data.ID',
        'VehicleId': 'foxy.dbc_vehicle.ID',
        'movementId': 'foxy.dbc_creature_movement_info.ID',
      });
      check('gossip_menu_option', {
        'ActionPoiID': 'points_of_interest.ID',
        'OptionBroadcastTextID': 'broadcast_text.ID',
        'BoxBroadcastTextID': 'broadcast_text.ID',
      });
      check('foxy.dbc_gem_properties', {
        'Enchant_ID': 'foxy.dbc_spell_item_enchantment.ID',
      });
      check('foxy.dbc_glyph_properties', {
        'SpellID': 'foxy.dbc_spell.ID',
        'SpellIconID': 'foxy.dbc_spell_icon.ID',
      });
      check('foxy.dbc_item_extended_cost', {
        'ItemPurchaseGroup': 'foxy.dbc_item_purchase_group.ID',
        for (var i = 0; i < 5; i++) 'ItemID$i': 'item_template.entry',
      });
      check('foxy.dbc_spell_item_enchantment', {
        'ItemVisual': 'foxy.dbc_item_visuals.ID',
        'Src_itemID': 'item_template.entry',
        'Condition_ID': 'foxy.dbc_spell_item_enchantment_condition.ID',
        'RequiredSkillID': 'foxy.dbc_skill_line.ID',
      });
      check('foxy.dbc_talent', {
        'TabID': 'foxy.dbc_talent_tab.ID',
        'RequiredSpellID': 'foxy.dbc_spell.ID',
        for (var i = 0; i < 9; i++) 'SpellRank$i': 'foxy.dbc_spell.ID',
        for (var i = 0; i < 3; i++) 'PrereqTalent$i': 'foxy.dbc_talent.ID',
      });
      check('foxy.dbc_achievement', {
        'Supercedes': 'foxy.dbc_achievement.ID',
        'Category': 'foxy.dbc_achievement_category.ID',
        'IconID': 'foxy.dbc_spell_icon.ID',
        'Shares_criteria': 'foxy.dbc_achievement.ID',
      });
      check('foxy.dbc_area_table', {
        'ParentAreaID': 'foxy.dbc_area_table.ID',
        'AmbienceID': 'foxy.dbc_sound_ambience.ID',
        'ZoneMusic': 'foxy.dbc_zone_music.ID',
        'IntroSound': 'foxy.dbc_zone_intro_music_table.ID',
        'SoundProviderPref': 'foxy.dbc_sound_provider_preferences.ID',
        'SoundProviderPrefUnderwater': 'foxy.dbc_sound_provider_preferences.ID',
        'LightID': 'foxy.dbc_light.ID',
        for (var i = 0; i < 4; i++) 'LiquidTypeID$i': 'foxy.dbc_liquid_type.ID',
      });
      check('gameobject_template_addon', {
        'faction': 'foxy.dbc_faction_template.ID',
      });
      check('gameobject_template', {
        'displayId': 'foxy.dbc_game_object_display_info.ID',
      });
      check('playercreateinfo', {'zone': 'foxy.dbc_area_table.ID'});
    });

    group('conditional field references', () {
      List<String> targets(
        String source,
        String column,
        Map<String, int> row,
      ) => [
        for (final edge in graph.outgoingEdges(source))
          if (edge.sourceColumn == column &&
              edge.conditions.every((condition) => condition.matches(row)))
            '${edge.targetTable}.${edge.targetColumn}',
      ];

      test(
        'trainer zero has no requirement and only professions require spells',
        () {
          List<String> requirement(int type, int id) => targets(
            'trainer',
            'Requirement',
            {'Type': type, 'Requirement': id},
          );
          expect(requirement(2, 101), ['foxy.dbc_spell.ID']);
          expect(requirement(2, 0), isEmpty);
          for (final type in [0, 1, 3, 99]) {
            expect(requirement(type, 101), isEmpty);
          }
          final field =
              GameDataFieldSemantics.values['trainer']!['Requirement']!;
          String? label(int type, int value) =>
              field.describeForRow('Requirement', {
                    'Type': type,
                    'Requirement': value,
                  }, texts: FoxyTexts.chinese)['valueLabel']
                  as String?;
          expect(label(2, 0), '无');
          expect(label(0, 1), '战士');
          expect(label(3, 1), '战士');
          expect(label(1, 1), '人类');
        },
      );

      test('each enchantment argument uses its own effect and ID domain', () {
        const table = 'foxy.dbc_spell_item_enchantment';
        for (var slot = 0; slot < 3; slot++) {
          final arg = 'EffectArg$slot';
          final effect = 'Effect$slot';
          final columns = GameDataFieldSemantics.values[table]!;
          expect(FoxyTexts.chinese.resolve(columns[effect]!.values[4]!), '抗性');
          final field = columns[arg]!;
          expect(field.dependsOn, [effect]);
          for (final type in [1, 3, 7]) {
            expect(targets(table, arg, {effect: type, arg: 38}), [
              'foxy.dbc_spell.ID',
            ]);
          }
          for (final type in [0, 2, 4, 5, 6, 8, 99]) {
            expect(targets(table, arg, {effect: type, arg: 38}), isEmpty);
          }
          expect(
            field.describeForRow(arg, {
              effect: 4,
              arg: 2,
            }, texts: FoxyTexts.chinese)['valueLabel'],
            '火焰',
          );
          expect(
            field.describeForRow(arg, {
              effect: 5,
              arg: 38,
            }, texts: FoxyTexts.chinese)['valueLabel'],
            '攻击强度',
          );
          expect(
            field.describeForRow(arg, {
              effect: 5,
              arg: 28,
            }, texts: FoxyTexts.chinese)['valueLabel'],
            isNull,
          );
        }
      });

      test('dungeon requirements resolve by type even with identical IDs', () {
        List<String> requirement(int type) => targets(
          'dungeon_access_requirements',
          'requirement_id',
          {'requirement_type': type, 'requirement_id': 42},
        );
        expect(requirement(0), ['foxy.dbc_achievement.ID']);
        expect(requirement(1), ['quest_template.ID']);
        expect(requirement(2), ['item_template.entry']);
        expect(requirement(3), isEmpty);
        expect(targets('dungeon_access_template', 'map_id', {'map_id': 33}), [
          'instance_template.map',
        ]);
      });

      test('initial actions distinguish spells, items and raw values', () {
        List<String> action(int type) => targets(
          'playercreateinfo_action',
          'action',
          {'type': type, 'action': 20},
        );

        expect(action(0), ['foxy.dbc_spell.ID']);
        expect(action(128), ['item_template.entry']);
        for (final type in [1, 32, 64, 65, 255]) {
          expect(action(type), isEmpty, reason: 'type $type');
        }
      });

      test('default options do not belong to a specific menu group', () {
        List<String> menu(int id) =>
            targets('gossip_menu_option', 'MenuID', {'MenuID': id});

        expect(menu(0), isEmpty);
        expect(menu(21), ['gossip_menu.MenuID']);
      });

      test('gossip actions select menu or vendor groups only when used', () {
        List<String> action(int type, int id) => targets(
          'gossip_menu_option',
          'ActionMenuID',
          {'OptionType': type, 'ActionMenuID': id},
        );

        for (final type in [1, 18, 20]) {
          expect(action(type, 42), ['gossip_menu.MenuID']);
          expect(action(type, 0), isEmpty);
        }
        for (final type in [3, 15]) {
          expect(action(type, 42), ['npc_vendor.entry']);
          expect(action(type, 0), isEmpty);
        }
        for (final type in [0, 5, 12, 16, 255]) {
          expect(action(type, 4461), isEmpty, reason: 'option $type');
        }
        expect(
          graph.outgoingEdges('npc_vendor').map((edge) => edge.sourceColumn),
          isNot(contains('entry')),
        );
      });

      test('achievement map zero is a map while minus one is unrestricted', () {
        List<String> map(int id) =>
            targets('foxy.dbc_achievement', 'Instance_ID', {'Instance_ID': id});

        expect(map(-1), isEmpty);
        expect(map(0), ['foxy.dbc_map.ID']);
        expect(map(530), ['foxy.dbc_map.ID']);
      });
    });

    test('indexes static, conditional, and supplemental item references', () {
      final groups = graph.incomingBySourceTable(
        'item_template',
        targetColumn: 'entry',
      );
      final sourceTables = groups.map((group) => group.sourceTable).toSet();

      expect(sourceTables, contains('achievement_reward'));
      expect(sourceTables, contains('creature_equip_template'));
      expect(sourceTables, contains('npc_vendor'));
      expect(sourceTables, contains('quest_template'));
      expect(sourceTables, contains('creature_loot_template'));
      expect(sourceTables, contains('disables'));
      expect(sourceTables, contains('conditions'));
      expect(sourceTables, contains('smart_scripts'));
      expect(sourceTables, contains('foxy.dbc_currency_types'));
      expect(sourceTables, contains('foxy.dbc_item_set'));
      expect(sourceTables, contains('foxy.dbc_spell'));

      // Multi-column references from the same table merge cleanly into one group.
      final equipGroup = groups.singleWhere(
        (group) => group.sourceTable == 'creature_equip_template',
      );
      expect(equipGroup.sourceColumns, ['ItemID1', 'ItemID2', 'ItemID3']);

      final questGroup = groups.singleWhere(
        (group) => group.sourceTable == 'quest_template',
      );
      expect(
        questGroup.sourceColumns,
        containsAll([
          'StartItem',
          'RewardItem1',
          'RewardChoiceItemID1',
          'ItemDrop1',
          'RequiredItemId1',
        ]),
      );

      // World tables appear before DBC tables.
      final firstDbcIndex = groups.indexWhere((group) => group.isDbcTable);
      expect(firstDbcIndex, greaterThan(0));
      expect(
        groups.sublist(firstDbcIndex).every((group) => group.isDbcTable),
        isTrue,
      );
    });

    test('movement overrides reference spawn GUIDs', () {
      final edge = graph
          .incomingEdges('creature', targetColumn: 'guid')
          .singleWhere(
            (edge) => edge.sourceTable == 'creature_movement_override',
          );
      expect(edge.sourceColumn, 'SpawnId');
    });

    test('pool and event GUIDs reference the correct spawn type', () {
      for (final (source, target) in const [
        ('pool_creature', 'creature'),
        ('pool_gameobject', 'gameobject'),
        ('game_event_creature', 'creature'),
        ('game_event_gameobject', 'gameobject'),
        ('game_event_npc_vendor', 'creature'),
      ]) {
        final edge = graph
            .outgoingEdges(source)
            .singleWhere((edge) => edge.sourceColumn == 'guid');
        expect(
          (edge.targetTable, edge.targetColumn),
          (target, 'guid'),
          reason: source,
        );
        expect(edge.matchMode, ReferenceMatchMode.exact);
      }
    });

    test('SmartAI owners distinguish same-number spawns and templates', () {
      final owners = graph
          .outgoingEdges('smart_scripts')
          .where((edge) => edge.sourceColumn == 'entryorguid');

      for (final (type, table) in const [(0, 'creature'), (1, 'gameobject')]) {
        ReferenceEdge owner(int key) {
          final row = {'source_type': type, 'entryorguid': key};
          return owners.singleWhere(
            (edge) =>
                edge.conditions.every((condition) => condition.matches(row)),
          );
        }

        final spawn = owner(-8101);
        expect((spawn.targetTable, spawn.targetColumn), (table, 'guid'));
        expect(spawn.matchMode, ReferenceMatchMode.negated);
        final template = owner(8101);
        expect(template.targetTable, '${table}_template');
        expect(template.matchMode, ReferenceMatchMode.exact);
      }
    });

    test('only previous quest IDs are looked up by absolute value', () {
      final graph = ReferenceGraph.fromSemantics(GameDataFieldSemantics.values);
      final toQuest = graph.incomingEdges('quest_template', targetColumn: 'ID');
      expect({
        for (final edge in toQuest)
          if (edge.sourceTable == 'quest_template_addon')
            edge.sourceColumn: edge.matchMode,
      }, containsPair('NextQuestID', ReferenceMatchMode.exact));
    });

    test('marks signed game_event foreign keys with signed match mode', () {
      final edges = graph.incomingEdges(
        'game_event',
        targetColumn: 'eventEntry',
      );
      final eventCreature = edges.singleWhere(
        (edge) =>
            edge.sourceTable == 'game_event_creature' &&
            edge.sourceColumn == 'eventEntry',
      );
      final eventGameObject = edges.singleWhere(
        (edge) =>
            edge.sourceTable == 'game_event_gameobject' &&
            edge.sourceColumn == 'eventEntry',
      );

      expect(eventCreature.matchMode, ReferenceMatchMode.signed);
      expect(eventGameObject.matchMode, ReferenceMatchMode.signed);
    });

    test('includes signed spell and subgroup supplemental edges', () {
      final spellEdges = graph.incomingEdges('dbc_spell', targetColumn: 'ID');
      expect(
        spellEdges.any(
          (edge) =>
              edge.sourceTable == 'spell_group' &&
              edge.sourceColumn == 'spell_id' &&
              edge.isConditional,
        ),
        isTrue,
      );
      expect(
        spellEdges.any(
          (edge) =>
              edge.sourceTable == 'spell_linked_spell' &&
              edge.sourceColumn == 'spell_trigger' &&
              edge.matchMode == ReferenceMatchMode.signed,
        ),
        isTrue,
      );
      expect(
        spellEdges.any(
          (edge) =>
              edge.sourceTable == 'spell_proc' &&
              edge.sourceColumn == 'SpellId' &&
              edge.matchMode == ReferenceMatchMode.signed,
        ),
        isTrue,
      );
      expect(
        spellEdges.any(
          (edge) =>
              edge.sourceTable == 'spell_bonus_data' &&
              edge.sourceColumn == 'entry',
        ),
        isTrue,
      );

      final groupEdges = graph.incomingEdges('spell_group', targetColumn: 'id');
      expect(graph.incomingEdges('spell_group_stack_rules'), isEmpty);
      expect(
        groupEdges.map((e) => (e.sourceTable, e.sourceColumn)),
        unorderedEquals([
          ('spell_group', 'spell_id'),
          ('spell_group_stack_rules', 'group_id'),
        ]),
      );
      final subgroupEdge = groupEdges.singleWhere(
        (edge) =>
            edge.sourceTable == 'spell_group' &&
            edge.sourceColumn == 'spell_id',
      );
      expect(subgroupEdge.matchMode, ReferenceMatchMode.negated);
      expect(subgroupEdge.isConditional, isTrue);
    });

    test('includes smart_scripts and conditions host references', () {
      final creatureEdges = graph.incomingEdges(
        'creature_template',
        targetColumn: 'entry',
      );
      expect(
        creatureEdges.any(
          (edge) =>
              edge.sourceTable == 'smart_scripts' &&
              edge.sourceColumn == 'entryorguid' &&
              edge.isConditional,
        ),
        isTrue,
      );
      expect(
        creatureEdges.any(
          (edge) =>
              edge.sourceTable == 'conditions' &&
              edge.sourceColumn == 'SourceGroup' &&
              edge.isConditional,
        ),
        isTrue,
      );
      expect(
        creatureEdges.any(
          (edge) =>
              edge.sourceTable == 'quest_template' &&
              edge.sourceColumn == 'RequiredNpcOrGo1' &&
              edge.isConditional,
        ),
        isTrue,
      );
    });

    test('includes item, quest, and spell DBC reference edges', () {
      final spellEdges = graph.incomingEdges('dbc_spell', targetColumn: 'ID');
      expect(
        spellEdges.any(
          (edge) =>
              edge.sourceTable == 'item_template' &&
              edge.sourceColumn == 'spellid_1',
        ),
        isTrue,
      );
      expect(
        spellEdges.any(
          (edge) =>
              edge.sourceTable == 'item_template' &&
              edge.sourceColumn == 'requiredspell',
        ),
        isTrue,
      );
      expect(
        spellEdges.any(
          (edge) =>
              edge.sourceTable == 'quest_template' &&
              edge.sourceColumn == 'RewardSpell',
        ),
        isTrue,
      );

      expect(
        graph
            .incomingEdges('dbc_item_display_info', targetColumn: 'ID')
            .any(
              (edge) =>
                  edge.sourceTable == 'item_template' &&
                  edge.sourceColumn == 'displayid',
            ),
        isTrue,
      );
      expect(
        graph
            .incomingEdges('dbc_spell_icon', targetColumn: 'ID')
            .where((edge) => edge.sourceTable == 'foxy.dbc_spell')
            .map((edge) => edge.sourceColumn),
        containsAll(['SpellIconID', 'ActiveIconID']),
      );
      expect(
        graph
            .incomingEdges('dbc_spell_cast_times', targetColumn: 'ID')
            .any((edge) => edge.sourceTable == 'foxy.dbc_spell'),
        isTrue,
      );
      expect(
        graph
            .incomingEdges('dbc_spell_duration', targetColumn: 'ID')
            .any((edge) => edge.sourceTable == 'foxy.dbc_spell'),
        isTrue,
      );
      expect(
        graph
            .incomingEdges('dbc_spell_range', targetColumn: 'ID')
            .any((edge) => edge.sourceTable == 'foxy.dbc_spell'),
        isTrue,
      );
      expect(
        graph
            .incomingEdges('dbc_quest_sort', targetColumn: 'ID')
            .any(
              (edge) =>
                  edge.sourceTable == 'quest_template' &&
                  edge.sourceColumn == 'QuestSortID' &&
                  edge.matchMode == ReferenceMatchMode.negated,
            ),
        isTrue,
      );
      expect(
        graph
            .incomingEdges('quest_template', targetColumn: 'ID')
            .any(
              (edge) =>
                  edge.sourceTable == 'quest_template_addon' &&
                  edge.sourceColumn == 'PrevQuestID' &&
                  edge.matchMode == ReferenceMatchMode.signed,
            ),
        isTrue,
      );
    });
  });
}
