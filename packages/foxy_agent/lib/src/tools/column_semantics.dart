import 'package:foxy_i18n/foxy_i18n.dart';

/// One labelled bit inside a flags column.
final class ColumnFlag {
  /// Bit value (a power of two for single-bit flags).
  final int value;

  /// Typed localized meaning.
  final FoxyMessage label;

  const ColumnFlag({required this.value, required this.label});

  Map<String, Object?> toJson({FoxyTexts? texts}) => {
    'value': value,
    'label': (texts ?? FoxyTexts.chinese).resolve(label),
  };
}

/// Target of a reference (id) column.
final class ColumnReference {
  /// Referenced table, as listed by `list_tables` (may be qualified).
  final String table;

  /// Referenced column, usually the primary key.
  final String column;

  /// Both signs identify the same target when this description is present.
  final FoxyMessage? negativeMeaning;

  const ColumnReference({
    required this.table,
    required this.column,
    this.negativeMeaning,
  });

  ReferenceMatchMode get matchMode => negativeMeaning == null
      ? ReferenceMatchMode.exact
      : ReferenceMatchMode.signed;

  Map<String, Object?> matchDetails(
    ReferenceMatchMode mode, {
    FoxyTexts? texts,
  }) => {
    if (mode != ReferenceMatchMode.exact) 'matchMode': mode.name,
    if (negativeMeaning != null)
      'negativeMeaning': (texts ?? FoxyTexts.chinese).resolve(negativeMeaning!),
  };

  ReferenceMatchMode matchModeFor(
    String sourceColumn, [
    List<ColumnSemanticCondition> conditions = const [],
  ]) {
    for (final condition in conditions) {
      if (condition.column.toLowerCase() == sourceColumn.toLowerCase() &&
          condition.operator == FilterOperator.lessThan &&
          condition.value == 0) {
        return ReferenceMatchMode.negated;
      }
    }
    return matchMode;
  }

  Map<String, Object?> toJson({
    ReferenceMatchMode? matchMode,
    FoxyTexts? texts,
  }) => {
    'table': table,
    'column': column,
    ...matchDetails(matchMode ?? this.matchMode, texts: texts),
  };
}

/// A field meaning that applies when every comparison in [when] holds.
final class ColumnSemanticBranch {
  final FoxyMessage label;
  final List<ColumnSemanticCondition> when;
  final ColumnSemantics semantics;

  const ColumnSemanticBranch({
    required this.label,
    required this.when,
    required this.semantics,
  });

  Map<String, Object?> toJson({
    required bool compact,
    String? sourceColumn,
    FoxyTexts? texts,
  }) => {
    'label': (texts ?? FoxyTexts.chinese).resolve(label),
    'when': when.map((condition) => condition.toJson()).toList(),
    'semantics': compact || semantics.reference != null
        ? semantics.summaryJson(
            matchMode: sourceColumn == null
                ? null
                : semantics.reference?.matchModeFor(sourceColumn, when),
            texts: texts,
          )
        : semantics.toJson(texts: texts),
  };
}

/// An integer comparison over the row that determines a field's meaning.
final class ColumnSemanticCondition {
  final String column;
  final FilterOperator operator;
  final int value;

  const ColumnSemanticCondition.equals(this.column, this.value)
    : operator = FilterOperator.equals;

  const ColumnSemanticCondition.greaterThan(this.column, this.value)
    : operator = FilterOperator.greaterThan;

  const ColumnSemanticCondition.lessThan(this.column, this.value)
    : operator = FilterOperator.lessThan;

  const ColumnSemanticCondition.notEquals(this.column, this.value)
    : operator = FilterOperator.notEquals;

  bool matches(Map<String, Object?> context) {
    if (!context.containsKey(column)) return true;
    final actual = context[column];
    return switch (operator) {
      FilterOperator.equals => actual == value,
      FilterOperator.notEquals => actual is num && actual != value,
      FilterOperator.lessThan => actual is num && actual < value,
      FilterOperator.greaterThan => actual is num && actual > value,
    };
  }

  Map<String, Object?> toJson() => {
    'column': column,
    'operator': operator.wireName,
    'value': value,
  };
}

/// What kind of meaning a [ColumnSemantics] carries.
enum ColumnSemanticKind {
  enumValues,
  enumList,
  flags,
  reference,
  number,
  text,
  unused,
  conditional,
}

