import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:path/path.dart' as p;

/// Legacy 13-layer directory names under `packages/foxy/lib/<layer>/`.
///
/// Retained during the incremental migration to `app/` + `shared/` +
/// `feature/`; removed once all files have moved.
const foxyLayers = {
  'constant',
  'entity',
  'event',
  'exception',
  'infrastructure',
  'model',
  'page',
  'repository',
  'router',
  'theme',
  'use_case',
  'view_model',
  'widget',
};

/// Top-level zones of the target architecture under `packages/foxy/lib/`.
const foxyZones = {'app', 'shared', 'feature'};

const _featureRoles = {
  'definition',
  'entity',
  'model',
  'page',
  'picker',
  'repository',
  'semantics',
  'storage',
  'tool',
  'use_case',
  'view_model',
  'worker',
};

final _packagePattern = RegExp(
  r'/(?:packages/)?(foxy(?:_[a-z_]+)?)/(?:lib|test)/',
);

String? collectionLoopScope(String path) {
  if (isEntityFile(path)) return 'Entity';
  if (isViewModelFile(path)) return 'ViewModel';
  if (isViewFile(path)) return 'View';
  return null;
}

/// Returns the path of the compilation unit currently being analyzed,
/// preferring [RuleContext.currentUnit] so part files (like `*.g.dart`) report
/// their own file path instead of the defining library's path.
String currentFilePath(RuleContext context) {
  return context.currentUnit?.file.path ?? context.definingUnit.file.path;
}

/// Returns the semantic feature identifier for files under
/// `packages/foxy/lib/feature/...`:
/// - `lib/feature/game_data/<domain>/...` -> `'game_data/<domain>'`
/// - `lib/feature/<name>/...` -> `'<name>'`
String? foxyFeatureOf(String path) {
  final segments = _foxyLibSegments(path);
  if (segments == null || segments.length < 3 || segments[0] != 'feature') {
    return null;
  }
  if (segments[1] == 'game_data') {
    return segments.length >= 4 ? 'game_data/${segments[2]}' : 'game_data';
  }
  return segments[1];
}

/// Returns the legacy layer name under `foxy/lib/<layer>/...`, or `null` if
/// the file is outside the legacy layer directories.
String? foxyLayerOf(String path) {
  final segments = _foxyLibSegments(path);
  if (segments == null || segments.length < 2) return null;
  final layer = segments.first;
  return foxyLayers.contains(layer) ? layer : null;
}

/// Returns the logical role for a file under the new `app/` / `shared/` /
/// `feature/` layout, or `null` for legacy paths or root files.
String? foxyRoleOf(String path) {
  final segments = _foxyLibSegments(path);
  if (segments == null || segments.length < 2) return null;
  final zone = segments[0];
  if (zone == 'app') {
    if (segments.length >= 3) {
      return switch (segments[1]) {
        'di' => 'app/di',
        'router' => 'app/router',
        'catalog' => 'app/catalog',
        'theme' => 'app/theme',
        _ => 'app',
      };
    }
    return 'app';
  }
  if (zone == 'shared') {
    if (segments.length >= 3) {
      return switch (segments[1]) {
        'form' => 'shared/form',
        'platform' => 'shared/platform',
        'state' => 'shared/state',
        'ui' => 'shared/ui',
        _ => 'shared',
      };
    }
    return 'shared';
  }
  if (zone == 'feature') {
    if (segments.length >= 5 && segments[1] == 'game_data') {
      final role = segments[3];
      if (_featureRoles.contains(role)) return role;
      if (segments[3].endsWith('_di.dart')) return 'di';
    } else if (segments.length >= 4) {
      final role = segments[2];
      if (_featureRoles.contains(role)) return role;
    }
    return 'feature';
  }
  return null;
}

/// Returns the new top-level zone (`app`, `shared`, `feature`) under
/// `packages/foxy/lib/<zone>/...`, or `null`.
String? foxyZoneOf(String path) {
  final segments = _foxyLibSegments(path);
  if (segments == null || segments.length < 2) return null;
  final zone = segments.first;
  return foxyZones.contains(zone) ? zone : null;
}

bool isDetailPageFile(String path) {
  return isPageFile(path) && p.basename(path).endsWith('_detail_page.dart');
}

bool isEntityFile(String path) {
  if (!path.endsWith('.dart')) return false;
  final pkg = packageNameOf(path);
  if (pkg != null && pkg != 'foxy') return false;
  return path.contains(RegExp(r'[/\\]entity[/\\]')) ||
      p.basename(path).endsWith('_entity.dart');
}

