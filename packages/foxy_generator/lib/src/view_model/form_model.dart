import 'package:foxy_generator/src/shared/naming.dart';

/// The controller intent of a form field.
enum FormFieldKind {
  /// Inferred from the field's Dart type (Int/Double/String/Bool).
  plain,

  /// `EnumFieldController`.
  enumValue,

  /// `FlagFieldController`.
  flag,

  /// `IntFieldControllerGroup` (dynamic field editing).
  group,
}

final class FormFieldModel {
  /// Entity field name (the named parameter of collect/apply; also the
  /// source of the controller name).
  final String dartName;

  final String dartType;
  final FormFieldKind kind;

  /// Fallback value when `kind == enumValue` (int or String).
  final Object? enumFallback;

  const FormFieldModel({
    required this.dartName,
    required this.dartType,
    required this.kind,
    this.enumFallback,
  });
}

final class FormGenerationModel {
  /// Hand-written Detail ViewModel class name, e.g. `TalentDetailViewModel`.
  final String className;

  /// Full Entity class name the form maps to, e.g. `TalentEntity`.
  final String entityClassName;

  /// Generated part mixin name, e.g. `_TalentDetailViewModelMixin`.
  final String mixinName;

  /// Fields ordered by the entity's constructor parameters, minus excluded
  /// ones.
  final List<FormFieldModel> fields;

  /// Whether to generate the behavior skeleton (the annotation declared
  /// `repository:`).
  final bool skeletonEnabled;

  /// Repository class name providing store/update/get/create.
  final String repositoryClassName;

  /// Physical Key type: `int` or composite `XxxKey`.
  final String keyType;

  /// Dart name of the single key field (null for composite keys); persist
  /// uses it to write back persistedKey.
  final String? singleKeyFieldName;
  final String? autoIncrementKey;

  /// Physical table name from `@FoxyFullEntity(table:)`.
  final String table;

  /// Whether to emit the `_logActivity` hook. Linked List/Detail emitters
  /// reuse the FormEmitter for controller boilerplate but emit their own
  /// `_logActivity(key)` — this must be false there to avoid a duplicate.
  final bool emitLogActivity;

  const FormGenerationModel({
    required this.className,
    required this.entityClassName,
    required this.mixinName,
    required this.fields,
    required this.skeletonEnabled,
    required this.repositoryClassName,
    required this.keyType,
    required this.singleKeyFieldName,
    this.autoIncrementKey,
    required this.table,
    this.emitLogActivity = true,
  });

  String get baseName =>
      entityClassName.substring(0, entityClassName.length - 'Entity'.length);

  /// `TalentEntity` → `talent` (matches the Repository's entity parameter
  /// naming; reserved words get a trailing underscore).
  String get entityCamelName => entityParameterName(entityClassName);

  /// `foxy.dbc_achievement` → `dbc_achievement`; used as the activity-log
  /// module name.
  String get moduleName =>
      table.startsWith('foxy.') ? table.substring(5) : table;
}