/// Machine-readable meaning of a physical column.
///
/// Attached to `ColumnInfo` by the host app; `describe_table` shows the
/// compact [summaryJson], and the `describe_field_values` tool returns the
/// full [toJson] on demand so large value tables never bloat every schema
/// response.
final class ColumnSemantics {
  /// Typed localized label, such as `FoxyMsg.metadataCreatureMapId`.
  final FoxyMessage label;

  /// Optional concise explanation of units, formulas, special values, or rules.
  final FoxyMessage? description;

  final ColumnSemanticKind _kind;

  /// Enum value → label for scalar and list fields.
  final Map<int, FoxyMessage> _values;

  /// Bit definitions (only for [ColumnSemanticKind.flags]).
  final List<ColumnFlag> flags;

  /// Reference target (only for [ColumnSemanticKind.reference]).
  final ColumnReference? reference;

  final List<String> dependsOn;
  final List<ColumnSemanticBranch> Function(List<String>)? _buildBranches;
  final Map<int, FoxyMessage> _specialValues;

  const ColumnSemantics.conditional({
    required FoxyMessage label,
    required List<String> dependsOn,
    required List<ColumnSemanticBranch> Function(List<String>) branches,
    FoxyMessage? description,
  }) : this._(
         label,
         ColumnSemanticKind.conditional,
         const {},
         const [],
         null,
         description: description,
         dependsOn: dependsOn,
         buildBranches: branches,
       );

  const ColumnSemantics.enumList({
    required FoxyMessage label,
    required Map<int, FoxyMessage> values,
    FoxyMessage? description,
  }) : this._(
         label,
         ColumnSemanticKind.enumList,
         values,
         const [],
         null,
         description: description,
       );

  const ColumnSemantics.enumValues({
    required FoxyMessage label,
    required Map<int, FoxyMessage> values,
    FoxyMessage? description,
  }) : this._(
         label,
         ColumnSemanticKind.enumValues,
         values,
         const [],
         null,
         description: description,
       );

  const ColumnSemantics.flags({
    required FoxyMessage label,
    required List<ColumnFlag> flags,
    Map<int, FoxyMessage> specialValues = const {},
    FoxyMessage? description,
  }) : this._(
         label,
         ColumnSemanticKind.flags,
         const {},
         flags,
         null,
         description: description,
         specialValues: specialValues,
       );

  const ColumnSemantics.number({
    required FoxyMessage label,
    Map<int, FoxyMessage> specialValues = const {},
    FoxyMessage? description,
  }) : this._(
         label,
         ColumnSemanticKind.number,
         const {},
         const [],
         null,
         description: description,
         specialValues: specialValues,
       );

  const ColumnSemantics.reference({
    required FoxyMessage label,
    required ColumnReference reference,
    Map<int, FoxyMessage> specialValues = const {},
    FoxyMessage? description,
  }) : this._(
         label,
         ColumnSemanticKind.reference,
         const {},
         const [],
         reference,
         description: description,
         specialValues: specialValues,
       );

  const ColumnSemantics.text({
    required FoxyMessage label,
    required FoxyMessage description,
  }) : this._(
         label,
         ColumnSemanticKind.text,
         const {},
         const [],
         null,
         description: description,
       );

  const ColumnSemantics.unused({
    required FoxyMessage label,
    FoxyMessage? description,
  }) : this._(
         label,
         ColumnSemanticKind.unused,
         const {},
         const [],
         null,
         description: description,
       );

  const ColumnSemantics._(
    this.label,
    this._kind,
    this._values,
    this.flags,
    this.reference, {
    this.description,
    this.dependsOn = const [],
    this._buildBranches,
    this._specialValues = const {},
  });

  /// Conditional branches, or an empty list for non-conditional semantics.
  List<ColumnSemanticBranch> get branches =>
      _buildBranches == null ? const [] : _buildBranches(dependsOn);

  ColumnSemanticKind get kind => _kind;

  Map<int, FoxyMessage> get specialValues => _specialValues;

  Map<int, FoxyMessage> get values => _values;

  String get _kindName => switch (_kind) {
    ColumnSemanticKind.enumValues => 'enum',
    ColumnSemanticKind.enumList => 'enumList',
    ColumnSemanticKind.flags => 'flags',
    ColumnSemanticKind.reference => 'reference',
    ColumnSemanticKind.number => 'number',
    ColumnSemanticKind.text => 'text',
    ColumnSemanticKind.unused => 'unused',
    ColumnSemanticKind.conditional => 'conditional',
  };

