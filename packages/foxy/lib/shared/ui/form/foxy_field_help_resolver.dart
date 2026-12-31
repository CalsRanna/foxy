import 'package:flutter/widgets.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_signed_entity_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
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

  final FoxyTexts? texts;
  final Map<String, Map<String, ColumnSemantics>> semantics;
  final FoxyMessage? Function(String table) tableLabelOf;
  const FoxyFieldHelpResolver({
    this.texts,
    required this.semantics,
    required this.tableLabelOf,
  });

  FoxyTexts get _texts {
    final resolved = texts;
    if (resolved == null) {
      throw StateError(
        'FoxyFieldHelpResolver must be localized with texts before resolving',
      );
    }
    return resolved;
  }

  FoxyFieldHelpResolver localized(FoxyTexts texts) => FoxyFieldHelpResolver(
    semantics: semantics,
    tableLabelOf: tableLabelOf,
    texts: texts,
  );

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
    return _texts.common.parenthesized(
      label: _texts.resolve(entry.value.label),
      detail: entry.key,
    );
  }

  FoxyFormFieldHelp? _format(
    String column,
    ColumnSemantics semantics,
    Map<String, ColumnSemantics> tableSemantics,
  ) {
    final description = semantics.description == null
        ? null
        : _texts.resolve(semantics.description!).trim();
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
                title: _texts.resolve(semantics.label),
                column: column,
                summary: hasDescription
                    ? description
                    : _texts.help.specialValues,
                details: specialEntries,
              ),
      ColumnSemanticKind.text =>
        !hasDescription
            ? null
            : FoxyFormFieldHelp(
                title: _texts.resolve(semantics.label),
                column: column,
                summary: description,
              ),
      ColumnSemanticKind.enumValues || ColumnSemanticKind.enumList =>
        !hasDescription
            ? null
            : FoxyFormFieldHelp(
                title: _texts.resolve(semantics.label),
                column: column,
                summary: description,
              ),
      ColumnSemanticKind.flags =>
        !hasDescription && specialEntries.isEmpty
            ? null
            : FoxyFormFieldHelp(
                title: _texts.resolve(semantics.label),
                column: column,
                summary: hasDescription
                    ? description
                    : _texts.help.specialValues,
                details: specialEntries,
              ),
      ColumnSemanticKind.conditional => _formatConditional(
        column,
        semantics,
        tableSemantics,
        hasDescription ? description : null,
      ),
      ColumnSemanticKind.unused => FoxyFormFieldHelp(
        title: _texts.resolve(semantics.label),
        column: column,
        summary: hasDescription ? description : _texts.help.fieldUnused,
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
        ? _texts.help.meaningDependsOnOtherFields
        : _texts.help.dependsOn(
            dependencyLabels.join(_texts.common.listSeparator),
          );
    final branches = semantics.branches;
    final distinctLabels = <String>{};
    for (final branch in branches) {
      final branchText = _texts.resolve(branch.label).trim();
      final text = branchText.isNotEmpty
          ? branchText
          : _texts.resolve(branch.semantics.label).trim();
      if (text.isNotEmpty) distinctLabels.add(text);
    }
    final preview = [
      for (final label in distinctLabels.take(_maxBranchPreviewItems))
        (key: '•', value: label),
    ];
    final footnote = distinctLabels.length > _maxBranchPreviewItems
        ? _texts.help.kindOfBranchMeaning('${distinctLabels.length}')
        : null;
    return FoxyFormFieldHelp(
      title: _texts.resolve(semantics.label),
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
        (
          key: _texts.help.negative,
          value: _texts.resolve(reference.negativeMeaning!),
        ),
      ...specialEntries,
    ];
    if (description == null && details.isEmpty) return null;
    final targetLabel = tableLabelOf(reference.table);
    final target = targetLabel == null
        ? '${reference.table}.${reference.column}'
        : _texts.common.parenthesized(
            label: _texts.resolve(targetLabel),
            detail: '${reference.table}.${reference.column}',
          );
    return FoxyFormFieldHelp(
      title: _texts.resolve(semantics.label),
      column: column,
      summary: description ?? _texts.help.references(target),
      details: details,
    );
  }

  List<({String key, String value})> _sortedSpecialValues(
    Map<int, FoxyMessage> specialValues,
  ) {
    final keys = specialValues.keys.toList()..sort();
    return [
      for (final key in keys)
        (key: '$key', value: _texts.resolve(specialValues[key]!)),
    ];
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
