import 'dart:convert';
import 'dart:io';

import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/language_source.dart';
import 'package:path/path.dart' as p;

import 'generate_defaults.dart';

void main(List<String> args) {
  final zhFiles = _files('zh-CN');
  final enFiles = _files('en-US');
  final generated = generate(zhFiles, enFiles);
  final check = args.contains('--check');
  writeGenerated('lib/src/l10n/foxy_texts_id.g.dart', generated.id, check);
  writeGenerated(
    'lib/src/l10n/foxy_texts_terms.g.dart',
    generated.terms,
    check,
  );
  writeGenerated(
    'lib/src/l10n/foxy_texts_lookups.g.dart',
    generated.lookups,
    check,
  );
  writeGenerated('lib/src/l10n/foxy_texts_zh.g.dart', generated.zh, check);
  writeGenerated('lib/src/l10n/foxy_texts_en.g.dart', generated.en, check);
  generateDefaults(zhFiles, check);
  _generateAssetMessages(zhFiles, check);
}

/// Produces a single accessor tree and two precompiled tables from the same
/// schema, split across part files for faster analysis and cleaner diffs.
GeneratedTexts generate(
  Map<String, String> chinese,
  Map<String, String> english,
) {
  final base = LanguageSource.read(chinese);
  final translated = LanguageSource.read(english, leaves: base.keys.toSet());
  final entries = <String, _Entry>{};
  final groups = <String, Set<String>>{'': <String>{}};
  final symbols = <String>{};
  final quality = ItemEnums.itemQualityOptions.keys;
  final gameKeys = {for (final value in quality) 'game.item.quality.$value'};
  if (!base.keys.toSet().containsAll(gameKeys)) {
    throw const FormatException('Missing item quality');
  }
  for (final path in base.keys.toList()..sort()) {
    final raw = base[path];
    if (raw is! String || raw.isEmpty) {
      throw FormatException('Invalid base text: $path');
    }
    final ref = raw.startsWith('@') && !raw.startsWith('@@')
        ? raw.substring(1)
        : null;
    final params = <String, String>{};
    final text = ref == null ? LanguageSource.normalize(raw, params) : null;
    final entry = _Entry(path, ref, params, text);
    entries[path] = entry;
    if (!symbols.add(entry.id)) {
      throw FormatException('Duplicate symbol: $path');
    }
    if (path.startsWith('game.')) {
      if (!gameKeys.contains(path) || params.isNotEmpty || ref != null) {
        throw FormatException('Invalid option: $path');
      }
      continue;
    }
    if (isDefault(path) && !path.startsWith('tabs.')) {
      if (params.isNotEmpty || ref != null) {
        throw FormatException('Expected static metadata: $path');
      }
      continue;
    }
    var group = '';
    for (final part in path.split('.')) {
      if (!RegExp(r'^[a-z]').hasMatch(part)) {
        throw FormatException('Invalid member: $path');
      }
      groups.putIfAbsent(group, () => {}).add(part);
      if (group.isNotEmpty && base.containsKey(group)) {
        throw FormatException('Group is a leaf: $group');
      }
      group = group.isEmpty ? part : '$group.$part';
    }
  }
  final unknown = translated.keys.where((k) => !base.containsKey(k));
  if (unknown.isNotEmpty) {
    throw FormatException('Unknown translations: $unknown');
  }

  final compiledZh = <String, Object>{};
  final compiledEn = <String, Object>{};
  final idOut = _partHeader('foxy_texts.dart')..writeln('enum _Id {');
  final entryList = entries.values.toList();
  for (final entry in entryList) {
    final ref = entry.ref;
    if (ref != null) {
      final target = entries[ref];
      if (!ref.startsWith('common.') || target == null || target.ref != null) {
        throw FormatException('Invalid reference: ${entry.path} -> $ref');
      }
      entry.parameters.addAll(target.parameters);
    }
    final plural = entry.parameters['count'] == 'int';
    if (entry.text != null) {
      final parts = LanguageSource.compile(
        entry.path,
        entry.text!,
        entry.names,
      );
      compiledZh[entry.path] = _packParts(parts);
    }
    if (ref == null || translated.containsKey(entry.path)) {
      try {
        final forms = LanguageSource.variants(
          translated[entry.path],
          plural: plural,
        );
        final compiledForms = <String, List<Object>>{
          for (final pair in forms.entries)
            pair.key: LanguageSource.compile(
              entry.path,
              pair.value,
              entry.names,
            ),
        };
        compiledEn[entry.path] = _packForms(compiledForms);
      } on FormatException catch (error) {
        throw FormatException('${entry.path}: ${error.message}');
      }
    }
    final options = [
      if (ref != null) 'ref: ${_symbol(ref)}',
      if (entry.names.isNotEmpty) 'names: ${_literal(entry.names)}',
      if (plural) 'countSlot: ${entry.names.indexOf('count')}',
    ];
    final suffix = entry == entryList.last ? ';' : ',';
    idOut.writeln(
      '  ${entry.id}(${[_literal(entry.path), ...options].join(', ')})$suffix',
    );
  }
  idOut
    ..writeln()
    ..writeln('  final String path;')
    ..writeln('  final _Id? ref;')
    ..writeln('  final List<String> names;')
    ..writeln('  final int? countSlot;')
    ..writeln(
      '  const _Id(this.path, {this.ref, this.names = const [], this.countSlot});',
    )
    ..writeln('}');

  final termsOut = _partHeader('foxy_texts.dart');
  var firstGroup = true;
  for (final group in groups.entries) {
    if (!firstGroup) termsOut.writeln();
    firstGroup = false;
    if (group.key.isEmpty) {
      termsOut
        ..writeln('class FoxyTerms<R> {')
        ..writeln('  final _Emit<R> _emit;')
        ..writeln('  const FoxyTerms._(this._emit);');
    } else {
      termsOut.writeln(
        'extension type ${_upper(_symbol(group.key))}Terms<R>._(_Emit<R> _emit) {',
      );
    }
    for (final member in group.value) {
      final path = group.key.isEmpty ? member : '${group.key}.$member';
      final type = '${_upper(_symbol(path))}Terms';
      final line =
          entries[path]?.accessor(member) ??
          '$type<R> get $member => $type._(_emit);';
      termsOut.writeln('  $line');
    }
    termsOut.writeln('}');
  }

  final lookupsOut = _partHeader('foxy_texts.dart');
  for (final (group, roots) in [
    ('_metadata', {'metadata', 'filters', 'uiDefaults'}),
    ('_definitions', {'definitions'}),
  ]) {
    lookupsOut.writeln('const $group = <String, _Id>{');
    final seen = <String>{};
    for (final e in entryList) {
      if (!roots.contains(e.path.split('.').first)) continue;
      if (!seen.add(e.text!)) {
        throw FormatException('Duplicate metadata in $group: ${e.path}');
      }
      lookupsOut.writeln('  ${_literal(e.text!)}: _Id.${e.id},');
    }
    lookupsOut
      ..writeln('};')
      ..writeln();
  }
  lookupsOut.writeln('const _qualities = <int, _Id>{');
  for (final value in quality) {
    lookupsOut.writeln('  $value: _Id.gameItemQuality$value,');
  }
  lookupsOut
    ..writeln('};')
    ..writeln()
    ..writeln('const _filePaths = <String, String>{');
  final filePrefixes = <String, String>{
    for (final name in chinese.keys)
      name
              .substring(0, name.length - 5)
              .split('/')
              .map(
                (part) => part.replaceAllMapped(
                  RegExp('_([a-z0-9])'),
                  (m) => m[1]!.toUpperCase(),
                ),
              )
              .join('.'):
          name,
  };
  for (final prefix in filePrefixes.keys.toList()..sort()) {
    lookupsOut.writeln(
      '  ${_literal(prefix)}: ${_literal(filePrefixes[prefix]!)},',
    );
  }
  lookupsOut.writeln('};');

  final zhOut = _writeEntries('_zhEntries', entryList, compiledZh);
  final enOut = _writeEntries('_enEntries', entryList, compiledEn);

  return GeneratedTexts(
    id: idOut.toString(),
    terms: termsOut.toString(),
    lookups: lookupsOut.toString(),
    zh: zhOut,
    en: enOut,
  );
}

