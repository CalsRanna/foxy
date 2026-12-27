import 'dart:async';

import 'package:analyzer/dart/ast/ast.dart';
import 'package:build/build.dart';
import 'package:foxy_generator/src/catalog/catalog_model.dart';
import 'package:foxy_generator/src/catalog/catalog_reader.dart';
import 'package:foxy_generator/src/shared/convention.dart';
import 'package:foxy_generator/src/shared/dart_literal.dart';
import 'package:source_gen/source_gen.dart';

/// Generates `RouteRegistry` from Foxy's existing SSOT declarations:
/// - `@FoxyFullEntity` & `@FoxyFullField(..., key: true)` on `*_entity.dart`
/// - `@FoxyRepository(linkKey: ...)` on `*_repository.dart`
/// - `FoxyListModule` on each list page (menu and primary entity)
/// - `*_detail_page.dart` (detail constructor key parameter & sub-tabs)
///
/// Uses syntax-only AST parsing (`parseString`) so it stays decoupled from
/// `router.gr.dart` and Flutter SDK resolution during clean builds.
final class FoxyRouteRegistryGenerator implements Generator {
  static const _resolverInputPath = 'lib/app/router/route_resolver.dart';

  const FoxyRouteRegistryGenerator();

  @override
  FutureOr<String?> generate(LibraryReader library, BuildStep buildStep) async {
    if (buildStep.inputId.path != _resolverInputPath) return null;

    final packageName = buildStep.inputId.package;
    final reader = CatalogReader(buildStep);
    final sources = await reader.read();
    final repositories = await _collectRepositories(reader);

    final singleKeyModules = <_SingleKeyModule>[];
    final compositeKeyModules = <_CompositeKeyModule>[];
    final standaloneTables = <String>{};
    final modulePrimaryByDetailPage = <String, _ModuleParentContext>{};

    for (final listPage in sources.listPages) {
      final entity = listPage.primaryEntity;
      final detailPage = sources.detailPages[listPage.detailPageName];
      if (detailPage == null) {
        throw InvalidGenerationSourceError(
          'Cannot find ${listPage.detailPageName} referenced by '
          '${listPage.className}.',
          todo: 'Fix: ensure the detail page class is declared in *_detail_page.dart.',
        );
      }
      if (detailPage.keyParamName == null) {
        throw InvalidGenerationSourceError(
          'Cannot determine primary key constructor parameter on '
          '${detailPage.className}.',
          todo:
              'Fix: declare a single nullable `int?` or `*Key?` constructor '
              'parameter (not prefixed with `initial`) on ${detailPage.className}.',
        );
      }

      final routeClassName =
          '${stripSuffix(detailPage.className, 'Page')}Route';
      final normalizedTable = _normalizeTable(entity.table);
      standaloneTables.add(normalizedTable);
      modulePrimaryByDetailPage[detailPage.className] = _ModuleParentContext(
        table: normalizedTable,
        menuName: listPage.menuName,
        keyColumns: [for (final key in entity.keyFields) key.column],
      );

      if (entity.keyFields.length == 1) {
        singleKeyModules.add(
          _SingleKeyModule(
            table: normalizedTable,
            menuName: listPage.menuName,
            routeClassName: routeClassName,
            routeParamName: detailPage.keyParamName!,
            keyColumn: entity.keyFields.single.column,
          ),
        );
      } else if (entity.keyFields.length > 1) {
        final keyClassName = '${stripSuffix(entity.className, 'Entity')}Key';
        compositeKeyModules.add(
          _CompositeKeyModule(
            table: normalizedTable,
            menuName: listPage.menuName,
            routeClassName: routeClassName,
            routeParamName: detailPage.keyParamName!,
            keyClassName: keyClassName,
            entityImportUri: 'package:$packageName/${entity.libRelativePath}',
            keyFields: entity.keyFields,
          ),
        );
      } else {
        throw InvalidGenerationSourceError(
          'Entity ${entity.className} (${entity.table}) has no '
          '@FoxyFullField(..., key: true) key columns.',
          todo: 'Fix: mark at least one primary key field with key: true.',
        );
      }
    }

    final singleParentFallbacks = <String, _SingleParentFallback>{};
    final compositeParentFallbacks = <String, _CompositeParentFallback>{};
    final listOnlyParentMenus = <String, String>{};

    for (final entry in modulePrimaryByDetailPage.entries) {
      final detailPageName = entry.key;
      final parent = entry.value;
      final tabs = sources.detailPages[detailPageName]!.tabs;
      for (final tab in tabs) {
        final view = sources.views[tab.widgetName];
        if (view == null) continue;
        final tabEntity = view.primaryViewModel?.entity;
        if (tabEntity == null) continue;
        final tabTable = _normalizeTable(tabEntity.table);
        if (standaloneTables.contains(tabTable)) continue;

        final repo = repositories[tabEntity.className];
        final linkColumns = _resolveLinkColumns(tabEntity, repo);

        if (linkColumns.length == 1 && parent.keyColumns.length == 1) {
          singleParentFallbacks.putIfAbsent(
            tabTable,
            () => _SingleParentFallback(
              table: tabTable,
              parentTable: parent.table,
              parentColumn: linkColumns.single,
              signedParent: tabEntity.signedColumns.contains(
                linkColumns.single,
              ),
            ),
          );
          continue;
        }

        if (linkColumns.length > 1 &&
            _matchesColumnsInsensitive(linkColumns, parent.keyColumns)) {
          compositeParentFallbacks.putIfAbsent(
            tabTable,
            () => _CompositeParentFallback(
              table: tabTable,
              parentTable: parent.table,
              menuName: parent.menuName,
              keyColumns: linkColumns,
            ),
          );
          continue;
        }

        final isTableTab =
            view.usesTableSection || view.viewModels.any((vm) => vm.isTable);
        if (linkColumns.isEmpty &&
            !isTableTab &&
            tabEntity.keyFields.length == 1 &&
            parent.keyColumns.length == 1) {
          singleParentFallbacks.putIfAbsent(
            tabTable,
            () => _SingleParentFallback(
              table: tabTable,
              parentTable: parent.table,
              parentColumn: tabEntity.keyFields.single.column,
              signedParent: tabEntity.signedColumns.contains(
                tabEntity.keyFields.single.column,
              ),
            ),
          );
          continue;
        }

        if (!singleParentFallbacks.containsKey(tabTable) &&
            !compositeParentFallbacks.containsKey(tabTable)) {
          listOnlyParentMenus.putIfAbsent(tabTable, () => parent.menuName);
        }
      }
    }

    if (singleKeyModules.isEmpty && compositeKeyModules.isEmpty) return null;

    singleKeyModules.sort((a, b) => a.table.compareTo(b.table));
    compositeKeyModules.sort((a, b) => a.table.compareTo(b.table));

    return _emit(
      packageName: packageName,
      singleKeyModules: singleKeyModules,
      compositeKeyModules: compositeKeyModules,
      singleParentFallbacks: singleParentFallbacks.values.toList()
        ..sort((a, b) => a.table.compareTo(b.table)),
      compositeParentFallbacks: compositeParentFallbacks.values.toList()
        ..sort((a, b) => a.table.compareTo(b.table)),
      listOnlyParentMenus: listOnlyParentMenus,
    );
  }

