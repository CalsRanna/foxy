import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Keeps button appearance and dimensions in the theme and size presets.
class ShadButtonNoStyleOverride extends AnalysisRule {
  static const LintCode code = LintCode(
    'shad_button_no_style_override',
    'Avoid overriding {0} on FoxyButton or ShadButton.',
    correctionMessage:
        'Use FoxyTheme and FoxyButtonSize for text buttons, width: '
        'double.infinity for full width, or FoxyIconButton for icon buttons.',
    severity: DiagnosticSeverity.WARNING,
  );

  ShadButtonNoStyleOverride()
    : super(
        name: 'shad_button_no_style_override',
        description:
            'Bans style and size overrides on FoxyButton/ShadButton '
            'outside FoxyTheme, FoxyButton, and FoxyIconButton.',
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
  final ShadButtonNoStyleOverride rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final path = currentFilePath(context);
    if (!isUiSourceFile(path) ||
        isFoxyThemeImplementationFile(path) ||
        isFoxyButtonImplementationFile(path) ||
        isFoxyIconButtonImplementationFile(path)) {
      return;
    }
    final typeName = node.constructorName.type.name.lexeme;
    if (typeName != 'FoxyButton' && typeName != 'ShadButton') return;

    for (final arg in node.argumentList.arguments) {
      if (arg is! NamedArgument) continue;
      final name = arg.name.lexeme;
      if (name == 'hoverBackgroundColor' ||
          name == 'padding' ||
          name == 'height' ||
          (name == 'width' && !_isDoubleInfinity(arg.argumentExpression))) {
        rule.reportAtNode(arg, arguments: [name]);
      }
    }
  }

  bool _isDoubleInfinity(Expression expression) {
    final value = expression.unParenthesized;
    return value is PrefixedIdentifier &&
        value.prefix.name == 'double' &&
        value.identifier.name == 'infinity';
  }
}
