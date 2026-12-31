import 'dart:io';

import 'package:foxy_i18n/message.dart';
import 'package:foxy_i18n/src/l10n/foxy_translations_en.dart';
import 'package:foxy_i18n/src/l10n/foxy_translations_zh.dart';
import 'package:test/test.dart';

import '../../tool/generate_i18n.dart' as generator;
import '../../tool/src/language_compiler.dart';
import '../../tool/src/language_schema.dart';

void main() {
  test(
    'generated IDs and both catalogs match the source schema slot for slot',
    () {
      Map<String, String> files(String locale) {
        final root = Directory('locales/$locale');
        return {
          for (final file in root.listSync(recursive: true).whereType<File>())
            if (file.path.endsWith('.yaml'))
              file.path.substring(root.path.length + 1).replaceAll('\\', '/'):
                  file.readAsStringSync(),
        };
      }

      final base = LanguageSchema.parse(files('zh-CN'));
      final schema = base.schema;
      expect(schema.terms.length, FoxyMessageId.values.length);
      for (final id in FoxyMessageId.values) {
        final term = schema.terms[id.index];
        expect(term.path, id.path);
        expect(term.pluralSlot, id.pluralSlot);
      }
      final compiler = LanguageCompiler(schema);
      final zh = compiler.compile('zh-CN', base.source);
      final en = compiler.compile('en-US', schema.read(files('en-US')));
      expect(zh.entries, FoxyTranslationsZh.entries);
      expect(en.entries, FoxyTranslationsEn.entries);
    },
  );

  test(
    'numeric game keys generate constants without defining game options',
    () {
      const source = {'game/sample.yaml': 'rank:\n  "4": Fourth'};
      final output = generator.generate(source, source);
      expect(
        output.constFiles['foxy_game_sample_messages.dart'],
        contains('static const rank4 ='),
      );
      expect(output.terms, isNot(contains('GameSample')));
    },
  );

  test(
    'static catalogs reject parameterized messages and metadata references',
    () {
      for (final file in [
        'game/sample.yaml',
        'metadata/sample.yaml',
        'ui_defaults.yaml',
      ]) {
        expect(
          () => generator.generate(
            {file: 'value: "{total:int}"'},
            {file: 'value: "{total}"'},
          ),
          throwsFormatException,
        );
      }
      expect(
        () => generator.generate(
          {
            'metadata/sample.yaml': 'value: "@common.save"',
            'common.yaml': 'save: Save',
          },
          {'common.yaml': 'save: Save'},
        ),
        throwsFormatException,
      );
      final grouped = generator.generate(
        {
          'metadata/tables.yaml': 'itemTemplate: "物品模板"',
          'metadata/item.yaml': 'picker:\n  name: "名称"',
        },
        {
          'metadata/tables.yaml': 'itemTemplate: "Item Template"',
          'metadata/item.yaml': 'picker:\n  name: "Name"',
        },
      );
      expect(
        grouped.constFiles.keys,
        containsAll([
          'foxy_metadata_table_messages.dart',
          'foxy_metadata_item_messages.dart',
        ]),
      );
      expect(
        grouped.constFiles['foxy_metadata_table_messages.dart'],
        contains('abstract final class FoxyMetadataTableMessages'),
      );
      expect(
        grouped.constFiles['foxy_metadata_item_messages.dart'],
        contains('static const pickerName ='),
      );
    },
  );

  const baseFiles = {
    'modules/demo.yaml': 'count: "@common.count"',
    'common.yaml': 'count: "{total:int} 项"\nsave: "保存"',
  };
  const english = {
    'common.yaml':
        'save: Save\ncount:\n  other: "{total} items"\n  one: "{total} item"',
  };
  final base = LanguageSchema.parse(baseFiles);
  final schema = base.schema;
  final compiler = LanguageCompiler(schema);

  test('base and translations share slots, signatures and immutable parts', () {
    final zh = compiler.compile('zh-CN', base.source);
    final en = compiler.compile('en-US', schema.read(english));
    expect(schema.terms.map((term) => term.path), [
      'common.count',
      'common.save',
      'modules.demo.count',
    ]);
    expect(schema.terms.last.pluralSlot, 0);
    expect(base.parameters['modules.demo.count'], {'total': 'int'});
    expect(zh.entries, [
      [0, ' 项'],
      '保存',
      [0, ' 项'],
    ]);
    final forms = en.entries.first as Map<String, Object>;
    expect(forms, {
      'one': [0, ' item'],
      'other': [0, ' items'],
    });
    expect(en.entries.last, same(forms));
    expect(() => en.entries[1] = 'Other', throwsUnsupportedError);
    expect(() => forms.clear(), throwsUnsupportedError);
    expect(
      () => (forms['one'] as List<Object>).clear(),
      throwsUnsupportedError,
    );
    expect(
      generator.generate(baseFiles, english).terms,
      contains('R count(int total)'),
    );
  });

  test(
    'invalid override, unknown key, or missing translation fails compilation',
    () {
      const invalid = {...english, 'modules/demo.yaml': 'count: "{wrong}"'};
      expect(
        () => compiler.compile('en-US', schema.read(invalid)),
        throwsFormatException,
      );
      expect(
        () => generator.generate(baseFiles, invalid),
        throwsFormatException,
      );

      const unknown = {'common.yaml': 'save: Save\nother: Unknown'};
      expect(
        () => compiler.compile('en-US', schema.read(unknown)),
        throwsFormatException,
      );
      expect(
        () => generator.generate(baseFiles, {'common.yaml': 'save: Save'}),
        throwsFormatException,
      );
    },
  );

  test(
    'references cannot chain even when the intermediate path sorts first',
    () {
      expect(
        () => LanguageSchema.parse({
          'common.yaml': 'a: "@common.b"\nb: Save\nc: "@common.a"',
        }),
        throwsFormatException,
      );
    },
  );
}
