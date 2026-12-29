part of 'foxy_texts.dart';

/// Export only the user-facing template, never the base parameter types.
final class LanguageTemplate {
  static const chinese = LanguageTemplate._(FoxyCatalogZh.entries);
  static const english = LanguageTemplate._(FoxyCatalogEn.entries);

  final List<Object> _entries;

  const LanguageTemplate._(this._entries);

  /// Include every key a translator can override, even inherited ones.
  Map<String, Object> get terms => {
    for (final id in FoxyTextId.values)
      id.path: _decompileEntry(_entries[id.index], id.names),
  };

  /// Translator catalog grouped by relative YAML file path and nested keys,
  /// preserving the exact directory layout of the source locale files.
  Map<String, Map<String, Object>> catalogFiles() {
    final files = <String, Map<String, Object>>{};
    for (final id in FoxyTextId.values) {
      final segments = id.path.split('.');
      String? filePath;
      var prefixLength = segments.length - 1;
      while (prefixLength > 0) {
        final candidate = segments.sublist(0, prefixLength).join('.');
        final match = _filePaths[candidate];
        if (match != null) {
          filePath = match;
          break;
        }
        prefixLength--;
      }
      if (filePath == null) {
        throw StateError('No catalog file mapping for ${id.path}');
      }
      var node = files.putIfAbsent(filePath, () => <String, Object>{});
      for (var i = prefixLength; i < segments.length - 1; i++) {
        node = node.putIfAbsent(
          segments[i],
          () => <String, Object>{},
        ) as Map<String, Object>;
      }
      node[segments.last] = _decompileEntry(_entries[id.index], id.names);
    }
    return files;
  }

  static Object _decompileEntry(Object entry, List<String> names) =>
      switch (entry) {
        Map<String, Object> forms => {
          for (final pair in forms.entries)
            pair.key: _decompileTemplate(pair.value, names),
        },
        _ => _decompileTemplate(entry, names),
      };

  static String _decompileTemplate(Object template, List<String> names) {
    final text = switch (template) {
      String literal => literal,
      List<Object> parts => [
        for (final part in parts)
          part is int ? '{${names[part]}}' : part as String,
      ].join(),
      _ => throw StateError('Unexpected compiled template: $template'),
    };
    return text.startsWith('@') ? '@$text' : text;
  }
}
