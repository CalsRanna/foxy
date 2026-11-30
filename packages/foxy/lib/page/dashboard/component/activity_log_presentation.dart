import 'package:flutter/widgets.dart';
import 'package:foxy/constant/agent_field_semantics.dart';
import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/model/activity_log_details.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// A single diff line with its gutter marker (`' '`, `'-'`, or `'+'`).
final class ActivityDiffLine {
  final String marker;
  final String text;

  const ActivityDiffLine(this.marker, this.text);

  bool get isChanged => marker != ' ';
}

/// A contiguous group of diff lines, optionally collapsed when unchanged.
final class ActivityDiffSection {
  final List<ActivityDiffLine> lines;
  final bool collapsed;

  const ActivityDiffSection({required this.lines, this.collapsed = false});
}

/// Bitwise flag transition computed from [ColumnSemantics.flags].
final class ActivityFlagDiff {
  final int before;
  final int after;
  final List<ActivityFlagDiffItem> added;
  final List<ActivityFlagDiffItem> removed;

  const ActivityFlagDiff({
    required this.before,
    required this.after,
    required this.added,
    required this.removed,
  });
}

/// One flag bit that was added or removed in an [ActivityFlagDiff].
final class ActivityFlagDiffItem {
  final String label;
  final int value;

  const ActivityFlagDiffItem({required this.label, required this.value});
}

/// Shared visual tokens, semantic formatters, and diff helpers for dashboard
/// activity logs.
abstract final class ActivityLogPresentation {
  /// Light-mode accent palette shared by the dashboard trend list and detail dialog.
  static final _lightActionColors = <ActivityActionType, Color>{
    ActivityActionType.create: ShadGreenColorScheme.light().primary,
    ActivityActionType.update: ShadBlueColorScheme.light().primary,
    ActivityActionType.delete: ShadRedColorScheme.light().primary,
    ActivityActionType.copy: ShadOrangeColorScheme.light().primary,
  };

  /// Dark-mode accent palette tuned for contrast on dark surfaces.
  static final _darkActionColors = <ActivityActionType, Color>{
    ActivityActionType.create: ShadGreenColorScheme.dark().primary,
    ActivityActionType.update: ShadBlueColorScheme.dark().primary,
    ActivityActionType.delete: ShadRedColorScheme.dark().primary,
    ActivityActionType.copy: ShadOrangeColorScheme.dark().primary,
  };

  /// Green accent used for inserted rows, added flags, and `+` diff lines.
  static final addedColor = ShadGreenColorScheme.light().primary;

  /// Red accent used for deleted rows, removed flags, and `−` diff lines.
  static final removedColor = ShadRedColorScheme.light().primary;

  /// Orange accent used for primary-key rewrites and copy banners.
  static final warningColor = ShadOrangeColorScheme.light().primary;

  /// Blue accent used for row updates.
  static final updatedColor = ShadBlueColorScheme.light().primary;

  /// Cross-platform monospace font family fallback stack for keys and diffs.
  static const monospaceFallback = [
    'SF Mono',
    'Menlo',
    'Consolas',
    'monospace',
    'Microsoft YaHei UI',
  ];

  static const _fallbackFieldLabels = <String, Map<String, String>>{
    'creature_template': {'minlevel': '最低等级', 'maxlevel': '最高等级'},
  };

