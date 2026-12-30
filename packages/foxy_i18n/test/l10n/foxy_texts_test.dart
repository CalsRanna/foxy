import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

import '../../tool/generate_i18n.dart' as generator;

void main() {
  const msg = FoxyTexts.msg;

  test('official catalogs share the same typed API', () {
    final en = FoxyTexts.english;
    final zh = FoxyTexts.chinese;
    expect(identical(FoxyTerms.msg, FoxyTexts.msg), isTrue);
    final String label = en.modules.itemTemplate.fields.name;
    final FoxyMessage pending = msg.modules.itemTemplate.fields.name;
    expect(label, 'Name');
    expect(en.resolve(pending), label);
    expect(zh.resolve(pending), '名称');
    expect(en.common.results(1), '1 result');
    expect(en.resolve(msg.common.results(2)), '2 results');
  });

  test(
    'FoxyMessage supports const constants, value equality, and field labels',
    () {
      const constantSave = FoxyMsg.commonSave;
      const constantField = FoxyMsg.modulesItemTemplateFieldsName;
      final runtimeSave = msg.common.save;
      final runtimeField = msg.modules.itemTemplate.fields.name;

      expect(constantSave, runtimeSave);
      expect(constantSave.hashCode, runtimeSave.hashCode);
      expect(constantSave.key, 'common.save');
      expect(constantSave.toString(), 'FoxyMessage(common.save)');

      expect(constantField, isA<FoxyFieldLabel>());
      expect(runtimeField, isA<FoxyFieldLabel>());
      expect(constantField, runtimeField);
      expect(FoxyTexts.english.resolveField(constantField), 'Name');
      expect(FoxyTexts.chinese.resolveField(constantField), '名称');

      expect(msg.common.results(2), msg.common.results(2));
      expect(msg.common.results(2).hashCode, msg.common.results(2).hashCode);
      expect(msg.common.results(1), isNot(msg.common.results(2)));
    },
  );

  test(
    'English filters describe the searchable value and keep column names',
    () {
      final texts = FoxyTexts.english;
      expect(
        texts.resolve(FoxyMsg.filtersGemPropertyEnchantId),
        'Enchantment name (Enchant_ID)',
      );
      expect(
        texts.resolve(FoxyMsg.filtersGlyphPropertySpellid),
        'Spell name (SpellID)',
      );
      expect(
        texts.resolve(FoxyMsg.filtersTalentSpellRank),
        'Spell ID or name (SpellRank0..8)',
      );
      expect(
        texts.resolve(FoxyMsg.filtersDbcFactionTemplateNameLangZhCN),
        'Faction name (Name_lang_zhCN)',
      );
      expect(
        texts.resolve(FoxyMsg.filtersSmartScriptEntryorguid),
        'Entry or GUID (entryorguid)',
      );
      expect(texts.resolve(FoxyMsg.metadataCreatureQuestEnderQuest), 'Quest');
      expect(texts.modules.condition.firstTarget, 'Target 0');
      expect(texts.tabs.fetchingNpc, 'Quest givers');
      expect(texts.tabs.deliveryNpc, 'Quest turn-ins');
    },
  );

  test('worker messages keep arguments opaque across locale changes', () {
    final message = msg.assets.noLocaleArchives(
      clientDir: '/games/{folders}',
      folders: 'zhCN',
    );
    expect(FoxyTexts.chinese.resolve(message), contains('/games/{folders}'));
    expect(FoxyTexts.english.resolve(message), contains('/games/{folders}'));
    expect(FoxyTexts.chinese.resolve(FoxyMsg.assetsExtracting), isNotEmpty);
    expect(FoxyTexts.english.resolve(FoxyMsg.assetsExtracting), isNotEmpty);
  });

  test('nested messages resolve cleanly and user text is never reparsed', () {
    final error = msg.errors.saveFailed(msg.errors.detail('boom'));
    expect(FoxyTexts.chinese.resolve(error), '保存失败：boom');
    expect(FoxyTexts.english.resolve(error), 'Could not save. boom');
    expect(
      FoxyTexts.english.resolve(msg.errors.detail('{count} @x')),
      '{count} @x',
    );
  });

  test(
    'form field labels validate width without rejecting long descriptions',
    () {
      const long = '1234567890123';
      expect(
        () => generator.generate(
          {'modules/demo.yaml': 'fields:\n  name: "$long"'},
          {'modules/demo.yaml': 'fields:\n  name: "Name"'},
        ),
        throwsFormatException,
      );
      expect(
        () => generator.generate(
          {'modules/demo.yaml': 'fields:\n  name: "名称"'},
          {'modules/demo.yaml': 'fields:\n  name: "$long"'},
        ),
        throwsFormatException,
      );
      final allowed = generator.generate(
        {'modules/demo.yaml': 'titles:\n  heading: "$long"'},
        {'modules/demo.yaml': 'titles:\n  heading: "$long"'},
      );
      expect(allowed.en, contains(long));
    },
  );

  test(
    'generator supports generic int plurals and explicit plural markers',
    () {
      final zh = {
        'common.yaml':
            'items: "{total:int} 项"\n'
            'summary: "{done:int,plural}/{all:int}"\n'
            'save: "保存"',
      };
      final en = {
        'common.yaml':
            'items:\n  one: "{total} item"\n  other: "{total} items"\n'
            'summary:\n  one: "{done} of {all} item"\n  other: "{done} of {all} items"\n'
            'save: "Save"',
      };
      final output = generator.generate(zh, en);
      expect(output.id, contains('commonItems("common.items", pluralSlot: 0)'));
      expect(
        output.id,
        contains('commonSummary("common.summary", pluralSlot: 1)'),
      );
      expect(
        output.msg,
        contains(
          'static const commonSave = FoxyMessage.of(FoxyTextId.commonSave);',
        ),
      );

      expect(
        () => generator.generate(
          {'common.yaml': 'bad: "{a:int,plural} {b:int,plural}"'},
          {'common.yaml': 'bad: "{a} {b}"'},
        ),
        throwsFormatException,
      );
      expect(
        () => generator.generate(
          {'filters.yaml': 'bad: "缺少列名后缀"'},
          {'filters.yaml': 'bad: "Missing column suffix"'},
        ),
        throwsFormatException,
      );
    },
  );

  test('ambiguous sources, invalid paths and invalid generation inputs are rejected', () {
    expect(
      () => generator.generate(
        {'common.yaml': 'fields:\n  name: X', 'common/fields.yaml': 'name: Y'},
        {'common.yaml': 'fields:\n  name: X'},
      ),
      throwsFormatException,
    );
    expect(
      () => generator.generate(
        {'../outside.yaml': 'text: bad'},
        {'../outside.yaml': 'text: bad'},
      ),
      throwsFormatException,
    );
    final files = {
      'game/sample.yaml': 'options:\n  "0": First\n  "4": Last',
      'common.yaml': 'results: "Total {count:int}"',
    };
    final en = {...files, 'common.yaml': 'results: "{count}"'};
    expect(
      generator.generate(files, en).terms,
      contains('R results(int count)'),
    );
    final escaped = generator.generate(
      {
        ...files,
        'common.yaml': 'results: "Total {count:int}"\ntag: "@@literal"',
      },
      {...en, 'common.yaml': 'results: "{count}"\ntag: "@@literal"'},
    );
    expect(escaped.zh, contains('"@literal"'));
    expect(escaped.en, contains('"@literal"'));
    for (final bad in [
      '"@common.missing"',
      '"@common.results"',
      '"{count:int} {count:message}"',
    ]) {
      expect(
        () =>
            generator.generate({...files, 'common.yaml': 'results: $bad'}, en),
        throwsFormatException,
      );
    }
    expect(
      () =>
          generator.generate(files, {...en, 'common.yaml': 'results: "{bad}"'}),
      throwsFormatException,
    );
    expect(
      () => generator.generate(files, {
        ...en,
        'common.yaml':
            'results:\n  one: "{count}"\n  few: "{count}"\n  other: "{count}"',
      }),
      throwsFormatException,
    );
  });
}
