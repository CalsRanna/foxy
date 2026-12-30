import 'package:foxy_core/src/dbc/dbc_locale.dart';
import 'package:foxy_i18n/message.dart';

/// All registered DBC locale-field editor definitions.
///
/// Creation validates the 16 language columns against the Schema; coverage
/// completeness is guaranteed by tests: a locale prefix present in the
/// Schema but unregistered here fails the tests.
class DbcLocaleFields {
  // --- achievement ---
  static final achievementTitle = DbcLocaleFieldDefinition(
    tableName: 'dbc_achievement',
    columnPrefix: 'Title_lang',
    label: FoxyMetadataMessages.questPickerTitle,
  );

  static final achievementDescription = DbcLocaleFieldDefinition(
    tableName: 'dbc_achievement',
    columnPrefix: 'Description_lang',
    label: FoxyMetadataMessages.itemPickerDescription,
    multiline: true,
  );
  static final achievementReward = DbcLocaleFieldDefinition(
    tableName: 'dbc_achievement',
    columnPrefix: 'Reward_lang',
    label: FoxyMetadataMessages.questPickerIncentiveText,
    multiline: true,
  );
  static final achievementCategoryName = DbcLocaleFieldDefinition(
    tableName: 'dbc_achievement_category',
    columnPrefix: 'Name_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsAchievementCategoryName,
  );
  static final achievementCriteriaDescription = DbcLocaleFieldDefinition(
    tableName: 'dbc_achievement_criteria',
    columnPrefix: 'Description_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsAchievementCriteriaDescription,
    multiline: true,
  );
  // --- area_table ---
  static final areaTableAreaName = DbcLocaleFieldDefinition(
    tableName: 'dbc_area_table',
    columnPrefix: 'AreaName_lang',
    label: FoxyMetadataMessages.worldPickerAreaName,
  );

  // --- char_titles ---
  static final charTitlesName = DbcLocaleFieldDefinition(
    tableName: 'dbc_char_titles',
    columnPrefix: 'Name_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsCharTitlesName,
  );

  static final charTitlesName1 = DbcLocaleFieldDefinition(
    tableName: 'dbc_char_titles',
    columnPrefix: 'Name1_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsFemaleTitle,
  );
  // --- currency_category ---
  static final currencyCategoryName = DbcLocaleFieldDefinition(
    tableName: 'dbc_currency_category',
    columnPrefix: 'Name_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsCurrencyCategoryName,
  );

  // --- faction ---
  static final factionName = DbcLocaleFieldDefinition(
    tableName: 'dbc_faction',
    columnPrefix: 'Name_lang',
    label: FoxyMetadataMessages.worldPickerFactionName,
  );

  static final factionDescription = DbcLocaleFieldDefinition(
    tableName: 'dbc_faction',
    columnPrefix: 'Description_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsFactionDescription,
    multiline: true,
  );
  // --- emotes_text_data ---
  static final emotesTextDataText = DbcLocaleFieldDefinition(
    tableName: 'dbc_emotes_text_data',
    columnPrefix: 'Text_lang',
    label: FoxyMetadataMessages.menuEmoteTextTitle,
    multiline: true,
  );

  // --- item_random_properties ---
  static final itemRandomPropertiesName = DbcLocaleFieldDefinition(
    tableName: 'dbc_item_random_properties',
    columnPrefix: 'Name_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsItemRandomPropertiesName,
  );

  // --- item_bag_family ---
  static final itemBagFamilyName = DbcLocaleFieldDefinition(
    tableName: 'dbc_item_bag_family',
    columnPrefix: 'Name_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsItemBagFamilyName,
  );

  // --- item_random_suffix ---
  static final itemRandomSuffixName = DbcLocaleFieldDefinition(
    tableName: 'dbc_item_random_suffix',
    columnPrefix: 'Name_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsItemRandomSuffixName,
  );

  // --- item_limit_category ---
  static final itemLimitCategoryName = DbcLocaleFieldDefinition(
    tableName: 'dbc_item_limit_category',
    columnPrefix: 'Name_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsItemLimitCategoryName,
  );

  // --- item_purchase_group ---
  static final itemPurchaseGroupName = DbcLocaleFieldDefinition(
    tableName: 'dbc_item_purchase_group',
    columnPrefix: 'Name_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsItemPurchaseGroupName,
  );

  // --- item_set ---
  static final itemSetName = DbcLocaleFieldDefinition(
    tableName: 'dbc_item_set',
    columnPrefix: 'Name_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsItemSetName,
  );

  // --- map ---
  static final mapMapName = DbcLocaleFieldDefinition(
    tableName: 'dbc_map',
    columnPrefix: 'MapName_lang',
    label: FoxyMetadataMessages.referencePickerMapName,
  );

