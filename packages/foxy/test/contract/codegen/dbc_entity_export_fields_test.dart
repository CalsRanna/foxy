import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_display_info_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_model_data_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_movement_info_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_spell_data_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/dbc_emote_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/emote_text_data_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/emote_text_entity.dart';
import 'package:foxy/feature/game_data/item/entity/currency_category_entity.dart';
import 'package:foxy/feature/game_data/item/entity/currency_type_entity.dart';
import 'package:foxy/feature/game_data/item/entity/dbc_item_entity.dart';
import 'package:foxy/feature/game_data/item/entity/gem_property_entity.dart';
import 'package:foxy/feature/game_data/item/entity/glyph_property_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_bag_family_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_display_info_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_extended_cost_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_limit_category_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_purchase_group_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_random_properties_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_random_suffix_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_set_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_visual_effect_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_visuals_entity.dart';
import 'package:foxy/feature/game_data/item/entity/scaling_stat_distribution_entity.dart';
import 'package:foxy/feature/game_data/item/entity/scaling_stat_value_entity.dart';
import 'package:foxy/feature/game_data/item/entity/totem_category_entity.dart';
import 'package:foxy/feature/game_data/quest/entity/quest_faction_reward_entity.dart';
import 'package:foxy/feature/game_data/quest/entity/quest_info_entity.dart';
import 'package:foxy/feature/game_data/quest/entity/quest_sort_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/char_title_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/cinematic_sequence_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/light_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/liquid_type_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/lock_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/mail_template_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/map_info_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/sound_ambience_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/sound_provider_preferences_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/taxi_path_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/vehicle_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/zone_intro_music_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/zone_music_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/skill_costs_data_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/skill_line_ability_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/skill_line_category_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/skill_line_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/skill_race_class_info_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/skill_tiers_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_cast_time_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_duration_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_focus_object_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_icon_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_item_enchantment_condition_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_item_enchantment_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_range_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/talent_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/talent_tab_entity.dart';
import 'package:foxy/feature/game_data/world/entity/achievement_category_entity.dart';
import 'package:foxy/feature/game_data/world/entity/achievement_criteria_entity.dart';
import 'package:foxy/feature/game_data/world/entity/achievement_entity.dart';
import 'package:foxy/feature/game_data/world/entity/area_table_entity.dart';
import 'package:foxy/feature/game_data/world/entity/dbc_faction_entity.dart';
import 'package:foxy/feature/game_data/world/entity/dbc_faction_template_entity.dart';
import 'package:foxy/feature/game_data/world/entity/destructible_model_data_entity.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_art_kit_entity.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_display_info_entity.dart';
import 'package:foxy/feature/game_data/world/entity/holiday_entity.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:warcrafty/warcrafty.dart';

void main() {
  test(
    'Default serialization covers all required fields for every DBC table',
    () {
      for (final definition in DbcDefinitions.all) {
        final json = _emptyEntityJson(definition.tableName);
        final missing = <String>[];
        for (final field in definition.schema.fields) {
          if (field.type.isSkip || field.type == FieldType.sort) continue;
          if (!json.containsKey(field.name)) missing.add(field.name);
        }
        expect(
          missing,
          isEmpty,
          reason: '${definition.tableName} 缺少: ${missing.join(', ')}',
        );
      }
    },
  );

  test('DBC serialization and deserialization preserve field values for every table', () {
    expect(
      DbcDefinitions.all.map((definition) => definition.tableName),
      unorderedEquals(_roundTrips.keys),
    );
    for (final definition in DbcDefinitions.all) {
      final sample = _sampleRow(definition);
      final json = _roundTrips[definition.tableName]!(sample);
      for (final field in definition.schema.fields) {
        if (field.type.isSkip || field.type == FieldType.sort) continue;
        expect(
          json[field.name],
          sample[field.name],
          reason: '${definition.tableName}.${field.name}',
        );
      }
    }
  });
}

