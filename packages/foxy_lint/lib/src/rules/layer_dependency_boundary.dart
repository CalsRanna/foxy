import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/error/error.dart';
import 'package:foxy_lint/src/file_scopes.dart';

/// Enforces architectural dependency boundaries across `packages/foxy/lib/`.
///
/// Supports both the legacy 13-layer layout (`packages/foxy/lib/<layer>/`) and
/// the target 3-zone layout (`app/`, `shared/`, `feature/`) during incremental
/// migration:
/// - Legacy layer matrix between `package:foxy/<layer>/...` imports.
/// - Target zone/role boundaries (`shared/` isolated from `feature/`, feature
///   role direction `entity -> repository -> use_case -> view_model -> page`,
///   and vertical isolation of `feature/game_data/*`).
/// - Banning UI/Flutter imports in data/model/entity/definition/worker roles.
/// - Banning reactive `signals` imports in `use_case/` and `tool/`.
/// - Limiting `package:foxy_ui/` to UI/theme/picker layers.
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
  static const _allowedLegacyLayers = <String, Set<String>>{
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

  /// Allowed logical roles for each target-layout role.
  static const _allowedNewRoles = <String, Set<String>>{
    'app/theme': {'app/theme', 'model', 'shared/platform'},
    'app/router': {'app/router', 'app/catalog', 'entity', 'model', 'page'},
    'app/catalog': {
      'app/catalog',
      'app/router',
      'constant',
      'entity',
      'model',
      'repository',
      'view_model',
    },
    'shared/form': {'shared/form', 'model', 'constant'},
    'shared/platform': {'shared/platform', 'app/theme', 'model', 'constant'},
    'shared/state': {
      'shared/state',
      'shared/platform',
      'app/theme',
      'model',
      'constant',
    },
    'shared/ui': {
      'shared/ui',
      'shared/form',
      'shared/platform',
      'shared/state',
      'app/theme',
      'app/router',
      'app/catalog',
      'constant',
      'model',
      'entity',
      'widget',
      'theme',
      'router',
      'infrastructure',
      'exception',
      'view_model',
    },
    'entity': {'entity', 'model', 'definition', 'constant', 'semantics'},
    'model': {'model', 'definition', 'constant', 'entity'},
    'definition': {'definition', 'model', 'constant'},
    'semantics': {'semantics', 'definition', 'model', 'constant', 'entity'},
    'storage': {'storage', 'model', 'constant', 'definition'},
    'worker': {'worker', 'definition', 'model', 'constant', 'infrastructure'},
    'repository': {
      'repository',
      'entity',
      'model',
      'definition',
      'constant',
      'infrastructure',
      'exception',
    },
    'use_case': {
      'use_case',
      'repository',
      'entity',
      'model',
      'definition',
      'semantics',
      'storage',
      'worker',
      'tool',
      'constant',
      'infrastructure',
      'event',
      'exception',
      'app/catalog',
    },
    'tool': {
      'tool',
      'use_case',
      'repository',
      'entity',
      'model',
      'definition',
      'semantics',
      'constant',
      'app/catalog',
      'app/router',
    },
    'view_model': {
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
      'constant',
      'infrastructure',
      'event',
      'exception',
    },
    'picker': {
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
      'constant',
      'widget',
      'theme',
      'exception',
    },
    'page': {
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
      'constant',
      'infrastructure',
      'router',
      'theme',
      'widget',
      'exception',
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

  static const _gameDataForbiddenFeatures = {
    'agent',
    'data_sync',
    'shell',
    'activity_log',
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

    final zone = foxyZoneOf(path);
    if (zone != null) {
      _checkNewLayout(node, path, zone, uri, rawUri);
      return;
    }

    final layer = foxyLayerOf(path) ?? (isEntityFile(path) ? 'entity' : null);
    if (layer == null) return;
    _checkLegacyLayout(node, path, layer, uri, rawUri);
  }

  void _checkLegacyLayout(
    NamespaceDirective node,
    String path,
    String layer,
    Uri uri,
    String rawUri,
  ) {
    final baseAllowed = _allowedLegacyLayers[layer];
    if (baseAllowed == null) return;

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

    if (targetPackage == 'foxy') {
      if (segments.length < 2) {
        rule.reportAtNode(node, arguments: [layer, rawUri]);
        return;
      }
      final targetLayer = _legacyEquivalentLayerOf(segments);
      if (targetLayer == null || !baseAllowed.contains(targetLayer)) {
        rule.reportAtNode(node, arguments: [layer, rawUri]);
      }
      return;
    }

    if (targetPackage == 'foxy_ui') {
      final allowsFoxyUi = baseAllowed.contains('widget') || layer == 'theme';
      if (!allowsFoxyUi) {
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

  void _checkNewLayout(
    NamespaceDirective node,
    String path,
    String zone,
    Uri uri,
    String rawUri,
  ) {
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
      final targetPath = 'lib/${segments.skip(1).join('/')}';
      final targetZone = _zoneOfTargetSegments(segments);
      final targetFeature = _featureOfTargetSegments(segments);

      // `shared/` must never depend on `feature/` or `app/di`.
      if (zone == 'shared' && targetZone == 'feature') {
        rule.reportAtNode(node, arguments: [role, rawUri]);
        return;
      }

      // Vertical isolation: `feature/game_data/*` must not depend on
      // non-game-data features (`agent`, `data_sync`, `shell`, `activity_log`).
      final sourceFeature = foxyFeatureOf(path);
      if (sourceFeature != null &&
          sourceFeature.startsWith('game_data/') &&
          targetFeature != null &&
          _gameDataForbiddenFeatures.contains(targetFeature)) {
        rule.reportAtNode(node, arguments: [sourceFeature, rawUri]);
        return;
      }

      final targetRole = _roleOfTargetSegments(segments, targetPath);
      final allowed = _allowedNewRoles[role];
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

  static String? _featureOfTargetSegments(List<String> segments) {
    if (segments.length < 3 || segments[1] != 'feature') return null;
    if (segments[2] == 'game_data') {
      return segments.length >= 4 ? 'game_data/${segments[3]}' : 'game_data';
    }
    return segments[2];
  }

  /// Maps a target `package:foxy/...` import onto its legacy layer name so
  /// legacy files can cleanly import already-migrated files during transition.
  static String? _legacyEquivalentLayerOf(List<String> segments) {
    final first = segments[1];
    if (foxyLayers.contains(first)) return first;
    final fileName = segments.last;
    if (first == 'app' && segments.length >= 3) {
      return switch (segments[2]) {
        'theme' =>
          fileName == 'foxy_theme_mode.dart' ||
                  fileName == 'foxy_theme_preset.dart' ||
                  fileName == 'system_font.dart'
              ? 'model'
              : 'theme',
        'router' => 'router',
        'catalog' =>
          fileName.endsWith('_entity.dart')
              ? 'entity'
              : fileName.endsWith('_repository.dart')
              ? 'repository'
              : fileName.endsWith('_view_model.dart')
              ? 'view_model'
              : fileName == 'table_display_names.dart'
              ? 'constant'
              : 'router',
        _ => null,
      };
    }
    if (first == 'shared' && segments.length >= 3) {
      return switch (segments[2]) {
        'form' => 'view_model',
        'state' => 'view_model',
        'platform' => 'infrastructure',
        'ui' => fileName == 'signed_entity_source.dart' ? 'model' : 'widget',
        _ => null,
      };
    }
    if (first == 'feature') {
      final role = _roleOfTargetSegments(
        segments,
        'lib/${segments.skip(1).join('/')}',
      );
      return switch (role) {
        'entity' => 'entity',
        'model' => 'model',
        'definition' || 'semantics' => 'constant',
        'storage' || 'worker' => 'infrastructure',
        'repository' => 'repository',
        'use_case' || 'tool' => 'use_case',
        'view_model' => 'view_model',
        'picker' => 'widget',
        'page' => 'page',
        _ => null,
      };
    }
    return null;
  }

  static String? _roleOfTargetSegments(
    List<String> segments,
    String syntheticPath,
  ) {
    if (segments.length < 2) return null;
    final first = segments[1];
    if (foxyLayers.contains(first)) return first;
    return foxyRoleOf('/packages/foxy/$syntheticPath');
  }

  static String? _zoneOfTargetSegments(List<String> segments) {
    if (segments.length < 2) return null;
    final first = segments[1];
    return foxyZones.contains(first) ? first : null;
  }
}
