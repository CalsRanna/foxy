import 'dart:io';

import 'package:path/path.dart' as p;

/// Shared naming and locale-reading helpers used by both `generate_i18n.dart`
/// and `UnusedI18nScanner` so catalog symbol mapping stays single-sourced.
abstract final class CatalogSymbols {
  static const _constGroupSingular = {
    'assets': 'Asset',
    'filters': 'Filter',
    'tabs': 'Tab',
    'uiDefaults': 'UiDefault',
  };

  static const _metadataGroupSingular = {'tables': 'Table'};

  /// Returns the generated accessor type name for a catalog [groupPath]
  /// (`''` maps to `FoxyMessageAccessors`, nested paths to `<Pascal>Terms`).
  static String accessorTypeOf(String groupPath) => groupPath.isEmpty
      ? 'FoxyMessageAccessors'
      : '${upper(symbolOf(groupPath))}Terms';

  /// Maps a catalog [path] to its grouped `Foxy*Messages` class, namespace, and
  /// `static const` member name.
  static ({String className, String namespace, String member}) constTargetOf(
    String path,
  ) {
    final parts = path.split('.');
    if (parts.first == 'game') {
      if (parts.length < 3) {
        throw FormatException('Expected game.<domain>.<key>: $path');
      }
      return (
        className: 'FoxyGame${upper(parts[1])}Messages',
        namespace: 'game.${parts[1]}',
        member: symbolOf(parts.skip(2).join('.')),
      );
    }
    if (parts.first == 'metadata') {
      if (parts.length < 3) {
        throw FormatException('Expected metadata.<group>.<key>: $path');
      }
      final group = _metadataGroupSingular[parts[1]] ?? upper(parts[1]);
      return (
        className: 'FoxyMetadata${group}Messages',
        namespace: 'metadata.${parts[1]}',
        member: symbolOf(parts.skip(2).join('.')),
      );
    }
    if (parts.length < 2) {
      throw FormatException('Expected <namespace>.<key>: $path');
    }
    final group = _constGroupSingular[parts.first] ?? upper(parts.first);
    return (
      className: 'Foxy${group}Messages',
      namespace: parts.first,
      member: symbolOf(parts.skip(1).join('.')),
    );
  }

  /// Reads all `.yaml` files under [localeDir] keyed by POSIX relative paths.
  static Map<String, String> readLocaleFiles(String localeDir) {
    final root = Directory(localeDir);
    return {
      for (final file
          in root
              .listSync(recursive: true, followLinks: false)
              .whereType<File>())
        if (file.path.endsWith('.yaml'))
          p.relative(file.path, from: root.path).split(p.separator).join('/'):
              file.readAsStringSync(),
    };
  }

  static String snakeCase(String pascalCase) => pascalCase
      .replaceAllMapped(
        RegExp('(?<=[a-z0-9])([A-Z])'),
        (match) => '_${match[1]!}',
      )
      .toLowerCase();

  static String symbolOf(String path) {
    final parts = path.split('.');
    return parts.first + parts.skip(1).map(upper).join();
  }

  static String upper(String value) =>
      value[0].toUpperCase() + value.substring(1);
}
