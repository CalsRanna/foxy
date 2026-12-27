// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'foxy_feature_catalog.dart';

abstract final class FoxyFeatureCatalog {
  static const modules = <String, FoxyFeatureModule>{
    'achievement': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_achievement',
      filters: ['编号（ID）', '标题（Title_lang_zhCN）'],
      tabs: [
        FoxyFeatureTab(
          label: '达成条件',
          table: 'foxy.dbc_achievement_criteria',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '成就奖励',
          table: 'achievement_reward',
          localeTable: 'achievement_reward_locale',
          kind: FoxyFeatureTabKind.form,
        ),
      ],
    ),
    'areaTable': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_area_table',
      filters: ['编号（ID）', '名称（AreaName_lang_zhCN）'],
      tabs: [
        FoxyFeatureTab(
          label: '钓鱼掉落',
          table: 'fishing_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'areaTrigger': FoxyFeatureModule(
      primaryTable: 'areatrigger',
      filters: ['编号（entry）', '地图名称或编号（map）'],
      tabs: [
        FoxyFeatureTab(
          label: '传送目标',
          table: 'areatrigger_teleport',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: '任务关联',
          table: 'areatrigger_involvedrelation',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: '旅店',
          table: 'areatrigger_tavern',
          kind: FoxyFeatureTabKind.form,
        ),
      ],
    ),
    'broadcastText': FoxyFeatureModule(
      primaryTable: 'broadcast_text',
      localeTable: 'broadcast_text_locale',
      filters: ['编号（ID）', '文本（MaleText / FemaleText）'],
    ),
    'condition': FoxyFeatureModule(
      primaryTable: 'conditions',
      filters: ['来源类型（SourceTypeOrReferenceId）', '来源编号（SourceEntry）'],
    ),
    'creature': FoxyFeatureModule(
      primaryTable: 'creature',
      filters: ['GUID（guid）', '模板名称（name）'],
      tabs: [
        FoxyFeatureTab(
          label: '附加属性',
          table: 'creature_addon',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: '移动覆盖',
          table: 'creature_movement_override',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: '路径点',
          table: 'waypoint_data',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '生物编队',
          table: 'creature_formations',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: 'SmartAI 脚本',
          table: 'smart_scripts',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'creatureLootTemplate': FoxyFeatureModule(
      primaryTable: 'creature_loot_template',
      filters: ['模板编号（Entry）', '物品名称（name）'],
    ),
    'creatureTemplate': FoxyFeatureModule(
      primaryTable: 'creature_template',
      localeTable: 'creature_template_locale',
      filters: ['编号（entry）', '名称（name）'],
      tabs: [
        FoxyFeatureTab(
          label: '附加属性',
          table: 'creature_template_addon',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: '路径点',
          table: 'waypoint_data',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '外观模型',
          table: 'creature_template_model',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '移动方式',
          table: 'creature_template_movement',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: '击杀声望',
          table: 'creature_onkill_reputation',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: '抗性',
          table: 'creature_template_resistance',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '生物法术',
          table: 'creature_template_spell',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '装备模板',
          table: 'creature_equip_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '任务物品',
          table: 'creature_questitem',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '商人',
          table: 'npc_vendor',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '训练师',
          table: 'creature_default_trainer',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: '击杀掉落',
          table: 'creature_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '偷窃掉落',
          table: 'pickpocketing_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '剥皮掉落',
          table: 'skinning_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '生物台词',
          table: 'creature_text',
          localeTable: 'creature_text_locale',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: 'SmartAI 脚本',
          table: 'smart_scripts',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(label: '关联任务', kind: FoxyFeatureTabKind.table),
        FoxyFeatureTab(
          label: '刷新实例',
          table: 'creature',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'creatureText': FoxyFeatureModule(
      primaryTable: 'creature_text',
      localeTable: 'creature_text_locale',
      filters: ['生物编号或名称（CreatureID / name）', '台词（Text）', '备注（comment）'],
    ),
    'currencyType': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_currency_types',
      filters: ['编号（ID）', '物品名称（ItemID）'],
    ),
    'dbcFaction': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_faction',
      filters: ['编号（ID）', '名称（Name_lang_zhCN）'],
      tabs: [
        FoxyFeatureTab(
          label: '阵营模板',
          table: 'foxy.dbc_faction_template',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'dbcFactionTemplate': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_faction_template',
      filters: ['编号（ID）', '阵营名称（Name_lang_zhCN）'],
    ),
    'disable': FoxyFeatureModule(
      primaryTable: 'disables',
      filters: [
        '来源类型（sourceType）',
        '编号（entry）',
        '备注或参数（comment / params_0 / params_1）',
      ],
    ),
    'disenchantLootTemplate': FoxyFeatureModule(
      primaryTable: 'disenchant_loot_template',
      filters: ['模板编号（Entry）', '物品名称（name）'],
    ),
    'dungeonAccessTemplate': FoxyFeatureModule(
      primaryTable: 'dungeon_access_template',
      filters: ['编号（id）', '地图名称或编号（map_id）', '备注（comment）'],
      tabs: [
        FoxyFeatureTab(
          label: '准入条件',
          table: 'dungeon_access_requirements',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'emoteText': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_emotes_text',
      filters: ['编号（ID）', '名称（Name）'],
      tabs: [
        FoxyFeatureTab(
          label: '文本内容',
          table: 'foxy.dbc_emotes_text_data',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'fishingLootTemplate': FoxyFeatureModule(
      primaryTable: 'fishing_loot_template',
      filters: ['模板编号（Entry）', '区域名称（AreaName_lang_zhCN）', '物品名称（name）'],
    ),
    'gameEvent': FoxyFeatureModule(
      primaryTable: 'game_event',
      filters: ['事件编号（eventEntry）', '描述（description）', '节日编号（holiday）'],
      tabs: [
        FoxyFeatureTab(
          label: '事件生物',
          table: 'game_event_creature',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '事件物体',
          table: 'game_event_gameobject',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '生物任务',
          table: 'game_event_creature_quest',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '物体任务',
          table: 'game_event_gameobject_quest',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '事件商品',
          table: 'game_event_npc_vendor',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '刷新池',
          table: 'game_event_pool',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '季节任务',
          table: 'game_event_seasonal_questrelation',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '前置事件',
          table: 'game_event_prerequisite',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'gameObject': FoxyFeatureModule(
      primaryTable: 'gameobject',
      filters: ['GUID（guid）', '模板名称（name）'],
      tabs: [
        FoxyFeatureTab(
          label: '附加属性',
          table: 'gameobject_addon',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: 'SmartAI 脚本',
          table: 'smart_scripts',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'gameObjectLootTemplate': FoxyFeatureModule(
      primaryTable: 'gameobject_loot_template',
      filters: ['模板编号（Entry）', '物品名称（name）'],
    ),
    'gameObjectTemplate': FoxyFeatureModule(
      primaryTable: 'gameobject_template',
      localeTable: 'gameobject_template_locale',
      filters: ['编号（entry）', '名称（name）'],
      tabs: [
        FoxyFeatureTab(
          label: '附加属性',
          table: 'gameobject_template_addon',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: '任务物品',
          table: 'gameobject_questitem',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '对象掉落',
          table: 'gameobject_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: 'SmartAI 脚本',
          table: 'smart_scripts',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(label: '关联任务', kind: FoxyFeatureTabKind.table),
        FoxyFeatureTab(
          label: '刷新实例',
          table: 'gameobject',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'gameTele': FoxyFeatureModule(
      primaryTable: 'game_tele',
      filters: ['编号（id）', '名称（name）', '地图名称或编号（map / MapName_lang_zhCN）'],
    ),
    'gemProperty': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_gem_properties',
      filters: ['编号（ID）', '附魔名称（Enchant_ID）'],
    ),
    'glyphProperty': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_glyph_properties',
      filters: ['编号（ID）', '法术名称（SpellID）'],
    ),
    'gossipMenu': FoxyFeatureModule(
      primaryTable: 'gossip_menu',
      filters: ['编号（MenuID）', '文本（text0_0 / text0_1）'],
      tabs: [
        FoxyFeatureTab(
          label: '选项',
          table: 'gossip_menu_option',
          localeTable: 'gossip_menu_option_locale',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'gossipMenuOption': FoxyFeatureModule(
      primaryTable: 'gossip_menu_option',
      localeTable: 'gossip_menu_option_locale',
      filters: ['菜单 ID（MenuID）', '选项文本（OptionText）', '目标菜单 ID（ActionMenuID）'],
    ),
    'holiday': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_holidays',
      filters: ['编号（ID）', '纹理名称（TextureFileName）'],
    ),
    'instanceTemplate': FoxyFeatureModule(
      primaryTable: 'instance_template',
      filters: ['地图名称或编号（map）', '脚本（script）'],
    ),
    'itemDisplayInfo': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_item_display_info',
      filters: ['编号（ID）', '模型或图标（ModelName0 / InventoryIcon0）'],
    ),
    'itemEnchantmentTemplate': FoxyFeatureModule(
      primaryTable: 'item_enchantment_template',
      filters: ['编号（entry）', '附魔编号或名称（ench）'],
    ),
    'itemExtendedCost': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_item_extended_cost',
      filters: ['编号（ID）', '物品名称（name）'],
    ),
    'itemRandomProperties': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_item_random_properties',
      filters: ['编号（ID）', '名称（Name_lang_zhCN / Name）'],
    ),
    'itemRandomSuffix': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_item_random_suffix',
      filters: ['编号（ID）', '名称（Name_lang_zhCN / InternalName）'],
    ),
    'itemSet': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_item_set',
      filters: ['编号（ID）', '名称（Name_lang_zhCN）'],
    ),
    'itemTemplate': FoxyFeatureModule(
      primaryTable: 'item_template',
      localeTable: 'item_template_locale',
      filters: ['编号（entry）', '名称（name）'],
      tabs: [
        FoxyFeatureTab(
          label: '开启掉落',
          table: 'item_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '选矿掉落',
          table: 'prospecting_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '研磨掉落',
          table: 'milling_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'mailLootTemplate': FoxyFeatureModule(
      primaryTable: 'mail_loot_template',
      filters: ['模板编号（Entry）', '邮件主题（Subject_lang_zhCN）', '物品名称（name）'],
    ),
    'npcText': FoxyFeatureModule(
      primaryTable: 'npc_text',
      localeTable: 'npc_text_locale',
      filters: ['编号（ID）', '文本（text0_0 / text0_1）'],
    ),
    'npcVendor': FoxyFeatureModule(
      primaryTable: 'npc_vendor',
      filters: [
        '生物编号或名称（entry / name）',
        '物品编号或名称（item / name）',
        '购买条件 ID（ExtendedCost）',
      ],
    ),
    'pageText': FoxyFeatureModule(
      primaryTable: 'page_text',
      localeTable: 'page_text_locale',
      filters: ['编号（ID）', '文本（Text）'],
    ),
    'pickpocketingLootTemplate': FoxyFeatureModule(
      primaryTable: 'pickpocketing_loot_template',
      filters: ['模板编号（Entry）', '物品名称（name）'],
    ),
    'playerCreateInfo': FoxyFeatureModule(
      primaryTable: 'playercreateinfo',
      filters: ['种族（race）', '职业（class）'],
      tabs: [
        FoxyFeatureTab(
          label: '动作按钮',
          table: 'playercreateinfo_action',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '起始物品',
          table: 'playercreateinfo_item',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '初始技能',
          table: 'playercreateinfo_skills',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '自定义法术',
          table: 'playercreateinfo_spell_custom',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '登录施法',
          table: 'playercreateinfo_cast_spell',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'poolTemplate': FoxyFeatureModule(
      primaryTable: 'pool_template',
      filters: ['编号（entry）', '描述（description）'],
      tabs: [
        FoxyFeatureTab(
          label: '生物成员',
          table: 'pool_creature',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '物体成员',
          table: 'pool_gameobject',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '子池成员',
          table: 'pool_pool',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '任务成员',
          table: 'pool_quest',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'questFactionReward': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_quest_faction_reward',
      filters: ['编号（ID）'],
    ),
    'questInfo': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_quest_info',
      filters: ['编号（ID）', '名称（InfoName_lang_zhCN）'],
    ),
    'questSort': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_quest_sort',
      filters: ['编号（ID）', '名称（SortName_lang_zhCN）'],
    ),
    'questTemplate': FoxyFeatureModule(
      primaryTable: 'quest_template',
      localeTable: 'quest_template_locale',
      filters: ['编号（ID）', '标题（LogTitle）'],
      tabs: [
        FoxyFeatureTab(
          label: '附加属性',
          table: 'quest_template_addon',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: '接取表情',
          table: 'quest_details',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: '交付对话',
          table: 'quest_request_items',
          localeTable: 'quest_request_items_locale',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: '奖励对话',
          table: 'quest_offer_reward',
          localeTable: 'quest_offer_reward_locale',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: '接取 NPC',
          table: 'creature_queststarter',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '交付 NPC',
          table: 'creature_questender',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '接取物体',
          table: 'gameobject_queststarter',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '交付物体',
          table: 'gameobject_questender',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'referenceLootTemplate': FoxyFeatureModule(
      primaryTable: 'reference_loot_template',
      filters: ['模板编号（Entry）', '物品名称（name）'],
    ),
    'scalingStatDistribution': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_scaling_stat_distribution',
      filters: ['编号（ID）'],
    ),
    'scalingStatValue': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_scaling_stat_values',
      filters: ['编号（ID）', '角色等级（Charlevel）'],
    ),
    'skillLine': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_skill_line',
      filters: ['编号（ID）', '名称（DisplayName_lang_zhCN）'],
      tabs: [
        FoxyFeatureTab(
          label: '关联法术',
          table: 'foxy.dbc_skill_line_ability',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '种族与职业限制',
          table: 'foxy.dbc_skill_race_class_info',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'skinningLootTemplate': FoxyFeatureModule(
      primaryTable: 'skinning_loot_template',
      filters: ['模板编号（Entry）', '物品名称（name）'],
    ),
    'smartScript': FoxyFeatureModule(
      primaryTable: 'smart_scripts',
      filters: ['实体编号（entryorguid）', '备注（comment）'],
    ),
    'spell': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_spell',
      filters: ['编号（ID）', '名称（Name_lang_zhCN）'],
      tabs: [
        FoxyFeatureTab(
          label: '加成系数',
          table: 'spell_bonus_data',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: '自定义属性',
          table: 'spell_custom_attr',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: '触发配置',
          table: 'spell_proc',
          kind: FoxyFeatureTabKind.form,
        ),
        FoxyFeatureTab(
          label: '区域施法条件',
          table: 'spell_area',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '关联法术',
          table: 'spell_linked_spell',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '法术等阶',
          table: 'spell_ranks',
          kind: FoxyFeatureTabKind.table,
        ),
        FoxyFeatureTab(
          label: '法术掉落',
          table: 'spell_loot_template',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'spellGroup': FoxyFeatureModule(
      primaryTable: 'spell_group_stack_rules',
      filters: ['分组编号（group_id）', '描述（description）'],
      tabs: [
        FoxyFeatureTab(
          label: '组成员',
          table: 'spell_group',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'spellItemEnchantment': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_spell_item_enchantment',
      filters: ['编号（ID）', '名称（Name_lang_zhCN）'],
      tabs: [
        FoxyFeatureTab(
          label: '触发配置',
          table: 'spell_enchant_proc_data',
          kind: FoxyFeatureTabKind.form,
        ),
      ],
    ),
    'talent': FoxyFeatureModule(
      primaryTable: 'foxy.dbc_talent',
      filters: ['编号（ID）', '法术编号或名称（SpellRank0..8）'],
    ),
    'trainer': FoxyFeatureModule(
      primaryTable: 'trainer',
      localeTable: 'trainer_locale',
      filters: ['编号（Id）', '问候语（Greeting）'],
      tabs: [
        FoxyFeatureTab(
          label: '教授技能',
          table: 'trainer_spell',
          kind: FoxyFeatureTabKind.table,
        ),
      ],
    ),
    'waypointData': FoxyFeatureModule(
      primaryTable: 'waypoint_data',
      filters: ['路径编号（id）', '点序号（point）', '移动类型（move_type）'],
    ),
  };
}
