import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/token.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Prevents UI pages and widgets from branching on light/dark brightness
/// directly; semantic colors and tokens belong in `FoxyTheme`.
class NoPageBrightnessBranch extends AnalysisRule {
  static const LintCode code = LintCode(
    'no_page_brightness_branch',
    'Avoid branching on light/dark brightness in UI code.',
    correctionMessage:
        'Use FoxyTheme semantic colors and alpha tokens instead of checking '
        'isDark or comparing against Brightness.dark/light.',
    severity: DiagnosticSeverity.WARNING,
  );

  NoPageBrightnessBranch()
    : super(
        name: 'no_page_brightness_branch',
        description:
            'Bans direct isDark checks and Brightness.dark/light comparisons '
            'in UI source files outside FoxyTheme and FoxyApp.',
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
      ..addBinaryExpression(this, visitor)
      ..addPrefixedIdentifier(this, visitor)
      ..addPropertyAccess(this, visitor);
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  final NoPageBrightnessBranch rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitBinaryExpression(BinaryExpression node) {
    if (!_isScoped()) return;
    final op = node.operator.type;
    if (op != TokenType.EQ_EQ && op != TokenType.BANG_EQ) return;
    if (_isBrightnessLiteral(node.leftOperand) ||
        _isBrightnessLiteral(node.rightOperand)) {
      rule.reportAtNode(node);
    }
  }

  @override
  void visitPrefixedIdentifier(PrefixedIdentifier node) {
    if (!_isScoped()) return;
    if (node.identifier.name == 'isDark') {
      rule.reportAtNode(node);
    }
  }

  @override
  void visitPropertyAccess(PropertyAccess node) {
    if (!_isScoped()) return;
    if (node.propertyName.name == 'isDark') {
      rule.reportAtNode(node);
    }
  }

  bool _isBrightnessLiteral(Expression expression) {
    return expression is PrefixedIdentifier &&
        expression.prefix.name == 'Brightness' &&
        (expression.identifier.name == 'dark' ||
            expression.identifier.name == 'light');
  }

  bool _isScoped() {
    final path = currentFilePath(context);
    if (!isUiSourceFile(path) || isFoxyThemeImplementationFile(path)) {
      return false;
    }
    return !normalizePath(path).endsWith('/lib/app/foxy_app.dart');
  }
}
