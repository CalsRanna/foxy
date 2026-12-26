import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:foxy_lint/src/ui_ast.dart';

bool hasStandardTableArgs(InstanceCreationExpression table) {
  final pinned = namedArgument(table, 'pinnedRowCount');
  return pinned is IntegerLiteral &&
      pinned.value == 1 &&
      namedArgument(table, 'loading') != null &&
      namedArgument(table, 'queryVersion') != null;
}

class ListPageCollector extends RecursiveAstVisitor<void> {
  final dataTables = <InstanceCreationExpression>[];
  final filters = <InstanceCreationExpression>[];
  final filterLabels = <({String reference, Expression label})>[];
  final invalidFilters = <AstNode>[];
  var hasLayout = false;
  var hasTableSection = false;

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    switch (node.constructorName.type.name.lexeme) {
      case 'FoxyListModule':
        final owner = node.parent;
        final labels = namedArgument(node, 'filters');
        if (owner is VariableDeclaration && labels is RecordLiteral) {
          for (final field
              in labels.fields.whereType<RecordLiteralNamedField>()) {
            filterLabels.add((
              reference: '${owner.name.lexeme}.filters.${field.name.lexeme}',
              label: field.fieldExpression,
            ));
          }
        }
      case 'FoxyListPageLayout':
        hasLayout = true;
        final expression = namedArgument(node, 'filters');
        if (expression != null) _collectFilters(expression);
      case 'FoxyTableSection':
        hasTableSection = true;
      case 'FoxyDataTable':
        dataTables.add(node);
    }
    super.visitInstanceCreationExpression(node);
  }

  void _collectFilters(Expression expression) {
    final list = _resolveFilterList(expression);
    if (list == null) {
      invalidFilters.add(expression);
      return;
    }
    const inputs = {'FoxyStringInput', 'FoxyIntFilterInput'};
    for (final element in list.elements) {
      if (element is InstanceCreationExpression &&
          inputs.contains(element.constructorName.type.name.lexeme)) {
        filters.add(element);
      } else {
        invalidFilters.add(element);
      }
    }
  }

  ListLiteral? _resolveFilterList(Expression expr) {
    if (expr is ListLiteral) return expr;
    if (expr is! MethodInvocation || expr.target != null) return null;
    final owner = expr.thisOrAncestorOfType<ClassDeclaration>();
    final method = owner?.body.members
        .whereType<MethodDeclaration>()
        .where((m) => m.name.lexeme == expr.methodName.name)
        .firstOrNull;
    final value = switch (method?.body) {
      ExpressionFunctionBody(:final expression) => expression,
      BlockFunctionBody(
        block: Block(statements: [ReturnStatement(:final expression)]),
      ) =>
        expression,
      _ => null,
    };
    return value is ListLiteral ? value : null;
  }
}
