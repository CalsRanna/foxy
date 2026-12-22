import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';
import 'package:foxy_lint/src/table_layout.dart';
import 'package:foxy_lint/src/ui_ast.dart';

/// Every `*_list_page.dart` must use `FoxyListPageLayout` and
/// `FoxyTableSection`, wire `pinnedRowCount: 1`, `loading:`, and
/// `queryVersion:` on its `FoxyDataTable`, and use `FoxyStringInput` (text)
/// or `FoxyIntFilterInput` (integer) with `onSubmitted:` for every filter
/// input.
class ListPageUseStandardLayout extends AnalysisRule {
  static const LintCode code = LintCode(
    'list_page_use_standard_layout',
    'List pages must use FoxyListPageLayout, FoxyTableSection, standard '
        'FoxyDataTable wiring, and FoxyStringInput/FoxyIntFilterInput '
        'filters with onSubmitted.',
    correctionMessage:
        'Use FoxyListPageLayout and FoxyTableSection, pass pinnedRowCount: 1, '
        'loading, and queryVersion to FoxyDataTable, and provide '
        'FoxyStringInput (text) or FoxyIntFilterInput (integer) with '
        'onSubmitted for every filter.',
    severity: DiagnosticSeverity.WARNING,
  );

  ListPageUseStandardLayout()
    : super(
        name: 'list_page_use_standard_layout',
        description:
            'Requires every *_list_page.dart to use FoxyListPageLayout, '
            'FoxyTableSection, standard FoxyDataTable props, and '
            'FoxyStringInput/FoxyIntFilterInput filters with onSubmitted.',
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

class _UnitVisitor extends SimpleAstVisitor<void> {
  final ListPageUseStandardLayout rule;

  final RuleContext context;

  _UnitVisitor(this.rule, this.context);

  @override
  void visitCompilationUnit(CompilationUnit node) {
    if (!isListPageFile(currentFilePath(context))) return;

    final collector = ListPageCollector();
    node.accept(collector);
    if (!collector.hasLayout || !collector.hasTableSection) {
      final targetClass = node.declarations
          .whereType<ClassDeclaration>()
          .firstOrNull;
      if (targetClass != null) {
        rule.reportAtToken(targetClass.namePart.typeName);
      } else {
        final token = node.beginToken;
        rule.reportAtOffset(token.offset, token.length);
      }
      return;
    }

    for (final table in collector.dataTables) {
      if (!hasStandardTableArgs(table)) {
        rule.reportAtNode(table.constructorName);
      }
    }

    for (final element in collector.filters) {
      if (!_isValidFilterElement(element)) {
        rule.reportAtNode(element);
      }
    }
  }

  static bool _isValidFilterElement(CollectionElement element) {
    if (element is! InstanceCreationExpression) return false;
    final typeName = element.constructorName.type.name.lexeme;
    if (typeName != 'FoxyStringInput' && typeName != 'FoxyIntFilterInput') {
      return false;
    }
    return namedArgument(element, 'onSubmitted') != null;
  }
}
