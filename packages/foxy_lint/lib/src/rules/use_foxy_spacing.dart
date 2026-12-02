import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Requires `spacing:` and `runSpacing:` arguments in UI source files to use
/// `FoxySpacing.*` tokens instead of raw numeric literals.
class UseFoxySpacing extends AnalysisRule {
  static const LintCode code = LintCode(
    'use_foxy_spacing',
    'Use a FoxySpacing token instead of a numeric literal for spacing.',
    correctionMessage:
        'Replace the numeric literal with FoxySpacing.xs (4), '
        'FoxySpacing.sm (8), or FoxySpacing.md (16).',
    severity: DiagnosticSeverity.WARNING,
  );

  UseFoxySpacing()
    : super(
        name: 'use_foxy_spacing',
        description:
            'Requires FoxySpacing tokens instead of numeric literals for '
            'spacing and runSpacing arguments.',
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
  final UseFoxySpacing rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitNamedArgument(NamedArgument node) {
    if (!isUiSourceFile(currentFilePath(context))) return;
    final name = node.name.lexeme;
    if (name != 'spacing' && name != 'runSpacing') return;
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
}
