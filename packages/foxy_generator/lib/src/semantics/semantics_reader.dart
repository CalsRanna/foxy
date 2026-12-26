import 'package:analyzer/dart/constant/value.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:build/build.dart';
import 'package:foxy_generator/src/semantics/semantics_model.dart';
import 'package:foxy_generator/src/semantics/view_picker.dart';
import 'package:foxy_generator/src/shared/convention.dart';
import 'package:glob/glob.dart';
import 'package:source_gen/source_gen.dart';

const _fullEntityChecker = TypeChecker.fromUrl(
  'package:foxy_annotation/src/entity_annotations.dart#FoxyFullEntity',
);
const _fullFieldChecker = TypeChecker.fromUrl(
  'package:foxy_annotation/src/entity_annotations.dart#FoxyFullField',
);
const _meaningChecker = TypeChecker.fromUrl(
  'package:foxy_annotation/src/semantic_annotations.dart#FoxyFieldMeaning',
);

List<({int value, String label})>? _flagMeanings(DartObject? object) {
  final list = object?.toListValue();
  if (list == null || list.isEmpty) return null;
  final result = <({int value, String label})>[];
  for (final item in list) {
    final value = item.getField('value')?.toIntValue();
    final label = item.getField('label')?.toStringValue();
    if (value == null || label == null) return null;
    result.add((value: value, label: label));
  }
  return result;
}

Map<int, String>? _intStringMap(DartObject? object) {
  final map = object?.toMapValue();
  if (map == null || map.isEmpty) return null;
  final result = <int, String>{};
  for (final entry in map.entries) {
    final key = entry.key?.toIntValue();
    final value = entry.value?.toStringValue();
    if (key == null || value == null) return null;
    result[key] = value;
  }
  return result;
}

/// Explicit field annotations take priority over inferred picker options.
final class SemanticsReader {
  final BuildStep _buildStep;

  const SemanticsReader(this._buildStep);

  Future<TableMeanings> read() async {
    final tables = <String, Map<String, ColumnMeaning>>{};
    await for (final asset in _buildStep.findAssets(
      Glob('lib/**_entity.dart'),
    )) {
      final element = await _buildStep.resolver.libraryFor(asset);
      for (final classElement in LibraryReader(element).classes) {
        _collectClass(classElement, tables);
      }
    }
    await for (final picker in ViewPicker.readAll(_buildStep)) {
      await _applyPicker(tables, picker);
    }
    return tables;
  }

  Future<void> _applyPicker(TableMeanings tables, ViewPicker picker) async {
    final entity = await picker.resolveEntity(_buildStep);
    if (entity == null) return;
    final table =
        ConstantReader(_fullEntityChecker.firstAnnotationOfExact(entity))
            .peek('table')
            ?.stringValue ??
        tableNameOf(entity.name ?? '');
    if (table.isEmpty) return;
    final field = entity.fields
        .where((field) => !field.isStatic && field.isOriginDeclaration)
        .where(
          (field) =>
              field.name == picker.fieldName ||
              field.name == '${picker.fieldName}_',
        )
        .firstOrNull;
    if (field == null) return;
    final column = ConstantReader(
      _fullFieldChecker.firstAnnotationOfExact(field),
    ).peek('name')?.stringValue;
    if (column == null || column.isEmpty) return;
    if (tables[table]?.containsKey(column) ?? false) return;
    final label = picker.label.isEmpty ? column : picker.label;
    final ColumnMeaning meaning;
    if (picker.isEnum) {
      final options = _intStringMap(picker.options);
      if (options == null) return;
      meaning = EnumMeaning(label, options);
    } else {
      final flags = _flagMeanings(picker.options);
      if (flags == null) return;
      meaning = FlagsMeaning(label, flags);
    }
    tables.putIfAbsent(table, () => {})[column] = meaning;
  }

