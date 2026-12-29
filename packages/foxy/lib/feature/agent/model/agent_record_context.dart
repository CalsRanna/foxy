import 'package:collection/collection.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Current detail-page record context attached to a Lorekeeper conversation.
///
/// Displayed as a clearable chip above the composer and injected into the first
/// prompt sent to the model so the user can ask follow-up questions about the
/// active record without repeating its table or primary key.
final class AgentRecordContext {
  /// Normalized physical table name (e.g. `item_template`, `foxy.dbc_spell`).
  final String table;

  /// Human-readable localized label for [table].
  final FoxyMessage tableLabel;

  /// Formatted key shown on the detail page (e.g. `#19019`, `#10184:0`).
  final String recordKey;

  /// Optional display name of the record (e.g. `Thunderfury`).
  final String? recordName;

  /// Exact primary key column-to-value pairs used to identify and query the row.
  final Map<String, Object?> keyValues;

  /// Compact key field summary loaded from the database (column -> value).
  final Map<String, String> summaryFields;

  /// Whether [summaryFields] is currently being fetched in the background.
  final bool loadingSummary;

  const AgentRecordContext({
    required this.table,
    required this.tableLabel,
    required this.recordKey,
    this.recordName,
    this.keyValues = const {},
    this.summaryFields = const {},
    this.loadingSummary = false,
  });

  /// Compact display label shown in the composer chip and user message tag.
  String get displayLabel => displayLabelFor(FoxyTexts.chinese);

  @override
  int get hashCode => Object.hash(
    table,
    tableLabel,
    recordKey,
    recordName,
    const MapEquality<String, Object?>().hash(keyValues),
    const MapEquality<String, String>().hash(summaryFields),
    loadingSummary,
  );

  /// Concise one-line preview of loaded summary fields, or `null` when empty.
  String? get summaryPreview {
    if (summaryFields.isEmpty) return null;
    return summaryFields.entries
        .take(4)
        .map((entry) => '${entry.key}=${entry.value}')
        .join(' · ');
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AgentRecordContext &&
          table == other.table &&
          tableLabel == other.tableLabel &&
          recordKey == other.recordKey &&
          recordName == other.recordName &&
          const MapEquality<String, Object?>().equals(
            keyValues,
            other.keyValues,
          ) &&
          const MapEquality<String, String>().equals(
            summaryFields,
            other.summaryFields,
          ) &&
          loadingSummary == other.loadingSummary;

  /// Builds the full model prompt containing the attached record context and
  /// the user's [question].
  String buildPrompt(String question) {
    final lines = <String>[
      '[当前 Foxy 详情页记录上下文]',
      '- 表名：$table（${FoxyTexts.chinese.resolve(tableLabel)}）',
      if (keyValues.isNotEmpty)
        '- 主键：${keyValues.entries.map((entry) => '${entry.key}=${entry.value}').join(', ')}（显示标识 $recordKey）'
      else
        '- 主键：$recordKey',
    ];
    final trimmedName = recordName?.trim();
    if (trimmedName != null && trimmedName.isNotEmpty) {
      lines.add('- 名称：$trimmedName');
    }
    if (summaryFields.isNotEmpty) {
      final fields = summaryFields.entries
          .map((entry) => '${entry.key}=${entry.value}')
          .join(', ');
      lines.add('- 关键字段摘要：$fields');
    }
    lines
      ..add('')
      ..add('用户问题：')
      ..add(question);
    return lines.join('\n');
  }

  AgentRecordContext copyWith({
    Map<String, String>? summaryFields,
    bool? loadingSummary,
  }) => AgentRecordContext(
    table: table,
    tableLabel: tableLabel,
    recordKey: recordKey,
    recordName: recordName,
    keyValues: keyValues,
    summaryFields: summaryFields ?? this.summaryFields,
    loadingSummary: loadingSummary ?? this.loadingSummary,
  );

  String displayLabelFor(FoxyTexts texts) {
    final label = texts.resolve(tableLabel);
    final trimmedName = recordName?.trim();
    if (trimmedName != null && trimmedName.isNotEmpty) {
      return '$label $recordKey · $trimmedName';
    }
    return '$label $recordKey';
  }
}
