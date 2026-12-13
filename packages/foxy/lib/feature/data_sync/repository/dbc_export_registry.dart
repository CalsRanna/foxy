import 'package:foxy/feature/game_data/creature/repository/creature_display_info_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_model_data_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_movement_info_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_spell_data_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/dbc_emote_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/emote_text_data_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/emote_text_repository.dart';
import 'package:foxy/feature/game_data/item/repository/currency_category_repository.dart';
import 'package:foxy/feature/game_data/item/repository/currency_type_repository.dart';
import 'package:foxy/feature/game_data/item/repository/dbc_item_repository.dart';
import 'package:foxy/feature/game_data/item/repository/gem_property_repository.dart';
import 'package:foxy/feature/game_data/item/repository/glyph_property_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_bag_family_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_display_info_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_extended_cost_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_limit_category_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_purchase_group_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_random_properties_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_random_suffix_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_set_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_visual_effect_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_visuals_repository.dart';
import 'package:foxy/feature/game_data/item/repository/scaling_stat_distribution_repository.dart';
import 'package:foxy/feature/game_data/item/repository/scaling_stat_value_repository.dart';
import 'package:foxy/feature/game_data/item/repository/totem_category_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_faction_reward_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_info_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_sort_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/char_title_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/cinematic_sequence_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/light_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/liquid_type_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/lock_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/mail_template_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/map_info_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/sound_ambience_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/sound_provider_preferences_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/taxi_path_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/vehicle_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/zone_intro_music_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/zone_music_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/skill_costs_data_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/skill_line_ability_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/skill_line_category_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/skill_line_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/skill_race_class_info_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/skill_tiers_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_cast_time_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_duration_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_focus_object_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_icon_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_item_enchantment_condition_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_item_enchantment_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_range_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/talent_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/talent_tab_repository.dart';
import 'package:foxy/feature/game_data/world/repository/achievement_category_repository.dart';
import 'package:foxy/feature/game_data/world/repository/achievement_criteria_repository.dart';
import 'package:foxy/feature/game_data/world/repository/achievement_repository.dart';
import 'package:foxy/feature/game_data/world/repository/area_table_repository.dart';
import 'package:foxy/feature/game_data/world/repository/dbc_faction_repository.dart';
import 'package:foxy/feature/game_data/world/repository/dbc_faction_template_repository.dart';
import 'package:foxy/feature/game_data/world/repository/destructible_model_data_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_object_art_kit_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_object_display_info_repository.dart';
import 'package:foxy/feature/game_data/world/repository/holiday_repository.dart';
import 'package:get_it/get_it.dart';

class DbcExportCountResult {
  final int? count;
  final Object? error;

  const DbcExportCountResult.failure(Object value)
    : count = null,
      error = value;
  const DbcExportCountResult.success(int value) : count = value, error = null;

  bool get success => error == null;
}

class DbcExportDelegate {
  final Future<List<Map<String, dynamic>>> Function() loadRows;
  final Future<int> Function() countRows;

  const DbcExportDelegate({required this.loadRows, required this.countRows});

  static DbcExportDelegate typed<T>({
    required Future<List<T>> Function() load,
    required Future<int> Function() count,
    required Map<String, dynamic> Function(T entity) toJson,
  }) {
    return DbcExportDelegate(
      loadRows: () async {
        final rows = (await load()).map(toJson).toList();
        rows.sort((left, right) {
          final leftId = left['ID'];
          final rightId = right['ID'];
          if (leftId is num && rightId is num) {
            return leftId.compareTo(rightId);
          }
          return leftId.toString().compareTo(rightId.toString());
        });
        return rows;
      },
      countRows: count,
    );
  }
}

/// Maps DBC table names to their single-table Repository.
///
/// The Registry only picks the Repository and converts strongly-typed
/// Entities to JSON; it does not write DBC files.
class DbcExportRegistry {
  final Map<String, DbcExportDelegate> _delegates;

  DbcExportRegistry() : _delegates = _buildDelegates(GetIt.instance);

  bool contains(String tableName) => _delegates.containsKey(tableName);

