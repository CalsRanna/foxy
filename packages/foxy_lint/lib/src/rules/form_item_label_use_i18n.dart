import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';
import 'package:foxy_lint/src/ui_ast.dart';

typedef _Check = void Function(
  Expression expr,
  AstNode reportNode,
  Set<Element> visited,
);

/// Enforces that `FoxyFormItem(label: ...)` reads its label from i18n.
///
/// Accepted label expressions are `context.t` accessor getters/methods,
/// `context.t.resolve(message)` and `context.t.resolveOr(message, fallback)`
/// with a non-literal message, `null`, and values traced through local
/// initializers, parameter arguments, and helper/method return values.
///
/// Hardcoded string literals and `FoxyMessage.literal(...)` messages are
/// rejected: form labels belong in the locale catalog.
class FormItemLabelUseI18n extends AnalysisRule {
  static const LintCode code = LintCode(
    'form_item_label_use_i18n',
    'FoxyFormItem label must come from i18n.',
    correctionMessage:
        'Read the label from a context.t accessor or resolve a catalog '
        'FoxyMessage with context.t.resolve(...).',
    severity: DiagnosticSeverity.WARNING,
  );

  FormItemLabelUseI18n()
    : super(
        name: 'form_item_label_use_i18n',
        description:
            'Enforces that FoxyFormItem labels come from i18n instead of '
            'hardcoded string literals.',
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

class _Checker {
  final FormItemLabelUseI18n rule;
  final Map<Element, FunctionBody> _functions;
  final Map<Element, List<ArgumentList>> _callArguments;
  final Map<Element, Expression> _initializers;

  _Checker(this.rule, this._functions, this._callArguments, this._initializers);

  void checkLabel(Expression expr, AstNode reportNode) {
    _checkExpression(expr, reportNode, {});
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

    if (value is StringLiteral) {
      rule.reportAtNode(reportNode);
      return;
    }

    if (value is PrefixedIdentifier) {
      if (_isTermsType(value.prefix.staticType?.getDisplayString())) return;
      _traceElement(value.element, reportNode, visited, _checkExpression);
      return;
    }

    if (value is PropertyAccess) {
      if (_isTermsType(value.realTarget.staticType?.getDisplayString())) return;
      _traceElement(
        value.propertyName.element,
        reportNode,
        visited,
        _checkExpression,
      );
      return;
    }

    if (value is MethodInvocation) {
      final target = value.realTarget;
      final targetType = target?.staticType?.getDisplayString();
      final name = value.methodName.name;
      if (_isTermsType(targetType)) {
        if (_isTextsType(targetType)) {
          if (name == 'resolve' || name == 'resolveOr') {
            final message = _firstPositional(value.argumentList);
            if (message != null) {
              _checkMessage(message, reportNode, visited);
            }
            return;
          }
          rule.reportAtNode(reportNode);
          return;
        }
        // Accessor methods on `*Terms` types emit localized strings.
        return;
      }

      _traceElement(
        value.methodName.element,
        reportNode,
        visited,
        _checkExpression,
      );
      return;
    }

    if (value is SimpleIdentifier) {
      _traceElement(value.element, reportNode, visited, _checkExpression);
      return;
    }
  }

  void _checkMessage(
    Expression expr,
    AstNode reportNode,
    Set<Element> visited,
  ) {
    final value = expr.unParenthesized;

    if (value is ConditionalExpression) {
      _checkMessage(value.thenExpression, reportNode, visited);
      _checkMessage(value.elseExpression, reportNode, visited);
      return;
    }

    if (value is SwitchExpression) {
      for (final item in value.cases) {
        _checkMessage(item.expression, reportNode, visited);
      }
      return;
    }

    if (_isLiteralMessage(value)) {
      rule.reportAtNode(reportNode);
      return;
    }

    if (value is PrefixedIdentifier) {
      _traceElement(value.element, reportNode, visited, _checkMessage);
      return;
    }

    if (value is PropertyAccess) {
      _traceElement(
        value.propertyName.element,
        reportNode,
        visited,
        _checkMessage,
      );
      return;
    }

    if (value is MethodInvocation) {
      _traceElement(
        value.methodName.element,
        reportNode,
        visited,
        _checkMessage,
      );
      return;
    }

    if (value is SimpleIdentifier) {
      _traceElement(value.element, reportNode, visited, _checkMessage);
      return;
    }
  }

  void _traceElement(
    Element? element,
    AstNode reportNode,
    Set<Element> visited,
    _Check check,
  ) {
    if (element == null || !visited.add(element)) return;

    if (element is FormalParameterElement) {
      _traceParameterArguments(element, visited, check);
      return;
    }

    final initializer = _initializers[element];
    if (initializer != null) {
      check(initializer, reportNode, visited);
      return;
    }

    final body = _functions[element];
    if (body != null) {
      final returns = _ReturnCollector();
      body.accept(returns);
      for (final ret in returns.expressions) {
        check(ret, reportNode, visited);
      }
    }
  }

  void _traceParameterArguments(
    FormalParameterElement param,
    Set<Element> visited,
    _Check check,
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
        check(passed, passed, visited);
      }
    }
  }

