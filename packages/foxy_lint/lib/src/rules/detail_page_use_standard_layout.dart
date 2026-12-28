import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

const _expectedFirstTab = '\u57fa\u672c\u4fe1\u606f';

/// Checks detail page layout, record key labels and tab presentation.
class DetailPageUseStandardLayout extends AnalysisRule {
  static const LintCode code = LintCode(
    'detail_page_use_standard_layout',
    'Detail pages must {0}.',
    severity: DiagnosticSeverity.WARNING,
  );

  DetailPageUseStandardLayout()
    : super(
        name: 'detail_page_use_standard_layout',
        description:
            'Requires FoxyDetailPageLayout, the standard first tab label and '
            'no SingleChildScrollView wrappers.',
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
  final DetailPageUseStandardLayout rule;
  var hasDetailPageLayout = false;
  var hasValidFirstTab = false;
  AstNode? invalidFirstTabNode;

  _Collector(this.rule);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final type = node.constructorName.type.name.lexeme;
    if (type == 'FoxyDetailPageLayout') {
      hasDetailPageLayout = true;
    } else if (type == 'SingleChildScrollView') {
      rule.reportAtNode(
        node.constructorName,
        arguments: [
          'pass tab views directly to FoxyTab without SingleChildScrollView',
        ],
      );
    }
    super.visitInstanceCreationExpression(node);
  }

  @override
  void visitInterpolationString(InterpolationString node) {
    _checkRecordKey(node, node.value);
  }

  @override
  void visitNamedArgument(NamedArgument node) {
    if (node.name.lexeme == 'tabs') {
      _inspectTabsList(node.argumentExpression);
    }
    super.visitNamedArgument(node);
  }

  @override
  void visitSimpleStringLiteral(SimpleStringLiteral node) {
    _checkRecordKey(node, node.value);
  }

  @override
  void visitVariableDeclaration(VariableDeclaration node) {
    if (node.name.lexeme == 'tabs') {
      final init = node.initializer;
      if (init != null) _inspectTabsList(init);
    }
    super.visitVariableDeclaration(node);
  }

  void _checkRecordKey(AstNode node, String value) {
    if (value.contains('\u00b7') &&
        node.thisOrAncestorOfType<NamedArgument>()?.name.lexeme ==
            'recordKey') {
      rule.reportAtNode(
        node,
        arguments: ['use ":" between record key components'],
      );
    }
  }

  void _inspectTabsList(Expression expr) {
    if (expr is! ListLiteral || expr.elements.isEmpty) return;
    final first = expr.elements.first;
    if (first is InstanceCreationExpression &&
        first.constructorName.type.name.lexeme == 'Text' &&
        first.argumentList.arguments.isNotEmpty) {
      final firstArg = first.argumentList.arguments.first.argumentExpression;
      if (firstArg is StringLiteral &&
              firstArg.stringValue == _expectedFirstTab ||
          firstArg.toSource() == 'context.t.common.basicInfo') {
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

    final collector = _Collector(rule);
    node.accept(collector);

    final targetClass = node.declarations
        .whereType<ClassDeclaration>()
        .firstOrNull;

    if (!collector.hasDetailPageLayout) {
      final token = targetClass?.namePart.typeName ?? node.beginToken;
      rule.reportAtToken(token, arguments: ['use FoxyDetailPageLayout']);
      return;
    }

    if (!collector.hasValidFirstTab) {
      const message = 'label the first tab as "$_expectedFirstTab"';
      if (collector.invalidFirstTabNode != null) {
        rule.reportAtNode(collector.invalidFirstTabNode!, arguments: [message]);
      } else if (targetClass != null) {
        rule.reportAtToken(targetClass.namePart.typeName, arguments: [message]);
      }
    }
  }
}
