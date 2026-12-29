import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Shared Chinese display names for world and `foxy` tables, consumed by both
/// dashboard activity logs and the agent's `TableCatalog` (`TableInfo.label`).
abstract final class TableDisplayNames {
  static final _labels = <String, FoxyMessage>{
    for (final menu in RouterMenu.modules)
      _stripSchema(menu.primaryTable): menu.title,
    'achievement': RouterMenu.achievement.title,
    'achievement_reward': FoxyMsg.metadataTableDisplayNamesRewards,
    'area_table': RouterMenu.areaTable.title,
    'areatrigger_involvedrelation':
        FoxyMsg.metadataTableDisplayNamesTriggerTaskAssociation,
    'areatrigger_tavern': FoxyMsg.metadataTableDisplayNamesTriggerInn,
    'areatrigger_teleport':
        FoxyMsg.metadataTableDisplayNamesTriggerTransferTarget,
    'creature_default_trainer':
        FoxyMsg.metadataTableDisplayNamesBiologicalTrainer,
    'creature_equip_template':
        FoxyMsg.metadataTableDisplayNamesBiologicalEquipment,
    'creature_formations': FoxyMsg.metadataTableDisplayNamesCreatureFormation,
    'creature_onkill_reputation':
        FoxyMsg.metadataTableDisplayNamesBiokillingReputation,
    'creature_questender':
        FoxyMsg.metadataTableDisplayNamesBiologicalDeliveryTasks,
    'creature_questitem':
        FoxyMsg.metadataTableDisplayNamesBiologicalMissionItems,
    'creature_queststarter':
        FoxyMsg.metadataTableDisplayNamesBiologicalPickUpMission,
    'creature_addon': FoxyMsg.metadataTableDisplayNamesBioexecutionProperties,
    'creature_movement_override':
        FoxyMsg.metadataTableDisplayNamesBioexecutionMobileOverwrite,
    'creature_template_addon': FoxyMsg
        .metadataTableDisplayNamesAdditionalPropertiesForBiologicalTemplates,
    'creature_template_model': FoxyMsg.metadataTableDisplayNamesBiologicalModel,
    'creature_template_movement':
        FoxyMsg.metadataTableDisplayNamesBiologicalTransportParameters,
    'creature_template_resistance':
        FoxyMsg.metadataTableDisplayNamesBiologicalResistance,
    'creature_template_spell': FoxyMsg.metadataTableDisplayNamesCreatureSpells,
    'dbc_achievement_criteria':
        FoxyMsg.metadataTableDisplayNamesConditionsOfAchievement,
    'dbc_emotes_text_data': FoxyMsg.metadataTableDisplayNamesEmoticonTextData,
    'dbc_skill_line_ability':
        FoxyMsg.metadataTableDisplayNamesSkillsLineAssociationTechnique,
    'dbc_skill_race_class_info': FoxyMsg
        .metadataTableDisplayNamesSkillLineRacesAndOccupationalRestrictions,
    'dungeon_access_requirements':
        FoxyMsg.metadataTableDisplayNamesCopyAccessConditions,
    'game_event_creature': FoxyMsg.metadataTableDisplayNamesEventCreatures,
    'game_event_creature_quest':
        FoxyMsg.metadataTableDisplayNamesIncidentBiotask,
    'game_event_gameobject': FoxyMsg.metadataTableDisplayNamesEventObjects,
    'game_event_gameobject_quest':
        FoxyMsg.metadataTableDisplayNamesEventObjectMission,
    'game_event_npc_vendor': FoxyMsg.metadataTableDisplayNamesEventItems,
    'game_event_pool': FoxyMsg.metadataTableDisplayNamesSynchronisingFolder,
    'game_event_prerequisite':
        FoxyMsg.metadataTableDisplayNamesEventPreReliance,
    'game_event_seasonal_questrelation':
        FoxyMsg.metadataTableDisplayNamesIncidentSeasonTask,
    'gameobject_questender': FoxyMsg.metadataTableDisplayNamesOtherOrganiser,
    'gameobject_questitem': FoxyMsg.metadataTableDisplayNamesOtherOrganiser2,
    'gameobject_queststarter': FoxyMsg.metadataTableDisplayNamesOtherOrganiser3,
    'gameobject_addon': FoxyMsg
        .metadataTableDisplayNamesAdditionalPropertiesForGameObjectInstances,
    'gameobject_template_addon': FoxyMsg
        .metadataTableDisplayNamesAdditionalPropertiesForGameObjectTemplates,
    'item_loot_template':
        FoxyMsg.metadataTableDisplayNamesTheObjectIsTurnedOnAnd,
    'milling_loot_template': FoxyMsg.metadataTableDisplayNamesMillingLoot,
    'playercreateinfo_action':
        FoxyMsg.metadataTableDisplayNamesBirthActionStrips,
    'playercreateinfo_cast_spell':
        FoxyMsg.metadataTableDisplayNamesTheArtOfBirth,
    'playercreateinfo_item': FoxyMsg.metadataTableDisplayNamesBirthItems,
    'playercreateinfo_skills': FoxyMsg.metadataTableDisplayNamesBirthSkills,
    'playercreateinfo_spell_custom':
        FoxyMsg.metadataTableDisplayNamesBirthMagic,
    'pool_creature': FoxyMsg.metadataTableDisplayNamesRefreshThePoolBiomember,
    'pool_gameobject':
        FoxyMsg.metadataTableDisplayNamesRefreshPoolObjectsMembers,
    'pool_pool': FoxyMsg.metadataTableDisplayNamesRefreshThePoolMembers,
    'pool_quest': FoxyMsg.metadataTableDisplayNamesRefreshPoolTasks,
    'prospecting_loot_template':
        FoxyMsg.metadataTableDisplayNamesProspectingLoot,
    'quest_details': FoxyMsg.metadataTableDisplayNamesMissionDetails,
    'quest_info': RouterMenu.questInfo.title,
    'quest_offer_reward': FoxyMsg.metadataTableDisplayNamesMissionAwardDialogue,
    'quest_request_items':
        FoxyMsg.metadataTableDisplayNamesMissionDeliveringDialogue,
    'quest_sort': RouterMenu.questSort.title,
    'quest_template_addon': FoxyMsg.metadataTableDisplayNamesOtherOrganiser4,
    'skill_line': RouterMenu.skillLine.title,
    'spell': RouterMenu.spell.title,
    'spell_area': FoxyMsg.metadataTableDisplayNamesAreaRequirements,
    'spell_bonus_data': FoxyMsg.metadataTableDisplayNamesTherapyPlusCoefficient,
    'spell_custom_attr': FoxyMsg.metadataTableDisplayNamesMagicCustomProperties,
    'spell_enchant_proc_data':
        FoxyMsg.metadataTableDisplayNamesAuxiliaryTriggerData,
    'spell_group': FoxyMsg.metadataTableDisplayNamesMagicGroup,
    'spell_item_enchantment': RouterMenu.spellItemEnchantment.title,
    'spell_linked_spell': FoxyMsg.metadataTableDisplayNamesLinkedSpells,
    'spell_loot_template': FoxyMsg.metadataTableDisplayNamesSpellLoot,
    'spell_proc': FoxyMsg.metadataTableDisplayNamesConditionSourceTypeSpellProc,
    'spell_ranks': FoxyMsg.metadataTableDisplayNamesSpellRanks,
    'trainer_spell': FoxyMsg.metadataTableDisplayNamesTrainerInMagic,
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
