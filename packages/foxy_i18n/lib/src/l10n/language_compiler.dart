import 'package:foxy_i18n/src/l10n/language_report.dart';
import 'package:foxy_i18n/src/l10n/language_schema.dart';

/// A null slot needs fallback. Other slots contain literals, argument parts
/// or maps of plural branches. The compiler freezes every nested collection.
final class CompiledCatalog {
  final String locale;
  final List<Object?> entries;

  CompiledCatalog._(this.locale, List<Object?> entries)
    : entries = List.unmodifiable(entries);
}

/// Compiles normalized base text or a translated catalog in schema order.
/// The caller decides whether incomplete coverage or issues are fatal.
final class LanguageCompiler {
  static const _categories = {'zero', 'one', 'two', 'few', 'many', 'other'};
  final LanguageSchema schema;

  const LanguageCompiler(this.schema);

  ({CompiledCatalog catalog, LanguageReport report}) compile(
    String locale,
    Map<String, Object?> source,
  ) {
    final items = List<Object?>.filled(schema.terms.length, null);
    final issues = <PackIssue>[];
    final pluralForms = <String>{};
    for (final entry in source.entries) {
      final path = schema.aliases[entry.key] ?? entry.key;
      final slot = schema.slots[path];
      if (slot == null) {
        issues.add(
          PackIssue(
            path,
            PackIssueKind.unknownKey,
            'Unknown catalog key: $path',
          ),
        );
        continue;
      }
      if (path != entry.key && source.containsKey(path)) continue;
      final term = schema.terms[slot];
      try {
        final forms = _variants(entry.value, plural: term.pluralSlot != null);
        final compiled = <String, Object>{
          for (final name in forms.keys.toList()..sort())
            name: _compileTemplate(path, forms[name]!, term.names),
        };
        items[slot] = compiled.length == 1
            ? compiled['other']!
            : Map<String, Object>.unmodifiable(compiled);
        if (term.pluralSlot != null) pluralForms.addAll(forms.keys);
      } on PackFormatException catch (error) {
        issues.add(PackIssue(path, error.kind, error.message));
      }
    }

    final missing = <String>[];
    for (final (index, term) in schema.terms.indexed) {
      final ref = term.ref;
      if (ref != null) items[index] ??= items[schema.slots[ref]!];
      if (items[index] == null) missing.add(term.path);
    }
    return (
      catalog: CompiledCatalog._(locale, items),
      report: LanguageReport(
        locale: locale,
        total: items.length,
        missing: missing,
        issues: issues,
        pluralForms: pluralForms,
      ),
    );
  }

  /// Strings are literal text, integers are argument slots.
  static Object _compileTemplate(String path, String text, List<String> names) {
    if (text.startsWith('@') && !text.startsWith('@@')) {
      throw const PackFormatException(
        PackIssueKind.disallowedReference,
        'Only the base catalog may declare references',
      );
    }
    final source = text.startsWith('@@') ? text.substring(1) : text;
    if (LanguageSchema.isFieldLabel(path) &&
        !LanguageSchema.fitsField(
          source.replaceAll(LanguageSchema.parameter, '0'),
        )) {
      throw PackFormatException(
        PackIssueKind.fieldTooWide,
        'Invalid field label width: $path',
      );
    }
    final parts = <Object>[];
    final used = <int>{};
    var start = 0;
    for (final m in LanguageSchema.parameter.allMatches(source)) {
      final slot = names.indexOf(m[1]!);
      if (slot < 0 || m[2] != null) {
        throw PackFormatException(
          PackIssueKind.invalidPlaceholder,
          'Invalid placeholder ${m[0]}',
        );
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
      throw const PackFormatException(
        PackIssueKind.invalidPlaceholder,
        'Malformed or missing placeholders',
      );
    }
    if (parts.isEmpty) return '';
    if (parts.length == 1 && parts.first is String) return parts.first;
    return List<Object>.unmodifiable(parts);
  }

  static Map<String, String> _variants(Object? value, {required bool plural}) {
    if (value is String) return {'other': value};
    if (!plural ||
        value is! Map ||
        !value.containsKey('other') ||
        value.keys.any((key) => !_categories.contains(key)) ||
        value.values.any((v) => v is! String)) {
      throw const PackFormatException(
        PackIssueKind.invalidPlural,
        'Invalid message or plural forms',
      );
    }
    return Map<String, String>.from(value);
  }
}
