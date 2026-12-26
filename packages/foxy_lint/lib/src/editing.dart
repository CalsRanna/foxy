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
