import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

void main() {
  test('item quality IDs and order belong to the game definitions', () {
    const options = ItemEnums.itemQualityOptions;
    final ids = FoxyTextId.values.where(
      (id) => id.path.startsWith('game.item.quality.'),
    );
    expect(
      ids.map((id) => id.path),
      unorderedEquals([
        for (final value in options.keys) 'game.item.quality.$value',
      ]),
    );
    for (final entry in options.entries) {
      final id = entry.value.id!;
      expect(id.path, 'game.item.quality.${entry.key}');
      expect(id.ref, isNull);
      expect(id.names, isEmpty);
    }
    expect(FoxyTexts.english.resolve(options[4]!), 'Epic');
    expect(FoxyTexts.chinese.resolve(options[4]!), '史诗');
    final edition = LanguageEdition.community('en', {
      'game/item.yaml': 'quality:\n  "99": Fake\n  "4": Purple',
    });
    expect(edition.report.invalid, ['game.item.quality.99']);
    expect(edition.report.issues.single.kind, PackIssueKind.unknownKey);
    expect(edition.texts.resolve(options[4]!), 'Purple');
    expect(options.keys, orderedEquals([0, 1, 2, 3, 4, 5, 6, 7]));
  });

  test(
    'English terminology follows game IDs and distinguishes numbered fields',
    () {
      final t = FoxyTexts.english;
      expect(t.resolve(ItemEnums.itemInventoryTypeOptions[5]!), 'Chest');
      expect(t.resolve(ItemEnums.itemInventoryTypeOptions[12]!), 'Trinket');
      expect(
        t.resolve(GlyphPropertyConstants.glyphPropertySlotTypeOptions[0]!),
        'Major glyph',
      );
      expect(t.resolve(SpellEnums.spellEffectOptions[6]!), 'Apply aura');
      expect(t.resolve(SpellEnums.spellPowerTypeOptions[5]!), 'Runes');
      expect(
        t.resolve(SpellEnums.spellAuraTypeOptions[77]!),
        'Mechanic immunity',
      );
      expect(
        t.resolve(SmartScriptConstants.actionTypes[28]!),
        'Remove auras from spell (REMOVEAURASFROMSPELL)',
      );
      expect(t.modules.dbcFaction.fields.value0, 'Base rep. 0');
      expect(t.modules.dbcFaction.fields.value02, 'Rep. flags 0');
    },
  );

  test('English dynamic field labels fit without falling back to Chinese', () {
    final t = FoxyTexts.english;
    final labels = <FoxyFieldLabel>{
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
      labels.where((label) => han.hasMatch(t.resolveField(label))),
      isEmpty,
    );
  });
}
