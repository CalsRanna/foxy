import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// UI source files must use `FoxyBadge` instead of instantiating bare
/// `ShadBadge` directly.
class NoBareShadBadge extends AnalysisRule {
  static const LintCode code = LintCode(
    'no_bare_shad_badge',
    'Use FoxyBadge instead of bare ShadBadge.',
    correctionMessage:
        'Replace ShadBadge with FoxyBadge.tinted, FoxyBadge.neutral, or '
        'FoxyBadge.outline for consistent radius, typography, and padding.',
    severity: DiagnosticSeverity.WARNING,
  );

  NoBareShadBadge()
    : super(
        name: 'no_bare_shad_badge',
        description: 'Bans direct ShadBadge instantiation in UI source files.',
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
  final NoBareShadBadge rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (!isUiSourceFile(currentFilePath(context))) return;
    if (node.constructorName.type.name.lexeme == 'ShadBadge') {
      rule.reportAtNode(node.constructorName);
    }
  }
}
