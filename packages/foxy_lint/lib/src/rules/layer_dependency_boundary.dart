import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Enforces layer dependency boundaries inside `packages/foxy/lib/<layer>/`.
///
/// Covers:
/// - The 13-layer dependency matrix between `package:foxy/<layer>/...` imports.
/// - Banning UI/Flutter imports in `entity/` and `model/`.
/// - Banning reactive `signals` imports in `use_case/`.
/// - Limiting `package:foxy_widget/` to `widget/`, `page/`, and `theme/`.
/// - Allowing `widget/picker/delegate/` to depend on `repository/`.
class LayerDependencyBoundary extends AnalysisRule {
  static const LintCode code = LintCode(
    'layer_dependency_boundary',
    "The '{0}' layer must not depend on '{1}'.",
    correctionMessage:
        'Remove the cross-layer dependency or move the shared contract to a '
        'lower layer (such as model/ or constant/).',
    severity: DiagnosticSeverity.WARNING,
  );

  LayerDependencyBoundary()
    : super(
        name: 'layer_dependency_boundary',
        description:
            'Enforces architectural layer boundaries across foxy/lib/.',
      );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    final visitor = _Visitor(this, context);
    registry
      ..addImportDirective(this, visitor)
      ..addExportDirective(this, visitor);
  }
}

class _Visitor extends SimpleAstVisitor<void> {
  static const _allowedLayers = <String, Set<String>>{
    'constant': {'constant', 'model'},
    'entity': {'constant', 'entity', 'model'},
    'event': {'entity', 'event', 'infrastructure', 'model'},
    'exception': {'exception'},
    'model': {'constant', 'model'},
    'theme': {'model', 'theme'},
    'infrastructure': {'constant', 'exception', 'infrastructure', 'model'},
    'repository': {
      'constant',
      'entity',
      'exception',
      'infrastructure',
      'model',
      'repository',
    },
    'use_case': {
      'constant',
      'entity',
      'event',
      'exception',
      'infrastructure',
      'model',
      'repository',
      'use_case',
    },
    'view_model': {
      'constant',
      'entity',
      'event',
      'exception',
      'infrastructure',
      'model',
      'repository',
      'use_case',
      'view_model',
    },
    'router': {'entity', 'model', 'page', 'router'},
    'widget': {
      'constant',
      'entity',
      'exception',
      'infrastructure',
      'model',
      'router',
      'theme',
      'view_model',
      'widget',
    },
    'page': {
      'constant',
      'entity',
      'exception',
      'infrastructure',
      'model',
      'page',
      'router',
      'theme',
      'use_case',
      'view_model',
      'widget',
    },
  };

  static const _uiPackages = {
    'flutter',
    'lucide_icons_flutter',
    'shadcn_ui',
    'signals_flutter',
  };

  static const _signalPackages = {'signals', 'signals_flutter'};

  final LayerDependencyBoundary rule;

  final RuleContext context;

  _Visitor(this.rule, this.context);

  @override
  void visitExportDirective(ExportDirective node) => _check(node);

  @override
  void visitImportDirective(ImportDirective node) => _check(node);

  void _check(NamespaceDirective node) {
    final path = currentFilePath(context);
    if (isGeneratedFile(path)) return;

    final layer = foxyLayerOf(path) ?? (isEntityFile(path) ? 'entity' : null);
    if (layer == null) return;
    final baseAllowed = _allowedLayers[layer];
    if (baseAllowed == null) return;

    final rawUri = node.uri.stringValue;
    if (rawUri == null || rawUri.isEmpty) return;
    final uri = Uri.tryParse(rawUri);
    if (uri == null) return;

    if (uri.scheme == 'dart') {
      if ((layer == 'entity' || layer == 'model') && uri.path == 'ui') {
        rule.reportAtNode(node, arguments: [layer, rawUri]);
      }
      return;
    }

    if (uri.scheme != 'package') return;
    final segments = uri.pathSegments;
    if (segments.isEmpty) return;
    final targetPackage = segments.first;

    final allowed = isWidgetPickerDelegateFile(path)
        ? {...baseAllowed, 'repository'}
        : baseAllowed;

    if (targetPackage == 'foxy') {
      if (segments.length < 2 || !allowed.contains(segments[1])) {
        rule.reportAtNode(node, arguments: [layer, rawUri]);
      }
      return;
    }

    if (targetPackage == 'foxy_widget') {
      final allowsFoxyWidget = allowed.contains('widget') || layer == 'theme';
      if (!allowsFoxyWidget) {
        rule.reportAtNode(node, arguments: [layer, rawUri]);
      }
      return;
    }

    if ((layer == 'entity' || layer == 'model') &&
        _uiPackages.contains(targetPackage)) {
      rule.reportAtNode(node, arguments: [layer, rawUri]);
      return;
    }

    if (layer == 'use_case' && _signalPackages.contains(targetPackage)) {
      rule.reportAtNode(node, arguments: [layer, rawUri]);
    }
  }
}
