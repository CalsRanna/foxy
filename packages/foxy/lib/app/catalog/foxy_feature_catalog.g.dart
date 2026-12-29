// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'foxy_feature_catalog.dart';

abstract final class FoxyFeatureCatalog {
  static const modules = <String, FoxyFeatureModule>{
    'achievement': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_achievement',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersAchievementTitleLangZhCN,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyMsg.tabsCriteria,
          table: 'foxy.dbc_achievement_criteria',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsRewards,
          table: 'achievement_reward',
          localeTable: 'achievement_reward_locale',
          kind: FoxyFeatureTabKind.form,
        ),
      ],
    ),
    'areaTable': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_area_table',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersAreaTableAreanameLangZhCN,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyMsg.tabsFishingLoot,
          table: 'fishing_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'areaTrigger': FoxyFeatureModule(
      primaryTable: 'areatrigger',
      filters: [
        FoxyMsg.filtersCreatureTemplateEntry,
        FoxyMsg.filtersAreaTriggerMap,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyMsg.tabsDestination,
          table: 'areatrigger_teleport',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsQuestRelations,
          table: 'areatrigger_involvedrelation',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsInn,
          table: 'areatrigger_tavern',
          kind: FoxyFeatureTabKind.form,
        ),
      ],
    ),
    'broadcastText': FoxyFeatureModule(
      primaryTable: 'broadcast_text',
      localeTable: 'broadcast_text_locale',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersBroadcastTextMaletextFemaletext,
      ],
    ),
    'condition': FoxyFeatureModule(
      primaryTable: 'conditions',
      filters: [
        FoxyMsg.filtersConditionSourcetypeorreferenceid,
        FoxyMsg.filtersConditionSourceentry,
      ],
    ),
    'creature': FoxyFeatureModule(
      primaryTable: 'creature',
      filters: [FoxyMsg.filtersSharedGuid, FoxyMsg.filtersCreatureName],
      tabs: [
        FoxyFeatureTab(
          label: FoxyMsg.tabsAddon,
          table: 'creature_addon',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsMovementOverrides,
          table: 'creature_movement_override',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsWaypoints,
          table: 'waypoint_data',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsCreatureFormation,
          table: 'creature_formations',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsSmartaiScripts,
          table: 'smart_scripts',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'creatureLootTemplate': FoxyFeatureModule(
      primaryTable: 'creature_loot_template',
      filters: [
        FoxyMsg.filtersCreatureLootTemplateEntry,
        FoxyMsg.filtersItemExtendedCostName,
      ],
    ),
    'creatureTemplate': FoxyFeatureModule(
      primaryTable: 'creature_template',
      localeTable: 'creature_template_locale',
      filters: [
        FoxyMsg.filtersCreatureTemplateEntry,
        FoxyMsg.filtersCreatureTemplateName,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyMsg.tabsAddon,
          table: 'creature_template_addon',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsWaypoints,
          table: 'waypoint_data',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsModels,
          table: 'creature_template_model',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsMovement,
          table: 'creature_template_movement',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsKillReputation,
          table: 'creature_onkill_reputation',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsResistances,
          table: 'creature_template_resistance',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsCreatureSpells,
          table: 'creature_template_spell',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsEquipment,
          table: 'creature_equip_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsQuestItems,
          table: 'creature_questitem',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsVendor,
          table: 'npc_vendor',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsTrainer,
          table: 'creature_default_trainer',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsKillLoot,
          table: 'creature_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsPickpocketingLoot,
          table: 'pickpocketing_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsSkinningLoot,
          table: 'skinning_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsCreatureText,
          table: 'creature_text',
          localeTable: 'creature_text_locale',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsSmartaiScripts,
          table: 'smart_scripts',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsLinkedQuests,
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsSpawns,
          table: 'creature',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'creatureText': FoxyFeatureModule(
      primaryTable: 'creature_text',
      localeTable: 'creature_text_locale',
      filters: [
        FoxyMsg.filtersCreatureTextCreatureidName,
        FoxyMsg.filtersCreatureTextText,
        FoxyMsg.filtersCreatureTextComment,
      ],
    ),
    'currencyType': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_currency_types',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersCurrencyTypeItemid,
      ],
    ),
    'dbcFaction': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_faction',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersItemSetNameLangZhCN,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyMsg.tabsFactionTemplate,
          table: 'foxy.dbc_faction_template',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'dbcFactionTemplate': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_faction_template',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersDbcFactionTemplateNameLangZhCN,
      ],
    ),
    'disable': FoxyFeatureModule(
      primaryTable: 'disables',
      filters: [
        FoxyMsg.filtersDisableSourcetype,
        FoxyMsg.filtersCreatureTemplateEntry,
        FoxyMsg.filtersDisableCommentParams0Params1,
      ],
    ),
    'disenchantLootTemplate': FoxyFeatureModule(
      primaryTable: 'disenchant_loot_template',
      filters: [
        FoxyMsg.filtersCreatureLootTemplateEntry,
        FoxyMsg.filtersItemExtendedCostName,
      ],
    ),
    'dungeonAccessTemplate': FoxyFeatureModule(
      primaryTable: 'dungeon_access_template',
      filters: [
        FoxyMsg.filtersDungeonAccessTemplateId,
        FoxyMsg.filtersDungeonAccessTemplateMapId,
        FoxyMsg.filtersCreatureTextComment,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyMsg.tabsRequirements,
          table: 'dungeon_access_requirements',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'emoteText': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_emotes_text',
      filters: [FoxyMsg.filtersBroadcastTextId, FoxyMsg.filtersEmoteTextName],
      tabs: [
        FoxyFeatureTab(
          label: FoxyMsg.tabsText,
          table: 'foxy.dbc_emotes_text_data',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'fishingLootTemplate': FoxyFeatureModule(
      primaryTable: 'fishing_loot_template',
      filters: [
        FoxyMsg.filtersCreatureLootTemplateEntry,
        FoxyMsg.filtersFishingLootTemplateAreanameLangZhCN,
        FoxyMsg.filtersItemExtendedCostName,
      ],
    ),
    'gameEvent': FoxyFeatureModule(
      primaryTable: 'game_event',
      filters: [
        FoxyMsg.filtersGameEventEvententry,
        FoxyMsg.filtersSpellGroupDescription,
        FoxyMsg.filtersGameEventHoliday,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyMsg.tabsEventCreatures,
          table: 'game_event_creature',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsEventObjects,
          table: 'game_event_gameobject',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsCreatureQuests,
          table: 'game_event_creature_quest',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsObjectQuests,
          table: 'game_event_gameobject_quest',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsEventItems,
          table: 'game_event_npc_vendor',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsSpawnPool,
          table: 'game_event_pool',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsSeasonalQuests,
          table: 'game_event_seasonal_questrelation',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsPrerequisites,
          table: 'game_event_prerequisite',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'gameObject': FoxyFeatureModule(
      primaryTable: 'gameobject',
      filters: [FoxyMsg.filtersSharedGuid, FoxyMsg.filtersCreatureName],
      tabs: [
        FoxyFeatureTab(
          label: FoxyMsg.tabsAddon,
          table: 'gameobject_addon',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsSmartaiScripts,
          table: 'smart_scripts',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'gameObjectLootTemplate': FoxyFeatureModule(
      primaryTable: 'gameobject_loot_template',
      filters: [
        FoxyMsg.filtersCreatureLootTemplateEntry,
        FoxyMsg.filtersItemExtendedCostName,
      ],
    ),
    'gameObjectTemplate': FoxyFeatureModule(
      primaryTable: 'gameobject_template',
      localeTable: 'gameobject_template_locale',
      filters: [
        FoxyMsg.filtersCreatureTemplateEntry,
        FoxyMsg.filtersCreatureTemplateName,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyMsg.tabsAddon,
          table: 'gameobject_template_addon',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsQuestItems,
          table: 'gameobject_questitem',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsObjectLoot,
          table: 'gameobject_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsSmartaiScripts,
          table: 'smart_scripts',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsLinkedQuests,
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsSpawns,
          table: 'gameobject',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'gameTele': FoxyFeatureModule(
      primaryTable: 'game_tele',
      filters: [
        FoxyMsg.filtersDungeonAccessTemplateId,
        FoxyMsg.filtersCreatureTemplateName,
        FoxyMsg.filtersGameTeleMapMapnameLangZhCN,
      ],
    ),
    'gemProperty': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_gem_properties',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersGemPropertyEnchantId,
      ],
    ),
    'glyphProperty': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_glyph_properties',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersGlyphPropertySpellid,
      ],
    ),
    'gossipMenu': FoxyFeatureModule(
      primaryTable: 'gossip_menu',
      filters: [
        FoxyMsg.filtersGossipMenuMenuid,
        FoxyMsg.filtersGossipMenuText00Text01,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyMsg.tabsOptions,
          table: 'gossip_menu_option',
          localeTable: 'gossip_menu_option_locale',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'gossipMenuOption': FoxyFeatureModule(
      primaryTable: 'gossip_menu_option',
      localeTable: 'gossip_menu_option_locale',
      filters: [
        FoxyMsg.filtersGossipMenuOptionMenuid,
        FoxyMsg.filtersGossipMenuOptionOptiontext,
        FoxyMsg.filtersGossipMenuOptionActionmenuid,
      ],
    ),
    'holiday': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_holidays',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersHolidayTexturefilename,
      ],
    ),
    'instanceTemplate': FoxyFeatureModule(
      primaryTable: 'instance_template',
      filters: [
        FoxyMsg.filtersAreaTriggerMap,
        FoxyMsg.filtersInstanceTemplateScript,
      ],
    ),
    'itemDisplayInfo': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_item_display_info',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersItemDisplayInfoModelname0Inventoryicon0,
      ],
    ),
    'itemEnchantmentTemplate': FoxyFeatureModule(
      primaryTable: 'item_enchantment_template',
      filters: [
        FoxyMsg.filtersCreatureTemplateEntry,
        FoxyMsg.filtersItemEnchantmentTemplateEnch,
      ],
    ),
    'itemExtendedCost': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_item_extended_cost',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersItemExtendedCostName,
      ],
    ),
    'itemRandomProperties': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_item_random_properties',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersItemRandomPropertiesNameLangZhCNName,
      ],
    ),
    'itemRandomSuffix': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_item_random_suffix',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersItemRandomSuffixNameLangZhCNInternalname,
      ],
    ),
    'itemSet': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_item_set',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersItemSetNameLangZhCN,
      ],
    ),
    'itemTemplate': FoxyFeatureModule(
      primaryTable: 'item_template',
      localeTable: 'item_template_locale',
      filters: [
        FoxyMsg.filtersCreatureTemplateEntry,
        FoxyMsg.filtersCreatureTemplateName,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyMsg.tabsItemLoot,
          table: 'item_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsProspectingLoot,
          table: 'prospecting_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsMillingLoot,
          table: 'milling_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'mailLootTemplate': FoxyFeatureModule(
      primaryTable: 'mail_loot_template',
      filters: [
        FoxyMsg.filtersCreatureLootTemplateEntry,
        FoxyMsg.filtersMailLootTemplateSubjectLangZhCN,
        FoxyMsg.filtersItemExtendedCostName,
      ],
    ),
    'npcText': FoxyFeatureModule(
      primaryTable: 'npc_text',
      localeTable: 'npc_text_locale',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersGossipMenuText00Text01,
      ],
    ),
    'npcVendor': FoxyFeatureModule(
      primaryTable: 'npc_vendor',
      filters: [
        FoxyMsg.filtersNpcVendorEntryName,
        FoxyMsg.filtersNpcVendorItemName,
        FoxyMsg.filtersNpcVendorExtendedcost,
      ],
    ),
    'pageText': FoxyFeatureModule(
      primaryTable: 'page_text',
      localeTable: 'page_text_locale',
      filters: [FoxyMsg.filtersBroadcastTextId, FoxyMsg.filtersPageTextText],
    ),
    'pickpocketingLootTemplate': FoxyFeatureModule(
      primaryTable: 'pickpocketing_loot_template',
      filters: [
        FoxyMsg.filtersCreatureLootTemplateEntry,
        FoxyMsg.filtersItemExtendedCostName,
      ],
    ),
    'playerCreateInfo': FoxyFeatureModule(
      primaryTable: 'playercreateinfo',
      filters: [
        FoxyMsg.filtersPlayerCreateInfoRace,
        FoxyMsg.filtersPlayerCreateInfoLabelClass,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyMsg.tabsActionButtons,
          table: 'playercreateinfo_action',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsStartingItems,
          table: 'playercreateinfo_item',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsStartingSkills,
          table: 'playercreateinfo_skills',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsCustomSpells,
          table: 'playercreateinfo_spell_custom',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsLoginSpells,
          table: 'playercreateinfo_cast_spell',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'poolTemplate': FoxyFeatureModule(
      primaryTable: 'pool_template',
      filters: [
        FoxyMsg.filtersCreatureTemplateEntry,
        FoxyMsg.filtersSpellGroupDescription,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyMsg.tabsCreatures,
          table: 'pool_creature',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsObjects,
          table: 'pool_gameobject',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsSubpools,
          table: 'pool_pool',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsQuests,
          table: 'pool_quest',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'questFactionReward': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_quest_faction_reward',
      filters: [FoxyMsg.filtersBroadcastTextId],
    ),
    'questInfo': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_quest_info',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersQuestInfoInfonameLangZhCN,
      ],
    ),
    'questSort': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_quest_sort',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersQuestSortSortnameLangZhCN,
      ],
    ),
    'questTemplate': FoxyFeatureModule(
      primaryTable: 'quest_template',
      localeTable: 'quest_template_locale',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersQuestTemplateLogtitle,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyMsg.tabsAddon,
          table: 'quest_template_addon',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsOfferEmotes,
          table: 'quest_details',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsCompletionDialogue,
          table: 'quest_request_items',
          localeTable: 'quest_request_items_locale',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsRewardDialogue,
          table: 'quest_offer_reward',
          localeTable: 'quest_offer_reward_locale',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsFetchingNpc,
          table: 'creature_queststarter',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsDeliveryNpc,
          table: 'creature_questender',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsStartingObjects,
          table: 'gameobject_queststarter',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsEndingObjects,
          table: 'gameobject_questender',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'referenceLootTemplate': FoxyFeatureModule(
      primaryTable: 'reference_loot_template',
      filters: [
        FoxyMsg.filtersCreatureLootTemplateEntry,
        FoxyMsg.filtersItemExtendedCostName,
      ],
    ),
    'scalingStatDistribution': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_scaling_stat_distribution',
      filters: [FoxyMsg.filtersBroadcastTextId],
    ),
    'scalingStatValue': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_scaling_stat_values',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersScalingStatValueCharlevel,
      ],
    ),
    'skillLine': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_skill_line',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersSkillLineDisplaynameLangZhCN,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyMsg.tabsLinkedSpells,
          table: 'foxy.dbc_skill_line_ability',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsRaceAndClassRestrictions,
          table: 'foxy.dbc_skill_race_class_info',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'skinningLootTemplate': FoxyFeatureModule(
      primaryTable: 'skinning_loot_template',
      filters: [
        FoxyMsg.filtersCreatureLootTemplateEntry,
        FoxyMsg.filtersItemExtendedCostName,
      ],
    ),
    'smartScript': FoxyFeatureModule(
      primaryTable: 'smart_scripts',
      filters: [
        FoxyMsg.filtersSmartScriptEntryorguid,
        FoxyMsg.filtersCreatureTextComment,
      ],
    ),
    'spell': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_spell',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersItemSetNameLangZhCN,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyMsg.tabsBonusCoefficients,
          table: 'spell_bonus_data',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsCustomAttributes,
          table: 'spell_custom_attr',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsProcSettings,
          table: 'spell_proc',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsAreaRequirements,
          table: 'spell_area',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsLinkedSpells,
          table: 'spell_linked_spell',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsSpellRanks,
          table: 'spell_ranks',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyMsg.tabsSpellLoot,
          table: 'spell_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'spellGroup': FoxyFeatureModule(
      primaryTable: 'spell_group_stack_rules',
      filters: [
        FoxyMsg.filtersSpellGroupGroupId,
        FoxyMsg.filtersSpellGroupDescription,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyMsg.tabsMembers,
          table: 'spell_group',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'spellItemEnchantment': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_spell_item_enchantment',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersItemSetNameLangZhCN,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyMsg.tabsProcSettings,
          table: 'spell_enchant_proc_data',
          kind: FoxyFeatureTabKind.form,
        ),
      ],
    ),
    'talent': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_talent',
      filters: [
        FoxyMsg.filtersBroadcastTextId,
        FoxyMsg.filtersTalentSpellrank08,
      ],
    ),
    'trainer': FoxyFeatureModule(
      primaryTable: 'trainer',
      localeTable: 'trainer_locale',
      filters: [FoxyMsg.filtersTrainerId, FoxyMsg.filtersTrainerGreeting],
      tabs: [
        FoxyFeatureTab(
          label: FoxyMsg.tabsTaughtSkills,
          table: 'trainer_spell',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'waypointData': FoxyFeatureModule(
      primaryTable: 'waypoint_data',
      filters: [
        FoxyMsg.filtersWaypointDataId,
        FoxyMsg.filtersWaypointDataPoint,
        FoxyMsg.filtersWaypointDataMoveType,
      ],
    ),
  };
}
