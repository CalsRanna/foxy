import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Every `*_list_page.dart` must use `FoxyListPageLayout` and
/// `FoxyTableSection`.
class ListPageUseStandardLayout extends AnalysisRule {
  static const LintCode code = LintCode(
    'list_page_use_standard_layout',
    'List pages must use both FoxyListPageLayout and FoxyTableSection.',
    correctionMessage:
        'Build the page with FoxyListPageLayout and wrap the table in '
        'FoxyTableSection.',
    severity: DiagnosticSeverity.WARNING,
  );

  ListPageUseStandardLayout()
    : super(
        name: 'list_page_use_standard_layout',
        description:
            'Requires every *_list_page.dart to use FoxyListPageLayout and '
            'FoxyTableSection.',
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
  var hasListPageLayout = false;
  var hasTableSection = false;

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final name = node.constructorName.type.name.lexeme;
    if (name == 'FoxyListPageLayout') hasListPageLayout = true;
    if (name == 'FoxyTableSection') hasTableSection = true;
    super.visitInstanceCreationExpression(node);
  }
}

class _UnitVisitor extends SimpleAstVisitor<void> {
  final ListPageUseStandardLayout rule;

  final RuleContext context;

  _UnitVisitor(this.rule, this.context);

  @override
  void visitCompilationUnit(CompilationUnit node) {
    if (!isListPageFile(currentFilePath(context))) return;

    final collector = _Collector();
    node.accept(collector);
    if (collector.hasListPageLayout && collector.hasTableSection) return;

    final targetClass = node.declarations
        .whereType<ClassDeclaration>()
        .firstOrNull;
    if (targetClass != null) {
      rule.reportAtToken(targetClass.namePart.typeName);
    } else {
      final token = node.beginToken;
      rule.reportAtOffset(token.offset, token.length);
    }
  }
}