  static const _tableLabels = <String, String>{
    'achievement': '成就',
    'achievement_reward': '成就奖励',
    'area_table': '区域',
    'broadcast_text': '广播文本',
    'conditions': '条件',
    'creature_default_trainer': '生物训练师',
    'creature_equip_template': '生物装备',
    'creature_loot_template': '生物击杀掉落',
    'creature_onkill_reputation': '生物击杀声望',
    'creature_questender': '生物交付任务',
    'creature_questitem': '生物任务物品',
    'creature_queststarter': '生物接取任务',
    'creature_template': '生物模板',
    'creature_template_addon': '生物模板附加属性',
    'creature_template_model': '生物模型',
    'creature_template_movement': '生物移动参数',
    'creature_template_resistance': '生物抗性',
    'creature_template_spell': '生物法术',
    'creature_text': '生物台词',
    'dbc_achievement': '成就',
    'dbc_achievement_criteria': '成就条件',
    'dbc_area_table': '区域',
    'dbc_currency_types': '货币',
    'dbc_emotes_text': '表情文本',
    'dbc_emotes_text_data': '表情文本数据',
    'dbc_faction': '阵营',
    'dbc_faction_template': '阵营模板',
    'dbc_gem_properties': '宝石属性',
    'dbc_glyph_properties': '雕文属性',
    'dbc_holidays': '节日',
    'dbc_item_display_info': '物品外观',
    'dbc_item_extended_cost': '扩展价格',
    'dbc_item_random_properties': '随机属性',
    'dbc_item_random_suffix': '随机后缀',
    'dbc_item_set': '套装',
    'dbc_quest_faction_reward': '任务声望',
    'dbc_quest_info': '任务信息',
    'dbc_quest_sort': '任务排序',
    'dbc_scaling_stat_distribution': '属性缩放分布',
    'dbc_scaling_stat_values': '缩放属性值',
    'dbc_skill_line': '专业技能',
    'dbc_skill_line_ability': '专业技能法术',
    'dbc_skill_race_class_info': '专业种族职业限制',
    'dbc_spell': '法术',
    'dbc_spell_item_enchantment': '法术附魔',
    'dbc_talent': '天赋',
    'disables': '全局禁用',
    'disenchant_loot_template': '分解掉落',
    'fishing_loot_template': '钓鱼掉落',
    'game_event': '世界事件',
    'game_event_creature': '事件生物',
    'game_event_creature_quest': '事件生物任务',
    'game_event_gameobject': '事件物体',
    'game_event_gameobject_quest': '事件物体任务',
    'game_event_npc_vendor': '事件节日商人',
    'game_event_pool': '事件刷新池',
    'game_event_prerequisite': '事件前置依赖',
    'game_event_seasonal_questrelation': '事件季节任务',
    'game_tele': '传送点',
    'gameobject_loot_template': '游戏对象掉落',
    'gameobject_questender': '游戏对象交付任务',
    'gameobject_questitem': '游戏对象任务物品',
    'gameobject_queststarter': '游戏对象接取任务',
    'gameobject_template': '游戏对象',
    'gameobject_template_addon': '游戏对象附加属性',
    'gossip_menu': '对话菜单',
    'gossip_menu_option': '对话选项',
    'item_enchantment_template': '物品随机附魔',
    'item_loot_template': '物品开启掉落',
    'item_template': '物品模板',
    'mail_loot_template': '邮件掉落',
    'milling_loot_template': '研磨掉落',
    'npc_text': 'NPC 文本',
    'npc_vendor': 'NPC 商人',
    'page_text': '页面文本',
    'pickpocketing_loot_template': '偷窃掉落',
    'playercreateinfo': '出生信息',
    'playercreateinfo_action': '出生动作条',
    'playercreateinfo_cast_spell': '出生施放法术',
    'playercreateinfo_item': '出生物品',
    'playercreateinfo_skills': '出生技能',
    'playercreateinfo_spell_custom': '出生法术',
    'pool_creature': '刷新池生物成员',
    'pool_gameobject': '刷新池物体成员',
    'pool_pool': '刷新池子池成员',
    'pool_quest': '刷新池任务成员',
    'pool_template': '刷新池',
    'prospecting_loot_template': '选矿掉落',
    'quest_details': '任务详情表现',
    'quest_info': '任务信息',
    'quest_offer_reward': '任务奖励文本',
    'quest_request_items': '任务需求文本',
    'quest_sort': '任务排序',
    'quest_template': '任务模板',
    'quest_template_addon': '任务附加属性',
    'reference_loot_template': '关联掉落',
    'skill_line': '专业技能',
    'skinning_loot_template': '剥皮掉落',
    'smart_scripts': '内建脚本',
    'spell': '法术',
    'spell_area': '法术区域',
    'spell_bonus_data': '法术加成',
    'spell_custom_attr': '法术自定义属性',
    'spell_enchant_proc_data': '附魔触发数据',
    'spell_group': '法术分组',
    'spell_group_stack_rules': '法术组叠加规则',
    'spell_item_enchantment': '法术附魔',
    'spell_linked_spell': '关联法术',
    'spell_loot_template': '法术掉落',
    'spell_proc': '法术触发',
    'spell_ranks': '法术等级',
    'trainer': '训练师',
    'trainer_spell': '训练师法术',
    'waypoint_data': '路径点',
  };

  static Color actionColor(
    ActivityActionType type, {
    Brightness brightness = Brightness.light,
  }) => (brightness == Brightness.dark
      ? _darkActionColors
      : _lightActionColors)[type]!;

  static IconData actionIcon(ActivityActionType type) {
    return switch (type) {
      ActivityActionType.create => LucideIcons.plus,
      ActivityActionType.update => LucideIcons.squarePen,
      ActivityActionType.delete => LucideIcons.trash,
      ActivityActionType.copy => LucideIcons.copy,
    };
  }

