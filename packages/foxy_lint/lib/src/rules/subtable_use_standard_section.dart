import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Sub-table views (`*_view.dart` containing `FoxyDataTable`) must use
/// `FoxyTableSection(card: false, ...)` with `pinnedRowCount: 1`, `loading:`,
/// and `queryVersion:`, and must not set `shrinkWrap: true`.
class SubtableUseStandardSection extends AnalysisRule {
  static const LintCode code = LintCode(
    'subtable_use_standard_section',
    'Sub-table views must use FoxyTableSection(card: false) with '
        'pinnedRowCount: 1, loading, and queryVersion, without shrinkWrap: '
        'true.',
    correctionMessage:
        'Wrap FoxyDataTable in FoxyTableSection(card: false, ...), pass '
        'pinnedRowCount: 1, loading, and queryVersion, and remove '
        'shrinkWrap: true.',
    severity: DiagnosticSeverity.WARNING,
  );

  SubtableUseStandardSection()
    : super(
        name: 'subtable_use_standard_section',
        description:
            'Requires sub-table views to pin toolbars and headers using '
            'FoxyTableSection(card: false), pinnedRowCount: 1, loading, and '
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
  final shrinkWrapArgs = <NamedArgument>[];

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

  @override
  void visitNamedArgument(NamedArgument node) {
    if (node.name.lexeme == 'shrinkWrap') {
      final expr = node.argumentExpression;
      if (expr is BooleanLiteral && expr.value) {
        shrinkWrapArgs.add(node);
      }
    }
    super.visitNamedArgument(node);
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

    for (final shrinkWrap in collector.shrinkWrapArgs) {
      rule.reportAtNode(shrinkWrap);
    }

    for (final table in collector.dataTables) {
      final hasPinnedHeader = table.argumentList.arguments.any(
        (arg) =>
            arg is NamedArgument &&
            arg.name.lexeme == 'pinnedRowCount' &&
            arg.argumentExpression is IntegerLiteral &&
            (arg.argumentExpression as IntegerLiteral).value == 1,
      );
      final hasLoading = table.argumentList.arguments.any(
        (arg) => arg is NamedArgument && arg.name.lexeme == 'loading',
      );
      final hasQueryVersion = table.argumentList.arguments.any(
        (arg) => arg is NamedArgument && arg.name.lexeme == 'queryVersion',
      );
      if (!hasPinnedHeader || !hasLoading || !hasQueryVersion) {
        rule.reportAtNode(table.constructorName);
      }
    }
  }
}
