// ignore_for_file: depend_on_referenced_packages

import 'dart:async';

import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:build/build.dart';
import 'package:foxy_generator/src/shared/convention.dart';
import 'package:foxy_generator/src/shared/dart_literal.dart';
import 'package:glob/glob.dart';
import 'package:source_gen/source_gen.dart';

/// Generates `RouteRegistry` from Foxy's existing SSOT declarations:
/// - `@FoxyFullEntity` & `@FoxyFullField(..., key: true)` on `*_entity.dart`
/// - `@FoxyRepository(linkKey: ...)` on `*_repository.dart`
/// - `*_list_page.dart` (`RouterMenu` ↔ `DetailPage` ↔ primary `Entity`)
/// - `*_detail_page.dart` (detail constructor key parameter & sub-tabs)
///
/// Uses syntax-only AST parsing (`parseString`) so it stays decoupled from
/// `router.gr.dart` and Flutter SDK resolution during clean builds.
final class FoxyRouteRegistryGenerator implements Generator {
  static const _resolverInputPaths = {
    'lib/app/router/route_resolver.dart',
    'lib/router/route_resolver.dart',
  };

  static const _viewModelAnnotations = {
    'FoxyDetailViewModel',
    'FoxyLinkedDetailViewModel',
    'FoxyLinkedListViewModel',
    'FoxyListViewModel',
  };

  static const _listViewModelAnnotations = {
    'FoxyLinkedListViewModel',
    'FoxyListViewModel',
  };

  static const _viewModelSuffixes = [
    'LinkedDetailViewModel',
    'LinkedListViewModel',
    'GlobalListViewModel',
    'DetailViewModel',
    'ListViewModel',
  ];

  const FoxyRouteRegistryGenerator();

