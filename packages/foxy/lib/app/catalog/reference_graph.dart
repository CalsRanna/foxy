import 'package:foxy/app/catalog/table_display_names.dart';
import 'package:foxy_agent/foxy_agent.dart';

/// Directed foreign-key edge from a source column to a target table/column.
final class ReferenceEdge {
  /// Normalized source table name (e.g. `npc_vendor`, `foxy.dbc_spell`).
  final String sourceTable;

  /// Physical source column name in [sourceTable].
  final String sourceColumn;

  /// Human-readable Chinese label of the referencing field.
  final String fieldLabel;

  /// Normalized target table name (e.g. `item_template`, `foxy.dbc_spell`).
  final String targetTable;

  /// Physical target column name in [targetTable].
  final String targetColumn;

  /// Row-level predicates that must hold for this edge to apply.
  final List<ColumnSemanticCondition> conditions;

  /// Optional human-readable label describing the conditional branch.
  final String? branchLabel;

  /// Value matching rule between [sourceColumn] and the target key.
  final ReferenceMatchMode matchMode;

  const ReferenceEdge({
    required this.sourceTable,
    required this.sourceColumn,
    required this.fieldLabel,
    required this.targetTable,
    required this.targetColumn,
    this.conditions = const [],
    this.branchLabel,
    this.matchMode = ReferenceMatchMode.exact,
  });

  bool get isConditional => conditions.isNotEmpty;

  bool get isSourceDbcTable => ReferenceGraph.isDbcTableName(sourceTable);

  bool get isTargetDbcTable => ReferenceGraph.isDbcTableName(targetTable);

  /// Display label for [sourceTable], falling back to the raw table name.
  String get sourceTableLabel =>
      TableDisplayNames.of(sourceTable) ?? sourceTable;

  /// Display label for [targetTable], falling back to the raw table name.
  String get targetTableLabel =>
      TableDisplayNames.of(targetTable) ?? targetTable;

  ReferenceEdge copyWith({
    String? sourceTable,
    String? sourceColumn,
    String? fieldLabel,
    String? targetTable,
    String? targetColumn,
    List<ColumnSemanticCondition>? conditions,
    String? branchLabel,
    ReferenceMatchMode? matchMode,
  }) => ReferenceEdge(
    sourceTable: sourceTable ?? this.sourceTable,
    sourceColumn: sourceColumn ?? this.sourceColumn,
    fieldLabel: fieldLabel ?? this.fieldLabel,
    targetTable: targetTable ?? this.targetTable,
    targetColumn: targetColumn ?? this.targetColumn,
    conditions: conditions ?? this.conditions,
    branchLabel: branchLabel ?? this.branchLabel,
    matchMode: matchMode ?? this.matchMode,
  );
}

/// Read-only reverse foreign-key index built from generated column semantics.
///
/// All static and polymorphic reference edges originate from entity-level
/// `@FoxyFieldMeaning` annotations compiled into `GameDataFieldSemantics.values`.
/// Negative-only conditional branches (`sourceColumn < 0`) automatically infer
/// [ReferenceMatchMode.negated], while columns that accept both positive and
/// negative values for the same target are listed in
/// [defaultMatchModeOverrides].
final class ReferenceGraph {
  /// Match-mode overrides for signed foreign-key columns where both `+id` and
  /// `-id` reference the same target row.
  static const defaultMatchModeOverrides =
      <(String, String), ReferenceMatchMode>{
        ('game_event_creature', 'evententry'): ReferenceMatchMode.signed,
        ('game_event_gameobject', 'evententry'): ReferenceMatchMode.signed,
        ('quest_template_addon', 'nextquestid'): ReferenceMatchMode.signed,
        ('quest_template_addon', 'prevquestid'): ReferenceMatchMode.signed,
        ('spell_area', 'aura_spell'): ReferenceMatchMode.signed,
        ('spell_linked_spell', 'spell_effect'): ReferenceMatchMode.signed,
        ('spell_linked_spell', 'spell_trigger'): ReferenceMatchMode.signed,
        ('spell_proc', 'spellid'): ReferenceMatchMode.signed,
      };

