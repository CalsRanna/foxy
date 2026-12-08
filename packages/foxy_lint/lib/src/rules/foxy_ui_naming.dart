import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';
import 'package:path/path.dart' as p;

/// Files in `foxy_ui` must start with `foxy_`, public classes must start
/// with `Foxy`, and private classes must start with `_Foxy` (including tests).
class FoxyUiNaming extends AnalysisRule {
  static const LintCode code = LintCode(
    'foxy_ui_naming',
    "foxy_ui symbol or file '{0}' must use the Foxy naming prefix.",
    correctionMessage:
        'Prefix file names with foxy_, public classes with Foxy, and private '
        'classes with _Foxy.',
    severity: DiagnosticSeverity.WARNING,
  );

  FoxyUiNaming()
    : super(
        name: 'foxy_ui_naming',
        description:
            'Enforces foxy_ file prefixes and Foxy/_Foxy class prefixes in '
            'foxy_ui.',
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
      ..addCompilationUnit(this, visitor)
      ..addClassDeclaration(this, visitor);
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  final FoxyUiNaming rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitClassDeclaration(ClassDeclaration node) {
    final path = currentFilePath(context);
    if (!isFoxyUiPackageFile(path) || isGeneratedFile(path)) return;

    final token = node.namePart.typeName;
    final name = token.lexeme;
    final valid = name.startsWith('_')
        ? name.startsWith('_Foxy')
        : name.startsWith('Foxy');
    if (!valid) {
      rule.reportAtToken(token, arguments: [name]);
    }
  }

  @override
  void visitCompilationUnit(CompilationUnit node) {
    final path = currentFilePath(context);
    if (!isFoxyUiPackageFile(path) || isGeneratedFile(path)) return;

    final baseName = p.basename(path);
    if (!baseName.startsWith('foxy_')) {
      final token = node.beginToken;
      rule.reportAtOffset(
        token.offset,
        token.length > 0 ? token.length : 0,
        arguments: [baseName],
      );
    }
  }
}
