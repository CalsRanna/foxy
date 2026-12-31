import 'language_schema.dart';

/// Foxy-specific catalog conventions checked at generation time.
abstract final class FoxyCatalogRules {
  static const _constAlsoNamespaces = {'assets', 'language', 'tabs'};
  static const _staticNamespaces = {'filters', 'uiDefaults'};
  static final _filterLabel = RegExp(
    r'^[^\s()\uFF08\uFF09]+(?: [^\s()\uFF08\uFF09]+)*\uFF08[A-Za-z0-9_ /.]+\uFF09$',
  );

  /// Static definitions are consumed through grouped `Foxy*Messages` constants,
  /// including numeric keys, and skip generating fluent accessor trees.
  static bool constantsOnly(String path) =>
      path.startsWith('game.') ||
      path.startsWith('metadata.') ||
      _staticNamespaces.contains(path.split('.').first);

  /// Whether [path] emits a compile-time constant in a grouped `Foxy*Messages`
  /// class. Runtime-only namespaces (such as `common` or `modules`) are read
  /// through `context.t` and `FoxyTexts.msg` accessors instead.
  static bool emitsConstMessage(String path) =>
      constantsOnly(path) ||
      _constAlsoNamespaces.contains(path.split('.').first);

  static void validateBase(LanguageTerm term, String? text) {
    final path = term.path;
    if (path.startsWith('filters.') &&
        (text == null || !_filterLabel.hasMatch(text))) {
      throw FormatException('Invalid filter label format: $path');
    }
    if (!constantsOnly(path)) return;
    if (term.names.isNotEmpty ||
        (term.ref != null && !path.startsWith('game.'))) {
      throw FormatException('Expected static metadata: $path');
    }
  }
}
