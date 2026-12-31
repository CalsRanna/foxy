import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import '../../tool/generate_i18n.dart' as generator;
import '../../tool/src/unused_i18n_scanner.dart';

void main() {
  test('detects unused keys while tracking constants, aliases, IDs, and active @refs', () async {
    final tempRoot = Directory.systemTemp.createTempSync('foxy_unused_i18n_');
    addTearDown(() => tempRoot.deleteSync(recursive: true));

    final zhFiles = {
      'common.yaml':
          'activeShared: "共享活跃"\n'
          'deadShared: "共享废弃"\n'
          'save: "保存"\n'
          'unusedDirect: "未直接引用"\n',
      'game/sample.yaml':
          'rank:\n'
          '  "0": "零"\n'
          '  "1": "一"\n',
      'modules/demo.yaml':
          'activeRef: "@common.activeShared"\n'
          'deadRef: "@common.deadShared"\n'
          'byId: "按枚举引用"\n'
          'fields:\n'
          '  name: "名称"\n'
          '  unusedField: "废弃字段"\n',
    };
    final enFiles = {
      'common.yaml':
          'activeShared: "Shared active"\n'
          'deadShared: "Shared dead"\n'
          'save: "Save"\n'
          'unusedDirect: "Unused direct"\n',
      'game/sample.yaml':
          'rank:\n'
          '  "0": "Zero"\n'
          '  "1": "One"\n',
      'modules/demo.yaml':
          'byId: "By ID"\n'
          'fields:\n'
          '  name: "Name"\n'
          '  unusedField: "Unused field"\n',
    };

    _writeSyntheticWorkspace(tempRoot.path, zhFiles, enFiles, '''
import 'package:foxy_i18n/foxy_i18n.dart';

List<Object> useMessages(FoxyTexts t) {
  final fields = t.modules.demo.fields;
  return [
    t.common.save,
    t.modules.demo.activeRef,
    fields.name,
    FoxyGameSampleMessages.rank0,
    FoxyMessageId.modulesDemoById,
  ];
}
''');

    final report = await UnusedI18nScanner.scanWorkspace(tempRoot.path);
    expect(report.scannedFiles, 1);
    expect(report.totalEntries, 11);
    expect(report.usedEntries, 6);
    expect(report.unusedPaths, [
      'common.deadShared',
      'common.unusedDirect',
      'game.sample.rank.1',
      'modules.demo.deadRef',
      'modules.demo.fields.unusedField',
    ]);
  });

  test('ignores unrelated same-named members and falls back to semantic resolution for cross-file types', () async {
    final tempRoot = Directory.systemTemp.createTempSync(
      'foxy_unused_i18n_semantic_',
    );
    addTearDown(() => tempRoot.deleteSync(recursive: true));

    final zhFiles = {
      'common.yaml':
          'activeShared: "共享活跃"\n'
          'unusedDirect: "未直接引用"\n',
      'modules/demo.yaml':
          'crossFileUsed: "跨文件使用"\n'
          'unrelatedCollision: "同名干扰"\n',
    };
    final enFiles = {
      'common.yaml':
          'activeShared: "Shared active"\n'
          'unusedDirect: "Unused direct"\n',
      'modules/demo.yaml':
          'crossFileUsed: "Cross file used"\n'
          'unrelatedCollision: "Unrelated collision"\n',
    };

    _writeSyntheticWorkspace(
      tempRoot.path,
      zhFiles,
      enFiles,
      '''
import 'package:consumer/holder.dart';

class _Unrelated {
  String get unrelatedCollision => '';
  String get unusedDirect => '';
}

List<String> run(TextsHolder holder) {
  final fake = _Unrelated();
  return [
    holder.texts.common.activeShared,
    holder.texts.modules.demo.crossFileUsed,
    fake.unrelatedCollision,
    fake.unusedDirect,
  ];
}
''',
      extraConsumerFiles: {
        'lib/holder.dart': '''
import 'package:foxy_i18n/foxy_i18n.dart';

final class TextsHolder {
  final FoxyTexts texts;
  const TextsHolder(this.texts);
}
''',
      },
    );

    final report = await UnusedI18nScanner.scanWorkspace(tempRoot.path);
    expect(report.scannedFiles, 2);
    expect(report.totalEntries, 4);
    expect(report.usedEntries, 2);
    expect(report.unusedPaths, [
      'common.unusedDirect',
      'modules.demo.unrelatedCollision',
    ]);
  });
}

void _writeSyntheticWorkspace(
  String rootPath,
  Map<String, String> zhFiles,
  Map<String, String> enFiles,
  String consumerCode, {
  Map<String, String> extraConsumerFiles = const {},
}) {
  final generated = generator.generate(zhFiles, enFiles);
  final i18nRoot = p.join(rootPath, 'packages', 'foxy_i18n');
  final consumerRoot = p.join(rootPath, 'packages', 'consumer');

  // Copy hand-written runtime sources from the real foxy_i18n package.
  final realI18nDir = Directory.current.path;
  for (final rel in [
    'lib/foxy_i18n.dart',
    'lib/message.dart',
    'lib/src/l10n/foxy_message.dart',
    'lib/src/l10n/foxy_message_accessors.dart',
    'lib/src/l10n/foxy_message_ids.dart',
    'lib/src/l10n/foxy_texts.dart',
    'lib/src/l10n/foxy_translations_en.dart',
    'lib/src/l10n/foxy_translations_zh.dart',
  ]) {
    final dest = File(p.join(i18nRoot, rel));
    dest.parent.createSync(recursive: true);
    File(p.join(realI18nDir, rel)).copySync(dest.path);
  }

  void writeFile(String path, String content) {
    final file = File(path);
    file.parent.createSync(recursive: true);
    file.writeAsStringSync(content);
  }

  for (final entry in zhFiles.entries) {
    writeFile(p.join(i18nRoot, 'locales', 'zh-CN', entry.key), entry.value);
  }
  for (final entry in enFiles.entries) {
    writeFile(p.join(i18nRoot, 'locales', 'en-US', entry.key), entry.value);
  }

  final l10nDir = p.join(i18nRoot, 'lib', 'src', 'l10n');
  writeFile(p.join(l10nDir, 'foxy_message_ids.g.dart'), generated.id);
  writeFile(p.join(l10nDir, 'foxy_const_messages.dart'), generated.constBarrel);
  for (final entry in generated.constFiles.entries) {
    writeFile(p.join(l10nDir, 'const', entry.key), entry.value);
  }
  writeFile(p.join(l10nDir, 'foxy_message_accessors.g.dart'), generated.terms);
  writeFile(p.join(l10nDir, 'foxy_translations_zh.g.dart'), generated.zh);
  writeFile(p.join(l10nDir, 'foxy_translations_en.g.dart'), generated.en);

  writeFile(p.join(consumerRoot, 'lib', 'consumer.dart'), consumerCode);
  for (final entry in extraConsumerFiles.entries) {
    writeFile(p.join(consumerRoot, entry.key), entry.value);
  }

  final packageConfig = {
    'configVersion': 2,
    'packages': [
      {
        'name': 'foxy_i18n',
        'rootUri': Uri.directory(i18nRoot).toString(),
        'packageUri': 'lib/',
        'languageVersion': '3.13',
      },
      {
        'name': 'consumer',
        'rootUri': Uri.directory(consumerRoot).toString(),
        'packageUri': 'lib/',
        'languageVersion': '3.13',
      },
    ],
  };
  writeFile(
    p.join(rootPath, '.dart_tool', 'package_config.json'),
    jsonEncode(packageConfig),
  );
}
