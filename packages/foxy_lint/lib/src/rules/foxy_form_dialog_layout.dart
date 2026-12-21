import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Sub-table forms use at most three columns in a 720px dialog.
/// Detail pages have more space and may use four columns.
class FoxyFormDialogLayout extends AnalysisRule {
  static const LintCode code = LintCode(
    'foxy_form_dialog_layout',
    'Use three equal Expanded cells per FoxyFormDialog row.',
    correctionMessage:
        'Use a labeled FoxyFormItem per cell without flex or '
        'spanning. Fill unused cells with const Expanded(child: SizedBox()).',
    severity: DiagnosticSeverity.WARNING,
  );

  FoxyFormDialogLayout()
    : super(
        name: 'foxy_form_dialog_layout',
        description: 'Keeps dialog labels inline in a three-column grid.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    if (!isFoxyPackageLibFile(currentFilePath(context))) return;
    registry.addInstanceCreationExpression(this, _Visitor(this));
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  final FoxyFormDialogLayout rule;

  _Visitor(this.rule);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final type = node.constructorName.type.name.lexeme;
    if (type == 'FoxyFormDialog') {
      _checkSharedField(_argument(node, 'child'));
      return;
    }
    if (type == 'Column' && _isDialogForm(node)) {
      final children = _argument(node, 'children');
      if (children is ListLiteral) {
        children.elements.whereType<Expression>().forEach(_checkSharedField);
      }
      return;
    }
    final isField =
        type == 'FoxyFormItem' ||
        type == 'ShadInput' ||
        type == 'TextField' ||
        (type.startsWith('Foxy') &&
            (type.endsWith('Input') || type.endsWith('Picker')));
    if (type != 'Row' && !isField) return;
    if (!_isDialogForm(node)) return;

    // Standalone fields would take the entire row. Validate rows as a
    // whole so a malformed row produces just one diagnostic.
    if (type == 'Row') {
      final cells = _argument(node, 'children');
      if (cells is ListLiteral &&
          cells.elements.length == 3 &&
          cells.elements.every(_isCell)) {
        return;
      }
    }
    rule.reportAtNode(node.constructorName);
  }

  Expression? _argument(InstanceCreationExpression node, String name) {
    for (final arg in node.argumentList.arguments.whereType<NamedArgument>()) {
      if (arg.name.lexeme == name) return arg.argumentExpression;
    }
    return null;
  }

  // The constructor of a shared field is outside the dialog subtree.
  void _checkSharedField(Expression? child) {
    if (child != null &&
        child is! InstanceCreationExpression &&
        _isField(child)) {
      rule.reportAtNode(child);
    }
  }

  bool _isCell(CollectionElement cell) {
    if (cell is! InstanceCreationExpression ||
        cell.constructorName.type.name.lexeme != 'Expanded') {
      return false;
    }
    final flex = _argument(cell, 'flex');
    if (flex != null && (flex is! IntegerLiteral || flex.value != 1)) {
      return false;
    }
    final child = _argument(cell, 'child');
    if (child is InstanceCreationExpression) {
      final type = child.constructorName.type.name.lexeme;
      if (type == 'SizedBox') return child.argumentList.arguments.isEmpty;
      // Loot dialogs switch the field and its label with the reference ID.
      if (type == 'ValueListenableBuilder' || type == 'SignalBuilder') {
        final builder = _argument(child, 'builder');
        if (builder is! FunctionExpression) return false;
        final body = builder.body;
        if (body is ExpressionFunctionBody) return _isField(body.expression);
        if (body is BlockFunctionBody) {
          final last = body.block.statements.lastOrNull;
          return last is ReturnStatement && _isField(last.expression);
        }
        return false;
      }
    }
    return _isField(child);
  }

  // Dialog fields also live in named builders or separate widget files.
  bool _isDialogForm(AstNode node) {
    for (var parent = node.parent; parent != null; parent = parent.parent) {
      if (parent is InstanceCreationExpression) {
        final type = parent.constructorName.type.name.lexeme;
        if (type == 'Row' || type == 'FoxyFormItem') return false;
      }
      if (parent is NamedArgument) {
        final owner = parent.parent?.parent;
        if (owner is InstanceCreationExpression &&
            owner.constructorName.type.name.lexeme == 'FoxyFormDialog') {
          return parent.name.lexeme == 'child';
        }
      }
      if (parent is MethodDeclaration &&
          parent.name.lexeme == '_buildDialogForm') {
        return true;
      }
      if (parent is ClassDeclaration) {
        final name = parent.namePart.typeName.lexeme;
        return name.endsWith('DialogForm') || name.endsWith('FormFields');
      }
    }
    return false;
  }

  bool _isField(Expression? field) {
    if (field is! InstanceCreationExpression) {
      // Shared field getters declare FoxyFormItem as their return type.
      return field?.staticType?.getDisplayString() == 'FoxyFormItem';
    }
    if (field.constructorName.type.name.lexeme != 'FoxyFormItem') return false;
    final label = _argument(field, 'label');
    return label != null &&
        label is! NullLiteral &&
        (label is! StringLiteral || label.stringValue?.trim() != '');
  }
}
