import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Enum and bit-flag pickers bound to an Entity field must either be
/// automatically inferable by `FoxySemanticsGenerator` (const `options`/`flags`
/// in a `*_view.dart` file) or declare `@FoxyFieldMeaning` on the Entity field.
class PickerFieldRequiresMeaning extends AnalysisRule {
  static const LintCode code = LintCode(
    'picker_field_requires_meaning',
    'Entity field {0}.{1} uses non-const picker options and has no '
        '@FoxyFieldMeaning annotation, so agent semantics cannot infer it.',
    correctionMessage:
        'Use a compile-time const options/flags reference in a *_view.dart '
        'file, or add @FoxyFieldMeaning on {0}.{1} and regenerate '
        'agent_field_semantics.g.dart.',
    severity: DiagnosticSeverity.WARNING,
  );

  PickerFieldRequiresMeaning()
    : super(
        name: 'picker_field_requires_meaning',
        description:
            'Requires non-const FoxyEnumPicker/FoxyFlagPicker fields to '
            'declare @FoxyFieldMeaning on their Entity.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    registry.addInstanceCreationExpression(this, _Visitor(this, context));
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  static const _pickerTypes = {'FoxyEnumPicker', 'FoxyFlagPicker'};
  static const _controllerSuffix = 'Controller';

  final PickerFieldRequiresMeaning rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final path = currentFilePath(context);
    if (isGeneratedFile(path) || isTestFile(path)) return;
    final layer = foxyLayerOf(path);
    final role = foxyRoleOf(path);
    if (layer != null && layer != 'page') return;
    if (role != null && role != 'page') return;
    if (isListPageFile(path)) return;

    final typeName = node.constructorName.type.name.lexeme;
    if (!_pickerTypes.contains(typeName)) return;

    final controllerExpr = _namedArgument(node.argumentList, 'controller');
    if (controllerExpr == null) return;

    final binding = _extractControllerBinding(controllerExpr);
    if (binding == null) return;

    final (targetExpr, fieldName) = binding;
    final targetType = targetExpr.staticType;
    if (targetType is! InterfaceType) return;

    final entityElement = _resolveFullEntityElement(targetType.element);
    if (entityElement == null) return;

    final entityField = _findField(entityElement, fieldName);
    if (entityField == null) return;

    if (_hasFieldMeaning(entityField)) return;

    final specArgName = typeName == 'FoxyEnumPicker' ? 'options' : 'flags';
    final specExpr = _namedArgument(node.argumentList, specArgName);
    if (isViewFile(path) && _isConstInferable(specExpr)) return;

    rule.reportAtNode(
      node.constructorName,
      arguments: [entityElement.name ?? '', fieldName],
    );
  }

  static (Expression, String)? _extractControllerBinding(Expression expr) {
    if (expr is PrefixedIdentifier) {
      final prop = expr.identifier.name;
      if (!prop.endsWith(_controllerSuffix) ||
          prop.length <= _controllerSuffix.length) {
        return null;
      }
      return (
        expr.prefix,
        prop.substring(0, prop.length - _controllerSuffix.length),
      );
    }
    if (expr is PropertyAccess) {
      final target = expr.realTarget;
      final prop = expr.propertyName.name;
      if (!prop.endsWith(_controllerSuffix) ||
          prop.length <= _controllerSuffix.length) {
        return null;
      }
      return (
        target,
        prop.substring(0, prop.length - _controllerSuffix.length),
      );
    }
    return null;
  }

  static FieldElement? _findField(InterfaceElement element, String name) {
    for (final field in element.fields) {
      if (!field.isStatic &&
          field.isOriginDeclaration &&
          (field.name == name || field.name == '${name}_')) {
        return field;
      }
    }
    return null;
  }

  static bool _hasFieldMeaning(FieldElement field) {
    for (final annotation in field.metadata.annotations) {
      if (annotation.toSource().startsWith('@FoxyFieldMeaning')) {
        return true;
      }
      final annotationType = annotation.computeConstantValue()?.type;
      if (annotationType?.element?.name == 'FoxyFieldMeaning') {
        return true;
      }
    }
    return false;
  }

  /// Mirrors `FoxySemanticsGenerator._constObject`: only compile-time const
  /// references (const fields / top-level variables) can be auto-inferred.
  static bool _isConstInferable(Expression? expr) {
    final Element? element;
    if (expr is SimpleIdentifier) {
      element = expr.element;
    } else if (expr is PrefixedIdentifier) {
      element = expr.identifier.element;
    } else if (expr is PropertyAccess) {
      element = expr.propertyName.element;
    } else {
      return false;
    }
    if (element is PropertyAccessorElement) {
      return element.variable.computeConstantValue() != null;
    }
    if (element is VariableElement) {
      return element.computeConstantValue() != null;
    }
    return false;
  }

  static Expression? _namedArgument(ArgumentList args, String name) {
    for (final arg in args.arguments) {
      if (arg is NamedArgument && arg.name.lexeme == name) {
        return arg.argumentExpression;
      }
    }
    return null;
  }

  static InterfaceElement? _resolveFullEntityElement(
    InterfaceElement vmElement,
  ) {
    final typesToInspect = <InterfaceElement>[
      vmElement,
      for (final supertype in vmElement.allSupertypes) supertype.element,
    ];
    for (final element in typesToInspect) {
      for (final getter in element.getters) {
        if (getter.isStatic) continue;
        final name = getter.name;
        if (name != 'entity' && name != 'items') continue;
        final entity = _unwrapFullEntityType(getter.returnType);
        if (entity != null) return entity;
      }
      for (final field in element.fields) {
        if (field.isStatic) continue;
        final name = field.name;
        if (name != 'entity' && name != 'items') continue;
        final entity = _unwrapFullEntityType(field.type);
        if (entity != null) return entity;
      }
      for (final method in element.methods) {
        if (method.isStatic) continue;
        if (method.name == 'buildEntity') {
          final entity = _unwrapFullEntityType(method.returnType);
          if (entity != null) return entity;
        }
        if (method.name == 'prepareEdit' &&
            method.formalParameters.isNotEmpty) {
          final entity = _unwrapFullEntityType(
            method.formalParameters.first.type,
          );
          if (entity != null) return entity;
        }
      }
    }
    return null;
  }

  static InterfaceElement? _unwrapFullEntityType(DartType type) {
    if (type is! InterfaceType) return null;
    final name = type.element.name ?? '';
    if (name.endsWith('Entity') && !name.startsWith('Brief')) {
      return type.element;
    }
    for (final arg in type.typeArguments) {
      final inner = _unwrapFullEntityType(arg);
      if (inner != null) return inner;
    }
    return null;
  }
}