  final List<ReferenceEdge> _allEdges;
  final Map<String, List<ReferenceEdge>> _incomingByTable;
  final Map<(String, String), List<ReferenceEdge>> _incomingByTarget;
  final Map<String, List<ReferenceEdge>> _outgoingByTable;

  factory ReferenceGraph.fromSemantics(
    Map<String, Map<String, ColumnSemantics>> semantics, {
    List<ReferenceEdge> supplementalEdges = const [],
    Map<(String, String), ReferenceMatchMode> matchModeOverrides =
        defaultMatchModeOverrides,
  }) {
    final normalizedOverrides = <(String, String), ReferenceMatchMode>{
      for (final entry in matchModeOverrides.entries)
        (normalizeTableName(entry.key.$1), entry.key.$2.toLowerCase()):
            entry.value,
    };

    final deduped = <String, ReferenceEdge>{};

    void recordEdge(ReferenceEdge rawEdge) {
      final edge = rawEdge.copyWith(
        sourceTable: normalizeTableName(rawEdge.sourceTable),
        targetTable: normalizeTableName(rawEdge.targetTable),
        conditions: List<ColumnSemanticCondition>.unmodifiable(
          rawEdge.conditions,
        ),
      );
      deduped[_edgeSignature(edge)] = edge;
    }

    for (final tableEntry in semantics.entries) {
      final sourceTable = normalizeTableName(tableEntry.key);
      for (final columnEntry in tableEntry.value.entries) {
        final sourceColumn = columnEntry.key;
        final columnSemantics = columnEntry.value;
        final overrideMode =
            normalizedOverrides[(sourceTable, sourceColumn.toLowerCase())];

        if (columnSemantics.kind == ColumnSemanticKind.reference &&
            columnSemantics.reference != null) {
          final reference = columnSemantics.reference!;
          recordEdge(
            ReferenceEdge(
              sourceTable: sourceTable,
              sourceColumn: sourceColumn,
              fieldLabel: columnSemantics.label,
              targetTable: reference.table,
              targetColumn: reference.column,
              matchMode: overrideMode ?? ReferenceMatchMode.exact,
            ),
          );
          continue;
        }

        if (columnSemantics.kind == ColumnSemanticKind.conditional) {
          for (final branch in columnSemantics.branches) {
            final branchSemantics = branch.semantics;
            if (branchSemantics.kind != ColumnSemanticKind.reference ||
                branchSemantics.reference == null) {
              continue;
            }
            final reference = branchSemantics.reference!;
            final label = branchSemantics.label.isNotEmpty
                ? branchSemantics.label
                : columnSemantics.label;
            final matchMode =
                overrideMode ??
                _inferConditionalMatchMode(sourceColumn, branch.when);
            recordEdge(
              ReferenceEdge(
                sourceTable: sourceTable,
                sourceColumn: sourceColumn,
                fieldLabel: label,
                targetTable: reference.table,
                targetColumn: reference.column,
                conditions: branch.when,
                branchLabel: branch.label,
                matchMode: matchMode,
              ),
            );
          }
        }
      }
    }

    for (final edge in supplementalEdges) {
      recordEdge(edge);
    }

    final allEdges = deduped.values.toList()..sort(_compareEdges);
    final incomingByTable = <String, List<ReferenceEdge>>{};
    final incomingByTarget = <(String, String), List<ReferenceEdge>>{};
    final outgoingByTable = <String, List<ReferenceEdge>>{};

    for (final edge in allEdges) {
      incomingByTable.putIfAbsent(edge.targetTable, () => []).add(edge);
      incomingByTarget
          .putIfAbsent((
            edge.targetTable,
            edge.targetColumn.toLowerCase(),
          ), () => [])
          .add(edge);
      outgoingByTable.putIfAbsent(edge.sourceTable, () => []).add(edge);
    }

    return ReferenceGraph._(
      List<ReferenceEdge>.unmodifiable(allEdges),
      {
        for (final entry in incomingByTable.entries)
          entry.key: List<ReferenceEdge>.unmodifiable(entry.value),
      },
      {
        for (final entry in incomingByTarget.entries)
          entry.key: List<ReferenceEdge>.unmodifiable(entry.value),
      },
      {
        for (final entry in outgoingByTable.entries)
          entry.key: List<ReferenceEdge>.unmodifiable(entry.value),
      },
    );
  }

