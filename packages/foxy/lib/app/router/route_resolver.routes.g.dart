// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// Generator: Instance of 'FoxyRouteRegistryGenerator'
// **************************************************************************

// ignore_for_file: type=lint

import 'package:auto_route/auto_route.dart';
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

/// Generated composite-key route registration.
final class GeneratedCompositeKeyRouteSpec {
  final RouterMenu menu;
  final List<String> keyColumns;
  final PageRouteInfo? Function(Map<String, int> values) buildRoute;

  const GeneratedCompositeKeyRouteSpec({
    required this.menu,
    required this.keyColumns,
    required this.buildRoute,
  });
}

/// Generated composite parent-fallback registration.
final class GeneratedCompositeParentFallbackSpec {
  final String parentTable;
  final RouterMenu menu;
  final List<String> keyColumns;

  const GeneratedCompositeParentFallbackSpec({
    required this.parentTable,
    required this.menu,
    required this.keyColumns,
  });
}

/// Generated detail-route to physical-table target metadata.
final class GeneratedRouteTarget {
  final String table;
  final List<String> keyColumns;

  const GeneratedRouteTarget({required this.table, required this.keyColumns});

  Map<String, int> keyValues(Object persistedKey) =>
      switch ((table, persistedKey)) {
        (_, int id) when keyColumns.length == 1 => {keyColumns.single: id},
        ('conditions', ConditionKey key) => {
          'SourceTypeOrReferenceId': key.sourceTypeOrReferenceId,
          'SourceGroup': key.sourceGroup,
          'SourceEntry': key.sourceEntry,
          'SourceId': key.sourceId,
          'ElseGroup': key.elseGroup,
          'ConditionTypeOrReference': key.conditionTypeOrReference,
          'ConditionTarget': key.conditionTarget,
          'ConditionValue1': key.conditionValue1,
          'ConditionValue2': key.conditionValue2,
          'ConditionValue3': key.conditionValue3,
        },
        ('creature_loot_template', CreatureLootTemplateKey key) => {
          'Entry': key.entry,
          'Item': key.item,
          'Reference': key.reference,
          'GroupId': key.groupId,
        },
        ('creature_text', CreatureTextKey key) => {
          'CreatureID': key.creatureId,
          'GroupID': key.groupId,
          'ID': key.id,
        },
        ('disables', DisableKey key) => {
          'sourceType': key.sourceType,
          'entry': key.entry,
        },
        ('disenchant_loot_template', DisenchantLootTemplateKey key) => {
          'Entry': key.entry,
          'Item': key.item,
        },
        ('fishing_loot_template', FishingLootTemplateKey key) => {
          'Entry': key.entry,
          'Item': key.item,
        },
        ('gameobject_loot_template', GameObjectLootTemplateKey key) => {
          'Entry': key.entry,
          'Item': key.item,
        },
        ('gossip_menu', GossipMenuKey key) => {
          'MenuID': key.menuId,
          'TextID': key.textId,
        },
        ('gossip_menu_option', GossipMenuOptionKey key) => {
          'MenuID': key.menuId,
          'OptionID': key.optionId,
        },
        ('item_enchantment_template', ItemEnchantmentTemplateKey key) => {
          'entry': key.entry,
          'ench': key.ench,
        },
        ('mail_loot_template', MailLootTemplateKey key) => {
          'Entry': key.entry,
          'Item': key.item,
        },
        ('npc_vendor', NpcVendorKey key) => {
          'entry': key.entry,
          'item': key.item,
          'ExtendedCost': key.extendedCost,
        },
        ('pickpocketing_loot_template', PickpocketingLootTemplateKey key) => {
          'Entry': key.entry,
          'Item': key.item,
        },
        ('playercreateinfo', PlayerCreateInfoKey key) => {
          'race': key.race,
          'class': key.class_,
        },
        ('reference_loot_template', ReferenceLootTemplateKey key) => {
          'Entry': key.entry,
          'Item': key.item,
        },
        ('skinning_loot_template', SkinningLootTemplateKey key) => {
          'Entry': key.entry,
          'Item': key.item,
        },
        ('smart_scripts', SmartScriptKey key) => {
          'entryorguid': key.entryOrGuid,
          'source_type': key.sourceType,
          'id': key.id,
          'link': key.link,
        },
        ('waypoint_data', WaypointDataPointKey key) => {
          'id': key.id,
          'point': key.point,
        },
        _ => const {},
      };
}

/// Generated single-key route registration.
final class GeneratedSingleKeyRouteSpec {
  final RouterMenu menu;
  final String keyColumn;
  final PageRouteInfo Function(int id) buildRoute;

  const GeneratedSingleKeyRouteSpec({
    required this.menu,
    required this.keyColumn,
    required this.buildRoute,
  });
}

/// Generated single-column parent-fallback registration.
final class GeneratedSingleParentFallbackSpec {
  final String parentTable;
  final String parentColumn;
  final bool signedParent;

  const GeneratedSingleParentFallbackSpec({
    required this.parentTable,
    required this.parentColumn,
    this.signedParent = false,
  });
}

