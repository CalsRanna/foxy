import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Test and group descriptions must be written in English.
class EnglishTestDescriptions extends AnalysisRule {
  static const LintCode code = LintCode(
    'english_test_descriptions',
    'Test and group descriptions must be written in English.',
    correctionMessage:
        'Rewrite the test or group description in English without Chinese '
        'characters or full-width punctuation.',
    severity: DiagnosticSeverity.WARNING,
  );

  EnglishTestDescriptions()
    : super(
        name: 'english_test_descriptions',
        description:
            'Requires test, testWidgets, testGoldens, and group descriptions '
            'to be in English.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    registry.addMethodInvocation(this, _Visitor(this, context));
  }
}

class _DescriptionText extends RecursiveAstVisitor<void> {
  final void Function(AstNode node, String value) onText;

  _DescriptionText(this.onText);

  @override
  void visitInterpolationExpression(InterpolationExpression node) {
    final value = node.expression;
    if (value is SimpleIdentifier) {
      for (var parent = node.parent; parent != null; parent = parent.parent) {
        if (parent
            case ForStatement(
              forLoopParts: ForEachPartsWithDeclaration(
                :final loopVariable,
                iterable: ListLiteral(:final elements),
              ),
            )
            when loopVariable.name.lexeme == value.name) {
          for (final label in elements.whereType<SimpleStringLiteral>()) {
            onText(label, label.value);
          }
          break;
        }
      }
    }
    super.visitInterpolationExpression(node);
  }

  @override
  void visitInterpolationString(InterpolationString node) =>
      onText(node, node.value);

  @override
  void visitSimpleStringLiteral(SimpleStringLiteral node) =>
      onText(node, node.value);
}

class _Visitor extends SimpleAstVisitor<void> {
  static const _registrations = {'test', 'testWidgets', 'testGoldens', 'group'};

  static final _cjk = RegExp(
    r'[\p{Script=Han}\u3000-\u303F\uFF00-\uFFEF]',
    unicode: true,
  );

  final EnglishTestDescriptions rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitMethodInvocation(MethodInvocation node) {
    final path = currentFilePath(context);
    if (!isTestFile(path) || isGeneratedFile(path)) return;

    final arguments = node.argumentList.arguments;
    if (!_registrations.contains(node.methodName.name) ||
        arguments.length < 2) {
      return;
    }

    arguments.first.argumentExpression.accept(
      _DescriptionText((textNode, value) {
        if (_cjk.hasMatch(value)) {
          rule.reportAtNode(textNode);
        }
      }),
    );
  }
}
