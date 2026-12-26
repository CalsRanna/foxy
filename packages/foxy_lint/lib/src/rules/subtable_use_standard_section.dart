import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';
import 'package:foxy_lint/src/table_layout.dart';

/// Sub-table views (`*_view.dart` containing `FoxyDataTable`) must use
/// `FoxyTableSection(card: false, ...)` with `loading:` and `queryVersion:`.
class SubtableUseStandardSection extends AnalysisRule {
  static const LintCode code = LintCode(
    'subtable_use_standard_section',
    'Sub-table views must use FoxyTableSection(card: false) with '
        'loading and queryVersion.',
    correctionMessage:
        'Wrap FoxyDataTable in FoxyTableSection(card: false, ...) and pass '
        'loading and queryVersion.',
    severity: DiagnosticSeverity.WARNING,
  );

  SubtableUseStandardSection()
    : super(
        name: 'subtable_use_standard_section',
        description:
            'Requires sub-table views to pin toolbars and headers using '
            'FoxyTableSection(card: false), loading and '
            'queryVersion.',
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
  final dataTables = <InstanceCreationExpression>[];
  final tableSections = <InstanceCreationExpression>[];

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final name = node.constructorName.type.name.lexeme;
    if (name == 'FoxyDataTable') {
      dataTables.add(node);
    } else if (name == 'FoxyTableSection') {
      tableSections.add(node);
    }
    super.visitInstanceCreationExpression(node);
  }
}

class _UnitVisitor extends SimpleAstVisitor<void> {
  final SubtableUseStandardSection rule;

  final RuleContext context;

  _UnitVisitor(this.rule, this.context);

  @override
  void visitCompilationUnit(CompilationUnit node) {
    if (!isPageViewFile(currentFilePath(context))) return;

    final collector = _Collector();
    node.accept(collector);
    if (collector.dataTables.isEmpty) return;

    final hasFlatSection = collector.tableSections.any((section) {
      return section.argumentList.arguments.any(
        (arg) =>
            arg is NamedArgument &&
            arg.name.lexeme == 'card' &&
            arg.argumentExpression is BooleanLiteral &&
            !(arg.argumentExpression as BooleanLiteral).value,
      );
    });

    if (!hasFlatSection) {
      if (collector.tableSections.isNotEmpty) {
        rule.reportAtNode(collector.tableSections.first.constructorName);
      } else {
        rule.reportAtNode(collector.dataTables.first.constructorName);
      }
    }

    for (final table in collector.dataTables) {
      if (!hasStandardTableArgs(table)) {
        rule.reportAtNode(table.constructorName);
      }
    }
  }
}