  Future<DbcExportCountResult> countRows(String tableName) async {
    final delegate = _delegates[tableName];
    if (delegate == null) {
      return DbcExportCountResult.failure(
        StateError('unregistered DBC export table: $tableName'),
      );
    }
    try {
      return DbcExportCountResult.success(await delegate.countRows());
    } catch (error) {
      return DbcExportCountResult.failure(error);
    }
  }

  Future<List<Map<String, dynamic>>> loadRows(String tableName) async {
    final delegate = _delegates[tableName];
    if (delegate == null) {
      throw StateError('unregistered DBC export table: $tableName');
    }
    return delegate.loadRows();
  }

  static Map<String, DbcExportDelegate> _buildDelegates(GetIt getIt) {
    final achievement = getIt.get<AchievementRepository>();
    final achievementCategory = getIt.get<AchievementCategoryRepository>();
    final achievementCriteria = getIt.get<AchievementCriteriaRepository>();
    final areaTable = getIt.get<AreaTableRepository>();
    final charTitle = getIt.get<CharTitleRepository>();
    final cinematicSequence = getIt.get<CinematicSequenceRepository>();
    final creatureDisplayInfo = getIt.get<CreatureDisplayInfoRepository>();
    final creatureModelData = getIt.get<CreatureModelDataRepository>();
    final creatureMovementInfo = getIt.get<CreatureMovementInfoRepository>();
    final creatureSpellData = getIt.get<CreatureSpellDataRepository>();
    final currencyType = getIt.get<CurrencyTypeRepository>();
    final currencyCategory = getIt.get<CurrencyCategoryRepository>();
    final destructibleModelData = getIt.get<DestructibleModelDataRepository>();
    final faction = getIt.get<DbcFactionRepository>();
    final factionTemplate = getIt.get<DbcFactionTemplateRepository>();
    final emote = getIt.get<DbcEmoteRepository>();
    final dbcItem = getIt.get<DbcItemRepository>();
    final emoteTextData = getIt.get<EmoteTextDataRepository>();
    final emoteText = getIt.get<EmoteTextRepository>();
    final gemProperty = getIt.get<GemPropertyRepository>();
    final gameObjectArtKit = getIt.get<GameObjectArtKitRepository>();
    final gameObjectDisplayInfo = getIt.get<GameObjectDisplayInfoRepository>();
    final glyphProperty = getIt.get<GlyphPropertyRepository>();
    final holiday = getIt.get<HolidayRepository>();
    final itemDisplayInfo = getIt.get<ItemDisplayInfoRepository>();
    final itemBagFamily = getIt.get<ItemBagFamilyRepository>();
    final itemExtendedCost = getIt.get<ItemExtendedCostRepository>();
    final itemPurchaseGroup = getIt.get<ItemPurchaseGroupRepository>();
    final itemLimitCategory = getIt.get<ItemLimitCategoryRepository>();
    final itemRandomProperties = getIt.get<ItemRandomPropertiesRepository>();
    final itemRandomSuffix = getIt.get<ItemRandomSuffixRepository>();
    final itemSet = getIt.get<ItemSetRepository>();
    final itemVisualEffect = getIt.get<ItemVisualEffectRepository>();
    final itemVisuals = getIt.get<ItemVisualsRepository>();
    final lock = getIt.get<LockRepository>();
    final light = getIt.get<LightRepository>();
    final liquidType = getIt.get<LiquidTypeRepository>();
    final map = getIt.get<MapInfoRepository>();
    final mailTemplate = getIt.get<MailTemplateRepository>();
    final questFactionReward = getIt.get<QuestFactionRewardRepository>();
    final questInfo = getIt.get<QuestInfoRepository>();
    final questSort = getIt.get<QuestSortRepository>();
    final scalingDistribution = getIt.get<ScalingStatDistributionRepository>();
    final scalingValue = getIt.get<ScalingStatValueRepository>();
    final spell = getIt.get<SpellRepository>();
    final skillLine = getIt.get<SkillLineRepository>();
    final skillLineAbility = getIt.get<SkillLineAbilityRepository>();
    final skillLineCategory = getIt.get<SkillLineCategoryRepository>();
    final skillCostsData = getIt.get<SkillCostsDataRepository>();
    final skillTiers = getIt.get<SkillTiersRepository>();
    final skillRaceClassInfo = getIt.get<SkillRaceClassInfoRepository>();
    final soundAmbience = getIt.get<SoundAmbienceRepository>();
    final soundProviderPreferences = getIt
        .get<SoundProviderPreferencesRepository>();
    final spellCastTime = getIt.get<SpellCastTimeRepository>();
    final spellDuration = getIt.get<SpellDurationRepository>();
    final spellFocusObject = getIt.get<SpellFocusObjectRepository>();
    final spellIcon = getIt.get<SpellIconRepository>();
    final spellItemEnchantment = getIt.get<SpellItemEnchantmentRepository>();
    final spellItemEnchantmentCondition = getIt
        .get<SpellItemEnchantmentConditionRepository>();
    final spellRange = getIt.get<SpellRangeRepository>();
    final talent = getIt.get<TalentRepository>();
    final talentTab = getIt.get<TalentTabRepository>();
    final taxiPath = getIt.get<TaxiPathRepository>();
    final totemCategory = getIt.get<TotemCategoryRepository>();
    final vehicle = getIt.get<VehicleRepository>();
    final zoneIntroMusic = getIt.get<ZoneIntroMusicRepository>();
    final zoneMusic = getIt.get<ZoneMusicRepository>();

    return {
      'dbc_achievement': DbcExportDelegate.typed(
        load: achievement.getAchievements,
        count: () => achievement.countAchievements(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_achievement_category': DbcExportDelegate.typed(
        load: achievementCategory.getAchievementCategories,
        count: () => achievementCategory.countAchievementCategories(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_achievement_criteria': DbcExportDelegate.typed(
        load: achievementCriteria.getAllAchievementCriteria,
        count: () => achievementCriteria.countAllAchievementCriteria(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_area_table': DbcExportDelegate.typed(
        load: areaTable.getAreaTables,
        count: () => areaTable.countAreaTables(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_char_titles': DbcExportDelegate.typed(
        load: charTitle.getCharTitles,
        count: () => charTitle.countCharTitles(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_cinematic_sequences': DbcExportDelegate.typed(
        load: cinematicSequence.getCinematicSequences,
        count: () => cinematicSequence.countCinematicSequences(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_creature_display_info': DbcExportDelegate.typed(
        load: creatureDisplayInfo.getCreatureDisplayInfos,
        count: () => creatureDisplayInfo.countCreatureDisplayInfos(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_creature_model_data': DbcExportDelegate.typed(
        load: creatureModelData.getCreatureModelDatas,
        count: () => creatureModelData.countCreatureModelDatas(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_creature_movement_info': DbcExportDelegate.typed(
        load: creatureMovementInfo.getCreatureMovementInfos,
        count: () => creatureMovementInfo.countCreatureMovementInfos(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_creature_spell_data': DbcExportDelegate.typed(
        load: creatureSpellData.getCreatureSpellDatas,
        count: () => creatureSpellData.countCreatureSpellDatas(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_currency_types': DbcExportDelegate.typed(
        load: currencyType.getCurrencyTypes,
        count: () => currencyType.countCurrencyTypes(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_currency_category': DbcExportDelegate.typed(
        load: currencyCategory.getCurrencyCategories,
        count: () => currencyCategory.countCurrencyCategories(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_destructible_model_data': DbcExportDelegate.typed(
        load: destructibleModelData.getDestructibleModelDatas,
        count: () => destructibleModelData.countDestructibleModelDatas(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_emotes_text': DbcExportDelegate.typed(
        load: emoteText.getEmoteTexts,
        count: () => emoteText.countEmoteTexts(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_emotes_text_data': DbcExportDelegate.typed(
        load: emoteTextData.getEmoteTextDatas,
        count: () => emoteTextData.countEmoteTextDatas(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_emotes': DbcExportDelegate.typed(
        load: emote.getDbcEmotes,
        count: () => emote.countDbcEmotes(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_faction': DbcExportDelegate.typed(
        load: faction.getDbcFactions,
        count: () => faction.countDbcFactions(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_faction_template': DbcExportDelegate.typed(
        load: factionTemplate.getDbcFactionTemplates,
        count: () => factionTemplate.countDbcFactionTemplates(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_gem_properties': DbcExportDelegate.typed(
        load: gemProperty.getGemProperties,
        count: () => gemProperty.countGemProperties(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_glyph_properties': DbcExportDelegate.typed(
        load: glyphProperty.getGlyphProperties,
        count: () => glyphProperty.countGlyphProperties(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_game_object_art_kit': DbcExportDelegate.typed(
        load: gameObjectArtKit.getGameObjectArtKits,
        count: () => gameObjectArtKit.countGameObjectArtKits(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_game_object_display_info': DbcExportDelegate.typed(
        load: gameObjectDisplayInfo.getGameObjectDisplayInfos,
        count: () => gameObjectDisplayInfo.countGameObjectDisplayInfos(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_holidays': DbcExportDelegate.typed(
        load: holiday.getHolidays,
        count: () => holiday.countHolidays(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_item_display_info': DbcExportDelegate.typed(
        load: itemDisplayInfo.getItemDisplayInfos,
        count: () => itemDisplayInfo.countItemDisplayInfos(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_item': DbcExportDelegate.typed(
        load: dbcItem.getDbcItems,
        count: () => dbcItem.countDbcItems(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_item_bag_family': DbcExportDelegate.typed(
        load: itemBagFamily.getItemBagFamilies,
        count: itemBagFamily.countItemBagFamilies,
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_item_extended_cost': DbcExportDelegate.typed(
        load: itemExtendedCost.getItemExtendedCosts,
        count: () => itemExtendedCost.countItemExtendedCosts(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_item_purchase_group': DbcExportDelegate.typed(
        load: itemPurchaseGroup.getItemPurchaseGroups,
        count: () => itemPurchaseGroup.countItemPurchaseGroups(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_item_limit_category': DbcExportDelegate.typed(
        load: itemLimitCategory.getItemLimitCategories,
        count: () => itemLimitCategory.countItemLimitCategories(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_item_random_properties': DbcExportDelegate.typed(
        load: itemRandomProperties.getAllItemRandomProperties,
        count: () => itemRandomProperties.countItemRandomProperties(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_item_random_suffix': DbcExportDelegate.typed(
        load: itemRandomSuffix.getItemRandomSuffixes,
        count: () => itemRandomSuffix.countItemRandomSuffixes(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_item_set': DbcExportDelegate.typed(
        load: itemSet.getItemSets,
        count: () => itemSet.countItemSets(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_item_visual_effects': DbcExportDelegate.typed(
        load: itemVisualEffect.getItemVisualEffects,
        count: () => itemVisualEffect.countItemVisualEffects(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_item_visuals': DbcExportDelegate.typed(
        load: itemVisuals.getAllItemVisuals,
        count: () => itemVisuals.countItemVisuals(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_lock': DbcExportDelegate.typed(
        load: lock.getLocks,
        count: () => lock.countLocks(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_light': DbcExportDelegate.typed(
        load: light.getLights,
        count: () => light.countLights(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_liquid_type': DbcExportDelegate.typed(
        load: liquidType.getLiquidTypes,
        count: () => liquidType.countLiquidTypes(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_mail_template': DbcExportDelegate.typed(
        load: mailTemplate.getMailTemplates,
        count: () => mailTemplate.countMailTemplates(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_map': DbcExportDelegate.typed(
        load: map.getMapInfos,
        count: () => map.countMapInfos(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_quest_faction_reward': DbcExportDelegate.typed(
        load: questFactionReward.getQuestFactionRewards,
        count: () => questFactionReward.countQuestFactionRewards(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_quest_info': DbcExportDelegate.typed(
        load: questInfo.getQuestInfos,
        count: () => questInfo.countQuestInfos(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_quest_sort': DbcExportDelegate.typed(
        load: questSort.getQuestSorts,
        count: () => questSort.countQuestSorts(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_scaling_stat_distribution': DbcExportDelegate.typed(
        load: scalingDistribution.getScalingStatDistributions,
        count: () => scalingDistribution.countScalingStatDistributions(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_scaling_stat_values': DbcExportDelegate.typed(
        load: scalingValue.getScalingStatValues,
        count: () => scalingValue.countScalingStatValues(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_spell': DbcExportDelegate.typed(
        load: spell.getSpells,
        count: () => spell.countSpells(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_spell_focus_object': DbcExportDelegate.typed(
        load: spellFocusObject.getSpellFocusObjects,
        count: () => spellFocusObject.countSpellFocusObjects(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_skill_line': DbcExportDelegate.typed(
        load: skillLine.getSkillLines,
        count: () => skillLine.countSkillLines(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_skill_line_ability': DbcExportDelegate.typed(
        load: skillLineAbility.getAllSkillLineAbilities,
        count: () => skillLineAbility.countAllSkillLineAbilities(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_skill_line_category': DbcExportDelegate.typed(
        load: skillLineCategory.getSkillLineCategories,
        count: () => skillLineCategory.countSkillLineCategories(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_skill_costs_data': DbcExportDelegate.typed(
        load: skillCostsData.getSkillCostsDatas,
        count: () => skillCostsData.countSkillCostsDatas(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_skill_tiers': DbcExportDelegate.typed(
        load: skillTiers.getAllSkillTiers,
        count: () => skillTiers.countAllSkillTiers(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_skill_race_class_info': DbcExportDelegate.typed(
        load: skillRaceClassInfo.getSkillRaceClassInfos,
        count: () => skillRaceClassInfo.countAllSkillRaceClassInfos(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_sound_ambience': DbcExportDelegate.typed(
        load: soundAmbience.getSoundAmbiences,
        count: () => soundAmbience.countSoundAmbiences(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_sound_provider_preferences': DbcExportDelegate.typed(
        load: soundProviderPreferences.getAllSoundProviderPreferences,
        count: () => soundProviderPreferences.countSoundProviderPreferences(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_spell_cast_times': DbcExportDelegate.typed(
        load: spellCastTime.getSpellCastTimes,
        count: () => spellCastTime.countSpellCastTimes(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_spell_duration': DbcExportDelegate.typed(
        load: spellDuration.getSpellDurations,
        count: () => spellDuration.countSpellDurations(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_spell_icon': DbcExportDelegate.typed(
        load: spellIcon.getSpellIcons,
        count: () => spellIcon.countSpellIcons(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_spell_item_enchantment': DbcExportDelegate.typed(
        load: spellItemEnchantment.getSpellItemEnchantments,
        count: () => spellItemEnchantment.countSpellItemEnchantments(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_spell_item_enchantment_condition': DbcExportDelegate.typed(
        load: spellItemEnchantmentCondition.getSpellItemEnchantmentConditions,
        count: () =>
            spellItemEnchantmentCondition.countSpellItemEnchantmentConditions(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_spell_range': DbcExportDelegate.typed(
        load: spellRange.getSpellRanges,
        count: () => spellRange.countSpellRanges(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_talent': DbcExportDelegate.typed(
        load: talent.getTalents,
        count: () => talent.countTalents(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_talent_tab': DbcExportDelegate.typed(
        load: talentTab.getTalentTabs,
        count: () => talentTab.countTalentTabs(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_taxi_path': DbcExportDelegate.typed(
        load: taxiPath.getTaxiPaths,
        count: () => taxiPath.countTaxiPaths(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_totem_category': DbcExportDelegate.typed(
        load: totemCategory.getTotemCategories,
        count: () => totemCategory.countTotemCategories(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_vehicle': DbcExportDelegate.typed(
        load: vehicle.getVehicles,
        count: () => vehicle.countVehicles(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_zone_intro_music_table': DbcExportDelegate.typed(
        load: zoneIntroMusic.getZoneIntroMusics,
        count: () => zoneIntroMusic.countZoneIntroMusics(),
        toJson: (entity) => entity.toJson(),
      ),
      'dbc_zone_music': DbcExportDelegate.typed(
        load: zoneMusic.getZoneMusics,
        count: () => zoneMusic.countZoneMusics(),
        toJson: (entity) => entity.toJson(),
      ),
    };
  }
}
