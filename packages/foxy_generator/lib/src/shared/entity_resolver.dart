// ignore_for_file: deprecated_member_use

import 'package:analyzer/dart/element/element.dart';
import 'package:build/build.dart';
import 'package:foxy_generator/src/shared/convention.dart';
import 'package:foxy_generator/src/shared/log_activity_hook.dart';
import 'package:foxy_generator/src/shared/naming.dart';
import 'package:glob/glob.dart';
import 'package:source_gen/source_gen.dart';

const _fullEntityChecker = TypeChecker.fromUrl(
  'package:foxy_annotation/src/entity_annotations.dart#FoxyFullEntity',
);

const _fullFieldChecker = TypeChecker.fromUrl(
  'package:foxy_annotation/src/entity_annotations.dart#FoxyFullField',
);

/// Finds a unique library asset named [fileName] anywhere under `lib/`.
///
/// Returns `null` when no matching file exists; throws when multiple files
/// share [fileName].
Future<AssetId?> findUniqueAssetByFileName(
  BuildStep buildStep,
  String fileName, {
  required Element errorElement,
  String? context,
}) async {
  final matches = <AssetId>[];
  await for (final asset in buildStep.findAssets(Glob('lib/**/$fileName'))) {
    if (asset.path.endsWith('/$fileName')) {
      matches.add(asset);
    }
  }
  if (matches.isEmpty) return null;
  if (matches.length > 1) {
    final paths = matches.map((a) => a.path).toList()..sort();
    _fail(
      '${context ?? fileName} matched multiple files for $fileName: '
          '${paths.join(', ')}.',
      errorElement,
      'Keep a single unique $fileName across lib/.',
    );
  }
  return matches.single;
}

/// Candidate name fields of a Full Entity in priority order, used as the
/// default activity-log entity name (see the list emitters). Matches
/// `String`/`String?` fields by naming convention: `name`, the first
/// `*NameLangZhCN` locale variant (`nameLangZhCN` / `areaNameLangZhCN` /
/// `sortNameLangZhCN`), `titleLangZhCN`, `title`, `logTitle`, then
/// `comment`. Empty when the entity has no name-ish column; the caller
/// falls back to the record key.
List<LogNameField> logNameFieldsOf(ClassElement entityElement) {
  final stringFields = <String, bool>{};
  for (final field in entityElement.fields) {
    if (field.isStatic || !field.isOriginDeclaration) continue;
    if (_fullFieldChecker.annotationsOf(field).length != 1) continue;
    final name = field.name;
    if (name == null) continue;
    final type = field.type.getDisplayString();
    if (type != 'String' && type != 'String?') continue;
    stringFields[name] = type == 'String?';
  }
  final candidates = <LogNameField>[];
  void addIfPresent(String name) {
    final nullable = stringFields[name];
    if (nullable != null) candidates.add((name: name, nullable: nullable));
  }

  addIfPresent('name');
  final localeNames = stringFields.keys.where(
    (n) => n.toLowerCase().endsWith('namelangzhcn'),
  );
  if (localeNames.isNotEmpty) addIfPresent(localeNames.first);
  addIfPresent('titleLangZhCN');
  addIfPresent('title');
  addIfPresent('logTitle');
  addIfPresent('comment');
  return candidates;
}

/// Resolves a class by its convention-derived file name anywhere under `lib/`.
Future<ClassElement> resolveClass(
  BuildStep buildStep,
  Element errorElement,
  String className,
  String directory,
  String context,
) async {
  final fileName = '${toSnakeCase(className)}.dart';
  final assetId = await findUniqueAssetByFileName(
    buildStep,
    fileName,
    errorElement: errorElement,
    context: context,
  );
  if (assetId == null) {
    _fail(
      '$context derives file $fileName, but it does not exist.',
      errorElement,
      'Create $fileName in the feature $directory/ folder and declare $className, '
          'or declare it explicitly in the annotation.',
    );
  }

  final LibraryElement library;
  try {
    library = await buildStep.resolver.libraryFor(assetId);
  } on Object catch (error) {
    _fail(
      '$context cannot resolve library $fileName: $error',
      errorElement,
      'Ensure the file parses cleanly (syntax / dependencies).',
    );
  }
  final candidates = library.classes
      .where((candidate) => candidate.name == className)
      .toList();
  if (candidates.isEmpty) {
    _fail(
      '$context cannot find class $className in ${assetId.path}.',
      errorElement,
      'Declare $className in ${assetId.path}.',
    );
  }
  return candidates.single;
}

/// Resolves the Full Entity class by convention-derived file path and reads
/// its physical table name, falling back to the convention derivation when
/// the annotation omits `table:`.
///
/// `context` names the entity in error messages
/// (e.g. `CreatureTemplateListViewModel's entity`).
Future<ResolvedEntityInfo> resolveFullEntity(
  BuildStep buildStep,
  Element errorElement,
  String entityClassName,
  String context,
) async {
  final entityElement = await resolveClass(
    buildStep,
    errorElement,
    entityClassName,
    'entity',
    context,
  );

  final annotations = _fullEntityChecker.annotationsOf(entityElement).toList();
  if (annotations.length != 1) {
    _fail(
      '$entityClassName must declare exactly one @FoxyFullEntity.',
      entityElement,
      'Bind to a migrated generated Full Entity.',
    );
  }
  final table =
      ConstantReader(annotations.single).peek('table')?.stringValue ??
      tableNameOf(entityClassName);
  if (table.isEmpty) {
    _fail(
      '$entityClassName declares no @FoxyFullEntity(table:) and the table '
          'name cannot be derived from the class name (a class named '
          'exactly "Entity").',
      entityElement,
      "Pass the physical table name explicitly: "
          "@FoxyFullEntity(table: 'table_name').",
    );
  }
  return ResolvedEntityInfo(entityElement: entityElement, table: table);
}

Never _fail(String message, Element element, String correction) {
  throw InvalidGenerationSourceError(
    '$message\nFix: $correction',
    element: element,
  );
}

/// Resolved Full Entity: its class element plus the physical table name
/// (explicit `@FoxyFullEntity(table:)` or the convention-derived name).
final class ResolvedEntityInfo {
  final ClassElement entityElement;

  /// Physical table name; never empty (validated at resolve time).
  final String table;

  const ResolvedEntityInfo({required this.entityElement, required this.table});
}