  /// Resolve one row, or summarize candidate branches until enough is known.
  /// Request [includeBranches] to inspect predicates before a filter or join.
  Map<String, Object?> describeForRow(
    String column,
    Map<String, Object?> context, {
    bool includeBranches = false,
    FoxyTexts? texts,
  }) {
    final matching = _buildBranches!(dependsOn)
        .where((branch) => branch.when.every((test) => test.matches(context)))
        .toList();
    final missing = dependsOn
        .where(
          (name) =>
              !context.containsKey(name) &&
              matching.any(
                (branch) => branch.when.any((test) => test.column == name),
              ),
        )
        .toList();
    final rawValue = context[column];
    final result = {
      ...summaryJson(texts: texts),
      if (context.containsKey(column)) 'value': rawValue,
    };
    if (missing.isNotEmpty) {
      return {
        ...result,
        'status': 'needsContext',
        'missingContext': missing,
        'branchCount': matching.length,
        'branchKinds': {
          for (final branch in matching) branch.semantics._kindName,
        }.toList(),
        if (includeBranches)
          'branches': matching
              .map(
                (branch) => branch.toJson(
                  compact: true,
                  sourceColumn: column,
                  texts: texts,
                ),
              )
              .toList(),
      };
    }
    if (matching.length != 1) {
      return {...result, 'status': 'unknown'};
    }
    final branch = matching.single;
    final valueLabel = branch.semantics.valueLabel(rawValue, texts: texts);
    return {
      ...result,
      'status': 'resolved',
      'branch': branch.toJson(
        compact: false,
        sourceColumn: column,
        texts: texts,
      ),
      'valueLabel': ?valueLabel,
    };
  }

  /// Compact form shown by `describe_table`.
  Map<String, Object?> summaryJson({
    ReferenceMatchMode? matchMode,
    FoxyTexts? texts,
  }) {
    final resolved = texts ?? FoxyTexts.chinese;
    return {
      'kind': _kindName,
      if (_kind == ColumnSemanticKind.enumList) 'separator': ',',
      'label': resolved.resolve(label),
      if (description != null) 'description': resolved.resolve(description!),
      if (reference != null)
        'reference': reference!.toJson(matchMode: matchMode, texts: resolved),
      if (dependsOn.isNotEmpty) 'dependsOn': dependsOn,
      if (_specialValues.isNotEmpty)
        'specialValues': {
          for (final entry in _specialValues.entries)
            '${entry.key}': resolved.resolve(entry.value),
        },
    };
  }

  /// Full form returned by `describe_field_values`.
  Map<String, Object?> toJson({String? column, FoxyTexts? texts}) {
    final resolved = texts ?? FoxyTexts.chinese;
    return {
      ...summaryJson(texts: resolved),
      ...switch (_kind) {
        ColumnSemanticKind.enumValues || ColumnSemanticKind.enumList => {
          'values': {
            for (final entry in _values.entries)
              '${entry.key}': resolved.resolve(entry.value),
          },
        },
        ColumnSemanticKind.flags => {
          'flags': [for (final flag in flags) flag.toJson(texts: resolved)],
        },
        ColumnSemanticKind.conditional => {
          'branches': _buildBranches!(dependsOn)
              .map(
                (branch) => branch.toJson(
                  compact: true,
                  sourceColumn: column,
                  texts: resolved,
                ),
              )
              .toList(),
        },
        _ => const <String, Object?>{},
      },
    };
  }

  /// Label of a stored enum value or a special value in a resolved branch.
  String? valueLabel(Object? value, {FoxyTexts? texts}) {
    final resolved = texts ?? FoxyTexts.chinese;
    if (_kind != ColumnSemanticKind.enumList) {
      final msg = _specialValues[value] ?? _values[value];
      return msg == null ? null : resolved.resolve(msg);
    }
    if (value is! String) return null;
    var recognized = false;
    final labels = <String>[];
    for (final token in value.split(',')) {
      final raw = token.trim();
      final msg = _values[int.tryParse(raw, radix: 10)];
      if (msg != null) recognized = true;
      labels.add(msg == null ? raw : resolved.resolve(msg));
    }
    return recognized ? labels.join('、') : null;
  }
}

/// Comparison used by a conditional semantic branch.
enum FilterOperator {
  equals('equals'),
  notEquals('notEquals'),
  lessThan('lessThan'),
  greaterThan('greaterThan');

  /// Name used in tool output.
  final String wireName;

  const FilterOperator(this.wireName);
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
