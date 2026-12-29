import 'package:yaml/yaml.dart';

/// Shared by the generator and the offline pack importer.
abstract final class LanguageSource {
  static final _field = RegExp(r'^[a-z][a-zA-Z0-9]*$|^-?[0-9]+$');
  static final _file = RegExp(r'^[a-z][a-z0-9]*(_[a-z0-9]+)*$');

  /// The same prefix identifies a file during import and template export.
  static String prefixOf(String name) {
    if (!name.endsWith('.yaml')) throw FormatException('Invalid file: $name');
    final parts = name.substring(0, name.length - 5).split('/');
    if (!parts.every(_file.hasMatch)) {
      throw FormatException('Invalid path: $name');
    }
    return parts
        .map(
          (part) => part.replaceAllMapped(
            RegExp('_([a-z0-9])'),
            (m) => m[1]!.toUpperCase(),
          ),
        )
        .join('.');
  }

  static Map<String, Object?> read(
    Map<String, String> files, {
    Set<String>? leaves,
  }) {
    final entries = <String, Object?>{};
    var nodes = 0;
    void visit(String path, Object? node, int depth) {
      if (++nodes > 50000 || depth > 24) {
        throw FormatException('Catalog too large: $path');
      }
      if (node is Map && !(leaves?.contains(path) ?? false)) {
        for (final entry in node.entries) {
          final key = entry.key;
          if (key is! String || !_field.hasMatch(key)) {
            throw FormatException('Invalid key: $path.$key');
          }
          visit('$path.$key', entry.value, depth + 1);
        }
        return;
      }
      if (depth == 0 || entries.containsKey(path)) {
        throw FormatException('Expected a unique mapping: $path');
      }
      entries[path] = node;
    }

    for (final file in files.entries) {
      final name = file.key;
      final path = prefixOf(name);
      visit(path, loadYaml(file.value, sourceUrl: Uri(path: name)), 0);
    }
    return entries;
  }
}
