import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/message.dart';

/// Shared converter from `IntegerFieldSpec<R>` UI definitions to
/// [ColumnSemantics], keeping dynamic editors, reference graph, activity log
/// and `describe_field_values` aligned from a single source of truth.
abstract final class IntegerFieldSemantics {
  static ColumnSemantics fromSpec<R>(
    IntegerFieldSpec<R> spec, {
    required ColumnReference? Function(R reference) resolveReference,
    required bool Function(IntegerFieldSpec<R> spec) isUnused,
    Map<int, FoxyMessage> specialValues = const {},
  }) => switch (spec) {
    IntegerEnumFieldSpec(:final label, :final options) =>
      ColumnSemantics.enumValues(label: label, values: options),
    IntegerFlagsFieldSpec(:final label, :final flags) => ColumnSemantics.flags(
      label: label,
      flags: flags
          .map((flag) => ColumnFlag(value: flag.value, label: flag.label))
          .toList(),
    ),
    IntegerReferenceFieldSpec(:final label, :final reference) =>
      switch (resolveReference(reference)) {
        final target? => ColumnSemantics.reference(
          label: label,
          reference: target,
          specialValues: specialValues,
        ),
        null => ColumnSemantics.number(
          label: label,
          specialValues: specialValues,
        ),
      },
    IntegerNumberFieldSpec(:final label) when isUnused(spec) =>
      ColumnSemantics.unused(label: label),
    IntegerNumberFieldSpec(:final label) => ColumnSemantics.number(
      label: label,
      specialValues: specialValues,
    ),
  };
}
