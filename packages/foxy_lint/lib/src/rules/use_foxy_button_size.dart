import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Enforces `ShadButton` sizing discipline in UI source files:
/// - `height:` must never be passed (use `ShadButtonSize` for text buttons or
///   `FoxyIconButton` for icon-only buttons).
/// - `width:` is only allowed when set to `double.infinity`.
class UseFoxyButtonSize extends AnalysisRule {
  static const LintCode code = LintCode(
    'use_foxy_button_size',
    'Do not pass manual width or height to ShadButton.',
    correctionMessage:
        'Use default regular (36px) or ShadButtonSize.sm (32px) for text '
        'buttons, width: double.infinity for full-width buttons, or '
        'FoxyIconButton for fixed-size icon buttons.',
    severity: DiagnosticSeverity.WARNING,
  );

  UseFoxyButtonSize()
    : super(
        name: 'use_foxy_button_size',
        description:
            'Bans manual height and non-infinity width arguments on ShadButton '
            'outside FoxyTheme and FoxyIconButton.',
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
  final UseFoxyButtonSize rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final path = currentFilePath(context);
    if (!isUiSourceFile(path) ||
        isFoxyThemeImplementationFile(path) ||
        isFoxyIconButtonImplementationFile(path)) {
      return;
    }
    if (node.constructorName.type.name.lexeme != 'ShadButton') return;

    for (final arg in node.argumentList.arguments) {
      if (arg is! NamedArgument) continue;
      final name = arg.name.lexeme;
      if (name == 'height') {
        rule.reportAtNode(arg);
      } else if (name == 'width' &&
          !_isDoubleInfinity(arg.argumentExpression)) {
        rule.reportAtNode(arg);
      }
    }
  }

  bool _isDoubleInfinity(Expression expression) {
    var current = expression;
    while (current is ParenthesizedExpression) {
      current = current.expression;
    }
    return current is PrefixedIdentifier &&
        current.prefix.name == 'double' &&
        current.identifier.name == 'infinity';
  }
}
