import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:build/build.dart';
import 'package:foxy_generator/src/catalog/catalog_model.dart';
import 'package:foxy_generator/src/shared/convention.dart';
import 'package:glob/glob.dart';
import 'package:source_gen/source_gen.dart';

Annotation? findAnnotation(AnnotatedNode node, Set<String> names) {
  for (final metadata in node.metadata) {
    if (names.contains(metadata.name.name)) return metadata;
  }
  return null;
}

Expression? namedArgument(ArgumentList? argumentList, String argumentName) {
  if (argumentList == null) return null;
  for (final argument in argumentList.arguments) {
    if (argument is NamedArgument && argument.name.lexeme == argumentName) {
      return argument.argumentExpression;
    }
  }
  return null;
}

String? namedIdentifierArgument(Annotation annotation, String argumentName) {
  final value = namedArgument(annotation.arguments, argumentName);
  return value is SimpleIdentifier ? value.name : null;
}

// With syntax-only parsing, implicit constructors appear as method calls.
String? _constructorName(AstNode? node) {
  if (node is InstanceCreationExpression) {
    return node.constructorName.type.name.lexeme;
  }
  if (node is MethodInvocation && node.target == null) {
    return node.methodName.name;
  }
  return null;
}

void _recordViewModel(MethodInvocation node, Set<String> names) {
  final type = node.typeArguments?.arguments.firstOrNull;
  if (type is NamedType && type.name.lexeme.endsWith('ViewModel')) {
    names.add(type.name.lexeme);
  }
}

/// Reads source syntax within one build step, without resolving Flutter or
/// generated route classes. Only the feature catalog requests filter parsing.
final class CatalogReader {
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

  final BuildStep _buildStep;

  const CatalogReader(this._buildStep);

  Future<List<AssetId>> assets(String pattern) async {
    final found = await _buildStep.findAssets(Glob(pattern)).toList();
    return found..sort((a, b) => a.path.compareTo(b.path));
  }

  Future<CompilationUnit> parseAsset(AssetId asset) async {
    final source = await _buildStep.readAsString(asset);
    return parseString(
      content: source,
      path: asset.path,
      throwIfDiagnostics: false,
    ).unit;
  }

  Future<CatalogSources> read({bool includeFilters = false}) async {
    final defaults = await _readDefaults();
    final entities = await _collectEntities();
    final viewModels = await _collectViewModels(entities);
    final views = <String, CatalogView>{};
    final detailPages = <String, CatalogDetailPage>{};
    final listPages = <CatalogListPage>[];

    final pageAssets = await assets('lib/feature/**/page/**/*.dart');
    for (final asset in pageAssets) {
      final unit = await parseAsset(asset);
      _collectViewsFromUnit(unit, viewModels, views);
      if (asset.path.endsWith('_detail_page.dart')) {
        final page = _pageClass(unit, 'DetailPage');
        if (page == null) continue;
        final name = page.namePart.typeName.lexeme;
        final visitor = _DetailTabVisitor(asset.path, defaults);
        unit.accept(visitor);
        detailPages[name] = CatalogDetailPage(
          path: asset.path,
          className: name,
          keyParamName: _extractDetailKeyParam(page),
          tabs: visitor.tabs,
        );
      } else if (asset.path.endsWith('_list_page.dart')) {
        listPages.add(
          _readListPage(
            unit,
            asset.path,
            entities,
            includeFilters: includeFilters,
            defaults: defaults,
          ),
        );
      }
    }

    for (final page in detailPages.values) {
      for (final (index, tab) in page.tabs.indexed) {
        final view = views[tab.widgetName];
        // A multi-table section can own a model without one primary entity.
        if (view == null ||
            view.viewModels.isEmpty ||
            (view.primaryViewModel == null && !view.usesTableSection)) {
          throw InvalidGenerationSourceError(
            'Cannot resolve FoxyTab.contents[${index + 1}] '
            '(${tab.widgetName}) in ${page.path}. '
            'Pass the sub-view that owns the ViewModel directly, without a wrapper.',
          );
        }
      }
    }

    return CatalogSources(
      entities: entities,
      listPages: listPages,
      detailPages: detailPages,
      views: views,
    );
  }

