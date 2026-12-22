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
  final _layouts = <InstanceCreationExpression>[];
  final _methods = <String, MethodDeclaration>{};
  var hasTableSection = false;

  Iterable<CollectionElement> get filters sync* {
    for (final layout in _layouts) {
      final list = _resolveFilterList(namedArgument(layout, 'filters'));
      if (list != null) yield* list.elements;
    }
  }

  bool get hasLayout => _layouts.isNotEmpty;

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    switch (node.constructorName.type.name.lexeme) {
      case 'FoxyListPageLayout':
        _layouts.add(node);
      case 'FoxyTableSection':
        hasTableSection = true;
      case 'FoxyDataTable':
        dataTables.add(node);
    }
    super.visitInstanceCreationExpression(node);
  }

  @override
  void visitMethodDeclaration(MethodDeclaration node) {
    _methods[node.name.lexeme] = node;
    super.visitMethodDeclaration(node);
  }

  ListLiteral? _resolveFilterList(Expression? expr) {
    if (expr is ListLiteral) return expr;
    if (expr is! MethodInvocation || expr.target != null) return null;
    final body = _methods[expr.methodName.name]?.body;
    if (body is ExpressionFunctionBody) {
      final returned = body.expression;
      return returned is ListLiteral ? returned : null;
    }
    if (body is BlockFunctionBody) {
      for (final statement in body.block.statements) {
        if (statement is ReturnStatement &&
            statement.expression is ListLiteral) {
          return statement.expression as ListLiteral;
        }
      }
    }
    return null;
  }
}
