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

  /// Optional concise explanation of units, formulas, special values, or rules.
  final String? description;

  /// A comma-separated sequence of enum IDs in a string column.
  final bool isEnumList;

  /// Plain text column documented with [description].
  final bool isText;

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
    String? description,
  }) : this._(
         label,
         null,
         null,
         null,
         null,
         description: description,
         dependsOn: dependsOn,
         branches: branches,
       );

  const FoxyFieldMeaning.enumList(
    String label, {
    required Map<int, String> values,
    String? description,
  }) : this._(
         label,
         values,
         null,
         null,
         null,
         description: description,
         isEnumList: true,
       );

  const FoxyFieldMeaning.enumValues(
    String label, {
    required Map<int, String> values,
    String? description,
  }) : this._(label, values, null, null, null, description: description);

  const FoxyFieldMeaning.flags(
    String label, {
    required List<FlagItem> flags,
    String? description,
  }) : this._(label, null, flags, null, null, description: description);

  const FoxyFieldMeaning.number(
    String label, {
    Map<int, String> specialValues = const {},
    String? description,
  }) : this._(
         label,
         null,
         null,
         null,
         null,
         description: description,
         specialValues: specialValues,
       );

  const FoxyFieldMeaning.reference(
    String label, {
    required String table,
    required String column,
    String? negativeMeaning,
    String? description,
  }) : this._(
         label,
         null,
         null,
         table,
         column,
         description: description,
         negativeMeaning: negativeMeaning,
       );

  const FoxyFieldMeaning.text(String label, {required String description})
    : this._(
        label,
        null,
        null,
        null,
        null,
        description: description,
        isText: true,
      );

  const FoxyFieldMeaning._(
    this.label,
    this.values,
    this.flags,
    this.referenceTable,
    this.referenceColumn, {
    this.description,
    this.negativeMeaning,
    this.isEnumList = false,
    this.isText = false,
    this.specialValues,
    this.dependsOn,
    this.branches,
  });
}
