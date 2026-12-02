import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Page form dialogs must not wrap children in redundant `ConstrainedBox`
/// width constraints because `FoxyFormDialog` already enforces dialog width.
class NoRedundantDialogWidthConstraint extends AnalysisRule {
  static const LintCode code = LintCode(
    'no_redundant_dialog_width_constraint',
    'Remove redundant ConstrainedBox width constraint inside FoxyFormDialog.',
    correctionMessage:
        'FoxyFormDialog already enforces dialog width constraints.',
    severity: DiagnosticSeverity.WARNING,
  );

  NoRedundantDialogWidthConstraint()
    : super(
        name: 'no_redundant_dialog_width_constraint',
        description:
            'Bans redundant width ConstrainedBox wrappers in page files using '
            'FoxyFormDialog.',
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
  final NoRedundantDialogWidthConstraint rule;

  _Checker(this.rule);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (node.constructorName.type.name.lexeme == 'ConstrainedBox' &&
        node.constructorName.name == null) {
      for (final arg in node.argumentList.arguments) {
        if (arg is NamedArgument && arg.name.lexeme == 'constraints') {
          if (_isRedundantMaxWidth(arg.argumentExpression)) {
            rule.reportAtNode(node);
          }
        }
      }
    }
    super.visitInstanceCreationExpression(node);
  }

  bool _isRedundantMaxWidth(Expression expr) {
    if (expr is! InstanceCreationExpression) return false;
    if (expr.constructorName.type.name.lexeme != 'BoxConstraints') {
      return false;
    }
    for (final arg in expr.argumentList.arguments) {
      if (arg is! NamedArgument || arg.name.lexeme != 'maxWidth') continue;
      final value = arg.argumentExpression;
      if (value is IntegerLiteral && value.value == 720) return true;
      if (value is DoubleLiteral && value.value == 720.0) return true;
      final source = value.toSource();
      if (source == 'DialogUtil.width' || source == 'DialogSize.large.width') {
        return true;
      }
    }
    return false;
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
  final NoRedundantDialogWidthConstraint rule;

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
