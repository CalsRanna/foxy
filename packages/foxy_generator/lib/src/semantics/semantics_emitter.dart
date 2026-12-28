import 'package:foxy_generator/src/semantics/semantics_model.dart';
import 'package:foxy_generator/src/shared/dart_literal.dart';

final class SemanticsEmitter {
  const SemanticsEmitter();

  String emit(TableMeanings tables) {
    final buffer = StringBuffer()
      ..writeln('abstract final class GameDataFieldSemantics {')
      ..writeln(
        '  static const values = '
        '<String, Map<String, ColumnSemantics>>{',
      );
    final tableNames = tables.keys.toList()..sort();
    for (final table in tableNames) {
      buffer.writeln('    ${dartStringLiteral(table)}: {');
      final columns = tables[table]!;
      final columnNames = columns.keys.toList()..sort();
      for (final column in columnNames) {
        buffer.writeln(
          '      ${dartStringLiteral(column)}: ${_emitMeaning(columns[column]!)},',
        );
      }
      buffer.writeln('    },');
    }
    buffer
      ..writeln('  };')
      ..writeln('}');
    return buffer.toString();
  }

  String _emitMeaning(ColumnMeaning meaning) {
    final label = dartStringLiteral(meaning.label);
    final descriptionArg = meaning.description == null
        ? ''
        : ', description: ${dartStringLiteral(meaning.description!)}';
    return switch (meaning) {
      NumberMeaning(:final specialValues) =>
        specialValues.isEmpty
            ? 'ColumnSemantics.number(label: $label$descriptionArg)'
            : 'ColumnSemantics.number(label: $label, specialValues: ${_values(specialValues)}$descriptionArg)',
      TextMeaning(:final description) =>
        'ColumnSemantics.text(label: $label, description: ${dartStringLiteral(description!)})',
      EnumMeaning(:final values, :final isList) =>
        'ColumnSemantics.${isList ? 'enumList' : 'enumValues'}(label: $label, values: ${_values(values)}$descriptionArg)',
      FlagsMeaning(:final flags) =>
        'ColumnSemantics.flags(label: $label, flags: '
            '[${flags.map((flag) => 'ColumnFlag(value: ${flag.value}, label: ${dartStringLiteral(flag.label)})').join(', ')}]$descriptionArg)',
      ReferenceMeaning(:final table, :final column, :final negativeMeaning) =>
        'ColumnSemantics.reference(label: $label, '
            'reference: ColumnReference(table: ${dartStringLiteral(table)}, '
            'column: ${dartStringLiteral(column)}'
            '${negativeMeaning == null ? '' : ', negativeMeaning: ${dartStringLiteral(negativeMeaning)}'})'
            '$descriptionArg)',
      ConditionalMeaning(:final dependsOn, :final branches) =>
        'ColumnSemantics.conditional(label: $label, '
            'dependsOn: [${dependsOn.map(dartStringLiteral).join(', ')}], '
            'branches: $branches$descriptionArg)',
    };
  }

  String _values(Map<int, String> values) =>
      '{${values.entries.map((entry) => '${entry.key}: ${dartStringLiteral(entry.value)}').join(', ')}}';
}
