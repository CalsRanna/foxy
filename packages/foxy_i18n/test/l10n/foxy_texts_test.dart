import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

import '../../tool/generate_i18n.dart' as generator;

void main() {
  const msg = FoxyTexts.msg;

  test('official catalogs share the same typed API', () {
    final en = FoxyTexts.english;
    final zh = FoxyTexts.chinese;
    expect(identical(FoxyMessageAccessors.msg, FoxyTexts.msg), isTrue);
    final String label = en.modules.itemTemplate.fields.name;
    final FoxyMessage pending = msg.modules.itemTemplate.fields.name;
    expect(label, 'Name');
    expect(en.resolve(pending), label);
    expect(zh.resolve(pending), '名称');
    expect(en.common.results(1), '1 result');
    expect(en.resolve(msg.common.results(2)), '2 results');
  });

  test('FoxyMessage supports const constants, value equality, and fields', () {
    const constantAsset = FoxyAssetMessages.extracting;
    const constantTab = FoxyTabMessages.addon;
    final runtimeAsset = msg.assets.extracting;
    final runtimeTab = msg.tabs.addon;

    expect(constantAsset, runtimeAsset);
    expect(constantAsset.hashCode, runtimeAsset.hashCode);
    expect(constantAsset.key, 'assets.extracting');
    expect(constantAsset.toString(), 'FoxyMessage(assets.extracting)');

    expect(constantTab, runtimeTab);
    expect(FoxyTexts.english.resolve(constantTab), 'Additional attributes');
    expect(FoxyTexts.chinese.resolve(constantTab), '附加属性');

    expect(msg.common.results(2), msg.common.results(2));
    expect(msg.common.results(2).hashCode, msg.common.results(2).hashCode);
    expect(msg.common.results(1), isNot(msg.common.results(2)));
  });

  test(
    'English filters describe the searchable value and keep column names',
    () {
      final texts = FoxyTexts.english;
      expect(
        texts.resolve(FoxyFilterMessages.gemPropertyEnchantId),
        'Enchantment name (Enchant_ID)',
      );
      expect(
        texts.resolve(FoxyFilterMessages.glyphPropertySpellid),
        'Spell name (SpellID)',
      );
      expect(
        texts.resolve(FoxyFilterMessages.talentSpellRank),
        'Spell ID or name (SpellRank0..8)',
      );
      expect(
        texts.resolve(FoxyFilterMessages.dbcFactionTemplateNameLangZhCN),
        'Faction name (Name_lang_zhCN)',
      );
      expect(
        texts.resolve(FoxyFilterMessages.smartScriptEntryorguid),
        'Entry or GUID (entryorguid)',
      );
      expect(
        texts.resolve(FoxyMetadataQuestMessages.creatureQuestEnderQuest),
        'Quest',
      );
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
    expect(FoxyTexts.chinese.resolve(FoxyAssetMessages.extracting), isNotEmpty);
    expect(FoxyTexts.english.resolve(FoxyAssetMessages.extracting), isNotEmpty);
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

  test('long form field labels compile without a width limit', () {
    const long = '1234567890123';
    final output = generator.generate(
      {'modules/demo.yaml': 'fields:\n  name: "$long"'},
      {'modules/demo.yaml': 'fields:\n  name: "$long"'},
    );
    expect(output.zh, contains(long));
    expect(output.en, contains(long));
    expect(output.constFiles, isEmpty);
    expect(
      output.terms,
      contains('R get name => _emit(FoxyMessageId.modulesDemoFieldsName);'),
    );
  });

  test(
    'generator supports generic int plurals and explicit plural markers',
    () {
      final zh = {
        'common.yaml':
            'items: "{total:int} 项"\n'
            'summary: "{done:int,plural}/{all:int}"\n'
            'save: "保存"',
        'tabs.yaml': 'addon: "附加信息"',
      };
      final en = {
        'common.yaml':
            'items:\n  one: "{total} item"\n  other: "{total} items"\n'
            'summary:\n  one: "{done} of {all} item"\n  other: "{done} of {all} items"\n'
            'save: "Save"',
        'tabs.yaml': 'addon: "Addon"',
      };
      final output = generator.generate(zh, en);
      expect(output.id, contains('commonItems("common.items", pluralSlot: 0)'));
      expect(
        output.id,
        contains('commonSummary("common.summary", pluralSlot: 1)'),
      );
      expect(
        output.constFiles.containsKey('foxy_common_messages.dart'),
        isFalse,
      );
      expect(
        output.constFiles['foxy_tab_messages.dart'],
        contains(
          'static const addon = FoxyMessage.of(FoxyMessageId.tabsAddon);',
        ),
      );
      expect(
        output.constBarrel,
        contains(
          "export 'package:foxy_i18n/src/l10n/const/foxy_tab_messages.dart';",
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
    final generated = generator.generate(files, en);
    expect(generated.terms, contains('R results(int count)'));
    expect(
      generated.constFiles['foxy_game_sample_messages.dart'],
      contains(
        'abstract final class FoxyGameSampleMessages {\n'
        '  static const options0 = FoxyMessage.of(FoxyMessageId.gameSampleOptions0);\n'
        '  static const options4 = FoxyMessage.of(FoxyMessageId.gameSampleOptions4);\n'
        '}',
      ),
    );
    expect(
      () => generator.generate(
        {'game/sample.yaml': '"0": Bad'},
        {'game/sample.yaml': '"0": Bad'},
      ),
      throwsFormatException,
    );
    expect(
      () => generator.generate(
        {'common.yaml': 'class: Reserved'},
        {'common.yaml': 'class: Reserved'},
      ),
      throwsFormatException,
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