Map<String, String> _files(String locale) {
  final root = Directory('locales/$locale');
  return {
    for (final file
        in root.listSync(recursive: true, followLinks: false).whereType<File>())
      if (file.path.endsWith('.yaml'))
        p.relative(file.path, from: root.path).split(p.separator).join('/'):
            file.readAsStringSync(),
  };
}

/// Workers belong to foxy_game, which cannot import the core runtime.
/// Send the same catalog path and ordered arguments across the isolate.
void _generateAssetMessages(Map<String, String> files, bool check) {
  final data = LanguageSource.read(files);
  final out = _partHeader('asset_messages.dart')
    ..writeln('abstract final class AssetMessages {');
  for (final path
      in data.keys.where((k) => k.startsWith('assets.')).toList()..sort()) {
    final params = <String, String>{};
    final text = LanguageSource.normalize(data[path] as String, params);
    if (params.values.any((type) => type != 'String')) {
      throw FormatException('Expected text arguments for $path');
    }
    final entry = _Entry(path, null, params, text);
    final parts = LanguageSource.compile(path, text, entry.names);
    final values = parts.map((p) => p is int ? entry.names[p] : _literal(p));
    final expression = parts.length == 1
        ? values.single
        : '[${values.join(', ')}].join()';
    final signature = entry.names.map((key) => 'String $key');
    final args = entry.names.isEmpty
        ? ''
        : entry.names.length == 1
        ? signature.single
        : '{required ${signature.join(', required ')}}';
    final key = path.split('.').last;
    out.writeln(
      '  static AssetMessage $key($args) => AssetMessage._("$path", $expression, [${entry.names.join(', ')}]);',
    );
  }
  out.writeln('}');
  writeGenerated(
    '../foxy_game/lib/asset_message.g.dart',
    out.toString(),
    check,
  );
}

