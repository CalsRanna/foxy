import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';
import 'package:foxy_lint/src/ui_ast.dart';

class DetailFormLayout extends AnalysisRule {
  static const LintCode code = LintCode(
    'detail_form_layout',
    '{0}',
    severity: DiagnosticSeverity.WARNING,
  );

  DetailFormLayout()
    : super(
        name: 'detail_form_layout',
        description: 'Checks detail form section titles and four-column rows.',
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

// Sections often receive a local list of rows or call a private row builder.
// Resolve those declarations by element, not by name across unrelated views.
class _Definitions extends RecursiveAstVisitor<void> {
  final values = <Element, Expression>{};

  @override
  void visitFunctionDeclaration(FunctionDeclaration node) {
    _record(node.declaredFragment?.element, node.functionExpression.body);
    super.visitFunctionDeclaration(node);
  }

  @override
  void visitMethodDeclaration(MethodDeclaration node) {
    _record(node.declaredFragment?.element, node.body);
    super.visitMethodDeclaration(node);
  }

  @override
  void visitVariableDeclaration(VariableDeclaration node) {
    final variable = node.declaredFragment?.element;
    if (variable != null && node.initializer != null) {
      values[variable] = node.initializer!;
    }
    super.visitVariableDeclaration(node);
  }

  void _record(Element? element, FunctionBody body) {
    final value = result(body);
    if (element != null && value != null) values[element] = value;
  }

  static Expression? result(FunctionBody body) {
    if (body is ExpressionFunctionBody) return body.expression;
    if (body is BlockFunctionBody) {
      final last = body.block.statements.lastOrNull;
      if (last is ReturnStatement) return last.expression;
    }
    return null;
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  static const _gridMessage =
      'Use FoxyFormRow.detail with up to four fields. '
      'The row handles equal widths and empty cells.';

  final DetailFormLayout rule;
  final _checked = <AstNode>{};
  _Definitions? _definitions;

  _Visitor(this.rule);

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final type = node.constructorName.type.name.lexeme;
    if (type != 'FoxyFormSection' && type != 'FoxyDetailFormScope') return;
    for (var parent = node.parent; parent != null; parent = parent.parent) {
      if (parent is InstanceCreationExpression &&
          parent.constructorName.type.name.lexeme == 'FoxyFormDialog') {
        return;
      }
    }
    if (type == 'FoxyFormSection') {
      final title = namedArgument(node, 'title');
      final unit = node.root;
      if (title is StringLiteral &&
          title.stringValue == '\u57fa\u7840\u4fe1\u606f' &&
          unit is CompilationUnit &&
          containsWidget(unit, 'FoxyDetailFormScope')) {
        rule.reportAtNode(
          title,
          arguments: ['Use "\u57fa\u672c\u4fe1\u606f" for the basic section.'],
        );
      }
    }
    if (_definitions == null) {
      _definitions = _Definitions();
      node.root.accept(_definitions!);
    }
    _check(node);
  }

  Iterable<CollectionElement> _cells(
    Expression? source,
    Set<ListLiteral> path,
  ) sync* {
    final list = source is SimpleIdentifier ? _resolve(source) : source;
    if (list is! ListLiteral || !path.add(list)) return;
    for (final cell in list.elements) {
      if (cell is SpreadElement) {
        yield* _cells(cell.expression, path);
      } else {
        yield cell;
      }
    }
    path.remove(list);
  }

  void _check(AstNode? node) {
    if (node == null || !_checked.add(node)) return;
    if (node is ListLiteral) {
      node.elements.forEach(_check);
    } else if (node is SpreadElement) {
      _check(node.expression);
    } else if (node is IfElement) {
      _check(node.thenElement);
      _check(node.elseElement);
    } else if (node is InstanceCreationExpression) {
      final type = node.constructorName.type.name.lexeme;
      if (type == 'FoxyFormDialog') return;
      if (type == 'FoxyFormRow') {
        if (node.constructorName.name?.name != 'detail' ||
            _invalidFields(namedArgument(node, 'children'))) {
          rule.reportAtNode(node.constructorName, arguments: [_gridMessage]);
        }
      } else if (type == 'Row') {
        final children = _resolve(namedArgument(node, 'children'));
        // Action rows do not participate in the form grid.
        if (children is! ListLiteral ||
            children.elements.map(_resolve).any(_isFormCell)) {
          rule.reportAtNode(node.constructorName, arguments: [_gridMessage]);
        }
      } else if (type == 'FoxyFormItem') {
        rule.reportAtNode(node.constructorName, arguments: [_gridMessage]);
      } else {
        _check(namedArgument(node, 'child'));
        _check(namedArgument(node, 'children'));
        final builder = namedArgument(node, 'builder');
        if (builder is FunctionExpression) {
          _check(_Definitions.result(builder.body));
        }
      }
    } else if (node is Expression) {
      final value = _resolve(node);
      if (value != node) {
        _check(value);
      } else if (node.staticType?.getDisplayString() == 'FoxyFormItem') {
        rule.reportAtNode(node, arguments: [_gridMessage]);
      }
    }
  }

  bool _invalidFields(Expression? children) {
    // An empty initializer does not mean the list is still empty at the call.
    if (children is ListLiteral && children.elements.isEmpty) return true;
    var columns = 0;
    for (final cell in _cells(children, {})) {
      if (cell is IfElement &&
          cell.thenElement is Expression &&
          cell.elseElement is Expression) {
        columns++;
      }
      final field = _resolve(cell);
      if (field is! Expression) continue;
      columns++;
      switch (field.staticType?.element?.name) {
        case 'Expanded' || 'Flexible' || 'Spacer':
          return true;
        case 'SizedBox' when field is InstanceCreationExpression:
          if (namedArgument(field, 'child') == null) return true;
      }
    }
    return columns > 4;
  }

  bool _isFormCell(AstNode? cell) {
    // A conditional or spread can change the column count at runtime.
    if (cell is! Expression) return true;
    if (cell is! InstanceCreationExpression) {
      return cell.staticType?.getDisplayString() == 'FoxyFormItem';
    }
    final type = cell.constructorName.type.name.lexeme;
    if (type != 'Expanded' && type != 'Flexible') return type == 'FoxyFormItem';
    final child = _resolve(namedArgument(cell, 'child'));
    return child is! InstanceCreationExpression ||
        child.constructorName.type.name.lexeme == 'FoxyFormItem';
  }

  AstNode? _resolve(AstNode? node) {
    final element = switch (node) {
      SimpleIdentifier() => node.element,
      MethodInvocation() => node.methodName.element,
      _ => null,
    };
    final values = _definitions!.values;
    return values[element] ??
        (element is PropertyAccessorElement
            ? values[element.variable]
            : null) ??
        node;
  }
}