/// Auto-generated SSOT route registry consumed by
/// `RouteResolver`.
abstract final class RouteRegistry {
  static final compositeKeySpecs = <String, GeneratedCompositeKeyRouteSpec>{
    'conditions': GeneratedCompositeKeyRouteSpec(
      menu: RouterMenu.condition,
      keyColumns: const [
        'SourceTypeOrReferenceId',
        'SourceGroup',
        'SourceEntry',
        'SourceId',
        'ElseGroup',
        'ConditionTypeOrReference',
        'ConditionTarget',
        'ConditionValue1',
        'ConditionValue2',
        'ConditionValue3',
      ],
      buildRoute: (values) {
        final sourceTypeOrReferenceId = values['sourcetypeorreferenceid'];
        final sourceGroup = values['sourcegroup'];
        final sourceEntry = values['sourceentry'];
        final sourceId = values['sourceid'];
        final elseGroup = values['elsegroup'];
        final conditionTypeOrReference = values['conditiontypeorreference'];
        final conditionTarget = values['conditiontarget'];
        final conditionValue1 = values['conditionvalue1'];
        final conditionValue2 = values['conditionvalue2'];
        final conditionValue3 = values['conditionvalue3'];
        if (sourceTypeOrReferenceId == null ||
            sourceGroup == null ||
            sourceEntry == null ||
            sourceId == null ||
            elseGroup == null ||
            conditionTypeOrReference == null ||
            conditionTarget == null ||
            conditionValue1 == null ||
            conditionValue2 == null ||
            conditionValue3 == null) {
          return null;
        }
        return ConditionDetailRoute(
          conditionKey: ConditionKey(
            sourceTypeOrReferenceId: sourceTypeOrReferenceId,
            sourceGroup: sourceGroup,
            sourceEntry: sourceEntry,
            sourceId: sourceId,
            elseGroup: elseGroup,
            conditionTypeOrReference: conditionTypeOrReference,
            conditionTarget: conditionTarget,
            conditionValue1: conditionValue1,
            conditionValue2: conditionValue2,
            conditionValue3: conditionValue3,
          ),
        );
      },
    ),
    'creature_loot_template': GeneratedCompositeKeyRouteSpec(
      menu: RouterMenu.creatureLootTemplate,
      keyColumns: const ['Entry', 'Item', 'Reference', 'GroupId'],
      buildRoute: (values) {
        final entry = values['entry'];
        final item = values['item'];
        final reference = values['reference'];
        final groupId = values['groupid'];
        if (entry == null ||
            item == null ||
            reference == null ||
            groupId == null) {
          return null;
        }
        return CreatureLootTemplateDetailRoute(
          creatureLootTemplateKey: CreatureLootTemplateKey(
            entry: entry,
            item: item,
            reference: reference,
            groupId: groupId,
          ),
        );
      },
    ),
    'creature_text': GeneratedCompositeKeyRouteSpec(
      menu: RouterMenu.creatureText,
      keyColumns: const ['CreatureID', 'GroupID', 'ID'],
      buildRoute: (values) {
        final creatureId = values['creatureid'];
        final groupId = values['groupid'];
        final id = values['id'];
        if (creatureId == null || groupId == null || id == null) {
          return null;
        }
        return CreatureTextDetailRoute(
          creatureTextKey: CreatureTextKey(
            creatureId: creatureId,
            groupId: groupId,
            id: id,
          ),
        );
      },
    ),
    'disables': GeneratedCompositeKeyRouteSpec(
      menu: RouterMenu.disable,
      keyColumns: const ['sourceType', 'entry'],
      buildRoute: (values) {
        final sourceType = values['sourcetype'];
        final entry = values['entry'];
        if (sourceType == null || entry == null) {
          return null;
        }
        return DisableDetailRoute(
          disableKey: DisableKey(sourceType: sourceType, entry: entry),
        );
      },
    ),
    'disenchant_loot_template': GeneratedCompositeKeyRouteSpec(
      menu: RouterMenu.disenchantLootTemplate,
      keyColumns: const ['Entry', 'Item'],
      buildRoute: (values) {
        final entry = values['entry'];
        final item = values['item'];
        if (entry == null || item == null) {
          return null;
        }
        return DisenchantLootTemplateDetailRoute(
          disenchantLootTemplateKey: DisenchantLootTemplateKey(
            entry: entry,
            item: item,
          ),
        );
      },
    ),
    'fishing_loot_template': GeneratedCompositeKeyRouteSpec(
      menu: RouterMenu.fishingLootTemplate,
      keyColumns: const ['Entry', 'Item'],
      buildRoute: (values) {
        final entry = values['entry'];
        final item = values['item'];
        if (entry == null || item == null) {
          return null;
        }
        return FishingLootTemplateDetailRoute(
          fishingLootTemplateKey: FishingLootTemplateKey(
            entry: entry,
            item: item,
          ),
        );
      },
    ),
    'gameobject_loot_template': GeneratedCompositeKeyRouteSpec(
      menu: RouterMenu.gameObjectLootTemplate,
      keyColumns: const ['Entry', 'Item'],
      buildRoute: (values) {
        final entry = values['entry'];
        final item = values['item'];
        if (entry == null || item == null) {
          return null;
        }
        return GameObjectLootTemplateDetailRoute(
          gameObjectLootTemplateKey: GameObjectLootTemplateKey(
            entry: entry,
            item: item,
          ),
        );
      },
    ),
    'gossip_menu': GeneratedCompositeKeyRouteSpec(
      menu: RouterMenu.gossipMenu,
      keyColumns: const ['MenuID', 'TextID'],
      buildRoute: (values) {
        final menuId = values['menuid'];
        final textId = values['textid'];
        if (menuId == null || textId == null) {
          return null;
        }
        return GossipMenuDetailRoute(
          gossipMenuKey: GossipMenuKey(menuId: menuId, textId: textId),
        );
      },
    ),
    'gossip_menu_option': GeneratedCompositeKeyRouteSpec(
      menu: RouterMenu.gossipMenuOption,
      keyColumns: const ['MenuID', 'OptionID'],
      buildRoute: (values) {
        final menuId = values['menuid'];
        final optionId = values['optionid'];
        if (menuId == null || optionId == null) {
          return null;
        }
        return GossipMenuOptionDetailRoute(
          gossipMenuOptionKey: GossipMenuOptionKey(
            menuId: menuId,
            optionId: optionId,
          ),
        );
      },
    ),
    'item_enchantment_template': GeneratedCompositeKeyRouteSpec(
      menu: RouterMenu.itemEnchantmentTemplate,
      keyColumns: const ['entry', 'ench'],
      buildRoute: (values) {
        final entry = values['entry'];
        final ench = values['ench'];
        if (entry == null || ench == null) {
          return null;
        }
        return ItemEnchantmentTemplateDetailRoute(
          itemEnchantmentTemplateKey: ItemEnchantmentTemplateKey(
            entry: entry,
            ench: ench,
          ),
        );
      },
    ),
    'mail_loot_template': GeneratedCompositeKeyRouteSpec(
      menu: RouterMenu.mailLootTemplate,
      keyColumns: const ['Entry', 'Item'],
      buildRoute: (values) {
        final entry = values['entry'];
        final item = values['item'];
        if (entry == null || item == null) {
          return null;
        }
        return MailLootTemplateDetailRoute(
          mailLootTemplateKey: MailLootTemplateKey(entry: entry, item: item),
        );
      },
    ),
    'npc_vendor': GeneratedCompositeKeyRouteSpec(
      menu: RouterMenu.npcVendor,
      keyColumns: const ['entry', 'item', 'ExtendedCost'],
      buildRoute: (values) {
        final entry = values['entry'];
        final item = values['item'];
        final extendedCost = values['extendedcost'];
        if (entry == null || item == null || extendedCost == null) {
          return null;
        }
        return NpcVendorDetailRoute(
          npcVendorKey: NpcVendorKey(
            entry: entry,
            item: item,
            extendedCost: extendedCost,
          ),
        );
      },
    ),
    'pickpocketing_loot_template': GeneratedCompositeKeyRouteSpec(
      menu: RouterMenu.pickpocketingLootTemplate,
      keyColumns: const ['Entry', 'Item'],
      buildRoute: (values) {
        final entry = values['entry'];
        final item = values['item'];
        if (entry == null || item == null) {
          return null;
        }
        return PickpocketingLootTemplateDetailRoute(
          pickpocketingLootTemplateKey: PickpocketingLootTemplateKey(
            entry: entry,
            item: item,
          ),
        );
      },
    ),
    'playercreateinfo': GeneratedCompositeKeyRouteSpec(
      menu: RouterMenu.playerCreateInfo,
      keyColumns: const ['race', 'class'],
      buildRoute: (values) {
        final race = values['race'];
        final class_ = values['class'];
        if (race == null || class_ == null) {
          return null;
        }
        return PlayerCreateInfoDetailRoute(
          playerCreateInfoKey: PlayerCreateInfoKey(race: race, class_: class_),
        );
      },
    ),
    'reference_loot_template': GeneratedCompositeKeyRouteSpec(
      menu: RouterMenu.referenceLootTemplate,
      keyColumns: const ['Entry', 'Item'],
      buildRoute: (values) {
        final entry = values['entry'];
        final item = values['item'];
        if (entry == null || item == null) {
          return null;
        }
        return ReferenceLootTemplateDetailRoute(
          referenceLootTemplateKey: ReferenceLootTemplateKey(
            entry: entry,
            item: item,
          ),
        );
      },
    ),
    'skinning_loot_template': GeneratedCompositeKeyRouteSpec(
      menu: RouterMenu.skinningLootTemplate,
      keyColumns: const ['Entry', 'Item'],
      buildRoute: (values) {
        final entry = values['entry'];
        final item = values['item'];
        if (entry == null || item == null) {
          return null;
        }
        return SkinningLootTemplateDetailRoute(
          skinningLootTemplateKey: SkinningLootTemplateKey(
            entry: entry,
            item: item,
          ),
        );
      },
    ),
    'smart_scripts': GeneratedCompositeKeyRouteSpec(
      menu: RouterMenu.smartScript,
      keyColumns: const ['entryorguid', 'source_type', 'id', 'link'],
      buildRoute: (values) {
        final entryOrGuid = values['entryorguid'];
        final sourceType = values['source_type'];
        final id = values['id'];
        final link = values['link'];
        if (entryOrGuid == null ||
            sourceType == null ||
            id == null ||
            link == null) {
          return null;
        }
        return SmartScriptDetailRoute(
          scriptKey: SmartScriptKey(
            entryOrGuid: entryOrGuid,
            sourceType: sourceType,
            id: id,
            link: link,
          ),
        );
      },
    ),
    'waypoint_data': GeneratedCompositeKeyRouteSpec(
      menu: RouterMenu.waypointData,
      keyColumns: const ['id', 'point'],
      buildRoute: (values) {
        final id = values['id'];
        final point = values['point'];
        if (id == null || point == null) {
          return null;
        }
        return WaypointDataDetailRoute(
          waypointDataPointKey: WaypointDataPointKey(id: id, point: point),
        );
      },
    ),
  };

