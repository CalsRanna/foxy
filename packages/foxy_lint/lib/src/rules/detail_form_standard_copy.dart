import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Detail form views using `FoxyDetailFormScope` must use the unified save
/// toast and primary section title rather than legacy wording.
class DetailFormStandardCopy extends AnalysisRule {
  static const LintCode code = LintCode(
    'detail_form_standard_copy',
    'Use the standard save toast and primary section title in detail forms.',
    correctionMessage:
        'Use the unified save success toast and primary section title defined '
        'in CONVENTIONS.md.',
    severity: DiagnosticSeverity.WARNING,
  );

  DetailFormStandardCopy()
    : super(
        name: 'detail_form_standard_copy',
        description:
            'Bans legacy save toast and primary section title copy in detail '
            'form views.',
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
  static const _legacySavedSuffix = '\u5df2\u4fdd\u5b58';
  static const _legacySectionTitle = '\u57fa\u7840\u4fe1\u606f';

  final DetailFormStandardCopy rule;

  _Checker(this.rule);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (node.constructorName.type.name.lexeme == 'FoxyFormSection') {
      for (final arg in node.argumentList.arguments) {
        if (arg is NamedArgument &&
            arg.name.lexeme == 'title' &&
            arg.argumentExpression is StringLiteral &&
            (arg.argumentExpression as StringLiteral).stringValue ==
                _legacySectionTitle) {
          rule.reportAtNode(arg);
        }
      }
    }
    super.visitInstanceCreationExpression(node);
  }

  @override
  void visitMethodInvocation(MethodInvocation node) {
    if (node.methodName.name == 'success' &&
        node.target?.toSource() == 'DialogUtil.instance' &&
        node.argumentList.arguments.isNotEmpty) {
      final firstArg = node.argumentList.arguments.first.argumentExpression;
      if (firstArg is StringLiteral) {
        final value = firstArg.stringValue ?? '';
        if (value.endsWith(_legacySavedSuffix)) {
          rule.reportAtNode(firstArg);
        }
      }
    }
    super.visitMethodInvocation(node);
  }
}

class _HasDetailFormScope extends RecursiveAstVisitor<void> {
  var found = false;

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (node.constructorName.type.name.lexeme == 'FoxyDetailFormScope') {
      found = true;
    }
    if (!found) super.visitInstanceCreationExpression(node);
  }
}

class _UnitVisitor extends SimpleAstVisitor<void> {
  final DetailFormStandardCopy rule;

  final RuleContext context;

  _UnitVisitor(this.rule, this.context);

  @override
  void visitCompilationUnit(CompilationUnit node) {
    if (!isPageViewFile(currentFilePath(context))) return;
    final detector = _HasDetailFormScope();
    node.accept(detector);
    if (!detector.found) return;
    node.accept(_Checker(rule));
  }
}
