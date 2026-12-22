import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';
import 'package:foxy_lint/src/ui_ast.dart';

/// Requires `Icon(..., size: ...)` in UI source files to use `FoxyTheme.iconSize*`
/// tokens instead of raw numeric literals.
class UseFoxyIconSize extends AnalysisRule {
  static const LintCode code = LintCode(
    'use_foxy_icon_size',
    'Use a FoxyTheme iconSize token instead of a numeric literal for Icon size.',
    correctionMessage:
        'Replace the numeric literal with FoxyTheme.iconSizeSm (14) or '
        'FoxyTheme.iconSizeMd (16).',
    severity: DiagnosticSeverity.WARNING,
  );

  UseFoxyIconSize()
    : super(
        name: 'use_foxy_icon_size',
        description:
            'Requires FoxyTheme.iconSize* tokens instead of numeric literals '
            'for Icon.size.',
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
  final UseFoxyIconSize rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (!isUiSourceFile(currentFilePath(context))) return;
    if (node.constructorName.type.name.lexeme != 'Icon' ||
        node.constructorName.name != null) {
      return;
    }
    for (final arg in node.argumentList.arguments) {
      if (arg is NamedArgument && arg.name.lexeme == 'size') {
        reportNumericLiterals(rule, arg.argumentExpression);
      }
    }
  }
}
