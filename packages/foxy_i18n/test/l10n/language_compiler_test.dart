import 'dart:io';

import 'package:foxy_i18n/language_source.dart';
import 'package:foxy_i18n/message.dart';
import 'package:foxy_i18n/src/l10n/foxy_catalog_en.dart';
import 'package:foxy_i18n/src/l10n/foxy_catalog_zh.dart';
import 'package:test/test.dart';

import '../../tool/generate_i18n.dart' as generator;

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
      expect(schema.terms.length, FoxyTextId.values.length);
      for (final id in FoxyTextId.values) {
        final term = schema.terms[id.index];
        expect(term.path, id.path);
        expect(term.ref, id.ref?.path);
        expect(term.names, id.names);
        expect(term.pluralSlot, id.pluralSlot);
        expect(FoxyCatalogRules.isFieldLabel(term.path), id.isField);
      }
      final compiler = LanguageCompiler(schema);
      final zh = compiler.compile('zh-CN', base.source);
      final en = compiler.compile('en-US', schema.read(files('en-US')));
      for (final report in [zh.report, en.report]) {
        expect(report.missing, isEmpty);
        expect(report.invalid, isEmpty);
        expect(report.issues, isEmpty);
        expect(report.translated, report.total);
      }
      expect(en.report.unreachablePluralForms, isEmpty);
      expect(zh.catalog.entries, FoxyCatalogZh.entries);
      expect(en.catalog.entries, FoxyCatalogEn.entries);
    },
  );

  test(
    'numeric game keys generate constants without defining game options',
    () {
      const source = {'game/sample.yaml': 'rank:\n  "4": Fourth'};
      final output = generator.generate(source, source);
      expect(output.msg, contains('static const gameSampleRank4 ='));
      expect(output.terms, isNot(contains('GameSample')));
      expect(output.lookups, isNot(contains('FoxyTextId.gameSampleRank4')));
      expect(output.lookups, contains('"game.sample": "game/sample.yaml"'));
    },
  );

  test(
    'static catalogs reject parameterized messages and metadata references',
    () {
      for (final file in [
        'game/sample.yaml',
        'metadata.yaml',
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
            'metadata.yaml': 'value: "@common.save"',
            'common.yaml': 'save: Save',
          },
          {'common.yaml': 'save: Save'},
        ),
        throwsFormatException,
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
    expect(zh.catalog.entries, [
      [0, ' 项'],
      '保存',
      [0, ' 项'],
    ]);
    expect(en.report.missing, isEmpty);
    expect(en.report.issues, isEmpty);
    expect(en.report.translated, 3);
    final forms = en.catalog.entries.first as Map<String, Object>;
    expect(forms, {
      'one': [0, ' item'],
      'other': [0, ' items'],
    });
    expect(en.catalog.entries.last, same(forms));
    expect(() => en.catalog.entries[1] = 'Other', throwsUnsupportedError);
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

  test('a rejected override inherits the common term but remains an issue', () {
    const invalid = {...english, 'modules/demo.yaml': 'count: "{wrong}"'};
    final result = compiler.compile('en-US', schema.read(invalid));
    expect(result.report.invalid, ['modules.demo.count']);
    expect(result.report.issues.single.kind, PackIssueKind.invalidPlaceholder);
    expect(result.report.missing, isEmpty);
    expect(result.catalog.entries.last, same(result.catalog.entries.first));
    expect(() => generator.generate(baseFiles, invalid), throwsFormatException);
  });

  test('partial or unknown translations are reported and fail generation', () {
    const partial = {'common.yaml': 'save: Save\nother: Unknown'};
    final result = compiler.compile('en-US', schema.read(partial));
    expect(result.report.invalid, ['common.other']);
    expect(result.report.missing, ['common.count', 'modules.demo.count']);
    expect(result.report.translated, 1);
    expect(result.catalog.entries, [null, 'Save', null]);
    expect(() => generator.generate(baseFiles, partial), throwsFormatException);
    expect(
      () => generator.generate(baseFiles, {'common.yaml': 'save: Save'}),
      throwsFormatException,
    );
  });

  test('canonical paths win over aliases regardless of input order', () {
    final renamed = LanguageSchema(
      schema.terms,
      aliases: const {'common.old': 'common.save'},
    );
    final loader = LanguageCompiler(renamed);
    for (final source in [
      'old: Old\nsave: New',
      'save: New\nold: Old',
      'old: New',
    ]) {
      final result = loader.compile(
        'en-US',
        renamed.read({'common.yaml': source}),
      );
      expect(result.report.invalid, isEmpty);
      expect(result.catalog.entries[1], 'New');
    }
  });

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
