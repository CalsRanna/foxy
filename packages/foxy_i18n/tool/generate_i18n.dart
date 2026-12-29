import 'dart:convert';
import 'dart:io';

import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/language_source.dart';
import 'package:path/path.dart' as p;

import 'generate_defaults.dart';

Future<void> main(List<String> args) async {
  final code = generate(_files('zh-CN'), _files('en-US'));
  final check = args.contains('--check');
  await writeGenerated('lib/src/l10n/foxy_texts.g.dart', code, check);
  await generateDefaults(_files('zh-CN'), check);
  await _generateAssetMessages(_files('zh-CN'), check);
}

/// Produces a single accessor tree and two data tables from the same schema.
String generate(Map<String, String> chinese, Map<String, String> english) {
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
  final out = StringBuffer()
    ..writeln('// GENERATED CODE - DO NOT MODIFY BY HAND')
    ..writeln("part of 'foxy_texts.dart';")
    ..writeln('enum _Id {');
  for (final entry in entries.values) {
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
      LanguageSource.compile(entry.path, entry.text!, entry.names);
    }
    if (ref == null || translated.containsKey(entry.path)) {
      try {
        final forms = LanguageSource.variants(
          translated[entry.path],
          plural: plural,
        );
        for (final text in forms.values) {
          LanguageSource.compile(entry.path, text, entry.names);
        }
      } on FormatException catch (error) {
        throw FormatException('${entry.path}: ${error.message}');
      }
    }
    final options = [
      if (ref != null) 'ref: ${_symbol(ref)}',
      if (entry.names.isNotEmpty) 'names: ${_literal(entry.names)}',
      if (plural) 'countSlot: ${entry.names.indexOf('count')}',
    ];
    out.writeln(
      '${entry.id}(${[_literal(entry.path), ...options].join(', ')})${entry == entries.values.last ? ';' : ','}',
    );
  }
  out.writeln('''
  final String path;
  final _Id? ref;
  final List<String> names;
  final int? countSlot;
  const _Id(this.path,{this.ref,this.names=const [],this.countSlot});
}

''');
  for (final group in groups.entries) {
    if (group.key.isEmpty) {
      out.writeln(
        'class FoxyTerms<R> { final _Emit<R> _emit; const FoxyTerms._(this._emit);',
      );
    } else {
      out.writeln(
        'extension type ${_upper(_symbol(group.key))}Terms<R>._(_Emit<R> _emit) {',
      );
    }
    for (final member in group.value) {
      final path = group.key.isEmpty ? member : '${group.key}.$member';
      final type = '${_upper(_symbol(path))}Terms';
      out.writeln(
        entries[path]?.accessor(member) ??
            '$type<R> get $member => $type._(_emit);',
      );
    }
    out.writeln('}');
  }
  for (final (group, roots) in [
    ('_metadata', {'metadata', 'filters', 'uiDefaults'}),
    ('_definitions', {'definitions'}),
  ]) {
    out.writeln('const $group = <String,_Id>{');
    final seen = <String>{};
    for (final e in entries.values) {
      if (!roots.contains(e.path.split('.').first)) continue;
      if (!seen.add(e.text!)) {
        throw FormatException('Duplicate metadata in $group: ${e.path}');
      }
      out.writeln('${_literal(e.text!)}:_Id.${e.id},');
    }
    out.writeln('};');
  }
  out.writeln('const _qualities = <int,_Id>{');
  for (final value in quality) {
    out.writeln('$value:_Id.gameItemQuality$value,');
  }
  out.writeln('};');
  for (final (locale, data) in [
    (
      'zh',
      <String, Object?>{
        for (final e in entries.values)
          if (e.ref == null) e.path: e.text,
      },
    ),
    ('en', translated),
  ]) {
    out.writeln('const _${locale}Data = <String,Object>${_literal(data)};');
  }
  return out.toString();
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
Future<void> _generateAssetMessages(
  Map<String, String> files,
  bool check,
) async {
  final data = LanguageSource.read(files);
  final out = StringBuffer(
    "// GENERATED CODE - DO NOT MODIFY BY HAND\npart of 'asset_messages.dart';\nabstract final class AssetMessages {\n",
  );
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
        : "[${values.join(', ')}].join()";
    final signature = entry.names.map((key) => 'String $key');
    final args = entry.names.isEmpty
        ? ''
        : entry.names.length == 1
        ? signature.single
        : '{required ${signature.join(', required ')}}';
    final key = path.split('.').last;
    out.writeln(
      'static AssetMessage $key($args) => AssetMessage._("$path", $expression, [${entry.names.join(', ')}]);',
    );
  }
  out.writeln('}');
  await writeGenerated(
    '../foxy_game/lib/asset_message.g.dart',
    out.toString(),
    check,
  );
}

String _literal(Object value) => jsonEncode(value).replaceAll(r'$', r'\$');

String _symbol(String path) {
  final parts = path.split('.');
  return parts.first + parts.skip(1).map(_upper).join();
}

String _upper(String value) => value[0].toUpperCase() + value.substring(1);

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
