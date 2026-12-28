import 'package:foxy_core/foxy_defaults.dart';
import 'package:foxy_core/src/dbc/dbc_locale.dart';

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
    label: FoxyDefaults.metadataQuestPickerTitle,
  );

  static final achievementDescription = DbcLocaleFieldDefinition(
    tableName: 'dbc_achievement',
    columnPrefix: 'Description_lang',
    label: FoxyDefaults.metadataItemPickerDescription,
    multiline: true,
  );
  static final achievementReward = DbcLocaleFieldDefinition(
    tableName: 'dbc_achievement',
    columnPrefix: 'Reward_lang',
    label: FoxyDefaults.metadataQuestPickerIncentiveText,
    multiline: true,
  );
  static final achievementCategoryName = DbcLocaleFieldDefinition(
    tableName: 'dbc_achievement_category',
    columnPrefix: 'Name_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsAchievementCategoryName,
  );
  static final achievementCriteriaDescription = DbcLocaleFieldDefinition(
    tableName: 'dbc_achievement_criteria',
    columnPrefix: 'Description_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsAchievementCriteriaDescription,
    multiline: true,
  );
  // --- area_table ---
  static final areaTableAreaName = DbcLocaleFieldDefinition(
    tableName: 'dbc_area_table',
    columnPrefix: 'AreaName_lang',
    label: FoxyDefaults.metadataWorldPickerAreaName,
  );

  // --- char_titles ---
  static final charTitlesName = DbcLocaleFieldDefinition(
    tableName: 'dbc_char_titles',
    columnPrefix: 'Name_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsCharTitlesName,
  );

  static final charTitlesName1 = DbcLocaleFieldDefinition(
    tableName: 'dbc_char_titles',
    columnPrefix: 'Name1_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsCharTitlesName1,
  );
  // --- currency_category ---
  static final currencyCategoryName = DbcLocaleFieldDefinition(
    tableName: 'dbc_currency_category',
    columnPrefix: 'Name_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsCurrencyCategoryName,
  );

  // --- faction ---
  static final factionName = DbcLocaleFieldDefinition(
    tableName: 'dbc_faction',
    columnPrefix: 'Name_lang',
    label: FoxyDefaults.metadataWorldPickerGroupName,
  );

  static final factionDescription = DbcLocaleFieldDefinition(
    tableName: 'dbc_faction',
    columnPrefix: 'Description_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsFactionDescription,
    multiline: true,
  );
  // --- emotes_text_data ---
  static final emotesTextDataText = DbcLocaleFieldDefinition(
    tableName: 'dbc_emotes_text_data',
    columnPrefix: 'Text_lang',
    label: FoxyDefaults.metadataMenuEmoteTextTitle,
    multiline: true,
  );

  // --- item_random_properties ---
  static final itemRandomPropertiesName = DbcLocaleFieldDefinition(
    tableName: 'dbc_item_random_properties',
    columnPrefix: 'Name_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsItemRandomPropertiesName,
  );

  // --- item_bag_family ---
  static final itemBagFamilyName = DbcLocaleFieldDefinition(
    tableName: 'dbc_item_bag_family',
    columnPrefix: 'Name_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsItemBagFamilyName,
  );

  // --- item_random_suffix ---
  static final itemRandomSuffixName = DbcLocaleFieldDefinition(
    tableName: 'dbc_item_random_suffix',
    columnPrefix: 'Name_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsItemRandomSuffixName,
  );

  // --- item_limit_category ---
  static final itemLimitCategoryName = DbcLocaleFieldDefinition(
    tableName: 'dbc_item_limit_category',
    columnPrefix: 'Name_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsItemLimitCategoryName,
  );

  // --- item_purchase_group ---
  static final itemPurchaseGroupName = DbcLocaleFieldDefinition(
    tableName: 'dbc_item_purchase_group',
    columnPrefix: 'Name_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsItemPurchaseGroupName,
  );

  // --- item_set ---
  static final itemSetName = DbcLocaleFieldDefinition(
    tableName: 'dbc_item_set',
    columnPrefix: 'Name_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsItemSetName,
  );

  // --- map ---
  static final mapMapName = DbcLocaleFieldDefinition(
    tableName: 'dbc_map',
    columnPrefix: 'MapName_lang',
    label: FoxyDefaults.metadataReferencePickerMapName,
  );

  static final mapMapDescription0 = DbcLocaleFieldDefinition(
    tableName: 'dbc_map',
    columnPrefix: 'MapDescription0_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsMapMapDescription0,
    multiline: true,
  );
  static final mapMapDescription1 = DbcLocaleFieldDefinition(
    tableName: 'dbc_map',
    columnPrefix: 'MapDescription1_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsMapMapDescription1,
    multiline: true,
  );
  // --- mail_template ---
  static final mailTemplateSubject = DbcLocaleFieldDefinition(
    tableName: 'dbc_mail_template',
    columnPrefix: 'Subject_lang',
    label: FoxyDefaults.metadataReferencePickerMailTheme,
  );

  static final mailTemplateBody = DbcLocaleFieldDefinition(
    tableName: 'dbc_mail_template',
    columnPrefix: 'Body_lang',
    label: FoxyDefaults.metadataWorldPickerMailBody,
    multiline: true,
  );
  // --- quest_info ---
  static final questInfoInfoName = DbcLocaleFieldDefinition(
    tableName: 'dbc_quest_info',
    columnPrefix: 'InfoName_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsQuestInfoInfoName,
  );

  // --- quest_sort ---
  static final questSortSortName = DbcLocaleFieldDefinition(
    tableName: 'dbc_quest_sort',
    columnPrefix: 'SortName_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsQuestSortSortName,
  );

  // --- spell ---
  static final spellName = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell',
    columnPrefix: 'Name_lang',
    label: FoxyDefaults.metadataItemPickerMagicName,
  );

  static final spellNameSubtext = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell',
    columnPrefix: 'NameSubtext_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsSpellNameSubtext,
  );
  static final spellDescription = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell',
    columnPrefix: 'Description_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsSpellDescription,
    multiline: true,
  );
  static final spellAuraDescription = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell',
    columnPrefix: 'AuraDescription_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsSpellAuraDescription,
    multiline: true,
  );
  // --- spell_focus_object ---
  static final spellFocusObjectName = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell_focus_object',
    columnPrefix: 'Name_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsSpellFocusObjectName,
  );

  // --- spell_item_enchantment ---
  static final spellItemEnchantmentName = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell_item_enchantment',
    columnPrefix: 'Name_lang',
    label: FoxyDefaults.metadataItemPickerAuxiliaryName,
  );

  // --- spell_range ---
  static final spellRangeDisplayName = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell_range',
    columnPrefix: 'DisplayName_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsSpellRangeDisplayName,
  );

  static final spellRangeDisplayNameShort = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell_range',
    columnPrefix: 'DisplayNameShort_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsSpellRangeDisplayNameShort,
  );
  // --- skill_line ---
  static final skillLineDisplayName = DbcLocaleFieldDefinition(
    tableName: 'dbc_skill_line',
    columnPrefix: 'DisplayName_lang',
    label: FoxyDefaults.metadataSpellPickerSkillsLineName,
  );

  static final skillLineDescription = DbcLocaleFieldDefinition(
    tableName: 'dbc_skill_line',
    columnPrefix: 'Description_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsSkillLineDescription,
    multiline: true,
  );
  static final skillLineAlternateVerb = DbcLocaleFieldDefinition(
    tableName: 'dbc_skill_line',
    columnPrefix: 'AlternateVerb_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsSkillLineAlternateVerb,
  );
  static final skillLineCategoryName = DbcLocaleFieldDefinition(
    tableName: 'dbc_skill_line_category',
    columnPrefix: 'Name_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsSkillLineCategoryName,
  );
  // --- talent_tab ---
  static final talentTabName = DbcLocaleFieldDefinition(
    tableName: 'dbc_talent_tab',
    columnPrefix: 'Name_lang',
    label: FoxyDefaults.metadataSpellPickerTalentPageName,
  );

  // --- totem_category ---
  static final totemCategoryName = DbcLocaleFieldDefinition(
    tableName: 'dbc_totem_category',
    columnPrefix: 'Name_lang',
    label: FoxyDefaults.metadataDbcLocaleFieldsTotemCategoryName,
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
