import 'package:foxy_generator/src/semantics/semantics_model.dart';
import 'package:foxy_generator/src/shared/dart_literal.dart';

final class SemanticsEmitter {
  const SemanticsEmitter();

  /// Emits the part body for one game data [domain] as a private constant
  /// table map, composed into `GameDataFieldSemantics.values` by the host.
  String emitDomain(String domain, TableMeanings tables) {
    final buffer = StringBuffer()
      ..writeln(
        'const _${domain}Semantics = '
        '<String, Map<String, ColumnSemantics>>{',
      );
    final tableNames = tables.keys.toList()..sort();
    for (final table in tableNames) {
      buffer.writeln('  ${dartStringLiteral(table)}: {');
      final columns = tables[table]!;
      final columnNames = columns.keys.toList()..sort();
      for (final column in columnNames) {
        buffer.writeln(
          '    ${dartStringLiteral(column)}: ${_emitMeaning(columns[column]!)},',
        );
      }
      buffer.writeln('  },');
    }
    buffer.writeln('};');
    return buffer.toString();
  }

  String _emitMeaning(ColumnMeaning meaning) {
    final label = _emitMessage(meaning.label);
    final descriptionArg = meaning.description == null
        ? ''
        : ', description: ${_emitMessage(meaning.description!)}';
    return switch (meaning) {
      NumberMeaning(:final specialValues) =>
        specialValues.isEmpty
            ? 'ColumnSemantics.number(label: $label$descriptionArg)'
            : 'ColumnSemantics.number(label: $label, specialValues: ${_values(specialValues)}$descriptionArg)',
      TextMeaning(:final description) =>
        'ColumnSemantics.text(label: $label, description: ${_emitMessage(description!)})',
      EnumMeaning(:final values, :final isList) =>
        'ColumnSemantics.${isList ? 'enumList' : 'enumValues'}(label: $label, values: ${_values(values)}$descriptionArg)',
      FlagsMeaning(:final flags) =>
        'ColumnSemantics.flags(label: $label, flags: '
            '[${flags.map((flag) => 'ColumnFlag(value: ${flag.value}, label: ${_emitMessage(flag.label)})').join(', ')}]$descriptionArg)',
      ReferenceMeaning(:final table, :final column, :final negativeMeaning) =>
        'ColumnSemantics.reference(label: $label, '
            'reference: ColumnReference(table: ${dartStringLiteral(table)}, '
            'column: ${dartStringLiteral(column)}'
            '${negativeMeaning == null ? '' : ', negativeMeaning: ${_emitMessage(negativeMeaning)}'})'
            '$descriptionArg)',
      ConditionalMeaning(:final dependsOn, :final branches) =>
        'ColumnSemantics.conditional(label: $label, '
            'dependsOn: [${dependsOn.map(dartStringLiteral).join(', ')}], '
            'branches: $branches$descriptionArg)',
    };
  }

  String _emitMessage(MessageRef ref) => ref.idName != null
      ? 'FoxyMessage.of(FoxyMessageId.${ref.idName})'
      : 'FoxyMessage.literal(${dartStringLiteral(ref.literal!)})';

  String _values(Map<int, MessageRef> values) =>
      '{${values.entries.map((entry) => '${entry.key}: ${_emitMessage(entry.value)}').join(', ')}}';
}
