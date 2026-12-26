import 'package:meta/meta_meta.dart';

@Target({TargetKind.classType})
final class FoxyFilter {
  /// Physical column name; when omitted, the generator infers it via
  /// "filter name → entity field with the same name → that field's
  /// `@FoxyFullField` column name", and errors at build time if it cannot be
  /// inferred.
  final String? column;
  final Object defaultValue;
  final String name;
  final FoxyFilterType type;

  const FoxyFilter.boolean(
    this.name, {
    bool this.defaultValue = false,
    this.column,
  }) : type = FoxyFilterType.boolean;

  const FoxyFilter.decimal(
    this.name, {
    double this.defaultValue = 0.0,
    this.column,
  }) : type = FoxyFilterType.decimal;

  const FoxyFilter.integer(this.name, {int this.defaultValue = 0, this.column})
    : type = FoxyFilterType.integer;

  const FoxyFilter.text(this.name, {String this.defaultValue = '', this.column})
    : type = FoxyFilterType.text;
}

enum FoxyFilterType { boolean, decimal, integer, text }

@Target({TargetKind.classType})
final class FoxyRepository {
  /// The Full Entity this repository maps to; when omitted, the generator
  /// derives it from the class name (`XxxRepository` → `XxxEntity`).
  final Type? entity;

  /// Picker repositories supply their own queries and need no record editor.
  final bool pickerOnly;

  /// Generates the main-table list queries for the declared filters.
  /// Mutually exclusive with [linkKey].
  final bool listQuery;

  /// Parent keys (entity dart names) are never renumbered on a duplicate.
  /// For a one-to-one child, declare its sole key here to keep scalar CRUD
  /// without generating a child list. For composite keys, the query layer is
  /// generated in the link-key form: `getBrief*`/`count*`/`create*` take the
  /// link keys as their first positional parameters, and lists only query
  /// the subset under those link values (e.g. the "Loot" tab of the creature
  /// detail page). Most child tables have one link key; the
  /// player_create_info family uses two, (race, class).
  final List<String> linkKey;

  /// Whether a duplicate insert can retry with a different key. Disable
  /// this for user-selected identifiers such as a loot item or slot.
  final bool retryOnDuplicate;

  /// Sequence field to reallocate on a duplicate (entity Dart name).
  /// Composite keys require an explicit sequence. Only a single integer
  /// primary key that is not a parent link can be inferred.
  final String? autoIncrementKey;

  /// Scope fields for the [autoIncrementKey] reallocation (entity dart
  /// names; must be key fields). Merged with [linkKey] into the where
  /// condition of `nextMaxPlusOne`.
  final List<String> autoIncrementScope;

  const FoxyRepository({
    this.entity,
    this.listQuery = false,
    this.linkKey = const [],
    this.retryOnDuplicate = true,
    this.autoIncrementKey,
    this.autoIncrementScope = const [],
  }) : pickerOnly = false;

  const FoxyRepository.picker()
    : entity = null,
      pickerOnly = true,
      listQuery = false,
      linkKey = const [],
      retryOnDuplicate = false,
      autoIncrementKey = null,
      autoIncrementScope = const [];
}
