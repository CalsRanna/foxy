import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Enforces architectural dependency boundaries across `packages/foxy/lib/`.
///
/// Checks imports and exports across `app/`, `shared/` and `feature/`, including
/// feature roles and the isolation of game data from application features.
class LayerDependencyBoundary extends AnalysisRule {
  static const LintCode code = LintCode(
    'layer_dependency_boundary',
    "The '{0}' layer must not depend on '{1}'.",
    correctionMessage:
        'Remove the cross-layer dependency or move the shared contract to a '
        'lower layer (such as foxy_core or shared/).',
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
  static const _allowedRoles = <String, Set<String>>{
    'app/theme': {'app/theme', 'model', 'shared/platform'},
    'app/router': {'app/router', 'app/catalog', 'entity', 'model', 'page'},
    'app/catalog': {
      'shared/l10n',
      'app/catalog',
      'app/router',
      'entity',
      'model',
      'repository',
      'view_model',
    },
    'shared/form': {'shared/form', 'shared/l10n', 'model'},
    'shared/l10n': {'shared/l10n'},
    'shared/platform': {'shared/platform', 'app/theme', 'model'},
    'shared/state': {
      'shared/state',
      'shared/l10n',
      'shared/platform',
      'app/theme',
      'model',
    },
    'shared/ui': {
      'shared/l10n',
      'shared/ui',
      'shared/form',
      'shared/platform',
      'shared/state',
      'app/theme',
      'app/router',
      'app/catalog',
      'model',
      'entity',
      'view_model',
    },
    'entity': {'entity', 'model', 'definition', 'semantics'},
    'model': {'model', 'definition', 'entity'},
    'definition': {'definition', 'model'},
    'semantics': {'semantics', 'definition', 'model', 'entity'},
    'storage': {'storage', 'model', 'definition'},
    'worker': {'worker', 'definition', 'model'},
    'repository': {'repository', 'entity', 'model', 'definition'},
    'use_case': {
      'shared/l10n',
      'use_case',
      'repository',
      'entity',
      'model',
      'definition',
      'semantics',
      'storage',
      'worker',
      'tool',
      'app/catalog',
    },
    'tool': {
      'shared/l10n',
      'tool',
      'use_case',
      'repository',
      'entity',
      'model',
      'definition',
      'semantics',
      'app/catalog',
      'app/router',
    },
    'view_model': {
      'shared/l10n',
      'view_model',
      'use_case',
      'tool',
      'repository',
      'entity',
      'model',
      'definition',
      'semantics',
      'storage',
      'worker',
      'shared/form',
      'shared/platform',
      'shared/state',
      'app/catalog',
      'app/theme',
    },
    'picker': {
      'shared/l10n',
      'picker',
      'use_case',
      'repository',
      'entity',
      'model',
      'definition',
      'shared/ui',
      'shared/form',
      'shared/state',
      'app/theme',
    },
    'page': {
      'shared/l10n',
      'page',
      'picker',
      'view_model',
      'use_case',
      'entity',
      'model',
      'definition',
      'semantics',
      'shared/ui',
      'shared/form',
      'shared/platform',
      'shared/state',
      'app/router',
      'app/catalog',
      'app/theme',
    },
  };

  static const _nonUiRoles = {
    'entity',
    'model',
    'definition',
    'semantics',
    'storage',
    'worker',
  };

  static const _uiPackages = {
    'flutter',
    'hugeicons_stroke_font',
    'lucide_icons_flutter',
    'shadcn_ui',
    'signals_flutter',
  };

  static const _signalPackages = {'signals', 'signals_flutter'};

  static const _foxyUiThemeModelAllowedRoles = {
    'app',
    'app/theme',
    'model',
    'page',
    'picker',
    'repository',
    'shared/platform',
    'shared/state',
    'shared/ui',
    'use_case',
    'view_model',
  };

  static const _foxyUiAllowedRoles = {
    'app',
    'app/theme',
    'shared/ui',
    'picker',
    'page',
  };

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

    final rawUri = node.uri.stringValue;
    if (rawUri == null || rawUri.isEmpty) return;
    final uri = Uri.tryParse(rawUri);
    if (uri == null) return;

    final role = foxyRoleOf(path);
    if (role == null || role == 'app/di' || role == 'di' || role == 'app') {
      return;
    }

    if (uri.scheme == 'dart') {
      if (_nonUiRoles.contains(role) && uri.path == 'ui') {
        rule.reportAtNode(node, arguments: [role, rawUri]);
      }
      return;
    }

    if (uri.scheme != 'package') return;
    final segments = uri.pathSegments;
    if (segments.isEmpty) return;
    final targetPackage = segments.first;

    if (targetPackage == 'foxy') {
      final targetPath = '/packages/foxy/lib/${segments.skip(1).join('/')}';
      if (foxyZoneOf(path) == 'shared' && foxyZoneOf(targetPath) == 'feature') {
        rule.reportAtNode(node, arguments: [role, rawUri]);
        return;
      }

      // Game data may reference other game domains, but no other feature.
      final sourceFeature = foxyFeatureOf(path);
      final targetFeature = foxyFeatureOf(targetPath);
      if (sourceFeature != null &&
          sourceFeature.startsWith('game_data/') &&
          targetFeature != null &&
          !targetFeature.startsWith('game_data/')) {
        rule.reportAtNode(node, arguments: [sourceFeature, rawUri]);
        return;
      }

      final targetRole = foxyRoleOf(targetPath);
      final allowed = _allowedRoles[role];
      if (allowed != null &&
          (targetRole == null || !allowed.contains(targetRole))) {
        rule.reportAtNode(node, arguments: [role, rawUri]);
      }
      return;
    }

    if (targetPackage == 'foxy_ui') {
      if (rawUri == 'package:foxy_ui/foxy_theme_model.dart') {
        if (!_foxyUiThemeModelAllowedRoles.contains(role)) {
          rule.reportAtNode(node, arguments: [role, rawUri]);
        }
        return;
      }
      if (!_foxyUiAllowedRoles.contains(role)) {
        rule.reportAtNode(node, arguments: [role, rawUri]);
      }
      return;
    }

    if (_nonUiRoles.contains(role) && _uiPackages.contains(targetPackage)) {
      rule.reportAtNode(node, arguments: [role, rawUri]);
      return;
    }

    if ((role == 'use_case' || role == 'tool') &&
        _signalPackages.contains(targetPackage)) {
      rule.reportAtNode(node, arguments: [role, rawUri]);
    }
  }
}