  static String? _baseTypeName(String? typeName) {
    if (typeName == null) return null;
    final base = typeName.split('<').first;
    return base.endsWith('?') ? base.substring(0, base.length - 1) : base;
  }

  static Expression? _firstPositional(ArgumentList args) {
    for (final arg in args.arguments) {
      if (arg is NamedArgument) continue;
      return arg.argumentExpression;
    }
    return null;
  }

  static bool _isLiteralMessage(Expression value) {
    if (value is InstanceCreationExpression) {
      final constructor = value.constructorName;
      return constructor.type.name.lexeme == 'FoxyMessage' &&
          constructor.name?.name == 'literal';
    }
    if (value is MethodInvocation) {
      if (value.methodName.name != 'literal') return false;
      final target = value.realTarget;
      if (target is SimpleIdentifier) return target.name == 'FoxyMessage';
      if (target is PrefixedIdentifier) {
        return target.identifier.name == 'FoxyMessage';
      }
    }
    return false;
  }

  static bool _isTermsType(String? typeName) {
    final base = _baseTypeName(typeName);
    if (base == null) return false;
    return base == 'FoxyTexts' || base.endsWith('Terms');
  }

  static bool _isTextsType(String? typeName) {
    return _baseTypeName(typeName) == 'FoxyTexts';
  }
}

class _Collector extends RecursiveAstVisitor<void> {
  final functions = <Element, FunctionBody>{};
  final callArguments = <Element, List<ArgumentList>>{};
  final initializers = <Element, Expression>{};
  final labelArguments = <NamedArgument>[];

  @override
  void visitFunctionDeclaration(FunctionDeclaration node) {
    final element = node.declaredFragment?.element;
    if (element != null) {
      functions[element] = node.functionExpression.body;
    }
    super.visitFunctionDeclaration(node);
  }

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (node.constructorName.type.name.lexeme == 'FoxyFormItem') {
      final labelArg = namedArgumentNode(node.argumentList, 'label');
      if (labelArg != null) labelArguments.add(labelArg);
    }
    super.visitInstanceCreationExpression(node);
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

  @override
  void visitVariableDeclaration(VariableDeclaration node) {
    final element = node.declaredFragment?.element;
    final initializer = node.initializer;
    if (element != null && initializer != null) {
      initializers[element] = initializer;
    }
    super.visitVariableDeclaration(node);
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

class _UnitVisitor extends SimpleAstVisitor<void> {
  final FormItemLabelUseI18n rule;
  final RuleContext context;

  _UnitVisitor(this.rule, this.context);

  @override
  void visitCompilationUnit(CompilationUnit node) {
    final path = currentFilePath(context);
    if (!isFoxyPackageLibFile(path)) return;

    final collector = _Collector();
    node.accept(collector);
    final checker = _Checker(
      rule,
      collector.functions,
      collector.callArguments,
      collector.initializers,
    );

    for (final labelArg in collector.labelArguments) {
      checker.checkLabel(labelArg.argumentExpression, labelArg);
    }
  }
}
