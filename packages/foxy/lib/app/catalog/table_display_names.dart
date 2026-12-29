import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Shared Chinese display names for world and `foxy` tables, consumed by both
/// dashboard activity logs and the agent's `TableCatalog` (`TableInfo.label`).
abstract final class TableDisplayNames {
  static final _labels = <String, String>{
    for (final menu in RouterMenu.modules)
      _stripSchema(menu.primaryTable): menu.title,
    'achievement': RouterMenu.achievement.title,
    'achievement_reward': FoxyDefaults.metadataTableDisplayNamesRewards,
    'area_table': RouterMenu.areaTable.title,
    'areatrigger_involvedrelation':
        FoxyDefaults.metadataTableDisplayNamesTriggerTaskAssociation,
    'areatrigger_tavern': FoxyDefaults.metadataTableDisplayNamesTriggerInn,
    'areatrigger_teleport':
        FoxyDefaults.metadataTableDisplayNamesTriggerTransferTarget,
    'creature_default_trainer':
        FoxyDefaults.metadataTableDisplayNamesBiologicalTrainer,
    'creature_equip_template':
        FoxyDefaults.metadataTableDisplayNamesBiologicalEquipment,
    'creature_formations':
        FoxyDefaults.metadataTableDisplayNamesCreatureFormation,
    'creature_onkill_reputation':
        FoxyDefaults.metadataTableDisplayNamesBiokillingReputation,
    'creature_questender':
        FoxyDefaults.metadataTableDisplayNamesBiologicalDeliveryTasks,
    'creature_questitem':
        FoxyDefaults.metadataTableDisplayNamesBiologicalMissionItems,
    'creature_queststarter':
        FoxyDefaults.metadataTableDisplayNamesBiologicalPickUpMission,
    'creature_addon':
        FoxyDefaults.metadataTableDisplayNamesBioexecutionProperties,
    'creature_movement_override':
        FoxyDefaults.metadataTableDisplayNamesBioexecutionMobileOverwrite,
    'creature_template_addon': FoxyDefaults
        .metadataTableDisplayNamesAdditionalPropertiesForBiologicalTemplates,
    'creature_template_model':
        FoxyDefaults.metadataTableDisplayNamesBiologicalModel,
    'creature_template_movement':
        FoxyDefaults.metadataTableDisplayNamesBiologicalTransportParameters,
    'creature_template_resistance':
        FoxyDefaults.metadataTableDisplayNamesBiologicalResistance,
    'creature_template_spell':
        FoxyDefaults.metadataTableDisplayNamesCreatureSpells,
    'dbc_achievement_criteria':
        FoxyDefaults.metadataTableDisplayNamesConditionsOfAchievement,
    'dbc_emotes_text_data':
        FoxyDefaults.metadataTableDisplayNamesEmoticonTextData,
    'dbc_skill_line_ability':
        FoxyDefaults.metadataTableDisplayNamesSkillsLineAssociationTechnique,
    'dbc_skill_race_class_info': FoxyDefaults
        .metadataTableDisplayNamesSkillLineRacesAndOccupationalRestrictions,
    'dungeon_access_requirements':
        FoxyDefaults.metadataTableDisplayNamesCopyAccessConditions,
    'game_event_creature': FoxyDefaults.metadataTableDisplayNamesEventCreatures,
    'game_event_creature_quest':
        FoxyDefaults.metadataTableDisplayNamesIncidentBiotask,
    'game_event_gameobject': FoxyDefaults.metadataTableDisplayNamesEventObjects,
    'game_event_gameobject_quest':
        FoxyDefaults.metadataTableDisplayNamesEventObjectMission,
    'game_event_npc_vendor': FoxyDefaults.metadataTableDisplayNamesEventItems,
    'game_event_pool':
        FoxyDefaults.metadataTableDisplayNamesSynchronisingFolder,
    'game_event_prerequisite':
        FoxyDefaults.metadataTableDisplayNamesEventPreReliance,
    'game_event_seasonal_questrelation':
        FoxyDefaults.metadataTableDisplayNamesIncidentSeasonTask,
    'gameobject_questender':
        FoxyDefaults.metadataTableDisplayNamesOtherOrganiser,
    'gameobject_questitem':
        FoxyDefaults.metadataTableDisplayNamesOtherOrganiser2,
    'gameobject_queststarter':
        FoxyDefaults.metadataTableDisplayNamesOtherOrganiser3,
    'gameobject_addon': FoxyDefaults
        .metadataTableDisplayNamesAdditionalPropertiesForGameObjectInstances,
    'gameobject_template_addon': FoxyDefaults
        .metadataTableDisplayNamesAdditionalPropertiesForGameObjectTemplates,
    'item_loot_template':
        FoxyDefaults.metadataTableDisplayNamesTheObjectIsTurnedOnAnd,
    'milling_loot_template': FoxyDefaults.metadataTableDisplayNamesMillingLoot,
    'playercreateinfo_action':
        FoxyDefaults.metadataTableDisplayNamesBirthActionStrips,
    'playercreateinfo_cast_spell':
        FoxyDefaults.metadataTableDisplayNamesTheArtOfBirth,
    'playercreateinfo_item': FoxyDefaults.metadataTableDisplayNamesBirthItems,
    'playercreateinfo_skills':
        FoxyDefaults.metadataTableDisplayNamesBirthSkills,
    'playercreateinfo_spell_custom':
        FoxyDefaults.metadataTableDisplayNamesBirthMagic,
    'pool_creature':
        FoxyDefaults.metadataTableDisplayNamesRefreshThePoolBiomember,
    'pool_gameobject':
        FoxyDefaults.metadataTableDisplayNamesRefreshPoolObjectsMembers,
    'pool_pool': FoxyDefaults.metadataTableDisplayNamesRefreshThePoolMembers,
    'pool_quest': FoxyDefaults.metadataTableDisplayNamesRefreshPoolTasks,
    'prospecting_loot_template':
        FoxyDefaults.metadataTableDisplayNamesProspectingLoot,
    'quest_details': FoxyDefaults.metadataTableDisplayNamesMissionDetails,
    'quest_info': RouterMenu.questInfo.title,
    'quest_offer_reward':
        FoxyDefaults.metadataTableDisplayNamesMissionAwardDialogue,
    'quest_request_items':
        FoxyDefaults.metadataTableDisplayNamesMissionDeliveringDialogue,
    'quest_sort': RouterMenu.questSort.title,
    'quest_template_addon':
        FoxyDefaults.metadataTableDisplayNamesOtherOrganiser4,
    'skill_line': RouterMenu.skillLine.title,
    'spell': RouterMenu.spell.title,
    'spell_area': FoxyDefaults.metadataTableDisplayNamesAreaRequirements,
    'spell_bonus_data':
        FoxyDefaults.metadataTableDisplayNamesTherapyPlusCoefficient,
    'spell_custom_attr':
        FoxyDefaults.metadataTableDisplayNamesMagicCustomProperties,
    'spell_enchant_proc_data':
        FoxyDefaults.metadataTableDisplayNamesAuxiliaryTriggerData,
    'spell_group': FoxyDefaults.metadataTableDisplayNamesMagicGroup,
    'spell_item_enchantment': RouterMenu.spellItemEnchantment.title,
    'spell_linked_spell': FoxyDefaults.metadataTableDisplayNamesLinkedSpells,
    'spell_loot_template': FoxyDefaults.metadataTableDisplayNamesSpellLoot,
    'spell_proc':
        FoxyDefaults.metadataTableDisplayNamesConditionSourceTypeSpellProc,
    'spell_ranks': FoxyDefaults.metadataTableDisplayNamesSpellRanks,
    'trainer_spell': FoxyDefaults.metadataTableDisplayNamesTrainerInMagic,
  };

  /// Resolves a Chinese display name for a table or module identifier,
  /// stripping any leading schema qualifier and handling `*_locale` suffixes.
  static String? of(String tableOrModule, {FoxyTexts? texts}) {
    final bare = _stripSchema(tableOrModule);
    final exact = _labels[bare];
    if (exact != null) return texts?.metadata(exact) ?? exact;
    if (bare.endsWith('_locale')) {
      final base = bare.substring(0, bare.length - '_locale'.length);
      final baseLabel = _labels[base];
      if (baseLabel != null) {
        final t = texts ?? FoxyTexts.chinese;
        return t.shared.tableDisplayNames.localize(t.metadata(baseLabel));
      }
    }
    return null;
  }

  static String _stripSchema(String table) {
    final dot = table.lastIndexOf('.');
    return dot == -1 ? table : table.substring(dot + 1);
  }
}
