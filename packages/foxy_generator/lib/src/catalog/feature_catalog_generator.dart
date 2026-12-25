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

/// Aggregates data-module metadata across entities, ViewModels, and pages into
/// `FoxyFeatureCatalog` for the agent feature discovery tool.
///
/// The builder uses syntax-only AST parsing (`parseString`) so it stays
/// decoupled from `router.gr.dart` and Flutter SDK resolution during clean
/// builds.
final class FoxyFeatureCatalogGenerator implements Generator {
  static const _catalogInputPaths = {
    'lib/router/foxy_feature_catalog.dart',
    'lib/app/catalog/foxy_feature_catalog.dart',
  };

  static const _localeDelegatesGlob = 'lib/**/*_locale_picker_delegates.dart';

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

  const FoxyFeatureCatalogGenerator();

  @override
  FutureOr<String?> generate(LibraryReader library, BuildStep buildStep) async {
    if (!_catalogInputPaths.contains(buildStep.inputId.path)) return null;

    final entityTables = await _collectEntityTables(buildStep);
    final editableLocaleTables = await _collectEditableLocaleTables(
      buildStep,
      entityTables,
    );
    final viewModels = await _collectViewModels(buildStep);
    final pages = await _collectPages(buildStep);

    final modules = <String, _CatalogModule>{};
    for (final listPage in pages.listPages) {
      final primaryTable = _resolvePrimaryTable(
        listPage,
        viewModels,
        entityTables,
      );
      if (primaryTable == null || primaryTable.isEmpty) {
        throw InvalidGenerationSourceError(
          'Cannot resolve primary table for ${listPage.className} '
          '(menu: ${listPage.menuName}).',
          todo:
              'Fix: ensure its ViewModel or Entity follows Foxy naming '
              'conventions with @FoxyFullEntity.',
        );
      }
      if (modules.containsKey(listPage.menuName)) {
        throw InvalidGenerationSourceError(
          'Duplicate RouterMenu.${listPage.menuName} declared in '
          '${listPage.className}.',
          todo: 'Fix: map each RouterMenu value to a single ListPage.',
        );
      }
      final rawTabs = pages.detailTabs[listPage.detailPageName] ?? const [];
      final tabs = [
        for (final rawTab in rawTabs)
          _resolveTab(
            rawTab,
            pages.views,
            viewModels,
            entityTables,
            editableLocaleTables,
          ),
      ];
      modules[listPage.menuName] = _CatalogModule(
        primaryTable: primaryTable,
        localeTable: _localeTableFor(primaryTable, editableLocaleTables),
        filters: listPage.filters,
        tabs: tabs,
      );
    }

    if (modules.isEmpty) return null;
    return _emit(modules);
  }

  void _collectDetailTabsFromUnit(
    CompilationUnit unit,
    Map<String, List<_RawTab>> detailTabs,
  ) {
    String? detailClassName;
    for (final declaration in unit.declarations) {
      if (declaration is! ClassDeclaration) continue;
      final name = declaration.namePart.typeName.lexeme;
      if (name.endsWith('DetailPage')) {
        detailClassName = name;
        break;
      }
    }
    if (detailClassName == null) return;

    final visitor = _DetailTabVisitor();
    unit.accept(visitor);
    if (visitor.tabs.isNotEmpty) {
      detailTabs[detailClassName] = visitor.tabs;
    }
  }

  Future<Set<String>> _collectEditableLocaleTables(
    BuildStep buildStep,
    Map<String, String> entityTables,
  ) async {
    final localeTables = <String>{};
    await for (final asset in buildStep.findAssets(
      Glob(_localeDelegatesGlob),
    )) {
      final unit = await _parseAsset(buildStep, asset);
      final inspector = _LocaleEntityReferenceInspector(entityTables);
      unit.accept(inspector);
      localeTables.addAll(inspector.localeTables);
    }
    return localeTables;
  }

