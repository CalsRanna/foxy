import 'package:foxy_core/language_source.dart';
import 'package:foxy_game/asset.dart';
import 'package:intl/intl.dart';

part 'foxy_texts.g.dart';

typedef _Emit<R> = R Function(_Id id, [List<Object> args]);

final class FoxyMessage {
  final _Id _id;
  final List<Object> _args;

  FoxyMessage._(this._id, [List<Object> args = const []])
    : _args = args.isEmpty ? const [] : List.unmodifiable(args);
}

/// One immutable selection. The widget tree replaces this object on every
/// switch, including switches between two packs with the same locale.
final class FoxyTexts extends FoxyTerms<String> {
  static const msg = FoxyTerms<FoxyMessage>._(FoxyMessage._);
  static final chinese = FoxyTexts._(_Table('zh-CN', _zhData, official: true));
  static final english = FoxyTexts._(_Table('en-US', _enData, official: true));

  static Map<String, Object> get source => _zhData;

  static Map<String, Object> get template => _enData;

  final _Table _table;

  late final game = (
    item: (
      quality: Map<int, String>.unmodifiable({
        for (final e in _qualities.entries) e.key: _emit(e.value),
      }),
    ),
  );

  factory FoxyTexts.community(String locale, Map<String, String> files) {
    final data = LanguageSource.read(files, leaves: _Table.paths.keys.toSet());
    return FoxyTexts._(_Table(locale, data));
  }
  FoxyTexts._(this._table) : super._(_table.render);
  List<String> get invalid => _table.invalid;
  String get locale => _table.locale;
  List<String> get missing => [
    for (final id in _Id.values)
      if (_table.entries[id.index] == null) id.path,
  ];
  int get total => _Id.values.length;
  int get translated => _table.entries.whereType<_Template>().length;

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

  String resolve(FoxyMessage message) => _emit(message._id, message._args);

  static FoxyMessage assetMessage(AssetMessage message) =>
      FoxyMessage._(_Table.paths[message.path]!, message.arguments);

  /// Only for fixed labels from const declarations, never user or record data.
  static FoxyMessage metadataMessage(String label) {
    final id = _metadata[label] ?? _definitions[label];
    return id == null ? msg.errors.detail(label) : FoxyMessage._(id);
  }
}

final class _Table {
  static final paths = {for (final id in _Id.values) id.path: id};

  final String locale;
  final List<_Template?> entries;
  final List<String> invalid;

  factory _Table(
    String locale,
    Map<String, Object?> data, {
    bool official = false,
  }) {
    final items = List<_Template?>.filled(_Id.values.length, null);
    final issues = <String>[];
    for (final entry in data.entries) {
      final id = paths[entry.key];
      if (id == null) {
        issues.add(entry.key);
        continue;
      }
      try {
        final forms = LanguageSource.variants(
          entry.value,
          plural: id.countSlot != null,
        );
        items[id.index] = _Template({
          for (final pair in forms.entries)
            pair.key: LanguageSource.compile(id.path, pair.value, id.names),
        });
      } on FormatException {
        issues.add(id.path);
      }
    }
    for (final id in _Id.values) {
      final ref = id.ref;
      if (ref != null) items[id.index] ??= items[ref.index];
    }
    if (official && (issues.isNotEmpty || items.contains(null))) {
      throw StateError('Incomplete built-in catalog: $locale');
    }
    return _Table._(
      locale,
      List.unmodifiable(items),
      List.unmodifiable(issues),
    );
  }

  _Table._(this.locale, this.entries, this.invalid);

  String render(_Id id, [List<Object> args = const []]) =>
      _tryRender(id, args) ?? FoxyTexts.chinese._table._tryRender(id, args)!;

  String? _tryRender(_Id id, List<Object> args) {
    final template = entries[id.index];
    if (template == null) return null;
    final parts = template.select(locale, id, args);
    if (parts.isEmpty) return '';
    if (parts.length == 1 && parts.first is String) {
      return parts.first as String;
    }
    final result = StringBuffer();
    for (final part in parts) {
      if (part is int) {
        final value = args[part];
        if (value is FoxyMessage) {
          // Only the outer call may fall back to another language.
          final text = _tryRender(value._id, value._args);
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
    if (id.path.contains('.fields.') &&
        !identical(this, FoxyTexts.chinese._table) &&
        !LanguageSource.fitsField(text)) {
      return null;
    }
    return text;
  }
}

final class _Template {
  final Map<String, List<Object>> forms;

  _Template(this.forms);

  List<Object> select(String locale, _Id id, List<Object> args) {
    if (forms.length == 1) return forms['other']!;
    final category = Intl.pluralLogic<String>(
      args[id.countSlot!] as int,
      locale: locale,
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
}
