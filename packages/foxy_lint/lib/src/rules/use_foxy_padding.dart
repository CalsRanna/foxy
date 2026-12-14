import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Requires `EdgeInsets` padding and margin arguments in UI source files to use
/// `FoxyTheme.spacing*` tokens instead of non-zero numeric literals, and
/// disallows mixing `EdgeInsetsDirectional` with `EdgeInsets`.
class UseFoxyPadding extends AnalysisRule {
  static const LintCode code = LintCode(
    'use_foxy_padding',
    'Use FoxyTheme.spacing* tokens with EdgeInsets instead of raw numeric literals or EdgeInsetsDirectional.',
    correctionMessage:
        'Replace non-zero numeric literals with FoxyTheme.spacingXs (4), '
        'spacingSm (8), spacingMd (12), spacingLg (16), spacingXl (24), or '
        'spacing2xl (32), and use EdgeInsets rather than EdgeInsetsDirectional.',
    severity: DiagnosticSeverity.WARNING,
  );

  UseFoxyPadding()
    : super(
        name: 'use_foxy_padding',
        description:
            'Requires FoxyTheme.spacing* tokens in EdgeInsets constructors and '
            'disallows EdgeInsetsDirectional in UI source files.',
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
  static const _checkedConstructors = {'all', 'symmetric', 'only', 'fromLTRB'};

  final UseFoxyPadding rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final path = currentFilePath(context);
    if (!isUiSourceFile(path) || isFoxyThemeImplementationFile(path)) return;

    final typeName = node.constructorName.type.name.lexeme;
    if (typeName == 'EdgeInsetsDirectional') {
      rule.reportAtNode(node);
      return;
    }
    if (typeName != 'EdgeInsets') return;

    final ctorName = node.constructorName.name?.name;
    if (ctorName == null || !_checkedConstructors.contains(ctorName)) return;
    _checkArguments(node.argumentList);
  }

  @override
  void visitMethodInvocation(MethodInvocation node) {
    final path = currentFilePath(context);
    if (!isUiSourceFile(path) || isFoxyThemeImplementationFile(path)) return;

    final target = node.target;
    if (target is! SimpleIdentifier) return;
    if (target.name == 'EdgeInsetsDirectional') {
      rule.reportAtNode(node);
      return;
    }
    if (target.name != 'EdgeInsets') return;
    if (!_checkedConstructors.contains(node.methodName.name)) return;
    _checkArguments(node.argumentList);
  }

  void _checkArguments(ArgumentList argumentList) {
    for (final arg in argumentList.arguments) {
      _checkExpression(arg.argumentExpression);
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
