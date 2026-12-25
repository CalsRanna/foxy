import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Entity instance fields represent individual columns, even when inferred.
class EntityScalarOnly extends AnalysisRule {
  static const LintCode code = LintCode(
    'entity_scalar_only',
    'Entity instance fields cannot store collections. Found {0}.',
    correctionMessage: 'Split the collection into explicit per-column fields.',
    severity: DiagnosticSeverity.WARNING,
  );

  EntityScalarOnly()
    : super(
        name: 'entity_scalar_only',
        description: 'Disallows collection-valued Entity instance fields.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    registry.addFieldDeclaration(this, _Visitor(this, context));
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  final EntityScalarOnly rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitFieldDeclaration(FieldDeclaration node) {
    if (node.isStatic || !isEntityFile(currentFilePath(context))) return;
    final owner = node.thisOrAncestorOfType<ClassDeclaration>();
    if (owner == null || !owner.namePart.typeName.lexeme.endsWith('Entity')) {
      return;
    }
    for (final variable in node.fields.variables) {
      final type = variable.declaredFragment?.element.type;
      if (type == null) continue;
      if (type.isDartCoreList || type.isDartCoreMap || type.isDartCoreSet) {
        rule.reportAtNode(node, arguments: [type.getDisplayString()]);
        return;
      }
    }
  }
}
