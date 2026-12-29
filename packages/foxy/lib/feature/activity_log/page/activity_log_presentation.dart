import 'package:flutter/widgets.dart';
import 'package:foxy/app/catalog/table_display_names.dart';
import 'package:foxy/feature/game_data/semantics/game_data_field_semantics.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';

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
  final FoxyMessage label;
  final int value;

  const ActivityFlagDiffItem({required this.label, required this.value});
}

/// Shared visual tokens, semantic formatters, and diff helpers for dashboard
/// activity logs.
abstract final class ActivityLogPresentation {
  static const _fallbackFieldLabels = <String, Map<String, FoxyMessage>>{
    'creature_template': {
      'minlevel': FoxyMsg.metadataActivityLogPresentationMinLevel,
      'maxlevel': FoxyMsg.metadataActivityLogPresentationMaxLevel,
    },
  };

  static Color actionColor(
    ActivityActionType type, {
    Brightness brightness = Brightness.light,
  }) {
    final colors = FoxyTheme.colorsFor(FoxyThemePreset.foxy, brightness);
    return switch (type) {
      ActivityActionType.create => colors.successAccent,
      ActivityActionType.update => colors.infoAccent,
      ActivityActionType.delete => colors.destructive,
      ActivityActionType.copy => colors.warningAccent,
    };
  }

  static IconData actionIcon(ActivityActionType type) {
    return switch (type) {
      ActivityActionType.create => HugeIcons.strokeRoundedAdd01,
      ActivityActionType.update => HugeIcons.strokeRoundedSquarePen,
      ActivityActionType.delete => HugeIcons.strokeRoundedDelete02,
      ActivityActionType.copy => HugeIcons.strokeRoundedCopy01,
    };
  }

  static Color addedColorFor(Brightness brightness) =>
      actionColor(ActivityActionType.create, brightness: brightness);

  /// Only interpret values using evidence in this log entry. Updates can
  /// contain just keys and changed columns, with no full row snapshots.
  static (ColumnSemantics?, ColumnSemantics?) changeSemantics(
    ActivityRowChange row,
    String column,
  ) {
    final field = columnSemantics(row.table, column);
    if (field == null || field.kind != ColumnSemanticKind.conditional) {
      return (field, field);
    }
    // Share branch instances so flag diffs can require the same definition.
    final branches = field.branches;
    ColumnSemantics? resolve(bool before) {
      final values = {
        ...?before ? row.beforeKey : row.afterKey,
        ...?before ? row.beforeRow : row.afterRow,
        for (final entry in row.changes.entries)
          entry.key: before ? entry.value.before : entry.value.after,
      };
      final normalized = {
        for (final entry in values.entries)
          entry.key.toLowerCase(): _asInt(entry.value),
      };
      final context = {
        for (final name in field.dependsOn)
          if (normalized[name.toLowerCase()] case final int value) name: value,
      };
      final match = branches
          .where(
            (branch) =>
                branch.when.every((condition) => condition.matches(context)),
          )
          .singleOrNull;
      // A missing condition is a wildcard for queries, not proof for a log.
      if (match == null ||
          match.when.any(
            (condition) => !context.containsKey(condition.column),
          )) {
        return null;
      }
      return match.semantics;
    }

    return (resolve(true), resolve(false));
  }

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
          label: FoxyMessage.literal(
            '0x${unknownAdded.toRadixString(16).toUpperCase()}',
          ),
          value: unknownAdded,
        ),
      );
    }
    final unknownRemoved = removedMask & ~matchedRemoved;
    if (unknownRemoved != 0) {
      removed.add(
        ActivityFlagDiffItem(
          label: FoxyMessage.literal(
            '0x${unknownRemoved.toRadixString(16).toUpperCase()}',
          ),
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
  static String fieldLabel(String table, String column, {FoxyTexts? texts}) {
    final bareTable = _stripSchema(table);
    final fallback = _fallbackFieldLabels[bareTable]?[column];
    if (fallback != null) return (texts ?? FoxyTexts.chinese).resolve(fallback);
    final label = columnSemantics(table, column)?.label;
    if (label == null) return column;
    return (texts ?? FoxyTexts.chinese).resolve(label);
  }

  /// Formats a primary-key scalar without semantic translation.
  static String formatKeyValue(
    Object? value, {
    FoxyTexts? texts,
  }) => switch (value) {
    null => 'NULL',
    '' =>
      (texts ?? FoxyTexts.chinese).activity.activityLogPresentation.emptyString,
    _ => '$value',
  };

  /// Formats enum labels and special numeric values with their stored ID.
  static String formatValue(
    Object? value, {
    ColumnSemantics? semantics,
    FoxyTexts? texts,
  }) {
    if (value == null) return 'NULL';
    if (value == '') {
      return (texts ?? FoxyTexts.chinese)
          .activity
          .activityLogPresentation
          .emptyString;
    }
    if (semantics != null) {
      final stored = semantics.kind == ColumnSemanticKind.enumList
          ? value
          : _asInt(value);
      final label = semantics.valueLabel(stored, texts: texts);
      if (label != null) {
        // Some options already include their ID to distinguish identical labels.
        if (stored is int && label.endsWith('（$stored）')) return label;
        return '$label ($stored)';
      }
    }
    return '$value';
  }

  /// Returns whether [value] represents an empty sentinel (`null` or `''`).
  static bool isEmptySentinel(Object? value) => value == null || value == '';

  static Color removedColorFor(Brightness brightness) =>
      actionColor(ActivityActionType.delete, brightness: brightness);

  /// Resolves a Chinese display name for a table or module identifier,
  /// returning null when no label is known.
  static String? tableDisplayName(String tableOrModule, {FoxyTexts? texts}) =>
      TableDisplayNames.of(tableOrModule, texts: texts);

  static String timeAgo(DateTime dateTime, {DateTime? now, FoxyTexts? texts}) {
    final current = now ?? DateTime.now();
    final diff = current.difference(dateTime);
    if (diff.inMinutes < 1) {
      return (texts ?? FoxyTexts.chinese)
          .activity
          .activityLogPresentation
          .justNow;
    }
    if (diff.inMinutes < 60) {
      return (texts ?? FoxyTexts.chinese).activity.activityLogPresentation
          .minAgo('${diff.inMinutes}');
    }
    if (diff.inHours < 24) {
      return (texts ?? FoxyTexts.chinese).activity.activityLogPresentation.hAgo(
        '${diff.inHours}',
      );
    }
    if (diff.inDays < 30) {
      return (texts ?? FoxyTexts.chinese).activity.activityLogPresentation.dAgo(
        '${diff.inDays}',
      );
    }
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
    return GameDataFieldSemantics.values[table] ??
        GameDataFieldSemantics.values['foxy.$table'] ??
        GameDataFieldSemantics.values[_stripSchema(table)];
  }
}
