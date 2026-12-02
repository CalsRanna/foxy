import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:path/path.dart' as p;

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

/// Returns the layer name under `foxy/lib/<layer>/...`, or `null` if the file
/// is outside the app's layer directories (e.g., another package or `lib/`
/// root entrypoints).
String? foxyLayerOf(String path) {
  final pkg = packageNameOf(path);
  if (pkg != null && pkg != 'foxy') return null;
  final normalized = normalizePath(path);
  final libIndex = normalized.lastIndexOf('/lib/');
  if (libIndex < 0) return null;
  final relative = normalized.substring(libIndex + 5);
  final slashIndex = relative.indexOf('/');
  if (slashIndex < 0) return null;
  final layer = relative.substring(0, slashIndex);
  return foxyLayers.contains(layer) ? layer : null;
}

bool isDetailPageFile(String path) {
  return isPageFile(path) && p.basename(path).endsWith('_detail_page.dart');
}

bool isEntityFile(String path) {
  if (!path.endsWith('.dart')) return false;
  return path.contains(RegExp(r'[/\\]entity[/\\]')) ||
      p.basename(path).endsWith('_entity.dart');
}

bool isFoxyPackageLibFile(String path) {
  if (isGeneratedFile(path)) return false;
  final pkg = packageNameOf(path);
  if (pkg != null && pkg != 'foxy') return false;
  return normalizePath(path).contains('/lib/');
}

bool isFoxyWidgetPackageFile(String path) {
  return packageNameOf(path) == 'foxy_widget';
}

bool isGeneratedFile(String path) => path.endsWith('.g.dart');

bool isListPageFile(String path) {
  return isPageFile(path) && p.basename(path).endsWith('_list_page.dart');
}

bool isPageFile(String path) {
  if (isGeneratedFile(path)) return false;
  return foxyLayerOf(path) == 'page';
}

bool isPageViewFile(String path) {
  return isPageFile(path) && p.basename(path).endsWith('_view.dart');
}

bool isRepositoryFile(String path) {
  return p.basename(path).endsWith('_repository.dart');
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
  if (pkg != null && pkg != 'foxy' && pkg != 'foxy_widget') return false;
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

bool isWidgetPickerDelegateFile(String path) {
  return normalizePath(path).contains('/lib/widget/picker/delegate/');
}

String normalizePath(String path) => path.replaceAll('\\', '/');

/// Extracts the workspace package name (e.g. `foxy`, `foxy_widget`) from
/// [path], or returns `null` if the path does not carry a workspace package
/// segment (such as default `analyzer_testing` virtual paths).
String? packageNameOf(String path) {
  final match = _packagePattern.firstMatch(normalizePath(path));
  return match?.group(1);
}