  Future<Map<String, String>> _collectEntityTables(BuildStep buildStep) async {
    final tables = <String, String>{};
    await for (final asset in buildStep.findAssets(
      Glob('lib/**_entity.dart'),
    )) {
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
        if (table.isNotEmpty) {
          tables[className] = table;
        }
      }
    }
    return tables;
  }

  _ListPageInfo? _collectListPageFromUnit(CompilationUnit unit, String path) {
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
      filters: _readFilters(visitor.layouts, listClassName, path),
    );
  }

  Future<_CollectedPages> _collectPages(BuildStep buildStep) async {
    final views = <String, _ViewInfo>{};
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
        _collectDetailTabsFromUnit(unit, detailTabs);
      }
      if (asset.path.endsWith('_list_page.dart')) {
        final listPage = _collectListPageFromUnit(unit, asset.path);
        if (listPage != null) {
          listPages.add(listPage);
        }
      }
    }

    return _CollectedPages(
      views: views,
      detailTabs: detailTabs,
      listPages: listPages,
    );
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
      // Prefer ViewModels fetched via GetIt (owned by the sub-view) over fields
      // passed down from the parent detail page.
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

  String _emit(Map<String, _CatalogModule> modules) {
    final buffer = StringBuffer()
      ..writeln('abstract final class FoxyFeatureCatalog {')
      ..writeln('  static const modules = <String, FoxyFeatureModule>{');

    final menuNames = modules.keys.toList()..sort();
    for (final menu in menuNames) {
      final module = modules[menu]!;
      buffer
        ..writeln('    ${dartStringLiteral(menu)}: FoxyFeatureModule(')
        ..writeln(
          '      primaryTable: ${dartStringLiteral(module.primaryTable)},',
        );
      if (module.localeTable != null) {
        buffer.writeln(
          '      localeTable: ${dartStringLiteral(module.localeTable!)},',
        );
      }
      if (module.filters.isNotEmpty) {
        final filters = module.filters.map(dartStringLiteral).join(', ');
        buffer.writeln('      filters: [$filters],');
      }
      if (module.tabs.isNotEmpty) {
        buffer.writeln('      tabs: [');
        for (final tab in module.tabs) {
          final kind = tab.isTable
              ? 'FoxyFeatureTabKind.table'
              : 'FoxyFeatureTabKind.form';
          final tablePart = tab.table == null
              ? ''
              : 'table: ${dartStringLiteral(tab.table!)}, ';
          final localePart = tab.localeTable == null
              ? ''
              : 'localeTable: ${dartStringLiteral(tab.localeTable!)}, ';
          buffer.writeln(
            '        FoxyFeatureTab('
            'label: ${dartStringLiteral(tab.label)}, '
            '$tablePart'
            '$localePart'
            'kind: $kind),',
          );
        }
        buffer.writeln('      ],');
      }
      buffer.writeln('    ),');
    }

    buffer
      ..writeln('  };')
      ..writeln('}');
    return buffer.toString();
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

  List<String> _readFilters(
    List<ArgumentList> layouts,
    String pageName,
    String path,
  ) {
    Never invalid(AstNode node, String fix) =>
        throw InvalidGenerationSourceError(
          'Cannot extract filters for $pageName in $path: ${node.toSource()}. '
          'Fix: $fix',
        );

    final filters = <String>[];
    for (final layout in layouts) {
      final expression = _namedArgument(layout, 'filters');
      if (expression == null) continue;
      final list = _resolveFilterList(expression);
      if (list == null) {
        invalid(
          expression,
          'Pass a list literal to FoxyListPageLayout.filters '
          'directly or use a method on the same class with '
          '=> [...] or a single return [...]; statement.',
        );
      }
      for (final element in list.elements) {
        // parseString represents implicit constructors as method calls.
        const inputs = {'FoxyStringInput', 'FoxyIntFilterInput'};
        final args = switch (element) {
          InstanceCreationExpression()
              when inputs.contains(element.constructorName.type.name.lexeme) =>
            element.argumentList,
          MethodInvocation() when inputs.contains(element.methodName.name) =>
            element.argumentList,
          _ => invalid(
            element,
            'Use FoxyStringInput or FoxyIntFilterInput '
            'directly in FoxyListPageLayout.filters.',
          ),
        };
        final value = _namedArgument(args, 'placeholder');
        final label = value is StringLiteral ? value.stringValue : null;
        if (label == null || label.trim().isEmpty) {
          invalid(
            element,
            'Give each input in FoxyListPageLayout.filters '
            'a non-empty string literal placeholder.',
          );
        }
        filters.add(label);
      }
    }
    return filters;
  }

  // Keep the supported filter expressions in sync with foxy_lint's ListPageCollector.
  ListLiteral? _resolveFilterList(Expression expr) {
    if (expr is ListLiteral) return expr;
    if (expr is! MethodInvocation || expr.target != null) return null;
    final owner = expr.thisOrAncestorOfType<ClassDeclaration>();
    final method = owner?.body.members
        .whereType<MethodDeclaration>()
        .where((m) => m.name.lexeme == expr.methodName.name)
        .firstOrNull;
    final value = switch (method?.body) {
      ExpressionFunctionBody(:final expression) => expression,
      BlockFunctionBody(
        block: Block(statements: [ReturnStatement(:final expression)]),
      ) =>
        expression,
      _ => null,
    };
    return value is ListLiteral ? value : null;
  }

  String? _resolvePrimaryTable(
    _ListPageInfo listPage,
    Map<String, _VmInfo> viewModels,
    Map<String, String> entityTables,
  ) {
    for (final vmName in listPage.viewModelNames) {
      final entityName = viewModels[vmName]?.entityName;
      if (entityName != null && entityTables.containsKey(entityName)) {
        return entityTables[entityName];
      }
    }
    final base = stripSuffix(listPage.className, 'ListPage');
    if (base != listPage.className && base.isNotEmpty) {
      return entityTables['${base}Entity'];
    }
    return null;
  }

  _CatalogTab _resolveTab(
    _RawTab rawTab,
    Map<String, _ViewInfo> views,
    Map<String, _VmInfo> viewModels,
    Map<String, String> entityTables,
    Set<String> editableLocaleTables,
  ) {
    final view = views[rawTab.widgetName];
    if (view != null) {
      for (final vmName in view.viewModelNames) {
        final vm = viewModels[vmName];
        final entityName = vm?.entityName;
        if (entityName != null && entityTables.containsKey(entityName)) {
          final table = entityTables[entityName];
          return _CatalogTab(
            label: rawTab.label,
            table: table,
            localeTable: _localeTableFor(table, editableLocaleTables),
            isTable: vm!.isTable || view.usesTableSection,
          );
        }
      }
    }
    return _CatalogTab(
      label: rawTab.label,
      table: null,
      localeTable: null,
      isTable: view?.usesTableSection ?? false,
    );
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

  static Annotation? _findAnnotation(
    ClassDeclaration declaration,
    Set<String> names,
  ) {
    for (final metadata in declaration.metadata) {
      if (names.contains(metadata.name.name)) return metadata;
    }
    return null;
  }

  static String? _localeTableFor(
    String? table,
    Set<String> editableLocaleTables,
  ) {
    if (table == null || table.isEmpty || table.contains('.')) return null;
    final candidate = '${table}_locale';
    return editableLocaleTables.contains(candidate) ? candidate : null;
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
}

final class _CatalogModule {
  final String primaryTable;

  final String? localeTable;

  final List<String> filters;

  final List<_CatalogTab> tabs;

  const _CatalogModule({
    required this.primaryTable,
    required this.localeTable,
    required this.filters,
    required this.tabs,
  });
}

final class _CatalogTab {
  final String label;

  final String? table;

  final String? localeTable;

  final bool isTable;

  const _CatalogTab({
    required this.label,
    required this.table,
    required this.localeTable,
    required this.isTable,
  });
}

final class _CollectedPages {
  final Map<String, _ViewInfo> views;

  final Map<String, List<_RawTab>> detailTabs;

  final List<_ListPageInfo> listPages;

  const _CollectedPages({
    required this.views,
    required this.detailTabs,
    required this.listPages,
  });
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

    // Skip index 0 (the primary record tab); only sub-tabs become child entries.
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

final class _ListPageInfo {
  final String className;

  final String menuName;

  final String detailPageName;

  final List<String> viewModelNames;

  final List<String> filters;

  const _ListPageInfo({
    required this.className,
    required this.menuName,
    required this.detailPageName,
    required this.viewModelNames,
    required this.filters,
  });
}

final class _ListPageVisitor extends RecursiveAstVisitor<void> {
  String? menuName;

  String? detailPageName;

  final List<String> viewModelNames = [];

  final layouts = <ArgumentList>[];

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (node.constructorName.type.name.lexeme == 'FoxyListPageLayout') {
      layouts.add(node.argumentList);
    }
    super.visitInstanceCreationExpression(node);
  }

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
    } else if (methodName == 'FoxyListPageLayout') {
      layouts.add(node.argumentList);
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

final class _LocaleEntityReferenceInspector extends RecursiveAstVisitor<void> {
  final Map<String, String> entityTables;

  final Set<String> localeTables = {};

  _LocaleEntityReferenceInspector(this.entityTables);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    _record(node.constructorName.type.name.lexeme);
    super.visitInstanceCreationExpression(node);
  }

  @override
  void visitMethodInvocation(MethodInvocation node) {
    if (node.target == null) {
      _record(node.methodName.name);
    }
    super.visitMethodInvocation(node);
  }

  @override
  void visitNamedType(NamedType node) {
    _record(node.name.lexeme);
    super.visitNamedType(node);
  }

  void _record(String className) {
    final table = entityTables[className];
    if (table != null && table.endsWith('_locale')) {
      localeTables.add(table);
    }
  }
}

final class _RawTab {
  final String label;

  final String widgetName;

  const _RawTab({required this.label, required this.widgetName});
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