bool isFoxyIconButtonImplementationFile(String path) {
  return isFoxyUiPackageFile(path) &&
      normalizePath(path).endsWith('/lib/src/button/foxy_icon_button.dart');
}

bool isFoxyPackageLibFile(String path) {
  if (isGeneratedFile(path)) return false;
  final pkg = packageNameOf(path);
  if (pkg != null && pkg != 'foxy') return false;
  return normalizePath(path).contains('/lib/');
}

bool isFoxyThemeImplementationFile(String path) {
  return isFoxyUiPackageFile(path) &&
      normalizePath(path).contains('/lib/src/theme/');
}

bool isFoxyUiPackageFile(String path) {
  return packageNameOf(path) == 'foxy_ui';
}

bool isGeneratedFile(String path) => path.endsWith('.g.dart');

bool isListPageFile(String path) {
  return isPageFile(path) && p.basename(path).endsWith('_list_page.dart');
}

bool isPageFile(String path) {
  if (isGeneratedFile(path)) return false;
  return foxyLayerOf(path) == 'page' || foxyRoleOf(path) == 'page';
}

bool isPageViewFile(String path) {
  return isPageFile(path) && p.basename(path).endsWith('_view.dart');
}

/// Whether [path] is a custom picker dialog widget file (not a delegate or
/// locale sub-editor) under either `lib/widget/picker/` or
/// `lib/shared/ui/picker/`.
bool isPickerWidgetFile(String path) {
  final normalized = normalizePath(path);
  final inLegacy =
      normalized.contains('/lib/widget/picker/') &&
      !normalized.contains('/lib/widget/picker/delegate/') &&
      !normalized.contains('/lib/widget/picker/locale/');
  final inShared =
      normalized.contains('/lib/shared/ui/picker/') &&
      !normalized.contains('/lib/shared/ui/picker/locale/');
  return inLegacy || inShared;
}

bool isRepositoryFile(String path) {
  return p.basename(path).endsWith('_repository.dart') ||
      foxyRoleOf(path) == 'repository';
}

/// Whether [path] is a UI file where keyboard shortcuts must use
/// `FoxyShortcut` (pages and shared/widget UI).
bool isShortcutUiFile(String path) {
  if (isGeneratedFile(path) || isTestFile(path)) return false;
  final layer = foxyLayerOf(path);
  if (layer != null) return layer == 'page' || layer == 'widget';
  final role = foxyRoleOf(path);
  if (role != null) return role == 'page' || role == 'shared/ui';
  return true;
}

bool isTestFile(String path) {
  final normalized = normalizePath(path);
  if (normalized.endsWith('_test.dart')) return true;
  if (normalized.contains('/lib/')) return false;
  return normalized.contains('/test/');
}

bool isUiSourceFile(String path) {
  if (isGeneratedFile(path)) return false;
  final pkg = packageNameOf(path);
  if (pkg != null && pkg != 'foxy' && pkg != 'foxy_ui') return false;
  return normalizePath(path).contains('/lib/');
}

bool isViewFile(String path) {
  return p.basename(path).endsWith('_view.dart');
}

bool isViewModelFile(String path) {
  final name = p.basename(path);
  return name.contains('_view_model.dart') ||
      name.contains('collection_editor_view_model.dart') ||
      name.contains('single_editor_view_model.dart') ||
      name.contains('detail_view_model.dart') ||
      name.contains('list_view_model.dart') ||
      name.contains('read_view_model.dart') ||
      name.contains('workflow_view_model.dart') ||
      name.contains('state_view_model.dart');
}

String normalizePath(String path) => path.replaceAll('\\', '/');

/// Extracts the workspace package name (e.g. `foxy`, `foxy_ui`) from
/// [path], or returns `null` if the path does not carry a workspace package
/// segment (such as default `analyzer_testing` virtual paths).
String? packageNameOf(String path) {
  final match = _packagePattern.firstMatch(normalizePath(path));
  return match?.group(1);
}

List<String>? _foxyLibSegments(String path) {
  final pkg = packageNameOf(path);
  if (pkg != null && pkg != 'foxy') return null;
  final normalized = normalizePath(path);
  final libIndex = normalized.lastIndexOf('/lib/');
  if (libIndex < 0) return null;
  final relative = normalized.substring(libIndex + 5);
  if (relative.isEmpty) return null;
  return relative.split('/');
}
