import 'package:foxy_game/definition.dart';
import 'package:meta/meta_meta.dart';

/// Declares the machine-readable meaning of a physical column.
///
/// The semantics generator aggregates these declarations into the runtime
/// table used by references, activity logs and the agent. UI editors keep
/// their own wiring; the label data itself stays defined in
/// `foxy_game` (`definition.dart`).
@Target({TargetKind.field})
final class FoxyFieldMeaning {
  /// Human-readable label, such as `Creature type`.
  final String label;

  /// A comma-separated sequence of enum IDs in a string column.
  final bool isEnumList;

  /// Exceptional numeric values, set by [FoxyFieldMeaning.number].
  final Map<int, String>? specialValues;

  /// Enum value → label, for scalar and list fields.
  final Map<int, String>? values;

  /// Bit flags, set by [FoxyFieldMeaning.flags].
  final List<FlagItem>? flags;

  /// Referenced table, set by [FoxyFieldMeaning.reference].
  final String? referenceTable;

  /// Referenced column, set by [FoxyFieldMeaning.reference].
  final String? referenceColumn;

  /// When both signs reference the same row, explains a negative value.
  final String? negativeMeaning;

  /// Entity field names used to determine a conditional meaning.
  final List<String>? dependsOn;

  /// Public static method that receives the resolved physical column names.
  final Object Function(List<String>)? branches;

  const FoxyFieldMeaning.conditional(
    String label, {
    required List<String> dependsOn,
    required Object Function(List<String>) branches,
  }) : this._(
         label,
         null,
         null,
         null,
         null,
         dependsOn: dependsOn,
         branches: branches,
       );

  const FoxyFieldMeaning.enumList(
    String label, {
    required Map<int, String> values,
  }) : this._(label, values, null, null, null, isEnumList: true);

  const FoxyFieldMeaning.enumValues(
    String label, {
    required Map<int, String> values,
  }) : this._(label, values, null, null, null);

  const FoxyFieldMeaning.flags(String label, {required List<FlagItem> flags})
    : this._(label, null, flags, null, null);

  const FoxyFieldMeaning.number(
    String label, {
    Map<int, String> specialValues = const {},
  }) : this._(label, null, null, null, null, specialValues: specialValues);

  const FoxyFieldMeaning.reference(
    String label, {
    required String table,
    required String column,
    String? negativeMeaning,
  }) : this._(
         label,
         null,
         null,
         table,
         column,
         negativeMeaning: negativeMeaning,
       );

  const FoxyFieldMeaning._(
    this.label,
    this.values,
    this.flags,
    this.referenceTable,
    this.referenceColumn, {
    this.negativeMeaning,
    this.isEnumList = false,
    this.specialValues,
    this.dependsOn,
    this.branches,
  });
}