  static const compositeParentFallbacks =
      <String, GeneratedCompositeParentFallbackSpec>{
        'playercreateinfo_action': GeneratedCompositeParentFallbackSpec(
          parentTable: 'playercreateinfo',
          menu: RouterMenu.playerCreateInfo,
          keyColumns: ['race', 'class'],
        ),
        'playercreateinfo_item': GeneratedCompositeParentFallbackSpec(
          parentTable: 'playercreateinfo',
          menu: RouterMenu.playerCreateInfo,
          keyColumns: ['race', 'class'],
        ),
      };

  static const listOnlyParentMenus = <String, RouterMenu>{
    'foxy.dbc_emotes_text_data': RouterMenu.emoteText,
    'playercreateinfo_cast_spell': RouterMenu.playerCreateInfo,
    'playercreateinfo_skills': RouterMenu.playerCreateInfo,
    'playercreateinfo_spell_custom': RouterMenu.playerCreateInfo,
  };

  static const routeTargetsByRouteName = <String, GeneratedRouteTarget>{
    'AchievementDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_achievement',
      keyColumns: ['ID'],
    ),
    'AreaTableDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_area_table',
      keyColumns: ['ID'],
    ),
    'AreaTriggerDetailRoute': GeneratedRouteTarget(
      table: 'areatrigger',
      keyColumns: ['entry'],
    ),
    'BroadcastTextDetailRoute': GeneratedRouteTarget(
      table: 'broadcast_text',
      keyColumns: ['ID'],
    ),
    'ConditionDetailRoute': GeneratedRouteTarget(
      table: 'conditions',
      keyColumns: [
        'SourceTypeOrReferenceId',
        'SourceGroup',
        'SourceEntry',
        'SourceId',
        'ElseGroup',
        'ConditionTypeOrReference',
        'ConditionTarget',
        'ConditionValue1',
        'ConditionValue2',
        'ConditionValue3',
      ],
    ),
    'CreatureDetailRoute': GeneratedRouteTarget(
      table: 'creature',
      keyColumns: ['guid'],
    ),
    'CreatureLootTemplateDetailRoute': GeneratedRouteTarget(
      table: 'creature_loot_template',
      keyColumns: ['Entry', 'Item', 'Reference', 'GroupId'],
    ),
    'CreatureTemplateDetailRoute': GeneratedRouteTarget(
      table: 'creature_template',
      keyColumns: ['entry'],
    ),
    'CreatureTextDetailRoute': GeneratedRouteTarget(
      table: 'creature_text',
      keyColumns: ['CreatureID', 'GroupID', 'ID'],
    ),
    'CurrencyTypeDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_currency_types',
      keyColumns: ['ID'],
    ),
    'DbcFactionDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_faction',
      keyColumns: ['ID'],
    ),
    'DbcFactionTemplateDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_faction_template',
      keyColumns: ['ID'],
    ),
    'DisableDetailRoute': GeneratedRouteTarget(
      table: 'disables',
      keyColumns: ['sourceType', 'entry'],
    ),
    'DisenchantLootTemplateDetailRoute': GeneratedRouteTarget(
      table: 'disenchant_loot_template',
      keyColumns: ['Entry', 'Item'],
    ),
    'DungeonAccessTemplateDetailRoute': GeneratedRouteTarget(
      table: 'dungeon_access_template',
      keyColumns: ['id'],
    ),
    'EmoteTextDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_emotes_text',
      keyColumns: ['ID'],
    ),
    'FishingLootTemplateDetailRoute': GeneratedRouteTarget(
      table: 'fishing_loot_template',
      keyColumns: ['Entry', 'Item'],
    ),
    'GameEventDetailRoute': GeneratedRouteTarget(
      table: 'game_event',
      keyColumns: ['eventEntry'],
    ),
    'GameObjectDetailRoute': GeneratedRouteTarget(
      table: 'gameobject',
      keyColumns: ['guid'],
    ),
    'GameObjectLootTemplateDetailRoute': GeneratedRouteTarget(
      table: 'gameobject_loot_template',
      keyColumns: ['Entry', 'Item'],
    ),
    'GameObjectTemplateDetailRoute': GeneratedRouteTarget(
      table: 'gameobject_template',
      keyColumns: ['entry'],
    ),
    'GameTeleDetailRoute': GeneratedRouteTarget(
      table: 'game_tele',
      keyColumns: ['id'],
    ),
    'GemPropertyDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_gem_properties',
      keyColumns: ['ID'],
    ),
    'GlyphPropertyDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_glyph_properties',
      keyColumns: ['ID'],
    ),
    'GossipMenuDetailRoute': GeneratedRouteTarget(
      table: 'gossip_menu',
      keyColumns: ['MenuID', 'TextID'],
    ),
    'GossipMenuOptionDetailRoute': GeneratedRouteTarget(
      table: 'gossip_menu_option',
      keyColumns: ['MenuID', 'OptionID'],
    ),
    'HolidayDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_holidays',
      keyColumns: ['ID'],
    ),
    'InstanceTemplateDetailRoute': GeneratedRouteTarget(
      table: 'instance_template',
      keyColumns: ['map'],
    ),
    'ItemDisplayInfoDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_item_display_info',
      keyColumns: ['ID'],
    ),
    'ItemEnchantmentTemplateDetailRoute': GeneratedRouteTarget(
      table: 'item_enchantment_template',
      keyColumns: ['entry', 'ench'],
    ),
    'ItemExtendedCostDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_item_extended_cost',
      keyColumns: ['ID'],
    ),
    'ItemRandomPropertiesDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_item_random_properties',
      keyColumns: ['ID'],
    ),
    'ItemRandomSuffixDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_item_random_suffix',
      keyColumns: ['ID'],
    ),
    'ItemSetDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_item_set',
      keyColumns: ['ID'],
    ),
    'ItemTemplateDetailRoute': GeneratedRouteTarget(
      table: 'item_template',
      keyColumns: ['entry'],
    ),
    'MailLootTemplateDetailRoute': GeneratedRouteTarget(
      table: 'mail_loot_template',
      keyColumns: ['Entry', 'Item'],
    ),
    'NpcTextDetailRoute': GeneratedRouteTarget(
      table: 'npc_text',
      keyColumns: ['ID'],
    ),
    'NpcVendorDetailRoute': GeneratedRouteTarget(
      table: 'npc_vendor',
      keyColumns: ['entry', 'item', 'ExtendedCost'],
    ),
    'PageTextDetailRoute': GeneratedRouteTarget(
      table: 'page_text',
      keyColumns: ['ID'],
    ),
    'PickpocketingLootTemplateDetailRoute': GeneratedRouteTarget(
      table: 'pickpocketing_loot_template',
      keyColumns: ['Entry', 'Item'],
    ),
    'PlayerCreateInfoDetailRoute': GeneratedRouteTarget(
      table: 'playercreateinfo',
      keyColumns: ['race', 'class'],
    ),
    'PoolTemplateDetailRoute': GeneratedRouteTarget(
      table: 'pool_template',
      keyColumns: ['entry'],
    ),
    'QuestFactionRewardDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_quest_faction_reward',
      keyColumns: ['ID'],
    ),
    'QuestInfoDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_quest_info',
      keyColumns: ['ID'],
    ),
    'QuestSortDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_quest_sort',
      keyColumns: ['ID'],
    ),
    'QuestTemplateDetailRoute': GeneratedRouteTarget(
      table: 'quest_template',
      keyColumns: ['ID'],
    ),
    'ReferenceLootTemplateDetailRoute': GeneratedRouteTarget(
      table: 'reference_loot_template',
      keyColumns: ['Entry', 'Item'],
    ),
    'ScalingStatDistributionDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_scaling_stat_distribution',
      keyColumns: ['ID'],
    ),
    'ScalingStatValueDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_scaling_stat_values',
      keyColumns: ['ID'],
    ),
    'SkillLineDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_skill_line',
      keyColumns: ['ID'],
    ),
    'SkinningLootTemplateDetailRoute': GeneratedRouteTarget(
      table: 'skinning_loot_template',
      keyColumns: ['Entry', 'Item'],
    ),
    'SmartScriptDetailRoute': GeneratedRouteTarget(
      table: 'smart_scripts',
      keyColumns: ['entryorguid', 'source_type', 'id', 'link'],
    ),
    'SpellDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_spell',
      keyColumns: ['ID'],
    ),
    'SpellGroupDetailRoute': GeneratedRouteTarget(
      table: 'spell_group_stack_rules',
      keyColumns: ['group_id'],
    ),
    'SpellItemEnchantmentDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_spell_item_enchantment',
      keyColumns: ['ID'],
    ),
    'TalentDetailRoute': GeneratedRouteTarget(
      table: 'foxy.dbc_talent',
      keyColumns: ['ID'],
    ),
    'TrainerDetailRoute': GeneratedRouteTarget(
      table: 'trainer',
      keyColumns: ['Id'],
    ),
    'WaypointDataDetailRoute': GeneratedRouteTarget(
      table: 'waypoint_data',
      keyColumns: ['id', 'point'],
    ),
  };

  static final singleKeySpecs = <String, GeneratedSingleKeyRouteSpec>{
    'areatrigger': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.areaTrigger,
      keyColumn: 'entry',
      buildRoute: (id) => AreaTriggerDetailRoute(areaTriggerKey: id),
    ),
    'broadcast_text': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.broadcastText,
      keyColumn: 'ID',
      buildRoute: (id) => BroadcastTextDetailRoute(broadcastTextKey: id),
    ),
    'creature': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.creature,
      keyColumn: 'guid',
      buildRoute: (id) => CreatureDetailRoute(creatureKey: id),
    ),
    'creature_template': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.creatureTemplate,
      keyColumn: 'entry',
      buildRoute: (id) => CreatureTemplateDetailRoute(creatureTemplateKey: id),
    ),
    'dungeon_access_template': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.dungeonAccessTemplate,
      keyColumn: 'id',
      buildRoute: (id) =>
          DungeonAccessTemplateDetailRoute(dungeonAccessTemplateKey: id),
    ),
    'foxy.dbc_achievement': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.achievement,
      keyColumn: 'ID',
      buildRoute: (id) => AchievementDetailRoute(achievementKey: id),
    ),
    'foxy.dbc_area_table': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.areaTable,
      keyColumn: 'ID',
      buildRoute: (id) => AreaTableDetailRoute(areaTableKey: id),
    ),
    'foxy.dbc_currency_types': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.currencyType,
      keyColumn: 'ID',
      buildRoute: (id) => CurrencyTypeDetailRoute(currencyTypeKey: id),
    ),
    'foxy.dbc_emotes_text': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.emoteText,
      keyColumn: 'ID',
      buildRoute: (id) => EmoteTextDetailRoute(emoteTextKey: id),
    ),
    'foxy.dbc_faction': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.dbcFaction,
      keyColumn: 'ID',
      buildRoute: (id) => DbcFactionDetailRoute(dbcFactionKey: id),
    ),
    'foxy.dbc_faction_template': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.dbcFactionTemplate,
      keyColumn: 'ID',
      buildRoute: (id) =>
          DbcFactionTemplateDetailRoute(dbcFactionTemplateKey: id),
    ),
    'foxy.dbc_gem_properties': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.gemProperty,
      keyColumn: 'ID',
      buildRoute: (id) => GemPropertyDetailRoute(gemPropertyKey: id),
    ),
    'foxy.dbc_glyph_properties': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.glyphProperty,
      keyColumn: 'ID',
      buildRoute: (id) => GlyphPropertyDetailRoute(glyphPropertyKey: id),
    ),
    'foxy.dbc_holidays': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.holiday,
      keyColumn: 'ID',
      buildRoute: (id) => HolidayDetailRoute(holidayKey: id),
    ),
    'foxy.dbc_item_display_info': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.itemDisplayInfo,
      keyColumn: 'ID',
      buildRoute: (id) => ItemDisplayInfoDetailRoute(itemDisplayInfoKey: id),
    ),
    'foxy.dbc_item_extended_cost': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.itemExtendedCost,
      keyColumn: 'ID',
      buildRoute: (id) => ItemExtendedCostDetailRoute(itemExtendedCostKey: id),
    ),
    'foxy.dbc_item_random_properties': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.itemRandomProperties,
      keyColumn: 'ID',
      buildRoute: (id) =>
          ItemRandomPropertiesDetailRoute(itemRandomPropertiesKey: id),
    ),
    'foxy.dbc_item_random_suffix': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.itemRandomSuffix,
      keyColumn: 'ID',
      buildRoute: (id) => ItemRandomSuffixDetailRoute(itemRandomSuffixKey: id),
    ),
    'foxy.dbc_item_set': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.itemSet,
      keyColumn: 'ID',
      buildRoute: (id) => ItemSetDetailRoute(itemSetKey: id),
    ),
    'foxy.dbc_quest_faction_reward': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.questFactionReward,
      keyColumn: 'ID',
      buildRoute: (id) =>
          QuestFactionRewardDetailRoute(questFactionRewardKey: id),
    ),
    'foxy.dbc_quest_info': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.questInfo,
      keyColumn: 'ID',
      buildRoute: (id) => QuestInfoDetailRoute(questInfoKey: id),
    ),
    'foxy.dbc_quest_sort': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.questSort,
      keyColumn: 'ID',
      buildRoute: (id) => QuestSortDetailRoute(questSortKey: id),
    ),
    'foxy.dbc_scaling_stat_distribution': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.scalingStatDistribution,
      keyColumn: 'ID',
      buildRoute: (id) =>
          ScalingStatDistributionDetailRoute(scalingStatDistributionKey: id),
    ),
    'foxy.dbc_scaling_stat_values': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.scalingStatValue,
      keyColumn: 'ID',
      buildRoute: (id) => ScalingStatValueDetailRoute(scalingStatValueKey: id),
    ),
    'foxy.dbc_skill_line': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.skillLine,
      keyColumn: 'ID',
      buildRoute: (id) => SkillLineDetailRoute(skillLineKey: id),
    ),
    'foxy.dbc_spell': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.spell,
      keyColumn: 'ID',
      buildRoute: (id) => SpellDetailRoute(spellKey: id),
    ),
    'foxy.dbc_spell_item_enchantment': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.spellItemEnchantment,
      keyColumn: 'ID',
      buildRoute: (id) =>
          SpellItemEnchantmentDetailRoute(spellItemEnchantmentKey: id),
    ),
    'foxy.dbc_talent': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.talent,
      keyColumn: 'ID',
      buildRoute: (id) => TalentDetailRoute(talentKey: id),
    ),
    'game_event': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.gameEvent,
      keyColumn: 'eventEntry',
      buildRoute: (id) => GameEventDetailRoute(gameEventKey: id),
    ),
    'game_tele': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.gameTele,
      keyColumn: 'id',
      buildRoute: (id) => GameTeleDetailRoute(gameTeleKey: id),
    ),
    'gameobject': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.gameObject,
      keyColumn: 'guid',
      buildRoute: (id) => GameObjectDetailRoute(gameObjectKey: id),
    ),
    'gameobject_template': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.gameObjectTemplate,
      keyColumn: 'entry',
      buildRoute: (id) =>
          GameObjectTemplateDetailRoute(gameObjectTemplateKey: id),
    ),
    'instance_template': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.instanceTemplate,
      keyColumn: 'map',
      buildRoute: (id) => InstanceTemplateDetailRoute(instanceTemplateKey: id),
    ),
    'item_template': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.itemTemplate,
      keyColumn: 'entry',
      buildRoute: (id) => ItemTemplateDetailRoute(itemTemplateKey: id),
    ),
    'npc_text': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.npcText,
      keyColumn: 'ID',
      buildRoute: (id) => NpcTextDetailRoute(npcTextKey: id),
    ),
    'page_text': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.pageText,
      keyColumn: 'ID',
      buildRoute: (id) => PageTextDetailRoute(pageTextKey: id),
    ),
    'pool_template': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.poolTemplate,
      keyColumn: 'entry',
      buildRoute: (id) => PoolTemplateDetailRoute(poolTemplateKey: id),
    ),
    'quest_template': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.questTemplate,
      keyColumn: 'ID',
      buildRoute: (id) => QuestTemplateDetailRoute(questTemplateKey: id),
    ),
    'spell_group_stack_rules': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.spellGroup,
      keyColumn: 'group_id',
      buildRoute: (id) => SpellGroupDetailRoute(spellGroupKey: id),
    ),
    'trainer': GeneratedSingleKeyRouteSpec(
      menu: RouterMenu.trainer,
      keyColumn: 'Id',
      buildRoute: (id) => TrainerDetailRoute(trainerKey: id),
    ),
  };

  static const singleParentFallbacks =
      <String, GeneratedSingleParentFallbackSpec>{
        'achievement_reward': GeneratedSingleParentFallbackSpec(
          parentTable: 'foxy.dbc_achievement',
          parentColumn: 'ID',
        ),
        'areatrigger_involvedrelation': GeneratedSingleParentFallbackSpec(
          parentTable: 'areatrigger',
          parentColumn: 'id',
        ),
        'areatrigger_tavern': GeneratedSingleParentFallbackSpec(
          parentTable: 'areatrigger',
          parentColumn: 'id',
        ),
        'areatrigger_teleport': GeneratedSingleParentFallbackSpec(
          parentTable: 'areatrigger',
          parentColumn: 'ID',
        ),
        'creature_addon': GeneratedSingleParentFallbackSpec(
          parentTable: 'creature',
          parentColumn: 'guid',
        ),
        'creature_default_trainer': GeneratedSingleParentFallbackSpec(
          parentTable: 'creature_template',
          parentColumn: 'CreatureId',
        ),
        'creature_equip_template': GeneratedSingleParentFallbackSpec(
          parentTable: 'creature_template',
          parentColumn: 'CreatureID',
        ),
        'creature_formations': GeneratedSingleParentFallbackSpec(
          parentTable: 'creature',
          parentColumn: 'memberGUID',
        ),
        'creature_movement_override': GeneratedSingleParentFallbackSpec(
          parentTable: 'creature',
          parentColumn: 'SpawnId',
        ),
        'creature_onkill_reputation': GeneratedSingleParentFallbackSpec(
          parentTable: 'creature_template',
          parentColumn: 'creature_id',
        ),
        'creature_questender': GeneratedSingleParentFallbackSpec(
          parentTable: 'quest_template',
          parentColumn: 'quest',
        ),
        'creature_questitem': GeneratedSingleParentFallbackSpec(
          parentTable: 'creature_template',
          parentColumn: 'CreatureEntry',
        ),
        'creature_queststarter': GeneratedSingleParentFallbackSpec(
          parentTable: 'quest_template',
          parentColumn: 'quest',
        ),
        'creature_template_addon': GeneratedSingleParentFallbackSpec(
          parentTable: 'creature_template',
          parentColumn: 'entry',
        ),
        'creature_template_model': GeneratedSingleParentFallbackSpec(
          parentTable: 'creature_template',
          parentColumn: 'CreatureID',
        ),
        'creature_template_movement': GeneratedSingleParentFallbackSpec(
          parentTable: 'creature_template',
          parentColumn: 'CreatureId',
        ),
        'creature_template_resistance': GeneratedSingleParentFallbackSpec(
          parentTable: 'creature_template',
          parentColumn: 'CreatureID',
        ),
        'creature_template_spell': GeneratedSingleParentFallbackSpec(
          parentTable: 'creature_template',
          parentColumn: 'CreatureID',
        ),
        'dungeon_access_requirements': GeneratedSingleParentFallbackSpec(
          parentTable: 'dungeon_access_template',
          parentColumn: 'dungeon_access_id',
        ),
        'foxy.dbc_achievement_criteria': GeneratedSingleParentFallbackSpec(
          parentTable: 'foxy.dbc_achievement',
          parentColumn: 'Achievement_ID',
        ),
        'foxy.dbc_skill_line_ability': GeneratedSingleParentFallbackSpec(
          parentTable: 'foxy.dbc_skill_line',
          parentColumn: 'SkillLine',
        ),
        'foxy.dbc_skill_race_class_info': GeneratedSingleParentFallbackSpec(
          parentTable: 'foxy.dbc_skill_line',
          parentColumn: 'SkillID',
        ),
        'game_event_creature': GeneratedSingleParentFallbackSpec(
          parentTable: 'game_event',
          parentColumn: 'eventEntry',
          signedParent: true,
        ),
        'game_event_creature_quest': GeneratedSingleParentFallbackSpec(
          parentTable: 'game_event',
          parentColumn: 'eventEntry',
        ),
        'game_event_gameobject': GeneratedSingleParentFallbackSpec(
          parentTable: 'game_event',
          parentColumn: 'eventEntry',
          signedParent: true,
        ),
        'game_event_gameobject_quest': GeneratedSingleParentFallbackSpec(
          parentTable: 'game_event',
          parentColumn: 'eventEntry',
        ),
        'game_event_npc_vendor': GeneratedSingleParentFallbackSpec(
          parentTable: 'game_event',
          parentColumn: 'eventEntry',
        ),
        'game_event_pool': GeneratedSingleParentFallbackSpec(
          parentTable: 'game_event',
          parentColumn: 'eventEntry',
        ),
        'game_event_prerequisite': GeneratedSingleParentFallbackSpec(
          parentTable: 'game_event',
          parentColumn: 'eventEntry',
        ),
        'game_event_seasonal_questrelation': GeneratedSingleParentFallbackSpec(
          parentTable: 'game_event',
          parentColumn: 'eventEntry',
        ),
        'gameobject_addon': GeneratedSingleParentFallbackSpec(
          parentTable: 'gameobject',
          parentColumn: 'guid',
        ),
        'gameobject_questender': GeneratedSingleParentFallbackSpec(
          parentTable: 'quest_template',
          parentColumn: 'quest',
        ),
        'gameobject_questitem': GeneratedSingleParentFallbackSpec(
          parentTable: 'gameobject_template',
          parentColumn: 'GameObjectEntry',
        ),
        'gameobject_queststarter': GeneratedSingleParentFallbackSpec(
          parentTable: 'quest_template',
          parentColumn: 'quest',
        ),
        'gameobject_template_addon': GeneratedSingleParentFallbackSpec(
          parentTable: 'gameobject_template',
          parentColumn: 'entry',
        ),
        'item_loot_template': GeneratedSingleParentFallbackSpec(
          parentTable: 'item_template',
          parentColumn: 'Entry',
        ),
        'milling_loot_template': GeneratedSingleParentFallbackSpec(
          parentTable: 'item_template',
          parentColumn: 'Entry',
        ),
        'pool_creature': GeneratedSingleParentFallbackSpec(
          parentTable: 'pool_template',
          parentColumn: 'pool_entry',
        ),
        'pool_gameobject': GeneratedSingleParentFallbackSpec(
          parentTable: 'pool_template',
          parentColumn: 'pool_entry',
        ),
        'pool_pool': GeneratedSingleParentFallbackSpec(
          parentTable: 'pool_template',
          parentColumn: 'mother_pool',
        ),
        'pool_quest': GeneratedSingleParentFallbackSpec(
          parentTable: 'pool_template',
          parentColumn: 'pool_entry',
        ),
        'prospecting_loot_template': GeneratedSingleParentFallbackSpec(
          parentTable: 'item_template',
          parentColumn: 'Entry',
        ),
        'quest_details': GeneratedSingleParentFallbackSpec(
          parentTable: 'quest_template',
          parentColumn: 'ID',
        ),
        'quest_offer_reward': GeneratedSingleParentFallbackSpec(
          parentTable: 'quest_template',
          parentColumn: 'ID',
        ),
        'quest_request_items': GeneratedSingleParentFallbackSpec(
          parentTable: 'quest_template',
          parentColumn: 'ID',
        ),
        'quest_template_addon': GeneratedSingleParentFallbackSpec(
          parentTable: 'quest_template',
          parentColumn: 'ID',
        ),
        'spell_area': GeneratedSingleParentFallbackSpec(
          parentTable: 'foxy.dbc_spell',
          parentColumn: 'spell',
        ),
        'spell_bonus_data': GeneratedSingleParentFallbackSpec(
          parentTable: 'foxy.dbc_spell',
          parentColumn: 'entry',
        ),
        'spell_custom_attr': GeneratedSingleParentFallbackSpec(
          parentTable: 'foxy.dbc_spell',
          parentColumn: 'spell_id',
        ),
        'spell_enchant_proc_data': GeneratedSingleParentFallbackSpec(
          parentTable: 'foxy.dbc_spell_item_enchantment',
          parentColumn: 'entry',
        ),
        'spell_group': GeneratedSingleParentFallbackSpec(
          parentTable: 'spell_group_stack_rules',
          parentColumn: 'id',
        ),
        'spell_linked_spell': GeneratedSingleParentFallbackSpec(
          parentTable: 'foxy.dbc_spell',
          parentColumn: 'spell_trigger',
          signedParent: true,
        ),
        'spell_loot_template': GeneratedSingleParentFallbackSpec(
          parentTable: 'foxy.dbc_spell',
          parentColumn: 'Entry',
        ),
        'spell_proc': GeneratedSingleParentFallbackSpec(
          parentTable: 'foxy.dbc_spell',
          parentColumn: 'SpellId',
          signedParent: true,
        ),
        'spell_ranks': GeneratedSingleParentFallbackSpec(
          parentTable: 'foxy.dbc_spell',
          parentColumn: 'first_spell_id',
        ),
        'trainer_spell': GeneratedSingleParentFallbackSpec(
          parentTable: 'trainer',
          parentColumn: 'TrainerId',
        ),
      };
}
