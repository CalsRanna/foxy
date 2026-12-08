import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// UI source files must not define or instantiate inline alert/warning banners
/// (`ShadAlert`, `MaterialBanner`, or `*Banner` widgets).
class NoInlineBanner extends AnalysisRule {
  static const LintCode code = LintCode(
    'no_inline_banner',
    'Inline alert, warning, or info banners are disallowed in Foxy UI.',
    correctionMessage:
        'Remove the inline banner. Blocking errors must use '
        'DialogUtil.instance.error; do not add non-actionable warning banners '
        'above pages, forms, or tables.',
    severity: DiagnosticSeverity.WARNING,
  );

  NoInlineBanner()
    : super(
        name: 'no_inline_banner',
        description:
            'Bans inline alert, warning, and info banner widgets in UI code.',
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
      ..addClassDeclaration(this, visitor)
      ..addInstanceCreationExpression(this, visitor);
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  static const _bannedTypes = {'ShadAlert', 'MaterialBanner'};

  final NoInlineBanner rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitClassDeclaration(ClassDeclaration node) {
    if (!isUiSourceFile(currentFilePath(context))) return;
    final token = node.namePart.typeName;
    if (_isDisallowedBannerName(token.lexeme)) {
      rule.reportAtToken(token);
    }
  }

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (!isUiSourceFile(currentFilePath(context))) return;
    final name = node.constructorName.type.name.lexeme;
    if (_isDisallowedBannerName(name)) {
      rule.reportAtNode(node.constructorName);
    }
  }

  bool _isDisallowedBannerName(String name) {
    return _bannedTypes.contains(name) || name.endsWith('Banner');
  }
}
