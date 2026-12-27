import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Bans Material/Cupertino buttons and bare `ShadButton`/`ShadIconButton`
/// widgets in UI source files.
class NoDisallowedButton extends AnalysisRule {
  static const LintCode code = LintCode(
    'no_disallowed_button',
    "Disallowed button widget or variant '{0}'.",
    correctionMessage:
        'Use FoxyButton (primary/outline/ghost/destructive) for text buttons, '
        'FoxyIconButton for icon-only buttons, or FoxySegmentedControl for '
        'segmented switches.',
    severity: DiagnosticSeverity.WARNING,
  );

  static const _bannedTypes = {
    'CupertinoButton',
    'ElevatedButton',
    'FilledButton',
    'FloatingActionButton',
    'IconButton',
    'MaterialButton',
    'OutlinedButton',
    'RawMaterialButton',
    'ShadButton',
    'ShadIconButton',
    'TextButton',
  };

  NoDisallowedButton()
    : super(
        name: 'no_disallowed_button',
        description:
            'Bans Material/Cupertino button widgets and bare '
            'ShadButton/ShadIconButton in UI source files.',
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
  final NoDisallowedButton rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final path = currentFilePath(context);
    if (!isUiSourceFile(path) ||
        isFoxyButtonImplementationFile(path) ||
        isFoxyIconButtonImplementationFile(path)) {
      return;
    }

    final typeName = node.constructorName.type.name.lexeme;
    if (NoDisallowedButton._bannedTypes.contains(typeName)) {
      final ctorName = node.constructorName.name?.name;
      final label = typeName == 'ShadButton' && ctorName != null
          ? '$typeName.$ctorName'
          : typeName;
      rule.reportAtNode(node.constructorName, arguments: [label]);
    }
  }
}