  Future<Map<String, _RepositoryInfo>> _collectRepositories(
    CatalogReader reader,
  ) async {
    final repositories = <String, _RepositoryInfo>{};
    for (final asset in await reader.assets('lib/**_repository.dart')) {
      final unit = await reader.parseAsset(asset);
      for (final declaration in unit.declarations) {
        if (declaration is! ClassDeclaration) continue;
        final annotation = findAnnotation(declaration, const {
          'FoxyRepository',
        });
        if (annotation == null) continue;
        final className = declaration.namePart.typeName.lexeme;
        final explicitEntity = namedIdentifierArgument(annotation, 'entity');
        final entityName =
            explicitEntity ?? entityClassNameOfRepository(className);
        final linkKey = _namedStringListArgument(annotation, 'linkKey');
        repositories[entityName] = _RepositoryInfo(
          entityName: entityName,
          linkKeyFields: linkKey,
        );
      }
    }
    return repositories;
  }

  String _emit({
    required String packageName,
    required List<_SingleKeyModule> singleKeyModules,
    required List<_CompositeKeyModule> compositeKeyModules,
    required List<_SingleParentFallback> singleParentFallbacks,
    required List<_CompositeParentFallback> compositeParentFallbacks,
    required Map<String, String> listOnlyParentMenus,
  }) {
    final imports = <String>{
      'package:auto_route/auto_route.dart',
      'package:$packageName/app/router/router.gr.dart',
      'package:$packageName/app/router/router_menu.dart',
      for (final module in compositeKeyModules) module.entityImportUri,
    }.toList()..sort();

    final buffer = StringBuffer()
      ..writeln('// ignore_for_file: type=lint')
      ..writeln();
    for (final uri in imports) {
      buffer.writeln("import '$uri';");
    }
    buffer
      ..writeln()
      ..writeln('/// Generated composite-key route registration.')
      ..writeln('final class GeneratedCompositeKeyRouteSpec {')
      ..writeln('  final RouterMenu menu;')
      ..writeln('  final List<String> keyColumns;')
      ..writeln(
        '  final PageRouteInfo? Function(Map<String, int> values) buildRoute;',
      )
      ..writeln()
      ..writeln('  const GeneratedCompositeKeyRouteSpec({')
      ..writeln('    required this.menu,')
      ..writeln('    required this.keyColumns,')
      ..writeln('    required this.buildRoute,')
      ..writeln('  });')
      ..writeln('}')
      ..writeln()
      ..writeln('/// Generated composite parent-fallback registration.')
      ..writeln('final class GeneratedCompositeParentFallbackSpec {')
      ..writeln('  final String parentTable;')
      ..writeln('  final RouterMenu menu;')
      ..writeln('  final List<String> keyColumns;')
      ..writeln()
      ..writeln('  const GeneratedCompositeParentFallbackSpec({')
      ..writeln('    required this.parentTable,')
      ..writeln('    required this.menu,')
      ..writeln('    required this.keyColumns,')
      ..writeln('  });')
      ..writeln('}')
      ..writeln()
      ..writeln('/// Generated detail-route to physical-table target metadata.')
      ..writeln('final class GeneratedRouteTarget {')
      ..writeln('  final String table;')
      ..writeln('  final List<String> keyColumns;')
      ..writeln()
      ..writeln('  const GeneratedRouteTarget({')
      ..writeln('    required this.table,')
      ..writeln('    required this.keyColumns,')
      ..writeln('  });')
      ..writeln()
      ..writeln('  Map<String, int> keyValues(Object persistedKey) =>')
      ..writeln('      switch ((table, persistedKey)) {')
      ..writeln(
        '        (_, int id) when keyColumns.length == 1 => {keyColumns.single: id},',
      );
    for (final module in compositeKeyModules) {
      buffer.writeln(
        '        (${dartStringLiteral(module.table)}, ${module.keyClassName} key) => {',
      );
      for (final field in module.keyFields) {
        buffer.writeln(
          '          ${dartStringLiteral(field.column)}: key.${field.fieldName},',
        );
      }
      buffer.writeln('        },');
    }
    buffer
      ..writeln('        _ => const {},')
      ..writeln('      };')
      ..writeln('}')
      ..writeln()
      ..writeln('/// Generated single-key route registration.')
      ..writeln('final class GeneratedSingleKeyRouteSpec {')
      ..writeln('  final RouterMenu menu;')
      ..writeln('  final String keyColumn;')
      ..writeln('  final PageRouteInfo Function(int id) buildRoute;')
      ..writeln()
      ..writeln('  const GeneratedSingleKeyRouteSpec({')
      ..writeln('    required this.menu,')
      ..writeln('    required this.keyColumn,')
      ..writeln('    required this.buildRoute,')
      ..writeln('  });')
      ..writeln('}')
      ..writeln()
      ..writeln('/// Generated single-column parent-fallback registration.')
      ..writeln('final class GeneratedSingleParentFallbackSpec {')
      ..writeln('  final String parentTable;')
      ..writeln('  final String parentColumn;')
      ..writeln('  final bool signedParent;')
      ..writeln()
      ..writeln('  const GeneratedSingleParentFallbackSpec({')
      ..writeln('    required this.parentTable,')
      ..writeln('    required this.parentColumn,')
      ..writeln('    this.signedParent = false,')
      ..writeln('  });')
      ..writeln('}')
      ..writeln()
      ..writeln('/// Auto-generated SSOT route registry consumed by')
      ..writeln('/// `RouteResolver`.')
      ..writeln('abstract final class RouteRegistry {')
      ..writeln(
        '  static final compositeKeySpecs = '
        '<String, GeneratedCompositeKeyRouteSpec>{',
      );

    for (final module in compositeKeyModules) {
      final cols = module.keyFields
          .map((field) => dartStringLiteral(field.column))
          .join(', ');
      buffer
        ..writeln(
          '    ${dartStringLiteral(module.table)}: '
          'GeneratedCompositeKeyRouteSpec(',
        )
        ..writeln('      menu: RouterMenu.${module.menuName},')
        ..writeln('      keyColumns: const [$cols],')
        ..writeln('      buildRoute: (values) {');
      for (final field in module.keyFields) {
        final colKey = dartStringLiteral(field.column.toLowerCase());
        buffer.writeln('        final ${field.fieldName} = values[$colKey];');
      }
      final nullCheck = module.keyFields
          .map((field) => '${field.fieldName} == null')
          .join(' || ');
      buffer
        ..writeln('        if ($nullCheck) {')
        ..writeln('          return null;')
        ..writeln('        }')
        ..writeln('        return ${module.routeClassName}(')
        ..writeln(
          '          ${module.routeParamName}: ${module.keyClassName}(',
        );
      for (final field in module.keyFields) {
        buffer.writeln('            ${field.fieldName}: ${field.fieldName},');
      }
      buffer
        ..writeln('          ),')
        ..writeln('        );')
        ..writeln('      },')
        ..writeln('    ),');
    }

    buffer
      ..writeln('  };')
      ..writeln()
      ..writeln(
        '  static const compositeParentFallbacks = '
        '<String, GeneratedCompositeParentFallbackSpec>{',
      );
    for (final fallback in compositeParentFallbacks) {
      final cols = fallback.keyColumns.map(dartStringLiteral).join(', ');
      buffer
        ..writeln(
          '    ${dartStringLiteral(fallback.table)}: '
          'GeneratedCompositeParentFallbackSpec(',
        )
        ..writeln(
          '      parentTable: ${dartStringLiteral(fallback.parentTable)},',
        )
        ..writeln('      menu: RouterMenu.${fallback.menuName},')
        ..writeln('      keyColumns: [$cols],')
        ..writeln('    ),');
    }

    buffer
      ..writeln('  };')
      ..writeln()
      ..writeln('  static const listOnlyParentMenus = <String, RouterMenu>{');
    final sortedListOnly = listOnlyParentMenus.keys.toList()..sort();
    for (final table in sortedListOnly) {
      buffer.writeln(
        '    ${dartStringLiteral(table)}: '
        'RouterMenu.${listOnlyParentMenus[table]},',
      );
    }

    buffer
      ..writeln('  };')
      ..writeln()
      ..writeln(
        '  static const routeTargetsByRouteName = '
        '<String, GeneratedRouteTarget>{',
      );
    final routeTargets = <(String, String, List<String>)>[
      for (final module in singleKeyModules)
        (module.routeClassName, module.table, [module.keyColumn]),
      for (final module in compositeKeyModules)
        (
          module.routeClassName,
          module.table,
          [for (final field in module.keyFields) field.column],
        ),
    ]..sort((a, b) => a.$1.compareTo(b.$1));
    for (final (routeName, table, keyCols) in routeTargets) {
      final cols = keyCols.map(dartStringLiteral).join(', ');
      buffer
        ..writeln('    ${dartStringLiteral(routeName)}: GeneratedRouteTarget(')
        ..writeln('      table: ${dartStringLiteral(table)},')
        ..writeln('      keyColumns: [$cols],')
        ..writeln('    ),');
    }

    buffer
      ..writeln('  };')
      ..writeln()
      ..writeln(
        '  static final singleKeySpecs = '
        '<String, GeneratedSingleKeyRouteSpec>{',
      );
    for (final module in singleKeyModules) {
      buffer
        ..writeln(
          '    ${dartStringLiteral(module.table)}: '
          'GeneratedSingleKeyRouteSpec(',
        )
        ..writeln('      menu: RouterMenu.${module.menuName},')
        ..writeln('      keyColumn: ${dartStringLiteral(module.keyColumn)},')
        ..writeln(
          '      buildRoute: (id) => ${module.routeClassName}('
          '${module.routeParamName}: id),',
        )
        ..writeln('    ),');
    }

    buffer
      ..writeln('  };')
      ..writeln()
      ..writeln(
        '  static const singleParentFallbacks = '
        '<String, GeneratedSingleParentFallbackSpec>{',
      );
    for (final fallback in singleParentFallbacks) {
      buffer
        ..writeln(
          '    ${dartStringLiteral(fallback.table)}: '
          'GeneratedSingleParentFallbackSpec(',
        )
        ..writeln(
          '      parentTable: ${dartStringLiteral(fallback.parentTable)},',
        )
        ..writeln(
          '      parentColumn: ${dartStringLiteral(fallback.parentColumn)},',
        );
      if (fallback.signedParent) {
        buffer.writeln('      signedParent: true,');
      }
      buffer.writeln('    ),');
    }

    buffer
      ..writeln('  };')
      ..writeln('}');
    return buffer.toString();
  }

