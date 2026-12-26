import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/dart/constant/value.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:build/build.dart';
import 'package:foxy_generator/src/shared/convention.dart';
import 'package:foxy_generator/src/shared/entity_resolver.dart';
import 'package:glob/glob.dart';
import 'package:source_gen/source_gen.dart';

const _vmCheckers = [
  TypeChecker.fromUrl(
    'package:foxy_annotation/src/view_model_annotations.dart#FoxyDetailViewModel',
  ),
  TypeChecker.fromUrl(
    'package:foxy_annotation/src/view_model_annotations.dart#FoxyLinkedDetailViewModel',
  ),
  TypeChecker.fromUrl(
    'package:foxy_annotation/src/view_model_annotations.dart#FoxyLinkedListViewModel',
  ),
  TypeChecker.fromUrl(
    'package:foxy_annotation/src/view_model_annotations.dart#FoxyListViewModel',
  ),
];

DartObject? _constObject(Expression? expression) {
  final Element? element;
  if (expression is SimpleIdentifier) {
    element = expression.element;
  } else if (expression is PrefixedIdentifier) {
    element = expression.identifier.element;
  } else if (expression is PropertyAccess) {
    element = expression.propertyName.element;
  } else {
    element = null;
  }
  if (element is PropertyAccessorElement) {
    return element.variable.computeConstantValue();
  }
  if (element is VariableElement) {
    return element.computeConstantValue();
  }
  return null;
}

String? _controllerFieldName(Expression expression) {
  final name = switch (expression) {
    PrefixedIdentifier(:final identifier) => identifier.name,
    PropertyAccess(:final propertyName) => propertyName.name,
    _ => null,
  };
  const suffix = 'Controller';
  if (name == null || !name.endsWith(suffix)) return null;
  return name.substring(0, name.length - suffix.length);
}

DartType? _receiverType(Expression expression) {
  if (expression is PrefixedIdentifier) return expression.prefix.staticType;
  if (expression is PropertyAccess) return expression.realTarget.staticType;
  return null;
}

/// A constant enum or flag definition bound to a ViewModel controller.
final class ViewPicker {
  final ClassElement vm;
  final String fieldName;
  final String label;
  final DartObject options;
  final bool isEnum;

  const ViewPicker({
    required this.vm,
    required this.fieldName,
    required this.label,
    required this.options,
    required this.isEnum,
  });

  Future<ClassElement?> resolveEntity(BuildStep buildStep) async {
    for (final checker in _vmCheckers) {
      final annotation = checker.firstAnnotationOfExact(vm);
      if (annotation == null) continue;
      final type = ConstantReader(annotation).peek('entity')?.typeValue;
      final element = type is InterfaceType ? type.element : null;
      if (element is ClassElement) return element;
      break;
    }
    final name = vm.name;
    if (name == null) return null;
    final className = entityClassNameOfViewModel(name);
    if (className == null || className.isEmpty) return null;
    try {
      return await resolveClass(
        buildStep,
        vm,
        className,
        'entity',
        'Game data field semantics',
      );
    } on InvalidGenerationSourceError {
      return null;
    }
  }

  static Stream<ViewPicker> readAll(BuildStep buildStep) async* {
    await for (final asset in buildStep.findAssets(Glob('lib/**_view.dart'))) {
      final LibraryElement library;
      final AstNode? node;
      try {
        library = await buildStep.resolver.libraryFor(asset);
        node = await buildStep.resolver.astNodeFor(
          library.firstFragment,
          resolve: true,
        );
      } catch (_) {
        // Views that do not resolve are optional sources of picker defaults.
        continue;
      }
      if (node == null) continue;
      final pickers = <ViewPicker>[];
      node.accept(_ViewPickerVisitor(pickers.add));
      for (final picker in pickers) {
        yield picker;
      }
    }
  }
}

final class _ViewPickerVisitor extends RecursiveAstVisitor<void> {
  final void Function(ViewPicker picker) onPicker;

  _ViewPickerVisitor(this.onPicker);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    // Descend regardless of the match: pickers are usually nested inside
    // FoxyFormItem(child: ...) constructor arguments.
    super.visitInstanceCreationExpression(node);
    final typeName = node.constructorName.type.name.lexeme;
    final isEnum = typeName == 'FoxyEnumPicker';
    final isFlags = typeName == 'FoxyFlagPicker';
    if (!isEnum && !isFlags) return;
    final arguments = <String, Expression>{};
    for (final argument in node.argumentList.arguments) {
      if (argument is NamedArgument) {
        arguments[argument.name.lexeme] = argument.argumentExpression;
      }
    }
    final controller = arguments['controller'];
    if (controller == null) return;
    final fieldName = _controllerFieldName(controller);
    if (fieldName == null) return;
    final type = _receiverType(controller);
    final interface = type is InterfaceType ? type.element : null;
    if (interface is! ClassElement) return;
    final options = _constObject(arguments[isEnum ? 'options' : 'flags']);
    if (options == null) return;
    final title = arguments['title'];
    final label = title is StringLiteral ? (title.stringValue ?? '') : '';
    onPicker(
      ViewPicker(
        vm: interface,
        fieldName: fieldName,
        label: label,
        options: options,
        isEnum: isEnum,
      ),
    );
  }
}
