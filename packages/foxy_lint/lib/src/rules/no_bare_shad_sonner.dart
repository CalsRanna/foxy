import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Bans calling `ShadSonner.of` directly in app code; success toasts must go
/// through `DialogUtil.instance.success(...)`.
class NoBareShadSonner extends AnalysisRule {
  static const LintCode code = LintCode(
    'no_bare_shad_sonner',
    'Do not call ShadSonner.of directly; use DialogUtil.instance.success.',
    correctionMessage:
        'Route success toasts through DialogUtil.instance.success(...) and '
        'errors through DialogUtil.instance.error(...).',
    severity: DiagnosticSeverity.WARNING,
  );

  NoBareShadSonner()
    : super(
        name: 'no_bare_shad_sonner',
        description: 'Bans direct ShadSonner.of calls in app code.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    registry.addMethodInvocation(this, _Visitor(this, context));
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  final NoBareShadSonner rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitMethodInvocation(MethodInvocation node) {
    if (!isFoxyPackageLibFile(currentFilePath(context))) return;
    final target = node.target;
    if (target is SimpleIdentifier &&
        target.name == 'ShadSonner' &&
        node.methodName.name == 'of') {
      rule.reportAtNode(node);
    }
  }
}
