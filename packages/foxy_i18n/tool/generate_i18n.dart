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
  writeGenerated('lib/src/l10n/foxy_message_ids.g.dart', generated.id, check);
  writeGenerated(
    'lib/src/l10n/foxy_const_messages.dart',
    generated.constBarrel,
    check,
  );
  writeGeneratedDirectory('lib/src/l10n/const', generated.constFiles, check);
  writeGenerated(
    'lib/src/l10n/foxy_message_accessors.g.dart',
    generated.terms,
    check,
  );
  writeGenerated(
    'lib/src/l10n/foxy_translations_zh.g.dart',
    generated.zh,
    check,
  );
  writeGenerated(
    'lib/src/l10n/foxy_translations_en.g.dart',
    generated.en,
    check,
  );
}

const _constGroupSingular = {
  'assets': 'Asset',
  'filters': 'Filter',
  'tabs': 'Tab',
  'uiDefaults': 'UiDefault',
};

const _dartReservedWords = {
  ..._dartStrictReservedWords,
  'abstract',
  'as',
  'async',
  'await',
  'base',
  'covariant',
  'deferred',
  'dynamic',
  'export',
  'extension',
  'external',
  'factory',
  'Function',
  'get',
  'hide',
  'implements',
  'import',
  'interface',
  'late',
  'library',
  'mixin',
  'of',
  'on',
  'operator',
  'part',
  'required',
  'sealed',
  'set',
  'show',
  'static',
  'sync',
  'typedef',
  'when',
  'yield',
};

const _dartStrictReservedWords = {
  'assert',
  'break',
  'case',
  'catch',
  'class',
  'const',
  'continue',
  'default',
  'do',
  'else',
  'enum',
  'extends',
  'false',
  'final',
  'finally',
  'for',
  'if',
  'in',
  'is',
  'new',
  'null',
  'rethrow',
  'return',
  'super',
  'switch',
  'this',
  'throw',
  'true',
  'try',
  'var',
  'void',
  'while',
  'with',
};