  Future<Map<String, CatalogEntity>> _collectEntities() async {
    final entities = <String, CatalogEntity>{};
    for (final asset in await assets('lib/**_entity.dart')) {
      final unit = await parseAsset(asset);
      for (final declaration in unit.declarations) {
        if (declaration is! ClassDeclaration) continue;
        final annotation = findAnnotation(declaration, const {
          'FoxyFullEntity',
        });
        if (annotation == null) continue;

        final className = declaration.namePart.typeName.lexeme;
        final explicitTable = _namedStringArgument(annotation, 'table');
        final table = explicitTable ?? tableNameOf(className);
        if (table.isEmpty) continue;

        final keyFields = <CatalogKeyField>[];
        final columnsByField = <String, String>{};
        final signedColumns = <String>{};
        final body = declaration.body;
        if (body is BlockClassBody) {
          for (final member in body.members) {
            if (member is! FieldDeclaration || member.isStatic) continue;
            final fieldAnnotation = findAnnotation(member, const {
              'FoxyFullField',
            });
            if (fieldAnnotation == null) continue;
            final physicalColumn = _firstPositionalString(fieldAnnotation);
            if (physicalColumn == null || physicalColumn.isEmpty) continue;
            final meaning = findAnnotation(member, const {
              'FoxyFieldMeaning.reference',
              'FoxyFieldMeaning',
            });
            final negative = namedArgument(
              meaning?.arguments,
              'negativeMeaning',
            );
            if (negative != null && negative is! NullLiteral) {
              signedColumns.add(physicalColumn);
            }
            final isKey = _namedBoolArgument(fieldAnnotation, 'key') ?? false;
            for (final variable in member.fields.variables) {
              final fieldName = variable.name.lexeme;
              columnsByField[fieldName] = physicalColumn;
              if (isKey) {
                keyFields.add(
                  CatalogKeyField(fieldName: fieldName, column: physicalColumn),
                );
              }
            }
          }
        }

        final libRelativePath = asset.path.startsWith('lib/')
            ? asset.path.substring(4)
            : asset.path;
        entities[className] = CatalogEntity(
          className: className,
          table: table,
          libRelativePath: libRelativePath,
          keyFields: keyFields,
          columnsByField: columnsByField,
          signedColumns: signedColumns,
        );
      }
    }
    return entities;
  }

  Future<Map<String, CatalogViewModel>> _collectViewModels(
    Map<String, CatalogEntity> entities,
  ) async {
    final viewModels = <String, CatalogViewModel>{};
    for (final asset in await assets('lib/**_view_model.dart')) {
      final unit = await parseAsset(asset);
      for (final declaration in unit.declarations) {
        if (declaration is! ClassDeclaration) continue;
        final className = declaration.namePart.typeName.lexeme;
        final annotation = findAnnotation(declaration, _viewModelAnnotations);
        final explicitEntity = annotation == null
            ? null
            : namedIdentifierArgument(annotation, 'entity');
        final entityName = explicitEntity ?? _entityNameFromVm(className);
        final annotationName = annotation?.name.name;
        final isTable =
            (annotationName != null &&
                _listViewModelAnnotations.contains(annotationName)) ||
            className.endsWith('ListViewModel');
        viewModels[className] = CatalogViewModel(
          entity: entities[entityName],
          isTable: isTable,
        );
      }
    }
    return viewModels;
  }

  void _collectViewsFromUnit(
    CompilationUnit unit,
    Map<String, CatalogViewModel> viewModels,
    Map<String, CatalogView> out,
  ) {
    final widgetNames = <String>{};
    final inspectors = <String, _ViewClassInspector>{};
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

      declaration.accept(
        inspectors.putIfAbsent(ownerWidget, _ViewClassInspector.new),
      );
    }

