import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';
import 'package:foxy_lint/src/table_layout.dart';
import 'package:foxy_lint/src/ui_ast.dart';

/// Enforces placeholder formatting conventions from `CONVENTIONS.md`:
/// - List-page filter inputs use `ChineseLabel(column)` with full-width
///   parentheses (`\uFF08...\uFF09`) and ASCII column names inside.
/// - Detail and sub-table form inputs use non-empty English column names
///   without Chinese characters.
class StandardInputPlaceholder extends AnalysisRule {
  static const LintCode code = LintCode(
    'standard_input_placeholder',
    'Input placeholder does not follow the project format convention.',
    correctionMessage:
        'Declare "ChineseLabel\uFF08column\uFF09" strings in FoxyListModule.filters '
        'and use them in order as list placeholders. Use '
        'English column names in detail/sub-table forms.',
    severity: DiagnosticSeverity.WARNING,
  );

  StandardInputPlaceholder()
    : super(
        name: 'standard_input_placeholder',
        description:
            'Enforces Chinese(column) placeholders in list-page filters and '
            'English column-name placeholders in detail/sub-table forms.',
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
  static final _chinesePattern = RegExp(r'[\u4e00-\u9fff]');
  static final _listFilterPattern = RegExp(
    r'^[^\s()\uFF08\uFF09]+(?: [^\s()\uFF08\uFF09]+)*\uFF08[A-Za-z0-9_ /.]+\uFF09$',
  );

  final StandardInputPlaceholder rule;

  final RuleContext context;

  _UnitVisitor(this.rule, this.context);

  @override
  void visitCompilationUnit(CompilationUnit node) {
    final path = currentFilePath(context);
    if (isListPageFile(path)) {
      _checkListPage(node);
      return;
    }
    if (isPageViewFile(path)) {
      _checkViewPage(node);
    }
  }

  void _checkListPage(CompilationUnit node) {
    final collector = ListPageCollector();
    node.accept(collector);

    final labels = collector.filterLabels;
    for (final (index, field) in labels.indexed) {
      final label = field.label;
      final element =
          label is PrefixedIdentifier &&
              label.prefix.name == 'FoxyDefaults' &&
              label.identifier.name.startsWith('filters')
          ? label.identifier.element
          : null;
      final value = label is StringLiteral
          ? label.stringValue
          : element is GetterElement
          ? element.variable.computeConstantValue()?.toStringValue()
          : null;
      if (index >= collector.filters.length ||
          value == null ||
          !_listFilterPattern.hasMatch(value)) {
        rule.reportAtNode(label);
      }
    }

    for (final (index, element) in collector.filters.indexed) {
      final placeholderArg = namedArgumentNode(
        element.argumentList,
        'placeholder',
      );
      if (placeholderArg == null) {
        rule.reportAtNode(element.constructorName);
        continue;
      }
      if (index >= labels.length ||
          placeholderArg.argumentExpression.toSource() !=
              (labels[index].label is PrefixedIdentifier
                  ? 'context.t.metadata(${labels[index].reference})'
                  : labels[index].reference)) {
        rule.reportAtNode(placeholderArg);
      }
    }
  }

  void _checkViewPage(CompilationUnit node) {
    final collector = _ViewCollector();
    node.accept(collector);
    if (!collector.hasFormHost) return;

    for (final input in collector.formInputs) {
      final placeholderArg = namedArgumentNode(
        input.argumentList,
        'placeholder',
      );
      if (placeholderArg == null) continue;
      final expr = placeholderArg.argumentExpression;
      if (expr is StringInterpolation) {
        final hasChinese = expr.elements.any(
          (element) =>
              element is InterpolationString &&
              _chinesePattern.hasMatch(element.value),
        );
        if (hasChinese) {
          rule.reportAtNode(placeholderArg);
        }
        continue;
      }
      if (expr is! StringLiteral) continue;
      final value = expr.stringValue ?? '';
      if (value.trim().isEmpty || _chinesePattern.hasMatch(value)) {
        rule.reportAtNode(placeholderArg);
      }
    }
  }
}

class _ViewCollector extends RecursiveAstVisitor<void> {
  static const _formInputTypes = {
    'FoxyStringInput',
    'FoxyIntFilterInput',
    'FoxyNumberInput',
    'FoxyEnumPicker',
    'FoxyFlagPicker',
    'FoxyEntityPicker',
    'FoxySignedEntityPicker',
    'FoxyLocalePicker',
  };

  final formInputs = <InstanceCreationExpression>[];
  var hasFormHost = false;

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final name = node.constructorName.type.name.lexeme;
    if (name == 'FoxyDetailFormScope' || name == 'FoxyFormDialog') {
      hasFormHost = true;
    } else if (_formInputTypes.contains(name)) {
      formInputs.add(node);
    }
    super.visitInstanceCreationExpression(node);
  }
}