/// Produces typed message IDs, grouped const message classes, a fluent accessor
/// tree, and two standalone precompiled data libraries from the same YAML schema.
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
      if (!RegExp(r'^[a-z]').hasMatch(part) ||
          _dartStrictReservedWords.contains(part)) {
        throw FormatException('Invalid member: $path');
      }
      groups.putIfAbsent(group, () => {}).add(part);
      if (group.isNotEmpty && entries.containsKey(group)) {
        throw FormatException('Group is a leaf: $group');
      }
      group = group.isEmpty ? part : '$group.$part';
    }
  }

  final idOut = _partHeader('foxy_message_ids.dart')
    ..writeln('enum FoxyMessageId {');
  for (final entry in entryList) {
    final options = [
      if (entry.pluralSlot != null) 'pluralSlot: ${entry.pluralSlot}',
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
    ..writeln('  const FoxyMessageId(this.path, {this.pluralSlot});')
    ..writeln('}');

  final constGroups =
      <
        String,
        ({String namespace, List<({String member, String id})> items})
      >{};
  final constMembersByClass = <String, Set<String>>{};
  for (final entry in entryList) {
    if (entry.names.isNotEmpty) continue;
    if (!FoxyCatalogRules.emitsConstMessage(entry.path)) continue;
    final (:className, :namespace, :member) = _constTarget(entry.path);
    if (!RegExp(r'^[a-z][a-zA-Z0-9]*$').hasMatch(member) ||
        _dartReservedWords.contains(member)) {
      throw FormatException(
        'Invalid const member "$member" in $className for ${entry.path}',
      );
    }
    final seen = constMembersByClass.putIfAbsent(className, () => <String>{});
    if (!seen.add(member)) {
      throw FormatException(
        'Duplicate const member "$member" in $className for ${entry.path}',
      );
    }
    constGroups
        .putIfAbsent(
          className,
          () => (namespace: namespace, items: <({String member, String id})>[]),
        )
        .items
        .add((member: member, id: entry.id));
  }

  final constFiles = <String, String>{};
  final sortedClasses = constGroups.keys.toList()..sort();
  final barrelOut = StringBuffer()
    ..writeln('// GENERATED CODE - DO NOT MODIFY BY HAND')
    ..writeln('// dart format off')
    ..writeln();
  for (final className in sortedClasses) {
    final fileName = '${_snakeCase(className)}.dart';
    final group = constGroups[className]!;
    final items = [...group.items]
      ..sort((a, b) => a.member.compareTo(b.member));
    final fileOut = StringBuffer()
      ..writeln('// GENERATED CODE - DO NOT MODIFY BY HAND')
      ..writeln('// dart format off')
      ..writeln()
      ..writeln("import 'package:foxy_i18n/src/l10n/foxy_message.dart';")
      ..writeln("import 'package:foxy_i18n/src/l10n/foxy_message_ids.dart';")
      ..writeln()
      ..writeln(
        '/// Compile-time constant message references for `${group.namespace}.*`.',
      )
      ..writeln('abstract final class $className {');
    for (final item in items) {
      fileOut.writeln(
        '  static const ${item.member} = FoxyMessage.of(FoxyMessageId.${item.id});',
      );
    }
    fileOut.writeln('}');
    if (constFiles.containsKey(fileName)) {
      throw FormatException('Duplicate const file: $fileName');
    }
    constFiles[fileName] = fileOut.toString();
    barrelOut.writeln("export 'package:foxy_i18n/src/l10n/const/$fileName';");
  }

  final termsOut = _partHeader('foxy_message_accessors.dart');
  var firstGroup = true;
  for (final group in groups.entries) {
    if (!firstGroup) termsOut.writeln();
    firstGroup = false;
    if (group.key.isEmpty) {
      termsOut
        ..writeln('class FoxyMessageAccessors<R> {')
        ..writeln(
          '  static const msg = FoxyMessageAccessors<FoxyMessage>.forRenderer(FoxyMessage.create);',
        )
        ..writeln('  final _Emit<R> _emit;')
        ..writeln('  const FoxyMessageAccessors.forRenderer(this._emit);');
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
    owner: 'foxy_translations_zh.dart',
    className: 'FoxyTranslationsZh',
    compiled: compiledZh,
  );
  final enOut = _writeCatalog(
    owner: 'foxy_translations_en.dart',
    className: 'FoxyTranslationsEn',
    compiled: compiledEn,
  );

  return GeneratedTexts(
    id: idOut.toString(),
    constBarrel: barrelOut.toString(),
    constFiles: Map.unmodifiable(constFiles),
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
    file.parent.createSync(recursive: true);
    file.writeAsStringSync(normalized);
  }
}

void writeGeneratedDirectory(
  String dirPath,
  Map<String, String> files,
  bool check,
) {
  final dir = Directory(dirPath);
  if (check) {
    if (!dir.existsSync()) {
      throw StateError(
        'Run dart run tool/generate_i18n.dart in packages/foxy_i18n',
      );
    }
    final existing = dir
        .listSync(followLinks: false)
        .whereType<File>()
        .map((file) => p.basename(file.path))
        .toSet();
    if (existing.length != files.length || !existing.containsAll(files.keys)) {
      throw StateError(
        'Run dart run tool/generate_i18n.dart in packages/foxy_i18n',
      );
    }
    for (final entry in files.entries) {
      writeGenerated(p.join(dirPath, entry.key), entry.value, true);
    }
    return;
  }

  dir.createSync(recursive: true);
  for (final existing in dir.listSync(followLinks: false).whereType<File>()) {
    final name = p.basename(existing.path);
    if (!files.containsKey(name)) {
      existing.deleteSync();
    }
  }
  for (final entry in files.entries) {
    writeGenerated(p.join(dirPath, entry.key), entry.value, false);
  }
}

({String className, String namespace, String member}) _constTarget(
  String path,
) {
  final parts = path.split('.');
  if (parts.first == 'game') {
    if (parts.length < 3) {
      throw FormatException('Expected game.<domain>.<key>: $path');
    }
    return (
      className: 'FoxyGame${_upper(parts[1])}Messages',
      namespace: 'game.${parts[1]}',
      member: _symbol(parts.skip(2).join('.')),
    );
  }
  if (parts.length < 2) {
    throw FormatException('Expected <namespace>.<key>: $path');
  }
  final group = _constGroupSingular[parts.first] ?? _upper(parts.first);
  return (
    className: 'Foxy${group}Messages',
    namespace: parts.first,
    member: _symbol(parts.skip(1).join('.')),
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

String _literal(Object value) => jsonEncode(value).replaceAll(r'$', r'\$');

StringBuffer _partHeader(String owner) => StringBuffer()
  ..writeln('// GENERATED CODE - DO NOT MODIFY BY HAND')
  ..writeln('// dart format off')
  ..writeln("part of '$owner';")
  ..writeln();

String _snakeCase(String pascalCase) => pascalCase
    .replaceAllMapped(
      RegExp('(?<=[a-z0-9])([A-Z])'),
      (match) => '_${match[1]!}',
    )
    .toLowerCase();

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
  final String constBarrel;
  final Map<String, String> constFiles;
  final String terms;
  final String zh;
  final String en;

  const GeneratedTexts({
    required this.id,
    required this.constBarrel,
    required this.constFiles,
    required this.terms,
    required this.zh,
    required this.en,
  });
}

extension _DartTerm on LanguageTerm {
  String get id => _symbol(path);

  String accessor(String name, Map<String, String> parameters) {
    if (parameters.isEmpty) return 'R get $name => _emit(FoxyMessageId.$id);';
    final arguments = names.map((key) {
      final kind = parameters[key]!;
      return '${kind == 'message' ? 'FoxyMessage' : kind} $key';
    });
    final signature = parameters.length == 1
        ? arguments.single
        : '{required ${arguments.join(', required ')}}';
    return 'R $name($signature) => _emit(FoxyMessageId.$id, [${names.join(', ')}]);';
  }
}
