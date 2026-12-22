import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';

bool containsWidget(CompilationUnit unit, String typeName) {
  final finder = _WidgetFinder(typeName);
  unit.accept(finder);
  return finder.found;
}

bool isEmptySizedBox(InstanceCreationExpression node) {
  return node.constructorName.type.name.lexeme == 'SizedBox' &&
      node.argumentList.arguments.isEmpty;
}

Expression? namedArgument(InstanceCreationExpression node, String name) {
  return namedArgumentNode(node.argumentList, name)?.argumentExpression;
}

NamedArgument? namedArgumentNode(ArgumentList args, String name) {
  for (final arg in args.arguments) {
    if (arg is NamedArgument && arg.name.lexeme == name) return arg;
  }
  return null;
}

void reportNumericLiterals(AnalysisRule rule, Expression expression) {
  final value = expression.unParenthesized;
  if (value is IntegerLiteral || value is DoubleLiteral) {
    rule.reportAtNode(value);
  } else if (value is ConditionalExpression) {
    reportNumericLiterals(rule, value.thenExpression);
    reportNumericLiterals(rule, value.elseExpression);
  }
}

class _WidgetFinder extends RecursiveAstVisitor<void> {
  final String typeName;
  var found = false;

  _WidgetFinder(this.typeName);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (node.constructorName.type.name.lexeme == typeName) {
      found = true;
    }
    if (!found) super.visitInstanceCreationExpression(node);
  }
}
