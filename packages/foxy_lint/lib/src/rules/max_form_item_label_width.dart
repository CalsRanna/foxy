import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';

/// `FoxyFormItem` labels must not exceed the width of 6 Chinese characters
/// (12 units: CJK / full-width punctuation count as 2, whitespace counts as 0,
/// other characters count as 1), matching the runtime assertion in
/// `FoxyFormItem.build`.
class MaxFormItemLabelWidth extends AnalysisRule {
  static const LintCode code = LintCode(
    'max_form_item_label_width',
    'FoxyFormItem label must not exceed the width of 6 Chinese characters.',
    correctionMessage:
        'Shorten the label to at most 6 Chinese characters (12 width units).',
    severity: DiagnosticSeverity.WARNING,
  );

  MaxFormItemLabelWidth()
    : super(
        name: 'max_form_item_label_width',
        description:
            'FoxyFormItem label must not exceed the width of 6 Chinese '
            'characters.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    registry.addCompilationUnit(this, _FormItemLabelUnitVisitor(this));
  }
}

/// Collects same-file helper methods/functions that either return expressions
/// (for `FoxyFormItem(label: _helper(...))`) or forward a parameter directly
/// into `FoxyFormItem(label: param)`.
final class _DeclarationCollector extends RecursiveAstVisitor<void> {
  final returnExpressions = <String, List<Expression>>{};
  final forwardedParams = <String, List<_ForwardedParam>>{};

  @override
  void visitFunctionDeclaration(FunctionDeclaration node) {
    _collectCallable(
      name: node.name.lexeme,
      parameters: node.functionExpression.parameters,
      body: node.functionExpression.body,
    );
    super.visitFunctionDeclaration(node);
  }

  @override
  void visitMethodDeclaration(MethodDeclaration node) {
    _collectCallable(
      name: node.name.lexeme,
      parameters: node.parameters,
      body: node.body,
    );
    super.visitMethodDeclaration(node);
  }

  void _collectCallable({
    required String name,
    required FormalParameterList? parameters,
    required FunctionBody body,
  }) {
    final returns = <Expression>[];
    if (body is ExpressionFunctionBody) {
      returns.add(body.expression);
    } else if (body is BlockFunctionBody) {
      body.block.accept(_ReturnCollector(returns));
    }
    if (returns.isNotEmpty) {
      returnExpressions.putIfAbsent(name, () => []).addAll(returns);
    }

    if (parameters == null) return;
    final forwardedIdentifiers = <String>{};
    body.accept(_ForwardedIdentifierCollector(forwardedIdentifiers));
    if (forwardedIdentifiers.isEmpty) return;

    var positionalIndex = 0;
    for (final param in parameters.parameters) {
      final paramName = param.name?.lexeme;
      if (param.isNamed) {
        if (paramName != null && forwardedIdentifiers.contains(paramName)) {
          forwardedParams
              .putIfAbsent(name, () => [])
              .add(_ForwardedParam.named(paramName));
        }
      } else {
        if (paramName != null && forwardedIdentifiers.contains(paramName)) {
          forwardedParams
              .putIfAbsent(name, () => [])
              .add(_ForwardedParam.positional(positionalIndex));
        }
        positionalIndex++;
      }
    }
  }
}

final class _FormItemLabelUnitVisitor extends SimpleAstVisitor<void> {
  static const _maxLabelWidth = 12;

  final MaxFormItemLabelWidth rule;

  _FormItemLabelUnitVisitor(this.rule);

  @override
  void visitCompilationUnit(CompilationUnit node) {
    final collector = _DeclarationCollector();
    node.accept(collector);

    final checker = _InvocationChecker(
      rule: rule,
      labelReturnExpressions: collector.returnExpressions,
      forwardedLabelParams: collector.forwardedParams,
    );
    node.accept(checker);
  }

  static void checkExpression(
    MaxFormItemLabelWidth rule,
    Expression expression, {
    required AstNode reportNode,
    required Map<String, List<Expression>> labelReturnExpressions,
    Set<String> visitedHelpers = const {},
  }) {
    switch (expression) {
      case ParenthesizedExpression(:final expression):
        checkExpression(
          rule,
          expression,
          reportNode: reportNode,
          labelReturnExpressions: labelReturnExpressions,
          visitedHelpers: visitedHelpers,
        );
      case StringLiteral(:final stringValue?):
        if (labelWidth(stringValue) > _maxLabelWidth) {
          rule.reportAtNode(reportNode);
        }
      case ConditionalExpression(:final thenExpression, :final elseExpression):
        checkExpression(
          rule,
          thenExpression,
          reportNode: thenExpression,
          labelReturnExpressions: labelReturnExpressions,
          visitedHelpers: visitedHelpers,
        );
        checkExpression(
          rule,
          elseExpression,
          reportNode: elseExpression,
          labelReturnExpressions: labelReturnExpressions,
          visitedHelpers: visitedHelpers,
        );
      case SwitchExpression(:final cases):
        for (final entry in cases) {
          checkExpression(
            rule,
            entry.expression,
            reportNode: entry.expression,
            labelReturnExpressions: labelReturnExpressions,
            visitedHelpers: visitedHelpers,
          );
        }
      case MethodInvocation(:final target, :final methodName)
          when target == null || target is ThisExpression:
        final name = methodName.name;
        final returns = labelReturnExpressions[name];
        if (returns == null || visitedHelpers.contains(name)) return;
        final nextVisited = {...visitedHelpers, name};
        for (final returned in returns) {
          checkExpression(
            rule,
            returned,
            reportNode: returned,
            labelReturnExpressions: labelReturnExpressions,
            visitedHelpers: nextVisited,
          );
        }
      default:
        break;
    }
  }

