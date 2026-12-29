import 'package:foxy_i18n/language_source.dart';
import 'package:foxy_i18n/src/l10n/foxy_catalog_en.dart';
import 'package:foxy_i18n/src/l10n/foxy_catalog_zh.dart';
import 'package:foxy_i18n/src/l10n/foxy_message.dart';
import 'package:foxy_i18n/src/l10n/foxy_text_id.dart';
import 'package:intl/intl.dart';

part 'foxy_texts_lookups.g.dart';
part 'foxy_texts_terms.g.dart';

typedef _Emit<R> = R Function(FoxyTextId id, [List<Object> args]);

/// One immutable selection. The widget tree replaces this object on every
/// switch, including switches between two packs with the same locale.
final class FoxyTexts extends FoxyTerms<String> {
  static const msg = FoxyTerms<FoxyMessage>._(FoxyMessage.create);
  static final chinese = FoxyTexts._(
    _Table.precompiled('zh-CN', FoxyCatalogZh.entries),
  );
  static final english = FoxyTexts._(
    _Table.precompiled('en-US', FoxyCatalogEn.entries),
  );

  /// The full catalog for translator templates. Entries that reference a
  /// public word are included with the referenced text so a translator can
  /// see every key a pack is allowed to override on its own.
  static Map<String, Object> get source =>
      _decompileCatalog(FoxyCatalogZh.entries);

  static Map<String, Object> get template =>
      _decompileCatalog(FoxyCatalogEn.entries);

  final _Table _table;

  late final game = (
    item: (
      quality: Map<int, String>.unmodifiable({
        for (final e in _qualities.entries) e.key: _emit(e.value),
      }),
    ),
  );

  /// Catalog paths missing from this pack, cached once per immutable selection.
  late final List<String> missing = List<String>.unmodifiable([
    for (final id in FoxyTextId.values)
      if (_table.entries[id.index] == null) id.path,
  ]);

  /// Plural branches this pack declares that the active locale can never
  /// select, so a translator would never see them.
  late final List<String> unreachablePluralForms = List<String>.unmodifiable(
    _computeUnreachablePluralForms(),
  );

  factory FoxyTexts.community(
    String locale,
    Map<String, String> files, {
    FoxyTexts? fallback,
  }) {
    final leaves = {..._Table.paths.keys, ..._aliases.keys};
    final data = LanguageSource.read(files, leaves: leaves);
    final resolvedFallback = fallback ?? FoxyTexts.chinese;
    if (!identical(resolvedFallback, FoxyTexts.chinese) &&
        !identical(resolvedFallback, FoxyTexts.english)) {
      throw ArgumentError.value(
        fallback,
        'fallback',
        'Fallback must be FoxyTexts.chinese or FoxyTexts.english',
      );
    }
    return FoxyTexts._(
      _Table.community(locale, data, fallback: resolvedFallback._table),
    );
  }

  FoxyTexts._(this._table) : super._(_table.render);
  String get fallbackLocale => _table.fallback?.locale ?? 'zh-CN';
  List<String> get invalid => _table.invalid;
  List<PackIssue> get issues => _table.issues;
  String get locale => _table.locale;
  int get total => FoxyTextId.values.length;
  int get translated => _table.entries.where((e) => e != null).length;

  String definition(String label) {
    final id = _definitions[label] ?? _metadata[label];
    return id == null ? label : _emit(id);
  }

  /// A parameter can become a form label only for a particular game type.
  String fieldDefinition(String label) {
    final value = definition(label);
    return LanguageSource.fitsField(value) ? value : label;
  }

  String metadata(String label) {
    final id = _metadata[label] ?? _definitions[label];
    return id == null ? label : _emit(id);
  }

  String resolve(FoxyMessage message) => _emit(message.id, message.args);

  String resolveField(FoxyFieldLabel label) => _emit(label.id, label.args);

  List<String> _computeUnreachablePluralForms() {
    final reachable = _reachablePluralForms(locale);
    final out = <String>{};
    for (final forms in _table.pluralForms.values) {
      for (final form in forms) {
        if (form != 'other' && !reachable.contains(form)) out.add(form);
      }
    }
    return out.toList()..sort();
  }

  /// Resolves a catalog path (or legacy alias) into a [FoxyMessage], returning
  /// `null` when unknown instead of throwing.
  static FoxyMessage? byPath(String path, [List<Object> arguments = const []]) {
    final id = _Table.resolvePath(path);
    if (id == null) return null;
    return FoxyMessage.create(id, arguments);
  }

  /// Translator catalog grouped by relative YAML file path and nested keys,
  /// preserving the exact directory layout of the source locale files.
  static Map<String, Map<String, Object>> catalogFiles({bool chinese = false}) {
    final entries = chinese ? FoxyCatalogZh.entries : FoxyCatalogEn.entries;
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
      node[segments.last] = _decompileEntry(entries[id.index], id.names);
    }
    return files;
  }

  /// Only for fixed labels from const declarations, never user or record data.
  static FoxyMessage metadataMessage(String label) {
    final id = _metadata[label] ?? _definitions[label];
    return id == null ? msg.errors.detail(label) : FoxyMessage.of(id);
  }

  static Map<String, Object> _decompileCatalog(List<Object> entries) => {
    for (final id in FoxyTextId.values)
      id.path: _decompileEntry(entries[id.index], id.names),
  };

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

  /// The plural categories a locale can actually produce, probed over the
  /// counts that distinguish them.
  static Set<String> _reachablePluralForms(String locale) {
    final out = <String>{};
    final pluralLocale = _Table.pluralLocaleOf(locale);
    for (var count = 0; count <= 200; count++) {
      out.add(
        Intl.pluralLogic<String>(
          count,
          locale: pluralLocale,
          useExplicitNumberCases: false,
          zero: 'zero',
          one: 'one',
          two: 'two',
          few: 'few',
          many: 'many',
          other: 'other',
        ),
      );
    }
    return out;
  }
}

