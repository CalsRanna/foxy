import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/editing.dart';
import 'package:foxy_lint/src/file_scopes.dart';

class NoRepositoryDeleteGuard extends AnalysisRule {
  static const LintCode code = LintCode(
    'no_repository_delete_guard',
    'Do not block deletion based on a related record lookup.',
    correctionMessage:
        'Keep the normal delete path and its affected-row checks.',
    severity: DiagnosticSeverity.WARNING,
  );

  NoRepositoryDeleteGuard()
    : super(
        name: 'no_repository_delete_guard',
        description:
            'Disallows repository delete guards based on related data.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    final path = currentFilePath(context);
    if (!isRepositoryFile(path) || isGeneratedFile(path)) return;
    registry.addMethodDeclaration(this, _Visitor(this));
  }
}

class _GuardVisitor extends RecursiveAstVisitor<void> {
  static final _lookup = RegExp(
    r'^_?(count|exists|has|get|find|fetch|select|first|query|isReferenced)([A-Z_]|$)',
  );
  final NoRepositoryDeleteGuard rule;
  final String entityName;

  final _results = <Element>{};

  _GuardVisitor(this.rule, this.entityName);

  @override
  void visitIfStatement(IfStatement node) {
    if ((rejectsWrite(node.thenStatement) ||
            rejectsWrite(node.elseStatement)) &&
        _usesLookup(node.expression)) {
      rule.reportAtNode(node.expression);
    }
    super.visitIfStatement(node);
  }

  @override
  void visitVariableDeclaration(VariableDeclaration node) {
    final variable = node.declaredFragment?.element;
    if (variable != null && _usesLookup(node.initializer)) {
      _results.add(variable);
    }
    super.visitVariableDeclaration(node);
  }

  // Track query results, not the affected-row count of the delete itself.
  bool _usesLookup(AstNode? node) {
    if (node == null) return false;
    if (node is SimpleIdentifier) return _results.contains(node.element);
    if (node is MethodInvocation) {
      final name = node.methodName.name;
      // Loading the row itself is not checking for dependent records.
      if (name == 'get$entityName' || name == 'find$entityName') return false;
      if (_lookup.hasMatch(name)) return true;
    }
    return node.childEntities.whereType<AstNode>().any(_usesLookup);
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  final NoRepositoryDeleteGuard rule;

  _Visitor(this.rule);

  @override
  void visitMethodDeclaration(MethodDeclaration node) {
    final name = node.name.lexeme;
    if (name == '_beforeDestroy' ||
        name.startsWith('destroy') ||
        name.startsWith('delete')) {
      final owner = node.thisOrAncestorOfType<ClassDeclaration>();
      final repository = owner?.namePart.typeName.lexeme;
      if (repository == null || !repository.endsWith('Repository')) return;
      final entity = repository.substring(
        0,
        repository.length - 'Repository'.length,
      );
      node.body.accept(_GuardVisitor(rule, entity));
    }
  }
}
