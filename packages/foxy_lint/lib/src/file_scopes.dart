import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:path/path.dart' as p;

/// Top-level zones under `packages/foxy/lib/`.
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
  r'/(?:packages/)?(foxy(?:_[a-z0-9_]+)?)/(?:lib|test)/',
);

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

/// Returns the role under `app/`, `shared/` or `feature/`, or `null` outside these zones.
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
        'l10n' => 'shared/l10n',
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

/// Returns the top-level zone (`app`, `shared`, `feature`) under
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

bool isFoxyButtonImplementationFile(String path) {
  return isFoxyUiPackageFile(path) &&
      normalizePath(path).endsWith('/lib/src/button/foxy_button.dart');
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
  return foxyRoleOf(path) == 'page';
}

bool isPageViewFile(String path) {
  return isPageFile(path) && p.basename(path).endsWith('_view.dart');
}

/// Custom picker dialogs exclude the nested locale editors.
bool isPickerWidgetFile(String path) {
  final normalized = normalizePath(path);
  return normalized.contains('/lib/shared/ui/picker/') &&
      !normalized.contains('/lib/shared/ui/picker/locale/');
}

bool isRepositoryFile(String path) {
  return p.basename(path).endsWith('_repository.dart') ||
      foxyRoleOf(path) == 'repository';
}

/// Whether [path] is a UI file where keyboard shortcuts must use
/// `FoxyShortcut` (pages and shared UI).
bool isShortcutUiFile(String path) {
  if (isGeneratedFile(path) || isTestFile(path)) return false;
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
