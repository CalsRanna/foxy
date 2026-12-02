import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Detail pages (`*_detail_page.dart`) must pass tab views directly to
/// `FoxyTab` without wrapping them in `SingleChildScrollView`.
class DetailPageNoScrollWrapper extends AnalysisRule {
  static const LintCode code = LintCode(
    'detail_page_no_scroll_wrapper',
    'Detail pages must not wrap tab views in SingleChildScrollView.',
    correctionMessage:
        'Pass tab views directly to FoxyTab so sub-table views scroll within '
        'their bounded viewport.',
    severity: DiagnosticSeverity.WARNING,
  );

  DetailPageNoScrollWrapper()
    : super(
        name: 'detail_page_no_scroll_wrapper',
        description: 'Bans SingleChildScrollView in *_detail_page.dart files.',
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
  final DetailPageNoScrollWrapper rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (!isDetailPageFile(currentFilePath(context))) return;
    if (node.constructorName.type.name.lexeme == 'SingleChildScrollView') {
      rule.reportAtNode(node.constructorName);
    }
  }
}
