import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Page views using `FoxyFormDialog` must use `FoxyFormDialog.saveActions`
/// rather than assembling handwritten cancel/persist footers.
class FoxyFormDialogUseSaveActions extends AnalysisRule {
  static const LintCode code = LintCode(
    'foxy_form_dialog_use_save_actions',
    'Use FoxyFormDialog.saveActions instead of a handwritten dialog footer.',
    correctionMessage:
        'Pass actions: FoxyFormDialog.saveActions(context: dialogContext, '
        'onSubmit: viewModel.persist, ...).',
    severity: DiagnosticSeverity.WARNING,
  );

  FoxyFormDialogUseSaveActions()
    : super(
        name: 'foxy_form_dialog_use_save_actions',
        description:
            'Bans handwritten cancel pop and persist() calls inside page '
            'files using FoxyFormDialog.',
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
  final FoxyFormDialogUseSaveActions rule;

  _Checker(this.rule);

  @override
  void visitMethodInvocation(MethodInvocation node) {
    final name = node.methodName.name;
    final target = node.target;

    // Handwritten cancel button: Navigator.of(dialogContext).pop()
    if (name == 'pop' &&
        node.argumentList.arguments.isEmpty &&
        target is MethodInvocation &&
        target.methodName.name == 'of' &&
        target.target is SimpleIdentifier &&
        (target.target! as SimpleIdentifier).name == 'Navigator') {
      final ofArgs = target.argumentList.arguments;
      if (ofArgs.length == 1 &&
          ofArgs.first is SimpleIdentifier &&
          (ofArgs.first as SimpleIdentifier).name == 'dialogContext') {
        rule.reportAtNode(node);
      }
    }

    // Handwritten save call: viewModel.persist()
    if (name == 'persist' &&
        node.argumentList.arguments.isEmpty &&
        target is SimpleIdentifier &&
        target.name == 'viewModel') {
      rule.reportAtNode(node);
    }

    super.visitMethodInvocation(node);
  }
}

class _HasFormDialog extends RecursiveAstVisitor<void> {
  var found = false;

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (node.constructorName.type.name.lexeme == 'FoxyFormDialog') {
      found = true;
    }
    if (!found) super.visitInstanceCreationExpression(node);
  }
}

class _UnitVisitor extends SimpleAstVisitor<void> {
  final FoxyFormDialogUseSaveActions rule;

  final RuleContext context;

  _UnitVisitor(this.rule, this.context);

  @override
  void visitCompilationUnit(CompilationUnit node) {
    if (!isPageFile(currentFilePath(context))) return;
    final detector = _HasFormDialog();
    node.accept(detector);
    if (!detector.found) return;
    node.accept(_Checker(rule));
  }
}
