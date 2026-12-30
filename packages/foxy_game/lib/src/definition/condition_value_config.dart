import 'package:foxy_game/src/definition/condition_types.dart';
import 'package:foxy_game/src/definition/creature_enums.dart';
import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_game/src/definition/integer_field_spec.dart';
import 'package:foxy_game/src/definition/spell_enums.dart';
import 'package:foxy_i18n/message.dart';

class ConditionValueConfig {
  static final conditionAuraTypeOptions = Map<int, FoxyMessage>.unmodifiable(
    Map<int, FoxyMessage>.from(SpellEnums.spellAuraTypeOptions)..remove(0),
  );
  static const _unused = IntegerNumberFieldSpec<ConditionValueReference>(
    FoxyConstMessages.gameConditionFieldsUnused,
  );
  static const _value2Variants = {
    31: _objectEntryConfig,
    42: _standStateConfig,
  };
  static const conditionUnitStateFlags = <FlagItem>[
    FlagItem(
      0x00000001,
      FoxyConstMessages
          .gameConditionValuesAchievementCriteriaTypeOptionsValue17,
    ),
    FlagItem(
      0x00000002,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyConstMessages.gameConditionValuesConditionTypeOptionsValue44,
    ),
    FlagItem(
      0x00000008,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue32,
    ),
    FlagItem(
      0x00000080,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyConstMessages.gameConditionValuesConditionTypeOptionsValue46,
    ),
    FlagItem(
      0x00000200,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue512,
    ),
    FlagItem(
      0x00000400,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue1024,
    ),
    FlagItem(
      0x00000800,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue2048,
    ),
    FlagItem(
      0x00001000,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue4096,
    ),
    FlagItem(
      0x00002000,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue8192,
    ),
    FlagItem(
      0x00004000,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue16384,
    ),
    FlagItem(
      0x00008000,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue32768,
    ),
    FlagItem(
      0x00010000,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue65536,
    ),
    FlagItem(
      0x00020000,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue262144,
    ),
    FlagItem(
      0x00100000,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue16777216,
    ),
    FlagItem(
      0x02000000,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue33554432,
    ),
    FlagItem(
      0x04000000,
      FoxyConstMessages.gameConditionValuesConditionUnitStateFlagsValue67108864,
    ),
    FlagItem(
      0x08000000,
      FoxyConstMessages
          .gameConditionValuesConditionUnitStateFlagsValue134217728,
    ),
    FlagItem(
      0x10000000,
      FoxyConstMessages
          .gameConditionValuesConditionUnitStateFlagsValue268435456,
    ),
    FlagItem(
      0x20000000,
      FoxyConstMessages
          .gameConditionValuesConditionUnitStateFlagsValue536870912,
    ),
  ];
  static const conditionTargetOptions = <int, FoxyMessage>{
    0: FoxyConstMessages.gameConditionValuesConditionTargetOptionsValue0,
    1: FoxyConstMessages.gameConditionValuesConditionTargetOptionsValue1,
    2: FoxyConstMessages.gameConditionValuesConditionTargetOptionsValue2,
  };
  static const conditionSpawnMaskFlags = <FlagItem>[
    FlagItem(
      0x01,
      FoxyConstMessages.gameConditionValuesConditionSpawnMaskFlagsValue1,
    ),
    FlagItem(
      0x02,
      FoxyConstMessages.gameConditionValuesConditionSpawnMaskFlagsValue2,
    ),
    FlagItem(
      0x04,
      FoxyConstMessages.gameConditionValuesConditionSpawnMaskFlagsValue4,
    ),
    FlagItem(
      0x08,
      FoxyConstMessages.gameConditionValuesConditionSpawnMaskFlagsValue8,
    ),
  ];
  static const conditionReputationRankFlags = <FlagItem>[
    FlagItem(
      0x01,
      FoxyConstMessages.gameConditionValuesConditionReputationRankFlagsValue1,
    ),
    FlagItem(
      0x02,
      FoxyConstMessages.gameConditionValuesConditionReputationRankFlagsValue2,
    ),
    FlagItem(
      0x04,
      FoxyConstMessages.gameConditionValuesConditionReputationRankFlagsValue4,
    ),
    FlagItem(
      0x08,
      FoxyConstMessages.gameConditionValuesConditionReputationRankFlagsValue8,
    ),
    FlagItem(
      0x10,
      FoxyConstMessages.gameConditionValuesConditionReputationRankFlagsValue16,
    ),
    FlagItem(
      0x20,
      FoxyConstMessages.gameConditionValuesConditionReputationRankFlagsValue32,
    ),
    FlagItem(
      0x40,
      FoxyConstMessages.gameConditionValuesConditionReputationRankFlagsValue64,
    ),
    FlagItem(
      0x80,
      FoxyConstMessages.gameConditionValuesConditionReputationRankFlagsValue128,
    ),
  ];
  static const conditionRaceFlags = <FlagItem>[
    FlagItem(
      0x001,
      FoxyConstMessages.gameConditionValuesConditionRaceFlagsValue1,
    ),
    FlagItem(
      0x002,
      FoxyConstMessages.gameConditionValuesConditionRaceFlagsValue2,
    ),
    FlagItem(
      0x004,
      FoxyConstMessages.gameConditionValuesConditionRaceFlagsValue4,
    ),
    FlagItem(
      0x008,
      FoxyConstMessages.gameConditionValuesConditionRaceFlagsValue8,
    ),
    FlagItem(
      0x010,
      FoxyConstMessages.gameConditionValuesConditionRaceFlagsValue16,
    ),
    FlagItem(
      0x020,
      FoxyConstMessages.gameConditionValuesConditionRaceFlagsValue32,
    ),
    FlagItem(
      0x040,
      FoxyConstMessages.gameConditionValuesConditionRaceFlagsValue64,
    ),
    FlagItem(
      0x080,
      FoxyConstMessages.gameConditionValuesConditionRaceFlagsValue128,
    ),
    FlagItem(
      0x200,
      FoxyConstMessages.gameConditionValuesConditionRaceFlagsValue512,
    ),
    FlagItem(
      0x400,
      FoxyConstMessages.gameConditionValuesConditionRaceFlagsValue1024,
    ),
  ];
  static const conditionQuestStatusFlags = <FlagItem>[
    FlagItem(
      0x01,
      FoxyConstMessages.gameConditionValuesConditionTypeOptionsValue14,
    ),
    FlagItem(
      0x02,
      FoxyConstMessages.gameConditionValuesConditionQuestStatusFlagsValue2,
    ),
    FlagItem(
      0x08,
      FoxyConstMessages.gameConditionValuesConditionQuestStatusFlagsValue8,
    ),
    FlagItem(
      0x20,
      FoxyConstMessages.gameConditionValuesConditionQuestStatusFlagsValue32,
    ),
    FlagItem(
      0x40,
      FoxyConstMessages.gameConditionValuesConditionQuestStatusFlagsValue64,
    ),
  ];
  static const conditionPetTypeFlags = <FlagItem>[
    FlagItem(
      0x01,
      FoxyConstMessages.gameConditionValuesConditionPetTypeFlagsValue1,
    ),
    FlagItem(
      0x02,
      FoxyConstMessages.gameConditionValuesConditionPetTypeFlagsValue2,
    ),
  ];
  static const conditionObjectTypeMaskFlags = <FlagItem>[
    FlagItem(
      0x08,
      FoxyConstMessages.gameConditionValuesConditionObjectTypeMaskFlagsValue8,
    ),
    FlagItem(
      0x10,
      FoxyConstMessages.gameConditionValuesConditionObjectTypeMaskFlagsValue16,
    ),
    FlagItem(
      0x20,
      FoxyConstMessages.gameConditionValuesConditionObjectTypeMaskFlagsValue32,
    ),
    FlagItem(
      0x80,
      FoxyConstMessages.gameConditionValuesConditionObjectTypeMaskFlagsValue128,
    ),
  ];
  static const conditionDifficultyOptions = <int, FoxyMessage>{
    0: FoxyConstMessages.gameConditionValuesConditionSpawnMaskFlagsValue1,
    1: FoxyConstMessages.gameConditionValuesConditionSpawnMaskFlagsValue2,
    2: FoxyConstMessages.gameConditionValuesConditionDifficultyOptionsValue2,
    3: FoxyConstMessages.gameConditionValuesConditionSpawnMaskFlagsValue8,
  };
  static const conditionComparisonOptions = <int, FoxyMessage>{
    0: FoxyConstMessages.gameConditionValuesConditionComparisonOptionsValue0,
    1: FoxyConstMessages.gameConditionValuesConditionComparisonOptionsValue1,
    2: FoxyConstMessages.gameConditionValuesConditionComparisonOptionsValue2,
    3: FoxyConstMessages.gameConditionValuesConditionComparisonOptionsValue3,
    4: FoxyConstMessages.gameConditionValuesConditionComparisonOptionsValue4,
  };
  static const conditionClassFlags = <FlagItem>[
    FlagItem(
      0x001,
      FoxyConstMessages.gameConditionValuesConditionClassFlagsValue1,
    ),
    FlagItem(
      0x002,
      FoxyConstMessages.gameConditionValuesConditionClassFlagsValue2,
    ),
    FlagItem(
      0x004,
      FoxyConstMessages.gameConditionValuesConditionClassFlagsValue4,
    ),
    FlagItem(
      0x008,
      FoxyConstMessages.gameConditionValuesConditionClassFlagsValue8,
    ),
    FlagItem(
      0x010,
      FoxyConstMessages.gameConditionValuesConditionClassFlagsValue16,
    ),
    FlagItem(
      0x020,
      FoxyConstMessages.gameConditionValuesConditionClassFlagsValue32,
    ),
    FlagItem(
      0x040,
      FoxyConstMessages.gameConditionValuesConditionClassFlagsValue64,
    ),
    FlagItem(
      0x080,
      FoxyConstMessages.gameConditionValuesConditionClassFlagsValue128,
    ),
    FlagItem(
      0x100,
      FoxyConstMessages.gameConditionValuesConditionClassFlagsValue256,
    ),
    FlagItem(
      0x400,
      FoxyConstMessages.gameConditionValuesConditionClassFlagsValue1024,
    ),
  ];
  static const conditionBooleanOptions = <int, FoxyMessage>{
    0: FoxyConstMessages.gameConditionValuesConditionBooleanOptionsValue0,
    1: FoxyConstMessages.gameConditionValuesConditionBooleanOptionsValue1,
  };

