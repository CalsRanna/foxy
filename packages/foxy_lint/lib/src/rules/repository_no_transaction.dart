import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Repositories must never coordinate database transactions; transaction
/// boundaries belong in `use_case/` via `DatabaseTransaction.execute()`.
class RepositoryNoTransaction extends AnalysisRule {
  static const LintCode code = LintCode(
    'repository_no_transaction',
    'Repositories must not coordinate database transactions.',
    correctionMessage:
        'Move transaction coordination to a UseCase using '
        'DatabaseTransaction.execute().',
    severity: DiagnosticSeverity.WARNING,
  );

  RepositoryNoTransaction()
    : super(
        name: 'repository_no_transaction',
        description: 'Bans coordinating database transactions in repositories.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    final visitor = _Visitor(this, context);
    registry
      ..addSimpleIdentifier(this, visitor)
      ..addMethodInvocation(this, visitor);
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  final RepositoryNoTransaction rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitMethodInvocation(MethodInvocation node) {
    if (!_inScope()) return;
    if (node.methodName.name == 'transaction') {
      rule.reportAtNode(node);
    }
  }

  @override
  void visitSimpleIdentifier(SimpleIdentifier node) {
    if (!_inScope()) return;
    if (node.name == 'DatabaseTransaction') {
      rule.reportAtNode(node);
    }
  }

  bool _inScope() {
    final path = currentFilePath(context);
    if (isGeneratedFile(path)) return false;
    return foxyLayerOf(path) == 'repository' || isRepositoryFile(path);
  }
}
