import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Shared Chinese display names for world and `foxy` tables, consumed by both
/// dashboard activity logs and the agent's `TableCatalog` (`TableInfo.label`).
abstract final class TableDisplayNames {
  static final _labels = <String, FoxyMessage>{
    for (final menu in RouterMenu.modules)
      _stripSchema(menu.primaryTable): menu.title,
    'achievement': RouterMenu.achievement.title,
    'achievement_reward': FoxyMetadataTableMessages.achievementReward,
    'area_table': RouterMenu.areaTable.title,
    'areatrigger_involvedrelation':
        FoxyMetadataTableMessages.areaTriggerInvolvedRelation,
    'areatrigger_tavern': FoxyMetadataTableMessages.areaTriggerTavern,
    'areatrigger_teleport': FoxyMetadataTableMessages.areaTriggerTeleport,
    'creature_default_trainer':
        FoxyMetadataTableMessages.creatureDefaultTrainer,
    'creature_equip_template': FoxyMetadataTableMessages.creatureEquipTemplate,
    'creature_formations': FoxyMetadataTableMessages.creatureFormation,
    'creature_onkill_reputation':
        FoxyMetadataTableMessages.creatureOnKillReputation,
    'creature_questender': FoxyMetadataTableMessages.creatureQuestEnder,
    'creature_questitem': FoxyMetadataTableMessages.creatureQuestItem,
    'creature_queststarter': FoxyMetadataTableMessages.creatureQuestStarter,
    'creature_addon': FoxyMetadataTableMessages.creatureAddon,
    'creature_movement_override':
        FoxyMetadataTableMessages.creatureMovementOverride,
    'creature_template_addon': FoxyMetadataTableMessages.creatureTemplateAddon,
    'creature_template_model': FoxyMetadataTableMessages.creatureModelInfo,
    'creature_template_movement': FoxyMetadataTableMessages.creatureMovement,
    'creature_template_resistance':
        FoxyMetadataTableMessages.creatureResistance,
    'creature_template_spell': FoxyMetadataTableMessages.creatureTemplateSpell,
    'dbc_achievement_criteria': FoxyMetadataTableMessages.achievementCriteria,
    'dbc_emotes_text_data': FoxyMetadataTableMessages.emoteTextData,
    'dbc_skill_line_ability': FoxyMetadataTableMessages.skillLineAbility,
    'dbc_skill_race_class_info': FoxyMetadataTableMessages.skillRaceClassInfo,
    'dungeon_access_requirements':
        FoxyMetadataTableMessages.dungeonAccessRequirements,
    'game_event_creature': FoxyMetadataTableMessages.gameEventCreature,
    'game_event_creature_quest':
        FoxyMetadataTableMessages.gameEventCreatureQuest,
    'game_event_gameobject': FoxyMetadataTableMessages.gameEventGameObject,
    'game_event_gameobject_quest':
        FoxyMetadataTableMessages.gameEventGameObjectQuest,
    'game_event_npc_vendor': FoxyMetadataTableMessages.gameEventVendorItem,
    'game_event_pool': FoxyMetadataTableMessages.gameEventPool,
    'game_event_prerequisite': FoxyMetadataTableMessages.gameEventPrerequisite,
    'game_event_seasonal_questrelation':
        FoxyMetadataTableMessages.gameEventSeasonalQuest,
    'gameobject_questender': FoxyMetadataTableMessages.gameObjectQuestEnder,
    'gameobject_questitem': FoxyMetadataTableMessages.gameObjectQuestItem,
    'gameobject_queststarter': FoxyMetadataTableMessages.gameObjectQuestStarter,
    'gameobject_addon': FoxyMetadataTableMessages.gameObjectAddon,
    'gameobject_template_addon':
        FoxyMetadataTableMessages.gameObjectTemplateAddon,
    'item_loot_template': FoxyMetadataTableMessages.itemLootTemplate,
    'milling_loot_template': FoxyMetadataTableMessages.millingLootTemplate,
    'playercreateinfo_action': FoxyMetadataTableMessages.playerCreateInfoAction,
    'playercreateinfo_cast_spell':
        FoxyMetadataTableMessages.playerCreateInfoSpellCast,
    'playercreateinfo_item': FoxyMetadataTableMessages.playerCreateInfoItem,
    'playercreateinfo_skills': FoxyMetadataTableMessages.playerCreateInfoSkill,
    'playercreateinfo_spell_custom':
        FoxyMetadataTableMessages.playerCreateInfoSpell,
    'pool_creature': FoxyMetadataTableMessages.poolCreature,
    'pool_gameobject': FoxyMetadataTableMessages.poolGameObject,
    'pool_pool': FoxyMetadataTableMessages.poolSubpool,
    'pool_quest': FoxyMetadataTableMessages.poolQuest,
    'prospecting_loot_template':
        FoxyMetadataTableMessages.prospectingLootTemplate,
    'quest_details': FoxyMetadataTableMessages.questDetails,
    'quest_info': RouterMenu.questInfo.title,
    'quest_offer_reward': FoxyMetadataTableMessages.questRewardTexts,
    'quest_request_items': FoxyMetadataTableMessages.questOfferReward,
    'quest_sort': RouterMenu.questSort.title,
    'quest_template_addon': FoxyMetadataTableMessages.questTemplateAddon,
    'skill_line': RouterMenu.skillLine.title,
    'spell': RouterMenu.spell.title,
    'spell_area': FoxyMetadataTableMessages.spellAreaRequirements,
    'spell_bonus_data': FoxyMetadataTableMessages.spellBonusData,
    'spell_custom_attr': FoxyMetadataTableMessages.spellCustomAttr,
    'spell_enchant_proc_data': FoxyMetadataTableMessages.enchantmentProcData,
    'spell_group': FoxyMetadataTableMessages.spellGroup,
    'spell_item_enchantment': RouterMenu.spellItemEnchantment.title,
    'spell_linked_spell': FoxyMetadataTableMessages.spellLinkedSpell,
    'spell_loot_template': FoxyMetadataTableMessages.spellLootTemplate,
    'spell_proc': FoxyMetadataTableMessages.spellProc,
    'spell_ranks': FoxyMetadataTableMessages.spellRank,
    'trainer_spell': FoxyMetadataTableMessages.npcTrainer,
  };

  /// Message for a table or module identifier, stripping any leading schema
  /// qualifier and ignoring any `*_locale` suffix.
  static FoxyMessage? messageOf(String tableOrModule) {
    final bare = _stripSchema(tableOrModule);
    final exact = _labels[bare];
    if (exact != null) return exact;
    if (bare.endsWith('_locale')) {
      final baseLabel =
          _labels[bare.substring(0, bare.length - '_locale'.length)];
      if (baseLabel != null) {
        return FoxyTexts.msg.shared.tableDisplayNames.localize(baseLabel);
      }
    }
    return null;
  }

  /// Resolves a display name for a table or module identifier,
  /// stripping any leading schema qualifier and handling `*_locale` suffixes.
  static String? of(String tableOrModule, {required FoxyTexts texts}) {
    final message = messageOf(tableOrModule);
    if (message == null) return null;
    return texts.resolve(message);
  }

  static String _stripSchema(String table) {
    final dot = table.lastIndexOf('.');
    return dot == -1 ? table : table.substring(dot + 1);
  }
}