final class _Table {
  static final paths = {for (final id in FoxyTextId.values) id.path: id};

  /// intl ships plural rules for a fixed set of locales and answers every
  /// count with 'other' for the rest, which would leave a pack's 'one' branch
  /// unreachable. Those locales fall back to the English rule, where exactly
  /// one item is singular.
  static final _pluralLocales = <String, String>{};
  final String locale;
  final _Table? fallback;

  /// Each non-null slot holds either a literal `String`, a compiled parts
  /// `List<Object>` (literals and argument slot ints), or a plural-branch
  /// `Map<String, Object>` whose values are literal strings or parts lists.
  final List<Object?> entries;
  final List<PackIssue> issues;
  late final List<String> invalid = List<String>.unmodifiable([
    for (final issue in issues) issue.path,
  ]);

  factory _Table.community(
    String locale,
    Map<String, Object?> data, {
    _Table? fallback,
  }) {
    final items = List<Object?>.filled(FoxyTextId.values.length, null);
    final issues = <PackIssue>[];
    for (final entry in data.entries) {
      final id = resolvePath(entry.key);
      if (id == null) {
        issues.add(
          PackIssue(
            entry.key,
            PackIssueKind.unknownKey,
            'Unknown catalog key: ${entry.key}',
          ),
        );
        continue;
      }
      // Prefer canonical key over alias when a pack supplies both.
      if (entry.key != id.path && data.containsKey(id.path)) continue;
      try {
        final forms = LanguageSource.variants(
          entry.value,
          plural: id.pluralSlot != null,
        );
        final compiled = <String, List<Object>>{
          for (final pair in forms.entries)
            pair.key: LanguageSource.compile(id.path, pair.value, id.names),
        };
        items[id.index] = _packForms(compiled);
      } on PackFormatException catch (error) {
        issues.add(PackIssue(id.path, error.kind, error.message));
      } on FormatException catch (error) {
        issues.add(
          PackIssue(id.path, PackIssueKind.invalidFormat, error.message),
        );
      }
    }
    for (final id in FoxyTextId.values) {
      final ref = id.ref;
      if (ref != null) items[id.index] ??= items[ref.index];
    }
    return _Table._(
      locale,
      List.unmodifiable(items),
      List.unmodifiable(issues),
      fallback: fallback,
    );
  }

  _Table.precompiled(this.locale, List<Object> this.entries)
    : fallback = null,
      issues = const [];

  _Table._(this.locale, this.entries, this.issues, {this.fallback});

  /// The plural branches each message declares, keyed by its catalog path.
  Map<String, Set<String>> get pluralForms => {
    for (final id in FoxyTextId.values)
      if (id.pluralSlot != null)
        if (entries[id.index] case final entry?)
          id.path: entry is Map<String, Object>
              ? entry.keys.toSet()
              : const {'other'},
  };

  String render(FoxyTextId id, [List<Object> args = const []]) =>
      _tryRender(id, args) ??
      fallback?._tryRender(id, args) ??
      FoxyTexts.chinese._table._tryRender(id, args)!;

  Object _selectPlural(
    Map<String, Object> forms,
    FoxyTextId id,
    List<Object> args,
  ) {
    final category = Intl.pluralLogic<String>(
      args[id.pluralSlot!] as int,
      locale: _Table.pluralLocaleOf(locale),
      useExplicitNumberCases: false,
      zero: 'zero',
      one: 'one',
      two: 'two',
      few: 'few',
      many: 'many',
      other: 'other',
    );
    return forms[category] ?? forms['other']!;
  }

  String? _tryRender(FoxyTextId id, List<Object> args) {
    final entry = entries[id.index];
    if (entry == null) return null;
    final selected = switch (entry) {
      Map<String, Object> forms => _selectPlural(forms, id, args),
      _ => entry,
    };
    if (selected is String) return selected;
    final parts = selected as List<Object>;
    final result = StringBuffer();
    for (final part in parts) {
      if (part is int) {
        final value = args[part];
        if (value is FoxyMessage) {
          // Only the outer call may fall back to another language.
          final text = _tryRender(value.id, value.args);
          if (text == null) return null;
          result.write(text);
        } else {
          result.write(value);
        }
      } else {
        result.write(part);
      }
    }
    final text = result.toString();
    if (id.isField &&
        !identical(this, FoxyTexts.chinese._table) &&
        !LanguageSource.fitsField(text)) {
      return null;
    }
    return text;
  }

  static String pluralLocaleOf(String locale) =>
      _pluralLocales.putIfAbsent(locale, () {
        final categories = {
          for (var count = 0; count <= 200; count++)
            Intl.pluralLogic<String>(
              count,
              locale: locale,
              useExplicitNumberCases: false,
              zero: 'zero',
              one: 'one',
              two: 'two',
              few: 'few',
              many: 'many',
              other: 'other',
            ),
        };
        return categories.length == 1 && categories.contains('other')
            ? 'en'
            : locale;
      });

  static FoxyTextId? resolvePath(String path) => paths[path] ?? _aliases[path];

  static Object _packForms(Map<String, List<Object>> forms) {
    if (forms.length == 1) return _packParts(forms['other']!);
    return <String, Object>{
      for (final entry in forms.entries) entry.key: _packParts(entry.value),
    };
  }

  static Object _packParts(List<Object> parts) {
    if (parts.isEmpty) return '';
    if (parts.length == 1 && parts.first is String) return parts.first;
    return List<Object>.unmodifiable(parts);
  }
}
