import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/editing.dart';
import 'package:foxy_lint/src/file_scopes.dart';

class NoPrimaryKeyChangeGuard extends AnalysisRule {
  static const LintCode code = LintCode(
    'no_primary_key_change_guard',
    'Do not reject an update just because the primary key changed.',
    correctionMessage:
        'Use the original key to locate the row and persist the new key.',
    severity: DiagnosticSeverity.WARNING,
  );

  NoPrimaryKeyChangeGuard()
    : super(
        name: 'no_primary_key_change_guard',
        description: 'Allows editing existing primary keys.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    final path = currentFilePath(context);
    if (!isRepositoryFile(path) || isGeneratedFile(path)) return;
    registry.addIfStatement(this, _Visitor(this));
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  final NoPrimaryKeyChangeGuard rule;

  _Visitor(this.rule);

  @override
  void visitIfStatement(IfStatement node) {
    final test = node.expression.unParenthesized;
    if (test is! BinaryExpression) return;
    final branch = switch (test.operator.lexeme) {
      '!=' => node.thenStatement,
      '==' => node.elseStatement,
      _ => null,
    };
    if (!rejectsWrite(branch)) return;

    final method = node.thisOrAncestorOfType<MethodDeclaration>();
    if (method == null) return;
    final name = method.name.lexeme;
    if (name != '_beforeUpdate' && !name.startsWith('update')) return;
    final params = method.parameters?.parameters;
    if (params == null || params.length < 2) return;
    final original = params.first.declaredFragment?.element;
    if (original == null) return;
    final left = test.leftOperand.unParenthesized;
    final right = test.rightOperand.unParenthesized;
    if (_comparesKey(left, right, original) ||
        _comparesKey(right, left, original)) {
      rule.reportAtNode(test);
    }
  }

  static bool _comparesKey(
    Expression old,
    Expression candidate,
    FormalParameterElement original,
  ) {
    final field = _member(candidate);
    if (field == null) return false;
    if (old is! SimpleIdentifier || old.element != original) {
      final component = _member(old);
      if (component == null || component.name != field.name) return false;
      final target = memberTarget(component);
      if (target is! SimpleIdentifier || target.element != original) {
        return false;
      }
    }
    // Generated composite keys are exposed through a single key getter.
    if (field.name == 'key') {
      final type = memberTarget(field)?.staticType;
      return type is InterfaceType && type.element.fields.any(isPrimaryKey);
    }
    final getter = field.element;
    if (getter is! GetterElement) return false;
    final variable = getter.variable;
    return variable is FieldElement && isPrimaryKey(variable);
  }

  static SimpleIdentifier? _member(Expression expression) =>
      switch (expression) {
        PrefixedIdentifier() => expression.identifier,
        PropertyAccess() => expression.propertyName,
        _ => null,
      };
}