  static Color addedColorFor(Brightness brightness) =>
      actionColor(ActivityActionType.create, brightness: brightness);

  /// Resolves generated [ColumnSemantics] for [table] and [column], tolerating
  /// optional `foxy.` prefixes and column casing differences.
  static ColumnSemantics? columnSemantics(String table, String column) {
    final tableSemantics = _tableSemantics(table);
    if (tableSemantics == null) return null;
    final exact = tableSemantics[column];
    if (exact != null) return exact;
    final lower = column.toLowerCase();
    for (final entry in tableSemantics.entries) {
      if (entry.key.toLowerCase() == lower) return entry.value;
    }
    return null;
  }

  /// Computes a bitwise diff for flag columns when both endpoints are integers.
  static ActivityFlagDiff? diffFlags(
    ActivityFieldChange change,
    ColumnSemantics? semantics,
  ) {
    if (semantics == null || semantics.kind != ColumnSemanticKind.flags) {
      return null;
    }
    final before = _asInt(change.before);
    final after = _asInt(change.after);
    if (before == null || after == null) return null;

    final addedMask = after & ~before;
    final removedMask = before & ~after;
    if (addedMask == 0 && removedMask == 0) return null;

    final added = <ActivityFlagDiffItem>[];
    final removed = <ActivityFlagDiffItem>[];
    var matchedAdded = 0;
    var matchedRemoved = 0;

    for (var i = 0; i < semantics.flags.length; i++) {
      final flag = semantics.flags[i];
      if (flag.value <= 0) continue;
      if ((addedMask & flag.value) == flag.value) {
        added.add(ActivityFlagDiffItem(label: flag.label, value: flag.value));
        matchedAdded |= flag.value;
      }
      if ((removedMask & flag.value) == flag.value) {
        removed.add(ActivityFlagDiffItem(label: flag.label, value: flag.value));
        matchedRemoved |= flag.value;
      }
    }

    final unknownAdded = addedMask & ~matchedAdded;
    if (unknownAdded != 0) {
      added.add(
        ActivityFlagDiffItem(
          label: '0x${unknownAdded.toRadixString(16).toUpperCase()}',
          value: unknownAdded,
        ),
      );
    }
    final unknownRemoved = removedMask & ~matchedRemoved;
    if (unknownRemoved != 0) {
      removed.add(
        ActivityFlagDiffItem(
          label: '0x${unknownRemoved.toRadixString(16).toUpperCase()}',
          value: unknownRemoved,
        ),
      );
    }

    return ActivityFlagDiff(
      before: before,
      after: after,
      added: added,
      removed: removed,
    );
  }

  /// Computes line-by-line diff sections, collapsing long unchanged stretches
  /// while keeping [contextLines] around each change.
  static List<ActivityDiffSection> diffLines(
    String before,
    String after, {
    int contextLines = 2,
  }) {
    final lines = _lineDiff(before.split('\n'), after.split('\n'));
    if (lines.isEmpty) return const [];

    final visible = List<bool>.filled(lines.length, false);
    var hasChanges = false;
    for (var i = 0; i < lines.length; i++) {
      if (!lines[i].isChanged) continue;
      hasChanges = true;
      final start = (i - contextLines).clamp(0, lines.length - 1);
      final end = (i + contextLines).clamp(0, lines.length - 1);
      for (var j = start; j <= end; j++) {
        visible[j] = true;
      }
    }
    if (!hasChanges) {
      return [ActivityDiffSection(lines: lines)];
    }

    // Short hidden runs (<= 3 lines) are cheaper to show directly than to
    // replace with a collapse indicator.
    final sections = <ActivityDiffSection>[];
    var index = 0;
    while (index < lines.length) {
      final isVisible = visible[index];
      final start = index;
      while (index < lines.length && visible[index] == isVisible) {
        index++;
      }
      final slice = lines.sublist(start, index);
      final shouldCollapse = !isVisible && slice.length >= 4;
      if (!shouldCollapse && sections.isNotEmpty && !sections.last.collapsed) {
        sections[sections.length - 1] = ActivityDiffSection(
          lines: [...sections.last.lines, ...slice],
        );
      } else {
        sections.add(
          ActivityDiffSection(lines: slice, collapsed: shouldCollapse),
        );
      }
    }
    return sections;
  }

  /// Resolves a human-readable field label, falling back to the column name.
  static String fieldLabel(String table, String column) {
    final bareTable = _stripSchema(table);
    return _fallbackFieldLabels[bareTable]?[column] ??
        columnSemantics(table, column)?.label ??
        column;
  }

