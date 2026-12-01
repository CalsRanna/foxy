import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// View files must not use `readOnly: true`; all fields must be editable.
class NoReadOnlyInView extends AnalysisRule {
  static const LintCode code = LintCode(
    'no_readonly_in_view',
    'View files must not use readOnly: true; all fields must be editable.',
    correctionMessage: 'Remove readOnly: true.',
    severity: DiagnosticSeverity.WARNING,
  );

  NoReadOnlyInView()
    : super(
        name: 'no_readonly_in_view',
        description: 'View files must not use readOnly: true.',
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
  final NoReadOnlyInView rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitNamedArgument(NamedArgument node) {
    if (!isViewFile(context.definingUnit.file.path)) return;
    if (node.name.lexeme != 'readOnly') return;
    final expression = node.argumentExpression;
    if (expression is BooleanLiteral && expression.value) {
      rule.reportAtNode(node);
    }
  }
}
