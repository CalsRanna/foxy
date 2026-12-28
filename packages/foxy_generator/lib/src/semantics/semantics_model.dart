/// Physical table name -> physical column name -> resolved meaning.
typedef TableMeanings = Map<String, Map<String, ColumnMeaning>>;

sealed class ColumnMeaning {
  final String label;
  final String? description;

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
  final Map<int, String> values;

  final bool isList;

  const EnumMeaning(
    super.label,
    this.values, {
    this.isList = false,
    super.description,
  });
}

final class FlagsMeaning extends ColumnMeaning {
  final List<({int value, String label})> flags;

  const FlagsMeaning(super.label, this.flags, {super.description});
}

final class NumberMeaning extends ColumnMeaning {
  final Map<int, String> specialValues;

  const NumberMeaning(super.label, this.specialValues, {super.description});
}

final class ReferenceMeaning extends ColumnMeaning {
  final String table;
  final String column;
  final String? negativeMeaning;

  const ReferenceMeaning(
    super.label, {
    required this.table,
    required this.column,
    this.negativeMeaning,
    super.description,
  });
}

final class TextMeaning extends ColumnMeaning {
  const TextMeaning(super.label, {required String super.description});
}
