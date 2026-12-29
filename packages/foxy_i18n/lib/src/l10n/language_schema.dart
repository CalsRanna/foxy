import 'package:foxy_i18n/src/l10n/language_source.dart';

/// The catalog layout shared by source generation and installed editions.
/// Slots follow this list, never the iteration order of a translation file.
typedef LanguageTerm = ({
  String path,
  String? ref,
  List<String> names,
  int? pluralSlot,
});

final class LanguageSchema {
  static final parameter = RegExp(
    r'\{([a-z][a-zA-Z0-9]*)(?::(int|double|num|message)(,plural)?)?\}',
  );
  // Match the form label budget before any community text reaches Flutter.
  static final _wide = RegExp(
    r'[\u3400-\u4dbf\u4e00-\u9fff\uf900-\ufaff\u{20000}-\u{2fa1f}\u3000-\u303f\uff01-\uff60]',
    unicode: true,
  );

  final List<LanguageTerm> terms;
  final Map<String, String> aliases;
  late final Map<String, int> slots = Map.unmodifiable({
    for (final (index, term) in terms.indexed) term.path: index,
  });

  LanguageSchema(
    Iterable<LanguageTerm> terms, {
    Map<String, String> aliases = const {},
  }) : terms = List.unmodifiable(terms),
       aliases = Map.unmodifiable(aliases);

  Map<String, Object?> read(Map<String, String> files) =>
      LanguageSource.read(files, leaves: {...slots.keys, ...aliases.keys});

  static bool fitsField(String source) {
    final label = source.replaceAll(RegExp(r'[ \t\r\n]'), '');
    final width = label.runes.length + _wide.allMatches(label).length;
    return width > 0 && width <= 12 && !source.contains('\n');
  }

  static bool isFieldLabel(String path) => path.contains('.fields.');

  /// Only generation needs Dart parameter types and normalized base text.
  /// References keep their own slot and inherit the target's signature.
  static ({
    LanguageSchema schema,
    Map<String, String> source,
    Map<String, Map<String, String>> parameters,
  })
  parse(Map<String, String> files) {
    final base = LanguageSource.read(files);
    final source = <String, String>{};
    final parameters = <String, Map<String, String>>{};
    final refs = <String, String>{};
    final pluralNames = <String, String?>{};
    for (final entry in base.entries) {
      final path = entry.key;
      final raw = entry.value;
      if (raw is! String || raw.isEmpty) {
        throw FormatException('Invalid base text: $path');
      }
      if (raw.startsWith('@') && !raw.startsWith('@@')) {
        refs[path] = raw.substring(1);
        continue;
      }
      final types = <String, String>{};
      final explicit = <String>{};
      source[path] = _normalize(raw, types, explicit);
      parameters[path] = types;
      pluralNames[path] = _resolvePluralParameter(types, explicit);
    }
    final terms = <LanguageTerm>[];
    for (final path in base.keys.toList()..sort()) {
      final ref = refs[path];
      if (ref != null &&
          (!ref.startsWith('common.') || !source.containsKey(ref))) {
        throw FormatException('Invalid reference: $path -> $ref');
      }
      final types = parameters[ref ?? path]!;
      parameters[path] = types;
      final names = List<String>.unmodifiable(types.keys.toList()..sort());
      final plural = pluralNames[ref ?? path];
      terms.add((
        path: path,
        ref: ref,
        names: names,
        pluralSlot: plural == null ? null : names.indexOf(plural),
      ));
    }
    return (
      schema: LanguageSchema(terms),
      source: source,
      parameters: parameters,
    );
  }

  static String _normalize(
    String source,
    Map<String, String> parameters,
    Set<String> pluralParameters,
  ) {
    final text = source.replaceAllMapped(parameter, (match) {
      final name = match[1]!;
      final kind = match[2] ?? 'String';
      final isPlural = match[3] != null;
      if (isPlural && kind != 'int') {
        throw FormatException('Plural parameter must be int: $name');
      }
      if (parameters.putIfAbsent(name, () => kind) != kind) {
        throw FormatException('Conflicting types for $name');
      }
      if (isPlural) pluralParameters.add(name);
      return '{$name}';
    });
    return text;
  }

  /// Resolves the plural parameter name for a normalized entry, supporting
  /// explicit `{n:int,plural}`, legacy `{count:int}`, or a unique `:int` param.
  static String? _resolvePluralParameter(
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
}
