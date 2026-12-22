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
import 'package:foxy_lint/src/ui_ast.dart';

class PrimaryKeyMustBeEditable extends AnalysisRule {
  static const LintCode code = LintCode(
    'primary_key_must_be_editable',
    'Keep the primary key input {0} editable when updating a record.',
    correctionMessage:
        'Use the same input when creating and editing the record.',
    severity: DiagnosticSeverity.WARNING,
  );

  PrimaryKeyMustBeEditable()
    : super(
        name: 'primary_key_must_be_editable',
        description: 'Requires editable primary key inputs on detail forms.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    final path = currentFilePath(context);
    if (!isPageFile(path) && !isViewFile(path)) return;
    registry.addCompilationUnit(this, _Visitor(this));
  }
}

class _Bindings extends RecursiveAstVisitor<void> {
  final PrimaryKeyMustBeEditable rule;
  final requiredInputs = <(InterfaceElement, String), AstNode>{};
  final used = <(InterfaceElement, String)>{};
  final _controllers = <InterfaceElement, Set<String>>{};

  _Bindings(this.rule);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    if (node.constructorName.type.name.lexeme == 'FoxyDetailFormScope') {
      final vm = namedArgument(node, 'viewModel')?.staticType;
      if (vm is InterfaceType) {
        for (final name in _keys(vm)) {
          requiredInputs[(vm.element, name)] = node.constructorName;
        }
      }
    }
    super.visitInstanceCreationExpression(node);
  }

  @override
  void visitSimpleIdentifier(SimpleIdentifier node) {
    if (!node.name.endsWith('Controller')) return;
    final vm = memberTarget(node)?.staticType;
    if (vm is! InterfaceType || !_keys(vm).contains(node.name)) return;
    // Calling init/collect on a controller is not an input binding.
    if (node.thisOrAncestorOfType<ArgumentList>() == null) return;
    used.add((vm.element, node.name));
    if (_restricted(node)) {
      rule.reportAtNode(node, arguments: [node.name]);
    }
  }

  Set<String> _keys(InterfaceType vm) {
    final model = vm.element;
    return _controllers.putIfAbsent(model, () {
      final type = model
          .lookUpGetter(name: 'entity', library: model.library)
          ?.returnType;
      if (type is! InterfaceType) return {};
      // Generated detail models expose Signal<Entity?>.
      final entity = type.typeArguments.firstOrNull ?? type;
      if (entity is! InterfaceType) return {};
      final result = <String>{};
      for (final field in entity.element.fields) {
        if (field.isStatic || !isPrimaryKey(field)) continue;
        final name = '${field.name?.replaceFirst(RegExp(r'_$'), '')}Controller';
        if (model.lookUpGetter(name: name, library: model.library) != null) {
          result.add(name);
        }
      }
      return result;
    });
  }

  static bool _blocked(
    InstanceCreationExpression node,
    String name,
    bool value,
  ) {
    final arg = namedArgument(node, name)?.unParenthesized;
    if (arg == null) return false;
    if (arg is BooleanLiteral) return arg.value == value;
    return _usesEditState(arg);
  }

  static bool _restricted(SimpleIdentifier node) {
    for (AstNode? p = node.parent; p != null; p = p.parent) {
      if (p is InstanceCreationExpression) {
        final type = p.constructorName.type.name.lexeme;
        if (type == 'Text' || type == 'SelectableText') return true;
        if (_blocked(p, 'enabled', false) ||
            _blocked(p, 'readOnly', true) ||
            _blocked(p, 'visible', false) ||
            _blocked(p, 'offstage', true) ||
            _blocked(p, 'ignoring', true) ||
            _blocked(p, 'absorbing', true)) {
          return true;
        }
      }
      final condition = switch (p) {
        ConditionalExpression() => p.condition,
        IfElement() => p.expression,
        IfStatement() => p.expression,
        _ => null,
      };
      if (condition != null && _usesEditState(condition)) return true;
    }
    return false;
  }

  static bool _usesEditState(AstNode node) {
    if (node is SimpleIdentifier) {
      return const {
        'persistedKey',
        'editingKey',
        'isEditing',
        'isNew',
      }.contains(node.name);
    }
    return node.childEntities.whereType<AstNode>().any(_usesEditState);
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  final PrimaryKeyMustBeEditable rule;

  _Visitor(this.rule);

  @override
  void visitCompilationUnit(CompilationUnit node) {
    final bindings = _Bindings(rule);
    node.visitChildren(bindings);
    // Inputs can live in a separate getter or shared form in the same unit.
    for (final entry in bindings.requiredInputs.entries) {
      if (!bindings.used.contains(entry.key)) {
        rule.reportAtNode(entry.value, arguments: [entry.key.$2]);
      }
    }
  }
}
