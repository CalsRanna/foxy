/// Game data domains under `lib/feature/game_data/` that own field meanings.
///
/// Each domain emits its own `<host>.<domain>.g.dart` part next to the shared
/// registry host. Keep this list in sync with the `foxy_semantics` build
/// extensions in `packages/foxy_generator/build.yaml` and
/// `packages/foxy/build.yaml`.
const semanticsDomains = <String>[
  'creature',
  'dialogue',
  'item',
  'loot',
  'quest',
  'reference',
  'rule',
  'spell',
  'world',
];

/// Game data domain directory name -> table meanings declared by that domain.
typedef DomainMeanings = Map<String, TableMeanings>;

/// Physical table name -> physical column name -> resolved meaning.
typedef TableMeanings = Map<String, Map<String, ColumnMeaning>>;

sealed class ColumnMeaning {
  final MessageRef label;
  final MessageRef? description;

  const ColumnMeaning(this.label, {this.description});
}

final class ConditionalMeaning extends ColumnMeaning {
  final List<String> dependsOn;
  final String branches;

  const ConditionalMeaning(
    super.label, {
    required this.dependsOn,
    required this.branches,
    super.description,
  });
}

final class EnumMeaning extends ColumnMeaning {
  final Map<int, MessageRef> values;

  final bool isList;

  const EnumMeaning(
    super.label,
    this.values, {
    this.isList = false,
    super.description,
  });
}

final class FlagsMeaning extends ColumnMeaning {
  final List<({int value, MessageRef label})> flags;

  const FlagsMeaning(super.label, this.flags, {super.description});
}

/// Compile-time reference to a [FoxyMessage] read from an annotation.
final class MessageRef {
  final String? idName;
  final String? literal;

  const MessageRef.id(String this.idName) : literal = null;

  const MessageRef.literal(String this.literal) : idName = null;
}

final class NumberMeaning extends ColumnMeaning {
  final Map<int, MessageRef> specialValues;

  const NumberMeaning(super.label, this.specialValues, {super.description});
}

final class ReferenceMeaning extends ColumnMeaning {
  final String table;
  final String column;
  final MessageRef? negativeMeaning;

  const ReferenceMeaning(
    super.label, {
    required this.table,
    required this.column,
    this.negativeMeaning,
    super.description,
  });
}

final class TextMeaning extends ColumnMeaning {
  const TextMeaning(super.label, {required MessageRef super.description});
}
