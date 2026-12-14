import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Requires `fontWeight:` arguments in UI source files to use
/// `FoxyTheme.fontWeight*` tokens instead of `FontWeight.w*` values.
class UseFoxyFontWeight extends AnalysisRule {
  static const LintCode code = LintCode(
    'use_foxy_font_weight',
    'Use a FoxyTheme fontWeight token instead of FontWeight.',
    correctionMessage:
        'Replace FontWeight with FoxyTheme.fontWeightRegular (w400), '
        'FoxyTheme.fontWeightMedium (w500), or FoxyTheme.fontWeightSemibold '
        '(w600).',
    severity: DiagnosticSeverity.WARNING,
  );

  UseFoxyFontWeight()
    : super(
        name: 'use_foxy_font_weight',
        description:
            'Requires FoxyTheme.fontWeight* tokens instead of FontWeight '
            'values for fontWeight arguments.',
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
  final UseFoxyFontWeight rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitNamedArgument(NamedArgument node) {
    final path = currentFilePath(context);
    if (!isUiSourceFile(path) || isFoxyThemeImplementationFile(path)) return;
    if (node.name.lexeme != 'fontWeight') return;
    _checkExpression(node.argumentExpression);
  }

  void _checkExpression(Expression expression) {
    switch (expression) {
      case ParenthesizedExpression(:final expression):
        _checkExpression(expression);
      case PrefixedIdentifier(:final prefix) when prefix.name == 'FontWeight':
        rule.reportAtNode(expression);
      case ConditionalExpression(:final thenExpression, :final elseExpression):
        _checkExpression(thenExpression);
        _checkExpression(elseExpression);
      default:
        break;
    }
  }
}