    for (final widgetName in widgetNames) {
      final inspector = inspectors[widgetName]!;
      // A sub-view's own GetIt models take priority over inherited fields.
      final ordered = {
        ...inspector.getItViewModelNames,
        ...inspector.fieldViewModelNames,
      };
      out[widgetName] = CatalogView(
        viewModels: [for (final name in ordered) ?viewModels[name]],
        usesTableSection: inspector.usesTableSection,
      );
    }
  }

  // Keep the catalog syntax-only. Reading this asset through BuildStep also
  // invalidates cached tab and filter labels when the base language changes.
  Future<Map<String, String>> _readDefaults() async {
    final asset = AssetId('foxy_core', 'lib/foxy_defaults.g.dart');
    if (!await _buildStep.canRead(asset)) return {};
    final unit = await parseAsset(asset);
    final defaults = <String, String>{};
    for (final type in unit.declarations.whereType<ClassDeclaration>()) {
      if (type.namePart.typeName.lexeme != 'FoxyDefaults') continue;
      for (final field in type.body.members.whereType<FieldDeclaration>()) {
        for (final variable in field.fields.variables) {
          final value = variable.initializer;
          if (value is SimpleStringLiteral) {
            defaults[variable.name.lexeme] = value.value;
          }
        }
      }
    }
    return defaults;
  }

  static String? _entityNameFromVm(String className) {
    // Handwritten global lists share the entity of the regular list.
    final base = stripSuffix(className, 'GlobalListViewModel');
    return base == className
        ? entityClassNameOfViewModel(className)
        : '${base}Entity';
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

  static String? _firstPositionalString(Annotation annotation) {
    final args = annotation.arguments?.arguments;
    if (args == null || args.isEmpty) return null;
    final first = args.first;
    return first is SimpleStringLiteral ? first.value : null;
  }

  static bool? _namedBoolArgument(Annotation annotation, String argumentName) {
    final value = namedArgument(annotation.arguments, argumentName);
    return value is BooleanLiteral ? value.value : null;
  }

  static String? _namedStringArgument(
    Annotation annotation,
    String argumentName,
  ) {
    final value = namedArgument(annotation.arguments, argumentName);
    return value is SimpleStringLiteral ? value.value : null;
  }

  static ClassDeclaration? _pageClass(CompilationUnit unit, String suffix) {
    for (final declaration in unit.declarations.whereType<ClassDeclaration>()) {
      if (declaration.namePart.typeName.lexeme.endsWith(suffix)) {
        return declaration;
      }
    }
    return null;
  }

  static CatalogListPage _readListPage(
    CompilationUnit unit,
    String path,
    Map<String, CatalogEntity> entities, {
    required bool includeFilters,
    required Map<String, String> defaults,
  }) {
    Never invalid(String message) =>
        throw InvalidGenerationSourceError('$message in $path.');

    final page = _pageClass(unit, 'ListPage');
    if (page == null) invalid('Expected an XxxListPage class');
    final name = page.namePart.typeName.lexeme;
    final modules = [
      for (final declaration
          in unit.declarations.whereType<TopLevelVariableDeclaration>())
        if (declaration.variables.isConst)
          for (final variable in declaration.variables.variables)
            if (_constructorName(variable.initializer) == 'FoxyListModule')
              variable.initializer,
    ];
    final args = switch (modules) {
      [MethodInvocation(:final argumentList)] ||
      [InstanceCreationExpression(:final argumentList)] => argumentList,
      _ => invalid(
        'Declare exactly one top-level const FoxyListModule for $name',
      ),
    };
    final menu = namedArgument(args, 'menu');
    if (menu is! PrefixedIdentifier || menu.prefix.name != 'RouterMenu') {
      invalid('Use RouterMenu.<name> for FoxyListModule.menu');
    }
    final type = namedArgument(args, 'entity');
    if (type is! SimpleIdentifier) {
      invalid('Use an entity class for FoxyListModule.entity');
    }
    final entity = entities[type.name];
    if (entity == null) {
      invalid('Cannot resolve ${type.name} for $name. Declare @FoxyFullEntity');
    }

    final filters = <String>[];
    if (includeFilters) {
      final labels = namedArgument(args, 'filters');
      if (labels is! RecordLiteral) {
        invalid('Use a named record literal for FoxyListModule.filters');
      }
      for (final field in labels.fields) {
        final value = field.fieldExpression;
        final label = value is StringLiteral
            ? value.stringValue
            : value is PrefixedIdentifier &&
                  value.prefix.name == 'FoxyDefaults' &&
                  value.identifier.name.startsWith('filters')
            ? defaults[value.identifier.name]
            : null;
        if (field is! RecordLiteralNamedField ||
            label == null ||
            label.trim().isEmpty) {
          invalid(
            'Use named, non-empty string literals in FoxyListModule.filters',
          );
        }
        filters.add(label);
      }
    }
    return CatalogListPage(
      className: name,
      menuName: menu.identifier.name,
      detailPageName: '${stripSuffix(name, 'ListPage')}DetailPage',
      primaryEntity: entity,
      filters: filters,
    );
  }
}