  /// Formats a primary-key scalar without semantic translation.
  static String formatKeyValue(Object? value) => switch (value) {
    null => 'NULL',
    '' => '空字符串',
    _ => '$value',
  };

  /// Formats a single value with optional enum translation.
  static String formatValue(Object? value, {ColumnSemantics? semantics}) {
    if (value == null) return 'NULL';
    if (value == '') return '空字符串';
    if (semantics?.kind == ColumnSemanticKind.enumValues) {
      final intValue = _asInt(value);
      final label = intValue == null ? null : semantics!.values[intValue];
      if (label != null) return '$label ($intValue)';
    }
    return '$value';
  }

  /// Returns whether [value] represents an empty sentinel (`null` or `''`).
  static bool isEmptySentinel(Object? value) => value == null || value == '';

  static Color removedColorFor(Brightness brightness) =>
      actionColor(ActivityActionType.delete, brightness: brightness);

  /// Resolves a Chinese display name for a table or module identifier,
  /// returning null when no label is known.
  static String? tableDisplayName(String tableOrModule) {
    final bare = _stripSchema(tableOrModule);
    final exact = _tableLabels[bare];
    if (exact != null) return exact;
    if (bare.endsWith('_locale')) {
      final base = bare.substring(0, bare.length - '_locale'.length);
      final baseLabel = _tableLabels[base];
      if (baseLabel != null) return '$baseLabel本地化';
    }
    return null;
  }

  static String timeAgo(DateTime dateTime, {DateTime? now}) {
    final current = now ?? DateTime.now();
    final diff = current.difference(dateTime);
    if (diff.inMinutes < 1) return '刚刚';
    if (diff.inMinutes < 60) return '${diff.inMinutes} 分钟前';
    if (diff.inHours < 24) return '${diff.inHours} 小时前';
    if (diff.inDays < 30) return '${diff.inDays} 天前';
    return '${dateTime.month}-${dateTime.day}';
  }

  static String timestamp(DateTime value) {
    final local = value.toLocal();
    final date = [local.year, local.month, local.day].map(_pad).join('-');
    final time = [local.hour, local.minute, local.second].map(_pad).join(':');
    return '$date $time';
  }

  static Color updatedColorFor(Brightness brightness) =>
      actionColor(ActivityActionType.update, brightness: brightness);

  static Color warningColorFor(Brightness brightness) =>
      actionColor(ActivityActionType.copy, brightness: brightness);

  static int? _asInt(Object? value) => switch (value) {
    final int number => number,
    final num number when number == number.toInt() => number.toInt(),
    final String text => int.tryParse(text.trim()),
    _ => null,
  };

  // The table stores the longest common subsequence length for each suffix.
  // Very large fields can still show both versions without allocating that table.
  static List<ActivityDiffLine> _lineDiff(
    List<String> before,
    List<String> after,
  ) {
    final width = after.length + 1;
    if ((before.length + 1) * width > 50000) {
      return [
        ...before.map((line) => ActivityDiffLine('-', line)),
        ...after.map((line) => ActivityDiffLine('+', line)),
      ];
    }
    final lengths = List<int>.filled((before.length + 1) * width, 0);
    for (var old = before.length - 1; old >= 0; old--) {
      for (var next = after.length - 1; next >= 0; next--) {
        final index = old * width + next;
        final dropOld = lengths[index + width];
        final addNew = lengths[index + 1];
        lengths[index] = before[old] == after[next]
            ? 1 + lengths[index + width + 1]
            : dropOld >= addNew
            ? dropOld
            : addNew;
      }
    }

    final result = <ActivityDiffLine>[];
    var old = 0;
    var next = 0;
    while (old < before.length || next < after.length) {
      final index = old * width + next;
      if (old < before.length &&
          next < after.length &&
          before[old] == after[next]) {
        result.add(ActivityDiffLine(' ', before[old++]));
        next++;
      } else if (old < before.length &&
          (next == after.length ||
              lengths[index + width] >= lengths[index + 1])) {
        result.add(ActivityDiffLine('-', before[old++]));
      } else {
        result.add(ActivityDiffLine('+', after[next++]));
      }
    }
    return result;
  }

  static String _pad(int value) => value.toString().padLeft(2, '0');

  static String _stripSchema(String table) {
    final dot = table.lastIndexOf('.');
    return dot == -1 ? table : table.substring(dot + 1);
  }

  static Map<String, ColumnSemantics>? _tableSemantics(String table) {
    return AgentFieldSemantics.values[table] ??
        AgentFieldSemantics.values['foxy.$table'] ??
        AgentFieldSemantics.values[_stripSchema(table)];
  }
}
