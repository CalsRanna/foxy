import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/foxy_feature_catalog.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/app/catalog/setting_section.dart';
import 'package:foxy/app/di/shared_di.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_text_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/npc_vendor_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/waypoint_data_point_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_option_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_enchantment_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/creature_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/disenchant_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/fishing_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/game_object_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/mail_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/pickpocketing_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/reference_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/skinning_loot_template_entity.dart';
import 'package:foxy/feature/game_data/rule/entity/condition_entity.dart';
import 'package:foxy/feature/game_data/rule/entity/disable_entity.dart';
import 'package:foxy/feature/game_data/rule/entity/smart_script_entity.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_entity.dart';
import 'package:get_it/get_it.dart';

void main() {
  const resolver = RouteResolver();

  group('RouteResolver feature catalog coverage', () {
    test(
      'resolves menu and detail support for every catalog primary table',
      () {
        for (final entry in FoxyFeatureCatalog.modules.entries) {
          final menuName = entry.key;
          final module = entry.value;
          final expectedMenu = RouterMenu.values.byName(menuName);

          expect(
            resolver.resolveMenu(module.primaryTable),
            expectedMenu,
            reason: '${module.primaryTable} must resolve to $expectedMenu',
          );
          expect(
            resolver.resolveMenu(menuName),
            expectedMenu,
            reason: 'menu name $menuName must resolve to $expectedMenu',
          );
          expect(
            resolver.supportsDetailRoute(module.primaryTable),
            isTrue,
            reason: '${module.primaryTable} must support detail routing',
          );
          expect(
            resolver.routeKeyColumns(module.primaryTable),
            isNotEmpty,
            reason: '${module.primaryTable} must declare route key columns',
          );

          if (module.localeTable case final localeTable?) {
            expect(
              resolver.resolveMenu(localeTable),
              expectedMenu,
              reason: 'locale table $localeTable must resolve to $expectedMenu',
            );
            expect(
              resolver.supportsDetailRoute(localeTable),
              isTrue,
              reason: 'locale table $localeTable must support detail fallback',
            );
          }

          for (final tab in module.tabs) {
            if (tab.table case final tabTable?) {
              expect(
                resolver.resolveMenu(tabTable),
                isNotNull,
                reason: 'tab table $tabTable under $menuName must have a menu',
              );
            }
            if (tab.localeTable case final tabLocale?) {
              expect(
                resolver.resolveMenu(tabLocale),
                isNotNull,
                reason:
                    'tab locale $tabLocale under $menuName must have a menu',
              );
            }
          }
        }
      },
    );
  });

  group('RouteResolver single-key resolution', () {
    test(
      'resolves single-key tables by id and map with case insensitivity',
      () {
        final item = resolver.resolveById('item_template', 19019);
        expect(item, isNotNull);
        expect(item!.menu, RouterMenu.itemTemplate);
        expect(item.tableLabel, '物品模板');
        expect(item.isDetailRoute, isTrue);
        expect(item.isParentFallback, isFalse);
        expect(item.route, ItemTemplateDetailRoute(itemTemplateKey: 19019));

        final spell = resolver.resolveDetail('DBC_SPELL', {'id': '116'});
        expect(spell, isNotNull);
        expect(spell!.menu, RouterMenu.spell);
        expect(spell.table, 'foxy.dbc_spell');
        expect(spell.tableLabel, '法术');
        expect(spell.route, SpellDetailRoute(spellKey: 116));

        final gameEvent = resolver.resolveDetail('game_event', {
          'evententry': 2,
        });
        expect(gameEvent, isNotNull);
        expect(gameEvent!.menu, RouterMenu.gameEvent);
        expect(gameEvent.route, GameEventDetailRoute(gameEventKey: 2));

        final spellGroup = resolver.resolveById(
          'spell_group_stack_rules',
          1001,
        );
        expect(spellGroup, isNotNull);
        expect(spellGroup!.menu, RouterMenu.spellGroup);
        expect(spellGroup.route, SpellGroupDetailRoute(spellGroupKey: 1001));
      },
    );

    test(
      'returns null when required single-key column is missing or invalid',
      () {
        expect(resolver.resolveDetail('item_template', const {}), isNull);
        expect(
          resolver.resolveDetail('item_template', const {'entry': 'abc'}),
          isNull,
        );
        expect(resolver.resolveById('non_existent_table', 1), isNull);
      },
    );
  });

  group('RouteResolver composite-key resolution', () {
    test('resolves every composite-key standalone table', () {
      final cases = <(String, Map<String, Object?>, RouterMenu, Object)>[
        (
          'conditions',
          {
            'SourceTypeOrReferenceId': 17,
            'SourceGroup': 0,
            'SourceEntry': 116,
            'SourceId': 0,
            'ElseGroup': 0,
            'ConditionTypeOrReference': 1,
            'ConditionTarget': 0,
            'ConditionValue1': 10,
            'ConditionValue2': 0,
            'ConditionValue3': 0,
          },
          RouterMenu.condition,
          ConditionDetailRoute(
            conditionKey: const ConditionKey(
              sourceTypeOrReferenceId: 17,
              sourceGroup: 0,
              sourceEntry: 116,
              sourceId: 0,
              elseGroup: 0,
              conditionTypeOrReference: 1,
              conditionTarget: 0,
              conditionValue1: 10,
              conditionValue2: 0,
              conditionValue3: 0,
            ),
          ),
        ),
        (
          'creature_loot_template',
          {'Entry': 100, 'Item': 200, 'Reference': 0, 'GroupId': 1},
          RouterMenu.creatureLootTemplate,
          CreatureLootTemplateDetailRoute(
            creatureLootTemplateKey: const CreatureLootTemplateKey(
              entry: 100,
              item: 200,
              reference: 0,
              groupId: 1,
            ),
          ),
        ),
        (
          'creature_text',
          {'CreatureID': 50, 'GroupID': 1, 'ID': 2},
          RouterMenu.creatureText,
          CreatureTextDetailRoute(
            creatureTextKey: const CreatureTextKey(
              creatureId: 50,
              groupId: 1,
              id: 2,
            ),
          ),
        ),
        (
          'disables',
          {'sourceType': 0, 'entry': 116},
          RouterMenu.disable,
          DisableDetailRoute(
            disableKey: const DisableKey(sourceType: 0, entry: 116),
          ),
        ),
        (
          'disenchant_loot_template',
          {'Entry': 1, 'Item': 2},
          RouterMenu.disenchantLootTemplate,
          DisenchantLootTemplateDetailRoute(
            disenchantLootTemplateKey: const DisenchantLootTemplateKey(
              entry: 1,
              item: 2,
            ),
          ),
        ),
        (
          'fishing_loot_template',
          {'Entry': 12, 'Item': 6291},
          RouterMenu.fishingLootTemplate,
          FishingLootTemplateDetailRoute(
            fishingLootTemplateKey: const FishingLootTemplateKey(
              entry: 12,
              item: 6291,
            ),
          ),
        ),
        (
          'gameobject_loot_template',
          {'Entry': 5, 'Item': 6},
          RouterMenu.gameObjectLootTemplate,
          GameObjectLootTemplateDetailRoute(
            gameObjectLootTemplateKey: const GameObjectLootTemplateKey(
              entry: 5,
              item: 6,
            ),
          ),
        ),
        (
          'gossip_menu',
          {'MenuID': 21, 'TextID': 31},
          RouterMenu.gossipMenu,
          GossipMenuDetailRoute(
            gossipMenuKey: const GossipMenuKey(menuId: 21, textId: 31),
          ),
        ),
        (
          'gossip_menu_option',
          {'MenuID': 21, 'OptionID': 3},
          RouterMenu.gossipMenuOption,
          GossipMenuOptionDetailRoute(
            gossipMenuOptionKey: const GossipMenuOptionKey(
              menuId: 21,
              optionId: 3,
            ),
          ),
        ),
        (
          'item_enchantment_template',
          {'entry': 7, 'ench': 8},
          RouterMenu.itemEnchantmentTemplate,
          ItemEnchantmentTemplateDetailRoute(
            itemEnchantmentTemplateKey: const ItemEnchantmentTemplateKey(
              entry: 7,
              ench: 8,
            ),
          ),
        ),
        (
          'mail_loot_template',
          {'Entry': 9, 'Item': 10},
          RouterMenu.mailLootTemplate,
          MailLootTemplateDetailRoute(
            mailLootTemplateKey: const MailLootTemplateKey(entry: 9, item: 10),
          ),
        ),
        (
          'npc_vendor',
          {'entry': 11, 'item': 12, 'ExtendedCost': 13},
          RouterMenu.npcVendor,
          NpcVendorDetailRoute(
            npcVendorKey: const NpcVendorKey(
              entry: 11,
              item: 12,
              extendedCost: 13,
            ),
          ),
        ),
        (
          'pickpocketing_loot_template',
          {'Entry': 14, 'Item': 15},
          RouterMenu.pickpocketingLootTemplate,
          PickpocketingLootTemplateDetailRoute(
            pickpocketingLootTemplateKey: const PickpocketingLootTemplateKey(
              entry: 14,
              item: 15,
            ),
          ),
        ),
        (
          'playercreateinfo',
          {'race': 1, 'class': 2},
          RouterMenu.playerCreateInfo,
          PlayerCreateInfoDetailRoute(
            playerCreateInfoKey: const PlayerCreateInfoKey(race: 1, class_: 2),
          ),
        ),
        (
          'reference_loot_template',
          {'Entry': 16, 'Item': 17},
          RouterMenu.referenceLootTemplate,
          ReferenceLootTemplateDetailRoute(
            referenceLootTemplateKey: const ReferenceLootTemplateKey(
              entry: 16,
              item: 17,
            ),
          ),
        ),
        (
          'skinning_loot_template',
          {'Entry': 18, 'Item': 19},
          RouterMenu.skinningLootTemplate,
          SkinningLootTemplateDetailRoute(
            skinningLootTemplateKey: const SkinningLootTemplateKey(
              entry: 18,
              item: 19,
            ),
          ),
        ),
        (
          'smart_scripts',
          {'entryorguid': 1000, 'source_type': 0, 'id': 1, 'link': 2},
          RouterMenu.smartScript,
          SmartScriptDetailRoute(
            scriptKey: const SmartScriptKey(
              entryOrGuid: 1000,
              sourceType: 0,
              id: 1,
              link: 2,
            ),
          ),
        ),
        (
          'waypoint_data',
          {'id': 42, 'point': 3},
          RouterMenu.waypointData,
          WaypointDataDetailRoute(
            waypointDataPointKey: const WaypointDataPointKey(id: 42, point: 3),
          ),
        ),
      ];

      for (final (table, keys, expectedMenu, expectedRoute) in cases) {
        final resolved = resolver.resolveDetail(table, keys);
        expect(resolved, isNotNull, reason: '$table must resolve');
        expect(resolved!.menu, expectedMenu);
        expect(resolved.route, expectedRoute);
        expect(resolved.isParentFallback, isFalse);

        // Single-id resolution must not guess composite primary keys.
        expect(resolver.resolveById(table, 1), isNull);

        // Missing any key column returns null.
        final incomplete = Map<String, Object?>.of(keys)
          ..remove(keys.keys.last);
        expect(resolver.resolveDetail(table, incomplete), isNull);
      }
    });
  });

  group('RouteResolver parent & locale fallbacks', () {
    test('falls back from sub-tables to owning parent detail pages', () {
      final creatureSpell = resolver.resolveDetail('creature_template_spell', {
        'CreatureID': 1234,
      });
      expect(creatureSpell, isNotNull);
      expect(creatureSpell!.menu, RouterMenu.creatureTemplate);
      expect(
        creatureSpell.route,
        CreatureTemplateDetailRoute(creatureTemplateKey: 1234),
      );
      expect(creatureSpell.isParentFallback, isTrue);
      expect(creatureSpell.tableLabel, '生物法术');

      // Signed foreign key absolute value handling.
      final eventCreature = resolver.resolveDetail('game_event_creature', {
        'eventEntry': -12,
        'guid': 999,
      });
      expect(eventCreature, isNotNull);
      expect(eventCreature!.menu, RouterMenu.gameEvent);
      expect(eventCreature.route, GameEventDetailRoute(gameEventKey: 12));
      expect(eventCreature.isParentFallback, isTrue);

      final spellProc = resolver.resolveDetail('spell_proc', {'SpellId': -116});
      expect(spellProc, isNotNull);
      expect(spellProc!.menu, RouterMenu.spell);
      expect(spellProc.route, SpellDetailRoute(spellKey: 116));
      expect(spellProc.isParentFallback, isTrue);

      // Secondary parent fallback when primary column is absent.
      final questStarter = resolver.resolveDetail('creature_queststarter', {
        'quest': 555,
      });
      expect(questStarter, isNotNull);
      expect(questStarter!.menu, RouterMenu.questTemplate);
      expect(
        questStarter.route,
        QuestTemplateDetailRoute(questTemplateKey: 555),
      );
      expect(questStarter.isParentFallback, isTrue);

      // Composite parent fallback for playercreateinfo sub-tables.
      final startItem = resolver.resolveDetail('playercreateinfo_item', {
        'race': 2,
        'class': 1,
        'itemid': 6948,
      });
      expect(startItem, isNotNull);
      expect(startItem!.menu, RouterMenu.playerCreateInfo);
      expect(
        startItem.route,
        PlayerCreateInfoDetailRoute(
          playerCreateInfoKey: const PlayerCreateInfoKey(race: 2, class_: 1),
        ),
      );
      expect(startItem.isParentFallback, isTrue);
    });

    test('resolves locale tables to their base entity detail pages', () {
      final itemLocale = resolver.resolveDetail('item_template_locale', {
        'ID': 19019,
        'locale': 'zhCN',
      });
      expect(itemLocale, isNotNull);
      expect(itemLocale!.menu, RouterMenu.itemTemplate);
      expect(itemLocale.route, ItemTemplateDetailRoute(itemTemplateKey: 19019));
      expect(itemLocale.isParentFallback, isTrue);
      expect(itemLocale.tableLabel, '物品模板本地化');

      final creatureLocale = resolver.resolveDetail(
        'creature_template_locale',
        {'entry': 42, 'locale': 'zhCN'},
      );
      expect(creatureLocale, isNotNull);
      expect(creatureLocale!.menu, RouterMenu.creatureTemplate);
      expect(
        creatureLocale.route,
        CreatureTemplateDetailRoute(creatureTemplateKey: 42),
      );
      expect(creatureLocale.isParentFallback, isTrue);
    });

    test('resolves module list routes by table name or menu name', () {
      final byTable = resolver.resolveList('creature_template');
      expect(byTable, isNotNull);
      expect(byTable!.menu, RouterMenu.creatureTemplate);
      expect(byTable.route, const CreatureTemplateListRoute());
      expect(byTable.isDetailRoute, isFalse);

      final byMenu = resolver.resolveList('spell');
      expect(byMenu, isNotNull);
      expect(byMenu!.menu, RouterMenu.spell);
      expect(byMenu.route, const SpellListRoute());
      expect(byMenu.isDetailRoute, isFalse);

      expect(resolver.resolveList('unknown_module'), isNull);
    });

    test('resolves detail route names to targets and parses primary IDs', () {
      final itemTarget = resolver.targetForRouteName('ItemTemplateDetailRoute');
      expect(itemTarget, isNotNull);
      expect(itemTarget!.table, 'item_template');
      expect(itemTarget.keyColumns, ['entry']);

      final gossipTarget = resolver.targetForRouteName('GossipMenuDetailRoute');
      expect(gossipTarget, isNotNull);
      expect(gossipTarget!.table, 'gossip_menu');
      expect(gossipTarget.keyColumns, ['MenuID', 'TextID']);

      expect(resolver.targetForRouteName('UnknownDetailRoute'), isNull);

      expect(resolver.parsePrimaryId('#19019'), 19019);
      expect(resolver.parsePrimaryId('#21:31'), 21);
      expect(resolver.parsePrimaryId('  #42:1:0  '), 42);
      expect(resolver.parsePrimaryId(null), isNull);
      expect(resolver.parsePrimaryId('invalid'), isNull);
    });

    test('SharedDi registers ReferenceGraph and RouteResolver', () {
      final getIt = GetIt.asNewInstance();
      SharedDi.register(getIt);

      final registeredResolver = getIt.get<RouteResolver>();
      final registeredGraph = getIt.get<ReferenceGraph>();

      expect(registeredResolver.supportsDetailRoute('item_template'), isTrue);
      expect(registeredGraph.hasIncomingReferences('item_template'), isTrue);
    });
  });

  group('RouteResolver foxy:// link resolution & record key extraction', () {
    test('resolves single-key, composite-key, list, and settings links', () {
      final item = resolver.resolveLink('foxy://item_template/19019');
      expect(item, isNotNull);
      expect(item!.isDetailRoute, isTrue);
      expect(item.menu, RouterMenu.itemTemplate);
      expect(item.route, ItemTemplateDetailRoute(itemTemplateKey: 19019));

      final spell = resolver.resolveLink('foxy://foxy.dbc_spell/116');
      expect(spell, isNotNull);
      expect(spell!.isDetailRoute, isTrue);
      expect(spell.menu, RouterMenu.spell);
      expect(spell.route, SpellDetailRoute(spellKey: 116));

      final shortDbcSpell = resolver.resolveLink('foxy://dbc_spell/#116');
      expect(shortDbcSpell?.route, SpellDetailRoute(spellKey: 116));

      final wrappedEntity = resolver.resolveLink(
        'foxy://entity/creature_template/10184',
      );
      expect(wrappedEntity, isNotNull);
      expect(wrappedEntity!.isDetailRoute, isTrue);
      expect(
        wrappedEntity.route,
        CreatureTemplateDetailRoute(creatureTemplateKey: 10184),
      );

      final smartScript = resolver.resolveLink(
        'foxy://smart_scripts?entryorguid=-10184&source_type=0&id=1&link=0',
      );
      expect(smartScript, isNotNull);
      expect(smartScript!.isDetailRoute, isTrue);
      expect(smartScript.menu, RouterMenu.smartScript);
      expect(
        smartScript.route,
        SmartScriptDetailRoute(
          scriptKey: const SmartScriptKey(
            entryOrGuid: -10184,
            sourceType: 0,
            id: 1,
            link: 0,
          ),
        ),
      );

      final colonGossip = resolver.resolveLink('foxy://gossip_menu/21:31');
      expect(colonGossip, isNotNull);
      expect(colonGossip!.isDetailRoute, isTrue);
      expect(
        colonGossip.route,
        GossipMenuDetailRoute(
          gossipMenuKey: const GossipMenuKey(menuId: 21, textId: 31),
        ),
      );

      final listByTable = resolver.resolveLink('foxy://item_template');
      expect(listByTable, isNotNull);
      expect(listByTable!.isDetailRoute, isFalse);
      expect(listByTable.menu, RouterMenu.itemTemplate);

      final listByMenu = resolver.resolveLink('foxy://menu/spell');
      expect(listByMenu, isNotNull);
      expect(listByMenu!.isDetailRoute, isFalse);
      expect(listByMenu.menu, RouterMenu.spell);

      final settingRoot = resolver.resolveLink('foxy://setting');
      expect(settingRoot, isNotNull);
      expect(settingRoot!.isDetailRoute, isFalse);
      expect(settingRoot.menu, RouterMenu.setting);

      final settingData = resolver.resolveLink('foxy://setting/data');
      expect(settingData, isNotNull);
      expect(settingData!.isDetailRoute, isFalse);
      expect(settingData.menu, RouterMenu.setting);
      expect(
        settingData.route,
        SettingRoute(initialSection: SettingSection.data),
      );

      expect(resolver.resolveLink('https://example.com/item/1'), isNull);
      expect(resolver.resolveLink('foxy://unknown_table/1'), isNull);
      expect(resolver.resolveLink('foxy://setting/nonexistent'), isNull);
    });

    test('extracts single and composite primary keys for detail routes', () {
      expect(
        resolver.extractRecordKeys(
          ItemTemplateDetailRoute.name,
          recordKey: '#19019',
        ),
        {'entry': 19019},
      );

      expect(
        resolver.extractRecordKeys(
          GossipMenuDetailRoute.name,
          recordKey: '#21:31',
        ),
        {'MenuID': 21, 'TextID': 31},
      );

      expect(
        resolver.extractRecordKeys(
          SmartScriptDetailRoute.name,
          routeArgs: const SmartScriptDetailRouteArgs(
            scriptKey: SmartScriptKey(
              entryOrGuid: -10184,
              sourceType: 0,
              id: 2,
              link: 1,
            ),
          ),
          recordKey: '#-10184:2',
        ),
        {'entryorguid': -10184, 'source_type': 0, 'id': 2, 'link': 1},
      );

      expect(
        resolver.extractRecordKeys(
          ConditionDetailRoute.name,
          routeArgs: const ConditionDetailRouteArgs(
            conditionKey: ConditionKey(
              sourceTypeOrReferenceId: 17,
              sourceGroup: 0,
              sourceEntry: 116,
              sourceId: 0,
              elseGroup: 0,
              conditionTypeOrReference: 1,
              conditionTarget: 0,
              conditionValue1: 10,
              conditionValue2: 0,
              conditionValue3: 0,
            ),
          ),
          recordKey: '#17:116',
        ),
        {
          'SourceTypeOrReferenceId': 17,
          'SourceGroup': 0,
          'SourceEntry': 116,
          'SourceId': 0,
          'ElseGroup': 0,
          'ConditionTypeOrReference': 1,
          'ConditionTarget': 0,
          'ConditionValue1': 10,
          'ConditionValue2': 0,
          'ConditionValue3': 0,
        },
      );
    });
  });
}
