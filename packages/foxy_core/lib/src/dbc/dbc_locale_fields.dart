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
    label: '标题',
  );

  static final achievementDescription = DbcLocaleFieldDefinition(
    tableName: 'dbc_achievement',
    columnPrefix: 'Description_lang',
    label: '描述',
    multiline: true,
  );
  static final achievementReward = DbcLocaleFieldDefinition(
    tableName: 'dbc_achievement',
    columnPrefix: 'Reward_lang',
    label: '奖励文本',
    multiline: true,
  );
  static final achievementCategoryName = DbcLocaleFieldDefinition(
    tableName: 'dbc_achievement_category',
    columnPrefix: 'Name_lang',
    label: '成就分类名称',
  );
  static final achievementCriteriaDescription = DbcLocaleFieldDefinition(
    tableName: 'dbc_achievement_criteria',
    columnPrefix: 'Description_lang',
    label: '成就条件描述',
    multiline: true,
  );
  // --- area_table ---
  static final areaTableAreaName = DbcLocaleFieldDefinition(
    tableName: 'dbc_area_table',
    columnPrefix: 'AreaName_lang',
    label: '区域名称',
  );

  // --- char_titles ---
  static final charTitlesName = DbcLocaleFieldDefinition(
    tableName: 'dbc_char_titles',
    columnPrefix: 'Name_lang',
    label: '男性称号',
  );

  static final charTitlesName1 = DbcLocaleFieldDefinition(
    tableName: 'dbc_char_titles',
    columnPrefix: 'Name1_lang',
    label: '女性称号',
  );
  // --- currency_category ---
  static final currencyCategoryName = DbcLocaleFieldDefinition(
    tableName: 'dbc_currency_category',
    columnPrefix: 'Name_lang',
    label: '货币分类名称',
  );

  // --- faction ---
  static final factionName = DbcLocaleFieldDefinition(
    tableName: 'dbc_faction',
    columnPrefix: 'Name_lang',
    label: '阵营名称',
  );

  static final factionDescription = DbcLocaleFieldDefinition(
    tableName: 'dbc_faction',
    columnPrefix: 'Description_lang',
    label: '阵营描述',
    multiline: true,
  );
  // --- emotes_text_data ---
  static final emotesTextDataText = DbcLocaleFieldDefinition(
    tableName: 'dbc_emotes_text_data',
    columnPrefix: 'Text_lang',
    label: '表情文本',
    multiline: true,
  );

  // --- item_random_properties ---
  static final itemRandomPropertiesName = DbcLocaleFieldDefinition(
    tableName: 'dbc_item_random_properties',
    columnPrefix: 'Name_lang',
    label: '随机属性名称',
  );

  // --- item_bag_family ---
  static final itemBagFamilyName = DbcLocaleFieldDefinition(
    tableName: 'dbc_item_bag_family',
    columnPrefix: 'Name_lang',
    label: '背包类别名称',
  );

  // --- item_random_suffix ---
  static final itemRandomSuffixName = DbcLocaleFieldDefinition(
    tableName: 'dbc_item_random_suffix',
    columnPrefix: 'Name_lang',
    label: '随机后缀名称',
  );

  // --- item_limit_category ---
  static final itemLimitCategoryName = DbcLocaleFieldDefinition(
    tableName: 'dbc_item_limit_category',
    columnPrefix: 'Name_lang',
    label: '限制类别名称',
  );

  // --- item_purchase_group ---
  static final itemPurchaseGroupName = DbcLocaleFieldDefinition(
    tableName: 'dbc_item_purchase_group',
    columnPrefix: 'Name_lang',
    label: '物品购买组名称',
  );

  // --- item_set ---
  static final itemSetName = DbcLocaleFieldDefinition(
    tableName: 'dbc_item_set',
    columnPrefix: 'Name_lang',
    label: '套装名称',
  );

  // --- map ---
  static final mapMapName = DbcLocaleFieldDefinition(
    tableName: 'dbc_map',
    columnPrefix: 'MapName_lang',
    label: '地图名称',
  );

  static final mapMapDescription0 = DbcLocaleFieldDefinition(
    tableName: 'dbc_map',
    columnPrefix: 'MapDescription0_lang',
    label: '地图描述 1',
    multiline: true,
  );
  static final mapMapDescription1 = DbcLocaleFieldDefinition(
    tableName: 'dbc_map',
    columnPrefix: 'MapDescription1_lang',
    label: '地图描述 2',
    multiline: true,
  );
  // --- mail_template ---
  static final mailTemplateSubject = DbcLocaleFieldDefinition(
    tableName: 'dbc_mail_template',
    columnPrefix: 'Subject_lang',
    label: '邮件主题',
  );

  static final mailTemplateBody = DbcLocaleFieldDefinition(
    tableName: 'dbc_mail_template',
    columnPrefix: 'Body_lang',
    label: '邮件正文',
    multiline: true,
  );
  // --- quest_info ---
  static final questInfoInfoName = DbcLocaleFieldDefinition(
    tableName: 'dbc_quest_info',
    columnPrefix: 'InfoName_lang',
    label: '任务类型名称',
  );

  // --- quest_sort ---
  static final questSortSortName = DbcLocaleFieldDefinition(
    tableName: 'dbc_quest_sort',
    columnPrefix: 'SortName_lang',
    label: '任务分类名称',
  );

  // --- spell ---
  static final spellName = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell',
    columnPrefix: 'Name_lang',
    label: '法术名称',
  );

  static final spellNameSubtext = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell',
    columnPrefix: 'NameSubtext_lang',
    label: '法术副标题',
  );
  static final spellDescription = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell',
    columnPrefix: 'Description_lang',
    label: '法术描述',
    multiline: true,
  );
  static final spellAuraDescription = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell',
    columnPrefix: 'AuraDescription_lang',
    label: '光环描述',
    multiline: true,
  );
  // --- spell_focus_object ---
  static final spellFocusObjectName = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell_focus_object',
    columnPrefix: 'Name_lang',
    label: '法术焦点名称',
  );

  // --- spell_item_enchantment ---
  static final spellItemEnchantmentName = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell_item_enchantment',
    columnPrefix: 'Name_lang',
    label: '附魔名称',
  );

  // --- spell_range ---
  static final spellRangeDisplayName = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell_range',
    columnPrefix: 'DisplayName_lang',
    label: '距离名称',
  );

  static final spellRangeDisplayNameShort = DbcLocaleFieldDefinition(
    tableName: 'dbc_spell_range',
    columnPrefix: 'DisplayNameShort_lang',
    label: '距离简称',
  );
  // --- skill_line ---
  static final skillLineDisplayName = DbcLocaleFieldDefinition(
    tableName: 'dbc_skill_line',
    columnPrefix: 'DisplayName_lang',
    label: '专业技能名称',
  );

  static final skillLineDescription = DbcLocaleFieldDefinition(
    tableName: 'dbc_skill_line',
    columnPrefix: 'Description_lang',
    label: '专业技能描述',
    multiline: true,
  );
  static final skillLineAlternateVerb = DbcLocaleFieldDefinition(
    tableName: 'dbc_skill_line',
    columnPrefix: 'AlternateVerb_lang',
    label: '备选动词',
  );
  static final skillLineCategoryName = DbcLocaleFieldDefinition(
    tableName: 'dbc_skill_line_category',
    columnPrefix: 'Name_lang',
    label: '专业技能分类名称',
  );
  // --- talent_tab ---
  static final talentTabName = DbcLocaleFieldDefinition(
    tableName: 'dbc_talent_tab',
    columnPrefix: 'Name_lang',
    label: '天赋页名称',
  );

  // --- totem_category ---
  static final totemCategoryName = DbcLocaleFieldDefinition(
    tableName: 'dbc_totem_category',
    columnPrefix: 'Name_lang',
    label: '图腾类别名称',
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
