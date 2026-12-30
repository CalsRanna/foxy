import 'language_schema.dart';

/// Foxy-specific catalog conventions checked at generation time.
abstract final class FoxyCatalogRules {
  static const _staticNamespaces = {'metadata', 'filters', 'uiDefaults'};
  static final _filterLabel = RegExp(
    r'^[^\s()\uFF08\uFF09]+(?: [^\s()\uFF08\uFF09]+)*\uFF08[A-Za-z0-9_ /.]+\uFF09$',
  );

  /// Static definitions are consumed through grouped `Foxy*Messages` constants,
  /// including numeric keys.
  static bool constantsOnly(String path) =>
      path.startsWith('game.') ||
      _staticNamespaces.contains(path.split('.').first);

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