  static bool _matchesColumnsInsensitive(
    List<String> left,
    List<String> right,
  ) {
    if (left.length != right.length) return false;
    final leftSet = left.map((column) => column.toLowerCase()).toSet();
    final rightSet = right.map((column) => column.toLowerCase()).toSet();
    return leftSet.length == rightSet.length && leftSet.containsAll(rightSet);
  }

  static List<String> _namedStringListArgument(
    Annotation annotation,
    String argumentName,
  ) {
    final value = namedArgument(annotation.arguments, argumentName);
    if (value is! ListLiteral) return const [];
    return [
      for (final element in value.elements)
        if (element is SimpleStringLiteral && element.value.isNotEmpty)
          element.value,
    ];
  }

  static String _normalizeTable(String table) {
    final trimmed = table.trim().toLowerCase();
    if (trimmed.isEmpty) return trimmed;
    final dot = trimmed.lastIndexOf('.');
    final bare = dot == -1 ? trimmed : trimmed.substring(dot + 1);
    if (bare.startsWith('dbc_')) return 'foxy.$bare';
    return bare;
  }

  static List<String> _resolveLinkColumns(
    CatalogEntity entity,
    _RepositoryInfo? repository,
  ) {
    if (repository == null || repository.linkKeyFields.isEmpty) {
      return const [];
    }
    final columns = <String>[];
    for (final fieldName in repository.linkKeyFields) {
      final column = entity.columnsByField[fieldName];
      if (column == null) return const [];
      columns.add(column);
    }
    return columns;
  }
}

