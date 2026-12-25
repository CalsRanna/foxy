import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/editing.dart';
import 'package:foxy_lint/src/file_scopes.dart';
import 'package:foxy_lint/src/ui_ast.dart';

/// Table pages and sub-tables must use the standard record confirmations.
class TableStandardConfirmCopy extends AnalysisRule {
  static const LintCode code = LintCode(
    'table_standard_confirm_copy',
    'Use DialogUtil.instance.confirmDelete() or '
        'DialogUtil.instance.confirmCopy() for table records.',
    correctionMessage:
        'Replace the generic confirm call with the matching parameterless '
        'helper and keep the cancellation check.',
    severity: DiagnosticSeverity.WARNING,
  );

  TableStandardConfirmCopy()
    : super(
        name: 'table_standard_confirm_copy',
        description: 'Requires standard delete and copy dialogs in tables.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    registry.addCompilationUnit(this, _UnitVisitor(this, context));
  }
}

class _Checker extends RecursiveAstVisitor<void> {
  final TableStandardConfirmCopy rule;

  _Checker(this.rule);

  @override
  void visitSimpleIdentifier(SimpleIdentifier node) {
    if (node.name == 'confirm' &&
        memberTarget(node)?.staticType?.element?.name == 'DialogUtil') {
      rule.reportAtNode(node);
    }
  }
}

class _UnitVisitor extends SimpleAstVisitor<void> {
  final TableStandardConfirmCopy rule;

  final RuleContext context;

  _UnitVisitor(this.rule, this.context);

  @override
  void visitCompilationUnit(CompilationUnit node) {
    final path = currentFilePath(context);
    if (!isListPageFile(path) && !isPageViewFile(path)) return;
    if (!containsWidget(node, 'FoxyDataTable')) return;
    node.accept(_Checker(rule));
  }
}
