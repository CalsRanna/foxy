import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// State management in Foxy uses `signals` / `signals_flutter`; Provider,
/// Riverpod, and Bloc packages are disallowed.
class NoDisallowedStateManagement extends AnalysisRule {
  static const LintCode code = LintCode(
    'no_disallowed_state_management',
    "State management package '{0}' is disallowed; use signals instead.",
    correctionMessage:
        'Use signals / signals_flutter for reactive state management.',
    severity: DiagnosticSeverity.WARNING,
  );

  NoDisallowedStateManagement()
    : super(
        name: 'no_disallowed_state_management',
        description: 'Bans Provider, Riverpod, and Bloc imports.',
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
      ..addImportDirective(this, visitor)
      ..addExportDirective(this, visitor);
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  static const _disallowedPackages = {
    'bloc',
    'flutter_bloc',
    'flutter_riverpod',
    'provider',
    'riverpod',
  };

  final NoDisallowedStateManagement rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitExportDirective(ExportDirective node) => _check(node);

  @override
  void visitImportDirective(ImportDirective node) => _check(node);

  void _check(NamespaceDirective node) {
    if (isGeneratedFile(currentFilePath(context))) return;
    final rawUri = node.uri.stringValue;
    if (rawUri == null || !rawUri.startsWith('package:')) return;
    final uri = Uri.tryParse(rawUri);
    if (uri == null || uri.pathSegments.isEmpty) return;
    final pkg = uri.pathSegments.first;
    if (_disallowedPackages.contains(pkg)) {
      rule.reportAtNode(node, arguments: [pkg]);
    }
  }
}
