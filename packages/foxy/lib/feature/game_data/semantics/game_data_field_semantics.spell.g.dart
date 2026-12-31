// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_data_field_semantics.dart';

const _spellSemantics = <String, Map<String, ColumnSemantics>>{
  'foxy.dbc_skill_line': {
    'CategoryID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSkillLineCategoryId),
      reference: ColumnReference(
        table: 'foxy.dbc_skill_line_category',
        column: 'ID',
      ),
    ),
    'SkillCostsID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSkillLineSkillCostsId),
      reference: ColumnReference(
        table: 'foxy.dbc_skill_costs_data',
        column: 'ID',
      ),
    ),
    'SpellIconID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSkillLineSpellIconId),
      reference: ColumnReference(table: 'foxy.dbc_spell_icon', column: 'ID'),
    ),
  },
  'foxy.dbc_skill_line_ability': {
    'AcquireMethod': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSkillLineAbilityAcquireMethod,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameSkillLineOptionsSkillAcquireMethodOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameSkillLineOptionsSkillAcquireMethodOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSkillLineOptionsSkillAcquireMethodOptionsValue2,
        ),
      },
    ),
    'ClassMask': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSkillLineAbilityClassMask,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesWarrior),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesPaladin),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesHunter),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesRogue),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesPriest),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesDeathKnight),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesShaman),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesMage),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesWarlock),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesDruid),
        ),
      ],
    ),
    'ExcludeClass': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSkillLineAbilityExcludeClass,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesWarrior),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesPaladin),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesHunter),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesRogue),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesPriest),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesDeathKnight),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesShaman),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesMage),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesWarlock),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesDruid),
        ),
      ],
    ),
    'ExcludeRace': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSkillLineAbilityExcludeRace,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesHuman),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesOrc),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesDwarf),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesNightElf),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesUndead),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesTauren),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesGnome),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesTroll),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesBloodElf),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesDraenei),
        ),
      ],
    ),
    'RaceMask': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSkillLineAbilityRaceMask,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesHuman),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesOrc),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesDwarf),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesNightElf),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesUndead),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesTauren),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesGnome),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesTroll),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesBloodElf),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesDraenei),
        ),
      ],
    ),
    'SkillLine': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuSkillLineTitle),
      reference: ColumnReference(table: 'foxy.dbc_skill_line', column: 'ID'),
    ),
    'Spell': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuSpellTitle),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'SupercededBySpell': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSkillLineAbilitySupercededBySpell,
      ),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
  },
  'foxy.dbc_skill_race_class_info': {
    'ClassMask': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSkillLineAbilityClassMask,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesWarrior),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesPaladin),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesHunter),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesRogue),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesPriest),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesDeathKnight),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesShaman),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesMage),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesWarlock),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesDruid),
        ),
      ],
    ),
    'RaceMask': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSkillLineAbilityRaceMask,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesHuman),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesOrc),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesDwarf),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesNightElf),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesUndead),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesTauren),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesGnome),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesTroll),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesBloodElf),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesDraenei),
        ),
      ],
    ),
    'SkillCostIndex': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSkillRaceClassInfoSkillCostIndex,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_skill_costs_data',
        column: 'ID',
      ),
    ),
    'SkillID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuSkillLineTitle),
      reference: ColumnReference(table: 'foxy.dbc_skill_line', column: 'ID'),
    ),
    'SkillTierID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSkillRaceClassInfoSkillTierId,
      ),
      reference: ColumnReference(table: 'foxy.dbc_skill_tiers', column: 'ID'),
    ),
  },
  'foxy.dbc_spell': {
    'ActiveIconID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellActiveIconID),
      reference: ColumnReference(table: 'foxy.dbc_spell_icon', column: 'ID'),
    ),
    'Attributes': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellAttributes),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr0OptionsValue2147483648,
          ),
        ),
      ],
    ),
    'AttributesEx': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellAttributesEx),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellEffectOptionsValue71,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellEffectOptionsValue72,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(FoxyMessageId.gameSpellFlagsFishing),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr1OptionsValue2147483648,
          ),
        ),
      ],
    ),
    'AttributesExB': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellAttributesExB),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAuraTypeOptionsValue62,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr2OptionsValue2147483648,
          ),
        ),
      ],
    ),
    'AttributesExC': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellAttributesExC),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr3OptionsValue2147483648,
          ),
        ),
      ],
    ),
    'AttributesExD': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellAttributesExD),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsNotInTheBookOfMagic,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr4OptionsValue2147483648,
          ),
        ),
      ],
    ),
    'AttributesExE': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellAttributesExE),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr5OptionsValue2147483648,
          ),
        ),
      ],
    ),
    'AttributesExF': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellAttributesExF),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellModOpOptionsValue9,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr6OptionsValue2147483648,
          ),
        ),
      ],
    ),
    'AttributesExG': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellAttributesExG),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAttr7OptionsValue2147483648,
          ),
        ),
      ],
    ),
    'AuraInterruptFlags': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellAuraInterruptFlags),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAuraInterruptFlagsOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellAuraInterruptFlagsOptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellAuraInterruptFlagsOptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellAuraInterruptFlagsOptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellAuraInterruptFlagsOptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellAuraInterruptFlagsOptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellAuraInterruptFlagsOptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellAuraInterruptFlagsOptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellAuraInterruptFlagsOptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellAuraInterruptFlagsOptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellAuraInterruptFlagsOptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellAuraInterruptFlagsOptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellAuraInterruptFlagsOptionsValue21474836,
          ),
        ),
      ],
    ),
    'BaseLevel': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellBaseLevel),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellBaseLevelDescription,
      ),
    ),
    'CasterAuraSpell': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellCasterAuraSpell),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'CasterAuraState': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellCasterAuraState),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsShapeshiftFormOptionsValue18,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue13,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue5,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue8,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue10,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue14,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue16,
        ),
        17: FoxyMessage.of(FoxyMessageId.gameSpellEnumsInfuriating),
        18: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue18,
        ),
        19: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue19,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue23,
        ),
      },
    ),
    'CastingTimeIndex': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellCastingTimeIndex),
      reference: ColumnReference(
        table: 'foxy.dbc_spell_cast_times',
        column: 'ID',
      ),
    ),
    'CategoryRecoveryTime': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellCategoryRecoveryTime,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataSpellSpellCategoryRecoveryTimeSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellCategoryRecoveryTimeDescription,
      ),
    ),
    'ChannelInterruptFlags': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellChannelInterruptFlags,
      ),
      flags: [
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellChannelInterruptFlagsOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(FoxyMessageId.gameSpellFlagsDelay),
        ),
      ],
    ),
    'CumulativeAura': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellCumulativeAura),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellCumulativeAuraDescription,
      ),
    ),
    'DefenseType': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellDefenseType),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(FoxyMessageId.gameSpellEnumsMagic),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellDmgClassOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellDmgClassOptionsValue3,
        ),
      },
    ),
    'DispelType': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellDispelType),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(FoxyMessageId.gameSpellEnumsMagic),
        2: FoxyMessage.of(FoxyMessageId.gameSpellEnumsCurse),
        3: FoxyMessage.of(FoxyMessageId.gameSpellEnumsDiseases),
        4: FoxyMessage.of(FoxyMessageId.gameSpellEnumsPoison),
        5: FoxyMessage.of(FoxyMessageId.gameSpellEnumsDive),
        6: FoxyMessage.of(FoxyMessageId.gameSpellEnumsInvisible),
        7: FoxyMessage.of(FoxyMessageId.gameSpellEnumsAll),
        8: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpecialNpc),
        9: FoxyMessage.of(FoxyMessageId.gameSpellEnumsInfuriating),
        10: FoxyMessage.of(FoxyMessageId.gameSpellEnumsZgCoins),
      },
    ),
    'DurationIndex': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellDurationIndex),
      reference: ColumnReference(
        table: 'foxy.dbc_spell_duration',
        column: 'ID',
      ),
    ),
    'Effect0': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffect0),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue1),
        2: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue3),
        4: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue4),
        5: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue5),
        6: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue6),
        7: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue7),
        8: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue8),
        9: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue9),
        10: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue14,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue16,
        ),
        17: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue17,
        ),
        18: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue18,
        ),
        19: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue19,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue21,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue23,
        ),
        24: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue24,
        ),
        25: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue25,
        ),
        26: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue26,
        ),
        27: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue27,
        ),
        28: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue28,
        ),
        29: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue29,
        ),
        30: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue30,
        ),
        31: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue31,
        ),
        32: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue32,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue33,
        ),
        34: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue34,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue35,
        ),
        36: FoxyMessage.of(FoxyMessageId.gameSpellEnumsLearnSpellTriggerValue6),
        37: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue38,
        ),
        39: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue39,
        ),
        40: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue41,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue42,
        ),
        43: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue43,
        ),
        44: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue44,
        ),
        45: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue45,
        ),
        46: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue46,
        ),
        47: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue47,
        ),
        48: FoxyMessage.of(FoxyMessageId.gameSpellEnumsDive),
        49: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue49,
        ),
        50: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue50,
        ),
        51: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue51,
        ),
        52: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue52,
        ),
        53: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue53,
        ),
        54: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue54,
        ),
        55: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue55,
        ),
        56: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue56,
        ),
        57: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue57,
        ),
        58: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue58,
        ),
        59: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue59,
        ),
        60: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue60,
        ),
        61: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue61,
        ),
        62: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue62,
        ),
        63: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellModOpOptionsValue2),
        64: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue64,
        ),
        65: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue65,
        ),
        66: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue66,
        ),
        67: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue67,
        ),
        68: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue68,
        ),
        69: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue69,
        ),
        70: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue70,
        ),
        71: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue71,
        ),
        72: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue72,
        ),
        73: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue73,
        ),
        74: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue74,
        ),
        75: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue75,
        ),
        76: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue76,
        ),
        77: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue77,
        ),
        78: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue78,
        ),
        79: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue79,
        ),
        80: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue80,
        ),
        81: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue81,
        ),
        82: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue82,
        ),
        83: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue83,
        ),
        84: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue84,
        ),
        85: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue85,
        ),
        86: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue86,
        ),
        87: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue87,
        ),
        88: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue88,
        ),
        89: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue89,
        ),
        90: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue90,
        ),
        91: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue91,
        ),
        92: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue92,
        ),
        93: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue93,
        ),
        94: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue94,
        ),
        95: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue95,
        ),
        96: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue96,
        ),
        97: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue97,
        ),
        98: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue98,
        ),
        99: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue99,
        ),
        100: FoxyMessage.of(FoxyMessageId.gameSpellEnumsDrunk),
        101: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue101,
        ),
        102: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue102,
        ),
        103: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue103,
        ),
        104: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue104,
        ),
        105: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue105,
        ),
        106: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue106,
        ),
        107: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue107,
        ),
        108: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue108,
        ),
        109: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue109,
        ),
        110: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue110,
        ),
        111: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue111,
        ),
        112: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue112,
        ),
        113: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue113,
        ),
        114: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue114,
        ),
        115: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue115,
        ),
        116: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue116,
        ),
        117: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue117,
        ),
        118: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue118,
        ),
        119: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue119,
        ),
        120: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue120,
        ),
        121: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue121,
        ),
        122: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue122,
        ),
        123: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue123,
        ),
        124: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue124,
        ),
        125: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue125,
        ),
        126: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue126,
        ),
        127: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue127,
        ),
        128: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue128,
        ),
        129: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue129,
        ),
        130: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue130,
        ),
        131: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue131,
        ),
        132: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue132,
        ),
        133: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue133,
        ),
        134: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue134,
        ),
        135: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue135,
        ),
        136: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue136,
        ),
        137: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue137,
        ),
        138: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue138,
        ),
        139: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue139,
        ),
        140: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue140,
        ),
        141: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue141,
        ),
        142: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue142,
        ),
        143: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue143,
        ),
        144: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue144,
        ),
        145: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue145,
        ),
        146: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue146,
        ),
        147: FoxyMessage.of(FoxyMessageId.gameSpellEnumsMissionFailed),
        148: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue148,
        ),
        149: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue149,
        ),
        150: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue150,
        ),
        151: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue151,
        ),
        152: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue152,
        ),
        153: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue153,
        ),
        154: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue154,
        ),
        155: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue155,
        ),
        156: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue156,
        ),
        157: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue157,
        ),
        158: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue158,
        ),
        159: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue159,
        ),
        160: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue160,
        ),
        161: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue161,
        ),
        162: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue162,
        ),
        163: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue163,
        ),
        164: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue164,
        ),
      },
    ),
    'Effect1': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffect1),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue1),
        2: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue3),
        4: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue4),
        5: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue5),
        6: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue6),
        7: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue7),
        8: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue8),
        9: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue9),
        10: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue14,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue16,
        ),
        17: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue17,
        ),
        18: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue18,
        ),
        19: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue19,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue21,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue23,
        ),
        24: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue24,
        ),
        25: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue25,
        ),
        26: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue26,
        ),
        27: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue27,
        ),
        28: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue28,
        ),
        29: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue29,
        ),
        30: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue30,
        ),
        31: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue31,
        ),
        32: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue32,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue33,
        ),
        34: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue34,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue35,
        ),
        36: FoxyMessage.of(FoxyMessageId.gameSpellEnumsLearnSpellTriggerValue6),
        37: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue38,
        ),
        39: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue39,
        ),
        40: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue41,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue42,
        ),
        43: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue43,
        ),
        44: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue44,
        ),
        45: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue45,
        ),
        46: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue46,
        ),
        47: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue47,
        ),
        48: FoxyMessage.of(FoxyMessageId.gameSpellEnumsDive),
        49: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue49,
        ),
        50: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue50,
        ),
        51: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue51,
        ),
        52: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue52,
        ),
        53: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue53,
        ),
        54: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue54,
        ),
        55: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue55,
        ),
        56: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue56,
        ),
        57: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue57,
        ),
        58: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue58,
        ),
        59: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue59,
        ),
        60: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue60,
        ),
        61: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue61,
        ),
        62: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue62,
        ),
        63: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellModOpOptionsValue2),
        64: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue64,
        ),
        65: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue65,
        ),
        66: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue66,
        ),
        67: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue67,
        ),
        68: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue68,
        ),
        69: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue69,
        ),
        70: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue70,
        ),
        71: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue71,
        ),
        72: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue72,
        ),
        73: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue73,
        ),
        74: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue74,
        ),
        75: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue75,
        ),
        76: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue76,
        ),
        77: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue77,
        ),
        78: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue78,
        ),
        79: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue79,
        ),
        80: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue80,
        ),
        81: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue81,
        ),
        82: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue82,
        ),
        83: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue83,
        ),
        84: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue84,
        ),
        85: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue85,
        ),
        86: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue86,
        ),
        87: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue87,
        ),
        88: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue88,
        ),
        89: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue89,
        ),
        90: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue90,
        ),
        91: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue91,
        ),
        92: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue92,
        ),
        93: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue93,
        ),
        94: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue94,
        ),
        95: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue95,
        ),
        96: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue96,
        ),
        97: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue97,
        ),
        98: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue98,
        ),
        99: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue99,
        ),
        100: FoxyMessage.of(FoxyMessageId.gameSpellEnumsDrunk),
        101: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue101,
        ),
        102: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue102,
        ),
        103: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue103,
        ),
        104: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue104,
        ),
        105: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue105,
        ),
        106: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue106,
        ),
        107: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue107,
        ),
        108: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue108,
        ),
        109: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue109,
        ),
        110: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue110,
        ),
        111: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue111,
        ),
        112: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue112,
        ),
        113: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue113,
        ),
        114: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue114,
        ),
        115: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue115,
        ),
        116: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue116,
        ),
        117: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue117,
        ),
        118: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue118,
        ),
        119: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue119,
        ),
        120: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue120,
        ),
        121: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue121,
        ),
        122: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue122,
        ),
        123: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue123,
        ),
        124: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue124,
        ),
        125: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue125,
        ),
        126: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue126,
        ),
        127: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue127,
        ),
        128: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue128,
        ),
        129: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue129,
        ),
        130: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue130,
        ),
        131: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue131,
        ),
        132: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue132,
        ),
        133: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue133,
        ),
        134: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue134,
        ),
        135: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue135,
        ),
        136: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue136,
        ),
        137: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue137,
        ),
        138: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue138,
        ),
        139: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue139,
        ),
        140: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue140,
        ),
        141: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue141,
        ),
        142: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue142,
        ),
        143: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue143,
        ),
        144: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue144,
        ),
        145: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue145,
        ),
        146: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue146,
        ),
        147: FoxyMessage.of(FoxyMessageId.gameSpellEnumsMissionFailed),
        148: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue148,
        ),
        149: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue149,
        ),
        150: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue150,
        ),
        151: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue151,
        ),
        152: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue152,
        ),
        153: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue153,
        ),
        154: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue154,
        ),
        155: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue155,
        ),
        156: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue156,
        ),
        157: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue157,
        ),
        158: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue158,
        ),
        159: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue159,
        ),
        160: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue160,
        ),
        161: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue161,
        ),
        162: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue162,
        ),
        163: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue163,
        ),
        164: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue164,
        ),
      },
    ),
    'Effect2': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffect2),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue1),
        2: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue2),
        3: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue3),
        4: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue4),
        5: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue5),
        6: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue6),
        7: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue7),
        8: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue8),
        9: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue9),
        10: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue14,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue16,
        ),
        17: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue17,
        ),
        18: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue18,
        ),
        19: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue19,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue21,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue23,
        ),
        24: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue24,
        ),
        25: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue25,
        ),
        26: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue26,
        ),
        27: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue27,
        ),
        28: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue28,
        ),
        29: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue29,
        ),
        30: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue30,
        ),
        31: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue31,
        ),
        32: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue32,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue33,
        ),
        34: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue34,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue35,
        ),
        36: FoxyMessage.of(FoxyMessageId.gameSpellEnumsLearnSpellTriggerValue6),
        37: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue38,
        ),
        39: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue39,
        ),
        40: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue41,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue42,
        ),
        43: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue43,
        ),
        44: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue44,
        ),
        45: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue45,
        ),
        46: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue46,
        ),
        47: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue47,
        ),
        48: FoxyMessage.of(FoxyMessageId.gameSpellEnumsDive),
        49: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue49,
        ),
        50: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue50,
        ),
        51: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue51,
        ),
        52: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue52,
        ),
        53: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue53,
        ),
        54: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue54,
        ),
        55: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue55,
        ),
        56: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue56,
        ),
        57: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue57,
        ),
        58: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue58,
        ),
        59: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue59,
        ),
        60: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue60,
        ),
        61: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue61,
        ),
        62: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue62,
        ),
        63: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSpellModOpOptionsValue2),
        64: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue64,
        ),
        65: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue65,
        ),
        66: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue66,
        ),
        67: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue67,
        ),
        68: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue68,
        ),
        69: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue69,
        ),
        70: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue70,
        ),
        71: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue71,
        ),
        72: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue72,
        ),
        73: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue73,
        ),
        74: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue74,
        ),
        75: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue75,
        ),
        76: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue76,
        ),
        77: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue77,
        ),
        78: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue78,
        ),
        79: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue79,
        ),
        80: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue80,
        ),
        81: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue81,
        ),
        82: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue82,
        ),
        83: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue83,
        ),
        84: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue84,
        ),
        85: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue85,
        ),
        86: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue86,
        ),
        87: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue87,
        ),
        88: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue88,
        ),
        89: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue89,
        ),
        90: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue90,
        ),
        91: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue91,
        ),
        92: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue92,
        ),
        93: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue93,
        ),
        94: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue94,
        ),
        95: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue95,
        ),
        96: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue96,
        ),
        97: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue97,
        ),
        98: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue98,
        ),
        99: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue99,
        ),
        100: FoxyMessage.of(FoxyMessageId.gameSpellEnumsDrunk),
        101: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue101,
        ),
        102: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue102,
        ),
        103: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue103,
        ),
        104: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue104,
        ),
        105: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue105,
        ),
        106: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue106,
        ),
        107: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue107,
        ),
        108: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue108,
        ),
        109: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue109,
        ),
        110: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue110,
        ),
        111: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue111,
        ),
        112: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue112,
        ),
        113: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue113,
        ),
        114: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue114,
        ),
        115: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue115,
        ),
        116: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue116,
        ),
        117: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue117,
        ),
        118: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue118,
        ),
        119: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue119,
        ),
        120: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue120,
        ),
        121: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue121,
        ),
        122: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue122,
        ),
        123: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue123,
        ),
        124: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue124,
        ),
        125: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue125,
        ),
        126: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue126,
        ),
        127: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue127,
        ),
        128: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue128,
        ),
        129: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue129,
        ),
        130: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue130,
        ),
        131: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue131,
        ),
        132: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue132,
        ),
        133: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue133,
        ),
        134: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue134,
        ),
        135: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue135,
        ),
        136: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue136,
        ),
        137: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue137,
        ),
        138: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue138,
        ),
        139: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue139,
        ),
        140: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue140,
        ),
        141: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue141,
        ),
        142: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue142,
        ),
        143: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue143,
        ),
        144: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue144,
        ),
        145: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue145,
        ),
        146: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue146,
        ),
        147: FoxyMessage.of(FoxyMessageId.gameSpellEnumsMissionFailed),
        148: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue148,
        ),
        149: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue149,
        ),
        150: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue150,
        ),
        151: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue151,
        ),
        152: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue152,
        ),
        153: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue153,
        ),
        154: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue154,
        ),
        155: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue155,
        ),
        156: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue156,
        ),
        157: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue157,
        ),
        158: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue158,
        ),
        159: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue159,
        ),
        160: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue160,
        ),
        161: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue161,
        ),
        162: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue162,
        ),
        163: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue163,
        ),
        164: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue164,
        ),
      },
    ),
    'EffectAura0': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectAura0),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue82,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue14,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue15,
        ),
        16: FoxyMessage.of(FoxyMessageId.gameSpellEnumsDive),
        17: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue17,
        ),
        18: FoxyMessage.of(FoxyMessageId.gameSpellEnumsInvisible),
        19: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue19,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue21,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue23,
        ),
        24: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue24,
        ),
        25: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellPreventionTypeOptionsValue2,
        ),
        26: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue26,
        ),
        27: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue27,
        ),
        28: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue28,
        ),
        29: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue29,
        ),
        30: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue30,
        ),
        31: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue31,
        ),
        32: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue32,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue33,
        ),
        34: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue34,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue36,
        ),
        37: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue38,
        ),
        39: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue39,
        ),
        40: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue41,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue64,
        ),
        43: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue43,
        ),
        44: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue44,
        ),
        45: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue45,
        ),
        46: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue46,
        ),
        47: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue47,
        ),
        48: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue48,
        ),
        49: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue49,
        ),
        50: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue50,
        ),
        51: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue51,
        ),
        52: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue52,
        ),
        53: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue53,
        ),
        54: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue54,
        ),
        55: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue55,
        ),
        56: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue56,
        ),
        57: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue57,
        ),
        58: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue58,
        ),
        59: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue59,
        ),
        60: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue60,
        ),
        61: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue61,
        ),
        62: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue62,
        ),
        63: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue63,
        ),
        64: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue64,
        ),
        65: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue65,
        ),
        66: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue66,
        ),
        67: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue67,
        ),
        68: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue68,
        ),
        69: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue69,
        ),
        70: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue19,
        ),
        71: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue71,
        ),
        72: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue72,
        ),
        73: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue73,
        ),
        74: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue74,
        ),
        75: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue75,
        ),
        76: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue72,
        ),
        77: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue77,
        ),
        78: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue78,
        ),
        79: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue79,
        ),
        80: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue80,
        ),
        81: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue81,
        ),
        82: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue82,
        ),
        83: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue83,
        ),
        84: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue84,
        ),
        85: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue85,
        ),
        86: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue86,
        ),
        87: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue87,
        ),
        88: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue88,
        ),
        89: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue89,
        ),
        90: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue90,
        ),
        91: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue91,
        ),
        92: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue92,
        ),
        93: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue93,
        ),
        94: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue94,
        ),
        95: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue95,
        ),
        96: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue96,
        ),
        97: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue97,
        ),
        98: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue98,
        ),
        99: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue99,
        ),
        100: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue100,
        ),
        101: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue101,
        ),
        102: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue102,
        ),
        103: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue103,
        ),
        104: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue104,
        ),
        105: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue105,
        ),
        106: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue106,
        ),
        107: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue107,
        ),
        108: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue108,
        ),
        109: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue109,
        ),
        110: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue110,
        ),
        111: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue111,
        ),
        112: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue112,
        ),
        113: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue113,
        ),
        114: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue114,
        ),
        115: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue115,
        ),
        116: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue116,
        ),
        117: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue117,
        ),
        118: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue118,
        ),
        119: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue119,
        ),
        120: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue120,
        ),
        121: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue121,
        ),
        122: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue122,
        ),
        123: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue123,
        ),
        124: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue124,
        ),
        125: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue125,
        ),
        126: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue126,
        ),
        127: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue127,
        ),
        128: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue128,
        ),
        129: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue129,
        ),
        130: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue130,
        ),
        131: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue131,
        ),
        132: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue132,
        ),
        133: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue133,
        ),
        134: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue134,
        ),
        135: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue135,
        ),
        136: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue136,
        ),
        137: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue137,
        ),
        138: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue138,
        ),
        139: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue139,
        ),
        140: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue140,
        ),
        141: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue141,
        ),
        142: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue142,
        ),
        143: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue143,
        ),
        144: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue144,
        ),
        145: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue145,
        ),
        146: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue146,
        ),
        147: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue147,
        ),
        148: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue148,
        ),
        149: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue149,
        ),
        150: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue150,
        ),
        151: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue151,
        ),
        152: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue152,
        ),
        153: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue153,
        ),
        154: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue154,
        ),
        155: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue155,
        ),
        156: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue156,
        ),
        157: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue157,
        ),
        158: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue158,
        ),
        159: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue159,
        ),
        160: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue160,
        ),
        161: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue161,
        ),
        162: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue62,
        ),
        163: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue163,
        ),
        164: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue164,
        ),
        165: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue165,
        ),
        166: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue166,
        ),
        167: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue167,
        ),
        168: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue168,
        ),
        169: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue169,
        ),
        170: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue170,
        ),
        171: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue171,
        ),
        172: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue172,
        ),
        173: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue173,
        ),
        174: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue174,
        ),
        175: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue175,
        ),
        176: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue176,
        ),
        177: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue177,
        ),
        178: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue178,
        ),
        179: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue179,
        ),
        180: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue180,
        ),
        181: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue181,
        ),
        182: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue182,
        ),
        183: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue183,
        ),
        184: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue184,
        ),
        185: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue185,
        ),
        186: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue186,
        ),
        187: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue187,
        ),
        188: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue188,
        ),
        189: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue189,
        ),
        190: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue190,
        ),
        191: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue191,
        ),
        192: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue192,
        ),
        193: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue193,
        ),
        194: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue194,
        ),
        195: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue195,
        ),
        196: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue196,
        ),
        197: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue197,
        ),
        198: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue198,
        ),
        199: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue199,
        ),
        200: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue200,
        ),
        201: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue201,
        ),
        202: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue202,
        ),
        203: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue203,
        ),
        204: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue204,
        ),
        205: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue205,
        ),
        206: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue206,
        ),
        207: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue207,
        ),
        208: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue208,
        ),
        209: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue209,
        ),
        210: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue210,
        ),
        211: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue211,
        ),
        212: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue212,
        ),
        213: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue213,
        ),
        214: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue214,
        ),
        215: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue215,
        ),
        216: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue216,
        ),
        217: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue217,
        ),
        218: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue140,
        ),
        219: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue219,
        ),
        220: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue220,
        ),
        221: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue221,
        ),
        222: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue222,
        ),
        223: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue223,
        ),
        224: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue224,
        ),
        225: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue225,
        ),
        226: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue226,
        ),
        227: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue227,
        ),
        228: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue17,
        ),
        229: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue229,
        ),
        230: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue230,
        ),
        231: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue142,
        ),
        232: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue232,
        ),
        233: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue233,
        ),
        234: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue234,
        ),
        235: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue235,
        ),
        236: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue236,
        ),
        237: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue237,
        ),
        238: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue238,
        ),
        239: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue239,
        ),
        240: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue240,
        ),
        241: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue241,
        ),
        242: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue242,
        ),
        243: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue243,
        ),
        244: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue244,
        ),
        245: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue245,
        ),
        246: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue246,
        ),
        247: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue247,
        ),
        248: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue248,
        ),
        249: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue249,
        ),
        250: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue250,
        ),
        251: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue251,
        ),
        252: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue252,
        ),
        253: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue253,
        ),
        254: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue254,
        ),
        255: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue255,
        ),
        256: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue256,
        ),
        257: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue257,
        ),
        258: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue258,
        ),
        259: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue259,
        ),
        260: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue260,
        ),
        261: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue261,
        ),
        262: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue262,
        ),
        263: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue263,
        ),
        264: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue264,
        ),
        265: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue265,
        ),
        266: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue266,
        ),
        267: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue267,
        ),
        268: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue268,
        ),
        269: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue269,
        ),
        270: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue270,
        ),
        271: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue271,
        ),
        272: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue272,
        ),
        273: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue273,
        ),
        274: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue274,
        ),
        275: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue275,
        ),
        276: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue276,
        ),
        277: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue277,
        ),
        278: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue278,
        ),
        279: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue279,
        ),
        280: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue280,
        ),
        281: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue281,
        ),
        282: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue282,
        ),
        283: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue283,
        ),
        284: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue284,
        ),
        285: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue285,
        ),
        286: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue286,
        ),
        287: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue287,
        ),
        288: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue288,
        ),
        289: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue289,
        ),
        290: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue290,
        ),
        291: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue291,
        ),
        292: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue292,
        ),
        293: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue293,
        ),
        294: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue294,
        ),
        295: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue295,
        ),
        296: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue296,
        ),
        297: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue297,
        ),
        298: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue298,
        ),
        299: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue299,
        ),
        300: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue81,
        ),
        301: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue301,
        ),
        302: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue302,
        ),
        303: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue303,
        ),
        304: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue304,
        ),
        305: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue305,
        ),
        306: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue306,
        ),
        307: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue307,
        ),
        308: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue308,
        ),
        309: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue309,
        ),
        310: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue310,
        ),
        311: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue311,
        ),
        312: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue312,
        ),
        313: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue313,
        ),
        314: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue314,
        ),
        315: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue315,
        ),
        316: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue316,
        ),
      },
    ),
    'EffectAura1': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectAura1),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue82,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue14,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue15,
        ),
        16: FoxyMessage.of(FoxyMessageId.gameSpellEnumsDive),
        17: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue17,
        ),
        18: FoxyMessage.of(FoxyMessageId.gameSpellEnumsInvisible),
        19: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue19,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue21,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue23,
        ),
        24: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue24,
        ),
        25: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellPreventionTypeOptionsValue2,
        ),
        26: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue26,
        ),
        27: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue27,
        ),
        28: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue28,
        ),
        29: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue29,
        ),
        30: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue30,
        ),
        31: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue31,
        ),
        32: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue32,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue33,
        ),
        34: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue34,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue36,
        ),
        37: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue38,
        ),
        39: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue39,
        ),
        40: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue41,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue64,
        ),
        43: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue43,
        ),
        44: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue44,
        ),
        45: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue45,
        ),
        46: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue46,
        ),
        47: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue47,
        ),
        48: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue48,
        ),
        49: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue49,
        ),
        50: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue50,
        ),
        51: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue51,
        ),
        52: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue52,
        ),
        53: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue53,
        ),
        54: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue54,
        ),
        55: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue55,
        ),
        56: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue56,
        ),
        57: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue57,
        ),
        58: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue58,
        ),
        59: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue59,
        ),
        60: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue60,
        ),
        61: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue61,
        ),
        62: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue62,
        ),
        63: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue63,
        ),
        64: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue64,
        ),
        65: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue65,
        ),
        66: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue66,
        ),
        67: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue67,
        ),
        68: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue68,
        ),
        69: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue69,
        ),
        70: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue19,
        ),
        71: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue71,
        ),
        72: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue72,
        ),
        73: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue73,
        ),
        74: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue74,
        ),
        75: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue75,
        ),
        76: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue72,
        ),
        77: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue77,
        ),
        78: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue78,
        ),
        79: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue79,
        ),
        80: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue80,
        ),
        81: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue81,
        ),
        82: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue82,
        ),
        83: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue83,
        ),
        84: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue84,
        ),
        85: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue85,
        ),
        86: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue86,
        ),
        87: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue87,
        ),
        88: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue88,
        ),
        89: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue89,
        ),
        90: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue90,
        ),
        91: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue91,
        ),
        92: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue92,
        ),
        93: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue93,
        ),
        94: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue94,
        ),
        95: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue95,
        ),
        96: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue96,
        ),
        97: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue97,
        ),
        98: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue98,
        ),
        99: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue99,
        ),
        100: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue100,
        ),
        101: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue101,
        ),
        102: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue102,
        ),
        103: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue103,
        ),
        104: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue104,
        ),
        105: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue105,
        ),
        106: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue106,
        ),
        107: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue107,
        ),
        108: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue108,
        ),
        109: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue109,
        ),
        110: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue110,
        ),
        111: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue111,
        ),
        112: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue112,
        ),
        113: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue113,
        ),
        114: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue114,
        ),
        115: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue115,
        ),
        116: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue116,
        ),
        117: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue117,
        ),
        118: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue118,
        ),
        119: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue119,
        ),
        120: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue120,
        ),
        121: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue121,
        ),
        122: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue122,
        ),
        123: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue123,
        ),
        124: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue124,
        ),
        125: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue125,
        ),
        126: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue126,
        ),
        127: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue127,
        ),
        128: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue128,
        ),
        129: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue129,
        ),
        130: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue130,
        ),
        131: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue131,
        ),
        132: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue132,
        ),
        133: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue133,
        ),
        134: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue134,
        ),
        135: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue135,
        ),
        136: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue136,
        ),
        137: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue137,
        ),
        138: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue138,
        ),
        139: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue139,
        ),
        140: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue140,
        ),
        141: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue141,
        ),
        142: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue142,
        ),
        143: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue143,
        ),
        144: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue144,
        ),
        145: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue145,
        ),
        146: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue146,
        ),
        147: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue147,
        ),
        148: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue148,
        ),
        149: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue149,
        ),
        150: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue150,
        ),
        151: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue151,
        ),
        152: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue152,
        ),
        153: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue153,
        ),
        154: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue154,
        ),
        155: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue155,
        ),
        156: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue156,
        ),
        157: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue157,
        ),
        158: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue158,
        ),
        159: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue159,
        ),
        160: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue160,
        ),
        161: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue161,
        ),
        162: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue62,
        ),
        163: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue163,
        ),
        164: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue164,
        ),
        165: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue165,
        ),
        166: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue166,
        ),
        167: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue167,
        ),
        168: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue168,
        ),
        169: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue169,
        ),
        170: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue170,
        ),
        171: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue171,
        ),
        172: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue172,
        ),
        173: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue173,
        ),
        174: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue174,
        ),
        175: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue175,
        ),
        176: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue176,
        ),
        177: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue177,
        ),
        178: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue178,
        ),
        179: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue179,
        ),
        180: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue180,
        ),
        181: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue181,
        ),
        182: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue182,
        ),
        183: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue183,
        ),
        184: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue184,
        ),
        185: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue185,
        ),
        186: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue186,
        ),
        187: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue187,
        ),
        188: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue188,
        ),
        189: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue189,
        ),
        190: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue190,
        ),
        191: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue191,
        ),
        192: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue192,
        ),
        193: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue193,
        ),
        194: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue194,
        ),
        195: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue195,
        ),
        196: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue196,
        ),
        197: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue197,
        ),
        198: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue198,
        ),
        199: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue199,
        ),
        200: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue200,
        ),
        201: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue201,
        ),
        202: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue202,
        ),
        203: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue203,
        ),
        204: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue204,
        ),
        205: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue205,
        ),
        206: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue206,
        ),
        207: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue207,
        ),
        208: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue208,
        ),
        209: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue209,
        ),
        210: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue210,
        ),
        211: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue211,
        ),
        212: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue212,
        ),
        213: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue213,
        ),
        214: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue214,
        ),
        215: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue215,
        ),
        216: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue216,
        ),
        217: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue217,
        ),
        218: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue140,
        ),
        219: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue219,
        ),
        220: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue220,
        ),
        221: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue221,
        ),
        222: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue222,
        ),
        223: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue223,
        ),
        224: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue224,
        ),
        225: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue225,
        ),
        226: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue226,
        ),
        227: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue227,
        ),
        228: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue17,
        ),
        229: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue229,
        ),
        230: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue230,
        ),
        231: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue142,
        ),
        232: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue232,
        ),
        233: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue233,
        ),
        234: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue234,
        ),
        235: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue235,
        ),
        236: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue236,
        ),
        237: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue237,
        ),
        238: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue238,
        ),
        239: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue239,
        ),
        240: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue240,
        ),
        241: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue241,
        ),
        242: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue242,
        ),
        243: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue243,
        ),
        244: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue244,
        ),
        245: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue245,
        ),
        246: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue246,
        ),
        247: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue247,
        ),
        248: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue248,
        ),
        249: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue249,
        ),
        250: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue250,
        ),
        251: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue251,
        ),
        252: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue252,
        ),
        253: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue253,
        ),
        254: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue254,
        ),
        255: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue255,
        ),
        256: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue256,
        ),
        257: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue257,
        ),
        258: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue258,
        ),
        259: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue259,
        ),
        260: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue260,
        ),
        261: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue261,
        ),
        262: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue262,
        ),
        263: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue263,
        ),
        264: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue264,
        ),
        265: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue265,
        ),
        266: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue266,
        ),
        267: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue267,
        ),
        268: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue268,
        ),
        269: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue269,
        ),
        270: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue270,
        ),
        271: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue271,
        ),
        272: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue272,
        ),
        273: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue273,
        ),
        274: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue274,
        ),
        275: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue275,
        ),
        276: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue276,
        ),
        277: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue277,
        ),
        278: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue278,
        ),
        279: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue279,
        ),
        280: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue280,
        ),
        281: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue281,
        ),
        282: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue282,
        ),
        283: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue283,
        ),
        284: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue284,
        ),
        285: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue285,
        ),
        286: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue286,
        ),
        287: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue287,
        ),
        288: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue288,
        ),
        289: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue289,
        ),
        290: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue290,
        ),
        291: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue291,
        ),
        292: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue292,
        ),
        293: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue293,
        ),
        294: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue294,
        ),
        295: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue295,
        ),
        296: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue296,
        ),
        297: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue297,
        ),
        298: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue298,
        ),
        299: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue299,
        ),
        300: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue81,
        ),
        301: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue301,
        ),
        302: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue302,
        ),
        303: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue303,
        ),
        304: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue304,
        ),
        305: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue305,
        ),
        306: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue306,
        ),
        307: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue307,
        ),
        308: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue308,
        ),
        309: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue309,
        ),
        310: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue310,
        ),
        311: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue311,
        ),
        312: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue312,
        ),
        313: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue313,
        ),
        314: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue314,
        ),
        315: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue315,
        ),
        316: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue316,
        ),
      },
    ),
    'EffectAura2': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectAura2),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue82,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue9,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue10,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue14,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue15,
        ),
        16: FoxyMessage.of(FoxyMessageId.gameSpellEnumsDive),
        17: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue17,
        ),
        18: FoxyMessage.of(FoxyMessageId.gameSpellEnumsInvisible),
        19: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue19,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue21,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue23,
        ),
        24: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue24,
        ),
        25: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellPreventionTypeOptionsValue2,
        ),
        26: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue26,
        ),
        27: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue27,
        ),
        28: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue28,
        ),
        29: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue29,
        ),
        30: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue30,
        ),
        31: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue31,
        ),
        32: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue32,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue33,
        ),
        34: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue34,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue36,
        ),
        37: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue38,
        ),
        39: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue39,
        ),
        40: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue41,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue64,
        ),
        43: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue43,
        ),
        44: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue44,
        ),
        45: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue45,
        ),
        46: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue46,
        ),
        47: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue47,
        ),
        48: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue48,
        ),
        49: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue49,
        ),
        50: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue50,
        ),
        51: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue51,
        ),
        52: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue52,
        ),
        53: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue53,
        ),
        54: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue54,
        ),
        55: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue55,
        ),
        56: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue56,
        ),
        57: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue57,
        ),
        58: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue58,
        ),
        59: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue59,
        ),
        60: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue60,
        ),
        61: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue61,
        ),
        62: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue62,
        ),
        63: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue63,
        ),
        64: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue64,
        ),
        65: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue65,
        ),
        66: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue66,
        ),
        67: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue67,
        ),
        68: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue68,
        ),
        69: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue69,
        ),
        70: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue19,
        ),
        71: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue71,
        ),
        72: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue72,
        ),
        73: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue73,
        ),
        74: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue74,
        ),
        75: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue75,
        ),
        76: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue72,
        ),
        77: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue77,
        ),
        78: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue78,
        ),
        79: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue79,
        ),
        80: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue80,
        ),
        81: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue81,
        ),
        82: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue82,
        ),
        83: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue83,
        ),
        84: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue84,
        ),
        85: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue85,
        ),
        86: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue86,
        ),
        87: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue87,
        ),
        88: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue88,
        ),
        89: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue89,
        ),
        90: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue90,
        ),
        91: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue91,
        ),
        92: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue92,
        ),
        93: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue93,
        ),
        94: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue94,
        ),
        95: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue95,
        ),
        96: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue96,
        ),
        97: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue97,
        ),
        98: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue98,
        ),
        99: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue99,
        ),
        100: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue100,
        ),
        101: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue101,
        ),
        102: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue102,
        ),
        103: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue103,
        ),
        104: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue104,
        ),
        105: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue105,
        ),
        106: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue106,
        ),
        107: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue107,
        ),
        108: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue108,
        ),
        109: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue109,
        ),
        110: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue110,
        ),
        111: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue111,
        ),
        112: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue112,
        ),
        113: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue113,
        ),
        114: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue114,
        ),
        115: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue115,
        ),
        116: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue116,
        ),
        117: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue117,
        ),
        118: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue118,
        ),
        119: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue119,
        ),
        120: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue120,
        ),
        121: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue121,
        ),
        122: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue122,
        ),
        123: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue123,
        ),
        124: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue124,
        ),
        125: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue125,
        ),
        126: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue126,
        ),
        127: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue127,
        ),
        128: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue128,
        ),
        129: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue129,
        ),
        130: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue130,
        ),
        131: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue131,
        ),
        132: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue132,
        ),
        133: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue133,
        ),
        134: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue134,
        ),
        135: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue135,
        ),
        136: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue136,
        ),
        137: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue137,
        ),
        138: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue138,
        ),
        139: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue139,
        ),
        140: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue140,
        ),
        141: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue141,
        ),
        142: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue142,
        ),
        143: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue143,
        ),
        144: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue144,
        ),
        145: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue145,
        ),
        146: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue146,
        ),
        147: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue147,
        ),
        148: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue148,
        ),
        149: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue149,
        ),
        150: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue150,
        ),
        151: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue151,
        ),
        152: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue152,
        ),
        153: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue153,
        ),
        154: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue154,
        ),
        155: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue155,
        ),
        156: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue156,
        ),
        157: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue157,
        ),
        158: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue158,
        ),
        159: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue159,
        ),
        160: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue160,
        ),
        161: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue161,
        ),
        162: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue62,
        ),
        163: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue163,
        ),
        164: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue164,
        ),
        165: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue165,
        ),
        166: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue166,
        ),
        167: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue167,
        ),
        168: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue168,
        ),
        169: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue169,
        ),
        170: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue170,
        ),
        171: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue171,
        ),
        172: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue172,
        ),
        173: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue173,
        ),
        174: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue174,
        ),
        175: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue175,
        ),
        176: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue176,
        ),
        177: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue177,
        ),
        178: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue178,
        ),
        179: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue179,
        ),
        180: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue180,
        ),
        181: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue181,
        ),
        182: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue182,
        ),
        183: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue183,
        ),
        184: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue184,
        ),
        185: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue185,
        ),
        186: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue186,
        ),
        187: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue187,
        ),
        188: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue188,
        ),
        189: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue189,
        ),
        190: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue190,
        ),
        191: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue191,
        ),
        192: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue192,
        ),
        193: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue193,
        ),
        194: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue194,
        ),
        195: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue195,
        ),
        196: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue196,
        ),
        197: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue197,
        ),
        198: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue198,
        ),
        199: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue199,
        ),
        200: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue200,
        ),
        201: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue201,
        ),
        202: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue202,
        ),
        203: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue203,
        ),
        204: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue204,
        ),
        205: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue205,
        ),
        206: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue206,
        ),
        207: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue207,
        ),
        208: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue208,
        ),
        209: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue209,
        ),
        210: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue210,
        ),
        211: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue211,
        ),
        212: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue212,
        ),
        213: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue213,
        ),
        214: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue214,
        ),
        215: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue215,
        ),
        216: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue216,
        ),
        217: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue217,
        ),
        218: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue140,
        ),
        219: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue219,
        ),
        220: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue220,
        ),
        221: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue221,
        ),
        222: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue222,
        ),
        223: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue223,
        ),
        224: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue224,
        ),
        225: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue225,
        ),
        226: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue226,
        ),
        227: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue227,
        ),
        228: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue17,
        ),
        229: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue229,
        ),
        230: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue230,
        ),
        231: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellEffectOptionsValue142,
        ),
        232: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue232,
        ),
        233: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue233,
        ),
        234: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue234,
        ),
        235: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue235,
        ),
        236: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue236,
        ),
        237: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue237,
        ),
        238: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue238,
        ),
        239: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue239,
        ),
        240: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue240,
        ),
        241: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue241,
        ),
        242: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue242,
        ),
        243: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue243,
        ),
        244: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue244,
        ),
        245: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue245,
        ),
        246: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue246,
        ),
        247: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue247,
        ),
        248: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue248,
        ),
        249: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue249,
        ),
        250: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue250,
        ),
        251: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue251,
        ),
        252: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue252,
        ),
        253: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue253,
        ),
        254: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue254,
        ),
        255: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue255,
        ),
        256: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue256,
        ),
        257: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue257,
        ),
        258: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue258,
        ),
        259: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue259,
        ),
        260: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue260,
        ),
        261: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue261,
        ),
        262: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue262,
        ),
        263: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue263,
        ),
        264: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue264,
        ),
        265: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue265,
        ),
        266: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue266,
        ),
        267: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue267,
        ),
        268: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue268,
        ),
        269: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue269,
        ),
        270: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue270,
        ),
        271: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue271,
        ),
        272: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue272,
        ),
        273: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue273,
        ),
        274: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue274,
        ),
        275: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue275,
        ),
        276: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue276,
        ),
        277: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue277,
        ),
        278: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue278,
        ),
        279: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue279,
        ),
        280: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue280,
        ),
        281: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue281,
        ),
        282: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue282,
        ),
        283: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue283,
        ),
        284: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue284,
        ),
        285: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue285,
        ),
        286: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue286,
        ),
        287: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue287,
        ),
        288: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue288,
        ),
        289: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue289,
        ),
        290: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue290,
        ),
        291: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue291,
        ),
        292: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue292,
        ),
        293: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue293,
        ),
        294: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue294,
        ),
        295: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue295,
        ),
        296: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue296,
        ),
        297: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue297,
        ),
        298: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue298,
        ),
        299: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue299,
        ),
        300: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue81,
        ),
        301: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue301,
        ),
        302: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue302,
        ),
        303: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue303,
        ),
        304: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue304,
        ),
        305: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue305,
        ),
        306: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue306,
        ),
        307: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue307,
        ),
        308: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue308,
        ),
        309: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue309,
        ),
        310: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue310,
        ),
        311: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue311,
        ),
        312: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue312,
        ),
        313: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue313,
        ),
        314: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue314,
        ),
        315: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue315,
        ),
        316: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAuraTypeOptionsValue316,
        ),
      },
    ),
    'EffectAuraPeriod0': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectAuraPeriod0),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectAuraPeriod0Description,
      ),
    ),
    'EffectAuraPeriod1': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectAuraPeriod1),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectAuraPeriod0Description,
      ),
    ),
    'EffectAuraPeriod2': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectAuraPeriod2),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectAuraPeriod0Description,
      ),
    ),
    'EffectBasePoints0': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectBasePoints0),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectBasePoints0Description,
      ),
    ),
    'EffectBasePoints1': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectBasePoints1),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectBasePoints0Description,
      ),
    ),
    'EffectBasePoints2': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectBasePoints2),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectBasePoints0Description,
      ),
    ),
    'EffectBonusCoefficient0': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectBonusCoefficient0,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectBonusCoefficient0Description,
      ),
    ),
    'EffectBonusCoefficient1': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectBonusCoefficient1,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectBonusCoefficient0Description,
      ),
    ),
    'EffectBonusCoefficient2': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectBonusCoefficient2,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectBonusCoefficient0Description,
      ),
    ),
    'EffectChainAmplitude0': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectChainAmplitude0,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectChainAmplitude0Description,
      ),
    ),
    'EffectChainAmplitude1': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectChainAmplitude1,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectChainAmplitude0Description,
      ),
    ),
    'EffectChainAmplitude2': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectChainAmplitude2,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectChainAmplitude0Description,
      ),
    ),
    'EffectChainTargets0': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectChainTargets0,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectChainTargets0Description,
      ),
    ),
    'EffectChainTargets1': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectChainTargets1,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectChainTargets0Description,
      ),
    ),
    'EffectChainTargets2': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectChainTargets2,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectChainTargets0Description,
      ),
    ),
    'EffectDieSides0': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectDieSides0),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectDieSides0Description,
      ),
    ),
    'EffectDieSides1': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectDieSides1),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectDieSides0Description,
      ),
    ),
    'EffectDieSides2': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectDieSides2),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectDieSides0Description,
      ),
    ),
    'EffectItemType0': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectItemType0),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'EffectItemType1': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectItemType1),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'EffectItemType2': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectItemType2),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'EffectMechanic0': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectMechanic0),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue9,
        ),
        10: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSleep),
        11: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue14,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue16,
        ),
        17: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue17,
        ),
        18: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue18,
        ),
        19: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue19,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue21,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue23,
        ),
        24: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue24,
        ),
        25: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue25,
        ),
        26: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue26,
        ),
        27: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue27,
        ),
        28: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue28,
        ),
        29: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue29,
        ),
        30: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue30,
        ),
        31: FoxyMessage.of(FoxyMessageId.gameSpellEnumsInfuriating),
        32: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue32,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue33,
        ),
        34: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue34,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue36,
        ),
      },
    ),
    'EffectMechanic1': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectMechanic1),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue9,
        ),
        10: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSleep),
        11: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue14,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue16,
        ),
        17: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue17,
        ),
        18: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue18,
        ),
        19: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue19,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue21,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue23,
        ),
        24: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue24,
        ),
        25: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue25,
        ),
        26: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue26,
        ),
        27: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue27,
        ),
        28: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue28,
        ),
        29: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue29,
        ),
        30: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue30,
        ),
        31: FoxyMessage.of(FoxyMessageId.gameSpellEnumsInfuriating),
        32: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue32,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue33,
        ),
        34: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue34,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue36,
        ),
      },
    ),
    'EffectMechanic2': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectMechanic2),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue9,
        ),
        10: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSleep),
        11: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue14,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue16,
        ),
        17: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue17,
        ),
        18: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue18,
        ),
        19: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue19,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue21,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue23,
        ),
        24: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue24,
        ),
        25: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue25,
        ),
        26: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue26,
        ),
        27: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue27,
        ),
        28: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue28,
        ),
        29: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue29,
        ),
        30: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue30,
        ),
        31: FoxyMessage.of(FoxyMessageId.gameSpellEnumsInfuriating),
        32: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue32,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue33,
        ),
        34: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue34,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue36,
        ),
      },
    ),
    'EffectMiscValue0': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectMiscValue0),
      dependsOn: ['Effect0', 'EffectAura0'],
      branches: SpellFieldSemantics.miscValue,
    ),
    'EffectMiscValue1': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectMiscValue1),
      dependsOn: ['Effect1', 'EffectAura1'],
      branches: SpellFieldSemantics.miscValue,
    ),
    'EffectMiscValue2': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectMiscValue2),
      dependsOn: ['Effect2', 'EffectAura2'],
      branches: SpellFieldSemantics.miscValue,
    ),
    'EffectMiscValueB0': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectMiscValueB0),
      dependsOn: ['Effect0', 'EffectAura0'],
      branches: SpellFieldSemantics.miscValueB,
    ),
    'EffectMiscValueB1': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectMiscValueB1),
      dependsOn: ['Effect1', 'EffectAura1'],
      branches: SpellFieldSemantics.miscValueB,
    ),
    'EffectMiscValueB2': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEffectMiscValueB2),
      dependsOn: ['Effect2', 'EffectAura2'],
      branches: SpellFieldSemantics.miscValueB,
    ),
    'EffectRealPointsPerLevel0': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectRealPointsPerLevel0,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectRealPointsPerLevel0Description,
      ),
    ),
    'EffectRealPointsPerLevel1': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectRealPointsPerLevel1,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectRealPointsPerLevel0Description,
      ),
    ),
    'EffectRealPointsPerLevel2': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectRealPointsPerLevel2,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectRealPointsPerLevel0Description,
      ),
    ),
    'EffectSpellClassMaskA0': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectSpellClassMaskA0,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2147483648,
          ),
        ),
      ],
    ),
    'EffectSpellClassMaskA1': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectSpellClassMaskA1,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2147483648,
          ),
        ),
      ],
    ),
    'EffectSpellClassMaskA2': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectSpellClassMaskA2,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2147483648,
          ),
        ),
      ],
    ),
    'EffectSpellClassMaskB0': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectSpellClassMaskB0,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2147483648,
          ),
        ),
      ],
    ),
    'EffectSpellClassMaskB1': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectSpellClassMaskB1,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2147483648,
          ),
        ),
      ],
    ),
    'EffectSpellClassMaskB2': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectSpellClassMaskB2,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2147483648,
          ),
        ),
      ],
    ),
    'EffectSpellClassMaskC0': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectSpellClassMaskC0,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2147483648,
          ),
        ),
      ],
    ),
    'EffectSpellClassMaskC1': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectSpellClassMaskC1,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2147483648,
          ),
        ),
      ],
    ),
    'EffectSpellClassMaskC2': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectSpellClassMaskC2,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2147483648,
          ),
        ),
      ],
    ),
    'EffectTriggerSpell0': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectTriggerSpell0,
      ),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'EffectTriggerSpell1': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectTriggerSpell1,
      ),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'EffectTriggerSpell2': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEffectTriggerSpell2,
      ),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'EquippedItemClass': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellEquippedItemClass),
      values: {
        -1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellItemClassOptionsMinus1,
        ),
        0: FoxyMessage.of(FoxyMessageId.gameSpellEnumsConsumable),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellItemClassOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellItemClassOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellItemClassOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellItemClassOptionsValue4,
        ),
        5: FoxyMessage.of(FoxyMessageId.gameSpellEnumsReagent),
        6: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellItemClassOptionsValue6,
        ),
        7: FoxyMessage.of(FoxyMessageId.gameSpellEnumsTradeGoods),
        8: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellItemClassOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellItemClassOptionsValue9,
        ),
        10: FoxyMessage.of(FoxyMessageId.gameSpellEnumsCurrency),
        11: FoxyMessage.of(FoxyMessageId.gameSpellEnumsQuiver),
        12: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellItemClassOptionsValue12,
        ),
        13: FoxyMessage.of(FoxyMessageId.gameSpellEnumsKey),
        14: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellItemClassOptionsValue14,
        ),
        15: FoxyMessage.of(FoxyMessageId.gameSpellEnumsMisc),
        16: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellItemClassOptionsValue16,
        ),
      },
    ),
    'EquippedItemInvTypes': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEquippedItemInvTypes,
      ),
      flags: [
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(FoxyMessageId.gameSpellFlagsBag),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsGossipOptionIconsValue8,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(FoxyMessageId.gameSpellFlagsQuiver),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsInventoryTypeOptionsValue268435456,
          ),
        ),
      ],
    ),
    'EquippedItemSubclass': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEquippedItemSubclass,
      ),
      dependsOn: ['EquippedItemClass'],
      branches: SpellFieldSemantics.equippedItemSubclass,
    ),
    'ExcludeCasterAuraSpell': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellExcludeCasterAuraSpell,
      ),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'ExcludeCasterAuraState': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellExcludeCasterAuraState,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsShapeshiftFormOptionsValue18,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue13,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue5,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue8,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue10,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue14,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue16,
        ),
        17: FoxyMessage.of(FoxyMessageId.gameSpellEnumsInfuriating),
        18: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue18,
        ),
        19: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue19,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue23,
        ),
      },
    ),
    'ExcludeTargetAuraSpell': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellExcludeTargetAuraSpell,
      ),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'ExcludeTargetAuraState': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellExcludeTargetAuraState,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsShapeshiftFormOptionsValue18,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue13,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue5,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue8,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue10,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue14,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue16,
        ),
        17: FoxyMessage.of(FoxyMessageId.gameSpellEnumsInfuriating),
        18: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue18,
        ),
        19: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue19,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue23,
        ),
      },
    ),
    'FacingCasterFlags': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellFacingCasterFlags),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellFacingFlagsOptionsValue1,
          ),
        ),
      ],
    ),
    'ImplicitTargetA0': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellImplicitTargetA0),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue9,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue11,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue16,
        ),
        17: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue17,
        ),
        18: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue18,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue21,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue23,
        ),
        24: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue24,
        ),
        25: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue25,
        ),
        26: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue26,
        ),
        27: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue27,
        ),
        28: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue28,
        ),
        29: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue29,
        ),
        30: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue30,
        ),
        31: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue31,
        ),
        32: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue32,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue33,
        ),
        34: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue34,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue36,
        ),
        37: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue38,
        ),
        39: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue39,
        ),
        40: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue41,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue42,
        ),
        43: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue43,
        ),
        44: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue44,
        ),
        45: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue45,
        ),
        46: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue46,
        ),
        47: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue47,
        ),
        48: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue48,
        ),
        49: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue49,
        ),
        50: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue50,
        ),
        51: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue51,
        ),
        52: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue52,
        ),
        53: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue53,
        ),
        54: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue54,
        ),
        55: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue55,
        ),
        56: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue56,
        ),
        57: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue57,
        ),
        58: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue58,
        ),
        59: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue59,
        ),
        60: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue60,
        ),
        61: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue61,
        ),
        62: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue62,
        ),
        63: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue63,
        ),
        64: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue64,
        ),
        65: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue65,
        ),
        66: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue66,
        ),
        67: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue67,
        ),
        68: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue68,
        ),
        69: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue69,
        ),
        70: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue70,
        ),
        71: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue71,
        ),
        72: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue72,
        ),
        73: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue73,
        ),
        74: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue74,
        ),
        75: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue75,
        ),
        76: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue76,
        ),
        77: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue77,
        ),
        78: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue78,
        ),
        79: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue79,
        ),
        80: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue80,
        ),
        81: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue81,
        ),
        82: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue82,
        ),
        83: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue83,
        ),
        84: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue84,
        ),
        85: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue85,
        ),
        86: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue86,
        ),
        87: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue87,
        ),
        88: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue88,
        ),
        89: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue89,
        ),
        90: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue90,
        ),
        91: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue91,
        ),
        92: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue92,
        ),
        93: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue93,
        ),
        94: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue94,
        ),
        95: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue95,
        ),
        96: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue96,
        ),
        97: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue97,
        ),
        98: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue98,
        ),
        99: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue99,
        ),
        100: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue100,
        ),
        101: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue101,
        ),
        102: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue102,
        ),
        103: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue103,
        ),
        104: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue104,
        ),
        105: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue105,
        ),
        106: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue106,
        ),
        107: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue107,
        ),
        108: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue108,
        ),
        110: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue110,
        ),
      },
    ),
    'ImplicitTargetA1': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellImplicitTargetA1),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue9,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue11,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue16,
        ),
        17: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue17,
        ),
        18: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue18,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue21,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue23,
        ),
        24: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue24,
        ),
        25: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue25,
        ),
        26: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue26,
        ),
        27: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue27,
        ),
        28: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue28,
        ),
        29: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue29,
        ),
        30: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue30,
        ),
        31: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue31,
        ),
        32: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue32,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue33,
        ),
        34: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue34,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue36,
        ),
        37: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue38,
        ),
        39: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue39,
        ),
        40: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue41,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue42,
        ),
        43: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue43,
        ),
        44: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue44,
        ),
        45: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue45,
        ),
        46: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue46,
        ),
        47: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue47,
        ),
        48: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue48,
        ),
        49: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue49,
        ),
        50: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue50,
        ),
        51: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue51,
        ),
        52: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue52,
        ),
        53: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue53,
        ),
        54: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue54,
        ),
        55: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue55,
        ),
        56: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue56,
        ),
        57: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue57,
        ),
        58: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue58,
        ),
        59: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue59,
        ),
        60: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue60,
        ),
        61: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue61,
        ),
        62: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue62,
        ),
        63: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue63,
        ),
        64: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue64,
        ),
        65: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue65,
        ),
        66: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue66,
        ),
        67: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue67,
        ),
        68: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue68,
        ),
        69: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue69,
        ),
        70: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue70,
        ),
        71: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue71,
        ),
        72: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue72,
        ),
        73: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue73,
        ),
        74: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue74,
        ),
        75: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue75,
        ),
        76: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue76,
        ),
        77: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue77,
        ),
        78: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue78,
        ),
        79: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue79,
        ),
        80: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue80,
        ),
        81: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue81,
        ),
        82: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue82,
        ),
        83: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue83,
        ),
        84: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue84,
        ),
        85: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue85,
        ),
        86: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue86,
        ),
        87: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue87,
        ),
        88: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue88,
        ),
        89: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue89,
        ),
        90: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue90,
        ),
        91: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue91,
        ),
        92: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue92,
        ),
        93: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue93,
        ),
        94: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue94,
        ),
        95: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue95,
        ),
        96: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue96,
        ),
        97: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue97,
        ),
        98: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue98,
        ),
        99: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue99,
        ),
        100: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue100,
        ),
        101: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue101,
        ),
        102: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue102,
        ),
        103: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue103,
        ),
        104: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue104,
        ),
        105: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue105,
        ),
        106: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue106,
        ),
        107: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue107,
        ),
        108: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue108,
        ),
        110: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue110,
        ),
      },
    ),
    'ImplicitTargetA2': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellImplicitTargetA2),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue9,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue11,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue16,
        ),
        17: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue17,
        ),
        18: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue18,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue21,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue23,
        ),
        24: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue24,
        ),
        25: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue25,
        ),
        26: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue26,
        ),
        27: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue27,
        ),
        28: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue28,
        ),
        29: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue29,
        ),
        30: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue30,
        ),
        31: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue31,
        ),
        32: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue32,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue33,
        ),
        34: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue34,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue36,
        ),
        37: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue38,
        ),
        39: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue39,
        ),
        40: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue41,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue42,
        ),
        43: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue43,
        ),
        44: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue44,
        ),
        45: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue45,
        ),
        46: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue46,
        ),
        47: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue47,
        ),
        48: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue48,
        ),
        49: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue49,
        ),
        50: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue50,
        ),
        51: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue51,
        ),
        52: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue52,
        ),
        53: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue53,
        ),
        54: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue54,
        ),
        55: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue55,
        ),
        56: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue56,
        ),
        57: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue57,
        ),
        58: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue58,
        ),
        59: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue59,
        ),
        60: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue60,
        ),
        61: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue61,
        ),
        62: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue62,
        ),
        63: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue63,
        ),
        64: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue64,
        ),
        65: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue65,
        ),
        66: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue66,
        ),
        67: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue67,
        ),
        68: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue68,
        ),
        69: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue69,
        ),
        70: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue70,
        ),
        71: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue71,
        ),
        72: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue72,
        ),
        73: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue73,
        ),
        74: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue74,
        ),
        75: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue75,
        ),
        76: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue76,
        ),
        77: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue77,
        ),
        78: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue78,
        ),
        79: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue79,
        ),
        80: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue80,
        ),
        81: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue81,
        ),
        82: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue82,
        ),
        83: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue83,
        ),
        84: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue84,
        ),
        85: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue85,
        ),
        86: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue86,
        ),
        87: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue87,
        ),
        88: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue88,
        ),
        89: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue89,
        ),
        90: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue90,
        ),
        91: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue91,
        ),
        92: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue92,
        ),
        93: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue93,
        ),
        94: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue94,
        ),
        95: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue95,
        ),
        96: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue96,
        ),
        97: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue97,
        ),
        98: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue98,
        ),
        99: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue99,
        ),
        100: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue100,
        ),
        101: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue101,
        ),
        102: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue102,
        ),
        103: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue103,
        ),
        104: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue104,
        ),
        105: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue105,
        ),
        106: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue106,
        ),
        107: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue107,
        ),
        108: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue108,
        ),
        110: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue110,
        ),
      },
    ),
    'ImplicitTargetB0': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellImplicitTargetB0),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue9,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue11,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue16,
        ),
        17: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue17,
        ),
        18: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue18,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue21,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue23,
        ),
        24: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue24,
        ),
        25: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue25,
        ),
        26: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue26,
        ),
        27: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue27,
        ),
        28: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue28,
        ),
        29: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue29,
        ),
        30: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue30,
        ),
        31: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue31,
        ),
        32: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue32,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue33,
        ),
        34: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue34,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue36,
        ),
        37: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue38,
        ),
        39: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue39,
        ),
        40: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue41,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue42,
        ),
        43: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue43,
        ),
        44: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue44,
        ),
        45: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue45,
        ),
        46: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue46,
        ),
        47: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue47,
        ),
        48: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue48,
        ),
        49: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue49,
        ),
        50: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue50,
        ),
        51: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue51,
        ),
        52: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue52,
        ),
        53: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue53,
        ),
        54: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue54,
        ),
        55: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue55,
        ),
        56: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue56,
        ),
        57: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue57,
        ),
        58: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue58,
        ),
        59: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue59,
        ),
        60: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue60,
        ),
        61: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue61,
        ),
        62: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue62,
        ),
        63: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue63,
        ),
        64: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue64,
        ),
        65: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue65,
        ),
        66: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue66,
        ),
        67: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue67,
        ),
        68: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue68,
        ),
        69: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue69,
        ),
        70: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue70,
        ),
        71: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue71,
        ),
        72: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue72,
        ),
        73: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue73,
        ),
        74: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue74,
        ),
        75: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue75,
        ),
        76: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue76,
        ),
        77: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue77,
        ),
        78: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue78,
        ),
        79: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue79,
        ),
        80: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue80,
        ),
        81: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue81,
        ),
        82: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue82,
        ),
        83: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue83,
        ),
        84: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue84,
        ),
        85: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue85,
        ),
        86: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue86,
        ),
        87: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue87,
        ),
        88: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue88,
        ),
        89: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue89,
        ),
        90: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue90,
        ),
        91: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue91,
        ),
        92: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue92,
        ),
        93: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue93,
        ),
        94: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue94,
        ),
        95: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue95,
        ),
        96: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue96,
        ),
        97: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue97,
        ),
        98: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue98,
        ),
        99: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue99,
        ),
        100: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue100,
        ),
        101: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue101,
        ),
        102: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue102,
        ),
        103: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue103,
        ),
        104: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue104,
        ),
        105: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue105,
        ),
        106: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue106,
        ),
        107: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue107,
        ),
        108: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue108,
        ),
        110: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue110,
        ),
      },
    ),
    'ImplicitTargetB1': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellImplicitTargetB1),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue9,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue11,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue16,
        ),
        17: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue17,
        ),
        18: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue18,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue21,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue23,
        ),
        24: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue24,
        ),
        25: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue25,
        ),
        26: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue26,
        ),
        27: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue27,
        ),
        28: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue28,
        ),
        29: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue29,
        ),
        30: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue30,
        ),
        31: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue31,
        ),
        32: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue32,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue33,
        ),
        34: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue34,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue36,
        ),
        37: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue38,
        ),
        39: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue39,
        ),
        40: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue41,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue42,
        ),
        43: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue43,
        ),
        44: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue44,
        ),
        45: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue45,
        ),
        46: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue46,
        ),
        47: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue47,
        ),
        48: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue48,
        ),
        49: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue49,
        ),
        50: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue50,
        ),
        51: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue51,
        ),
        52: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue52,
        ),
        53: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue53,
        ),
        54: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue54,
        ),
        55: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue55,
        ),
        56: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue56,
        ),
        57: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue57,
        ),
        58: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue58,
        ),
        59: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue59,
        ),
        60: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue60,
        ),
        61: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue61,
        ),
        62: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue62,
        ),
        63: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue63,
        ),
        64: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue64,
        ),
        65: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue65,
        ),
        66: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue66,
        ),
        67: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue67,
        ),
        68: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue68,
        ),
        69: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue69,
        ),
        70: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue70,
        ),
        71: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue71,
        ),
        72: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue72,
        ),
        73: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue73,
        ),
        74: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue74,
        ),
        75: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue75,
        ),
        76: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue76,
        ),
        77: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue77,
        ),
        78: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue78,
        ),
        79: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue79,
        ),
        80: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue80,
        ),
        81: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue81,
        ),
        82: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue82,
        ),
        83: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue83,
        ),
        84: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue84,
        ),
        85: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue85,
        ),
        86: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue86,
        ),
        87: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue87,
        ),
        88: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue88,
        ),
        89: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue89,
        ),
        90: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue90,
        ),
        91: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue91,
        ),
        92: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue92,
        ),
        93: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue93,
        ),
        94: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue94,
        ),
        95: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue95,
        ),
        96: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue96,
        ),
        97: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue97,
        ),
        98: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue98,
        ),
        99: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue99,
        ),
        100: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue100,
        ),
        101: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue101,
        ),
        102: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue102,
        ),
        103: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue103,
        ),
        104: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue104,
        ),
        105: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue105,
        ),
        106: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue106,
        ),
        107: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue107,
        ),
        108: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue108,
        ),
        110: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue110,
        ),
      },
    ),
    'ImplicitTargetB2': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellImplicitTargetB2),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue9,
        ),
        11: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue11,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue16,
        ),
        17: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue17,
        ),
        18: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue18,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue21,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue23,
        ),
        24: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue24,
        ),
        25: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue25,
        ),
        26: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue26,
        ),
        27: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue27,
        ),
        28: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue28,
        ),
        29: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue29,
        ),
        30: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue30,
        ),
        31: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue31,
        ),
        32: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue32,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue33,
        ),
        34: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue34,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue36,
        ),
        37: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue37,
        ),
        38: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue38,
        ),
        39: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue39,
        ),
        40: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue40,
        ),
        41: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue41,
        ),
        42: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue42,
        ),
        43: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue43,
        ),
        44: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue44,
        ),
        45: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue45,
        ),
        46: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue46,
        ),
        47: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue47,
        ),
        48: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue48,
        ),
        49: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue49,
        ),
        50: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue50,
        ),
        51: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue51,
        ),
        52: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue52,
        ),
        53: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue53,
        ),
        54: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue54,
        ),
        55: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue55,
        ),
        56: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue56,
        ),
        57: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue57,
        ),
        58: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue58,
        ),
        59: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue59,
        ),
        60: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue60,
        ),
        61: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue61,
        ),
        62: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue62,
        ),
        63: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue63,
        ),
        64: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue64,
        ),
        65: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue65,
        ),
        66: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue66,
        ),
        67: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue67,
        ),
        68: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue68,
        ),
        69: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue69,
        ),
        70: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue70,
        ),
        71: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue71,
        ),
        72: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue72,
        ),
        73: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue73,
        ),
        74: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue74,
        ),
        75: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue75,
        ),
        76: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue76,
        ),
        77: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue77,
        ),
        78: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue78,
        ),
        79: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue79,
        ),
        80: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue80,
        ),
        81: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue81,
        ),
        82: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue82,
        ),
        83: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue83,
        ),
        84: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue84,
        ),
        85: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue85,
        ),
        86: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue86,
        ),
        87: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue87,
        ),
        88: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue88,
        ),
        89: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue89,
        ),
        90: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue90,
        ),
        91: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue91,
        ),
        92: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue92,
        ),
        93: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue93,
        ),
        94: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue94,
        ),
        95: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue95,
        ),
        96: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue96,
        ),
        97: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue97,
        ),
        98: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue98,
        ),
        99: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue99,
        ),
        100: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue100,
        ),
        101: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue101,
        ),
        102: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue102,
        ),
        103: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue103,
        ),
        104: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue104,
        ),
        105: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue105,
        ),
        106: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue106,
        ),
        107: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue107,
        ),
        108: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue108,
        ),
        110: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue110,
        ),
      },
    ),
    'InterruptFlags': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellInterruptFlags),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellInterruptFlagsOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellInterruptFlagsOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellInterruptFlagsOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellInterruptFlagsOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellInterruptFlagsOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellInterruptFlagsOptionsValue32,
          ),
        ),
      ],
    ),
    'ManaCost': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellManaCost),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellManaCostDescription,
      ),
    ),
    'ManaCostPct': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellManaCostPct),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellManaCostPctDescription,
      ),
    ),
    'MaxLevel': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataAppActivityLogPresentationMaxLevel,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataSpellSpellMaxLevelSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellMaxLevelDescription,
      ),
    ),
    'MaxTargets': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellMaxTargets),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataSpellSpellMaxTargetsSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellMaxTargetsDescription,
      ),
    ),
    'Mechanic': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellMechanic),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue8,
        ),
        9: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue9,
        ),
        10: FoxyMessage.of(FoxyMessageId.gameSpellEnumsSleep),
        11: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue11,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue14,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue16,
        ),
        17: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue17,
        ),
        18: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue18,
        ),
        19: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue19,
        ),
        20: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue20,
        ),
        21: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue21,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue23,
        ),
        24: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue24,
        ),
        25: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue25,
        ),
        26: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue26,
        ),
        27: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue27,
        ),
        28: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue28,
        ),
        29: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue29,
        ),
        30: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue30,
        ),
        31: FoxyMessage.of(FoxyMessageId.gameSpellEnumsInfuriating),
        32: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue32,
        ),
        33: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue33,
        ),
        34: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue34,
        ),
        35: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue35,
        ),
        36: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue36,
        ),
      },
    ),
    'MinFactionID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataQuestQuestTemplateAddonRequiredMinRepFaction,
      ),
      reference: ColumnReference(table: 'foxy.dbc_faction', column: 'ID'),
    ),
    'MinReputation': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellMinReputation),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksHated),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksHostile),
        2: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksUnfriendly),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksNeutral),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksFriendly),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksHonored),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksRevered),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryReputationRanksExalted),
      },
    ),
    'ModalNextSpell': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellModalNextSpell),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'PowerType': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellPowerType),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellPowerTypeOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellPowerTypeOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellPowerTypeOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellPowerTypeOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellPowerTypeOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellPowerTypeOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellPowerTypeOptionsValue6,
        ),
        127: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellPowerTypeOptionsValue127,
        ),
        -2: FoxyMessage.of(FoxyMessageId.gameGlossaryStatsHealth),
      },
    ),
    'PreventionType': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellPreventionType),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellPreventionTypeOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellPreventionTypeOptionsValue2,
        ),
      },
    ),
    'ProcChance': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellProcChance),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellProcChanceDescription,
      ),
    ),
    'ProcCharges': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellProcCharges),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataSpellSpellProcChargesSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellProcChargesDescription,
      ),
    ),
    'ProcTypeMask': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellProcTypeMask),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue16777216,
          ),
        ),
      ],
    ),
    'RangeIndex': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellRangeIndex),
      reference: ColumnReference(table: 'foxy.dbc_spell_range', column: 'ID'),
    ),
    'Reagent0': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellReagent0),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'Reagent1': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellReagent1),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'Reagent2': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellReagent2),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'Reagent3': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellReagent3),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'Reagent4': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellReagent4),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'Reagent5': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellReagent5),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'Reagent6': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellReagent6),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'Reagent7': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellReagent7),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'RecoveryTime': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellRecoveryTime),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataSpellSpellRecoveryTimeSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellRecoveryTimeDescription,
      ),
    ),
    'RequiredTotemCategoryID0': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellRequiredTotemCategoryID0,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_totem_category',
        column: 'ID',
      ),
    ),
    'RequiredTotemCategoryID1': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellRequiredTotemCategoryID1,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_totem_category',
        column: 'ID',
      ),
    ),
    'RequiresSpellFocus': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellRequiresSpellFocus),
      reference: ColumnReference(
        table: 'foxy.dbc_spell_focus_object',
        column: 'ID',
      ),
    ),
    'SchoolMask': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureImmunitySchoolMask,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsPhysical),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsHoly),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsFire),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsNature),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsFrost),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsShadow),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsArcane),
        ),
      ],
    ),
    'ShapeshiftExclude0': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellShapeshiftExclude0),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue3,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue5,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue11,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue12,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue17,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue18,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue19,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue22,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesUndead),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue26,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsShadow),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(FoxyMessageId.gameSpellFlagsDive),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsShapeshiftFormMaskOptionsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAuraTypeOptionsValue176,
          ),
        ),
      ],
    ),
    'ShapeshiftExclude1': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellShapeshiftExclude1),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2147483648,
          ),
        ),
      ],
    ),
    'ShapeshiftMask0': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellShapeshiftMask0),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue3,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue5,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue11,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue12,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue17,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue18,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue19,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue22,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesUndead),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormOptionsValue26,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsShadow),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsShapeshiftFormMaskOptionsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(FoxyMessageId.gameSpellFlagsDive),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsShapeshiftFormMaskOptionsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAuraTypeOptionsValue176,
          ),
        ),
      ],
    ),
    'ShapeshiftMask1': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellShapeshiftMask1),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2147483648,
          ),
        ),
      ],
    ),
    'Speed': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellSpeed),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellSpeedDescription,
      ),
    ),
    'SpellClassMask0': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellSpellClassMask0),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2147483648,
          ),
        ),
      ],
    ),
    'SpellClassMask1': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellSpellClassMask1),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2147483648,
          ),
        ),
      ],
    ),
    'SpellClassMask2': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellSpellClassMask2),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2147483648,
          ),
        ),
      ],
    ),
    'SpellClassSet': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellSpellClassSet),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellFamilyNameOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellFamilyNameOptionsValue1,
        ),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesMage),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesWarrior),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesWarlock),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesPriest),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesDruid),
        8: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesRogue),
        9: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesHunter),
        10: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesPaladin),
        11: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesShaman),
        12: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellFamilyNameOptionsValue12,
        ),
        13: FoxyMessage.of(FoxyMessageId.gameSpellEnumsPotion),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesDeathKnight),
        17: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue5,
        ),
      },
    ),
    'SpellIconID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataItemGlyphPropertySpellIconId),
      reference: ColumnReference(table: 'foxy.dbc_spell_icon', column: 'ID'),
    ),
    'SpellLevel': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellSpellLevel),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataSpellSpellSpellLevelSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellSpellLevelDescription,
      ),
    ),
    'StartRecoveryCategory': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellStartRecoveryCategory,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellStartRecoveryCategoryDescription,
      ),
    ),
    'StartRecoveryTime': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellStartRecoveryTime),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataSpellSpellStartRecoveryTimeSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellStartRecoveryTimeDescription,
      ),
    ),
    'TargetAuraSpell': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellTargetAuraSpell),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'TargetAuraState': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellTargetAuraState),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNone),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsShapeshiftFormOptionsValue18,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellMechanicOptionsValue13,
        ),
        5: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue5,
        ),
        7: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue8,
        ),
        10: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue10,
        ),
        12: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue12,
        ),
        13: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue13,
        ),
        14: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue14,
        ),
        15: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue15,
        ),
        16: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue16,
        ),
        17: FoxyMessage.of(FoxyMessageId.gameSpellEnumsInfuriating),
        18: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue18,
        ),
        19: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue19,
        ),
        22: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue22,
        ),
        23: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsAuraStateTypeOptionsValue23,
        ),
      },
    ),
    'TargetCreatureType': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellTargetCreatureType),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsTargetCreatureTypeMaskOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsTargetCreatureTypeMaskOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsTargetCreatureTypeMaskOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsTargetCreatureTypeMaskOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsTargetCreatureTypeMaskOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesUndead),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsTargetCreatureTypeMaskOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsTargetCreatureTypeMaskOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsTargetCreatureTypeMaskOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsTargetCreatureTypeMaskOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsTargetCreatureTypeMaskOptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsTargetCreatureTypeMaskOptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsTargetCreatureTypeMaskOptionsValue4096,
          ),
        ),
      ],
    ),
    'Targets': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellTargets),
      flags: [
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCastTargetFlagsOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCastTargetFlagsOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCastTargetFlagsOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCastTargetFlagsOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCastTargetFlagsOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCastTargetFlagsOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCastTargetFlagsOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCastTargetFlagsOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCastTargetFlagsOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCastTargetFlagsOptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCastTargetFlagsOptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCastTargetFlagsOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCastTargetFlagsOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCastTargetFlagsOptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCastTargetFlagsOptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellImplicitTargetOptionsValue90,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCastTargetFlagsOptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellImplicitTargetOptionsValue87,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCastTargetFlagsOptionsValue1048576,
          ),
        ),
      ],
    ),
    'Totem0': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellTotem0),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'Totem1': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellTotem1),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
  },
  'foxy.dbc_spell_cast_times': {
    'Base': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellCastTimeBase),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataSpellSpellCastTimeBaseSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellCastTimeBaseDescription,
      ),
    ),
    'Minimum': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellCastTimeMinimum),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellCastTimeMinimumDescription,
      ),
    ),
    'PerLevel': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellCastTimePerLevel),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellCastTimePerLevelDescription,
      ),
    ),
  },
  'foxy.dbc_spell_duration': {
    'Duration': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellDurationDuration),
      specialValues: {
        -1: FoxyMessage.of(
          FoxyMessageId.metadataSpellSpellDurationDurationSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellDurationDurationDescription,
      ),
    ),
    'DurationPerLevel': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellDurationDurationPerLevel,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellDurationDurationPerLevelDescription,
      ),
    ),
    'MaxDuration': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellDurationMaxDuration,
      ),
      specialValues: {
        -1: FoxyMessage.of(
          FoxyMessageId.metadataSpellSpellDurationDurationSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellDurationMaxDurationDescription,
      ),
    ),
  },
  'foxy.dbc_spell_item_enchantment': {
    'Condition_ID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentConditionId,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_spell_item_enchantment_condition',
        column: 'ID',
      ),
    ),
    'Effect0': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentEffect0,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnchantmentSpellEffectOptionsValue58,
        ),
        3: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue8,
        ),
      },
    ),
    'Effect1': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentEffect1,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnchantmentSpellEffectOptionsValue58,
        ),
        3: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue8,
        ),
      },
    ),
    'Effect2': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentEffect2,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnchantmentSpellEffectOptionsValue58,
        ),
        3: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue4,
        ),
        5: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue5,
        ),
        6: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue6,
        ),
        7: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue7,
        ),
        8: FoxyMessage.of(
          FoxyMessageId
              .gameSpellEnchantmentSpellItemEnchantmentEffectTypeOptionsValue8,
        ),
      },
    ),
    'EffectArg0': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentEffectArg0,
      ),
      dependsOn: ['Effect0'],
      branches: SpellItemEnchantmentFieldSemantics.argument,
    ),
    'EffectArg1': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentEffectArg1,
      ),
      dependsOn: ['Effect1'],
      branches: SpellItemEnchantmentFieldSemantics.argument,
    ),
    'EffectArg2': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentEffectArg2,
      ),
      dependsOn: ['Effect2'],
      branches: SpellItemEnchantmentFieldSemantics.argument,
    ),
    'Flags': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentFlags,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellEnchantmentSpellItemEnchantmentFlagOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellEnchantmentSpellItemEnchantmentFlagOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellEnchantmentSpellItemEnchantmentFlagOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellEnchantmentSpellItemEnchantmentFlagOptionsValue8,
          ),
        ),
      ],
    ),
    'ItemVisual': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataItemPickerObjectVisualization,
      ),
      reference: ColumnReference(table: 'foxy.dbc_item_visuals', column: 'ID'),
    ),
    'RequiredSkillID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentRequiredSkillId,
      ),
      reference: ColumnReference(table: 'foxy.dbc_skill_line', column: 'ID'),
    ),
    'Src_itemID': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentSrcItemId,
      ),
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
  },
  'foxy.dbc_spell_item_enchantment_condition': {
    'Lt_operandType0': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentConditionLtOperandType0,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameSpellEnchantmentUnused),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsMeta),
        2: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsRed),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsYellow),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsBlue),
      },
    ),
    'Lt_operandType1': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentConditionLtOperandType1,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameSpellEnchantmentUnused),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsMeta),
        2: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsRed),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsYellow),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsBlue),
      },
    ),
    'Lt_operandType2': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentConditionLtOperandType2,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameSpellEnchantmentUnused),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsMeta),
        2: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsRed),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsYellow),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsBlue),
      },
    ),
    'Lt_operandType3': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentConditionLtOperandType3,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameSpellEnchantmentUnused),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsMeta),
        2: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsRed),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsYellow),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsBlue),
      },
    ),
    'Lt_operandType4': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentConditionLtOperandType4,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameSpellEnchantmentUnused),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsMeta),
        2: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsRed),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsYellow),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryGemColorsBlue),
      },
    ),
    'Operator0': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentConditionOperator0,
      ),
      dependsOn: ['Lt_operandType0'],
      branches: SpellItemEnchantmentFieldSemantics.comparator,
    ),
    'Operator1': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentConditionOperator1,
      ),
      dependsOn: ['Lt_operandType1'],
      branches: SpellItemEnchantmentFieldSemantics.comparator,
    ),
    'Operator2': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentConditionOperator2,
      ),
      dependsOn: ['Lt_operandType2'],
      branches: SpellItemEnchantmentFieldSemantics.comparator,
    ),
    'Operator3': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentConditionOperator3,
      ),
      dependsOn: ['Lt_operandType3'],
      branches: SpellItemEnchantmentFieldSemantics.comparator,
    ),
    'Operator4': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentConditionOperator4,
      ),
      dependsOn: ['Lt_operandType4'],
      branches: SpellItemEnchantmentFieldSemantics.comparator,
    ),
    'Rt_operand0': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentConditionRtOperand0,
      ),
      dependsOn: ['Lt_operandType0', 'Rt_operandType0'],
      branches: SpellItemEnchantmentFieldSemantics.quantity,
    ),
    'Rt_operand1': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentConditionRtOperand1,
      ),
      dependsOn: ['Lt_operandType1', 'Rt_operandType1'],
      branches: SpellItemEnchantmentFieldSemantics.quantity,
    ),
    'Rt_operand2': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentConditionRtOperand2,
      ),
      dependsOn: ['Lt_operandType2', 'Rt_operandType2'],
      branches: SpellItemEnchantmentFieldSemantics.quantity,
    ),
    'Rt_operand3': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentConditionRtOperand3,
      ),
      dependsOn: ['Lt_operandType3', 'Rt_operandType3'],
      branches: SpellItemEnchantmentFieldSemantics.quantity,
    ),
    'Rt_operand4': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentConditionRtOperand4,
      ),
      dependsOn: ['Lt_operandType4', 'Rt_operandType4'],
      branches: SpellItemEnchantmentFieldSemantics.quantity,
    ),
    'Rt_operandType0': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentConditionRtOperandType0,
      ),
      dependsOn: ['Lt_operandType0'],
      branches: SpellItemEnchantmentFieldSemantics.rightOperand,
    ),
    'Rt_operandType1': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentConditionRtOperandType1,
      ),
      dependsOn: ['Lt_operandType1'],
      branches: SpellItemEnchantmentFieldSemantics.rightOperand,
    ),
    'Rt_operandType2': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentConditionRtOperandType2,
      ),
      dependsOn: ['Lt_operandType2'],
      branches: SpellItemEnchantmentFieldSemantics.rightOperand,
    ),
    'Rt_operandType3': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentConditionRtOperandType3,
      ),
      dependsOn: ['Lt_operandType3'],
      branches: SpellItemEnchantmentFieldSemantics.rightOperand,
    ),
    'Rt_operandType4': ColumnSemantics.conditional(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellItemEnchantmentConditionRtOperandType4,
      ),
      dependsOn: ['Lt_operandType4'],
      branches: SpellItemEnchantmentFieldSemantics.rightOperand,
    ),
  },
  'foxy.dbc_talent': {
    'Flags': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellTalentFlags),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameTalentOptionsTalentAddToSpellBookOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameTalentOptionsTalentAddToSpellBookOptionsValue1,
        ),
      },
    ),
    'PrereqTalent0': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellTalentPrereqTalent0),
      reference: ColumnReference(table: 'foxy.dbc_talent', column: 'ID'),
    ),
    'PrereqTalent1': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellTalentPrereqTalent1),
      reference: ColumnReference(table: 'foxy.dbc_talent', column: 'ID'),
    ),
    'PrereqTalent2': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellTalentPrereqTalent2),
      reference: ColumnReference(table: 'foxy.dbc_talent', column: 'ID'),
    ),
    'RequiredSpellID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellTalentRequiredSpellId),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'SpellRank0': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellTalentSpellRank0),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'SpellRank1': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellTalentSpellRank1),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'SpellRank2': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellTalentSpellRank2),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'SpellRank3': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellTalentSpellRank3),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'SpellRank4': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellTalentSpellRank4),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'SpellRank5': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellTalentSpellRank5),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'SpellRank6': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellTalentSpellRank6),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'SpellRank7': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellTalentSpellRank7),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'SpellRank8': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellTalentSpellRank8),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'TabID': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellTalentTabId),
      reference: ColumnReference(table: 'foxy.dbc_talent_tab', column: 'ID'),
    ),
  },
  'spell_area': {
    'area': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuAreaTableTitle),
      reference: ColumnReference(table: 'foxy.dbc_area_table', column: 'ID'),
    ),
    'aura_spell': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellAreaAuraSpell),
      reference: ColumnReference(
        table: 'foxy.dbc_spell',
        column: 'ID',
        negativeMeaning: FoxyMessage.of(
          FoxyMessageId.metadataSpellSpellAreaAuraSpellNegativeMeaning,
        ),
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellAreaAuraSpellDescription,
      ),
    ),
    'autocast': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellAreaAutocast),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonNo),
        1: FoxyMessage.of(FoxyMessageId.gameGlossaryCommonYes),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellAreaAutocastDescription,
      ),
    ),
    'gender': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureModelInfoGender,
      ),
      values: {
        0: FoxyMessage.of(FoxyMessageId.gameSpellEnumsMen),
        1: FoxyMessage.of(FoxyMessageId.gameSpellEnumsFemale),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellAreaGenderOptionsValue2,
        ),
      },
    ),
    'quest_end': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellAreaQuestEnd),
      reference: ColumnReference(table: 'quest_template', column: 'ID'),
    ),
    'quest_end_status': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellAreaQuestEndStatus),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAreaQuestStatusOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAreaQuestStatusOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAreaQuestStatusOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAreaQuestStatusOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAreaQuestStatusOptionsValue64,
          ),
        ),
      ],
    ),
    'quest_start': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellAreaQuestStart),
      reference: ColumnReference(table: 'quest_template', column: 'ID'),
    ),
    'quest_start_status': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellAreaQuestStartStatus,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAreaQuestStatusOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAreaQuestStatusOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAreaQuestStatusOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAreaQuestStatusOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellAreaQuestStatusOptionsValue64,
          ),
        ),
      ],
    ),
    'racemask': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSkillLineAbilityRaceMask,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesHuman),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesOrc),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesDwarf),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesNightElf),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesUndead),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesTauren),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesGnome),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesTroll),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesBloodElf),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(FoxyMessageId.gameGlossaryRacesDraenei),
        ),
      ],
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellAreaRacemaskDescription,
      ),
    ),
    'spell': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuSpellTitle),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
  },
  'spell_bonus_data': {
    'ap_bonus': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellBonusDataApBonus),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellBonusDataApBonusDescription,
      ),
    ),
    'ap_dot_bonus': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellBonusDataApDotBonus,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellBonusDataApDotBonusDescription,
      ),
    ),
    'direct_bonus': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellBonusDataDirectBonus,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellBonusDataDirectBonusDescription,
      ),
    ),
    'dot_bonus': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellBonusDataDotBonus),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellBonusDataDotBonusDescription,
      ),
    ),
    'entry': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuSpellTitle),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
  },
  'spell_custom_attr': {
    'attributes': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellCustomAttrAttributes,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellEffectOptionsValue71,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellModOpOptionsValue13,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellCustomAttributeOptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellCustomAttributeOptionsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellCustomAttributeOptionsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellCustomAttributeOptionsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellCustomAttributeOptionsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellCustomAttributeOptionsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellCustomAttributeOptionsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellCustomAttributeOptionsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellCustomAttributeOptionsValue2147483648,
          ),
        ),
      ],
    ),
    'spell_id': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuSpellTitle),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
  },
  'spell_enchant_proc_data': {
    'PPMChance': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEnchantProcDataPpmChance,
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEnchantProcDataPpmChanceDescription,
      ),
    ),
    'attributeMask': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEnchantProcDataAttributeMask,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsEnchantProcAttributeMaskOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsEnchantProcAttributeMaskOptionsValue2,
          ),
        ),
      ],
    ),
    'customChance': ColumnSemantics.number(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEnchantProcDataCustomChance,
      ),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId
              .metadataSpellSpellEnchantProcDataCustomChanceSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEnchantProcDataCustomChanceDescription,
      ),
    ),
    'entry': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataMenuSpellItemEnchantmentTitle,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_spell_item_enchantment',
        column: 'ID',
      ),
    ),
    'procEx': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEnchantProcDataProcEx,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellEffectOptionsValue20,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellEffectOptionsValue22,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellEffectOptionsValue23,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue8192,
          ),
        ),
      ],
    ),
  },
  'spell_group': {
    'spell_id': ColumnSemantics.conditional(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellGroupSpellId),
      dependsOn: ['spell_id'],
      branches: SpellGroupFieldSemantics.spellId,
    ),
  },
  'spell_group_stack_rules': {
    'group_id': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellGroupStackRuleGroupId,
      ),
      reference: ColumnReference(table: 'spell_group', column: 'id'),
    ),
    'stack_rule': ColumnSemantics.enumValues(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellGroupStackRuleStackRule,
      ),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellGroupStackRuleOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellGroupStackRuleOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellGroupStackRuleOptionsValue2,
        ),
        3: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellGroupStackRuleOptionsValue3,
        ),
        4: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellGroupStackRuleOptionsValue4,
        ),
      },
    ),
  },
  'spell_linked_spell': {
    'spell_effect': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellLinkedSpellSpellEffect,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_spell',
        column: 'ID',
        negativeMeaning: FoxyMessage.of(
          FoxyMessageId.metadataSpellSpellLinkedSpellSpellEffectNegativeMeaning,
        ),
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellLinkedSpellSpellEffectDescription,
      ),
    ),
    'spell_trigger': ColumnSemantics.reference(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellLinkedSpellSpellTrigger,
      ),
      reference: ColumnReference(
        table: 'foxy.dbc_spell',
        column: 'ID',
        negativeMeaning: FoxyMessage.of(
          FoxyMessageId
              .metadataSpellSpellLinkedSpellSpellTriggerNegativeMeaning,
        ),
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellLinkedSpellSpellTriggerDescription,
      ),
    ),
    'type': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellLinkedSpellType),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellLinkedTypeOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellLinkedTypeOptionsValue1,
        ),
        2: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellLinkedTypeOptionsValue2,
        ),
      },
    ),
  },
  'spell_proc': {
    'AttributesMask': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellProcAttributesMask),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcAttributesMaskOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcAttributesMaskOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcAttributesMaskOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcAttributesMaskOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcAttributesMaskOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcAttributesMaskOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcAttributesMaskOptionsValue256,
          ),
        ),
      ],
    ),
    'Chance': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellProcChance),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellProcChanceDescription2,
      ),
    ),
    'Charges': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellProcCharges),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataSpellSpellProcChargesSpecialValues2,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellProcChargesDescription2,
      ),
    ),
    'Cooldown': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellProcCooldown),
      specialValues: {
        0: FoxyMessage.of(
          FoxyMessageId.metadataSpellSpellProcCooldownSpecialValues,
        ),
      },
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellProcCooldownDescription,
      ),
    ),
    'DisableEffectsMask': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellProcDisableEffectsMask,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellProcDisableEffectsMaskOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellProcDisableEffectsMaskOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId
                .gameSpellFlagsSpellProcDisableEffectsMaskOptionsValue4,
          ),
        ),
      ],
    ),
    'HitMask': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellEnchantProcDataProcEx,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellEffectOptionsValue20,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellEffectOptionsValue22,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellEffectOptionsValue23,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcHitMaskOptionsValue8192,
          ),
        ),
      ],
    ),
    'ProcFlags': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellProcTypeMask),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcFlagsOptionsValue16777216,
          ),
        ),
      ],
    ),
    'ProcsPerMinute': ColumnSemantics.number(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellProcProcsPerMinute),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellProcProcsPerMinuteDescription,
      ),
    ),
    'SchoolMask': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataCreatureCreatureImmunitySchoolMask,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsPhysical),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsHoly),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsFire),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsNature),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsFrost),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsShadow),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(FoxyMessageId.gameGlossarySchoolsArcane),
        ),
      ],
    ),
    'SpellFamilyMask0': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellProcSpellFamilyMask0,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2147483648,
          ),
        ),
      ],
    ),
    'SpellFamilyMask1': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellProcSpellFamilyMask1,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2147483648,
          ),
        ),
      ],
    ),
    'SpellFamilyMask2': ColumnSemantics.flags(
      label: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellProcSpellFamilyMask2,
      ),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4,
          ),
        ),
        ColumnFlag(
          value: 8,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8,
          ),
        ),
        ColumnFlag(
          value: 16,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16,
          ),
        ),
        ColumnFlag(
          value: 32,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32,
          ),
        ),
        ColumnFlag(
          value: 64,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue64,
          ),
        ),
        ColumnFlag(
          value: 128,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue128,
          ),
        ),
        ColumnFlag(
          value: 256,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue256,
          ),
        ),
        ColumnFlag(
          value: 512,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue512,
          ),
        ),
        ColumnFlag(
          value: 1024,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1024,
          ),
        ),
        ColumnFlag(
          value: 2048,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2048,
          ),
        ),
        ColumnFlag(
          value: 4096,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4096,
          ),
        ),
        ColumnFlag(
          value: 8192,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8192,
          ),
        ),
        ColumnFlag(
          value: 16384,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16384,
          ),
        ),
        ColumnFlag(
          value: 32768,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue32768,
          ),
        ),
        ColumnFlag(
          value: 65536,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue65536,
          ),
        ),
        ColumnFlag(
          value: 131072,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue131072,
          ),
        ),
        ColumnFlag(
          value: 262144,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue262144,
          ),
        ),
        ColumnFlag(
          value: 524288,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue524288,
          ),
        ),
        ColumnFlag(
          value: 1048576,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1048576,
          ),
        ),
        ColumnFlag(
          value: 2097152,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2097152,
          ),
        ),
        ColumnFlag(
          value: 4194304,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue4194304,
          ),
        ),
        ColumnFlag(
          value: 8388608,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue8388608,
          ),
        ),
        ColumnFlag(
          value: 16777216,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue16777216,
          ),
        ),
        ColumnFlag(
          value: 33554432,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue33554432,
          ),
        ),
        ColumnFlag(
          value: 67108864,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue67108864,
          ),
        ),
        ColumnFlag(
          value: 134217728,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue134217728,
          ),
        ),
        ColumnFlag(
          value: 268435456,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue268435456,
          ),
        ),
        ColumnFlag(
          value: 536870912,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue536870912,
          ),
        ),
        ColumnFlag(
          value: 1073741824,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue1073741824,
          ),
        ),
        ColumnFlag(
          value: 2147483648,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellClassMaskBitsValue2147483648,
          ),
        ),
      ],
    ),
    'SpellFamilyName': ColumnSemantics.enumValues(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellSpellClassSet),
      values: {
        0: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellFamilyNameOptionsValue0,
        ),
        1: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellFamilyNameOptionsValue1,
        ),
        3: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesMage),
        4: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesWarrior),
        5: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesWarlock),
        6: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesPriest),
        7: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesDruid),
        8: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesRogue),
        9: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesHunter),
        10: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesPaladin),
        11: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesShaman),
        12: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellFamilyNameOptionsValue12,
        ),
        13: FoxyMessage.of(FoxyMessageId.gameSpellEnumsPotion),
        15: FoxyMessage.of(FoxyMessageId.gameGlossaryClassesDeathKnight),
        17: FoxyMessage.of(
          FoxyMessageId.gameSpellEnumsSpellImplicitTargetOptionsValue5,
        ),
      },
    ),
    'SpellId': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataMenuSpellTitle),
      reference: ColumnReference(
        table: 'foxy.dbc_spell',
        column: 'ID',
        negativeMeaning: FoxyMessage.of(
          FoxyMessageId.metadataSpellSpellProcSpellIdNegativeMeaning,
        ),
      ),
      description: FoxyMessage.of(
        FoxyMessageId.metadataSpellSpellProcSpellIdDescription,
      ),
    ),
    'SpellPhaseMask': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellProcSpellPhaseMask),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcPhaseMaskOptionsValue1,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcPhaseMaskOptionsValue2,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcPhaseMaskOptionsValue4,
          ),
        ),
      ],
    ),
    'SpellTypeMask': ColumnSemantics.flags(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellProcSpellTypeMask),
      flags: [
        ColumnFlag(
          value: 1,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellModOpOptionsValue0,
          ),
        ),
        ColumnFlag(
          value: 2,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellEffectOptionsValue10,
          ),
        ),
        ColumnFlag(
          value: 4,
          label: FoxyMessage.of(
            FoxyMessageId.gameSpellFlagsSpellProcTypeMaskOptionsValue4,
          ),
        ),
      ],
    ),
  },
  'spell_ranks': {
    'first_spell_id': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellRankFirstSpellId),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
    'spell_id': ColumnSemantics.reference(
      label: FoxyMessage.of(FoxyMessageId.metadataSpellSpellRankSpellId),
      reference: ColumnReference(table: 'foxy.dbc_spell', column: 'ID'),
    ),
  },
};
