import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Requires `height:` arguments on `TextStyle` construction and `copyWith`
/// calls in UI source files to use `FoxyTheme.lineHeight*` tokens instead of
/// numeric literals. Layout `height:` arguments are untouched.
class UseFoxyLineHeight extends AnalysisRule {
  static const LintCode code = LintCode(
    'use_foxy_line_height',
    'Use a FoxyTheme lineHeight token instead of a numeric literal for '
        'TextStyle height.',
    correctionMessage:
        'Replace the numeric literal with FoxyTheme.lineHeightCompact (1.4) '
        'or FoxyTheme.lineHeightBody (1.5).',
    severity: DiagnosticSeverity.WARNING,
  );

  UseFoxyLineHeight()
    : super(
        name: 'use_foxy_line_height',
        description:
            'Requires FoxyTheme.lineHeight* tokens instead of numeric '
            'literals for TextStyle height arguments.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    registry.addNamedArgument(this, _Visitor(this, context));
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  final UseFoxyLineHeight rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitNamedArgument(NamedArgument node) {
    final path = currentFilePath(context);
    if (!isUiSourceFile(path) || isFoxyThemeImplementationFile(path)) return;
    if (node.name.lexeme != 'height') return;
    if (!_isTextStyleContext(node)) return;
    _checkExpression(node.argumentExpression);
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

  bool _isTextStyleContext(NamedArgument node) {
    final argumentList = node.parent;
    if (argumentList is! ArgumentList) return false;
    final owner = argumentList.parent;
    if (owner is InstanceCreationExpression) {
      return owner.constructorName.type.name.lexeme == 'TextStyle';
    }
    if (owner is MethodInvocation) {
      return owner.methodName.name == 'copyWith';
    }
    return false;
  }
}
