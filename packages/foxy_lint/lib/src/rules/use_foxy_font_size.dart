import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';
import 'package:foxy_lint/src/ui_ast.dart';

/// Requires `fontSize:` arguments in UI source files to use `FoxyTheme.fontSize*`
/// tokens instead of raw numeric literals.
class UseFoxyFontSize extends AnalysisRule {
  static const LintCode code = LintCode(
    'use_foxy_font_size',
    'Use a FoxyTheme fontSize token instead of a numeric literal for fontSize.',
    correctionMessage:
        'Replace the numeric literal with FoxyTheme.fontSizeSmall (12), '
        'FoxyTheme.fontSizeBody (14), or FoxyTheme.fontSizeTitle (20).',
    severity: DiagnosticSeverity.WARNING,
  );

  UseFoxyFontSize()
    : super(
        name: 'use_foxy_font_size',
        description:
            'Requires FoxyTheme.fontSize* tokens instead of numeric literals '
            'for fontSize arguments.',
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
  final UseFoxyFontSize rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitNamedArgument(NamedArgument node) {
    if (!isUiSourceFile(currentFilePath(context))) return;
    if (node.name.lexeme != 'fontSize') return;
    reportNumericLiterals(rule, node.argumentExpression);
  }
}
