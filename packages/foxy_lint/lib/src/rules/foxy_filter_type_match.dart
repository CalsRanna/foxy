import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/dart/constant/value.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// A `@FoxyFilter` must target a column whose Dart type matches the
/// annotation's named constructor: `text` → `String`, `integer` → `int`,
/// `decimal` → `double`, `boolean` → `bool`.
///
/// The generator derives the filter class field type from the annotation, so
/// `@FoxyFilter.text('id')` on an `int id` column silently produces a LIKE
/// search over a numeric column. This rule catches that mismatch at the
/// annotation instead of at runtime.
///
/// Columns that cannot be resolved (joined tables and aliases such as
/// `it.name`) are skipped: the repository's handwritten query owns their
/// semantics.
class FoxyFilterTypeMatch extends AnalysisRule {
  static const LintCode code = LintCode(
    'foxy_filter_type_match',
    "@FoxyFilter.{0}('{1}') must target a column of type {2}, but '{3}' is "
        '{4}.',
    correctionMessage:
        'Use the FoxyFilter named constructor that matches the column type: '
        'text for String, integer for int, decimal for double, boolean for '
        'bool.',
    severity: DiagnosticSeverity.WARNING,
  );

  FoxyFilterTypeMatch()
    : super(
        name: 'foxy_filter_type_match',
        description:
            'The @FoxyFilter constructor must match the column Dart type.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    registry.addClassDeclaration(this, _Visitor(this, context));
  }
}

enum _FilterKind {
  boolean('bool'),
  decimal('double'),
  integer('int'),
  text('String');

  final String expectedType;

  const _FilterKind(this.expectedType);
}

class _Visitor extends SimpleAstVisitor<void> {
  /// `FoxyFilterType` declaration order: boolean, decimal, integer, text.
  static const _kinds = [
    _FilterKind.boolean,
    _FilterKind.decimal,
    _FilterKind.integer,
    _FilterKind.text,
  ];

  final FoxyFilterTypeMatch rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitClassDeclaration(ClassDeclaration node) {
    final path = currentFilePath(context);
    if (isGeneratedFile(path) || !isRepositoryFile(path)) return;

    final classElement = node.declaredFragment?.element;
    if (classElement == null) return;

    DartObject? repositoryValue;
    final filters = <(Annotation, DartObject)>[];
    for (final annotation in node.metadata) {
      final value = annotation.elementAnnotation?.computeConstantValue();
      switch (value?.type?.element?.name) {
        case 'FoxyRepository':
          repositoryValue = value;
        case 'FoxyFilter':
          if (value != null) filters.add((annotation, value));
      }
    }
    if (filters.isEmpty) return;

    final entity = _resolveEntity(classElement, repositoryValue);
    if (entity == null) return;
    final columnTypes = _columnTypes(entity);

    for (final (annotation, value) in filters) {
      final type = value.getField('type')?.getField('index')?.toIntValue();
      final name = value.getField('name')?.toStringValue();
      if (type == null || type < 0 || type >= _kinds.length) continue;
      if (name == null) continue;
      final kind = _kinds[type];
      final declaredColumn = value.getField('column')?.toStringValue();
      final column = declaredColumn ?? name;
      // Mirror the generator: the field name only infers a column when the
      // annotation omits `column:`. An explicit joined/alias column that we
      // cannot resolve is left to the handwritten query.
      final actual = declaredColumn == null
          ? columnTypes[name]
          : columnTypes[declaredColumn];
      if (actual == null) continue;
      if (_matches(kind, actual)) continue;
      rule.reportAtNode(
        annotation,
        arguments: [
          kind.name,
          name,
          kind.expectedType,
          column,
          actual.getDisplayString(),
        ],
      );
    }
  }

  Map<String, DartType> _columnTypes(ClassElement entity) {
    final types = <String, DartType>{};
    for (final field in entity.fields) {
      if (field.isStatic || !field.isOriginDeclaration) continue;
      final name = field.name;
      if (name == null) continue;
      types[name] = field.type;
      final column = _columnOf(field);
      if (column != null) types[column] = field.type;
    }
    return types;
  }

  ClassElement? _resolveEntity(
    ClassElement repository,
    DartObject? repositoryValue,
  ) {
    final explicit = repositoryValue?.getField('entity')?.toTypeValue();
    if (explicit != null) {
      final element = explicit.element;
      return element is ClassElement ? element : null;
    }
    final repositoryName = repository.name;
    if (repositoryName == null || !repositoryName.endsWith('Repository')) {
      return null;
    }
    final entityName =
        '${repositoryName.substring(0, repositoryName.length - 'Repository'.length)}Entity';
    final library = context.libraryElement;
    if (library == null) return null;
    final local = _classNamed(library.classes, entityName);
    if (local != null) return local;
    for (final imported in library.firstFragment.importedLibraries) {
      final match = _classNamed(imported.classes, entityName);
      if (match != null) return match;
    }
    return null;
  }

  static ClassElement? _classNamed(List<ClassElement> classes, String name) {
    for (final element in classes) {
      if (element.name == name) return element;
    }
    return null;
  }

  static String? _columnOf(FieldElement field) {
    for (final annotation in field.metadata.annotations) {
      final value = annotation.computeConstantValue();
      if (value?.type?.element?.name != 'FoxyFullField') continue;
      return value?.getField('name')?.toStringValue();
    }
    return null;
  }

  static bool _matches(_FilterKind kind, DartType actual) => switch (kind) {
    _FilterKind.text => actual.isDartCoreString,
    _FilterKind.integer => actual.isDartCoreInt,
    _FilterKind.decimal => actual.isDartCoreDouble,
    _FilterKind.boolean => actual.isDartCoreBool,
  };
}
