import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Enforces placeholder formatting conventions from `CONVENTIONS.md`:
/// - List-page filter inputs use `ChineseLabel(column)` with full-width
///   parentheses (`\uFF08...\uFF09`) and ASCII column names inside.
/// - Detail and sub-table form inputs use non-empty English column names
///   without Chinese characters.
class StandardInputPlaceholder extends AnalysisRule {
  static const LintCode code = LintCode(
    'standard_input_placeholder',
    'Input placeholder does not follow the project format convention.',
    correctionMessage:
        'Use "ChineseLabel\uFF08column\uFF09" in list-page filters and '
        'English column names in detail/sub-table forms.',
    severity: DiagnosticSeverity.WARNING,
  );

  StandardInputPlaceholder()
    : super(
        name: 'standard_input_placeholder',
        description:
            'Enforces Chinese(column) placeholders in list-page filters and '
            'English column-name placeholders in detail/sub-table forms.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    registry.addCompilationUnit(this, _UnitVisitor(this, context));
  }
}

class _ListPageCollector extends RecursiveAstVisitor<void> {
  final listPageLayouts = <InstanceCreationExpression>[];
  final methodsByName = <String, MethodDeclaration>{};

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (node.constructorName.type.name.lexeme == 'FoxyListPageLayout') {
      listPageLayouts.add(node);
    }
    super.visitInstanceCreationExpression(node);
  }

  @override
  void visitMethodDeclaration(MethodDeclaration node) {
    methodsByName[node.name.lexeme] = node;
    super.visitMethodDeclaration(node);
  }
}

class _UnitVisitor extends SimpleAstVisitor<void> {
  static final _chinesePattern = RegExp(r'[\u4e00-\u9fff]');
  static final _listFilterPattern = RegExp(
    r'^[^\s()\uFF08\uFF09]+(?: [^\s()\uFF08\uFF09]+)*\uFF08[A-Za-z0-9_ /.]+\uFF09$',
  );

  final StandardInputPlaceholder rule;

  final RuleContext context;

  _UnitVisitor(this.rule, this.context);

  @override
  void visitCompilationUnit(CompilationUnit node) {
    final path = currentFilePath(context);
    if (isListPageFile(path)) {
      _checkListPage(node);
      return;
    }
    if (isPageViewFile(path)) {
      _checkViewPage(node);
    }
  }

  void _checkListPage(CompilationUnit node) {
    final collector = _ListPageCollector();
    node.accept(collector);

    for (final layout in collector.listPageLayouts) {
      final filtersArg = _namedArg(layout.argumentList, 'filters');
      if (filtersArg == null) continue;
      final filterList = _resolveFilterList(
        filtersArg.argumentExpression,
        collector.methodsByName,
      );
      if (filterList == null) continue;
      for (final element in filterList.elements) {
        if (element is! InstanceCreationExpression) continue;
        final typeName = element.constructorName.type.name.lexeme;
        if (typeName != 'FoxyStringInput' &&
            typeName != 'FoxyIntFilterInput' &&
            typeName != 'ShadInput') {
          continue;
        }
        final placeholderArg = _namedArg(element.argumentList, 'placeholder');
        if (placeholderArg == null) {
          rule.reportAtNode(element.constructorName);
          continue;
        }
        final literal = _extractStringLiteral(
          placeholderArg.argumentExpression,
        );
        if (literal == null) continue;
        final value = literal.stringValue;
        if (value == null) continue;
        if (!_listFilterPattern.hasMatch(value)) {
          rule.reportAtNode(placeholderArg);
        }
      }
    }
  }

  void _checkViewPage(CompilationUnit node) {
    final collector = _ViewCollector();
    node.accept(collector);
    if (!collector.hasFormHost) return;

    for (final input in collector.formInputs) {
      final placeholderArg = _namedArg(input.argumentList, 'placeholder');
      if (placeholderArg == null) continue;
      final expr = placeholderArg.argumentExpression;
      if (expr is StringInterpolation) {
        final hasChinese = expr.elements.any(
          (element) =>
              element is InterpolationString &&
              _chinesePattern.hasMatch(element.value),
        );
        if (hasChinese) {
          rule.reportAtNode(placeholderArg);
        }
        continue;
      }
      if (expr is! StringLiteral) continue;
      final value = expr.stringValue ?? '';
      if (value.trim().isEmpty || _chinesePattern.hasMatch(value)) {
        rule.reportAtNode(placeholderArg);
      }
    }
  }

  static StringLiteral? _extractStringLiteral(Expression expr) {
    if (expr is StringLiteral) return expr;
    if (expr is InstanceCreationExpression &&
        expr.constructorName.type.name.lexeme == 'Text' &&
        expr.argumentList.arguments.isNotEmpty) {
      final first = expr.argumentList.arguments.first;
      if (first is StringLiteral) return first;
    }
    return null;
  }

  static NamedArgument? _namedArg(ArgumentList args, String name) {
    for (final arg in args.arguments) {
      if (arg is NamedArgument && arg.name.lexeme == name) return arg;
    }
    return null;
  }

  static ListLiteral? _resolveFilterList(
    Expression expr,
    Map<String, MethodDeclaration> methodsByName,
  ) {
    if (expr is ListLiteral) return expr;
    if (expr is MethodInvocation && expr.target == null) {
      final method = methodsByName[expr.methodName.name];
      if (method == null) return null;
      final body = method.body;
      if (body is ExpressionFunctionBody) {
        final returned = body.expression;
        return returned is ListLiteral ? returned : null;
      }
      if (body is BlockFunctionBody) {
        for (final statement in body.block.statements) {
          if (statement is ReturnStatement &&
              statement.expression is ListLiteral) {
            return statement.expression as ListLiteral;
          }
        }
      }
    }
    return null;
  }
}

class _ViewCollector extends RecursiveAstVisitor<void> {
  static const _formInputTypes = {
    'FoxyStringInput',
    'FoxyIntFilterInput',
    'FoxyNumberInput',
    'FoxyNullableStringInput',
    'FoxyEnumPicker',
    'FoxyFlagPicker',
    'FoxyEntityPicker',
    'FoxySignedEntityPicker',
    'FoxyLocalePicker',
  };

  final formInputs = <InstanceCreationExpression>[];
  var hasFormHost = false;

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final name = node.constructorName.type.name.lexeme;
    if (name == 'FoxyDetailFormScope' || name == 'FoxyFormDialog') {
      hasFormHost = true;
    } else if (_formInputTypes.contains(name)) {
      formInputs.add(node);
    }
    super.visitInstanceCreationExpression(node);
  }
}
