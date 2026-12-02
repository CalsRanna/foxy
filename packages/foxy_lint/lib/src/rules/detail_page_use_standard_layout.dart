import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Detail pages (`*_detail_page.dart`) must use `FoxyDetailPageLayout` and
/// label their first tab as basic info (`\u57fa\u672c\u4fe1\u606f`).
class DetailPageUseStandardLayout extends AnalysisRule {
  static const LintCode code = LintCode(
    'detail_page_use_standard_layout',
    'Detail pages must use FoxyDetailPageLayout and label the first tab as '
        'basic info.',
    correctionMessage:
        'Build the page with FoxyDetailPageLayout and ensure the first tab is '
        'Text(\'\\u57fa\\u672c\\u4fe1\\u606f\').',
    severity: DiagnosticSeverity.WARNING,
  );

  DetailPageUseStandardLayout()
    : super(
        name: 'detail_page_use_standard_layout',
        description:
            'Requires detail pages to use FoxyDetailPageLayout and name the '
            'first tab with the standard basic-info label.',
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

class _Collector extends RecursiveAstVisitor<void> {
  static const _expectedFirstTab = '\u57fa\u672c\u4fe1\u606f';

  var hasDetailPageLayout = false;
  var hasValidFirstTab = false;
  AstNode? invalidFirstTabNode;

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (node.constructorName.type.name.lexeme == 'FoxyDetailPageLayout') {
      hasDetailPageLayout = true;
    }
    super.visitInstanceCreationExpression(node);
  }

  @override
  void visitNamedArgument(NamedArgument node) {
    if (node.name.lexeme == 'tabs') {
      _inspectTabsList(node.argumentExpression);
    }
    super.visitNamedArgument(node);
  }

  @override
  void visitVariableDeclaration(VariableDeclaration node) {
    if (node.name.lexeme == 'tabs') {
      final init = node.initializer;
      if (init != null) _inspectTabsList(init);
    }
    super.visitVariableDeclaration(node);
  }

  void _inspectTabsList(Expression expr) {
    if (expr is! ListLiteral || expr.elements.isEmpty) return;
    final first = expr.elements.first;
    if (first is InstanceCreationExpression &&
        first.constructorName.type.name.lexeme == 'Text' &&
        first.argumentList.arguments.isNotEmpty) {
      final firstArg = first.argumentList.arguments.first.argumentExpression;
      if (firstArg is StringLiteral &&
          firstArg.stringValue == _expectedFirstTab) {
        hasValidFirstTab = true;
        return;
      }
    }
    invalidFirstTabNode ??= first;
  }
}

class _UnitVisitor extends SimpleAstVisitor<void> {
  final DetailPageUseStandardLayout rule;

  final RuleContext context;

  _UnitVisitor(this.rule, this.context);

  @override
  void visitCompilationUnit(CompilationUnit node) {
    if (!isDetailPageFile(currentFilePath(context))) return;

    final collector = _Collector();
    node.accept(collector);

    final targetClass = node.declarations
        .whereType<ClassDeclaration>()
        .firstOrNull;

    if (!collector.hasDetailPageLayout) {
      if (targetClass != null) {
        rule.reportAtToken(targetClass.namePart.typeName);
      } else {
        final token = node.beginToken;
        rule.reportAtOffset(token.offset, token.length);
      }
      return;
    }

    if (!collector.hasValidFirstTab) {
      if (collector.invalidFirstTabNode != null) {
        rule.reportAtNode(collector.invalidFirstTabNode!);
      } else if (targetClass != null) {
        rule.reportAtToken(targetClass.namePart.typeName);
      }
    }
  }
}
