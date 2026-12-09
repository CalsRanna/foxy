import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Every `*_list_page.dart` must use `FoxyListPageLayout` and
/// `FoxyTableSection`, wire `pinnedRowCount: 1`, `loading:`, and
/// `queryVersion:` on its `FoxyDataTable`, and use `FoxyStringInput` (text)
/// or `FoxyIntFilterInput` (integer) with `onSubmitted:` for every filter
/// input.
class ListPageUseStandardLayout extends AnalysisRule {
  static const LintCode code = LintCode(
    'list_page_use_standard_layout',
    'List pages must use FoxyListPageLayout, FoxyTableSection, standard '
        'FoxyDataTable wiring, and FoxyStringInput/FoxyIntFilterInput '
        'filters with onSubmitted.',
    correctionMessage:
        'Use FoxyListPageLayout and FoxyTableSection, pass pinnedRowCount: 1, '
        'loading, and queryVersion to FoxyDataTable, and provide '
        'FoxyStringInput (text) or FoxyIntFilterInput (integer) with '
        'onSubmitted for every filter.',
    severity: DiagnosticSeverity.WARNING,
  );

  ListPageUseStandardLayout()
    : super(
        name: 'list_page_use_standard_layout',
        description:
            'Requires every *_list_page.dart to use FoxyListPageLayout, '
            'FoxyTableSection, standard FoxyDataTable props, and '
            'FoxyStringInput/FoxyIntFilterInput filters with onSubmitted.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    registry.addCompilationUnit(this, _UnitVisitor(this, context));
  }
}

class _Collector extends RecursiveAstVisitor<void> {
  final listPageLayouts = <InstanceCreationExpression>[];
  final dataTables = <InstanceCreationExpression>[];
  final methodsByName = <String, MethodDeclaration>{};
  var hasTableSection = false;

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final name = node.constructorName.type.name.lexeme;
    if (name == 'FoxyListPageLayout') {
      listPageLayouts.add(node);
    } else if (name == 'FoxyTableSection') {
      hasTableSection = true;
    } else if (name == 'FoxyDataTable') {
      dataTables.add(node);
    }
    super.visitInstanceCreationExpression(node);
  }

  @override
  void visitMethodDeclaration(MethodDeclaration node) {
    methodsByName[node.name.lexeme] = node;
    super.visitMethodDeclaration(node);
  }
}

class _UnitVisitor extends SimpleAstVisitor<void> {
  final ListPageUseStandardLayout rule;

  final RuleContext context;

  _UnitVisitor(this.rule, this.context);

  @override
  void visitCompilationUnit(CompilationUnit node) {
    if (!isListPageFile(currentFilePath(context))) return;

    final collector = _Collector();
    node.accept(collector);
    if (collector.listPageLayouts.isEmpty || !collector.hasTableSection) {
      final targetClass = node.declarations
          .whereType<ClassDeclaration>()
          .firstOrNull;
      if (targetClass != null) {
        rule.reportAtToken(targetClass.namePart.typeName);
      } else {
        final token = node.beginToken;
        rule.reportAtOffset(token.offset, token.length);
      }
      return;
    }

    for (final table in collector.dataTables) {
      if (!_hasStandardTableArgs(table)) {
        rule.reportAtNode(table.constructorName);
      }
    }

    for (final layout in collector.listPageLayouts) {
      final filtersArg = _namedArg(layout.argumentList, 'filters');
      if (filtersArg == null) continue;
      final filterList = _resolveFilterList(
        filtersArg.argumentExpression,
        collector.methodsByName,
      );
      if (filterList == null) continue;
      for (final element in filterList.elements) {
        if (!_isValidFilterElement(element)) {
          rule.reportAtNode(element);
        }
      }
    }
  }

  static bool _hasNamedArg(ArgumentList args, String name) {
    return _namedArg(args, name) != null;
  }

  static bool _hasStandardTableArgs(InstanceCreationExpression table) {
    final args = table.argumentList;
    final pinnedArg = _namedArg(args, 'pinnedRowCount');
    final hasPinnedHeader =
        pinnedArg != null &&
        pinnedArg.argumentExpression is IntegerLiteral &&
        (pinnedArg.argumentExpression as IntegerLiteral).value == 1;
    return hasPinnedHeader &&
        _hasNamedArg(args, 'loading') &&
        _hasNamedArg(args, 'queryVersion');
  }

  static bool _isValidFilterElement(CollectionElement element) {
    if (element is! InstanceCreationExpression) return false;
    final typeName = element.constructorName.type.name.lexeme;
    if (typeName != 'FoxyStringInput' && typeName != 'FoxyIntFilterInput') {
      return false;
    }
    return _hasNamedArg(element.argumentList, 'onSubmitted');
  }

  static NamedArgument? _namedArg(ArgumentList args, String name) {
    for (final arg in args.arguments) {
      if (arg is NamedArgument && arg.name.lexeme == name) return arg;
    }
    return null;
  }

  static ListLiteral? _resolveFilterList(
    Expression expr,
    Map<String, MethodDeclaration> methodsByName,
  ) {
    if (expr is ListLiteral) return expr;
    if (expr is MethodInvocation && expr.target == null) {
      final method = methodsByName[expr.methodName.name];
      if (method == null) return null;
      final body = method.body;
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
    }
    return null;
  }
}
