import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Requires animation `duration:` and `curve:` arguments in UI source files
/// to use `FoxyTheme.motion*` tokens instead of `Duration(...)` literals and
/// `Curves.*` values.
class UseFoxyMotion extends AnalysisRule {
  static const LintCode code = LintCode(
    'use_foxy_motion',
    'Use a FoxyTheme motion token instead of a motion literal.',
    correctionMessage:
        'Use FoxyTheme.motionFast (120ms) for color, opacity, and shadow '
        'feedback, FoxyTheme.motionNormal (200ms) for spatial changes, and '
        'FoxyTheme.motionCurve for animation curves.',
    severity: DiagnosticSeverity.WARNING,
  );

  UseFoxyMotion()
    : super(
        name: 'use_foxy_motion',
        description:
            'Requires FoxyTheme.motion* tokens instead of Duration literals '
            'and Curves.* values in animation duration and curve arguments.',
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
  final UseFoxyMotion rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitNamedArgument(NamedArgument node) {
    final path = currentFilePath(context);
    if (!isUiSourceFile(path) || isFoxyThemeImplementationFile(path)) return;
    switch (node.name.lexeme) {
      case 'duration':
        _checkDuration(node.argumentExpression);
      case 'curve':
        _checkCurve(node.argumentExpression);
    }
  }

  void _checkCurve(Expression expression) {
    switch (expression) {
      case ParenthesizedExpression(:final expression):
        _checkCurve(expression);
      case PrefixedIdentifier(:final prefix) when prefix.name == 'Curves':
        rule.reportAtNode(expression);
      case ConditionalExpression(:final thenExpression, :final elseExpression):
        _checkCurve(thenExpression);
        _checkCurve(elseExpression);
      default:
        break;
    }
  }

  void _checkDuration(Expression expression) {
    switch (expression) {
      case ParenthesizedExpression(:final expression):
        _checkDuration(expression);
      case InstanceCreationExpression(:final constructorName):
        if (constructorName.type.name.lexeme == 'Duration') {
          rule.reportAtNode(expression);
        }
      case ConditionalExpression(:final thenExpression, :final elseExpression):
        _checkDuration(thenExpression);
        _checkDuration(elseExpression);
      default:
        break;
    }
  }
}