String _literal(Object value) => jsonEncode(value).replaceAll(r'$', r'\$');

Object _packForms(Map<String, List<Object>> forms) {
  if (forms.length == 1) return _packParts(forms['other']!);
  final keys = forms.keys.toList()..sort();
  return <String, Object>{for (final key in keys) key: _packParts(forms[key]!)};
}

Object _packParts(List<Object> parts) {
  if (parts.isEmpty) return '';
  if (parts.length == 1 && parts.first is String) return parts.first;
  return parts;
}

StringBuffer _partHeader(String owner) => StringBuffer()
  ..writeln('// GENERATED CODE - DO NOT MODIFY BY HAND')
  ..writeln('// dart format off')
  ..writeln("part of '$owner';")
  ..writeln();

String _symbol(String path) {
  final parts = path.split('.');
  return parts.first + parts.skip(1).map(_upper).join();
}

String _upper(String value) => value[0].toUpperCase() + value.substring(1);

String _writeEntries(
  String name,
  List<_Entry> entries,
  Map<String, Object> compiled,
) {
  final out = _partHeader('foxy_texts.dart')
    ..writeln('const $name = <Object>[');
  for (final entry in entries) {
    final value = compiled[entry.path] ?? compiled[entry.ref!]!;
    out.writeln('  ${_literal(value)},');
  }
  out.writeln('];');
  return out.toString();
}

final class GeneratedTexts {
  final String id;
  final String terms;
  final String lookups;
  final String zh;
  final String en;

  const GeneratedTexts({
    required this.id,
    required this.terms,
    required this.lookups,
    required this.zh,
    required this.en,
  });
}

final class _Entry {
  final String path;
  final String? ref;
  final Map<String, String> parameters;
  final String? text;

  _Entry(this.path, this.ref, this.parameters, this.text);
  String get id => _symbol(path);
  List<String> get names => parameters.keys.toList()..sort();

  String accessor(String name) {
    if (parameters.isEmpty) return 'R get $name => _emit(_Id.$id);';
    final arguments = names.map((key) {
      final kind = parameters[key]!;
      return '${kind == 'message' ? 'FoxyMessage' : kind} $key';
    });
    final signature = parameters.length == 1
        ? arguments.single
        : '{required ${arguments.join(', required ')}}';
    return 'R $name($signature) => _emit(_Id.$id, [${names.join(', ')}]);';
  }
}
