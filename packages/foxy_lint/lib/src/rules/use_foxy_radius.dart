import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Requires `BorderRadius.circular(...)` and `Radius.circular(...)` in UI
/// source files to use `FoxyTheme.radius*` tokens instead of raw numeric literals.
class UseFoxyRadius extends AnalysisRule {
  static const LintCode code = LintCode(
    'use_foxy_radius',
    'Use a FoxyTheme radius token instead of a numeric literal for corner radius.',
    correctionMessage:
        'Replace the numeric literal with FoxyTheme.radiusSm (4), '
        'FoxyTheme.radiusMd (8), or FoxyTheme.radiusLg (12).',
    severity: DiagnosticSeverity.WARNING,
  );

  UseFoxyRadius()
    : super(
        name: 'use_foxy_radius',
        description:
            'Requires FoxyTheme.radius* tokens instead of numeric literals in '
            'BorderRadius.circular and Radius.circular.',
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
  final UseFoxyRadius rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (!isUiSourceFile(currentFilePath(context))) return;
    final typeName = node.constructorName.type.name.lexeme;
    final ctorName = node.constructorName.name?.name;
    if ((typeName == 'BorderRadius' || typeName == 'Radius') &&
        ctorName == 'circular') {
      _checkFirstArgument(node.argumentList);
    }
  }

  @override
  void visitMethodInvocation(MethodInvocation node) {
    if (!isUiSourceFile(currentFilePath(context))) return;
    final target = node.target;
    if (target is SimpleIdentifier &&
        (target.name == 'BorderRadius' || target.name == 'Radius') &&
        node.methodName.name == 'circular') {
      _checkFirstArgument(node.argumentList);
    }
  }

  void _checkExpression(Expression expression) {
    switch (expression) {
      case ParenthesizedExpression(:final expression):
        _checkExpression(expression);
      case IntegerLiteral() || DoubleLiteral():
        rule.reportAtNode(expression);
      case ConditionalExpression(:final thenExpression, :final elseExpression):
        _checkExpression(thenExpression);
        _checkExpression(elseExpression);
      default:
        break;
    }
  }

  void _checkFirstArgument(ArgumentList argumentList) {
    if (argumentList.arguments.isEmpty) return;
    _checkExpression(argumentList.arguments.first.argumentExpression);
  }
}
