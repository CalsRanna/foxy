import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Table delete and copy confirmations via `DialogUtil.instance.confirm` must
/// use the project's standard confirmation descriptions.
class TableStandardConfirmCopy extends AnalysisRule {
  static const LintCode code = LintCode(
    'table_standard_confirm_copy',
    'Use the standard delete or copy confirmation description.',
    correctionMessage:
        'Use the standard confirmation description for delete/copy record '
        'dialogs defined in CONVENTIONS.md.',
    severity: DiagnosticSeverity.WARNING,
  );

  TableStandardConfirmCopy()
    : super(
        name: 'table_standard_confirm_copy',
        description:
            'Enforces standard delete/copy confirmation copy in table pages '
            'and views.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    registry.addCompilationUnit(this, _UnitVisitor(this, context));
  }
}

class _Checker extends RecursiveAstVisitor<void> {
  static const _expectedDescriptions = {
    '\u786e\u8ba4\u5220\u9664':
        '\u786e\u5b9a\u8981\u5220\u9664\u8fd9\u6761\u8bb0\u5f55\u5417\uff1f'
        '\u6b64\u64cd\u4f5c\u4e0d\u53ef\u64a4\u9500\u3002',
    '\u786e\u8ba4\u590d\u5236':
        '\u786e\u5b9a\u8981\u590d\u5236\u8fd9\u6761\u8bb0\u5f55\u5417\uff1f',
  };

  final TableStandardConfirmCopy rule;

  _Checker(this.rule);

  @override
  void visitMethodInvocation(MethodInvocation node) {
    if (node.methodName.name == 'confirm' &&
        node.target?.toSource() == 'DialogUtil.instance') {
      String? title;
      NamedArgument? descriptionArg;
      for (final arg in node.argumentList.arguments) {
        if (arg is! NamedArgument) continue;
        if (arg.name.lexeme == 'title' &&
            arg.argumentExpression is StringLiteral) {
          title = (arg.argumentExpression as StringLiteral).stringValue;
        } else if (arg.name.lexeme == 'description') {
          descriptionArg = arg;
        }
      }
      final expected = _expectedDescriptions[title];
      if (expected != null) {
        final actual = descriptionArg?.argumentExpression is StringLiteral
            ? (descriptionArg!.argumentExpression as StringLiteral).stringValue
            : null;
        if (actual != expected) {
          rule.reportAtNode(descriptionArg ?? node);
        }
      }
    }
    super.visitMethodInvocation(node);
  }
}

class _HasDataTable extends RecursiveAstVisitor<void> {
  var found = false;

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (node.constructorName.type.name.lexeme == 'FoxyDataTable') {
      found = true;
    }
    if (!found) super.visitInstanceCreationExpression(node);
  }
}

class _UnitVisitor extends SimpleAstVisitor<void> {
  final TableStandardConfirmCopy rule;

  final RuleContext context;

  _UnitVisitor(this.rule, this.context);

  @override
  void visitCompilationUnit(CompilationUnit node) {
    final path = currentFilePath(context);
    if (!isListPageFile(path) && !isPageViewFile(path)) return;
    final detector = _HasDataTable();
    node.accept(detector);
    if (!detector.found) return;
    node.accept(_Checker(rule));
  }
}
