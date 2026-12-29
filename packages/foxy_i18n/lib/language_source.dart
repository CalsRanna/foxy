import 'package:yaml/yaml.dart';

/// Shared by the generator and the offline pack importer.
abstract final class LanguageSource {
  static final _field = RegExp(r'^[a-z][a-zA-Z0-9]*$|^-?[0-9]+$');
  static final _file = RegExp(r'^[a-z][a-z0-9]*(_[a-z0-9]+)*$');
  static final _parameter = RegExp(
    r'\{([a-z][a-zA-Z0-9]*)(?::(int|double|num|message)(,plural)?)?\}',
  );
  static const _categories = {'zero', 'one', 'two', 'few', 'many', 'other'};

  // Match the form label budget before any community text reaches Flutter.
  static final _wide = RegExp(
    r'[\u3400-\u4dbf\u4e00-\u9fff\uf900-\ufaff\u{20000}-\u{2fa1f}\u3000-\u303f\uff01-\uff60]',
    unicode: true,
  );

  /// Strings are literal text, integers are argument slots.
  static List<Object> compile(String path, String text, List<String> names) {
    if (text.startsWith('@') && !text.startsWith('@@')) {
      throw const PackFormatException(
        PackIssueKind.disallowedReference,
        'Only the base catalog may declare references',
      );
    }
    final source = text.startsWith('@@') ? text.substring(1) : text;
    if (isFieldLabel(path) && !fitsField(source.replaceAll(_parameter, '0'))) {
      throw PackFormatException(
        PackIssueKind.fieldTooWide,
        'Invalid field label width: $path',
      );
    }
    final parts = <Object>[];
    final used = <int>{};
    var start = 0;
    for (final m in _parameter.allMatches(source)) {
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
    return parts;
  }

  static bool fitsField(String source) {
    final label = source.replaceAll(RegExp(r'[ \t\r\n]'), '');
    final width = label.runes.length + _wide.allMatches(label).length;
    return width > 0 && width <= 12 && !source.contains('\n');
  }

  static bool isFieldLabel(String path) => path.contains('.fields.');

  static String normalize(
    String source,
    Map<String, String> parameters, {
    Set<String>? pluralParameters,
  }) {
    final text = source.replaceAllMapped(_parameter, (match) {
      final name = match[1]!;
      final kind = match[2] ?? 'String';
      final isPlural = match[3] != null;
      if (isPlural && kind != 'int') {
        throw FormatException('Plural parameter must be int: $name');
      }
      if (parameters.putIfAbsent(name, () => kind) != kind) {
        throw FormatException('Conflicting types for $name');
      }
      if (isPlural) pluralParameters?.add(name);
      return '{$name}';
    });
    return text;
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
      if (!name.endsWith('.yaml')) throw FormatException('Invalid file: $name');
      final parts = name.substring(0, name.length - 5).split('/');
      if (!parts.every(_file.hasMatch)) {
        throw FormatException('Invalid path: $name');
      }
      final path = parts
          .map(
            (part) => part.replaceAllMapped(
              RegExp('_([a-z0-9])'),
              (m) => m[1]!.toUpperCase(),
            ),
          )
          .join('.');
      visit(path, loadYaml(file.value, sourceUrl: Uri(path: name)), 0);
    }
    return entries;
  }

  /// Resolves the plural parameter name for a normalized entry, supporting
  /// explicit `{n:int,plural}`, legacy `{count:int}`, or a unique `:int` param.
  static String? resolvePluralParameter(
    Map<String, String> parameters,
    Set<String> explicitPlural,
  ) {
    if (explicitPlural.length > 1) {
      throw FormatException(
        'At most one plural parameter is supported: ${explicitPlural.join(', ')}',
      );
    }
    if (explicitPlural.length == 1) return explicitPlural.single;
    if (parameters['count'] == 'int') return 'count';
    final intParams = [
      for (final entry in parameters.entries)
        if (entry.value == 'int') entry.key,
    ];
    return intParams.length == 1 ? intParams.single : null;
  }

  static Map<String, String> variants(Object? value, {required bool plural}) {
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

/// Structured validation failure reported when loading a community pack entry.
final class PackFormatException extends FormatException {
  final PackIssueKind kind;

  const PackFormatException(this.kind, super.message);
}

/// One rejected entry in a community language pack with a machine-readable kind.
final class PackIssue {
  final String path;
  final PackIssueKind kind;
  final String detail;

  const PackIssue(this.path, this.kind, this.detail);

  @override
  int get hashCode => Object.hash(path, kind, detail);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PackIssue &&
          path == other.path &&
          kind == other.kind &&
          detail == other.detail;

  @override
  String toString() => 'PackIssue($path, ${kind.name}: $detail)';
}

/// Classification of per-entry validation issues in a community pack.
enum PackIssueKind {
  unknownKey,
  invalidPlural,
  disallowedReference,
  fieldTooWide,
  invalidPlaceholder,
  invalidFormat,
}
