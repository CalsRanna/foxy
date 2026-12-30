import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Shared Chinese display names for world and `foxy` tables, consumed by both
/// dashboard activity logs and the agent's `TableCatalog` (`TableInfo.label`).
abstract final class TableDisplayNames {
  static final _labels = <String, FoxyMessage>{
    for (final menu in RouterMenu.modules)
      _stripSchema(menu.primaryTable): menu.title,
    'achievement': RouterMenu.achievement.title,
    'achievement_reward':
        FoxyMetadataMessages.tableDisplayNamesAchievementReward,
    'area_table': RouterMenu.areaTable.title,
    'areatrigger_involvedrelation':
        FoxyMetadataMessages.tableDisplayNamesAreaTriggerInvolvedRelation,
    'areatrigger_tavern':
        FoxyMetadataMessages.tableDisplayNamesAreaTriggerTavern,
    'areatrigger_teleport':
        FoxyMetadataMessages.tableDisplayNamesAreaTriggerTeleport,
    'creature_default_trainer':
        FoxyMetadataMessages.tableDisplayNamesCreatureDefaultTrainer,
    'creature_equip_template':
        FoxyMetadataMessages.tableDisplayNamesCreatureEquipTemplate,
    'creature_formations':
        FoxyMetadataMessages.tableDisplayNamesCreatureFormation,
    'creature_onkill_reputation':
        FoxyMetadataMessages.tableDisplayNamesCreatureOnKillReputation,
    'creature_questender':
        FoxyMetadataMessages.tableDisplayNamesCreatureQuestEnder,
    'creature_questitem':
        FoxyMetadataMessages.tableDisplayNamesCreatureQuestItem,
    'creature_queststarter':
        FoxyMetadataMessages.tableDisplayNamesCreatureQuestStarter,
    'creature_addon': FoxyMetadataMessages.tableDisplayNamesCreatureAddon,
    'creature_movement_override':
        FoxyMetadataMessages.tableDisplayNamesCreatureMovementOverride,
    'creature_template_addon':
        FoxyMetadataMessages.tableDisplayNamesCreatureTemplateAddon,
    'creature_template_model':
        FoxyMetadataMessages.tableDisplayNamesCreatureModelInfo,
    'creature_template_movement':
        FoxyMetadataMessages.tableDisplayNamesCreatureMovement,
    'creature_template_resistance':
        FoxyMetadataMessages.tableDisplayNamesCreatureResistance,
    'creature_template_spell':
        FoxyMetadataMessages.tableDisplayNamesCreatureTemplateSpell,
    'dbc_achievement_criteria':
        FoxyMetadataMessages.tableDisplayNamesAchievementCriteria,
    'dbc_emotes_text_data': FoxyMetadataMessages.tableDisplayNamesEmoteTextData,
    'dbc_skill_line_ability':
        FoxyMetadataMessages.tableDisplayNamesSkillLineAbility,
    'dbc_skill_race_class_info':
        FoxyMetadataMessages.tableDisplayNamesSkillRaceClassInfo,
    'dungeon_access_requirements':
        FoxyMetadataMessages.tableDisplayNamesDungeonAccessRequirements,
    'game_event_creature':
        FoxyMetadataMessages.tableDisplayNamesGameEventCreature,
    'game_event_creature_quest':
        FoxyMetadataMessages.tableDisplayNamesGameEventCreatureQuest,
    'game_event_gameobject':
        FoxyMetadataMessages.tableDisplayNamesGameEventGameObject,
    'game_event_gameobject_quest':
        FoxyMetadataMessages.tableDisplayNamesGameEventGameObjectQuest,
    'game_event_npc_vendor':
        FoxyMetadataMessages.tableDisplayNamesGameEventVendorItem,
    'game_event_pool': FoxyMetadataMessages.tableDisplayNamesGameEventPool,
    'game_event_prerequisite':
        FoxyMetadataMessages.tableDisplayNamesGameEventPrerequisite,
    'game_event_seasonal_questrelation':
        FoxyMetadataMessages.tableDisplayNamesGameEventSeasonalQuest,
    'gameobject_questender':
        FoxyMetadataMessages.tableDisplayNamesGameObjectQuestEnder,
    'gameobject_questitem':
        FoxyMetadataMessages.tableDisplayNamesGameObjectQuestItem,
    'gameobject_queststarter':
        FoxyMetadataMessages.tableDisplayNamesGameObjectQuestStarter,
    'gameobject_addon': FoxyMetadataMessages.tableDisplayNamesGameObjectAddon,
    'gameobject_template_addon':
        FoxyMetadataMessages.tableDisplayNamesGameObjectTemplateAddon,
    'item_loot_template':
        FoxyMetadataMessages.tableDisplayNamesItemLootTemplate,
    'milling_loot_template':
        FoxyMetadataMessages.tableDisplayNamesMillingLootTemplate,
    'playercreateinfo_action':
        FoxyMetadataMessages.tableDisplayNamesPlayerCreateInfoAction,
    'playercreateinfo_cast_spell':
        FoxyMetadataMessages.tableDisplayNamesPlayerCreateInfoSpellCast,
    'playercreateinfo_item':
        FoxyMetadataMessages.tableDisplayNamesPlayerCreateInfoItem,
    'playercreateinfo_skills':
        FoxyMetadataMessages.tableDisplayNamesPlayerCreateInfoSkill,
    'playercreateinfo_spell_custom':
        FoxyMetadataMessages.tableDisplayNamesPlayerCreateInfoSpell,
    'pool_creature': FoxyMetadataMessages.tableDisplayNamesPoolCreature,
    'pool_gameobject': FoxyMetadataMessages.tableDisplayNamesPoolGameObject,
    'pool_pool': FoxyMetadataMessages.tableDisplayNamesPoolSubpool,
    'pool_quest': FoxyMetadataMessages.tableDisplayNamesPoolQuest,
    'prospecting_loot_template':
        FoxyMetadataMessages.tableDisplayNamesProspectingLootTemplate,
    'quest_details': FoxyMetadataMessages.tableDisplayNamesQuestDetails,
    'quest_info': RouterMenu.questInfo.title,
    'quest_offer_reward':
        FoxyMetadataMessages.tableDisplayNamesQuestRewardTexts,
    'quest_request_items':
        FoxyMetadataMessages.tableDisplayNamesQuestOfferReward,
    'quest_sort': RouterMenu.questSort.title,
    'quest_template_addon':
        FoxyMetadataMessages.tableDisplayNamesQuestTemplateAddon,
    'skill_line': RouterMenu.skillLine.title,
    'spell': RouterMenu.spell.title,
    'spell_area': FoxyMetadataMessages.tableDisplayNamesSpellAreaRequirements,
    'spell_bonus_data': FoxyMetadataMessages.tableDisplayNamesSpellBonusData,
    'spell_custom_attr': FoxyMetadataMessages.tableDisplayNamesSpellCustomAttr,
    'spell_enchant_proc_data':
        FoxyMetadataMessages.tableDisplayNamesEnchantmentProcData,
    'spell_group': FoxyMetadataMessages.tableDisplayNamesSpellGroup,
    'spell_item_enchantment': RouterMenu.spellItemEnchantment.title,
    'spell_linked_spell':
        FoxyMetadataMessages.tableDisplayNamesSpellLinkedSpell,
    'spell_loot_template':
        FoxyMetadataMessages.tableDisplayNamesSpellLootTemplate,
    'spell_proc': FoxyMetadataMessages.tableDisplayNamesSpellProc,
    'spell_ranks': FoxyMetadataMessages.tableDisplayNamesSpellRank,
    'trainer_spell': FoxyMetadataMessages.tableDisplayNamesNpcTrainer,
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
