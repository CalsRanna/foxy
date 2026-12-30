import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

void main() {
  test('item quality IDs and order belong to the game definitions', () {
    const options = ItemEnums.itemQualityOptions;
    final ids = FoxyMessageId.values.where(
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
      expect(id.pluralSlot, isNull);
    }
    expect(FoxyTexts.english.resolve(options[4]!), 'Epic');
    expect(FoxyTexts.chinese.resolve(options[4]!), '史诗');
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

  test('disambiguated game enums use context-accurate English terms', () {
    final t = FoxyTexts.english;
    String flagLabel(List<FlagItem> flags, int value) =>
        t.resolve(flags.firstWhere((item) => item.value == value).label);

    // Quest vs NPC Quest giver
    expect(t.resolve(DisableConstants.sourceTypes[1]!), 'Quest');
    expect(t.resolve(DungeonAccessConstants.requirementTypes[1]!), 'Quest');
    expect(t.resolve(ItemEnums.itemClassOptions[12]!), 'Quest');
    expect(t.resolve(ItemConstants.itemSubclasses[12][0]), 'Quest');
    expect(flagLabel(CreatureFlags.npcFlagOptions, 0x00000002), 'Quest giver');

    // Dead state vs achievement Deaths counter
    expect(
      flagLabel(ConditionValueConfig.conditionUnitStateFlags, 0x00000001),
      'Dead',
    );
    final standStateOptions =
        (ConditionValueConfig.forType(42, value1: 0).value2
                as IntegerEnumFieldSpec<ConditionValueReference>)
            .options;
    expect(t.resolve(standStateOptions[7]!), 'Dead');
    expect(flagLabel(CreatureFlags.dynamicFlagOptions, 0x00000020), 'Dead');

    // Mount item/mechanic vs Mounted status/aura
    expect(t.resolve(ItemConstants.itemSubclasses[15][5]), 'Mount');
    expect(flagLabel(CreatureFlags.unitFlagOptions, 0x08000000), 'Mounted');
    expect(t.resolve(SpellEnums.spellAuraTypeOptions[78]!), 'Mounted');

    // Action/effect verbs vs progressive unit states
    expect(t.resolve(SpellEnums.spellEffectOptions[21]!), 'Evade');
    expect(t.resolve(SpellEnums.spellEffectOptions[29]!), 'Jump');
    expect(t.resolve(SpellEnums.spellEffectOptions[56]!), 'Summon pet');
    expect(t.resolve(SpellEnums.spellEffectOptions[96]!), 'Charge');
    expect(flagLabel(SpellFlags.spellProcHitMaskOptions, 0x00000080), 'Evade');
    expect(
      flagLabel(SpellFlags.spellCustomAttributeOptions, 0x00000200),
      'Charge',
    );

    // Mechanic nouns vs past-participle unit flags
    for (final (bit, expected) in [
      (0x0000000008, 'Disarm'),
      (0x0000000020, 'Fear'),
      (0x0000000080, 'Root'),
      (0x0000000200, 'Silence'),
      (0x0000001000, 'Stun'),
      (0x0000200000, 'Mount'),
    ]) {
      expect(flagLabel(CreatureFlags.mechanicImmuneMaskOptions, bit), expected);
    }
    for (final (id, expected) in [
      (3, 'Disarm'),
      (5, 'Fear'),
      (7, 'Root'),
      (9, 'Silence'),
      (12, 'Stun'),
      (21, 'Mount'),
    ]) {
      expect(t.resolve(SpellEnums.spellMechanicOptions[id]!), expected);
    }
  });

  test(
    'English dynamic field labels resolve without falling back to Chinese',
    () {
      final t = FoxyTexts.english;
      final labels = <FoxyMessage>{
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
      expect(labels.where((label) => han.hasMatch(t.resolve(label))), isEmpty);
    },
  );
}
