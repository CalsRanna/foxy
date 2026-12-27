import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// `FoxyButton`/`ShadButton` disabling must use `enabled:` rather than passing
/// a conditional `null` to `onPressed:`.
class ShadButtonUseEnabled extends AnalysisRule {
  static const LintCode code = LintCode(
    'shad_button_use_enabled',
    'Disable FoxyButton/ShadButton with enabled: instead of conditional null onPressed.',
    correctionMessage:
        'Pass enabled: <condition> and keep onPressed non-null so disabled '
        'visuals and cursors stay consistent.',
    severity: DiagnosticSeverity.WARNING,
  );

  ShadButtonUseEnabled()
    : super(
        name: 'shad_button_use_enabled',
        description:
            'Requires FoxyButton/ShadButton disabling to use enabled: instead '
            'of conditional null onPressed.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    registry.addInstanceCreationExpression(this, _Visitor(this, context));
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  final ShadButtonUseEnabled rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (!isUiSourceFile(currentFilePath(context))) return;
    final typeName = node.constructorName.type.name.lexeme;
    if (typeName != 'FoxyButton' && typeName != 'ShadButton') return;

    for (final arg in node.argumentList.arguments) {
      if (arg is! NamedArgument || arg.name.lexeme != 'onPressed') continue;
      if (_isConditionalNull(arg.argumentExpression)) {
        rule.reportAtNode(arg);
      }
    }
  }

  bool _isConditionalNull(Expression expr) {
    var current = expr;
    while (current is ParenthesizedExpression) {
      current = current.expression;
    }
    if (current is! ConditionalExpression) return false;
    return current.thenExpression is NullLiteral ||
        current.elseExpression is NullLiteral;
  }
}
