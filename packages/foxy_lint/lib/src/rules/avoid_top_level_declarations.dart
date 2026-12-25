import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';

/// Keep public APIs and shared state in their owning classes. Library-private
/// helpers and constants can live alongside the code that uses them.
class AvoidTopLevelDeclarations extends AnalysisRule {
  static const LintCode code = LintCode(
    'avoid_top_level_declarations',
    'Only private helpers, private constants and entry points may be top-level.',
    correctionMessage: 'Move this declaration into its owning class or make the helper or constant private.',
    severity: DiagnosticSeverity.WARNING,
  );

  AvoidTopLevelDeclarations()
    : super(
        name: 'avoid_top_level_declarations',
        description: 'Keeps public helpers and shared state inside classes.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    registry.addCompilationUnit(this, _Visitor(this, context));
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  static final _excludedPackage = RegExp(
    r'[/\\]packages[/\\](?:foxy_agent|foxy_generator|foxy_lint)[/\\]lib[/\\]',
  );

  final AvoidTopLevelDeclarations rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitCompilationUnit(CompilationUnit node) {
    if (!_isLibPath(context.definingUnit.file.path)) return;
    for (final declaration in node.declarations) {
      if (declaration is FunctionDeclaration) {
        final name = declaration.name.lexeme;
        if (name.startsWith('_') || name == 'main') continue;
        if (name.startsWith('run') && name.endsWith('Worker')) continue;
      } else if (declaration is TopLevelVariableDeclaration) {
        final list = declaration.variables;
        if (list.isConst &&
            list.variables.every((v) => v.name.lexeme.startsWith('_'))) {
          continue;
        }
      } else {
        continue;
      }
      rule.reportAtNode(declaration);
    }
  }

  /// The rule targets the app and data/UI package `lib/` namespaces; tool
  /// packages (`foxy_generator`, `foxy_lint`), `foxy_agent`'s functional API,
  /// and test/tool scripts may use top-level helpers.
  bool _isLibPath(String path) {
    if (_excludedPackage.hasMatch(path)) return false;
    return path.contains('/lib/') || path.contains(r'\lib\');
  }
}
