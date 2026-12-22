import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Keeps tooltip exceptions local to the approved UI call sites.
class NoUnapprovedTooltip extends AnalysisRule {
  static const LintCode code = LintCode(
    'no_unapproved_tooltip',
    'Do not add a tooltip to this control.',
    correctionMessage:
        'Remove the tooltip. Use semanticLabel for accessible icon labels.',
    severity: DiagnosticSeverity.WARNING,
  );

  NoUnapprovedTooltip()
    : super(
        name: 'no_unapproved_tooltip',
        description: 'Restricts tooltip widgets and arguments in UI code.',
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
      ..addNamedArgument(this, visitor);
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  final NoUnapprovedTooltip rule;
  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final name = node.staticType?.element?.name;
    if (name != 'Tooltip' && name != 'ShadTooltip' && name != 'RawTooltip') {
      return;
    }
    if (!isUiSourceFile(currentFilePath(context))) return;
    rule.reportAtNode(node.constructorName);
  }

  @override
  void visitNamedArgument(NamedArgument node) {
    if (node.name.lexeme != 'tooltip') return;
    if (node.argumentExpression.unParenthesized is NullLiteral) return;
    if (!isUiSourceFile(currentFilePath(context))) return;
    rule.reportAtNode(node);
  }
}
