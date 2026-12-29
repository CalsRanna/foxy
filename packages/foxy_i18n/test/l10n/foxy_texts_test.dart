import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

import '../../tool/generate_i18n.dart' as generator;

void main() {
  const msg = FoxyTexts.msg;

  test('official packs have complete coverage and a shared typed API', () {
    final en = FoxyTexts.english;
    final zh = FoxyTexts.chinese;
    expect(zh.missing, isEmpty);
    expect(en.missing, isEmpty);
    expect(zh.invalid, isEmpty);
    expect(en.invalid, isEmpty);
    expect(zh.issues, isEmpty);
    expect(en.issues, isEmpty);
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

      final resolved = FoxyTexts.byPath('common.save');
      expect(resolved, constantSave);
      expect(FoxyTexts.byPath('unknown.does.not.exist'), isNull);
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
        texts.resolve(FoxyMsg.filtersTalentSpellrank08),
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
      expect(texts.modules.condition.objective0, 'Target 0');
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
    final pack = FoxyTexts.community('de', {
      'assets.yaml': 'noLocaleArchives: "{folders} in {clientDir}"',
    });
    expect(pack.resolve(message), 'zhCN in /games/{folders}');
    expect(
      pack.resolve(FoxyMsg.assetsExtracting),
      FoxyTexts.chinese.assets.extracting,
    );
  });

  test('form field labels validate width without rejecting long descriptions', () {
    const long = '1234567890123';
    final pack = FoxyTexts.community('en', {
      'shell.yaml':
          'directorySettingRow:\n  fields:\n    directoryPath: "$long"\n  selectOrEnterPath: "$long {title}"',
      'modules/item_display_info.yaml':
          'fields:\n  subIcon: "$long"\ntitles:\n  iconsAndModels: "$long"',
      'modules/condition.yaml': 'fields:\n  articlesReferences: "$long"',
      'modules/disable.yaml': 'fields:\n  fieldId: "$long"',
      'modules/smart_script.yaml': 'fields:\n  triggerProbability: "$long"',
      'assistant.yaml':
          'agentProviderDialog:\n  fields:\n    reasoningSummary: "$long"',
    });
    expect(
      pack.invalid,
      unorderedEquals([
        'shell.directorySettingRow.fields.directoryPath',
        'modules.itemDisplayInfo.fields.subIcon',
        'modules.condition.fields.articlesReferences',
        'modules.disable.fields.fieldId',
        'modules.smartScript.fields.triggerProbability',
        'assistant.agentProviderDialog.fields.reasoningSummary',
      ]),
    );
    expect(
      pack.issues.every((issue) => issue.kind == PackIssueKind.fieldTooWide),
      isTrue,
    );
    expect(pack.shell.directorySettingRow.fields.directoryPath, '目录路径');
    expect(pack.modules.itemDisplayInfo.titles.iconsAndModels, long);
    expect(
      pack.shell.directorySettingRow.selectOrEnterPath('Path'),
      '$long Path',
    );
  });

  test('numbered fields validate placeholders and rendered width', () {
    final pack = FoxyTexts.community('en', {
      'modules/item_template.yaml': 'fields:\n  firstType: "12345678901{firstNumber}"\n  firstValue: "123456789012{firstNumber}"',
    });
    expect(pack.invalid, ['modules.itemTemplate.fields.firstValue']);
    final fields = pack.modules.itemTemplate.fields;
    expect(fields.firstType('1'), '123456789011');
    expect(fields.firstType('10'), '属性类型 10');
    expect(fields.firstValue('10'), '属性值 10');
  });

  test('lookup keeps the original id across same-locale switches', () {
    final name = msg.modules.itemTemplate.fields.name;
    FoxyTexts pack(String override) => FoxyTexts.community('de-DE', {
      'modules/item_template.yaml': 'fields:\n  name: "$override"',
      'common.yaml': 'fields:\n  name: Name',
    });
    final first = pack('Gegenstand');
    final second = pack('Titel');
    expect(first.resolve(name), 'Gegenstand');
    expect(second.resolve(name), 'Titel');
    expect(first.common.fields.name, 'Name');
    expect(first.common.cancel, '取消');
    final invalid = pack('{wrong}');
    expect(invalid.invalid, ['modules.itemTemplate.fields.name']);
    expect(invalid.issues.single.kind, PackIssueKind.invalidPlaceholder);
    expect(invalid.resolve(name), 'Name');
  });

  test('only the root message falls back and user text is never reparsed', () {
    final error = msg.errors.saveFailed(msg.errors.detail('boom'));
    final partial = FoxyTexts.community('en', {
      'errors.yaml': 'saveFailed: "Failed: {reason}"',
    });
    expect(partial.resolve(error), '保存失败：boom');
    final englishFallback = FoxyTexts.community('de-DE', {
      'common.yaml': 'save: Speichern',
    }, fallback: FoxyTexts.english);
    expect(englishFallback.fallbackLocale, 'en-US');
    expect(englishFallback.common.save, 'Speichern');
    expect(englishFallback.common.cancel, 'Cancel');
    expect(englishFallback.resolve(error), 'Could not save. boom');
    expect(
      () => FoxyTexts.community('de-DE', {
        'common.yaml': 'save: Speichern',
      }, fallback: englishFallback),
      throwsArgumentError,
    );
    expect(FoxyTexts.english.resolve(error), 'Could not save. boom');
    expect(
      FoxyTexts.english.resolve(msg.errors.detail('{count} @x')),
      '{count} @x',
    );
  });

  test(
    'translation may reorder and repeat arguments but cannot change options',
    () {
      final t = FoxyTexts.community('en', {
        'language.yaml': 'report: "{total} {current} {current} {invalid}"',
        'game/item.yaml': 'quality:\n  "99": Fake\n  "4": Purple',
        'common.yaml': 'results:\n  one: "{count}"\nsave: "@common.cancel"',
      });
      expect(t.language.report(total: 6, current: 4, invalid: 2), '6 4 4 2');
      expect(t.game.item.quality[4], 'Purple');
      expect(t.game.item.quality.containsKey(99), isFalse);
      expect(
        t.invalid,
        unorderedEquals([
          'common.save',
          'common.results',
          'game.item.quality.99',
        ]),
      );
      expect(
        {for (final issue in t.issues) issue.path: issue.kind},
        equals({
          'common.save': PackIssueKind.disallowedReference,
          'common.results': PackIssueKind.invalidPlural,
          'game.item.quality.99': PackIssueKind.unknownKey,
        }),
      );
      expect(t.common.results(2), '共 2 条');
    },
  );

  test('generator supports generic int plurals, explicit plural markers, and aliases', () {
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
    final output = generator.generate(
      zh,
      en,
      aliases: const {'common.legacySave': 'common.save'},
    );
    expect(
      output.id,
      contains('commonItems("common.items", names: ["total"], pluralSlot: 0)'),
    );
    expect(
      output.id,
      contains(
        'commonSummary("common.summary", names: ["all","done"], pluralSlot: 1)',
      ),
    );
    expect(
      output.lookups,
      contains('"common.legacySave": FoxyTextId.commonSave'),
    );
    expect(
      output.msg,
      contains(
        'static const commonSave = FoxyMessage.of(FoxyTextId.commonSave);',
      ),
    );

    // Multiple explicit plural markers or colliding aliases are rejected.
    expect(
      () => generator.generate(
        {'common.yaml': 'bad: "{a:int,plural} {b:int,plural}"'},
        {'common.yaml': 'bad: "{a} {b}"'},
      ),
      throwsFormatException,
    );
    expect(
      () => generator.generate(
        zh,
        en,
        aliases: const {'common.save': 'common.items'},
      ),
      throwsFormatException,
    );
    expect(
      () => generator.generate(
        zh,
        en,
        aliases: const {'common.old': 'common.missing'},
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
  });

  test('ambiguous sources, invalid paths and invalid generation inputs are rejected', () {
    expect(
      () => FoxyTexts.community('en', {
        'common.yaml': 'fields:\n  name: X',
        'common/fields.yaml': 'name: Y',
      }),
      throwsFormatException,
    );
    expect(
      () => FoxyTexts.community('en', {'../outside.yaml': 'text: bad'}),
      throwsFormatException,
    );
    final files = {
      'game/item.yaml': 'quality:\n  "0": Poor\n  "4": Epic',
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
    expect(FoxyTexts.source.length, FoxyTexts.chinese.total);
    expect(FoxyTexts.template.length, FoxyTexts.english.total);
    expect(FoxyTexts.chinese.translated, FoxyTexts.chinese.total);
    expect(FoxyTexts.english.translated, FoxyTexts.english.total);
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
  });
}
