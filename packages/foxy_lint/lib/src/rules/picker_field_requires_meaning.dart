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
import 'package:path/path.dart' as path;

/// Check the meaning of a directly bound picker, including resolvable targets.
class PickerFieldRequiresMeaning extends AnalysisRule {
  static const LintCode code = LintCode(
    'picker_field_requires_meaning',
    'Entity field {0}.{1} needs a matching @FoxyFieldMeaning for {2}.',
    correctionMessage:
        'Check the picker and @FoxyFieldMeaning on {0}.{1}, then regenerate '
        'game_data_field_semantics.g.dart.',
    severity: DiagnosticSeverity.WARNING,
  );

  PickerFieldRequiresMeaning()
    : super(
        name: 'picker_field_requires_meaning',
        description:
            'Requires enum, flag and entity picker fields to '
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
  static const _pickerTypes = {
    'FoxyEnumPicker': 'enumValues',
    'FoxyFlagPicker': 'flags',
    'FoxyEntityPicker': 'reference',
    'FoxySignedEntityPicker': 'conditional',
  };
  static const _controllerSuffix = 'Controller';

  final PickerFieldRequiresMeaning rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final path = currentFilePath(context);
    if (!isPageFile(path) || isTestFile(path)) return;
    if (isListPageFile(path)) return;

    final typeName = node.constructorName.type.name.lexeme;
    final expected = _pickerTypes[typeName];
    if (expected == null) return;

    final controllerExpr = _namedArgument(node.argumentList, 'controller');
    if (controllerExpr == null) return;

    final binding = _extractControllerBinding(controllerExpr);
    if (binding == null) return;

    final (targetExpr, fieldName) = binding;
    final targetType = targetExpr.staticType;
    if (targetType is! InterfaceType) return;

    final entityElement = _resolveFullEntityElement(targetType.element);
    if (entityElement == null) return;

    final entityField =
        _findField(entityElement, fieldName) ??
        _findPhysicalColumn(
          entityElement,
          _namedArgument(node.argumentList, 'placeholder'),
        );
    if (entityField == null) return;

    if (_matchesMeaning(entityField, expected, node.staticType)) return;

    rule.reportAtNode(
      node.constructorName,
      arguments: [
        entityElement.name ?? '',
        entityField.name ?? fieldName,
        typeName,
      ],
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

  // An aliased controller (e.g. schoolMaskFlagController) may still identify
  // the exact physical field via its literal column placeholder.
  static FieldElement? _findPhysicalColumn(
    InterfaceElement entity,
    Expression? placeholder,
  ) {
    if (placeholder is! SimpleStringLiteral) return null;
    for (final field in entity.fields) {
      if (field.isStatic || !field.isOriginDeclaration) continue;
      for (final annotation in field.metadata.annotations) {
        final full = annotation.computeConstantValue();
        if (full?.type?.element?.name == 'FoxyFullField' &&
            full?.getField('name')?.toStringValue() == placeholder.value) {
          return field;
        }
      }
    }
    return null;
  }

  static bool _matchesMeaning(
    FieldElement field,
    String expected,
    DartType? picker,
  ) {
    for (final annotation in field.metadata.annotations) {
      final meaning = annotation.computeConstantValue();
      if (meaning == null ||
          meaning.type?.element?.name != 'FoxyFieldMeaning') {
        continue;
      }
      final kind = annotation.element?.name;
      if (kind == 'conditional') return true;
      if (kind != expected) return false;
      if (kind != 'reference') return true;
      final target = _pickerTarget(picker);
      if (target == null) return true;
      final (table, column) = target;
      return meaning.getField('referenceTable')?.toStringValue() == table &&
          (column == null ||
              meaning.getField('referenceColumn')?.toStringValue() == column);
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

  /// Generated brief records share a library with their annotated full entity.
  /// Aggregates and custom delegates need a contract test for their ID mapping.
  static (String, String?)? _pickerTarget(DartType? picker) {
    if (picker is! InterfaceType) return null;
    final row = picker.typeArguments.singleOrNull;
    if (row is! InterfaceType) return null;
    final name = row.element.name;
    if (name == null || !name.startsWith('Brief') || !name.endsWith('Entity')) {
      return null;
    }
    final library = row.element.library;
    final entity = library.classes
        .where((c) => c.name == name.substring('Brief'.length))
        .singleOrNull;
    if (entity == null) return null;
    for (final annotation in entity.metadata.annotations) {
      final full = annotation.computeConstantValue();
      if (full?.type?.element?.name != 'FoxyFullEntity') continue;
      var table = full?.getField('table')?.toStringValue();
      if (table == null) {
        // The generator requires the same snake_case stem for file and table.
        final file = path.basenameWithoutExtension(
          library.firstFragment.source.fullName,
        );
        if (!file.endsWith('_entity')) return null;
        table = file.substring(0, file.length - '_entity'.length);
      }
      final key = entity.fields.where(isPrimaryKey).singleOrNull;
      if (key != null) {
        for (final item in key.metadata.annotations) {
          final field = item.computeConstantValue();
          if (field?.type?.element?.name == 'FoxyFullField') {
            return (table, field?.getField('name')?.toStringValue());
          }
        }
      }
      return (table, null);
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