final _roundTrips =
    <String, Map<String, dynamic> Function(Map<String, dynamic>)>{
      'dbc_achievement': (row) => AchievementEntity.fromJson(row).toJson(),
      'dbc_achievement_category': (row) =>
          AchievementCategoryEntity.fromJson(row).toJson(),
      'dbc_achievement_criteria': (row) =>
          AchievementCriteriaEntity.fromJson(row).toJson(),
      'dbc_area_table': (row) => AreaTableEntity.fromJson(row).toJson(),
      'dbc_char_titles': (row) => CharTitleEntity.fromJson(row).toJson(),
      'dbc_cinematic_sequences': (row) =>
          CinematicSequenceEntity.fromJson(row).toJson(),
      'dbc_creature_display_info': (row) =>
          CreatureDisplayInfoEntity.fromJson(row).toJson(),
      'dbc_creature_model_data': (row) =>
          CreatureModelDataEntity.fromJson(row).toJson(),
      'dbc_creature_movement_info': (row) =>
          CreatureMovementInfoEntity.fromJson(row).toJson(),
      'dbc_creature_spell_data': (row) =>
          CreatureSpellDataEntity.fromJson(row).toJson(),
      'dbc_currency_types': (row) => CurrencyTypeEntity.fromJson(row).toJson(),
      'dbc_currency_category': (row) =>
          CurrencyCategoryEntity.fromJson(row).toJson(),
      'dbc_destructible_model_data': (row) =>
          DestructibleModelDataEntity.fromJson(row).toJson(),
      'dbc_emotes_text': (row) => EmoteTextEntity.fromJson(row).toJson(),
      'dbc_emotes_text_data': (row) =>
          EmoteTextDataEntity.fromJson(row).toJson(),
      'dbc_emotes': (row) => DbcEmoteEntity.fromJson(row).toJson(),
      'dbc_faction': (row) => DbcFactionEntity.fromJson(row).toJson(),
      'dbc_faction_template': (row) =>
          DbcFactionTemplateEntity.fromJson(row).toJson(),
      'dbc_gem_properties': (row) => GemPropertyEntity.fromJson(row).toJson(),
      'dbc_glyph_properties': (row) =>
          GlyphPropertyEntity.fromJson(row).toJson(),
      'dbc_game_object_art_kit': (row) =>
          GameObjectArtKitEntity.fromJson(row).toJson(),
      'dbc_game_object_display_info': (row) =>
          GameObjectDisplayInfoEntity.fromJson(row).toJson(),
      'dbc_holidays': (row) => HolidayEntity.fromJson(row).toJson(),
      'dbc_item_display_info': (row) =>
          ItemDisplayInfoEntity.fromJson(row).toJson(),
      'dbc_item': (row) => DbcItemEntity.fromJson(row).toJson(),
      'dbc_item_bag_family': (row) =>
          ItemBagFamilyEntity.fromJson(row).toJson(),
      'dbc_item_extended_cost': (row) =>
          ItemExtendedCostEntity.fromJson(row).toJson(),
      'dbc_item_purchase_group': (row) =>
          ItemPurchaseGroupEntity.fromJson(row).toJson(),
      'dbc_item_limit_category': (row) =>
          ItemLimitCategoryEntity.fromJson(row).toJson(),
      'dbc_item_random_properties': (row) =>
          ItemRandomPropertiesEntity.fromJson(row).toJson(),
      'dbc_item_random_suffix': (row) =>
          ItemRandomSuffixEntity.fromJson(row).toJson(),
      'dbc_item_set': (row) => ItemSetEntity.fromJson(row).toJson(),
      'dbc_item_visual_effects': (row) =>
          ItemVisualEffectEntity.fromJson(row).toJson(),
      'dbc_item_visuals': (row) => ItemVisualsEntity.fromJson(row).toJson(),
      'dbc_lock': (row) => LockEntity.fromJson(row).toJson(),
      'dbc_light': (row) => LightEntity.fromJson(row).toJson(),
      'dbc_liquid_type': (row) => LiquidTypeEntity.fromJson(row).toJson(),
      'dbc_mail_template': (row) => MailTemplateEntity.fromJson(row).toJson(),
      'dbc_map': (row) => MapInfoEntity.fromJson(row).toJson(),
      'dbc_quest_faction_reward': (row) =>
          QuestFactionRewardEntity.fromJson(row).toJson(),
      'dbc_quest_info': (row) => QuestInfoEntity.fromJson(row).toJson(),
      'dbc_quest_sort': (row) => QuestSortEntity.fromJson(row).toJson(),
      'dbc_scaling_stat_distribution': (row) =>
          ScalingStatDistributionEntity.fromJson(row).toJson(),
      'dbc_scaling_stat_values': (row) =>
          ScalingStatValueEntity.fromJson(row).toJson(),
      'dbc_spell': (row) => SpellEntity.fromJson(row).toJson(),
      'dbc_spell_cast_times': (row) =>
          SpellCastTimeEntity.fromJson(row).toJson(),
      'dbc_spell_focus_object': (row) =>
          SpellFocusObjectEntity.fromJson(row).toJson(),
      'dbc_spell_duration': (row) => SpellDurationEntity.fromJson(row).toJson(),
      'dbc_spell_icon': (row) => SpellIconEntity.fromJson(row).toJson(),
      'dbc_spell_item_enchantment': (row) =>
          SpellItemEnchantmentEntity.fromJson(row).toJson(),
      'dbc_spell_item_enchantment_condition': (row) =>
          SpellItemEnchantmentConditionEntity.fromJson(row).toJson(),
      'dbc_spell_range': (row) => SpellRangeEntity.fromJson(row).toJson(),
      'dbc_skill_line': (row) => SkillLineEntity.fromJson(row).toJson(),
      'dbc_skill_line_ability': (row) =>
          SkillLineAbilityEntity.fromJson(row).toJson(),
      'dbc_skill_line_category': (row) =>
          SkillLineCategoryEntity.fromJson(row).toJson(),
      'dbc_skill_costs_data': (row) =>
          SkillCostsDataEntity.fromJson(row).toJson(),
      'dbc_skill_tiers': (row) => SkillTiersEntity.fromJson(row).toJson(),
      'dbc_skill_race_class_info': (row) =>
          SkillRaceClassInfoEntity.fromJson(row).toJson(),
      'dbc_sound_ambience': (row) => SoundAmbienceEntity.fromJson(row).toJson(),
      'dbc_sound_provider_preferences': (row) =>
          SoundProviderPreferencesEntity.fromJson(row).toJson(),
      'dbc_talent': (row) => TalentEntity.fromJson(row).toJson(),
      'dbc_talent_tab': (row) => TalentTabEntity.fromJson(row).toJson(),
      'dbc_taxi_path': (row) => TaxiPathEntity.fromJson(row).toJson(),
      'dbc_totem_category': (row) => TotemCategoryEntity.fromJson(row).toJson(),
      'dbc_vehicle': (row) => VehicleEntity.fromJson(row).toJson(),
      'dbc_zone_intro_music_table': (row) =>
          ZoneIntroMusicEntity.fromJson(row).toJson(),
      'dbc_zone_music': (row) => ZoneMusicEntity.fromJson(row).toJson(),
    };

