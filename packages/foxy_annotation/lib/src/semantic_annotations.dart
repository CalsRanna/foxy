import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/message.dart';
import 'package:meta/meta_meta.dart';

/// Declares the machine-readable meaning of a physical column.
///
/// The semantics generator aggregates these declarations into the runtime
/// table used by references, activity logs and the agent. UI editors keep
/// their own wiring; the label data itself stays defined in
/// `foxy_game` (`definition.dart`) and `foxy_i18n` (`message.dart`).
@Target({TargetKind.field})
final class FoxyFieldMeaning {
  /// Typed localized label, such as `FoxyMetadataCreatureMessages.creatureMapId`.
  final FoxyMessage label;

  /// Optional concise explanation of units, formulas, special values, or rules.
  final FoxyMessage? description;

  /// A comma-separated sequence of enum IDs in a string column.
  final bool isEnumList;

  /// Plain text column documented with [description].
  final bool isText;

  /// Exceptional numeric values, set by [FoxyFieldMeaning.number].
  final Map<int, FoxyMessage>? specialValues;

  /// Enum value → label, for scalar and list fields.
  final Map<int, FoxyMessage>? values;

  /// Bit flags, set by [FoxyFieldMeaning.flags].
  final List<FlagItem>? flags;

  /// Referenced table, set by [FoxyFieldMeaning.reference].
  final String? referenceTable;

  /// Referenced column, set by [FoxyFieldMeaning.reference].
  final String? referenceColumn;

  /// When both signs reference the same row, explains a negative value.
  final FoxyMessage? negativeMeaning;

  /// Entity field names used to determine a conditional meaning.
  final List<String>? dependsOn;

  /// Public static method that receives the resolved physical column names.
  final Object Function(List<String>)? branches;

  const FoxyFieldMeaning.conditional(
    FoxyMessage label, {
    required List<String> dependsOn,
    required Object Function(List<String>) branches,
    FoxyMessage? description,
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
    FoxyMessage label, {
    required Map<int, FoxyMessage> values,
    FoxyMessage? description,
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
    FoxyMessage label, {
    required Map<int, FoxyMessage> values,
    FoxyMessage? description,
  }) : this._(label, values, null, null, null, description: description);

  const FoxyFieldMeaning.flags(
    FoxyMessage label, {
    required List<FlagItem> flags,
    FoxyMessage? description,
  }) : this._(label, null, flags, null, null, description: description);

  const FoxyFieldMeaning.number(
    FoxyMessage label, {
    Map<int, FoxyMessage> specialValues = const {},
    FoxyMessage? description,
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
    FoxyMessage label, {
    required String table,
    required String column,
    FoxyMessage? negativeMeaning,
    FoxyMessage? description,
  }) : this._(
         label,
         null,
         null,
         table,
         column,
         description: description,
         negativeMeaning: negativeMeaning,
       );

  const FoxyFieldMeaning.text(
    FoxyMessage label, {
    required FoxyMessage description,
  }) : this._(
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
