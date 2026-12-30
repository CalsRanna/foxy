import 'package:foxy_agent/src/agent_tool.dart';
import 'package:foxy_agent/src/tools/column_semantics.dart';
import 'package:foxy_agent/src/tools/read_only_tool_input.dart';
import 'package:foxy_agent/src/tools/table_catalog.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Describes catalog references in either direction for one table.
///
/// Each edge names the source and target table/column so the model can build
/// `JOIN ... ON` conditions for `query_sql`.
final class DescribeReferencesTool extends AgentTool {
  final TableCatalog catalog;

  const DescribeReferencesTool(this.catalog);

  @override
  String get description =>
      'List incoming and outgoing catalog references for a table, including '
      'known logical and conditional relationships. Use the source and target '
      'columns to join related records. By default match source = target. '
      'For matchMode signed use ABS(source) = target and read negativeMeaning. '
      'For negated use -source = target. Keep original row keys. When '
      'an edge has conditional=true, call describe_field_values on the source '
      'column with includeBranches=true to get all required when conditions '
      'before joining.';

  @override
  Map<String, Object?> get inputSchema => const {
    'type': 'object',
    'properties': {
      'table': {
        'type': 'string',
        'description': 'Table name from list_tables.',
      },
    },
    'required': ['table'],
    'additionalProperties': false,
  };

  @override
  String get name => 'describe_references';

  @override
  Future<Object?> call(Map<String, Object?> arguments) async {
    final resolved = resolveTable(catalog, arguments['table']);
    final table = resolved.table;
    if (table == null) return resolved.error!;
    final incoming = <Map<String, Object?>>[];
    final outgoing = <Map<String, Object?>>[];
    for (final source in catalog.tables) {
      for (final column in source.columns) {
        final semantics = column.semantics;
        if (semantics == null) continue;
        final reference = semantics.reference;
        if (reference != null) {
          _addEdge(
            table: table,
            source: source,
            column: column,
            reference: reference,
            matchMode: reference.matchMode,
            incoming: incoming,
            outgoing: outgoing,
          );
          continue;
        }
        if (semantics.kind != ColumnSemanticKind.conditional) continue;
        final seen = <(String, String, ReferenceMatchMode)>{};
        for (final branch in semantics.branches) {
          final branchReference = branch.semantics.reference;
          if (branchReference == null) continue;
          final target = catalog.find(branchReference.table);
          final targetColumn = target?.findColumn(branchReference.column);
          if (target == null || targetColumn == null) {
            continue;
          }
          final mode = branchReference.matchModeFor(column.name, branch.when);
          if (!seen.add((target.qualifiedName, targetColumn.name, mode))) {
            continue;
          }
          _addEdge(
            table: table,
            source: source,
            column: column,
            reference: branchReference,
            matchMode: mode,
            incoming: incoming,
            outgoing: outgoing,
            conditional: true,
            dependsOn: semantics.dependsOn,
          );
        }
      }
    }
    return {
      'table': table.qualifiedName,
      'incoming': incoming,
      'outgoing': outgoing,
    };
  }

  void _addEdge({
    required TableInfo table,
    required TableInfo source,
    required ColumnInfo column,
    required ColumnReference reference,
    required ReferenceMatchMode matchMode,
    required List<Map<String, Object?>> incoming,
    required List<Map<String, Object?>> outgoing,
    bool conditional = false,
    List<String> dependsOn = const [],
  }) {
    final target = catalog.find(reference.table);
    final targetColumn = target?.findColumn(reference.column);
    if (target == null || targetColumn == null) {
      return;
    }
    if (source != table && target != table) return;
    final edge = {
      'sourceTable': source.qualifiedName,
      'sourceColumn': column.name,
      'targetTable': target.qualifiedName,
      'targetColumn': targetColumn.name,
      ...reference.matchDetails(matchMode, texts: FoxyTexts.chinese),
      if (conditional) 'conditional': true,
      if (conditional && dependsOn.isNotEmpty) 'dependsOn': dependsOn,
    };
    if (source == table) outgoing.add(edge);
    if (target == table) incoming.add(edge);
  }
}