  ReferenceGraph._(
    this._allEdges,
    this._incomingByTable,
    this._incomingByTarget,
    this._outgoingByTable,
  );

  /// All indexed edges in deterministic order.
  List<ReferenceEdge> get allEdges => _allEdges;

  /// All normalized target table names that have at least one incoming edge.
  Set<String> get referencedTables =>
      Set<String>.unmodifiable(_incomingByTable.keys);

  /// Most non-positive IDs denote empty slots. Map zero and negative immunity
  /// IDs are actual target keys and must be matched without changing the sign.
  bool canQueryTarget(
    String targetTable, {
    required int? id,
    String? targetColumn,
  }) {
    if (id == null) return false;
    final edges = incomingEdges(targetTable, targetColumn: targetColumn);
    if (edges.isEmpty) return false;
    if (id > 0) return true;
    return edges.every(
      (edge) => switch ((edge.targetTable, edge.targetColumn.toLowerCase())) {
        ('foxy.dbc_map', 'id') => id == 0,
        ('creature_immunities', 'id') => id < 0,
        _ => false,
      },
    );
  }

  /// Whether [targetTable] (and optional [targetColumn]) has any incoming
  /// reference edges.
  bool hasIncomingReferences(String targetTable, {String? targetColumn}) =>
      incomingEdges(targetTable, targetColumn: targetColumn).isNotEmpty;

  /// Returns incoming edges pointing to [targetTable], grouped by source table
  /// with world tables ordered before optional `foxy.dbc_*` tables.
  List<ReferenceSourceGroup> incomingBySourceTable(
    String targetTable, {
    String? targetColumn,
  }) {
    final edges = incomingEdges(targetTable, targetColumn: targetColumn);
    if (edges.isEmpty) return const [];

    final grouped = <String, List<ReferenceEdge>>{};
    for (final edge in edges) {
      grouped.putIfAbsent(edge.sourceTable, () => []).add(edge);
    }

    final sortedTables = grouped.keys.toList()
      ..sort((left, right) {
        final leftDbc = isDbcTableName(left);
        final rightDbc = isDbcTableName(right);
        if (leftDbc != rightDbc) return leftDbc ? 1 : -1;
        return left.compareTo(right);
      });

    return List<ReferenceSourceGroup>.unmodifiable([
      for (final table in sortedTables)
        _buildSourceGroup(table, grouped[table]!),
    ]);
  }

  /// Returns all incoming edges targeting [targetTable] (optionally filtered by
  /// [targetColumn], case-insensitively).
  List<ReferenceEdge> incomingEdges(
    String targetTable, {
    String? targetColumn,
  }) {
    final normalizedTable = normalizeTableName(targetTable);
    if (targetColumn == null || targetColumn.trim().isEmpty) {
      return _incomingByTable[normalizedTable] ?? const [];
    }
    return _incomingByTarget[(
          normalizedTable,
          targetColumn.trim().toLowerCase(),
        )] ??
        const [];
  }

  /// Returns all outgoing edges originating from [sourceTable].
  List<ReferenceEdge> outgoingEdges(String sourceTable) =>
      _outgoingByTable[normalizeTableName(sourceTable)] ?? const [];

  /// Returns whether [table] refers to an imported DBC table (`foxy.dbc_*`).
  static bool isDbcTableName(String table) =>
      normalizeTableName(table).startsWith('foxy.dbc_');

  /// Normalizes a physical table name: lower-cased, `dbc_*` tables canonicalized
  /// with the `foxy.` prefix, and non-DBC tables stripped of any schema prefix.
  static String normalizeTableName(String table) {
    final trimmed = table.trim().toLowerCase();
    if (trimmed.isEmpty) return trimmed;
    final dot = trimmed.lastIndexOf('.');
    final bare = dot == -1 ? trimmed : trimmed.substring(dot + 1);
    if (bare.startsWith('dbc_')) return 'foxy.$bare';
    return bare;
  }