final class _DetailTabVisitor extends RecursiveAstVisitor<void> {
  final String path;
  final List<CatalogTab> tabs = [];

  final Map<String, ListLiteral> _localLists = {};

  final Map<String, String> defaults;
  _DetailTabVisitor(this.path, this.defaults);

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

  String? _extractTextLabel(CollectionElement element) {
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
    final source = first?.toSource();
    if (source != null && source.startsWith('context.t.tabs.')) {
      final key = source.substring('context.t.tabs.'.length);
      if (key.isEmpty) return null;
      return defaults['tabs${key[0].toUpperCase()}${key.substring(1)}'];
    }
    return first is SimpleStringLiteral ? first.value : null;
  }

  void _inspectInvocation(String name, ArgumentList argumentList) {
    if (name != 'FoxyTab' || tabs.isNotEmpty) return;

    final labels = _resolveListLiteral(namedArgument(argumentList, 'tabs'));
    final contents = _resolveListLiteral(
      namedArgument(argumentList, 'contents'),
    );
    if (labels == null || contents == null) {
      throw InvalidGenerationSourceError(
        'Declare FoxyTab tabs and contents as list literals in $path.',
      );
    }
    if (labels.elements.length != contents.elements.length) {
      throw InvalidGenerationSourceError(
        'FoxyTab tabs and contents must have the same length in $path.',
      );
    }

    // The first tab is the primary record.
    for (var i = 1; i < labels.elements.length; i++) {
      final label = _extractTextLabel(labels.elements[i]);
      if (label == null || label.trim().isEmpty) {
        throw InvalidGenerationSourceError(
          'Use Text with a non-empty string literal for FoxyTab.tabs[$i] in $path.',
        );
      }
      final widgetName = _constructorName(contents.elements[i]);
      if (widgetName == null) {
        throw InvalidGenerationSourceError(
          'Use a sub-view constructor for FoxyTab.contents[$i] in $path.',
        );
      }
      tabs.add(CatalogTab(label: label, widgetName: widgetName));
    }
  }

  ListLiteral? _resolveListLiteral(Expression? expression) {
    if (expression is ListLiteral) return expression;
    if (expression is SimpleIdentifier) return _localLists[expression.name];
    return null;
  }
}

final class _ViewClassInspector extends RecursiveAstVisitor<void> {
  final getItViewModelNames = <String>{};
  final fieldViewModelNames = <String>{};
  bool usesTableSection = false;

  @override
  void visitFieldDeclaration(FieldDeclaration node) {
    final type = node.fields.type;
    if (type is NamedType && type.name.lexeme.endsWith('ViewModel')) {
      fieldViewModelNames.add(type.name.lexeme);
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
      _recordViewModel(node, getItViewModelNames);
    } else if (name == 'FoxyTableSection') {
      usesTableSection = true;
    }
    super.visitMethodInvocation(node);
  }
}
