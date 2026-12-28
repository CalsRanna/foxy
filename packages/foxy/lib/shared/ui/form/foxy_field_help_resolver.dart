import 'package:flutter/widgets.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_signed_entity_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_ui/foxy_ui.dart';

/// Resolves [FoxyFormFieldHelp] for form fields solely from the unified
/// `ColumnSemantics` registry (`GameDataFieldSemantics`).
///
/// Only fields that add information beyond the form control itself are shown:
/// fields with an explicit `description`, or structural semantics that a picker
/// does not already spell out (`negativeMeaning`, `specialValues`,
/// `conditional`, `unused`).
class FoxyFieldHelpResolver {
  static const _maxBranchPreviewItems = 6;

  final Map<String, Map<String, ColumnSemantics>> semantics;
  final String? Function(String table) tableLabelOf;

  const FoxyFieldHelpResolver({
    required this.semantics,
    required this.tableLabelOf,
  });

  /// Resolves field help for [table] and [column], returning `null` when the
  /// column has no actionable help beyond its control.
  FoxyFormFieldHelp? resolve(String table, String column) {
    final tableSemantics = _tableSemantics(table);
    if (tableSemantics == null) return null;
    final entry = _columnEntry(tableSemantics, column);
    if (entry == null) return null;
    return _format(entry.key, entry.value, tableSemantics);
  }

  /// Resolves field help for a [FoxyFormItem] inside [table], preferring an
  /// explicit [fieldKey] and falling back to the input widget's `placeholder`.
  FoxyFormFieldHelp? resolveForWidget(
    String table,
    Widget child,
    String? fieldKey,
  ) {
    final column = (fieldKey ?? extractColumnName(child))?.trim();
    if (column == null || column.isEmpty) return null;
    return resolve(table, column);
  }

  MapEntry<String, ColumnSemantics>? _columnEntry(
    Map<String, ColumnSemantics> tableSemantics,
    String column,
  ) {
    final exact = tableSemantics[column];
    if (exact != null) return MapEntry(column, exact);
    final lower = column.toLowerCase();
    for (final entry in tableSemantics.entries) {
      if (entry.key.toLowerCase() == lower) return entry;
    }
    return null;
  }

  String _dependencyDisplayName(
    String column,
    Map<String, ColumnSemantics> tableSemantics,
  ) {
    final entry = _columnEntry(tableSemantics, column);
    if (entry == null) return column;
    return '${entry.value.label}（${entry.key}）';
  }

  FoxyFormFieldHelp? _format(
    String column,
    ColumnSemantics semantics,
    Map<String, ColumnSemantics> tableSemantics,
  ) {
    final description = semantics.description?.trim();
    final hasDescription = description != null && description.isNotEmpty;
    final specialEntries = _sortedSpecialValues(semantics.specialValues);
    return switch (semantics.kind) {
      ColumnSemanticKind.reference => _formatReference(
        column,
        semantics,
        specialEntries,
        hasDescription ? description : null,
      ),
      ColumnSemanticKind.number =>
        !hasDescription && specialEntries.isEmpty
            ? null
            : FoxyFormFieldHelp(
                title: semantics.label,
                column: column,
                summary: hasDescription ? description : '特殊数值说明',
                details: specialEntries,
              ),
      ColumnSemanticKind.text =>
        !hasDescription
            ? null
            : FoxyFormFieldHelp(
                title: semantics.label,
                column: column,
                summary: description,
              ),
      ColumnSemanticKind.enumValues || ColumnSemanticKind.enumList =>
        !hasDescription
            ? null
            : FoxyFormFieldHelp(
                title: semantics.label,
                column: column,
                summary: description,
              ),
      ColumnSemanticKind.flags =>
        !hasDescription && specialEntries.isEmpty
            ? null
            : FoxyFormFieldHelp(
                title: semantics.label,
                column: column,
                summary: hasDescription ? description : '特殊数值说明',
                details: specialEntries,
              ),
      ColumnSemanticKind.conditional => _formatConditional(
        column,
        semantics,
        tableSemantics,
        hasDescription ? description : null,
      ),
      ColumnSemanticKind.unused => FoxyFormFieldHelp(
        title: semantics.label,
        column: column,
        summary: hasDescription ? description : '当前版本未使用该字段',
      ),
    };
  }

  FoxyFormFieldHelp _formatConditional(
    String column,
    ColumnSemantics semantics,
    Map<String, ColumnSemantics> tableSemantics,
    String? description,
  ) {
    final dependencyLabels = [
      for (final dep in semantics.dependsOn)
        _dependencyDisplayName(dep, tableSemantics),
    ];
    final fallbackSummary = dependencyLabels.isEmpty
        ? '字段含义随同行条件变化'
        : '含义随「${dependencyLabels.join('、')}」变化';
    final branches = semantics.branches;
    final distinctLabels = <String>{};
    for (final branch in branches) {
      final text = branch.label.trim().isNotEmpty
          ? branch.label.trim()
          : branch.semantics.label.trim();
      if (text.isNotEmpty) distinctLabels.add(text);
    }
    final preview = [
      for (final label in distinctLabels.take(_maxBranchPreviewItems))
        (key: '•', value: label),
    ];
    final footnote = distinctLabels.length > _maxBranchPreviewItems
        ? '共 ${distinctLabels.length} 种分支含义'
        : null;
    return FoxyFormFieldHelp(
      title: semantics.label,
      column: column,
      summary: description ?? fallbackSummary,
      details: preview,
      footnote: footnote,
    );
  }

  FoxyFormFieldHelp? _formatReference(
    String column,
    ColumnSemantics semantics,
    List<({String key, String value})> specialEntries,
    String? description,
  ) {
    final reference = semantics.reference;
    if (reference == null) return null;
    final details = [
      if (reference.negativeMeaning != null)
        (key: '负数', value: reference.negativeMeaning!),
      ...specialEntries,
    ];
    if (description == null && details.isEmpty) return null;
    final targetLabel = tableLabelOf(reference.table);
    final target = targetLabel == null
        ? '${reference.table}.${reference.column}'
        : '$targetLabel（${reference.table}.${reference.column}）';
    return FoxyFormFieldHelp(
      title: semantics.label,
      column: column,
      summary: description ?? '关联 $target',
      details: details,
    );
  }

  List<({String key, String value})> _sortedSpecialValues(
    Map<int, String> specialValues,
  ) {
    final keys = specialValues.keys.toList()..sort();
    return [for (final key in keys) (key: '$key', value: specialValues[key]!)];
  }

  Map<String, ColumnSemantics>? _tableSemantics(String table) {
    final direct = semantics[table];
    if (direct != null) return direct;
    final withFoxy = semantics['foxy.$table'];
    if (withFoxy != null) return withFoxy;
    final dot = table.lastIndexOf('.');
    if (dot != -1) {
      return semantics[table.substring(dot + 1)];
    }
    return null;
  }

  /// Extracts the physical column name from standard Foxy form controls whose
  /// `placeholder` holds the column name (enforced by `standard_input_placeholder`).
  static String? extractColumnName(Widget child) {
    return switch (child) {
      FoxyNumberInput(:final placeholder) => placeholder,
      FoxyStringInput(:final placeholder) => placeholder,
      FoxyEnumPicker(:final placeholder) => placeholder,
      FoxyFlagPicker(:final placeholder) => placeholder,
      FoxyEntityPicker(:final placeholder) => placeholder,
      FoxySignedEntityPicker(:final placeholder) => placeholder,
      FoxyLocalePicker(:final placeholder) => placeholder,
      _ => null,
    };
  }
}
