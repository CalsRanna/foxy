import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Shared Chinese display names for world and `foxy` tables, consumed by both
/// dashboard activity logs and the agent's `TableCatalog` (`TableInfo.label`).
abstract final class TableDisplayNames {
  static final _labels = <String, FoxyMessage>{
    for (final menu in RouterMenu.modules)
      _stripSchema(menu.primaryTable): menu.title,
    'achievement': RouterMenu.achievement.title,
    'achievement_reward': FoxyMsg.metadataTableDisplayNamesAchievementReward,
    'area_table': RouterMenu.areaTable.title,
    'areatrigger_involvedrelation':
        FoxyMsg.metadataTableDisplayNamesAreaTriggerInvolvedRelation,
    'areatrigger_tavern': FoxyMsg.metadataTableDisplayNamesAreaTriggerTavern,
    'areatrigger_teleport':
        FoxyMsg.metadataTableDisplayNamesAreaTriggerTeleport,
    'creature_default_trainer':
        FoxyMsg.metadataTableDisplayNamesCreatureDefaultTrainer,
    'creature_equip_template':
        FoxyMsg.metadataTableDisplayNamesCreatureEquipTemplate,
    'creature_formations': FoxyMsg.metadataTableDisplayNamesCreatureFormation,
    'creature_onkill_reputation':
        FoxyMsg.metadataTableDisplayNamesCreatureOnKillReputation,
    'creature_questender': FoxyMsg.metadataTableDisplayNamesCreatureQuestEnder,
    'creature_questitem': FoxyMsg.metadataTableDisplayNamesCreatureQuestItem,
    'creature_queststarter':
        FoxyMsg.metadataTableDisplayNamesCreatureQuestStarter,
    'creature_addon': FoxyMsg.metadataTableDisplayNamesCreatureAddon,
    'creature_movement_override':
        FoxyMsg.metadataTableDisplayNamesCreatureMovementOverride,
    'creature_template_addon':
        FoxyMsg.metadataTableDisplayNamesCreatureTemplateAddon,
    'creature_template_model':
        FoxyMsg.metadataTableDisplayNamesCreatureModelInfo,
    'creature_template_movement':
        FoxyMsg.metadataTableDisplayNamesCreatureMovement,
    'creature_template_resistance':
        FoxyMsg.metadataTableDisplayNamesCreatureResistance,
    'creature_template_spell':
        FoxyMsg.metadataTableDisplayNamesCreatureTemplateSpell,
    'dbc_achievement_criteria':
        FoxyMsg.metadataTableDisplayNamesAchievementCriteria,
    'dbc_emotes_text_data': FoxyMsg.metadataTableDisplayNamesEmoteTextData,
    'dbc_skill_line_ability': FoxyMsg.metadataTableDisplayNamesSkillLineAbility,
    'dbc_skill_race_class_info':
        FoxyMsg.metadataTableDisplayNamesSkillRaceClassInfo,
    'dungeon_access_requirements':
        FoxyMsg.metadataTableDisplayNamesDungeonAccessRequirements,
    'game_event_creature': FoxyMsg.metadataTableDisplayNamesGameEventCreature,
    'game_event_creature_quest':
        FoxyMsg.metadataTableDisplayNamesGameEventCreatureQuest,
    'game_event_gameobject':
        FoxyMsg.metadataTableDisplayNamesGameEventGameObject,
    'game_event_gameobject_quest':
        FoxyMsg.metadataTableDisplayNamesGameEventGameObjectQuest,
    'game_event_npc_vendor':
        FoxyMsg.metadataTableDisplayNamesGameEventVendorItem,
    'game_event_pool': FoxyMsg.metadataTableDisplayNamesGameEventPool,
    'game_event_prerequisite':
        FoxyMsg.metadataTableDisplayNamesGameEventPrerequisite,
    'game_event_seasonal_questrelation':
        FoxyMsg.metadataTableDisplayNamesGameEventSeasonalQuest,
    'gameobject_questender':
        FoxyMsg.metadataTableDisplayNamesGameObjectQuestEnder,
    'gameobject_questitem':
        FoxyMsg.metadataTableDisplayNamesGameObjectQuestItem,
    'gameobject_queststarter':
        FoxyMsg.metadataTableDisplayNamesGameObjectQuestStarter,
    'gameobject_addon': FoxyMsg.metadataTableDisplayNamesGameObjectAddon,
    'gameobject_template_addon':
        FoxyMsg.metadataTableDisplayNamesGameObjectTemplateAddon,
    'item_loot_template': FoxyMsg.metadataTableDisplayNamesItemLootTemplate,
    'milling_loot_template':
        FoxyMsg.metadataTableDisplayNamesMillingLootTemplate,
    'playercreateinfo_action':
        FoxyMsg.metadataTableDisplayNamesPlayerCreateInfoAction,
    'playercreateinfo_cast_spell':
        FoxyMsg.metadataTableDisplayNamesPlayerCreateInfoSpellCast,
    'playercreateinfo_item':
        FoxyMsg.metadataTableDisplayNamesPlayerCreateInfoItem,
    'playercreateinfo_skills':
        FoxyMsg.metadataTableDisplayNamesPlayerCreateInfoSkill,
    'playercreateinfo_spell_custom':
        FoxyMsg.metadataTableDisplayNamesPlayerCreateInfoSpell,
    'pool_creature': FoxyMsg.metadataTableDisplayNamesPoolCreature,
    'pool_gameobject': FoxyMsg.metadataTableDisplayNamesPoolGameObject,
    'pool_pool': FoxyMsg.metadataTableDisplayNamesPoolSubpool,
    'pool_quest': FoxyMsg.metadataTableDisplayNamesPoolQuest,
    'prospecting_loot_template':
        FoxyMsg.metadataTableDisplayNamesProspectingLootTemplate,
    'quest_details': FoxyMsg.metadataTableDisplayNamesQuestDetails,
    'quest_info': RouterMenu.questInfo.title,
    'quest_offer_reward': FoxyMsg.metadataTableDisplayNamesQuestRewardTexts,
    'quest_request_items': FoxyMsg.metadataTableDisplayNamesQuestOfferReward,
    'quest_sort': RouterMenu.questSort.title,
    'quest_template_addon': FoxyMsg.metadataTableDisplayNamesQuestTemplateAddon,
    'skill_line': RouterMenu.skillLine.title,
    'spell': RouterMenu.spell.title,
    'spell_area': FoxyMsg.metadataTableDisplayNamesSpellAreaRequirements,
    'spell_bonus_data': FoxyMsg.metadataTableDisplayNamesSpellBonusData,
    'spell_custom_attr': FoxyMsg.metadataTableDisplayNamesSpellCustomAttr,
    'spell_enchant_proc_data':
        FoxyMsg.metadataTableDisplayNamesEnchantmentProcData,
    'spell_group': FoxyMsg.metadataTableDisplayNamesSpellGroup,
    'spell_item_enchantment': RouterMenu.spellItemEnchantment.title,
    'spell_linked_spell': FoxyMsg.metadataTableDisplayNamesSpellLinkedSpell,
    'spell_loot_template': FoxyMsg.metadataTableDisplayNamesSpellLootTemplate,
    'spell_proc': FoxyMsg.metadataTableDisplayNamesSpellProc,
    'spell_ranks': FoxyMsg.metadataTableDisplayNamesSpellRank,
    'trainer_spell': FoxyMsg.metadataTableDisplayNamesNpcTrainer,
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
  static String? of(String tableOrModule, {FoxyTexts? texts}) {
    final message = messageOf(tableOrModule);
    if (message == null) return null;
    return (texts ?? FoxyTexts.chinese).resolve(message);
  }

  static String _stripSchema(String table) {
    final dot = table.lastIndexOf('.');
    return dot == -1 ? table : table.substring(dot + 1);
  }
}
