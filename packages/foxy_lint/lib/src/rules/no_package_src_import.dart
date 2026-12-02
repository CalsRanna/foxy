import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Bans cross-package imports or exports targeting private `src/` paths of
/// encapsulated workspace packages.
class NoPackageSrcImport extends AnalysisRule {
  static const LintCode code = LintCode(
    'no_package_src_import',
    "Do not import private 'src/' API from package '{0}'.",
    correctionMessage:
        "Import the package's public entrypoint "
        "'package:{0}/{0}.dart' instead.",
    severity: DiagnosticSeverity.WARNING,
  );

  NoPackageSrcImport()
    : super(
        name: 'no_package_src_import',
        description:
            'Bans importing private src/ libraries of encapsulated workspace '
            'packages from outside the package.',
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
  static const _encapsulatedPackages = {
    'foxy_agent',
    'foxy_annotation',
    'foxy_game_definition',
    'foxy_game_file',
    'foxy_widget',
  };

  final NoPackageSrcImport rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitExportDirective(ExportDirective node) => _check(node);

  @override
  void visitImportDirective(ImportDirective node) => _check(node);

  void _check(NamespaceDirective node) {
    final path = currentFilePath(context);
    if (isGeneratedFile(path)) return;

    final rawUri = node.uri.stringValue;
    if (rawUri == null || !rawUri.startsWith('package:')) return;
    final uri = Uri.tryParse(rawUri);
    if (uri == null || uri.pathSegments.length < 2) return;

    final targetPackage = uri.pathSegments.first;
    if (!_encapsulatedPackages.contains(targetPackage)) return;
    if (uri.pathSegments[1] != 'src') return;

    final currentPackage = packageNameOf(path);
    if (currentPackage == targetPackage) return;

    rule.reportAtNode(node, arguments: [targetPackage]);
  }
}
