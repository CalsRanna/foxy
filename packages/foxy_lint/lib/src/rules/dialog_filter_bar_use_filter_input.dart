import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Searchable dialogs and custom picker dialogs must build their filter fields
/// with `FoxyDialog.filterBar` and `FoxyDialog.filterInput` so Enter-to-search
/// and clear controls stay consistent across pickers and export dialogs.
class DialogFilterBarUseFilterInput extends AnalysisRule {
  static const LintCode code = LintCode(
    'dialog_filter_bar_use_filter_input',
    'Searchable dialogs must use FoxyDialog.filterBar with '
        'FoxyDialog.filterInput fields.',
    correctionMessage:
        'Build filter fields with FoxyDialog.filterInput inside '
        'FoxyDialog.filterBar so Enter submission and clear behavior stay '
        'uniform.',
    severity: DiagnosticSeverity.WARNING,
  );

  DialogFilterBarUseFilterInput()
    : super(
        name: 'dialog_filter_bar_use_filter_input',
        description:
            'Requires FoxyDialog.filterBar fields and picker dialogs to use '
            'FoxyDialog.filterInput.',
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
  final filterBarCalls = <MethodInvocation>[];
  final dialogCreations = <InstanceCreationExpression>[];
  var hasDataTable = false;

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final name = node.constructorName.type.name.lexeme;
    if (name == 'FoxyDialog') {
      dialogCreations.add(node);
    } else if (name == 'FoxyDataTable') {
      hasDataTable = true;
    }
    super.visitInstanceCreationExpression(node);
  }

  @override
  void visitMethodInvocation(MethodInvocation node) {
    final target = node.target;
    if (target is SimpleIdentifier &&
        target.name == 'FoxyDialog' &&
        node.methodName.name == 'filterBar') {
      filterBarCalls.add(node);
    }
    super.visitMethodInvocation(node);
  }
}

class _UnitVisitor extends SimpleAstVisitor<void> {
  final DialogFilterBarUseFilterInput rule;

  final RuleContext context;

  _UnitVisitor(this.rule, this.context);

  @override
  void visitCompilationUnit(CompilationUnit node) {
    final path = normalizePath(currentFilePath(context));
    if (!isFoxyPackageLibFile(path)) return;
    if (path.endsWith('/foxy_dialog.dart')) return;

    final collector = _Collector();
    node.accept(collector);

    for (final call in collector.filterBarCalls) {
      final fieldsArg = _namedArg(call.argumentList, 'fields');
      if (fieldsArg == null) {
        rule.reportAtNode(call.methodName);
        continue;
      }
      _checkFieldsExpression(fieldsArg.argumentExpression);
    }

    // Custom picker dialogs under widget/picker/ that render a FoxyDataTable
    // inside FoxyDialog must wire their search bar through FoxyDialog.filterBar.
    final isPickerWidget =
        path.contains('/lib/widget/picker/') &&
        !path.contains('/lib/widget/picker/delegate/') &&
        !path.contains('/lib/widget/picker/locale/');
    if (isPickerWidget &&
        collector.dialogCreations.isNotEmpty &&
        collector.hasDataTable &&
        collector.filterBarCalls.isEmpty) {
      rule.reportAtNode(collector.dialogCreations.first.constructorName);
    }
  }

  void _checkFieldsExpression(Expression expr) {
    if (expr is ListLiteral) {
      for (final element in expr.elements) {
        if (!_isFilterInputElement(element)) {
          rule.reportAtNode(element);
        }
      }
      return;
    }

    // Support `iterable.map((...) => FoxyDialog.filterInput(...)).toList()`.
    if (expr is MethodInvocation && expr.methodName.name == 'toList') {
      final target = expr.target;
      if (target is MethodInvocation && target.methodName.name == 'map') {
        final callback = target.argumentList.arguments.firstOrNull;
        if (callback is FunctionExpression &&
            _functionReturnsFilterInput(callback)) {
          return;
        }
      }
    }

    rule.reportAtNode(expr);
  }

  static bool _functionReturnsFilterInput(FunctionExpression fn) {
    final body = fn.body;
    if (body is ExpressionFunctionBody) {
      return _isFilterInputCall(body.expression);
    }
    if (body is BlockFunctionBody) {
      var sawReturn = false;
      for (final statement in body.block.statements) {
        if (statement is ReturnStatement) {
          sawReturn = true;
          final returned = statement.expression;
          if (returned == null || !_isFilterInputCall(returned)) {
            return false;
          }
        }
      }
      return sawReturn;
    }
    return false;
  }

  static bool _isFilterInputCall(Expression expr) {
    if (expr is! MethodInvocation) return false;
    final target = expr.target;
    return target is SimpleIdentifier &&
        target.name == 'FoxyDialog' &&
        expr.methodName.name == 'filterInput';
  }

  static bool _isFilterInputElement(CollectionElement element) {
    if (element is Expression) return _isFilterInputCall(element);
    if (element is IfElement) {
      final thenOk = _isFilterInputElement(element.thenElement);
      final elseEl = element.elseElement;
      return thenOk && (elseEl == null || _isFilterInputElement(elseEl));
    }
    return false;
  }

  static NamedArgument? _namedArg(ArgumentList args, String name) {
    for (final arg in args.arguments) {
      if (arg is NamedArgument && arg.name.lexeme == name) return arg;
    }
    return null;
  }
}