  void _collectClass(ClassElement classElement, TableMeanings tables) {
    final entity = _fullEntityChecker.firstAnnotationOfExact(classElement);
    if (entity == null) return;
    final className = classElement.name ?? '';
    final table =
        ConstantReader(entity).peek('table')?.stringValue ??
        tableNameOf(className);
    if (table.isEmpty) {
      throw InvalidGenerationSourceError(
        '$className has no derivable physical table name.',
        todo: "Fix: pass table: 'physical_table_name' to @FoxyFullEntity.",
        element: classElement,
      );
    }
    for (final field in classElement.fields.where(
      (field) => !field.isStatic && field.isOriginDeclaration,
    )) {
      final meaning = _meaningChecker.firstAnnotationOfExact(field);
      if (meaning == null) continue;
      final fullField = _fullFieldChecker.firstAnnotationOfExact(field);
      final column = fullField == null
          ? null
          : ConstantReader(fullField).peek('name')?.stringValue;
      if (column == null || column.isEmpty) {
        throw InvalidGenerationSourceError(
          '@FoxyFieldMeaning on ${classElement.name}.${field.name} requires '
          '@FoxyFullField(name: ...).',
          todo: 'Fix: annotate the field with @FoxyFullField.',
          element: field,
        );
      }
      final tableMeanings = tables.putIfAbsent(table, () => {});
      if (tableMeanings.containsKey(column)) {
        throw InvalidGenerationSourceError(
          'Column "$column" of table "$table" declares @FoxyFieldMeaning '
          'more than once.',
          todo: 'Fix: keep a single semantics declaration per column.',
          element: field,
        );
      }
      tableMeanings[column] = _readMeaning(meaning, field);
    }
  }

  ColumnMeaning _readMeaning(DartObject annotation, FieldElement field) {
    final label = annotation.getField('label')?.toStringValue() ?? '';
    if (label.isEmpty) {
      throw InvalidGenerationSourceError(
        '@FoxyFieldMeaning on $field declares an empty label.',
        todo: 'Fix: pass a human-readable label.',
        element: field,
      );
    }
    final branches = annotation.getField('branches')?.toFunctionValue();
    if (branches != null) {
      final owner = branches.enclosingElement;
      final method = branches.name;
      if (branches is! MethodElement ||
          !branches.isStatic ||
          method == null ||
          method.startsWith('_') ||
          owner is! ClassElement ||
          owner.name == null ||
          owner.name!.startsWith('_')) {
        throw InvalidGenerationSourceError(
          '@FoxyFieldMeaning on $field requires a public static branch method.',
          todo: 'Fix: pass a public static method on a public class.',
          element: field,
        );
      }
      final entity = field.enclosingElement as ClassElement;
      final columns = <String>{};
      final dependencies = annotation.getField('dependsOn')?.toListValue();
      if (dependencies == null || dependencies.isEmpty) {
        throw InvalidGenerationSourceError(
          '@FoxyFieldMeaning on $field requires at least one dependency.',
          todo: 'Fix: list the entity field names in dependsOn.',
          element: field,
        );
      }
      for (final dependency in dependencies) {
        final name = dependency.toStringValue();
        final source = entity.fields
            .where((candidate) => !candidate.isStatic && candidate.name == name)
            .firstOrNull;
        final physicalField = source == null
            ? null
            : _fullFieldChecker.firstAnnotationOfExact(source);
        final column = physicalField?.getField('name')?.toStringValue();
        if (column == null || column.isEmpty || !columns.add(column)) {
          throw InvalidGenerationSourceError(
            '@FoxyFieldMeaning on $field has an unknown or repeated '
            'dependency "$name".',
            todo: 'Fix: list distinct entity fields declared with @FoxyFullField.',
            element: field,
          );
        }
      }
      return ConditionalMeaning(
        label,
        dependsOn: columns.toList(),
        branches: '${owner.name}.$method',
      );
    }
    final values = annotation.getField('values');
    if (values?.toMapValue()?.isNotEmpty ?? false) {
      final options = _intStringMap(values);
      if (options == null) {
        throw InvalidGenerationSourceError(
          '@FoxyFieldMeaning on $field has a non int→String values map.',
          todo: 'Fix: use Map<int, String> for enum values.',
          element: field,
        );
      }
      return EnumMeaning(label, options);
    }
    final flags = annotation.getField('flags');
    if (flags?.toListValue()?.isNotEmpty ?? false) {
      final items = _flagMeanings(flags);
      if (items == null) {
        throw InvalidGenerationSourceError(
          '@FoxyFieldMeaning on $field has an invalid FlagItem.',
          todo: 'Fix: use FlagItem(value, label) constants.',
          element: field,
        );
      }
      return FlagsMeaning(label, items);
    }
    final referenceTable = annotation
        .getField('referenceTable')
        ?.toStringValue();
    final referenceColumn = annotation
        .getField('referenceColumn')
        ?.toStringValue();
    if (referenceTable != null &&
        referenceColumn != null &&
        referenceTable.isNotEmpty &&
        referenceColumn.isNotEmpty) {
      return ReferenceMeaning(
        label,
        table: referenceTable,
        column: referenceColumn,
      );
    }
    throw InvalidGenerationSourceError(
      '@FoxyFieldMeaning on $field declares no values, flags or reference '
      'target or conditional branches.',
      todo: 'Fix: use FoxyFieldMeaning.enumValues / .flags / .reference / .conditional.',
      element: field,
    );
  }
}
