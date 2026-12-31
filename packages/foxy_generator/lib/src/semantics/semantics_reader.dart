import 'package:analyzer/dart/constant/value.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:build/build.dart';
import 'package:foxy_generator/src/semantics/semantics_model.dart';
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

List<({int value, MessageRef label})>? _flagMeanings(DartObject? object) {
  final list = object?.toListValue();
  if (list == null || list.isEmpty) return null;
  final result = <({int value, MessageRef label})>[];
  for (final item in list) {
    final value = item.getField('value')?.toIntValue();
    final label = _readMessage(item.getField('label'));
    if (value == null || label == null) return null;
    result.add((value: value, label: label));
  }
  return result;
}

Map<int, MessageRef>? _intMessageMap(DartObject? object) {
  final map = object?.toMapValue();
  if (map == null) return null;
  final result = <int, MessageRef>{};
  for (final entry in map.entries) {
    final key = entry.key?.toIntValue();
    final value = _readMessage(entry.value);
    if (key == null || value == null) return null;
    result[key] = value;
  }
  return result;
}

MessageRef? _readMessage(DartObject? object) {
  if (object == null || object.isNull) return null;
  final idObj = object.getField('id');
  if (idObj != null && !idObj.isNull) {
    final name =
        idObj.variable?.name ?? idObj.getField('_name')?.toStringValue();
    if (name != null && name.isNotEmpty) return MessageRef.id(name);
  }
  final literal = object.getField('literal')?.toStringValue();
  if (literal != null) {
    final trimmed = literal.trim();
    if (trimmed.isEmpty) return null;
    return MessageRef.literal(literal);
  }
  return null;
}

/// Collects physical column meanings directly from annotated entities and
/// groups them by game data domain.
final class SemanticsReader {
  static final _domainPath = RegExp(
    r'^lib/feature/game_data/([^/]+)/entity/.+_entity\.dart$',
  );

  final BuildStep _buildStep;

  const SemanticsReader(this._buildStep);

  Future<DomainMeanings> read() async {
    final domains = <String, TableMeanings>{};
    final tableDomains = <String, String>{};
    await for (final asset in _buildStep.findAssets(
      Glob('lib/**_entity.dart'),
    )) {
      final element = await _buildStep.resolver.libraryFor(asset);
      for (final classElement in LibraryReader(element).classes) {
        _collectClass(asset, classElement, domains, tableDomains);
      }
    }
    return domains;
  }

