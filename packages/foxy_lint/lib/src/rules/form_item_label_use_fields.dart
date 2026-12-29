import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';
import 'package:foxy_lint/src/ui_ast.dart';

/// Enforces that `FoxyFormItem(label: ...)` reads localized copy from a
/// `.fields.` namespace or `fieldDefinition(...)` (or uses a short ASCII
/// technical literal fitting within the 12-unit label budget).
class FormItemLabelUseFields extends AnalysisRule {
  static const LintCode code = LintCode(
    'form_item_label_use_fields',
    'FoxyFormItem label must come from a `.fields.` i18n entry, '
        '`fieldDefinition(...)`, or a short ASCII literal.',
    correctionMessage:
        'Move the label under a `fields:` section in the locale YAML and read '
        'it via `.fields.<name>`, or use `context.t.fieldDefinition(...)`.',
    severity: DiagnosticSeverity.WARNING,
  );

  FormItemLabelUseFields()
    : super(
        name: 'form_item_label_use_fields',
        description:
            'Enforces that FoxyFormItem labels use `.fields.` i18n entries, '
            'fieldDefinition(...), or short ASCII literals so width validation '
            'stays uniform across official and community packs.',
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

class _FunctionCollector extends RecursiveAstVisitor<void> {
  final functions = <Element, FunctionBody>{};
  final callArguments = <Element, List<ArgumentList>>{};

  @override
  void visitFunctionDeclaration(FunctionDeclaration node) {
    final element = node.declaredFragment?.element;
    if (element != null) {
      functions[element] = node.functionExpression.body;
    }
    super.visitFunctionDeclaration(node);
  }

  @override
  void visitMethodDeclaration(MethodDeclaration node) {
    final element = node.declaredFragment?.element;
    if (element != null) {
      functions[element] = node.body;
    }
    super.visitMethodDeclaration(node);
  }

  @override
  void visitMethodInvocation(MethodInvocation node) {
    final element = node.methodName.element;
    if (element != null) {
      callArguments.putIfAbsent(element, () => []).add(node.argumentList);
    }
    super.visitMethodInvocation(node);
  }
}

class _ReturnCollector extends RecursiveAstVisitor<void> {
  final expressions = <Expression>[];

  @override
  void visitExpressionFunctionBody(ExpressionFunctionBody node) {
    expressions.add(node.expression);
  }

  @override
  void visitFunctionExpression(FunctionExpression node) {
    // Do not descend into nested closures.
  }

  @override
  void visitReturnStatement(ReturnStatement node) {
    final expr = node.expression;
    if (expr != null) expressions.add(expr);
  }
}

class _UnitVisitor extends RecursiveAstVisitor<void> {
  static final _wide = RegExp(
    r'[\u3400-\u4dbf\u4e00-\u9fff\uf900-\ufaff\u{20000}-\u{2fa1f}\u3000-\u303f\uff01-\uff60]',
    unicode: true,
  );
  static final _chinese = RegExp(r'[\u4e00-\u9fff]');

  final FormItemLabelUseFields rule;
  final RuleContext context;

  final _functions = <Element, FunctionBody>{};
  final _callArguments = <Element, List<ArgumentList>>{};
  final _localInitializers = <Element, Expression>{};

  _UnitVisitor(this.rule, this.context);

  @override
  void visitCompilationUnit(CompilationUnit node) {
    final path = currentFilePath(context);
    if (!isFoxyPackageLibFile(path)) return;

    final collector = _FunctionCollector();
    node.accept(collector);
    _functions.addAll(collector.functions);
    _callArguments.addAll(collector.callArguments);

    node.visitChildren(this);
  }

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (node.constructorName.type.name.lexeme == 'FoxyFormItem') {
      final labelArg = namedArgumentNode(node.argumentList, 'label');
      if (labelArg != null) {
        _checkExpression(labelArg.argumentExpression, labelArg, {});
      }
    }
    super.visitInstanceCreationExpression(node);
  }

  @override
  void visitVariableDeclaration(VariableDeclaration node) {
    final element = node.declaredFragment?.element;
    final initializer = node.initializer;
    if (element != null && initializer != null) {
      _localInitializers[element] = initializer;
    }
    super.visitVariableDeclaration(node);
  }

  void _checkExpression(
    Expression expr,
    AstNode reportNode,
    Set<Element> visited,
  ) {
    final value = expr.unParenthesized;
    if (value is NullLiteral) return;

    if (value is ConditionalExpression) {
      _checkExpression(value.thenExpression, reportNode, visited);
      _checkExpression(value.elseExpression, reportNode, visited);
      return;
    }

    if (value is SwitchExpression) {
      for (final item in value.cases) {
        _checkExpression(item.expression, reportNode, visited);
      }
      return;
    }

    if (value is SimpleStringLiteral) {
      final text = value.value;
      if (_chinese.hasMatch(text) || !_fitsField(text)) {
        rule.reportAtNode(reportNode);
      }
      return;
    }

    if (value is SimpleIdentifier) {
      final element = value.element;
      if (element == null || !visited.add(element)) return;
      final init = _localInitializers[element];
      if (init != null) {
        _checkExpression(init, reportNode, visited);
        return;
      }
      if (element is FormalParameterElement) {
        _checkParameterArguments(element, visited);
      }
      return;
    }

    if (value is PrefixedIdentifier) {
      if (_isTermsType(value.prefix.staticType?.getDisplayString())) {
        if (!_isFieldsTermsType(value.prefix.staticType?.getDisplayString())) {
          rule.reportAtNode(reportNode);
        }
      }
      return;
    }

    if (value is PropertyAccess) {
      final target = value.realTarget;
      final targetType = target.staticType?.getDisplayString();
      if (_isTermsType(targetType)) {
        if (!_isFieldsTermsType(targetType) && !_chainHasFields(target)) {
          rule.reportAtNode(reportNode);
        }
      }
      return;
    }

    if (value is MethodInvocation) {
      final target = value.realTarget;
      final targetType = target?.staticType?.getDisplayString();
      final name = value.methodName.name;
      if (_isTermsType(targetType)) {
        if (name == 'fieldDefinition') return;
        if (_isFieldsTermsType(targetType) ||
            (target != null && _chainHasFields(target))) {
          return;
        }
        rule.reportAtNode(reportNode);
        return;
      }

      final element = value.methodName.element;
      if (element != null && visited.add(element)) {
        final body = _functions[element];
        if (body != null) {
          final returns = _ReturnCollector();
          body.accept(returns);
          for (final ret in returns.expressions) {
            _checkExpression(ret, reportNode, visited);
          }
        }
      }
    }
  }

  void _checkParameterArguments(
    FormalParameterElement param,
    Set<Element> visited,
  ) {
    final owner = param.enclosingElement;
    if (owner is! ExecutableElement) return;
    final calls = _callArguments[owner];
    if (calls == null) return;

    final params = owner.formalParameters;
    final positionalIndex = param.isPositional ? params.indexOf(param) : -1;

    for (final args in calls) {
      Expression? passed;
      if (param.isNamed) {
        passed = namedArgumentNode(args, param.name ?? '')?.argumentExpression;
      } else if (positionalIndex >= 0) {
        var pos = 0;
        for (final arg in args.arguments) {
          if (arg is NamedArgument) continue;
          if (pos == positionalIndex) {
            passed = arg.argumentExpression;
            break;
          }
          pos++;
        }
      }
      if (passed != null) {
        _checkExpression(passed, passed, visited);
      }
    }
  }

  static bool _chainHasFields(Expression expr) {
    Expression? current = expr.unParenthesized;
    while (current != null) {
      if (current is PropertyAccess) {
        if (current.propertyName.name == 'fields') return true;
        current = current.realTarget.unParenthesized;
      } else if (current is PrefixedIdentifier) {
        if (current.identifier.name == 'fields') return true;
        return false;
      } else {
        return false;
      }
    }
    return false;
  }

  static bool _fitsField(String source) {
    final label = source.replaceAll(RegExp(r'[ \t\r\n]'), '');
    final width = label.runes.length + _wide.allMatches(label).length;
    return width > 0 && width <= 12 && !source.contains('\n');
  }

  static bool _isFieldsTermsType(String? typeName) {
    if (typeName == null) return false;
    final base = typeName.split('<').first;
    return base.endsWith('FieldsTerms');
  }

  static bool _isTermsType(String? typeName) {
    if (typeName == null) return false;
    final base = typeName.split('<').first;
    return base == 'FoxyTexts' || base == 'FoxyTerms' || base.endsWith('Terms');
  }
}