  final IntegerFieldSpec<ConditionValueReference> value1;

  final IntegerFieldSpec<ConditionValueReference> value2;

  final IntegerFieldSpec<ConditionValueReference> value3;
  const ConditionValueConfig(this.value1, this.value2, this.value3);

  static ConditionValueConfig forType(int type, {int value1 = 0}) {
    if (type < 0) return const ConditionValueConfig(_unused, _unused, _unused);
    final variant = _value2Variants[type];
    if (variant != null) return variant(value1);
    return switch (type) {
      1 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsSpellId,
          reference: ConditionValueReference.spell,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsEffectIndex,
          options: {
            0: FoxyConstMessages.gameConditionValuesEffects0,
            1: FoxyConstMessages.gameConditionValuesEffects1,
            2: FoxyConstMessages.gameConditionValuesEffects2,
          },
        ),
      ),
      2 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsItemId,
          reference: ConditionValueReference.item,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsCount,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsIncludeBanks,
          options: ConditionValueConfig.conditionBooleanOptions,
        ),
      ),
      3 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsItemId,
          reference: ConditionValueReference.item,
        ),
      ),
      4 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsRegionalId,
          reference: ConditionValueReference.area,
        ),
      ),
      5 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsDD,
          reference: ConditionValueReference.faction,
        ),
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsHonourMask,
          flags: ConditionValueConfig.conditionReputationRankFlags,
        ),
      ),
      6 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsConditionTypeOptionsValue6,
          options: {
            469: FoxyConstMessages
                .gameConditionValuesAchievementFactionOptionsValue1,
            67: FoxyConstMessages
                .gameConditionValuesAchievementFactionOptionsValue0,
          },
        ),
      ),
      7 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsSkillsLineId,
          reference: ConditionValueReference.skill,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsSkillValue,
        ),
      ),
      8 || 9 || 14 || 28 || 43 || 101 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsQuestId,
          reference: ConditionValueReference.quest,
        ),
      ),
      10 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsMinimumDrunkenState,
          options: {
            0: FoxyConstMessages.gameConditionValuesWakeUp,
            1: FoxyConstMessages.gameConditionValuesXiaojun,
            2: FoxyConstMessages.gameConditionValuesDrunk,
            3: FoxyConstMessages.gameConditionValuesBoom,
          },
        ),
      ),
      11 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsStateOfTheWorldId,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsValue,
        ),
      ),
      12 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsGameEventId,
        ),
      ),
      13 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsDataEntry,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsExpectations,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsTypeOfInstanceInformation,
          options: {
            0: FoxyConstMessages.gameConditionValuesData,
            1: FoxyConstMessages.gameConditionValuesGuidData,
            2: FoxyConstMessages.gameConditionValuesChiefSStatus,
            3: FoxyConstMessages.gameConditionValuesLabel64BitData,
          },
        ),
      ),
      15 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsClassMask,
          flags: ConditionValueConfig.conditionClassFlags,
        ),
      ),
      16 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsRaceMask,
          flags: ConditionValueConfig.conditionRaceFlags,
        ),
      ),
      17 || 39 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsAchievementsId,
          reference: ConditionValueReference.achievement,
        ),
      ),
      18 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsDesignationId,
          reference: ConditionValueReference.title,
        ),
      ),
      19 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsGenerateModeMask,
          flags: ConditionValueConfig.conditionSpawnMaskFlags,
        ),
      ),
      20 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsConditionTypeOptionsValue20,
          options: {
            0: FoxyConstMessages.gameConditionValuesMen,
            1: FoxyConstMessages.gameConditionValuesFemale,
          },
        ),
      ),
      21 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsUnitStateMask,
          flags: ConditionValueConfig.conditionUnitStateFlags,
        ),
      ),
      22 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsMapId,
          reference: ConditionValueReference.map,
        ),
      ),
      23 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsSubsectionId,
          reference: ConditionValueReference.area,
        ),
      ),
      24 => _config(
        IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsConditionTypeOptionsValue24,
          options: {
            for (final entry in CreatureEnums.creatureTypeOptions.entries)
              if (entry.key != 0) entry.key: entry.value,
          },
        ),
      ),
      25 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsSpellId,
          reference: ConditionValueReference.spell,
        ),
      ),
      26 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsConditionTypeOptionsValue26,
        ),
      ),
      27 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsConditionTypeOptionsValue27,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsComparisonType,
          options: ConditionValueConfig.conditionComparisonOptions,
        ),
      ),
      29 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsCreatureId,
          reference: ConditionValueReference.creature,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsSearchDistance,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsSearchForDeadCreatures,
          options: ConditionValueConfig.conditionBooleanOptions,
        ),
      ),
      30 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsGameObjectId,
          reference: ConditionValueReference.gameObject,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsSearchDistance,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsObjectStatus,
          options: {
            0: FoxyConstMessages.gameConditionValuesDoNotCheck,
            1: FoxyConstMessages.gameConditionValuesReady,
            2: FoxyConstMessages.gameConditionValuesReady2,
          },
        ),
      ),
      32 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsObjectTypeMask,
          flags: ConditionValueConfig.conditionObjectTypeMaskFlags,
        ),
      ),
      33 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsAnotherConditionTarget,
          options: ConditionValueConfig.conditionTargetOptions,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsRelationshipType,
          options: {
            0: FoxyConstMessages.gameConditionValuesSelf,
            1: FoxyConstMessages.gameConditionValuesTogether,
            2: FoxyConstMessages.gameConditionValuesTeamOrTeam,
            3: FoxyConstMessages.gameConditionValuesItSOwned,
            4: FoxyConstMessages.gameConditionValuesPassengersWithTheirGears,
            5: FoxyConstMessages.gameConditionValuesCreatedBy,
          },
        ),
      ),
      34 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsAnotherConditionTarget,
          options: ConditionValueConfig.conditionTargetOptions,
        ),
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsResponseLevelMask,
          flags: ConditionValueConfig.conditionReputationRankFlags,
        ),
      ),
      35 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsAnotherConditionTarget,
          options: ConditionValueConfig.conditionTargetOptions,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsConditionTypeOptionsValue35,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsComparisonType,
          options: ConditionValueConfig.conditionComparisonOptions,
        ),
      ),
      36 ||
      40 ||
      44 ||
      46 ||
      106 => const ConditionValueConfig(_unused, _unused, _unused),
      37 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsConditionTypeOptionsValue37,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsComparisonType,
          options: ConditionValueConfig.conditionComparisonOptions,
        ),
      ),
      38 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsConditionTypeOptionsValue38,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsComparisonType,
          options: ConditionValueConfig.conditionComparisonOptions,
        ),
      ),
      45 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsPetTypeMask,
          flags: ConditionValueConfig.conditionPetTypeFlags,
        ),
      ),
      47 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsQuestId,
          reference: ConditionValueReference.quest,
        ),
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsTaskStateMask,
          flags: ConditionValueConfig.conditionQuestStatusFlags,
        ),
      ),
      48 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsQuestId,
          reference: ConditionValueReference.quest,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsTargetIndex,
          options: {
            0: FoxyConstMessages
                .gameConditionValuesConditionTargetOptionsValue0,
            1: FoxyConstMessages
                .gameConditionValuesConditionTargetOptionsValue1,
            2: FoxyConstMessages
                .gameConditionValuesConditionTargetOptionsValue2,
            3: FoxyConstMessages.gameConditionValuesObjective3,
          },
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsTargetCount,
        ),
      ),
      49 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsMapDifficulty,
          options: ConditionValueConfig.conditionDifficultyOptions,
        ),
      ),
      102 => _config(
        IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsHaloType,
          options: ConditionValueConfig.conditionAuraTypeOptions,
        ),
      ),
      103 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsWorldScriptId,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsStatus,
        ),
      ),
      104 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsAiDataId,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsExpectations,
        ),
      ),
      105 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsCheckCurrentDifficulty,
          options: ConditionValueConfig.conditionBooleanOptions,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsMapDifficulty,
          options: ConditionValueConfig.conditionDifficultyOptions,
        ),
      ),
      _ => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsParameters1,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsParameters2,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyConstMessages.gameConditionFieldsParameters3,
        ),
      ),
    };
  }

  static bool isUnused(IntegerFieldSpec<ConditionValueReference> spec) =>
      identical(spec, _unused);

  /// Enumerates the contexts that affect the requested parameter.
  static Iterable<({int type, int? value1})> parameterContexts({
    required bool forValue2,
  }) sync* {
    for (final type in ConditionTypes.conditionTypeOptions.keys) {
      final selector = forValue2 ? _value2Variants[type]?.call(0).value1 : null;
      if (selector is IntegerEnumFieldSpec<ConditionValueReference>) {
        for (final value1 in selector.options.keys) {
          yield (type: type, value1: value1);
        }
      } else {
        yield (type: type, value1: null);
      }
    }
  }

  static ConditionValueConfig _config(
    IntegerFieldSpec<ConditionValueReference> value1, [
    IntegerFieldSpec<ConditionValueReference> value2 = _unused,
    IntegerFieldSpec<ConditionValueReference> value3 = _unused,
  ]) => ConditionValueConfig(value1, value2, value3);

  static ConditionValueConfig _objectEntryConfig(int value1) => _config(
    const IntegerEnumFieldSpec<ConditionValueReference>(
      FoxyConstMessages.gameConditionFieldsObjectType,
      options: {
        3: FoxyConstMessages
            .gameConditionValuesConditionObjectTypeMaskFlagsValue8,
        4: FoxyConstMessages
            .gameConditionValuesConditionObjectTypeMaskFlagsValue16,
        5: FoxyConstMessages
            .gameConditionValuesConditionObjectTypeMaskFlagsValue32,
        7: FoxyConstMessages
            .gameConditionValuesConditionObjectTypeMaskFlagsValue128,
      },
    ),
    switch (value1) {
      3 => const IntegerReferenceFieldSpec<ConditionValueReference>(
        FoxyConstMessages.gameConditionFieldsObjectEntry,
        reference: ConditionValueReference.creature,
      ),
      5 => const IntegerReferenceFieldSpec<ConditionValueReference>(
        FoxyConstMessages.gameConditionFieldsObjectEntry,
        reference: ConditionValueReference.gameObject,
      ),
      _ => const IntegerNumberFieldSpec<ConditionValueReference>(
        FoxyConstMessages.gameConditionFieldsObjectEntry,
      ),
    },
    const IntegerNumberFieldSpec<ConditionValueReference>(
      FoxyConstMessages.gameConditionFieldsGeneratingAggravable,
    ),
  );

  static ConditionValueConfig _standStateConfig(int value1) => _config(
    const IntegerEnumFieldSpec<ConditionValueReference>(
      FoxyConstMessages.gameConditionFieldsStatusMode,
      options: {
        0: FoxyConstMessages.gameConditionValuesPrecisionStatus,
        1: FoxyConstMessages.gameConditionValuesStandUpSitDown,
      },
    ),
    IntegerEnumFieldSpec<ConditionValueReference>(
      FoxyConstMessages.gameConditionFieldsConditionTypeOptionsValue42,
      options: value1 == 0
          ? const {
              0: FoxyConstMessages.gameConditionValuesStandUp,
              1: FoxyConstMessages.gameConditionValuesSitDown,
              2: FoxyConstMessages.gameConditionValuesTheChair,
              3: FoxyConstMessages.gameConditionValuesSleep,
              4: FoxyConstMessages.gameConditionValuesLowChair,
              5: FoxyConstMessages.gameConditionValuesTheChair2,
              6: FoxyConstMessages.gameConditionValuesHighChair,
              7: FoxyConstMessages
                  .gameConditionValuesAchievementCriteriaTypeOptionsValue17,
              8: FoxyConstMessages.gameConditionValuesOnYourKnees,
              9: FoxyConstMessages.gameConditionValuesIlluminati,
            }
          : const {
              0: FoxyConstMessages.gameConditionValuesAnyStandUp,
              1: FoxyConstMessages.gameConditionValuesSitDownSitDown,
            },
    ),
  );
}

enum ConditionValueReference {
  achievement,
  area,
  creature,
  faction,
  gameObject,
  item,
  map,
  quest,
  skill,
  spell,
  title,
}