  void _collectClass(
    AssetId asset,
    ClassElement classElement,
    DomainMeanings domains,
    Map<String, String> tableDomains,
  ) {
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
    String? domain;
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
      final currentDomain = domain ??= _domainOf(asset, classElement);
      final previousDomain = tableDomains[table];
      if (previousDomain != null && previousDomain != currentDomain) {
        throw InvalidGenerationSourceError(
          'Table "$table" declares @FoxyFieldMeaning in both '
          '"$previousDomain" and "$currentDomain".',
          todo: 'Fix: keep every meaning of a physical table in one domain.',
          element: classElement,
        );
      }
      tableDomains[table] = currentDomain;
      final tableMeanings = domains
          .putIfAbsent(currentDomain, () => {})
          .putIfAbsent(table, () => {});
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

  String _domainOf(AssetId asset, ClassElement classElement) {
    final domain = _domainPath.firstMatch(asset.path)?.group(1);
    if (domain == null) {
      throw InvalidGenerationSourceError(
        '@FoxyFieldMeaning on ${classElement.name} requires the entity to '
        'live under lib/feature/game_data/<domain>/entity/.',
        todo:
            'Fix: move the entity into its game data domain or remove the '
            'meaning annotation.',
        element: classElement,
      );
    }
    if (!semanticsDomains.contains(domain)) {
      throw InvalidGenerationSourceError(
        'Unsupported game data domain "$domain" for ${classElement.name}.',
        todo:
            'Fix: add the domain to semanticsDomains and to the build '
            'extensions of foxy_semantics.',
        element: classElement,
      );
    }
    return domain;
  }

  ColumnMeaning _readMeaning(DartObject annotation, FieldElement field) {
    final label = _readMessage(annotation.getField('label'));
    if (label == null) {
      throw InvalidGenerationSourceError(
        '@FoxyFieldMeaning on $field declares an empty or invalid label.',
        todo: 'Fix: pass a FoxyMessage label.',
        element: field,
      );
    }
    final rawDescription = annotation.getField('description');
    final description = _readMessage(rawDescription);
    if (rawDescription != null &&
        !rawDescription.isNull &&
        description == null) {
      throw InvalidGenerationSourceError(
        '@FoxyFieldMeaning on $field has an empty description.',
        todo: 'Fix: provide a non-empty description or omit description.',
        element: field,
      );
    }
    if (annotation.getField('isText')?.toBoolValue() == true) {
      if (!field.type.isDartCoreString) {
        throw InvalidGenerationSourceError(
          '@FoxyFieldMeaning.text requires a String field.',
          element: field,
        );
      }
      if (description == null) {
        throw InvalidGenerationSourceError(
          '@FoxyFieldMeaning.text requires a non-empty description.',
          element: field,
        );
      }
      return TextMeaning(label, description: description);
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
        description: description,
      );
    }
    final specialValues = annotation.getField('specialValues');
    if (specialValues?.toMapValue() != null) {
      final options = _intMessageMap(specialValues);
      if (options == null) {
        throw InvalidGenerationSourceError(
          '@FoxyFieldMeaning.number requires an int field and int→FoxyMessage special values.',
          element: field,
        );
      }
      if (options.isNotEmpty) {
        if (!field.type.isDartCoreInt) {
          throw InvalidGenerationSourceError(
            '@FoxyFieldMeaning.number requires an int field and int→FoxyMessage special values.',
            element: field,
          );
        }
      } else {
        if (!field.type.isDartCoreInt && !field.type.isDartCoreDouble) {
          throw InvalidGenerationSourceError(
            '@FoxyFieldMeaning.number requires an int or double field.',
            element: field,
          );
        }
        if (description == null) {
          throw InvalidGenerationSourceError(
            '@FoxyFieldMeaning.number requires specialValues or a description.',
            element: field,
          );
        }
      }
      return NumberMeaning(label, options, description: description);
    }
    final values = annotation.getField('values');
    if (values?.toMapValue()?.isNotEmpty ?? false) {
      final options = _intMessageMap(values);
      if (options == null) {
        throw InvalidGenerationSourceError(
          '@FoxyFieldMeaning on $field has a non int→FoxyMessage values map.',
          todo: 'Fix: use Map<int, FoxyMessage> for enum values.',
          element: field,
        );
      }
      final isList = annotation.getField('isEnumList')?.toBoolValue() == true;
      if (isList && !field.type.isDartCoreString) {
        throw InvalidGenerationSourceError(
          '@FoxyFieldMeaning.enumList requires a String field.',
          element: field,
        );
      }
      return EnumMeaning(
        label,
        options,
        isList: isList,
        description: description,
      );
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
      return FlagsMeaning(label, items, description: description);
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
      final rawNegative = annotation.getField('negativeMeaning');
      final negativeMeaning = _readMessage(rawNegative);
      if (rawNegative != null &&
          !rawNegative.isNull &&
          negativeMeaning == null) {
        throw InvalidGenerationSourceError(
          '@FoxyFieldMeaning on $field has empty negativeMeaning.',
          todo: 'Fix: describe negative IDs or omit negativeMeaning.',
          element: field,
        );
      }
      return ReferenceMeaning(
        label,
        table: referenceTable,
        column: referenceColumn,
        negativeMeaning: negativeMeaning,
        description: description,
      );
    }
    throw InvalidGenerationSourceError(
      '@FoxyFieldMeaning on $field declares no values, flags or reference '
      'target or conditional branches.',
      todo: 'Fix: use FoxyFieldMeaning.enumValues / .flags / .reference / .conditional / .number / .text.',
      element: field,
    );
  }
}