final class _CompositeKeyModule {
  final String table;
  final String menuName;
  final String routeClassName;
  final String routeParamName;
  final String keyClassName;
  final String entityImportUri;
  final List<CatalogKeyField> keyFields;

  const _CompositeKeyModule({
    required this.table,
    required this.menuName,
    required this.routeClassName,
    required this.routeParamName,
    required this.keyClassName,
    required this.entityImportUri,
    required this.keyFields,
  });
}

final class _CompositeParentFallback {
  final String table;
  final String parentTable;
  final String menuName;
  final List<String> keyColumns;

  const _CompositeParentFallback({
    required this.table,
    required this.parentTable,
    required this.menuName,
    required this.keyColumns,
  });
}

final class _ModuleParentContext {
  final String table;
  final String menuName;
  final List<String> keyColumns;

  const _ModuleParentContext({
    required this.table,
    required this.menuName,
    required this.keyColumns,
  });
}

final class _RepositoryInfo {
  final String entityName;
  final List<String> linkKeyFields;

  const _RepositoryInfo({
    required this.entityName,
    required this.linkKeyFields,
  });
}

final class _SingleKeyModule {
  final String table;
  final String menuName;
  final String routeClassName;
  final String routeParamName;
  final String keyColumn;

  const _SingleKeyModule({
    required this.table,
    required this.menuName,
    required this.routeClassName,
    required this.routeParamName,
    required this.keyColumn,
  });
}

final class _SingleParentFallback {
  final String table;
  final String parentTable;
  final String parentColumn;
  final bool signedParent;

  const _SingleParentFallback({
    required this.table,
    required this.parentTable,
    required this.parentColumn,
    required this.signedParent,
  });
}
