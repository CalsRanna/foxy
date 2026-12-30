import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// UI, ViewModel, entity, and picker code must not reference
/// `FoxyTexts.chinese` directly.
///
/// Display code should resolve text through `context.t`, accept an explicit
/// `FoxyTexts` parameter, or carry a `FoxyMessage` to the display boundary.
/// Canonical Chinese usages for LLM tools, prompts, and persisted database
/// snapshots live in non-UI roles (`tool`, `storage`, `repository`,
/// `use_case`, `model`, `app/router`, `app/catalog`).
class NoHardcodedChineseTexts extends AnalysisRule {
  static const LintCode code = LintCode(
    'no_hardcoded_chinese_texts',
    'UI, ViewModel, entity, and picker code must not reference '
        'FoxyTexts.chinese directly.',
    correctionMessage:
        'Read FoxyTexts from context.t, accept a FoxyTexts parameter, or pass '
        'a FoxyMessage to resolve at the display boundary.',
    severity: DiagnosticSeverity.WARNING,
  );

  static const _restrictedRoles = {
    'page',
    'shared/ui',
    'view_model',
    'entity',
    'picker',
  };

  NoHardcodedChineseTexts()
    : super(
        name: 'no_hardcoded_chinese_texts',
        description:
            'UI, ViewModel, entity, and picker code must not reference '
            'FoxyTexts.chinese directly.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    final path = currentFilePath(context);
    if (!_isScopedFile(path)) return;
    final visitor = _Visitor(this);
    registry
      ..addPrefixedIdentifier(this, visitor)
      ..addPropertyAccess(this, visitor);
  }

  static bool _isScopedFile(String path) {
    if (isGeneratedFile(path) || isTestFile(path)) return false;
    final pkg = packageNameOf(path);
    if (pkg != null && pkg != 'foxy') return false;
    final normalized = normalizePath(path);
    if (normalized.endsWith('/lib/shared/ui/foxy_text_scope.dart')) {
      return false;
    }
    final role = foxyRoleOf(path);
    if (role != null && _restrictedRoles.contains(role)) return true;
    return isViewModelFile(path) || isEntityFile(path);
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  final NoHardcodedChineseTexts rule;

  _Visitor(this.rule);

  @override
  void visitPrefixedIdentifier(PrefixedIdentifier node) {
    if (node.prefix.name == 'FoxyTexts' && node.identifier.name == 'chinese') {
      rule.reportAtNode(node);
    }
  }

  @override
  void visitPropertyAccess(PropertyAccess node) {
    if (node.propertyName.name != 'chinese') return;
    final target = node.target;
    final targetName = switch (target) {
      SimpleIdentifier() => target.name,
      PrefixedIdentifier() => target.identifier.name,
      _ => null,
    };
    if (targetName == 'FoxyTexts') {
      rule.reportAtNode(node);
    }
  }
}
