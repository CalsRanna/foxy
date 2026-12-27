import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/editing.dart';
import 'package:foxy_lint/src/file_scopes.dart';
import 'package:foxy_lint/src/ui_ast.dart';

class NoLinkedDetailDeleteAction extends AnalysisRule {
  static const LintCode code = LintCode(
    'no_linked_detail_delete_action',
    'A one-to-one detail form must not expose a delete action.',
    correctionMessage: 'Keep the linked form save-only.',
    severity: DiagnosticSeverity.WARNING,
  );

  NoLinkedDetailDeleteAction()
    : super(
        name: 'no_linked_detail_delete_action',
        description: 'Disallows delete actions on one-to-one forms.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    final path = currentFilePath(context);
    if (!isPageFile(path) && !isViewFile(path)) return;
    final visitor = _Visitor(this);
    registry.addInstanceCreationExpression(this, visitor);
    registry.addSimpleIdentifier(this, visitor);
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  final NoLinkedDetailDeleteAction rule;

  _Visitor(this.rule);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final constructor = node.constructorName;
    final typeName = constructor.type.name.lexeme;
    if ((typeName != 'FoxyButton' && typeName != 'ShadButton') ||
        constructor.name?.name != 'destructive') {
      return;
    }
    final scope = node.thisOrAncestorMatching<InstanceCreationExpression>(
      (parent) =>
          parent is InstanceCreationExpression &&
          parent.constructorName.type.name.lexeme == 'FoxyDetailFormScope',
    );
    final model = scope == null ? null : namedArgument(scope, 'viewModel');
    final owner = node.thisOrAncestorOfType<ClassDeclaration>();
    final fields = owner?.declaredFragment?.element.fields;
    if (model != null
        ? isLinkedDetail(model.staticType)
        : fields?.any((field) => isLinkedDetail(field.type)) == true) {
      rule.reportAtNode(constructor);
    }
  }

  @override
  void visitSimpleIdentifier(SimpleIdentifier node) {
    if (node.name == 'destroy' &&
        isLinkedDetail(memberTarget(node)?.staticType)) {
      rule.reportAtNode(node);
    }
  }
}
