import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Requires non-zero color opacity arguments in UI source files to use
/// `FoxyTheme.alpha*` tokens (`alphaSubtle`, `alphaMuted`, `alphaStrong`)
/// instead of raw numeric literals.
class UseFoxyAlpha extends AnalysisRule {
  static const LintCode code = LintCode(
    'use_foxy_alpha',
    'Use a FoxyTheme alpha token instead of a numeric literal.',
    correctionMessage:
        'Replace the numeric literal with FoxyTheme.alphaSubtle (0.12), '
        'FoxyTheme.alphaMuted (0.40), or FoxyTheme.alphaStrong (0.72).',
    severity: DiagnosticSeverity.WARNING,
  );

  UseFoxyAlpha()
    : super(
        name: 'use_foxy_alpha',
        description:
            'Requires FoxyTheme.alpha* tokens instead of non-zero numeric '
            'literals in withValues(alpha:), withOpacity(), withAlpha(), and '
            'Opacity(opacity:).',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    final visitor = _Visitor(this, context);
    registry
      ..addInstanceCreationExpression(this, visitor)
      ..addMethodInvocation(this, visitor);
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  final UseFoxyAlpha rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final path = currentFilePath(context);
    if (!isUiSourceFile(path) || isFoxyThemeImplementationFile(path)) return;
    if (node.constructorName.type.name.lexeme != 'Opacity') return;

    for (final arg in node.argumentList.arguments) {
      if (arg is NamedArgument && arg.name.lexeme == 'opacity') {
        _checkExpression(arg.argumentExpression, allowOne: true);
      }
    }
  }

  @override
  void visitMethodInvocation(MethodInvocation node) {
    final path = currentFilePath(context);
    if (!isUiSourceFile(path) || isFoxyThemeImplementationFile(path)) return;

    final methodName = node.methodName.name;
    if (node.target == null && methodName == 'Opacity') {
      for (final arg in node.argumentList.arguments) {
        if (arg is NamedArgument && arg.name.lexeme == 'opacity') {
          _checkExpression(arg.argumentExpression, allowOne: true);
        }
      }
      return;
    }

    if (methodName == 'withValues') {
      for (final arg in node.argumentList.arguments) {
        if (arg is NamedArgument && arg.name.lexeme == 'alpha') {
          _checkExpression(arg.argumentExpression);
        }
      }
      return;
    }

    if ((methodName == 'withOpacity' || methodName == 'withAlpha') &&
        node.argumentList.arguments.isNotEmpty) {
      _checkExpression(node.argumentList.arguments.first.argumentExpression);
    }
  }

  void _checkExpression(Expression expression, {bool allowOne = false}) {
    switch (expression) {
      case ParenthesizedExpression(:final expression):
        _checkExpression(expression, allowOne: allowOne);
      case IntegerLiteral(:final value) when value == 0:
        break;
      case DoubleLiteral(:final value) when value == 0:
        break;
      case IntegerLiteral(:final value) when allowOne && value == 1:
        break;
      case DoubleLiteral(:final value) when allowOne && value == 1:
        break;
      case IntegerLiteral() || DoubleLiteral():
        rule.reportAtNode(expression);
      case ConditionalExpression(:final thenExpression, :final elseExpression):
        _checkExpression(thenExpression, allowOne: allowOne);
        _checkExpression(elseExpression, allowOne: allowOne);
      default:
        break;
    }
  }
}
