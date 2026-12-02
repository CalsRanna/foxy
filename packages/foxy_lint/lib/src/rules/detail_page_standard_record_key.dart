import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Detail page composite `recordKey` values must use `#a:b` format rather than
/// a middle-dot separator (`·`).
class DetailPageStandardRecordKey extends AnalysisRule {
  static const LintCode code = LintCode(
    'detail_page_standard_record_key',
    'Format composite recordKey values as #a:b without a middle-dot separator.',
    correctionMessage: 'Replace the middle-dot separator with ":".',
    severity: DiagnosticSeverity.WARNING,
  );

  DetailPageStandardRecordKey()
    : super(
        name: 'detail_page_standard_record_key',
        description:
            'Bans middle-dot separators in detail page recordKey arguments.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    registry.addNamedArgument(this, _Visitor(this, context));
  }
}

class _MiddleDotFinder extends RecursiveAstVisitor<void> {
  static const _middleDot = '\u00b7';

  final DetailPageStandardRecordKey rule;

  _MiddleDotFinder(this.rule);

  @override
  void visitInterpolationString(InterpolationString node) {
    if (node.value.contains(_middleDot)) {
      rule.reportAtNode(node);
    }
  }

  @override
  void visitSimpleStringLiteral(SimpleStringLiteral node) {
    if (node.value.contains(_middleDot)) {
      rule.reportAtNode(node);
    }
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  final DetailPageStandardRecordKey rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitNamedArgument(NamedArgument node) {
    if (!isDetailPageFile(currentFilePath(context))) return;
    if (node.name.lexeme != 'recordKey') return;
    node.argumentExpression.accept(_MiddleDotFinder(rule));
  }
}
