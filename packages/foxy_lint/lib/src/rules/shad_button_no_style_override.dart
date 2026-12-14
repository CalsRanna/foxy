import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Prevents ad-hoc `hoverBackgroundColor:` or `padding:` overrides on
/// `ShadButton` in UI source files.
class ShadButtonNoStyleOverride extends AnalysisRule {
  static const LintCode code = LintCode(
    'shad_button_no_style_override',
    'Avoid overriding hoverBackgroundColor or padding on ShadButton.',
    correctionMessage:
        'Rely on FoxyTheme button themes and ShadButtonSize for hover '
        'backgrounds and padding, and use FoxyIconButton for icon buttons.',
    severity: DiagnosticSeverity.WARNING,
  );

  ShadButtonNoStyleOverride()
    : super(
        name: 'shad_button_no_style_override',
        description:
            'Bans hoverBackgroundColor and padding overrides on ShadButton '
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
  final ShadButtonNoStyleOverride rule;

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
      if (name == 'hoverBackgroundColor' || name == 'padding') {
        rule.reportAtNode(arg);
      }
    }
  }
}
