import 'foxy_catalog_rules.dart';
import 'language_schema.dart';

/// Compiled official catalog with non-null entries in schema order.
final class CompiledCatalog {
  final String locale;
  final List<Object> entries;

  CompiledCatalog._(this.locale, List<Object> entries)
    : entries = List.unmodifiable(entries);
}

/// Compiles normalized base text or official translations in schema order.
/// Fails immediately on any unknown key, invalid template, or missing entry.
final class LanguageCompiler {
  static const _pluralCategories = {'one', 'other'};

  final LanguageSchema schema;

  const LanguageCompiler(this.schema);

  CompiledCatalog compile(String locale, Map<String, Object?> source) {
    final items = List<Object?>.filled(schema.terms.length, null);
    for (final entry in source.entries) {
      final path = entry.key;
      final slot = schema.slots[path];
      if (slot == null) {
        throw FormatException('Unknown catalog key: $path');
      }
      final term = schema.terms[slot];
      final forms = _variants(
        path,
        entry.value,
        plural: term.pluralSlot != null,
      );
      final compiled = <String, Object>{
        for (final name in forms.keys.toList()..sort())
          name: _compileTemplate(path, forms[name]!, term.names),
      };
      items[slot] = compiled.length == 1
          ? compiled['other']!
          : Map<String, Object>.unmodifiable(compiled);
    }

    final resolved = <Object>[];
    for (final (index, term) in schema.terms.indexed) {
      final ref = term.ref;
      if (ref != null) items[index] ??= items[schema.slots[ref]!];
      final value = items[index];
      if (value == null) {
        throw FormatException('Missing $locale translation: ${term.path}');
      }
      resolved.add(value);
    }
    return CompiledCatalog._(locale, resolved);
  }

  /// Strings are literal text, integers are argument slots.
  static Object _compileTemplate(String path, String text, List<String> names) {
    if (text.startsWith('@') && !text.startsWith('@@')) {
      throw FormatException('Disallowed reference in $path');
    }
    final source = text.startsWith('@@') ? text.substring(1) : text;
    FoxyCatalogRules.validateTemplate(path, source);
    final parts = <Object>[];
    final used = <int>{};
    var start = 0;
    for (final m in LanguageSchema.parameter.allMatches(source)) {
      final slot = names.indexOf(m[1]!);
      if (slot < 0 || m[2] != null) {
        throw FormatException('Invalid placeholder ${m[0]} in $path');
      }
      if (start < m.start) parts.add(source.substring(start, m.start));
      parts.add(slot);
      used.add(slot);
      start = m.end;
    }
    if (start < source.length) parts.add(source.substring(start));
    if (used.length != names.length ||
        parts.whereType<String>().any(
          (s) => s.contains('{') || s.contains('}'),
        )) {
      throw FormatException('Malformed or missing placeholders in $path');
    }
    if (parts.isEmpty) return '';
    if (parts.length == 1 && parts.first is String) return parts.first;
    return List<Object>.unmodifiable(parts);
  }

  static Map<String, String> _variants(
    String path,
    Object? value, {
    required bool plural,
  }) {
    if (value is String) return {'other': value};
    if (!plural ||
        value is! Map ||
        !value.containsKey('other') ||
        value.keys.any((key) => !_pluralCategories.contains(key)) ||
        value.values.any((v) => v is! String)) {
      throw FormatException('Invalid message or plural forms in $path');
    }
    return Map<String, String>.from(value);
  }
}
