import 'package:foxy_game/asset.dart';
import 'package:foxy_game/definition.dart';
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
    final String label = en.modules.itemTemplate.fields.name;
    final FoxyMessage pending = msg.modules.itemTemplate.fields.name;
    expect(label, 'Name');
    expect(en.resolve(pending), label);
    expect(zh.resolve(pending), '名称');
    expect(en.common.results(1), '1 result');
    expect(en.resolve(msg.common.results(2)), '2 results');
    expect(
      en.game.item.quality.keys,
      orderedEquals(ItemEnums.itemQualityOptions.keys),
    );
    expect(zh.game.item.quality, ItemEnums.itemQualityOptions);
    expect(en.game.item.quality[4], 'Epic');
  });

  test(
    'English terminology follows game IDs and distinguishes numbered fields',
    () {
      final t = FoxyTexts.english;
      expect(t.definition(ItemEnums.itemInventoryTypeOptions[5]!), 'Chest');
      expect(t.definition(ItemEnums.itemInventoryTypeOptions[12]!), 'Trinket');
      expect(
        t.definition(GlyphPropertyConstants.glyphPropertySlotTypeOptions[0]!),
        'Major glyph',
      );
      expect(t.definition(SpellEnums.spellEffectOptions[6]!), 'Apply aura');
      expect(t.definition(SpellEnums.spellPowerTypeOptions[5]!), 'Runes');
      expect(
        t.definition(SpellEnums.spellAuraTypeOptions[77]!),
        'Mechanic immunity',
      );
      expect(
        t.definition(SmartScriptConstants.actionTypes[28]!),
        'Remove auras from spell (REMOVEAURASFROMSPELL)',
      );
      expect(t.modules.dbcFaction.fields.value0, 'Base rep. 0');
      expect(t.modules.dbcFaction.fields.value02, 'Rep. flags 0');
    },
  );

  test(
    'English filters describe the searchable value and keep column names',
    () {
      final texts = FoxyTexts.english;
      expect(
        texts.metadata(FoxyDefaults.filtersGemPropertyEnchantId),
        'Enchantment name (Enchant_ID)',
      );
      expect(
        texts.metadata(FoxyDefaults.filtersGlyphPropertySpellid),
        'Spell name (SpellID)',
      );
      expect(
        texts.metadata(FoxyDefaults.filtersTalentSpellrank08),
        'Spell ID or name (SpellRank0..8)',
      );
      expect(
        texts.metadata(FoxyDefaults.filtersDbcFactionTemplateNameLangZhCN),
        'Faction name (Name_lang_zhCN)',
      );
      expect(
        texts.metadata(FoxyDefaults.filtersSmartScriptEntryorguid),
        'Entry or GUID (entryorguid)',
      );
      expect(
        texts.metadata(FoxyDefaults.metadataCreatureQuestEnderQuest),
        'Quest',
      );
      expect(texts.modules.condition.objective0, 'Target 0');
      expect(texts.tabs.fetchingNpc, 'Quest givers');
      expect(texts.tabs.deliveryNpc, 'Quest turn-ins');
    },
  );

  test('English dynamic field labels fit without falling back to Chinese', () {
    final t = FoxyTexts.english;
    final labels = <String>{
      for (final type in [...TrainerConstants.trainerTypeOptions.keys, -1])
        TrainerConstants.requirementLabel(type),
      for (final schema in GameObjectConstants.gameObjectDataSchemas.values)
        for (final field in schema.fields.values) field.label,
      for (final map in [
        SpellEnums.effectMiscFields,
        SpellEnums.effectMiscBFields,
        SpellEnums.auraMiscFields,
        SpellEnums.auraMiscBFields,
      ])
        for (final field in map.values) field.label,
    };
    for (final context in ConditionValueConfig.parameterContexts(
      forValue2: true,
    )) {
      final config = ConditionValueConfig.forType(
        context.type,
        value1: context.value1 ?? 0,
      );
      labels.addAll([
        config.value1.label,
        config.value2.label,
        config.value3.label,
      ]);
    }
    for (final group in [
      for (final type in SmartScriptConstants.actionTypes.keys)
        for (final param2 in [0, 1])
          SmartScriptConstants.actionParameterConfig(type, param2: param2),
      for (final type in SmartScriptConstants.eventTypes.keys)
        SmartScriptConstants.eventParameterConfig(type),
      for (final type in SmartScriptConstants.targetTypes.keys)
        SmartScriptConstants.targetParameterConfig(type),
    ]) {
      for (var i = 1; i <= 6; i++) {
        labels.add(group.field(i).label);
      }
    }
    final han = RegExp(r'[一-鿿]');
    expect(
      labels.where((label) => han.hasMatch(t.fieldDefinition(label))),
      isEmpty,
    );
  });

  test('worker messages keep arguments opaque across locale changes', () {
    final event = AssetMessages.noLocaleArchives(
      clientDir: '/games/{folders}',
      folders: 'zhCN',
    );
    final message = FoxyTexts.assetMessage(event);
    expect(FoxyTexts.chinese.resolve(message), event.fallback);
    expect(FoxyTexts.english.resolve(message), contains('/games/{folders}'));
    final pack = FoxyTexts.community('de', {
      'assets.yaml': 'noLocaleArchives: "{folders} in {clientDir}"',
    });
    expect(pack.resolve(message), 'zhCN in /games/{folders}');
    expect(
      pack.resolve(FoxyTexts.assetMessage(AssetMessages.extracting())),
      AssetMessages.extracting().fallback,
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
      expect(t.common.results(2), '共 2 条');
    },
  );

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
    final options =
        'quality:\n${ItemEnums.itemQualityOptions.keys.map((i) => '  "$i": test').join('\n')}';
    final files = {
      'game/item.yaml': options,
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
