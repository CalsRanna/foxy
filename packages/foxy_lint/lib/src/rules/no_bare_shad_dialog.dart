import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Business UI code must use `FoxyDialog` or `FoxyFormDialog` instead of
/// instantiating bare `ShadDialog` directly.
class NoBareShadDialog extends AnalysisRule {
  static const LintCode code = LintCode(
    'no_bare_shad_dialog',
    'Use FoxyDialog or FoxyFormDialog instead of bare ShadDialog.',
    correctionMessage:
        'Wrap dialog content in FoxyDialog or FoxyFormDialog so sizing, '
        'header pinning, and dismiss behavior stay consistent.',
    severity: DiagnosticSeverity.WARNING,
  );

  NoBareShadDialog()
    : super(
        name: 'no_bare_shad_dialog',
        description: 'Bans direct ShadDialog instantiation in app code.',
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
  final NoBareShadDialog rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (!isFoxyPackageLibFile(currentFilePath(context))) return;
    if (node.constructorName.type.name.lexeme == 'ShadDialog') {
      rule.reportAtNode(node.constructorName);
    }
  }
}
