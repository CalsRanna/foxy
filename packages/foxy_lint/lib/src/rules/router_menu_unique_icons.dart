import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Every `RouterMenu` enum constant must declare a distinct `icon:` so
/// collapsed sidebar icons remain unambiguous across modules.
class RouterMenuUniqueIcons extends AnalysisRule {
  static const LintCode code = LintCode(
    'router_menu_unique_icons',
    'RouterMenu entries must use distinct sidebar icons.',
    correctionMessage:
        'Pick a Lucide icon that is not already assigned to another '
        'RouterMenu entry.',
    severity: DiagnosticSeverity.WARNING,
  );

  RouterMenuUniqueIcons()
    : super(
        name: 'router_menu_unique_icons',
        description:
            'Requires every RouterMenu enum constant to declare a unique icon.',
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
  final RouterMenuUniqueIcons rule;

  final RuleContext context;

  _EnumVisitor(this.rule, this.context);

  @override
  void visitEnumDeclaration(EnumDeclaration node) {
    final path = normalizePath(currentFilePath(context));
    if (!path.endsWith('/router_menu.dart') && path != 'router_menu.dart') {
      return;
    }
    if (node.namePart.typeName.lexeme != 'RouterMenu') return;

    final seenIcons = <String>{};
    for (final constant in node.body.constants) {
      final args = constant.arguments?.argumentList.arguments;
      if (args == null) continue;
      for (final arg in args) {
        if (arg is NamedArgument && arg.name.lexeme == 'icon') {
          final iconKey = arg.argumentExpression.toSource().replaceAll(
            RegExp(r'\s+'),
            '',
          );
          if (!seenIcons.add(iconKey)) {
            rule.reportAtNode(arg);
          }
        }
      }
    }
  }
}
