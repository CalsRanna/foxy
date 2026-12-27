import 'package:foxy/app/router/router_menu.dart';

/// Shared Chinese display names for world and `foxy` tables, consumed by both
/// dashboard activity logs and the agent's `TableCatalog` (`TableInfo.label`).
abstract final class TableDisplayNames {
  static final _labels = <String, String>{
    for (final menu in RouterMenu.modules)
      _stripSchema(menu.primaryTable): menu.title,
    'achievement': RouterMenu.achievement.title,
    'achievement_reward': '成就奖励',
    'area_table': RouterMenu.areaTable.title,
    'areatrigger_involvedrelation': '触发器任务关联',
    'areatrigger_tavern': '触发器旅店',
    'areatrigger_teleport': '触发器传送目标',
    'creature_default_trainer': '生物训练师',
    'creature_equip_template': '生物装备',
    'creature_formations': '生物编队',
    'creature_onkill_reputation': '生物击杀声望',
    'creature_questender': '生物交付任务',
    'creature_questitem': '生物任务物品',
    'creature_queststarter': '生物接取任务',
    'creature_addon': '生物实例附加属性',
    'creature_movement_override': '生物实例移动覆盖',
    'creature_template_addon': '生物模板附加属性',
    'creature_template_model': '生物模型',
    'creature_template_movement': '生物移动参数',
    'creature_template_resistance': '生物抗性',
    'creature_template_spell': '生物法术',
    'dbc_achievement_criteria': '成就条件',
    'dbc_emotes_text_data': '表情文本数据',
    'dbc_skill_line_ability': '技能线关联法术',
    'dbc_skill_race_class_info': '技能线种族与职业限制',
    'dungeon_access_requirements': '副本准入条件',
    'game_event_creature': '事件生物',
    'game_event_creature_quest': '事件生物任务',
    'game_event_gameobject': '事件物体',
    'game_event_gameobject_quest': '事件物体任务',
    'game_event_npc_vendor': '事件商品',
    'game_event_pool': '事件刷新池',
    'game_event_prerequisite': '事件前置依赖',
    'game_event_seasonal_questrelation': '事件季节任务',
    'gameobject_questender': '游戏对象交付任务',
    'gameobject_questitem': '游戏对象任务物品',
    'gameobject_queststarter': '游戏对象接取任务',
    'gameobject_addon': '游戏对象实例附加属性',
    'gameobject_template_addon': '游戏对象模板附加属性',
    'item_loot_template': '物品开启掉落',
    'milling_loot_template': '研磨掉落',
    'playercreateinfo_action': '出生动作条',
    'playercreateinfo_cast_spell': '出生施放法术',
    'playercreateinfo_item': '出生物品',
    'playercreateinfo_skills': '出生技能',
    'playercreateinfo_spell_custom': '出生法术',
    'pool_creature': '刷新池生物成员',
    'pool_gameobject': '刷新池物体成员',
    'pool_pool': '刷新池子池成员',
    'pool_quest': '刷新池任务成员',
    'prospecting_loot_template': '选矿掉落',
    'quest_details': '任务详情表现',
    'quest_info': RouterMenu.questInfo.title,
    'quest_offer_reward': '任务奖励对话',
    'quest_request_items': '任务交付对话',
    'quest_sort': RouterMenu.questSort.title,
    'quest_template_addon': '任务附加属性',
    'skill_line': RouterMenu.skillLine.title,
    'spell': RouterMenu.spell.title,
    'spell_area': '区域施法条件',
    'spell_bonus_data': '法术加成系数',
    'spell_custom_attr': '法术自定义属性',
    'spell_enchant_proc_data': '附魔触发数据',
    'spell_group': '法术分组',
    'spell_item_enchantment': RouterMenu.spellItemEnchantment.title,
    'spell_linked_spell': '关联法术',
    'spell_loot_template': '法术掉落',
    'spell_proc': '法术触发',
    'spell_ranks': '法术等阶',
    'trainer_spell': '训练师法术',
  };

  /// Resolves a Chinese display name for a table or module identifier,
  /// stripping any leading schema qualifier and handling `*_locale` suffixes.
  static String? of(String tableOrModule) {
    final bare = _stripSchema(tableOrModule);
    final exact = _labels[bare];
    if (exact != null) return exact;
    if (bare.endsWith('_locale')) {
      final base = bare.substring(0, bare.length - '_locale'.length);
      final baseLabel = _labels[base];
      if (baseLabel != null) return '$baseLabel本地化';
    }
    return null;
  }

  static String _stripSchema(String table) {
    final dot = table.lastIndexOf('.');
    return dot == -1 ? table : table.substring(dot + 1);
  }
}
