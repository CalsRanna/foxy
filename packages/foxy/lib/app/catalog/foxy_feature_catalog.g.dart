// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'foxy_feature_catalog.dart';

abstract final class FoxyFeatureCatalog {
  static const modules = <String, FoxyFeatureModule>{
    'achievement': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_achievement',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersAchievementTitleLangZhCN,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsCriteria,
          table: 'foxy.dbc_achievement_criteria',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsRewards,
          table: 'achievement_reward',
          localeTable: 'achievement_reward_locale',
          kind: FoxyFeatureTabKind.form,
        ),
      ],
    ),
    'areaTable': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_area_table',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersAreaTableAreanameLangZhCN,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsFishingLoot,
          table: 'fishing_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'areaTrigger': FoxyFeatureModule(
      primaryTable: 'areatrigger',
      filters: [
        FoxyConstMessages.filtersCreatureTemplateEntry,
        FoxyConstMessages.filtersAreaTriggerMap,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsDestination,
          table: 'areatrigger_teleport',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsQuestRelations,
          table: 'areatrigger_involvedrelation',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsInn,
          table: 'areatrigger_tavern',
          kind: FoxyFeatureTabKind.form,
        ),
      ],
    ),
    'broadcastText': FoxyFeatureModule(
      primaryTable: 'broadcast_text',
      localeTable: 'broadcast_text_locale',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersBroadcastTextMaletextFemaletext,
      ],
    ),
    'condition': FoxyFeatureModule(
      primaryTable: 'conditions',
      filters: [
        FoxyConstMessages.filtersConditionSourcetypeorreferenceid,
        FoxyConstMessages.filtersConditionSourceentry,
      ],
    ),
    'creature': FoxyFeatureModule(
      primaryTable: 'creature',
      filters: [
        FoxyConstMessages.filtersSharedGuid,
        FoxyConstMessages.filtersCreatureName,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsAddon,
          table: 'creature_addon',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsMovementOverrides,
          table: 'creature_movement_override',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsWaypoints,
          table: 'waypoint_data',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsCreatureFormation,
          table: 'creature_formations',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsSmartaiScripts,
          table: 'smart_scripts',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'creatureLootTemplate': FoxyFeatureModule(
      primaryTable: 'creature_loot_template',
      filters: [
        FoxyConstMessages.filtersCreatureLootTemplateEntry,
        FoxyConstMessages.filtersItemExtendedCostName,
      ],
    ),
    'creatureTemplate': FoxyFeatureModule(
      primaryTable: 'creature_template',
      localeTable: 'creature_template_locale',
      filters: [
        FoxyConstMessages.filtersCreatureTemplateEntry,
        FoxyConstMessages.filtersCreatureTemplateName,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsAddon,
          table: 'creature_template_addon',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsWaypoints,
          table: 'waypoint_data',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsModels,
          table: 'creature_template_model',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsMovement,
          table: 'creature_template_movement',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsKillReputation,
          table: 'creature_onkill_reputation',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsResistances,
          table: 'creature_template_resistance',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsCreatureSpells,
          table: 'creature_template_spell',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsEquipment,
          table: 'creature_equip_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsQuestItems,
          table: 'creature_questitem',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsVendor,
          table: 'npc_vendor',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsTrainer,
          table: 'creature_default_trainer',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsKillLoot,
          table: 'creature_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsPickpocketingLoot,
          table: 'pickpocketing_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsSkinningLoot,
          table: 'skinning_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsCreatureText,
          table: 'creature_text',
          localeTable: 'creature_text_locale',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsSmartaiScripts,
          table: 'smart_scripts',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsLinkedQuests,
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsSpawns,
          table: 'creature',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'creatureText': FoxyFeatureModule(
      primaryTable: 'creature_text',
      localeTable: 'creature_text_locale',
      filters: [
        FoxyConstMessages.filtersCreatureTextCreatureidName,
        FoxyConstMessages.filtersCreatureTextText,
        FoxyConstMessages.filtersCreatureTextComment,
      ],
    ),
    'currencyType': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_currency_types',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersCurrencyTypeItemid,
      ],
    ),
    'dbcFaction': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_faction',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersItemSetNameLangZhCN,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsFactionTemplate,
          table: 'foxy.dbc_faction_template',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'dbcFactionTemplate': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_faction_template',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersDbcFactionTemplateNameLangZhCN,
      ],
    ),
    'disable': FoxyFeatureModule(
      primaryTable: 'disables',
      filters: [
        FoxyConstMessages.filtersDisableSourcetype,
        FoxyConstMessages.filtersCreatureTemplateEntry,
        FoxyConstMessages.filtersDisableCommentOrParams,
      ],
    ),
    'disenchantLootTemplate': FoxyFeatureModule(
      primaryTable: 'disenchant_loot_template',
      filters: [
        FoxyConstMessages.filtersCreatureLootTemplateEntry,
        FoxyConstMessages.filtersItemExtendedCostName,
      ],
    ),
    'dungeonAccessTemplate': FoxyFeatureModule(
      primaryTable: 'dungeon_access_template',
      filters: [
        FoxyConstMessages.filtersDungeonAccessTemplateId,
        FoxyConstMessages.filtersDungeonAccessTemplateMapId,
        FoxyConstMessages.filtersCreatureTextComment,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsRequirements,
          table: 'dungeon_access_requirements',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'emoteText': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_emotes_text',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersEmoteTextName,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsText,
          table: 'foxy.dbc_emotes_text_data',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'fishingLootTemplate': FoxyFeatureModule(
      primaryTable: 'fishing_loot_template',
      filters: [
        FoxyConstMessages.filtersCreatureLootTemplateEntry,
        FoxyConstMessages.filtersFishingLootTemplateAreanameLangZhCN,
        FoxyConstMessages.filtersItemExtendedCostName,
      ],
    ),
    'gameEvent': FoxyFeatureModule(
      primaryTable: 'game_event',
      filters: [
        FoxyConstMessages.filtersGameEventEvententry,
        FoxyConstMessages.filtersSpellGroupDescription,
        FoxyConstMessages.filtersGameEventHoliday,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsEventCreatures,
          table: 'game_event_creature',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsEventObjects,
          table: 'game_event_gameobject',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsCreatureQuests,
          table: 'game_event_creature_quest',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsObjectQuests,
          table: 'game_event_gameobject_quest',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsEventItems,
          table: 'game_event_npc_vendor',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsSpawnPool,
          table: 'game_event_pool',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsSeasonalQuests,
          table: 'game_event_seasonal_questrelation',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsPrerequisites,
          table: 'game_event_prerequisite',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'gameObject': FoxyFeatureModule(
      primaryTable: 'gameobject',
      filters: [
        FoxyConstMessages.filtersSharedGuid,
        FoxyConstMessages.filtersCreatureName,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsAddon,
          table: 'gameobject_addon',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsSmartaiScripts,
          table: 'smart_scripts',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'gameObjectLootTemplate': FoxyFeatureModule(
      primaryTable: 'gameobject_loot_template',
      filters: [
        FoxyConstMessages.filtersCreatureLootTemplateEntry,
        FoxyConstMessages.filtersItemExtendedCostName,
      ],
    ),
    'gameObjectTemplate': FoxyFeatureModule(
      primaryTable: 'gameobject_template',
      localeTable: 'gameobject_template_locale',
      filters: [
        FoxyConstMessages.filtersCreatureTemplateEntry,
        FoxyConstMessages.filtersCreatureTemplateName,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsAddon,
          table: 'gameobject_template_addon',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsQuestItems,
          table: 'gameobject_questitem',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsObjectLoot,
          table: 'gameobject_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsSmartaiScripts,
          table: 'smart_scripts',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsLinkedQuests,
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsSpawns,
          table: 'gameobject',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'gameTele': FoxyFeatureModule(
      primaryTable: 'game_tele',
      filters: [
        FoxyConstMessages.filtersDungeonAccessTemplateId,
        FoxyConstMessages.filtersCreatureTemplateName,
        FoxyConstMessages.filtersGameTeleMapMapnameLangZhCN,
      ],
    ),
    'gemProperty': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_gem_properties',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersGemPropertyEnchantId,
      ],
    ),
    'glyphProperty': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_glyph_properties',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersGlyphPropertySpellid,
      ],
    ),
    'gossipMenu': FoxyFeatureModule(
      primaryTable: 'gossip_menu',
      filters: [
        FoxyConstMessages.filtersGossipMenuMenuid,
        FoxyConstMessages.filtersGossipMenuText,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsOptions,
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
        FoxyConstMessages.filtersGossipMenuOptionMenuid,
        FoxyConstMessages.filtersGossipMenuOptionOptiontext,
        FoxyConstMessages.filtersGossipMenuOptionActionmenuid,
      ],
    ),
    'holiday': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_holidays',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersHolidayTexturefilename,
      ],
    ),
    'instanceTemplate': FoxyFeatureModule(
      primaryTable: 'instance_template',
      filters: [
        FoxyConstMessages.filtersAreaTriggerMap,
        FoxyConstMessages.filtersInstanceTemplateScript,
      ],
    ),
    'itemDisplayInfo': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_item_display_info',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersItemDisplayInfoModelOrIcon,
      ],
    ),
    'itemEnchantmentTemplate': FoxyFeatureModule(
      primaryTable: 'item_enchantment_template',
      filters: [
        FoxyConstMessages.filtersCreatureTemplateEntry,
        FoxyConstMessages.filtersItemEnchantmentTemplateEnch,
      ],
    ),
    'itemExtendedCost': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_item_extended_cost',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersItemExtendedCostName,
      ],
    ),
    'itemRandomProperties': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_item_random_properties',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersItemRandomPropertiesNameLangZhCNName,
      ],
    ),
    'itemRandomSuffix': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_item_random_suffix',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersItemRandomSuffixNameLangZhCNInternalname,
      ],
    ),
    'itemSet': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_item_set',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersItemSetNameLangZhCN,
      ],
    ),
    'itemTemplate': FoxyFeatureModule(
      primaryTable: 'item_template',
      localeTable: 'item_template_locale',
      filters: [
        FoxyConstMessages.filtersCreatureTemplateEntry,
        FoxyConstMessages.filtersCreatureTemplateName,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsItemLoot,
          table: 'item_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsProspectingLoot,
          table: 'prospecting_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsMillingLoot,
          table: 'milling_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'mailLootTemplate': FoxyFeatureModule(
      primaryTable: 'mail_loot_template',
      filters: [
        FoxyConstMessages.filtersCreatureLootTemplateEntry,
        FoxyConstMessages.filtersMailLootTemplateSubjectLangZhCN,
        FoxyConstMessages.filtersItemExtendedCostName,
      ],
    ),
    'npcText': FoxyFeatureModule(
      primaryTable: 'npc_text',
      localeTable: 'npc_text_locale',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersGossipMenuText,
      ],
    ),
    'npcVendor': FoxyFeatureModule(
      primaryTable: 'npc_vendor',
      filters: [
        FoxyConstMessages.filtersNpcVendorEntryName,
        FoxyConstMessages.filtersNpcVendorItemName,
        FoxyConstMessages.filtersNpcVendorExtendedcost,
      ],
    ),
    'pageText': FoxyFeatureModule(
      primaryTable: 'page_text',
      localeTable: 'page_text_locale',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersPageTextText,
      ],
    ),
    'pickpocketingLootTemplate': FoxyFeatureModule(
      primaryTable: 'pickpocketing_loot_template',
      filters: [
        FoxyConstMessages.filtersCreatureLootTemplateEntry,
        FoxyConstMessages.filtersItemExtendedCostName,
      ],
    ),
    'playerCreateInfo': FoxyFeatureModule(
      primaryTable: 'playercreateinfo',
      filters: [
        FoxyConstMessages.filtersPlayerCreateInfoRace,
        FoxyConstMessages.filtersPlayerCreateInfoLabelClass,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsActionButtons,
          table: 'playercreateinfo_action',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsStartingItems,
          table: 'playercreateinfo_item',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsStartingSkills,
          table: 'playercreateinfo_skills',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsCustomSpells,
          table: 'playercreateinfo_spell_custom',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsLoginSpells,
          table: 'playercreateinfo_cast_spell',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'poolTemplate': FoxyFeatureModule(
      primaryTable: 'pool_template',
      filters: [
        FoxyConstMessages.filtersCreatureTemplateEntry,
        FoxyConstMessages.filtersSpellGroupDescription,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsCreatures,
          table: 'pool_creature',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsObjects,
          table: 'pool_gameobject',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsSubpools,
          table: 'pool_pool',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsQuests,
          table: 'pool_quest',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'questFactionReward': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_quest_faction_reward',
      filters: [FoxyConstMessages.filtersBroadcastTextId],
    ),
    'questInfo': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_quest_info',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersQuestInfoInfonameLangZhCN,
      ],
    ),
    'questSort': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_quest_sort',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersQuestSortSortnameLangZhCN,
      ],
    ),
    'questTemplate': FoxyFeatureModule(
      primaryTable: 'quest_template',
      localeTable: 'quest_template_locale',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersQuestTemplateLogtitle,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsAddon,
          table: 'quest_template_addon',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsOfferEmotes,
          table: 'quest_details',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsCompletionDialogue,
          table: 'quest_request_items',
          localeTable: 'quest_request_items_locale',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsRewardDialogue,
          table: 'quest_offer_reward',
          localeTable: 'quest_offer_reward_locale',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsFetchingNpc,
          table: 'creature_queststarter',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsDeliveryNpc,
          table: 'creature_questender',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsStartingObjects,
          table: 'gameobject_queststarter',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsEndingObjects,
          table: 'gameobject_questender',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'referenceLootTemplate': FoxyFeatureModule(
      primaryTable: 'reference_loot_template',
      filters: [
        FoxyConstMessages.filtersCreatureLootTemplateEntry,
        FoxyConstMessages.filtersItemExtendedCostName,
      ],
    ),
    'scalingStatDistribution': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_scaling_stat_distribution',
      filters: [FoxyConstMessages.filtersBroadcastTextId],
    ),
    'scalingStatValue': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_scaling_stat_values',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersScalingStatValueCharlevel,
      ],
    ),
    'skillLine': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_skill_line',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersSkillLineDisplaynameLangZhCN,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsLinkedSpells,
          table: 'foxy.dbc_skill_line_ability',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsRaceAndClassRestrictions,
          table: 'foxy.dbc_skill_race_class_info',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'skinningLootTemplate': FoxyFeatureModule(
      primaryTable: 'skinning_loot_template',
      filters: [
        FoxyConstMessages.filtersCreatureLootTemplateEntry,
        FoxyConstMessages.filtersItemExtendedCostName,
      ],
    ),
    'smartScript': FoxyFeatureModule(
      primaryTable: 'smart_scripts',
      filters: [
        FoxyConstMessages.filtersSmartScriptEntryorguid,
        FoxyConstMessages.filtersCreatureTextComment,
      ],
    ),
    'spell': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_spell',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersItemSetNameLangZhCN,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsBonusCoefficients,
          table: 'spell_bonus_data',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsCustomAttributes,
          table: 'spell_custom_attr',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsProcSettings,
          table: 'spell_proc',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsAreaRequirements,
          table: 'spell_area',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsLinkedSpells,
          table: 'spell_linked_spell',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsSpellRanks,
          table: 'spell_ranks',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsSpellLoot,
          table: 'spell_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'spellGroup': FoxyFeatureModule(
      primaryTable: 'spell_group_stack_rules',
      filters: [
        FoxyConstMessages.filtersSpellGroupGroupId,
        FoxyConstMessages.filtersSpellGroupDescription,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsMembers,
          table: 'spell_group',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'spellItemEnchantment': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_spell_item_enchantment',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersItemSetNameLangZhCN,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsProcSettings,
          table: 'spell_enchant_proc_data',
          kind: FoxyFeatureTabKind.form,
        ),
      ],
    ),
    'talent': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_talent',
      filters: [
        FoxyConstMessages.filtersBroadcastTextId,
        FoxyConstMessages.filtersTalentSpellRank,
      ],
    ),
    'trainer': FoxyFeatureModule(
      primaryTable: 'trainer',
      localeTable: 'trainer_locale',
      filters: [
        FoxyConstMessages.filtersTrainerId,
        FoxyConstMessages.filtersTrainerGreeting,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyConstMessages.tabsTaughtSkills,
          table: 'trainer_spell',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'waypointData': FoxyFeatureModule(
      primaryTable: 'waypoint_data',
      filters: [
        FoxyConstMessages.filtersWaypointDataId,
        FoxyConstMessages.filtersWaypointDataPoint,
        FoxyConstMessages.filtersWaypointDataMoveType,
      ],
    ),
  };
}
