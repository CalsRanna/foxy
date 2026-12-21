import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/type.dart';

bool isLinkedDetail(DartType? type) {
  if (type is! InterfaceType) return false;
  final model = type.element;
  return model.name?.endsWith('LinkedDetailViewModel') == true ||
      model.metadata.annotations.any(
        (a) =>
            a.computeConstantValue()?.type?.element?.name ==
            'FoxyLinkedDetailViewModel',
      );
}

bool isPrimaryKey(FieldElement field) {
  for (final annotation in field.metadata.annotations) {
    final value = annotation.computeConstantValue();
    if (value?.type?.element?.name == 'FoxyFullField') {
      return value?.getField('key')?.toBoolValue() == true;
    }
  }
  return false;
}

Expression? memberTarget(SimpleIdentifier name) {
  final parent = name.parent;
  if (parent is PrefixedIdentifier && parent.identifier == name) {
    return parent.prefix;
  }
  if (parent is PropertyAccess && parent.propertyName == name) {
    return parent.realTarget;
  }
  if (parent is MethodInvocation && parent.methodName == name) {
    return parent.realTarget;
  }
  return null;
}

Expression? namedArgument(InstanceCreationExpression node, String name) {
  for (final arg in node.argumentList.arguments.whereType<NamedArgument>()) {
    if (arg.name.lexeme == name) return arg.argumentExpression;
  }
  return null;
}

bool rejectsWrite(Statement? branch) {
  if (branch is Block) return rejectsWrite(branch.statements.lastOrNull);
  if (branch is ReturnStatement) {
    // Returning from a before-hook still allows the generated write.
    final method = branch.thisOrAncestorOfType<MethodDeclaration>();
    if (method?.name.lexeme.startsWith('_before') == true) return false;
    final value = branch.expression;
    return value == null || value is BooleanLiteral && !value.value;
  }
  return branch is ExpressionStatement && branch.expression is ThrowExpression;
}