  static int labelWidth(String label) {
    return label.runes.fold(0, (width, rune) {
      if (_isWhitespace(rune)) return width;
      return width + (_isWideCharacter(rune) ? 2 : 1);
    });
  }

  static bool _isWhitespace(int rune) {
    return rune == 0x20 || rune == 0x09 || rune == 0x0A || rune == 0x0D;
  }

  static bool _isWideCharacter(int rune) {
    return (rune >= 0x3400 && rune <= 0x4DBF) ||
        (rune >= 0x4E00 && rune <= 0x9FFF) ||
        (rune >= 0xF900 && rune <= 0xFAFF) ||
        (rune >= 0x20000 && rune <= 0x2FA1F) ||
        (rune >= 0x3000 && rune <= 0x303F) ||
        (rune >= 0xFF01 && rune <= 0xFF60);
  }
}

final class _ForwardedIdentifierCollector extends RecursiveAstVisitor<void> {
  final Set<String> identifiers;

  _ForwardedIdentifierCollector(this.identifiers);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final constructor = node.constructorName;
    if (constructor.type.name.lexeme == 'FoxyFormItem' &&
        constructor.name == null) {
      for (final argument in node.argumentList.arguments) {
        if (argument is! NamedArgument) continue;
        if (argument.name.lexeme != 'label') continue;
        final value = argument.argumentExpression;
        if (value is SimpleIdentifier) {
          identifiers.add(value.name);
        }
      }
    }
    super.visitInstanceCreationExpression(node);
  }
}

final class _ForwardedParam {
  final int? positionalIndex;
  final String? namedName;

  const _ForwardedParam.named(this.namedName) : positionalIndex = null;
  const _ForwardedParam.positional(this.positionalIndex) : namedName = null;
}

final class _InvocationChecker extends RecursiveAstVisitor<void> {
  final MaxFormItemLabelWidth rule;
  final Map<String, List<Expression>> labelReturnExpressions;
  final Map<String, List<_ForwardedParam>> forwardedLabelParams;

  _InvocationChecker({
    required this.rule,
    required this.labelReturnExpressions,
    required this.forwardedLabelParams,
  });

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final constructor = node.constructorName;
    if (constructor.type.name.lexeme == 'FoxyFormItem' &&
        constructor.name == null) {
      for (final argument in node.argumentList.arguments) {
        if (argument is! NamedArgument) continue;
        if (argument.name.lexeme != 'label') continue;
        _FormItemLabelUnitVisitor.checkExpression(
          rule,
          argument.argumentExpression,
          reportNode: argument,
          labelReturnExpressions: labelReturnExpressions,
        );
      }
    }
    super.visitInstanceCreationExpression(node);
  }

  @override
  void visitMethodInvocation(MethodInvocation node) {
    if (node.target == null || node.target is ThisExpression) {
      final params = forwardedLabelParams[node.methodName.name];
      if (params != null) {
        final positionalArgs = <Expression>[];
        final namedArgs = <String, NamedArgument>{};
        for (final argument in node.argumentList.arguments) {
          if (argument is NamedArgument) {
            namedArgs[argument.name.lexeme] = argument;
          } else if (argument is Expression) {
            positionalArgs.add(argument);
          }
        }
        for (final param in params) {
          if (param.positionalIndex != null) {
            final index = param.positionalIndex!;
            if (index < positionalArgs.length) {
              final arg = positionalArgs[index];
              _FormItemLabelUnitVisitor.checkExpression(
                rule,
                arg,
                reportNode: arg,
                labelReturnExpressions: labelReturnExpressions,
              );
            }
          } else if (param.namedName != null) {
            final named = namedArgs[param.namedName!];
            if (named != null) {
              _FormItemLabelUnitVisitor.checkExpression(
                rule,
                named.argumentExpression,
                reportNode: named,
                labelReturnExpressions: labelReturnExpressions,
              );
            }
          }
        }
      }
    }
    super.visitMethodInvocation(node);
  }
}

final class _ReturnCollector extends RecursiveAstVisitor<void> {
  final List<Expression> expressions;

  _ReturnCollector(this.expressions);

  @override
  void visitFunctionExpression(FunctionExpression node) {
    // Do not descend into nested closures.
  }

  @override
  void visitReturnStatement(ReturnStatement node) {
    final expression = node.expression;
    if (expression != null) {
      expressions.add(expression);
    }
  }
}
