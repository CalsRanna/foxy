import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// UI code must register keyboard shortcuts in `FoxyShortcut` rather than
/// instantiating `SingleActivator` directly, so the dashboard shortcut guide
/// and agent feature discovery stay synchronized with all bindings.
class ShortcutUseRegistry extends AnalysisRule {
  static const LintCode code = LintCode(
    'shortcut_use_registry',
    'Register keyboard shortcuts in FoxyShortcut instead of constructing '
        'SingleActivator directly.',
    correctionMessage:
        'Add an entry to FoxyShortcut and call '
        'FoxyShortcut.<name>.activator(isMac: ...).',
    severity: DiagnosticSeverity.WARNING,
  );

  ShortcutUseRegistry()
    : super(
        name: 'shortcut_use_registry',
        description:
            'Requires UI keyboard shortcuts to be declared in FoxyShortcut.',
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
  final ShortcutUseRegistry rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final path = currentFilePath(context);
    if (isGeneratedFile(path) || isTestFile(path)) return;
    final layer = foxyLayerOf(path);
    if (layer != null && layer != 'page' && layer != 'widget') return;
    if (node.constructorName.type.name.lexeme != 'SingleActivator') return;

    rule.reportAtNode(node.constructorName);
  }
}
