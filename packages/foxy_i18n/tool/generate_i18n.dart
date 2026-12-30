import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;

import 'src/foxy_catalog_rules.dart';
import 'src/language_compiler.dart';
import 'src/language_schema.dart';

void main(List<String> args) {
  final zhFiles = _files('zh-CN');
  final enFiles = _files('en-US');
  final generated = generate(zhFiles, enFiles);
  final check = args.contains('--check');
  writeGenerated('lib/src/l10n/foxy_text_id.g.dart', generated.id, check);
  writeGenerated('lib/src/l10n/foxy_msg.g.dart', generated.msg, check);
  writeGenerated(
    'lib/src/l10n/foxy_texts_terms.g.dart',
    generated.terms,
    check,
  );
  writeGenerated('lib/src/l10n/foxy_catalog_zh.g.dart', generated.zh, check);
  writeGenerated('lib/src/l10n/foxy_catalog_en.g.dart', generated.en, check);
}

/// Produces typed message IDs, const message constants, a fluent accessor tree,
/// and two standalone precompiled data libraries from the same YAML schema.
GeneratedTexts generate(
  Map<String, String> chinese,
  Map<String, String> english,
) {
  final base = LanguageSchema.parse(chinese);
  final schema = base.schema;
  final compiler = LanguageCompiler(schema);
  final compiledZh = compiler.compile('zh-CN', base.source);
  final compiledEn = compiler.compile('en-US', schema.read(english));
  final entryList = schema.terms;
  final entries = {for (final entry in entryList) entry.path: entry};
  final groups = <String, Set<String>>{'': <String>{}};
  final symbols = <String>{};
  for (final entry in entryList) {
    final path = entry.path;
    if (!symbols.add(entry.id)) {
      throw FormatException('Duplicate symbol: $path');
    }
    FoxyCatalogRules.validateBase(entry, base.source[path]);
    if (FoxyCatalogRules.constantsOnly(path)) continue;
    var group = '';
    for (final part in path.split('.')) {
      if (!RegExp(r'^[a-z]').hasMatch(part)) {
        throw FormatException('Invalid member: $path');
      }
      groups.putIfAbsent(group, () => {}).add(part);
      if (group.isNotEmpty && entries.containsKey(group)) {
        throw FormatException('Group is a leaf: $group');
      }
      group = group.isEmpty ? part : '$group.$part';
    }
  }

  final idOut = _partHeader('foxy_text_id.dart')..writeln('enum FoxyTextId {');
  for (final entry in entryList) {
    final isField = FoxyCatalogRules.isFieldLabel(entry.path);
    final options = [
      if (entry.pluralSlot != null) 'pluralSlot: ${entry.pluralSlot}',
      if (isField) 'isField: true',
    ];
    final suffix = entry == entryList.last ? ';' : ',';
    idOut.writeln(
      '  ${entry.id}(${[_literal(entry.path), ...options].join(', ')})$suffix',
    );
  }
  idOut
    ..writeln()
    ..writeln('  final String path;')
    ..writeln('  final int? pluralSlot;')
    ..writeln('  final bool isField;')
    ..writeln(
      '  const FoxyTextId(this.path, {this.pluralSlot, this.isField = false});',
    )
    ..writeln('}');

  final msgOut = _partHeader('foxy_msg.dart')
    ..writeln(
      '/// Compile-time constant message references for all parameterless entries.',
    )
    ..writeln('abstract final class FoxyMsg {');
  for (final entry in entryList) {
    if (entry.names.isNotEmpty) continue;
    final ctor = FoxyCatalogRules.isFieldLabel(entry.path)
        ? 'FoxyFieldLabel.of'
        : 'FoxyMessage.of';
    msgOut.writeln(
      '  static const ${entry.id} = $ctor(FoxyTextId.${entry.id});',
    );
  }
  msgOut.writeln('}');

  final termsOut = _partHeader('foxy_terms.dart');
  var firstGroup = true;
  for (final group in groups.entries) {
    if (!firstGroup) termsOut.writeln();
    firstGroup = false;
    if (group.key.isEmpty) {
      termsOut
        ..writeln('class FoxyTerms<R> {')
        ..writeln(
          '  static const msg = FoxyTerms<FoxyMessage>.forRenderer(FoxyMessage.create);',
        )
        ..writeln('  final _Emit<R> _emit;')
        ..writeln('  const FoxyTerms.forRenderer(this._emit);');
    } else {
      termsOut.writeln(
        'extension type ${_upper(_symbol(group.key))}Terms<R>._(_Emit<R> _emit) {',
      );
    }
    for (final member in group.value) {
      final path = group.key.isEmpty ? member : '${group.key}.$member';
      final type = '${_upper(_symbol(path))}Terms';
      final line =
          entries[path]?.accessor(member, base.parameters[path]!) ??
          '$type<R> get $member => $type._(_emit);';
      termsOut.writeln('  $line');
    }
    termsOut.writeln('}');
  }

  final zhOut = _writeCatalog(
    owner: 'foxy_catalog_zh.dart',
    className: 'FoxyCatalogZh',
    compiled: compiledZh,
  );
  final enOut = _writeCatalog(
    owner: 'foxy_catalog_en.dart',
    className: 'FoxyCatalogEn',
    compiled: compiledEn,
  );

  return GeneratedTexts(
    id: idOut.toString(),
    msg: msgOut.toString(),
    terms: termsOut.toString(),
    zh: zhOut,
    en: enOut,
  );
}

void writeGenerated(String path, String code, bool check) {
  final normalized = code.replaceAll('\r\n', '\n');
  final file = File(path);
  if (check) {
    if (!file.existsSync() ||
        file.readAsStringSync().replaceAll('\r\n', '\n') != normalized) {
      throw StateError(
        'Run dart run tool/generate_i18n.dart in packages/foxy_i18n',
      );
    }
  } else {
    file.writeAsStringSync(normalized);
  }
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

String _literal(Object value) => jsonEncode(value).replaceAll(r'$', r'\$');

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

String _writeCatalog({
  required String owner,
  required String className,
  required CompiledCatalog compiled,
}) {
  final out = _partHeader(owner)
    ..writeln('abstract final class $className {')
    ..writeln('  static const entries = <Object>[');
  for (final value in compiled.entries) {
    out.writeln('    ${_literal(value)},');
  }
  out
    ..writeln('  ];')
    ..writeln('}');
  return out.toString();
}

final class GeneratedTexts {
  final String id;
  final String msg;
  final String terms;
  final String zh;
  final String en;

  const GeneratedTexts({
    required this.id,
    required this.msg,
    required this.terms,
    required this.zh,
    required this.en,
  });
}

extension _DartTerm on LanguageTerm {
  String get id => _symbol(path);

  String accessor(String name, Map<String, String> parameters) {
    if (parameters.isEmpty) return 'R get $name => _emit(FoxyTextId.$id);';
    final arguments = names.map((key) {
      final kind = parameters[key]!;
      return '${kind == 'message' ? 'FoxyMessage' : kind} $key';
    });
    final signature = parameters.length == 1
        ? arguments.single
        : '{required ${arguments.join(', required ')}}';
    return 'R $name($signature) => _emit(FoxyTextId.$id, [${names.join(', ')}]);';
  }
}
