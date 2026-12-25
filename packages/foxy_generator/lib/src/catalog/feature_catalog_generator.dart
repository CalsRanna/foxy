import 'dart:async';

import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:build/build.dart';
import 'package:foxy_generator/src/catalog/catalog_model.dart';
import 'package:foxy_generator/src/catalog/catalog_reader.dart';
import 'package:foxy_generator/src/shared/dart_literal.dart';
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

  const FoxyFeatureCatalogGenerator();

  @override
  FutureOr<String?> generate(LibraryReader library, BuildStep buildStep) async {
    if (!_catalogInputPaths.contains(buildStep.inputId.path)) return null;

    final reader = CatalogReader(buildStep);
    final sources = await reader.read(readFilters: _readFilters);
    final editableLocaleTables = await _collectEditableLocaleTables(
      reader,
      sources.entities,
    );

    final modules = <String, _CatalogModule>{};
    for (final listPage in sources.listPages) {
      final primaryTable = listPage.primaryEntity?.table;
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
      final rawTabs =
          sources.detailPages[listPage.detailPageName]?.tabs ?? const [];
      final tabs = [
        for (final tab in rawTabs)
          _resolveTab(tab, sources.views[tab.widgetName], editableLocaleTables),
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

  Future<Set<String>> _collectEditableLocaleTables(
    CatalogReader reader,
    Map<String, CatalogEntity> entities,
  ) async {
    final localeTables = <String>{};
    for (final asset in await reader.assets(const [_localeDelegatesGlob])) {
      final unit = await reader.parseAsset(asset);
      final inspector = _LocaleEntityReferenceInspector(entities);
      unit.accept(inspector);
      localeTables.addAll(inspector.localeTables);
    }
    return localeTables;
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
      final expression = namedArgument(layout, 'filters');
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
        final value = namedArgument(args, 'placeholder');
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

  _CatalogTab _resolveTab(
    CatalogTab tab,
    CatalogView? view,
    Set<String> editableLocaleTables,
  ) {
    final model = view?.primaryViewModel;
    final table = model?.entity?.table;
    return _CatalogTab(
      label: tab.label,
      table: table,
      localeTable: _localeTableFor(table, editableLocaleTables),
      isTable: (model?.isTable ?? false) || (view?.usesTableSection ?? false),
    );
  }

  static String? _localeTableFor(
    String? table,
    Set<String> editableLocaleTables,
  ) {
    if (table == null || table.isEmpty || table.contains('.')) return null;
    final candidate = '${table}_locale';
    return editableLocaleTables.contains(candidate) ? candidate : null;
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

final class _LocaleEntityReferenceInspector extends RecursiveAstVisitor<void> {
  final Map<String, CatalogEntity> entities;

  final Set<String> localeTables = {};

  _LocaleEntityReferenceInspector(this.entities);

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
    final table = entities[className]?.table;
    if (table != null && table.endsWith('_locale')) {
      localeTables.add(table);
    }
  }
}
