import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Requires `ShadButton` `width:` and `height:` arguments in UI source files to
/// use `FoxyTheme.button*` tokens (or `double.infinity`) instead of raw numeric
/// literals.
class UseFoxyButtonSize extends AnalysisRule {
  static const LintCode code = LintCode(
    'use_foxy_button_size',
    'Use a FoxyTheme button size token instead of a numeric literal on ShadButton.',
    correctionMessage:
        'Replace the numeric literal with FoxyTheme.buttonSizeXs (20), '
        'FoxyTheme.buttonSizeSm (28), FoxyTheme.buttonSizeMd (32), '
        'or FoxyTheme.buttonSizeLg (36).',
    severity: DiagnosticSeverity.WARNING,
  );

  UseFoxyButtonSize()
    : super(
        name: 'use_foxy_button_size',
        description:
            'Requires FoxyTheme button size tokens instead of numeric literals '
            'for ShadButton width and height arguments.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    registry.addInstanceCreationExpression(this, _Visitor(this, context));
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  final UseFoxyButtonSize rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final path = currentFilePath(context);
    if (!isUiSourceFile(path) || isFoxyThemeImplementationFile(path)) return;
    if (node.constructorName.type.name.lexeme != 'ShadButton') return;

    for (final arg in node.argumentList.arguments) {
      if (arg is NamedArgument &&
          (arg.name.lexeme == 'width' || arg.name.lexeme == 'height')) {
        _checkExpression(arg.argumentExpression);
      }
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
