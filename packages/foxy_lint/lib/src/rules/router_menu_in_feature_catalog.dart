import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Every data-module `RouterMenu` entry must exist in the generated
/// `foxy_feature_catalog.g.dart` so the agent feature-discovery and table
/// coverage tools stay synchronized with registered pages.
class RouterMenuInFeatureCatalog extends AnalysisRule {
  static const LintCode code = LintCode(
    'router_menu_in_feature_catalog',
    "RouterMenu.{0} is missing from generated FoxyFeatureCatalog.modules.",
    correctionMessage:
        'Ensure its ListPage follows Foxy conventions and regenerate '
        'foxy_feature_catalog.g.dart with build_runner.',
    severity: DiagnosticSeverity.WARNING,
  );

  RouterMenuInFeatureCatalog()
    : super(
        name: 'router_menu_in_feature_catalog',
        description:
            'Requires every data RouterMenu entry to appear in generated '
            'FoxyFeatureCatalog.modules.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    registry.addEnumDeclaration(this, _EnumVisitor(this, context));
  }
}

class _EnumVisitor extends SimpleAstVisitor<void> {
  static const _shellMenus = {
    'dashboard',
    'integrityCheck',
    'agent',
    'more',
    'setting',
  };

  static final _moduleKeyPattern = RegExp(
    r"'([A-Za-z_][A-Za-z0-9_]*)'\s*:\s*FoxyFeatureModule\(",
  );

  final RouterMenuInFeatureCatalog rule;

  final RuleContext context;

  _EnumVisitor(this.rule, this.context);

  @override
  void visitEnumDeclaration(EnumDeclaration node) {
    final path = normalizePath(currentFilePath(context));
    if (!path.endsWith('/router_menu.dart') && path != 'router_menu.dart') {
      return;
    }
    if (node.namePart.typeName.lexeme != 'RouterMenu') return;

    final catalogFile = context.definingUnit.file.parent.parent
        .getFolder('catalog')
        .getFile('foxy_feature_catalog.g.dart');
    if (!catalogFile.exists) return;

    final catalogSource = catalogFile.readAsStringSync();
    final catalogKeys = {
      for (final match in _moduleKeyPattern.allMatches(catalogSource))
        match.group(1)!,
    };

    for (final constant in node.body.constants) {
      final name = constant.name.lexeme;
      if (_shellMenus.contains(name)) continue;
      if (!catalogKeys.contains(name)) {
        rule.reportAtToken(constant.name, arguments: [name]);
      }
    }
  }
}