  @override
  FutureOr<String?> generate(LibraryReader library, BuildStep buildStep) async {
    if (!_resolverInputPaths.contains(buildStep.inputId.path)) return null;

    final packageName = buildStep.inputId.package;
    final entities = await _collectEntities(buildStep);
    final repositories = await _collectRepositories(buildStep);
    final viewModels = await _collectViewModels(buildStep);
    final pages = await _collectPages(buildStep);

    final singleKeyModules = <_SingleKeyModule>[];
    final compositeKeyModules = <_CompositeKeyModule>[];
    final standaloneTables = <String>{};
    final modulePrimaryByDetailPage = <String, _ModuleParentContext>{};

    for (final listPage in pages.listPages) {
      final entity = _resolvePrimaryEntity(listPage, viewModels, entities);
      if (entity == null) {
        throw InvalidGenerationSourceError(
          'Cannot resolve primary entity for ${listPage.className} '
          '(menu: ${listPage.menuName}).',
          todo:
              'Fix: ensure its ViewModel or Entity follows Foxy naming '
              'conventions with @FoxyFullEntity.',
        );
      }

      final detailPage = pages.detailPages[listPage.detailPageName];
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
      final tabs = pages.detailTabs[detailPageName] ?? const [];
      for (final tab in tabs) {
        final tabEntity = _resolveTabEntity(
          tab,
          pages.views,
          viewModels,
          entities,
        );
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

        final isTableTab = _isTableTab(tab, pages.views, viewModels);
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

  void _collectDetailPageFromUnit(
    CompilationUnit unit,
    Map<String, _DetailPageInfo> detailPages,
    Map<String, List<_RawTab>> detailTabs,
  ) {
    ClassDeclaration? detailClass;
    for (final declaration in unit.declarations) {
      if (declaration is! ClassDeclaration) continue;
      final name = declaration.namePart.typeName.lexeme;
      if (name.endsWith('DetailPage')) {
        detailClass = declaration;
        break;
      }
    }
    if (detailClass == null) return;

    final detailClassName = detailClass.namePart.typeName.lexeme;
    final keyParamName = _extractDetailKeyParam(detailClass);
    detailPages[detailClassName] = _DetailPageInfo(
      className: detailClassName,
      keyParamName: keyParamName,
    );

    final visitor = _DetailTabVisitor();
    unit.accept(visitor);
    if (visitor.tabs.isNotEmpty) {
      detailTabs[detailClassName] = visitor.tabs;
    }
  }

  Future<Map<String, _EntityInfo>> _collectEntities(BuildStep buildStep) async {
    final entities = <String, _EntityInfo>{};
    final assets = <AssetId>[];
    await for (final asset in buildStep.findAssets(
      Glob('lib/**_entity.dart'),
    )) {
      assets.add(asset);
    }
    assets.sort((a, b) => a.path.compareTo(b.path));

    for (final asset in assets) {
      final unit = await _parseAsset(buildStep, asset);
      for (final declaration in unit.declarations) {
        if (declaration is! ClassDeclaration) continue;
        final annotation = _findAnnotation(declaration, const {
          'FoxyFullEntity',
        });
        if (annotation == null) continue;

        final className = declaration.namePart.typeName.lexeme;
        final explicitTable = _namedStringArgument(annotation, 'table');
        final table = explicitTable ?? tableNameOf(className);
        if (table.isEmpty) continue;

        final keyFields = <_KeyField>[];
        final columnsByField = <String, String>{};
        final body = declaration.body;
        if (body is BlockClassBody) {
          for (final member in body.members) {
            if (member is! FieldDeclaration || member.isStatic) continue;
            final fieldAnnotation = _findAnnotation(member, const {
              'FoxyFullField',
            });
            if (fieldAnnotation == null) continue;
            final physicalColumn = _firstPositionalString(fieldAnnotation);
            if (physicalColumn == null || physicalColumn.isEmpty) continue;
            final isKey = _namedBoolArgument(fieldAnnotation, 'key') ?? false;
            for (final variable in member.fields.variables) {
              final fieldName = variable.name.lexeme;
              columnsByField[fieldName] = physicalColumn;
              if (isKey) {
                keyFields.add(
                  _KeyField(fieldName: fieldName, column: physicalColumn),
                );
              }
            }
          }
        }

        final libRelativePath = asset.path.startsWith('lib/')
            ? asset.path.substring(4)
            : asset.path;
        entities[className] = _EntityInfo(
          className: className,
          table: table,
          libRelativePath: libRelativePath,
          keyFields: keyFields,
          columnsByField: columnsByField,
        );
      }
    }
    return entities;
  }

  _ListPageInfo? _collectListPageFromUnit(CompilationUnit unit) {
    String? listClassName;
    for (final declaration in unit.declarations) {
      if (declaration is! ClassDeclaration) continue;
      final name = declaration.namePart.typeName.lexeme;
      if (name.endsWith('ListPage')) {
        listClassName = name;
        break;
      }
    }
    if (listClassName == null) return null;

    final visitor = _ListPageVisitor();
    unit.accept(visitor);
    final menuName = visitor.menuName;
    final detailPageName = visitor.detailPageName;
    if (menuName == null || detailPageName == null) return null;

    return _ListPageInfo(
      className: listClassName,
      menuName: menuName,
      detailPageName: detailPageName,
      viewModelNames: visitor.viewModelNames,
    );
  }

  Future<_CollectedPages> _collectPages(BuildStep buildStep) async {
    final views = <String, _ViewInfo>{};
    final detailPages = <String, _DetailPageInfo>{};
    final detailTabs = <String, List<_RawTab>>{};
    final listPages = <_ListPageInfo>[];

    final pageAssets = <AssetId>{};
    for (final pattern in const [
      'lib/page/**/*.dart',
      'lib/**/page/**/*.dart',
    ]) {
      await for (final asset in buildStep.findAssets(Glob(pattern))) {
        pageAssets.add(asset);
      }
    }
    final sortedAssets = pageAssets.toList()
      ..sort((a, b) => a.path.compareTo(b.path));

    for (final asset in sortedAssets) {
      final unit = await _parseAsset(buildStep, asset);
      _collectViewsFromUnit(unit, views);
      if (asset.path.endsWith('_detail_page.dart')) {
        _collectDetailPageFromUnit(unit, detailPages, detailTabs);
      }
      if (asset.path.endsWith('_list_page.dart')) {
        final listPage = _collectListPageFromUnit(unit);
        if (listPage != null) {
          listPages.add(listPage);
        }
      }
    }

    return _CollectedPages(
      views: views,
      detailPages: detailPages,
      detailTabs: detailTabs,
      listPages: listPages,
    );
  }

  Future<Map<String, _RepositoryInfo>> _collectRepositories(
    BuildStep buildStep,
  ) async {
    final repositories = <String, _RepositoryInfo>{};
    final assets = <AssetId>[];
    await for (final asset in buildStep.findAssets(
      Glob('lib/**_repository.dart'),
    )) {
      assets.add(asset);
    }
    assets.sort((a, b) => a.path.compareTo(b.path));

    for (final asset in assets) {
      final unit = await _parseAsset(buildStep, asset);
      for (final declaration in unit.declarations) {
        if (declaration is! ClassDeclaration) continue;
        final annotation = _findAnnotation(declaration, const {
          'FoxyRepository',
        });
        if (annotation == null) continue;
        final className = declaration.namePart.typeName.lexeme;
        final explicitEntity = _namedIdentifierArgument(annotation, 'entity');
        final entityName =
            explicitEntity ?? '${stripSuffix(className, 'Repository')}Entity';
        final linkKey = _namedStringListArgument(annotation, 'linkKey');
        repositories[entityName] = _RepositoryInfo(
          entityName: entityName,
          linkKeyFields: linkKey,
        );
      }
    }
    return repositories;
  }

  Future<Map<String, _VmInfo>> _collectViewModels(BuildStep buildStep) async {
    final viewModels = <String, _VmInfo>{};
    await for (final asset in buildStep.findAssets(
      Glob('lib/**_view_model.dart'),
    )) {
      final unit = await _parseAsset(buildStep, asset);
      for (final declaration in unit.declarations) {
        if (declaration is! ClassDeclaration) continue;
        final className = declaration.namePart.typeName.lexeme;
        final annotation = _findAnnotation(declaration, _viewModelAnnotations);
        final explicitEntity = annotation == null
            ? null
            : _namedIdentifierArgument(annotation, 'entity');
        final entityName = explicitEntity ?? _entityNameFromVm(className);
        final annotationName = annotation?.name.name;
        final isTable =
            (annotationName != null &&
                _listViewModelAnnotations.contains(annotationName)) ||
            className.endsWith('ListViewModel');
        viewModels[className] = _VmInfo(
          entityName: entityName,
          isTable: isTable,
        );
      }
    }
    return viewModels;
  }

  void _collectViewsFromUnit(CompilationUnit unit, Map<String, _ViewInfo> out) {
    final widgetNames = <String>{};
    final perWidgetGetItVms = <String, List<String>>{};
    final perWidgetFieldVms = <String, List<String>>{};
    final perWidgetHasTable = <String, bool>{};

    for (final declaration in unit.declarations) {
      if (declaration is! ClassDeclaration) continue;
      final name = declaration.namePart.typeName.lexeme;
      final superclass = declaration.extendsClause?.superclass;
      final superName = superclass?.name.lexeme;

      String? ownerWidget;
      if (superName == 'StatefulWidget' || superName == 'StatelessWidget') {
        widgetNames.add(name);
        ownerWidget = name;
      } else if (superName == 'State') {
        final typeArg = superclass?.typeArguments?.arguments.firstOrNull;
        if (typeArg is NamedType) {
          ownerWidget = typeArg.name.lexeme;
        }
      }
      if (ownerWidget == null) continue;

      final inspector = _ViewClassInspector();
      declaration.accept(inspector);
      final getItVms = perWidgetGetItVms.putIfAbsent(ownerWidget, () => []);
      for (final vm in inspector.getItViewModelNames) {
        if (!getItVms.contains(vm)) getItVms.add(vm);
      }
      final fieldVms = perWidgetFieldVms.putIfAbsent(ownerWidget, () => []);
      for (final vm in inspector.fieldViewModelNames) {
        if (!fieldVms.contains(vm)) fieldVms.add(vm);
      }
      if (inspector.usesTableSection) {
        perWidgetHasTable[ownerWidget] = true;
      }
    }

    for (final widgetName in widgetNames) {
      final ordered = <String>[...?perWidgetGetItVms[widgetName]];
      for (final vm in perWidgetFieldVms[widgetName] ?? const <String>[]) {
        if (!ordered.contains(vm)) ordered.add(vm);
      }
      out[widgetName] = _ViewInfo(
        viewModelNames: ordered,
        usesTableSection: perWidgetHasTable[widgetName] ?? false,
      );
    }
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
      ..writeln()
      ..writeln('  const GeneratedSingleParentFallbackSpec({')
      ..writeln('    required this.parentTable,')
      ..writeln('    required this.parentColumn,')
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
        )
        ..writeln('    ),');
    }

    buffer
      ..writeln('  };')
      ..writeln('}');
    return buffer.toString();
  }

  bool _isTableTab(
    _RawTab tab,
    Map<String, _ViewInfo> views,
    Map<String, _VmInfo> viewModels,
  ) {
    final view = views[tab.widgetName];
    if (view == null) return false;
    for (final vmName in view.viewModelNames) {
      final vm = viewModels[vmName];
      if (vm != null && vm.isTable) return true;
    }
    return view.usesTableSection;
  }

  Future<CompilationUnit> _parseAsset(
    BuildStep buildStep,
    AssetId asset,
  ) async {
    final source = await buildStep.readAsString(asset);
    return parseString(
      content: source,
      path: asset.path,
      throwIfDiagnostics: false,
    ).unit;
  }

  _EntityInfo? _resolvePrimaryEntity(
    _ListPageInfo listPage,
    Map<String, _VmInfo> viewModels,
    Map<String, _EntityInfo> entities,
  ) {
    for (final vmName in listPage.viewModelNames) {
      final entityName = viewModels[vmName]?.entityName;
      if (entityName != null && entities.containsKey(entityName)) {
        return entities[entityName];
      }
    }
    final base = stripSuffix(listPage.className, 'ListPage');
    if (base != listPage.className && base.isNotEmpty) {
      return entities['${base}Entity'];
    }
    return null;
  }

  _EntityInfo? _resolveTabEntity(
    _RawTab rawTab,
    Map<String, _ViewInfo> views,
    Map<String, _VmInfo> viewModels,
    Map<String, _EntityInfo> entities,
  ) {
    final view = views[rawTab.widgetName];
    if (view == null) return null;
    for (final vmName in view.viewModelNames) {
      final entityName = viewModels[vmName]?.entityName;
      if (entityName != null && entities.containsKey(entityName)) {
        return entities[entityName];
      }
    }
    return null;
  }

  static String? _entityNameFromVm(String vmClassName) {
    for (final suffix in _viewModelSuffixes) {
      if (vmClassName.endsWith(suffix) && vmClassName.length > suffix.length) {
        final base = vmClassName.substring(
          0,
          vmClassName.length - suffix.length,
        );
        return '${base}Entity';
      }
    }
    return null;
  }

  static String? _extractDetailKeyParam(ClassDeclaration detailClass) {
    final body = detailClass.body;
    if (body is! BlockClassBody) return null;

    final fieldTypes = <String, String>{};
    for (final member in body.members) {
      if (member is! FieldDeclaration || member.isStatic) continue;
      final type = member.fields.type;
      if (type is! NamedType) continue;
      final typeName = '${type.name.lexeme}${type.question != null ? '?' : ''}';
      for (final variable in member.fields.variables) {
        fieldTypes[variable.name.lexeme] = typeName;
      }
    }

    for (final member in body.members) {
      if (member is! ConstructorDeclaration || member.name != null) continue;
      final candidates = <String>[];
      for (final parameter in member.parameters.parameters) {
        final paramName = parameter.name?.lexeme;
        if (paramName == null || paramName.startsWith('initial')) continue;
        var typeName = fieldTypes[paramName];
        if (typeName == null && parameter is RegularFormalParameter) {
          final type = parameter.type;
          if (type is NamedType) {
            typeName = '${type.name.lexeme}${type.question != null ? '?' : ''}';
          }
        }
        if (typeName == null) continue;
        if (typeName == 'int?' || typeName.endsWith('Key?')) {
          candidates.add(paramName);
        }
      }
      if (candidates.length == 1) return candidates.single;
    }
    return null;
  }

  static Annotation? _findAnnotation(AnnotatedNode node, Set<String> names) {
    for (final metadata in node.metadata) {
      if (names.contains(metadata.name.name)) return metadata;
    }
    return null;
  }

  static String? _firstPositionalString(Annotation annotation) {
    final args = annotation.arguments?.arguments;
    if (args == null || args.isEmpty) return null;
    final first = args.first;
    return first is SimpleStringLiteral ? first.value : null;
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

  static Expression? _namedArgument(
    ArgumentList? argumentList,
    String argumentName,
  ) {
    if (argumentList == null) return null;
    for (final argument in argumentList.arguments) {
      if (argument is NamedArgument && argument.name.lexeme == argumentName) {
        return argument.argumentExpression;
      }
    }
    return null;
  }

  static bool? _namedBoolArgument(Annotation annotation, String argumentName) {
    final value = _namedArgument(annotation.arguments, argumentName);
    return value is BooleanLiteral ? value.value : null;
  }

  static String? _namedIdentifierArgument(
    Annotation annotation,
    String argumentName,
  ) {
    final value = _namedArgument(annotation.arguments, argumentName);
    return value is SimpleIdentifier ? value.name : null;
  }

  static String? _namedStringArgument(
    Annotation annotation,
    String argumentName,
  ) {
    final value = _namedArgument(annotation.arguments, argumentName);
    return value is SimpleStringLiteral ? value.value : null;
  }

  static List<String> _namedStringListArgument(
    Annotation annotation,
    String argumentName,
  ) {
    final value = _namedArgument(annotation.arguments, argumentName);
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
    _EntityInfo entity,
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

final class _CollectedPages {
  final Map<String, _ViewInfo> views;
  final Map<String, _DetailPageInfo> detailPages;
  final Map<String, List<_RawTab>> detailTabs;
  final List<_ListPageInfo> listPages;

  const _CollectedPages({
    required this.views,
    required this.detailPages,
    required this.detailTabs,
    required this.listPages,
  });
}

final class _CompositeKeyModule {
  final String table;
  final String menuName;
  final String routeClassName;
  final String routeParamName;
  final String keyClassName;
  final String entityImportUri;
  final List<_KeyField> keyFields;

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

final class _DetailPageInfo {
  final String className;
  final String? keyParamName;

  const _DetailPageInfo({required this.className, required this.keyParamName});
}

final class _DetailTabVisitor extends RecursiveAstVisitor<void> {
  final List<_RawTab> tabs = [];
  final Map<String, ListLiteral> _localLists = {};

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    _inspectInvocation(
      node.constructorName.type.name.lexeme,
      node.argumentList,
    );
    super.visitInstanceCreationExpression(node);
  }

  @override
  void visitMethodDeclaration(MethodDeclaration node) {
    _localLists.clear();
    super.visitMethodDeclaration(node);
  }

  @override
  void visitMethodInvocation(MethodInvocation node) {
    _inspectInvocation(node.methodName.name, node.argumentList);
    super.visitMethodInvocation(node);
  }

  @override
  void visitVariableDeclaration(VariableDeclaration node) {
    final initializer = node.initializer;
    if (initializer is ListLiteral) {
      _localLists[node.name.lexeme] = initializer;
    }
    super.visitVariableDeclaration(node);
  }

  void _inspectInvocation(String name, ArgumentList argumentList) {
    if (name != 'FoxyTab' || tabs.isNotEmpty) return;

    Expression? tabsArg;
    Expression? contentsArg;
    for (final argument in argumentList.arguments) {
      if (argument is! NamedArgument) continue;
      final argName = argument.name.lexeme;
      if (argName == 'tabs') {
        tabsArg = argument.argumentExpression;
      } else if (argName == 'contents') {
        contentsArg = argument.argumentExpression;
      }
    }

    final tabsList = _resolveListLiteral(tabsArg);
    final contentsList = _resolveListLiteral(contentsArg);
    if (tabsList == null || contentsList == null) return;

    final tabLabels = <String?>[
      for (final element in tabsList.elements) _extractTextLabel(element),
    ];
    final contentWidgets = <String?>[
      for (final element in contentsList.elements) _extractWidgetName(element),
    ];

    final count = tabLabels.length < contentWidgets.length
        ? tabLabels.length
        : contentWidgets.length;
    for (var i = 1; i < count; i++) {
      final label = tabLabels[i];
      final widgetName = contentWidgets[i];
      if (label != null && label.isNotEmpty && widgetName != null) {
        tabs.add(_RawTab(label: label, widgetName: widgetName));
      }
    }
  }

  ListLiteral? _resolveListLiteral(Expression? expression) {
    if (expression is ListLiteral) return expression;
    if (expression is SimpleIdentifier) return _localLists[expression.name];
    return null;
  }

  static String? _extractTextLabel(CollectionElement element) {
    if (element is! Expression) return null;
    final ArgumentList? args;
    if (element is InstanceCreationExpression &&
        element.constructorName.type.name.lexeme == 'Text') {
      args = element.argumentList;
    } else if (element is MethodInvocation &&
        element.methodName.name == 'Text') {
      args = element.argumentList;
    } else {
      return null;
    }
    final first = args.arguments.firstOrNull;
    return first is SimpleStringLiteral ? first.value : null;
  }

  static String? _extractWidgetName(CollectionElement element) {
    if (element is InstanceCreationExpression) {
      return element.constructorName.type.name.lexeme;
    }
    if (element is MethodInvocation && element.target == null) {
      return element.methodName.name;
    }
    return null;
  }
}

final class _EntityInfo {
  final String className;
  final String table;
  final String libRelativePath;
  final List<_KeyField> keyFields;
  final Map<String, String> columnsByField;

  const _EntityInfo({
    required this.className,
    required this.table,
    required this.libRelativePath,
    required this.keyFields,
    required this.columnsByField,
  });
}

final class _KeyField {
  final String fieldName;
  final String column;

  const _KeyField({required this.fieldName, required this.column});
}

final class _ListPageInfo {
  final String className;
  final String menuName;
  final String detailPageName;
  final List<String> viewModelNames;

  const _ListPageInfo({
    required this.className,
    required this.menuName,
    required this.detailPageName,
    required this.viewModelNames,
  });
}

final class _ListPageVisitor extends RecursiveAstVisitor<void> {
  String? menuName;
  String? detailPageName;
  final List<String> viewModelNames = [];

  @override
  void visitMethodInvocation(MethodInvocation node) {
    final methodName = node.methodName.name;
    if (methodName == 'get') {
      final typeArg = node.typeArguments?.arguments.firstOrNull;
      if (typeArg is NamedType) {
        final vmName = typeArg.name.lexeme;
        if (vmName.endsWith('ViewModel') && !viewModelNames.contains(vmName)) {
          viewModelNames.add(vmName);
        }
      }
    } else if (methodName == 'navigateToDetail') {
      for (final argument in node.argumentList.arguments) {
        if (argument is! NamedArgument) continue;
        final argName = argument.name.lexeme;
        if (argName == 'parentMenu') {
          final expr = argument.argumentExpression;
          if (expr is PrefixedIdentifier && expr.prefix.name == 'RouterMenu') {
            menuName = expr.identifier.name;
          }
        } else if (argName == 'route') {
          final routeName = _routeClassName(argument.argumentExpression);
          if (routeName != null && routeName.endsWith('DetailRoute')) {
            detailPageName =
                '${routeName.substring(0, routeName.length - 'Route'.length)}Page';
          }
        }
      }
    }
    super.visitMethodInvocation(node);
  }

  static String? _routeClassName(Expression expression) {
    if (expression is InstanceCreationExpression) {
      return expression.constructorName.type.name.lexeme;
    }
    if (expression is MethodInvocation && expression.target == null) {
      return expression.methodName.name;
    }
    return null;
  }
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

final class _RawTab {
  final String label;
  final String widgetName;

  const _RawTab({required this.label, required this.widgetName});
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

  const _SingleParentFallback({
    required this.table,
    required this.parentTable,
    required this.parentColumn,
  });
}

final class _ViewClassInspector extends RecursiveAstVisitor<void> {
  final List<String> getItViewModelNames = [];
  final List<String> fieldViewModelNames = [];
  bool usesTableSection = false;

  @override
  void visitFieldDeclaration(FieldDeclaration node) {
    final type = node.fields.type;
    if (type is NamedType) {
      final typeName = type.name.lexeme;
      if (typeName.endsWith('ViewModel') &&
          !fieldViewModelNames.contains(typeName)) {
        fieldViewModelNames.add(typeName);
      }
    }
    super.visitFieldDeclaration(node);
  }

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (node.constructorName.type.name.lexeme == 'FoxyTableSection') {
      usesTableSection = true;
    }
    super.visitInstanceCreationExpression(node);
  }

  @override
  void visitMethodInvocation(MethodInvocation node) {
    final name = node.methodName.name;
    if (name == 'get') {
      final typeArg = node.typeArguments?.arguments.firstOrNull;
      if (typeArg is NamedType) {
        final vmName = typeArg.name.lexeme;
        if (vmName.endsWith('ViewModel') &&
            !getItViewModelNames.contains(vmName)) {
          getItViewModelNames.add(vmName);
        }
      }
    } else if (name == 'FoxyTableSection') {
      usesTableSection = true;
    }
    super.visitMethodInvocation(node);
  }
}

final class _ViewInfo {
  final List<String> viewModelNames;
  final bool usesTableSection;

  const _ViewInfo({
    required this.viewModelNames,
    required this.usesTableSection,
  });
}

final class _VmInfo {
  final String? entityName;
  final bool isTable;

  const _VmInfo({required this.entityName, required this.isTable});
}