  static final mapMapDescription0 = DbcLocaleFieldDefinition(
    tableName: 'dbc_map',
    columnPrefix: 'MapDescription0_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsMapMapDescription0,
    multiline: true,
  );
  static final mapMapDescription1 = DbcLocaleFieldDefinition(
    tableName: 'dbc_map',
    columnPrefix: 'MapDescription1_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsMapMapDescription1,
    multiline: true,
  );
  // --- mail_template ---
  static final mailTemplateSubject = DbcLocaleFieldDefinition(
    tableName: 'dbc_mail_template',
    columnPrefix: 'Subject_lang',
    label: FoxyMetadataMessages.referencePickerMailTheme,
  );

  static final mailTemplateBody = DbcLocaleFieldDefinition(
    tableName: 'dbc_mail_template',
    columnPrefix: 'Body_lang',
    label: FoxyMetadataMessages.worldPickerMailBody,
    multiline: true,
  );
  // --- quest_info ---
  static final questInfoInfoName = DbcLocaleFieldDefinition(
    tableName: 'dbc_quest_info',
    columnPrefix: 'InfoName_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsQuestInfoInfoName,
  );

  // --- quest_sort ---
  static final questSortSortName = DbcLocaleFieldDefinition(
    tableName: 'dbc_quest_sort',
    columnPrefix: 'SortName_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsQuestSortSortName,
  );

  // --- spell ---
  static final spellName = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell',
    columnPrefix: 'Name_lang',
    label: FoxyMetadataMessages.itemPickerMagicName,
  );

  static final spellNameSubtext = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell',
    columnPrefix: 'NameSubtext_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsSpellNameSubtext,
  );
  static final spellDescription = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell',
    columnPrefix: 'Description_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsSpellDescription,
    multiline: true,
  );
  static final spellAuraDescription = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell',
    columnPrefix: 'AuraDescription_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsSpellAuraDescription,
    multiline: true,
  );
  // --- spell_focus_object ---
  static final spellFocusObjectName = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell_focus_object',
    columnPrefix: 'Name_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsSpellFocusObjectName,
  );

  // --- spell_item_enchantment ---
  static final spellItemEnchantmentName = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell_item_enchantment',
    columnPrefix: 'Name_lang',
    label: FoxyMetadataMessages.itemPickerEnchantmentName,
  );

  // --- spell_range ---
  static final spellRangeDisplayName = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell_range',
    columnPrefix: 'DisplayName_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsSpellRangeDisplayName,
  );

  static final spellRangeDisplayNameShort = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell_range',
    columnPrefix: 'DisplayNameShort_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsSpellRangeDisplayNameShort,
  );
  // --- skill_line ---
  static final skillLineDisplayName = DbcLocaleFieldDefinition(
    tableName: 'dbc_skill_line',
    columnPrefix: 'DisplayName_lang',
    label: FoxyMetadataMessages.spellPickerSkillsLineName,
  );

  static final skillLineDescription = DbcLocaleFieldDefinition(
    tableName: 'dbc_skill_line',
    columnPrefix: 'Description_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsSkillLineDescription,
    multiline: true,
  );
  static final skillLineAlternateVerb = DbcLocaleFieldDefinition(
    tableName: 'dbc_skill_line',
    columnPrefix: 'AlternateVerb_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsSkillLineAlternateVerb,
  );
  static final skillLineCategoryName = DbcLocaleFieldDefinition(
    tableName: 'dbc_skill_line_category',
    columnPrefix: 'Name_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsSkillLineCategoryName,
  );
  // --- talent_tab ---
  static final talentTabName = DbcLocaleFieldDefinition(
    tableName: 'dbc_talent_tab',
    columnPrefix: 'Name_lang',
    label: FoxyMetadataMessages.spellPickerTalentPageName,
  );

  // --- totem_category ---
  static final totemCategoryName = DbcLocaleFieldDefinition(
    tableName: 'dbc_totem_category',
    columnPrefix: 'Name_lang',
    label: FoxyMetadataMessages.dbcLocaleFieldsTotemCategoryName,
  );

  /// All registered fields, used by the coverage-completeness tests.
  static final List<DbcLocaleFieldDefinition> all = [
    achievementTitle,
    achievementDescription,
    achievementReward,
    achievementCategoryName,
    achievementCriteriaDescription,
    areaTableAreaName,
    charTitlesName,
    charTitlesName1,
    currencyCategoryName,
    factionName,
    factionDescription,
    emotesTextDataText,
    itemBagFamilyName,
    itemRandomPropertiesName,
    itemRandomSuffixName,
    itemLimitCategoryName,
    itemPurchaseGroupName,
    itemSetName,
    mapMapName,
    mapMapDescription0,
    mapMapDescription1,
    mailTemplateSubject,
    mailTemplateBody,
    questInfoInfoName,
    questSortSortName,
    spellName,
    spellNameSubtext,
    spellDescription,
    spellAuraDescription,
    spellFocusObjectName,
    spellItemEnchantmentName,
    spellRangeDisplayName,
    spellRangeDisplayNameShort,
    skillLineDisplayName,
    skillLineDescription,
    skillLineAlternateVerb,
    skillLineCategoryName,
    talentTabName,
    totemCategoryName,
  ];

  DbcLocaleFields._();
}