Map<String, dynamic> _emptyEntityJson(String tableName) {
  return switch (tableName) {
    'dbc_achievement' => const AchievementEntity().toJson(),
    'dbc_achievement_category' => const AchievementCategoryEntity().toJson(),
    'dbc_achievement_criteria' => const AchievementCriteriaEntity().toJson(),
    'dbc_area_table' => const AreaTableEntity().toJson(),
    'dbc_char_titles' => const CharTitleEntity().toJson(),
    'dbc_cinematic_sequences' => const CinematicSequenceEntity().toJson(),
    'dbc_creature_display_info' => const CreatureDisplayInfoEntity().toJson(),
    'dbc_creature_model_data' => const CreatureModelDataEntity().toJson(),
    'dbc_creature_movement_info' => const CreatureMovementInfoEntity().toJson(),
    'dbc_creature_spell_data' => const CreatureSpellDataEntity().toJson(),
    'dbc_currency_types' => const CurrencyTypeEntity().toJson(),
    'dbc_currency_category' => const CurrencyCategoryEntity().toJson(),
    'dbc_destructible_model_data' =>
      const DestructibleModelDataEntity().toJson(),
    'dbc_emotes_text' => const EmoteTextEntity().toJson(),
    'dbc_emotes_text_data' => const EmoteTextDataEntity().toJson(),
    'dbc_emotes' => const DbcEmoteEntity().toJson(),
    'dbc_faction' => const DbcFactionEntity().toJson(),
    'dbc_faction_template' => const DbcFactionTemplateEntity().toJson(),
    'dbc_gem_properties' => const GemPropertyEntity().toJson(),
    'dbc_glyph_properties' => const GlyphPropertyEntity().toJson(),
    'dbc_game_object_art_kit' => const GameObjectArtKitEntity().toJson(),
    'dbc_game_object_display_info' =>
      const GameObjectDisplayInfoEntity().toJson(),
    'dbc_holidays' => HolidayEntity.fromJson(
      _schemaDefaults(tableName),
    ).toJson(),
    'dbc_item_display_info' => const ItemDisplayInfoEntity().toJson(),
    'dbc_item' => DbcItemEntity.fromJson(_schemaDefaults(tableName)).toJson(),
    'dbc_item_bag_family' => ItemBagFamilyEntity.fromJson(
      _schemaDefaults(tableName),
    ).toJson(),
    'dbc_item_extended_cost' => const ItemExtendedCostEntity().toJson(),
    'dbc_item_purchase_group' => const ItemPurchaseGroupEntity().toJson(),
    'dbc_item_limit_category' => ItemLimitCategoryEntity.fromJson(
      _schemaDefaults(tableName),
    ).toJson(),
    'dbc_item_random_properties' => const ItemRandomPropertiesEntity().toJson(),
    'dbc_item_random_suffix' => const ItemRandomSuffixEntity().toJson(),
    'dbc_item_set' => const ItemSetEntity().toJson(),
    'dbc_item_visual_effects' => const ItemVisualEffectEntity().toJson(),
    'dbc_item_visuals' => const ItemVisualsEntity().toJson(),
    'dbc_lock' => const LockEntity().toJson(),
    'dbc_light' => const LightEntity().toJson(),
    'dbc_liquid_type' => const LiquidTypeEntity().toJson(),
    'dbc_mail_template' => const MailTemplateEntity().toJson(),
    'dbc_map' => const MapInfoEntity().toJson(),
    'dbc_quest_faction_reward' => const QuestFactionRewardEntity().toJson(),
    'dbc_quest_info' => const QuestInfoEntity().toJson(),
    'dbc_quest_sort' => const QuestSortEntity().toJson(),
    'dbc_scaling_stat_distribution' =>
      const ScalingStatDistributionEntity().toJson(),
    'dbc_scaling_stat_values' => const ScalingStatValueEntity().toJson(),
    'dbc_spell' => const SpellEntity().toJson(),
    'dbc_spell_cast_times' => const SpellCastTimeEntity().toJson(),
    'dbc_spell_focus_object' => const SpellFocusObjectEntity().toJson(),
    'dbc_spell_duration' => const SpellDurationEntity().toJson(),
    'dbc_spell_icon' => const SpellIconEntity().toJson(),
    'dbc_spell_item_enchantment' => const SpellItemEnchantmentEntity().toJson(),
    'dbc_spell_item_enchantment_condition' =>
      const SpellItemEnchantmentConditionEntity().toJson(),
    'dbc_spell_range' => const SpellRangeEntity().toJson(),
    'dbc_skill_line' => const SkillLineEntity().toJson(),
    'dbc_skill_line_ability' => const SkillLineAbilityEntity().toJson(),
    'dbc_skill_line_category' => const SkillLineCategoryEntity().toJson(),
    'dbc_skill_costs_data' => const SkillCostsDataEntity().toJson(),
    'dbc_skill_tiers' => const SkillTiersEntity().toJson(),
    'dbc_skill_race_class_info' => const SkillRaceClassInfoEntity().toJson(),
    'dbc_sound_ambience' => const SoundAmbienceEntity().toJson(),
    'dbc_sound_provider_preferences' =>
      const SoundProviderPreferencesEntity().toJson(),
    'dbc_talent' => const TalentEntity().toJson(),
    'dbc_talent_tab' => const TalentTabEntity().toJson(),
    'dbc_taxi_path' => const TaxiPathEntity().toJson(),
    'dbc_totem_category' => TotemCategoryEntity.fromJson(
      _schemaDefaults(tableName),
    ).toJson(),
    'dbc_vehicle' => const VehicleEntity().toJson(),
    'dbc_zone_intro_music_table' => const ZoneIntroMusicEntity().toJson(),
    'dbc_zone_music' => const ZoneMusicEntity().toJson(),
    _ => throw StateError('uncovered export table: $tableName'),
  };
}

Map<String, dynamic> _sampleRow(DbcDefinition definition) {
  final row = <String, dynamic>{};
  for (final field in definition.schema.fields) {
    if (field.type.isSkip || field.type == FieldType.sort) continue;
    switch (field.type) {
      case FieldType.string:
        row[field.name] = 'sample-${field.name}';
      case FieldType.float:
        row[field.name] = 1.5;
      default:
        row[field.name] = field.name == 'ID' ? 42 : 7;
    }
  }
  return row;
}

Map<String, dynamic> _schemaDefaults(String tableName) {
  final definition = DbcDefinitions.byTable[tableName]!;
  return {
    for (final field in definition.schema.fields)
      if (!field.type.isSkip && field.type != FieldType.sort)
        field.name: field.type == FieldType.string ? '' : 0,
  };
}
