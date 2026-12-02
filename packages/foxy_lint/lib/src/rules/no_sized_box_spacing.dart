import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Bans single-axis numeric `SizedBox(width: N)` / `SizedBox(height: N)`
/// without a `child:` in UI source files; use `Row`/`Column`/`Wrap` `spacing:`
/// or `runSpacing:` instead.
class NoSizedBoxSpacing extends AnalysisRule {
  static const LintCode code = LintCode(
    'no_sized_box_spacing',
    'Do not use SizedBox for element spacing.',
    correctionMessage:
        'Use Row/Column/Wrap spacing or runSpacing with FoxySpacing tokens '
        'instead.',
    severity: DiagnosticSeverity.WARNING,
  );

  NoSizedBoxSpacing()
    : super(
        name: 'no_sized_box_spacing',
        description:
            'Bans single-axis childless SizedBox with numeric width/height '
            'used as spacing.',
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
  final NoSizedBoxSpacing rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (!isUiSourceFile(currentFilePath(context))) return;
    if (node.constructorName.type.name.lexeme != 'SizedBox' ||
        node.constructorName.name != null) {
      return;
    }

    Expression? widthExpr;
    Expression? heightExpr;
    var hasChild = false;

    for (final arg in node.argumentList.arguments) {
      if (arg is! NamedArgument) continue;
      switch (arg.name.lexeme) {
        case 'child':
          hasChild = true;
        case 'width':
          widthExpr = arg.argumentExpression;
        case 'height':
          heightExpr = arg.argumentExpression;
      }
    }

    if (hasChild) return;
    final hasWidth = widthExpr != null;
    final hasHeight = heightExpr != null;
    if (hasWidth == hasHeight) return;

    final singleAxis = widthExpr ?? heightExpr!;
    if (singleAxis is IntegerLiteral || singleAxis is DoubleLiteral) {
      rule.reportAtNode(node);
    }
  }
}
