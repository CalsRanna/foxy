import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Bans explicit `letterSpacing:` arguments in UI source files. Text spacing
/// follows font defaults until a real need for spacing tokens is proven.
class NoLetterSpacing extends AnalysisRule {
  static const LintCode code = LintCode(
    'no_letter_spacing',
    'Do not set letterSpacing explicitly; text spacing follows font defaults.',
    correctionMessage:
        'Remove the letterSpacing argument. Reintroduce spacing tokens only '
        'when a real typography need is proven.',
    severity: DiagnosticSeverity.WARNING,
  );

  NoLetterSpacing()
    : super(
        name: 'no_letter_spacing',
        description:
            'Bans explicit letterSpacing arguments in UI source files.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    registry.addNamedArgument(this, _Visitor(this, context));
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  final NoLetterSpacing rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitNamedArgument(NamedArgument node) {
    final path = currentFilePath(context);
    if (!isUiSourceFile(path) || isFoxyThemeImplementationFile(path)) return;
    if (node.name.lexeme != 'letterSpacing') return;
    rule.reportAtNode(node);
  }
}
