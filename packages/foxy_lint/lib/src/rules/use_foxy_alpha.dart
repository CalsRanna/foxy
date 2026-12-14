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
            'literals in withValues(alpha:), withOpacity(), and withAlpha().',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    registry.addMethodInvocation(this, _Visitor(this, context));
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  final UseFoxyAlpha rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitMethodInvocation(MethodInvocation node) {
    final path = currentFilePath(context);
    if (!isUiSourceFile(path) || isFoxyThemeImplementationFile(path)) return;

    final methodName = node.methodName.name;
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

  void _checkExpression(Expression expression) {
    switch (expression) {
      case ParenthesizedExpression(:final expression):
        _checkExpression(expression);
      case IntegerLiteral(:final value) when value == 0:
        break;
      case DoubleLiteral(:final value) when value == 0:
        break;
      case IntegerLiteral() || DoubleLiteral():
        rule.reportAtNode(expression);
      case ConditionalExpression(:final thenExpression, :final elseExpression):
        _checkExpression(thenExpression);
        _checkExpression(elseExpression);
      default:
        break;
    }
  }
}
