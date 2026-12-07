import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Pages must use centralized delegates from `FoxyLocalePickerDelegates`
/// instead of constructing inline locale editor delegates, so
/// `FoxyFeatureCatalogGenerator` discovers every editable locale table.
class LocalePickerUseCentralDelegates extends AnalysisRule {
  static const LintCode code = LintCode(
    'locale_picker_use_central_delegates',
    'Register locale editor delegates in FoxyLocalePickerDelegates instead of '
        'constructing them inline in page files.',
    correctionMessage:
        'Add a getter to FoxyLocalePickerDelegates and pass it to '
        'FoxyLocalePicker.',
    severity: DiagnosticSeverity.WARNING,
  );

  LocalePickerUseCentralDelegates()
    : super(
        name: 'locale_picker_use_central_delegates',
        description:
            'Requires page locale pickers to use FoxyLocalePickerDelegates.',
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
  static const _delegateClasses = {
    'DatabaseLocaleEditorDelegate',
    'CompositeKeyLocaleEditorDelegate',
    'DbcLocaleFieldEditorDelegate',
  };

  final LocalePickerUseCentralDelegates rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final path = currentFilePath(context);
    if (!isFoxyPackageLibFile(path) || isTestFile(path)) return;
    final layer = foxyLayerOf(path);
    final role = foxyRoleOf(path);
    if (layer != null && layer != 'page') return;
    if (role != null && role != 'page') return;

    final typeName = node.constructorName.type.name.lexeme;
    if (_delegateClasses.contains(typeName)) {
      rule.reportAtNode(node.constructorName);
      return;
    }

    if (typeName == 'FoxyLocalePicker') {
      for (final arg in node.argumentList.arguments) {
        if (arg is NamedArgument && arg.name.lexeme == 'delegate') {
          if (arg.argumentExpression is InstanceCreationExpression) {
            rule.reportAtNode(arg.argumentExpression);
          }
        }
      }
    }
  }
}