  static ReferenceSourceGroup _buildSourceGroup(
    String sourceTable,
    List<ReferenceEdge> edges,
  ) {
    final columns = <String>[];
    final seenColumns = <String>{};
    for (final edge in edges) {
      final lower = edge.sourceColumn.toLowerCase();
      if (seenColumns.add(lower)) {
        columns.add(edge.sourceColumn);
      }
    }
    return ReferenceSourceGroup(
      sourceTable: sourceTable,
      sourceTableLabel: TableDisplayNames.of(sourceTable) ?? sourceTable,
      isDbcTable: isDbcTableName(sourceTable),
      edges: List<ReferenceEdge>.unmodifiable(edges),
      sourceColumns: List<String>.unmodifiable(columns),
    );
  }

  static int _compareEdges(ReferenceEdge left, ReferenceEdge right) {
    final sourceCompare = left.sourceTable.compareTo(right.sourceTable);
    if (sourceCompare != 0) return sourceCompare;
    final columnCompare = left.sourceColumn.toLowerCase().compareTo(
      right.sourceColumn.toLowerCase(),
    );
    if (columnCompare != 0) return columnCompare;
    final targetTableCompare = left.targetTable.compareTo(right.targetTable);
    if (targetTableCompare != 0) return targetTableCompare;
    final targetColCompare = left.targetColumn.toLowerCase().compareTo(
      right.targetColumn.toLowerCase(),
    );
    if (targetColCompare != 0) return targetColCompare;
    final conditionalCompare = (left.isConditional ? 1 : 0).compareTo(
      right.isConditional ? 1 : 0,
    );
    if (conditionalCompare != 0) return conditionalCompare;
    return _conditionsSignature(left.conditions)
        .compareTo(_conditionsSignature(right.conditions));
  }

  static String _conditionsSignature(List<ColumnSemanticCondition> conditions) {
    if (conditions.isEmpty) return '';
    final parts = [
      for (final condition in conditions)
        '${condition.column.toLowerCase()}:${condition.operator.wireName}:${condition.value}',
    ]..sort();
    return parts.join('&');
  }

  static String _edgeSignature(ReferenceEdge edge) =>
      '${edge.sourceTable}|${edge.sourceColumn.toLowerCase()}|'
      '${edge.targetTable}|${edge.targetColumn.toLowerCase()}|'
      '${_conditionsSignature(edge.conditions)}';

  static ReferenceMatchMode _inferConditionalMatchMode(
    String sourceColumn,
    List<ColumnSemanticCondition> conditions,
  ) {
    final lowerColumn = sourceColumn.toLowerCase();
    for (final condition in conditions) {
      if (condition.column.toLowerCase() == lowerColumn &&
          condition.operator == FilterOperator.lessThan &&
          condition.value == 0) {
        return ReferenceMatchMode.negated;
      }
    }
    return ReferenceMatchMode.exact;
  }
}

/// How a source column value is matched against a target primary key.
enum ReferenceMatchMode {
  /// Matches `sourceColumn = targetId`.
  exact,

  /// Matches `sourceColumn IN (targetId, -targetId)` for signed foreign keys.
  signed,

  /// Matches `sourceColumn = -targetId` (e.g. negative subgroup IDs).
  negated,
}

/// All incoming [ReferenceEdge]s originating from a single [sourceTable].
final class ReferenceSourceGroup {
  /// Normalized source table name.
  final String sourceTable;

  /// Display label for [sourceTable], falling back to the raw table name.
  final String sourceTableLabel;

  /// Whether [sourceTable] belongs to the optional `foxy.dbc_*` schema.
  final bool isDbcTable;

  /// Edges from [sourceTable] pointing to the queried target.
  final List<ReferenceEdge> edges;

  /// Distinct physical source column names referenced in [edges].
  final List<String> sourceColumns;

  const ReferenceSourceGroup({
    required this.sourceTable,
    required this.sourceTableLabel,
    required this.isDbcTable,
    required this.edges,
    required this.sourceColumns,
  });
}
