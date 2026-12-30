// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'foxy_feature_catalog.dart';

abstract final class FoxyFeatureCatalog {
  static const modules = <String, FoxyFeatureModule>{
    'achievement': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_achievement',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.achievementTitleLangZhCN,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyTabMessages.criteria,
          table: 'foxy.dbc_achievement_criteria',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.rewards,
          table: 'achievement_reward',
          localeTable: 'achievement_reward_locale',
          kind: FoxyFeatureTabKind.form,
        ),
      ],
    ),
    'areaTable': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_area_table',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.areaTableAreanameLangZhCN,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyTabMessages.fishingLoot,
          table: 'fishing_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'areaTrigger': FoxyFeatureModule(
      primaryTable: 'areatrigger',
      filters: [
        FoxyFilterMessages.creatureTemplateEntry,
        FoxyFilterMessages.areaTriggerMap,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyTabMessages.destination,
          table: 'areatrigger_teleport',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.questRelations,
          table: 'areatrigger_involvedrelation',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.inn,
          table: 'areatrigger_tavern',
          kind: FoxyFeatureTabKind.form,
        ),
      ],
    ),
    'broadcastText': FoxyFeatureModule(
      primaryTable: 'broadcast_text',
      localeTable: 'broadcast_text_locale',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.broadcastTextMaletextFemaletext,
      ],
    ),
    'condition': FoxyFeatureModule(
      primaryTable: 'conditions',
      filters: [
        FoxyFilterMessages.conditionSourcetypeorreferenceid,
        FoxyFilterMessages.conditionSourceentry,
      ],
    ),
    'creature': FoxyFeatureModule(
      primaryTable: 'creature',
      filters: [FoxyFilterMessages.sharedGuid, FoxyFilterMessages.creatureName],
      tabs: [
        FoxyFeatureTab(
          label: FoxyTabMessages.addon,
          table: 'creature_addon',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.movementOverrides,
          table: 'creature_movement_override',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.waypoints,
          table: 'waypoint_data',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.creatureFormation,
          table: 'creature_formations',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.smartaiScripts,
          table: 'smart_scripts',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'creatureLootTemplate': FoxyFeatureModule(
      primaryTable: 'creature_loot_template',
      filters: [
        FoxyFilterMessages.creatureLootTemplateEntry,
        FoxyFilterMessages.itemExtendedCostName,
      ],
    ),
    'creatureTemplate': FoxyFeatureModule(
      primaryTable: 'creature_template',
      localeTable: 'creature_template_locale',
      filters: [
        FoxyFilterMessages.creatureTemplateEntry,
        FoxyFilterMessages.creatureTemplateName,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyTabMessages.addon,
          table: 'creature_template_addon',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.waypoints,
          table: 'waypoint_data',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.models,
          table: 'creature_template_model',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.movement,
          table: 'creature_template_movement',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.killReputation,
          table: 'creature_onkill_reputation',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.resistances,
          table: 'creature_template_resistance',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.creatureSpells,
          table: 'creature_template_spell',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.equipment,
          table: 'creature_equip_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.questItems,
          table: 'creature_questitem',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.vendor,
          table: 'npc_vendor',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.trainer,
          table: 'creature_default_trainer',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.killLoot,
          table: 'creature_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.pickpocketingLoot,
          table: 'pickpocketing_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.skinningLoot,
          table: 'skinning_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.creatureText,
          table: 'creature_text',
          localeTable: 'creature_text_locale',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.smartaiScripts,
          table: 'smart_scripts',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.linkedQuests,
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.spawns,
          table: 'creature',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'creatureText': FoxyFeatureModule(
      primaryTable: 'creature_text',
      localeTable: 'creature_text_locale',
      filters: [
        FoxyFilterMessages.creatureTextCreatureidName,
        FoxyFilterMessages.creatureTextText,
        FoxyFilterMessages.creatureTextComment,
      ],
    ),
    'currencyType': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_currency_types',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.currencyTypeItemid,
      ],
    ),
    'dbcFaction': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_faction',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.itemSetNameLangZhCN,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyTabMessages.factionTemplate,
          table: 'foxy.dbc_faction_template',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'dbcFactionTemplate': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_faction_template',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.dbcFactionTemplateNameLangZhCN,
      ],
    ),
    'disable': FoxyFeatureModule(
      primaryTable: 'disables',
      filters: [
        FoxyFilterMessages.disableSourcetype,
        FoxyFilterMessages.creatureTemplateEntry,
        FoxyFilterMessages.disableCommentOrParams,
      ],
    ),
    'disenchantLootTemplate': FoxyFeatureModule(
      primaryTable: 'disenchant_loot_template',
      filters: [
        FoxyFilterMessages.creatureLootTemplateEntry,
        FoxyFilterMessages.itemExtendedCostName,
      ],
    ),
    'dungeonAccessTemplate': FoxyFeatureModule(
      primaryTable: 'dungeon_access_template',
      filters: [
        FoxyFilterMessages.dungeonAccessTemplateId,
        FoxyFilterMessages.dungeonAccessTemplateMapId,
        FoxyFilterMessages.creatureTextComment,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyTabMessages.requirements,
          table: 'dungeon_access_requirements',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'emoteText': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_emotes_text',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.emoteTextName,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyTabMessages.text,
          table: 'foxy.dbc_emotes_text_data',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'fishingLootTemplate': FoxyFeatureModule(
      primaryTable: 'fishing_loot_template',
      filters: [
        FoxyFilterMessages.creatureLootTemplateEntry,
        FoxyFilterMessages.fishingLootTemplateAreanameLangZhCN,
        FoxyFilterMessages.itemExtendedCostName,
      ],
    ),
    'gameEvent': FoxyFeatureModule(
      primaryTable: 'game_event',
      filters: [
        FoxyFilterMessages.gameEventEvententry,
        FoxyFilterMessages.spellGroupDescription,
        FoxyFilterMessages.gameEventHoliday,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyTabMessages.eventCreatures,
          table: 'game_event_creature',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.eventObjects,
          table: 'game_event_gameobject',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.creatureQuests,
          table: 'game_event_creature_quest',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.objectQuests,
          table: 'game_event_gameobject_quest',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.eventItems,
          table: 'game_event_npc_vendor',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.spawnPool,
          table: 'game_event_pool',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.seasonalQuests,
          table: 'game_event_seasonal_questrelation',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.prerequisites,
          table: 'game_event_prerequisite',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'gameObject': FoxyFeatureModule(
      primaryTable: 'gameobject',
      filters: [FoxyFilterMessages.sharedGuid, FoxyFilterMessages.creatureName],
      tabs: [
        FoxyFeatureTab(
          label: FoxyTabMessages.addon,
          table: 'gameobject_addon',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.smartaiScripts,
          table: 'smart_scripts',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'gameObjectLootTemplate': FoxyFeatureModule(
      primaryTable: 'gameobject_loot_template',
      filters: [
        FoxyFilterMessages.creatureLootTemplateEntry,
        FoxyFilterMessages.itemExtendedCostName,
      ],
    ),
    'gameObjectTemplate': FoxyFeatureModule(
      primaryTable: 'gameobject_template',
      localeTable: 'gameobject_template_locale',
      filters: [
        FoxyFilterMessages.creatureTemplateEntry,
        FoxyFilterMessages.creatureTemplateName,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyTabMessages.addon,
          table: 'gameobject_template_addon',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.questItems,
          table: 'gameobject_questitem',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.objectLoot,
          table: 'gameobject_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.smartaiScripts,
          table: 'smart_scripts',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.linkedQuests,
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.spawns,
          table: 'gameobject',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'gameTele': FoxyFeatureModule(
      primaryTable: 'game_tele',
      filters: [
        FoxyFilterMessages.dungeonAccessTemplateId,
        FoxyFilterMessages.creatureTemplateName,
        FoxyFilterMessages.gameTeleMapMapnameLangZhCN,
      ],
    ),
    'gemProperty': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_gem_properties',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.gemPropertyEnchantId,
      ],
    ),
    'glyphProperty': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_glyph_properties',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.glyphPropertySpellid,
      ],
    ),
    'gossipMenu': FoxyFeatureModule(
      primaryTable: 'gossip_menu',
      filters: [
        FoxyFilterMessages.gossipMenuMenuid,
        FoxyFilterMessages.gossipMenuText,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyTabMessages.options,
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
        FoxyFilterMessages.gossipMenuOptionMenuid,
        FoxyFilterMessages.gossipMenuOptionOptiontext,
        FoxyFilterMessages.gossipMenuOptionActionmenuid,
      ],
    ),
    'holiday': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_holidays',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.holidayTexturefilename,
      ],
    ),
    'instanceTemplate': FoxyFeatureModule(
      primaryTable: 'instance_template',
      filters: [
        FoxyFilterMessages.areaTriggerMap,
        FoxyFilterMessages.instanceTemplateScript,
      ],
    ),
    'itemDisplayInfo': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_item_display_info',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.itemDisplayInfoModelOrIcon,
      ],
    ),
    'itemEnchantmentTemplate': FoxyFeatureModule(
      primaryTable: 'item_enchantment_template',
      filters: [
        FoxyFilterMessages.creatureTemplateEntry,
        FoxyFilterMessages.itemEnchantmentTemplateEnch,
      ],
    ),
    'itemExtendedCost': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_item_extended_cost',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.itemExtendedCostName,
      ],
    ),
    'itemRandomProperties': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_item_random_properties',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.itemRandomPropertiesNameLangZhCNName,
      ],
    ),
    'itemRandomSuffix': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_item_random_suffix',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.itemRandomSuffixNameLangZhCNInternalname,
      ],
    ),
    'itemSet': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_item_set',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.itemSetNameLangZhCN,
      ],
    ),
    'itemTemplate': FoxyFeatureModule(
      primaryTable: 'item_template',
      localeTable: 'item_template_locale',
      filters: [
        FoxyFilterMessages.creatureTemplateEntry,
        FoxyFilterMessages.creatureTemplateName,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyTabMessages.itemLoot,
          table: 'item_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.prospectingLoot,
          table: 'prospecting_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.millingLoot,
          table: 'milling_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'mailLootTemplate': FoxyFeatureModule(
      primaryTable: 'mail_loot_template',
      filters: [
        FoxyFilterMessages.creatureLootTemplateEntry,
        FoxyFilterMessages.mailLootTemplateSubjectLangZhCN,
        FoxyFilterMessages.itemExtendedCostName,
      ],
    ),
    'npcText': FoxyFeatureModule(
      primaryTable: 'npc_text',
      localeTable: 'npc_text_locale',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.gossipMenuText,
      ],
    ),
    'npcVendor': FoxyFeatureModule(
      primaryTable: 'npc_vendor',
      filters: [
        FoxyFilterMessages.npcVendorEntryName,
        FoxyFilterMessages.npcVendorItemName,
        FoxyFilterMessages.npcVendorExtendedcost,
      ],
    ),
    'pageText': FoxyFeatureModule(
      primaryTable: 'page_text',
      localeTable: 'page_text_locale',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.pageTextText,
      ],
    ),
    'pickpocketingLootTemplate': FoxyFeatureModule(
      primaryTable: 'pickpocketing_loot_template',
      filters: [
        FoxyFilterMessages.creatureLootTemplateEntry,
        FoxyFilterMessages.itemExtendedCostName,
      ],
    ),
    'playerCreateInfo': FoxyFeatureModule(
      primaryTable: 'playercreateinfo',
      filters: [
        FoxyFilterMessages.playerCreateInfoRace,
        FoxyFilterMessages.playerCreateInfoLabelClass,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyTabMessages.actionButtons,
          table: 'playercreateinfo_action',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.startingItems,
          table: 'playercreateinfo_item',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.startingSkills,
          table: 'playercreateinfo_skills',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.customSpells,
          table: 'playercreateinfo_spell_custom',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.loginSpells,
          table: 'playercreateinfo_cast_spell',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'poolTemplate': FoxyFeatureModule(
      primaryTable: 'pool_template',
      filters: [
        FoxyFilterMessages.creatureTemplateEntry,
        FoxyFilterMessages.spellGroupDescription,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyTabMessages.creatures,
          table: 'pool_creature',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.objects,
          table: 'pool_gameobject',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.subpools,
          table: 'pool_pool',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.quests,
          table: 'pool_quest',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'questFactionReward': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_quest_faction_reward',
      filters: [FoxyFilterMessages.broadcastTextId],
    ),
    'questInfo': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_quest_info',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.questInfoInfonameLangZhCN,
      ],
    ),
    'questSort': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_quest_sort',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.questSortSortnameLangZhCN,
      ],
    ),
    'questTemplate': FoxyFeatureModule(
      primaryTable: 'quest_template',
      localeTable: 'quest_template_locale',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.questTemplateLogtitle,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyTabMessages.addon,
          table: 'quest_template_addon',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.offerEmotes,
          table: 'quest_details',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.completionDialogue,
          table: 'quest_request_items',
          localeTable: 'quest_request_items_locale',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.rewardDialogue,
          table: 'quest_offer_reward',
          localeTable: 'quest_offer_reward_locale',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.fetchingNpc,
          table: 'creature_queststarter',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.deliveryNpc,
          table: 'creature_questender',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.startingObjects,
          table: 'gameobject_queststarter',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.endingObjects,
          table: 'gameobject_questender',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'referenceLootTemplate': FoxyFeatureModule(
      primaryTable: 'reference_loot_template',
      filters: [
        FoxyFilterMessages.creatureLootTemplateEntry,
        FoxyFilterMessages.itemExtendedCostName,
      ],
    ),
    'scalingStatDistribution': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_scaling_stat_distribution',
      filters: [FoxyFilterMessages.broadcastTextId],
    ),
    'scalingStatValue': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_scaling_stat_values',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.scalingStatValueCharlevel,
      ],
    ),
    'skillLine': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_skill_line',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.skillLineDisplaynameLangZhCN,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyTabMessages.linkedSpells,
          table: 'foxy.dbc_skill_line_ability',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.raceAndClassRestrictions,
          table: 'foxy.dbc_skill_race_class_info',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'skinningLootTemplate': FoxyFeatureModule(
      primaryTable: 'skinning_loot_template',
      filters: [
        FoxyFilterMessages.creatureLootTemplateEntry,
        FoxyFilterMessages.itemExtendedCostName,
      ],
    ),
    'smartScript': FoxyFeatureModule(
      primaryTable: 'smart_scripts',
      filters: [
        FoxyFilterMessages.smartScriptEntryorguid,
        FoxyFilterMessages.creatureTextComment,
      ],
    ),
    'spell': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_spell',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.itemSetNameLangZhCN,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyTabMessages.bonusCoefficients,
          table: 'spell_bonus_data',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.customAttributes,
          table: 'spell_custom_attr',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.procSettings,
          table: 'spell_proc',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.areaRequirements,
          table: 'spell_area',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.linkedSpells,
          table: 'spell_linked_spell',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.spellRanks,
          table: 'spell_ranks',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: FoxyTabMessages.spellLoot,
          table: 'spell_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'spellGroup': FoxyFeatureModule(
      primaryTable: 'spell_group_stack_rules',
      filters: [
        FoxyFilterMessages.spellGroupGroupId,
        FoxyFilterMessages.spellGroupDescription,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyTabMessages.members,
          table: 'spell_group',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'spellItemEnchantment': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_spell_item_enchantment',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.itemSetNameLangZhCN,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyTabMessages.procSettings,
          table: 'spell_enchant_proc_data',
          kind: FoxyFeatureTabKind.form,
        ),
      ],
    ),
    'talent': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_talent',
      filters: [
        FoxyFilterMessages.broadcastTextId,
        FoxyFilterMessages.talentSpellRank,
      ],
    ),
    'trainer': FoxyFeatureModule(
      primaryTable: 'trainer',
      localeTable: 'trainer_locale',
      filters: [
        FoxyFilterMessages.trainerId,
        FoxyFilterMessages.trainerGreeting,
      ],
      tabs: [
        FoxyFeatureTab(
          label: FoxyTabMessages.taughtSkills,
          table: 'trainer_spell',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'waypointData': FoxyFeatureModule(
      primaryTable: 'waypoint_data',
      filters: [
        FoxyFilterMessages.waypointDataId,
        FoxyFilterMessages.waypointDataPoint,
        FoxyFilterMessages.waypointDataMoveType,
      ],
    ),
  };
}
