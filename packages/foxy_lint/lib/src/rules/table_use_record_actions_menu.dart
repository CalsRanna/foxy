import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// List pages and sub-table views containing `FoxyDataTable` must use
/// `FoxyContextMenu.showRecordActions(...)` instead of raw
/// `FoxyContextMenu.show(...)`.
class TableUseRecordActionsMenu extends AnalysisRule {
  static const LintCode code = LintCode(
    'table_use_record_actions_menu',
    'Use FoxyContextMenu.showRecordActions instead of FoxyContextMenu.show.',
    correctionMessage:
        'Use FoxyContextMenu.showRecordActions so edit, copy, and destructive '
        'delete actions stay uniform across tables.',
    severity: DiagnosticSeverity.WARNING,
  );

  TableUseRecordActionsMenu()
    : super(
        name: 'table_use_record_actions_menu',
        description:
            'Requires table pages and views to use '
            'FoxyContextMenu.showRecordActions.',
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
  final TableUseRecordActionsMenu rule;

  _Checker(this.rule);

  @override
  void visitMethodInvocation(MethodInvocation node) {
    final target = node.target;
    if (target is SimpleIdentifier &&
        target.name == 'FoxyContextMenu' &&
        node.methodName.name == 'show') {
      rule.reportAtNode(node);
    }
    super.visitMethodInvocation(node);
  }
}

class _HasDataTable extends RecursiveAstVisitor<void> {
  var found = false;

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (node.constructorName.type.name.lexeme == 'FoxyDataTable') {
      found = true;
    }
    if (!found) super.visitInstanceCreationExpression(node);
  }
}

class _UnitVisitor extends SimpleAstVisitor<void> {
  final TableUseRecordActionsMenu rule;

  final RuleContext context;

  _UnitVisitor(this.rule, this.context);

  @override
  void visitCompilationUnit(CompilationUnit node) {
    final path = currentFilePath(context);
    if (!isListPageFile(path) && !isPageViewFile(path)) return;
    final detector = _HasDataTable();
    node.accept(detector);
    if (!detector.found) return;
    node.accept(_Checker(rule));
  }
}
