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
        FoxyConstMessages.metadataTableDisplayNamesAchievementReward,
    'area_table': RouterMenu.areaTable.title,
    'areatrigger_involvedrelation':
        FoxyConstMessages.metadataTableDisplayNamesAreaTriggerInvolvedRelation,
    'areatrigger_tavern':
        FoxyConstMessages.metadataTableDisplayNamesAreaTriggerTavern,
    'areatrigger_teleport':
        FoxyConstMessages.metadataTableDisplayNamesAreaTriggerTeleport,
    'creature_default_trainer':
        FoxyConstMessages.metadataTableDisplayNamesCreatureDefaultTrainer,
    'creature_equip_template':
        FoxyConstMessages.metadataTableDisplayNamesCreatureEquipTemplate,
    'creature_formations':
        FoxyConstMessages.metadataTableDisplayNamesCreatureFormation,
    'creature_onkill_reputation':
        FoxyConstMessages.metadataTableDisplayNamesCreatureOnKillReputation,
    'creature_questender':
        FoxyConstMessages.metadataTableDisplayNamesCreatureQuestEnder,
    'creature_questitem':
        FoxyConstMessages.metadataTableDisplayNamesCreatureQuestItem,
    'creature_queststarter':
        FoxyConstMessages.metadataTableDisplayNamesCreatureQuestStarter,
    'creature_addon': FoxyConstMessages.metadataTableDisplayNamesCreatureAddon,
    'creature_movement_override':
        FoxyConstMessages.metadataTableDisplayNamesCreatureMovementOverride,
    'creature_template_addon':
        FoxyConstMessages.metadataTableDisplayNamesCreatureTemplateAddon,
    'creature_template_model':
        FoxyConstMessages.metadataTableDisplayNamesCreatureModelInfo,
    'creature_template_movement':
        FoxyConstMessages.metadataTableDisplayNamesCreatureMovement,
    'creature_template_resistance':
        FoxyConstMessages.metadataTableDisplayNamesCreatureResistance,
    'creature_template_spell':
        FoxyConstMessages.metadataTableDisplayNamesCreatureTemplateSpell,
    'dbc_achievement_criteria':
        FoxyConstMessages.metadataTableDisplayNamesAchievementCriteria,
    'dbc_emotes_text_data':
        FoxyConstMessages.metadataTableDisplayNamesEmoteTextData,
    'dbc_skill_line_ability':
        FoxyConstMessages.metadataTableDisplayNamesSkillLineAbility,
    'dbc_skill_race_class_info':
        FoxyConstMessages.metadataTableDisplayNamesSkillRaceClassInfo,
    'dungeon_access_requirements':
        FoxyConstMessages.metadataTableDisplayNamesDungeonAccessRequirements,
    'game_event_creature':
        FoxyConstMessages.metadataTableDisplayNamesGameEventCreature,
    'game_event_creature_quest':
        FoxyConstMessages.metadataTableDisplayNamesGameEventCreatureQuest,
    'game_event_gameobject':
        FoxyConstMessages.metadataTableDisplayNamesGameEventGameObject,
    'game_event_gameobject_quest':
        FoxyConstMessages.metadataTableDisplayNamesGameEventGameObjectQuest,
    'game_event_npc_vendor':
        FoxyConstMessages.metadataTableDisplayNamesGameEventVendorItem,
    'game_event_pool': FoxyConstMessages.metadataTableDisplayNamesGameEventPool,
    'game_event_prerequisite':
        FoxyConstMessages.metadataTableDisplayNamesGameEventPrerequisite,
    'game_event_seasonal_questrelation':
        FoxyConstMessages.metadataTableDisplayNamesGameEventSeasonalQuest,
    'gameobject_questender':
        FoxyConstMessages.metadataTableDisplayNamesGameObjectQuestEnder,
    'gameobject_questitem':
        FoxyConstMessages.metadataTableDisplayNamesGameObjectQuestItem,
    'gameobject_queststarter':
        FoxyConstMessages.metadataTableDisplayNamesGameObjectQuestStarter,
    'gameobject_addon':
        FoxyConstMessages.metadataTableDisplayNamesGameObjectAddon,
    'gameobject_template_addon':
        FoxyConstMessages.metadataTableDisplayNamesGameObjectTemplateAddon,
    'item_loot_template':
        FoxyConstMessages.metadataTableDisplayNamesItemLootTemplate,
    'milling_loot_template':
        FoxyConstMessages.metadataTableDisplayNamesMillingLootTemplate,
    'playercreateinfo_action':
        FoxyConstMessages.metadataTableDisplayNamesPlayerCreateInfoAction,
    'playercreateinfo_cast_spell':
        FoxyConstMessages.metadataTableDisplayNamesPlayerCreateInfoSpellCast,
    'playercreateinfo_item':
        FoxyConstMessages.metadataTableDisplayNamesPlayerCreateInfoItem,
    'playercreateinfo_skills':
        FoxyConstMessages.metadataTableDisplayNamesPlayerCreateInfoSkill,
    'playercreateinfo_spell_custom':
        FoxyConstMessages.metadataTableDisplayNamesPlayerCreateInfoSpell,
    'pool_creature': FoxyConstMessages.metadataTableDisplayNamesPoolCreature,
    'pool_gameobject':
        FoxyConstMessages.metadataTableDisplayNamesPoolGameObject,
    'pool_pool': FoxyConstMessages.metadataTableDisplayNamesPoolSubpool,
    'pool_quest': FoxyConstMessages.metadataTableDisplayNamesPoolQuest,
    'prospecting_loot_template':
        FoxyConstMessages.metadataTableDisplayNamesProspectingLootTemplate,
    'quest_details': FoxyConstMessages.metadataTableDisplayNamesQuestDetails,
    'quest_info': RouterMenu.questInfo.title,
    'quest_offer_reward':
        FoxyConstMessages.metadataTableDisplayNamesQuestRewardTexts,
    'quest_request_items':
        FoxyConstMessages.metadataTableDisplayNamesQuestOfferReward,
    'quest_sort': RouterMenu.questSort.title,
    'quest_template_addon':
        FoxyConstMessages.metadataTableDisplayNamesQuestTemplateAddon,
    'skill_line': RouterMenu.skillLine.title,
    'spell': RouterMenu.spell.title,
    'spell_area':
        FoxyConstMessages.metadataTableDisplayNamesSpellAreaRequirements,
    'spell_bonus_data':
        FoxyConstMessages.metadataTableDisplayNamesSpellBonusData,
    'spell_custom_attr':
        FoxyConstMessages.metadataTableDisplayNamesSpellCustomAttr,
    'spell_enchant_proc_data':
        FoxyConstMessages.metadataTableDisplayNamesEnchantmentProcData,
    'spell_group': FoxyConstMessages.metadataTableDisplayNamesSpellGroup,
    'spell_item_enchantment': RouterMenu.spellItemEnchantment.title,
    'spell_linked_spell':
        FoxyConstMessages.metadataTableDisplayNamesSpellLinkedSpell,
    'spell_loot_template':
        FoxyConstMessages.metadataTableDisplayNamesSpellLootTemplate,
    'spell_proc': FoxyConstMessages.metadataTableDisplayNamesSpellProc,
    'spell_ranks': FoxyConstMessages.metadataTableDisplayNamesSpellRank,
    'trainer_spell': FoxyConstMessages.metadataTableDisplayNamesNpcTrainer,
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
