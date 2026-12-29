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
    FoxyMsg.gameConditionFieldsUnused,
  );
  static const _value2Variants = {
    31: _objectEntryConfig,
    42: _standStateConfig,
  };
  static const conditionUnitStateFlags = <FlagItem>[
    FlagItem(
      0x00000001,
      FoxyMsg.gameConditionValuesAchievementCriteriaTypeOptionsValue17,
    ),
    FlagItem(
      0x00000002,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyMsg.gameConditionValuesConditionTypeOptionsValue44,
    ),
    FlagItem(
      0x00000008,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue32,
    ),
    FlagItem(
      0x00000080,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyMsg.gameConditionValuesConditionTypeOptionsValue46,
    ),
    FlagItem(
      0x00000200,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue512,
    ),
    FlagItem(
      0x00000400,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue1024,
    ),
    FlagItem(
      0x00000800,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue2048,
    ),
    FlagItem(
      0x00001000,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue4096,
    ),
    FlagItem(
      0x00002000,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue8192,
    ),
    FlagItem(
      0x00004000,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue16384,
    ),
    FlagItem(
      0x00008000,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue32768,
    ),
    FlagItem(
      0x00010000,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue65536,
    ),
    FlagItem(
      0x00020000,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue262144,
    ),
    FlagItem(
      0x00100000,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue16777216,
    ),
    FlagItem(
      0x02000000,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue33554432,
    ),
    FlagItem(
      0x04000000,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue67108864,
    ),
    FlagItem(
      0x08000000,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue134217728,
    ),
    FlagItem(
      0x10000000,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue268435456,
    ),
    FlagItem(
      0x20000000,
      FoxyMsg.gameConditionValuesConditionUnitStateFlagsValue536870912,
    ),
  ];
  static const conditionTargetOptions = <int, FoxyMessage>{
    0: FoxyMsg.gameConditionValuesConditionTargetOptionsValue0,
    1: FoxyMsg.gameConditionValuesConditionTargetOptionsValue1,
    2: FoxyMsg.gameConditionValuesConditionTargetOptionsValue2,
  };
  static const conditionSpawnMaskFlags = <FlagItem>[
    FlagItem(0x01, FoxyMsg.gameConditionValuesConditionSpawnMaskFlagsValue1),
    FlagItem(0x02, FoxyMsg.gameConditionValuesConditionSpawnMaskFlagsValue2),
    FlagItem(0x04, FoxyMsg.gameConditionValuesConditionSpawnMaskFlagsValue4),
    FlagItem(0x08, FoxyMsg.gameConditionValuesConditionSpawnMaskFlagsValue8),
  ];
  static const conditionReputationRankFlags = <FlagItem>[
    FlagItem(
      0x01,
      FoxyMsg.gameConditionValuesConditionReputationRankFlagsValue1,
    ),
    FlagItem(
      0x02,
      FoxyMsg.gameConditionValuesConditionReputationRankFlagsValue2,
    ),
    FlagItem(
      0x04,
      FoxyMsg.gameConditionValuesConditionReputationRankFlagsValue4,
    ),
    FlagItem(
      0x08,
      FoxyMsg.gameConditionValuesConditionReputationRankFlagsValue8,
    ),
    FlagItem(
      0x10,
      FoxyMsg.gameConditionValuesConditionReputationRankFlagsValue16,
    ),
    FlagItem(
      0x20,
      FoxyMsg.gameConditionValuesConditionReputationRankFlagsValue32,
    ),
    FlagItem(
      0x40,
      FoxyMsg.gameConditionValuesConditionReputationRankFlagsValue64,
    ),
    FlagItem(
      0x80,
      FoxyMsg.gameConditionValuesConditionReputationRankFlagsValue128,
    ),
  ];
  static const conditionRaceFlags = <FlagItem>[
    FlagItem(0x001, FoxyMsg.gameConditionValuesConditionRaceFlagsValue1),
    FlagItem(0x002, FoxyMsg.gameConditionValuesConditionRaceFlagsValue2),
    FlagItem(0x004, FoxyMsg.gameConditionValuesConditionRaceFlagsValue4),
    FlagItem(0x008, FoxyMsg.gameConditionValuesConditionRaceFlagsValue8),
    FlagItem(0x010, FoxyMsg.gameConditionValuesConditionRaceFlagsValue16),
    FlagItem(0x020, FoxyMsg.gameConditionValuesConditionRaceFlagsValue32),
    FlagItem(0x040, FoxyMsg.gameConditionValuesConditionRaceFlagsValue64),
    FlagItem(0x080, FoxyMsg.gameConditionValuesConditionRaceFlagsValue128),
    FlagItem(0x200, FoxyMsg.gameConditionValuesConditionRaceFlagsValue512),
    FlagItem(0x400, FoxyMsg.gameConditionValuesConditionRaceFlagsValue1024),
  ];
  static const conditionQuestStatusFlags = <FlagItem>[
    FlagItem(0x01, FoxyMsg.gameConditionValuesConditionTypeOptionsValue14),
    FlagItem(0x02, FoxyMsg.gameConditionValuesConditionQuestStatusFlagsValue2),
    FlagItem(0x08, FoxyMsg.gameConditionValuesConditionQuestStatusFlagsValue8),
    FlagItem(0x20, FoxyMsg.gameConditionValuesConditionQuestStatusFlagsValue32),
    FlagItem(0x40, FoxyMsg.gameConditionValuesConditionQuestStatusFlagsValue64),
  ];
  static const conditionPetTypeFlags = <FlagItem>[
    FlagItem(0x01, FoxyMsg.gameConditionValuesConditionPetTypeFlagsValue1),
    FlagItem(0x02, FoxyMsg.gameConditionValuesConditionPetTypeFlagsValue2),
  ];
  static const conditionObjectTypeMaskFlags = <FlagItem>[
    FlagItem(
      0x08,
      FoxyMsg.gameConditionValuesConditionObjectTypeMaskFlagsValue8,
    ),
    FlagItem(
      0x10,
      FoxyMsg.gameConditionValuesConditionObjectTypeMaskFlagsValue16,
    ),
    FlagItem(
      0x20,
      FoxyMsg.gameConditionValuesConditionObjectTypeMaskFlagsValue32,
    ),
    FlagItem(
      0x80,
      FoxyMsg.gameConditionValuesConditionObjectTypeMaskFlagsValue128,
    ),
  ];
  static const conditionDifficultyOptions = <int, FoxyMessage>{
    0: FoxyMsg.gameConditionValuesConditionSpawnMaskFlagsValue1,
    1: FoxyMsg.gameConditionValuesConditionSpawnMaskFlagsValue2,
    2: FoxyMsg.gameConditionValuesConditionDifficultyOptionsValue2,
    3: FoxyMsg.gameConditionValuesConditionSpawnMaskFlagsValue8,
  };
  static const conditionComparisonOptions = <int, FoxyMessage>{
    0: FoxyMsg.gameConditionValuesConditionComparisonOptionsValue0,
    1: FoxyMsg.gameConditionValuesConditionComparisonOptionsValue1,
    2: FoxyMsg.gameConditionValuesConditionComparisonOptionsValue2,
    3: FoxyMsg.gameConditionValuesConditionComparisonOptionsValue3,
    4: FoxyMsg.gameConditionValuesConditionComparisonOptionsValue4,
  };
  static const conditionClassFlags = <FlagItem>[
    FlagItem(0x001, FoxyMsg.gameConditionValuesConditionClassFlagsValue1),
    FlagItem(0x002, FoxyMsg.gameConditionValuesConditionClassFlagsValue2),
    FlagItem(0x004, FoxyMsg.gameConditionValuesConditionClassFlagsValue4),
    FlagItem(0x008, FoxyMsg.gameConditionValuesConditionClassFlagsValue8),
    FlagItem(0x010, FoxyMsg.gameConditionValuesConditionClassFlagsValue16),
    FlagItem(0x020, FoxyMsg.gameConditionValuesConditionClassFlagsValue32),
    FlagItem(0x040, FoxyMsg.gameConditionValuesConditionClassFlagsValue64),
    FlagItem(0x080, FoxyMsg.gameConditionValuesConditionClassFlagsValue128),
    FlagItem(0x100, FoxyMsg.gameConditionValuesConditionClassFlagsValue256),
    FlagItem(0x400, FoxyMsg.gameConditionValuesConditionClassFlagsValue1024),
  ];
  static const conditionBooleanOptions = <int, FoxyMessage>{
    0: FoxyMsg.gameConditionValuesConditionBooleanOptionsValue0,
    1: FoxyMsg.gameConditionValuesConditionBooleanOptionsValue1,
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
          FoxyMsg.gameConditionFieldsSpellId,
          reference: ConditionValueReference.spell,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsEffectIndex,
          options: {
            0: FoxyMsg.gameConditionValuesEffects0,
            1: FoxyMsg.gameConditionValuesEffects1,
            2: FoxyMsg.gameConditionValuesEffects2,
          },
        ),
      ),
      2 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsItemId,
          reference: ConditionValueReference.item,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsCount,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsIncludeBanks,
          options: ConditionValueConfig.conditionBooleanOptions,
        ),
      ),
      3 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsItemId,
          reference: ConditionValueReference.item,
        ),
      ),
      4 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsRegionalId,
          reference: ConditionValueReference.area,
        ),
      ),
      5 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsDD,
          reference: ConditionValueReference.faction,
        ),
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsHonourMask,
          flags: ConditionValueConfig.conditionReputationRankFlags,
        ),
      ),
      6 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsConditionTypeOptionsValue6,
          options: {
            469: FoxyMsg.gameConditionValuesAchievementFactionOptionsValue1,
            67: FoxyMsg.gameConditionValuesAchievementFactionOptionsValue0,
          },
        ),
      ),
      7 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsSkillsLineId,
          reference: ConditionValueReference.skill,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsSkillValue,
        ),
      ),
      8 || 9 || 14 || 28 || 43 || 101 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsQuestId,
          reference: ConditionValueReference.quest,
        ),
      ),
      10 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsMinimumDrunkenState,
          options: {
            0: FoxyMsg.gameConditionValuesWakeUp,
            1: FoxyMsg.gameConditionValuesXiaojun,
            2: FoxyMsg.gameConditionValuesDrunk,
            3: FoxyMsg.gameConditionValuesBoom,
          },
        ),
      ),
      11 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsStateOfTheWorldId,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsValue,
        ),
      ),
      12 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsGameEventId,
        ),
      ),
      13 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsDataEntry,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsExpectations,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsTypeOfInstanceInformation,
          options: {
            0: FoxyMsg.gameConditionValuesData,
            1: FoxyMsg.gameConditionValuesGuidData,
            2: FoxyMsg.gameConditionValuesChiefSStatus,
            3: FoxyMsg.gameConditionValuesLabel64BitData,
          },
        ),
      ),
      15 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsClassMask,
          flags: ConditionValueConfig.conditionClassFlags,
        ),
      ),
      16 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsRaceMask,
          flags: ConditionValueConfig.conditionRaceFlags,
        ),
      ),
      17 || 39 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsAchievementsId,
          reference: ConditionValueReference.achievement,
        ),
      ),
      18 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsDesignationId,
          reference: ConditionValueReference.title,
        ),
      ),
      19 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsGenerateModeMask,
          flags: ConditionValueConfig.conditionSpawnMaskFlags,
        ),
      ),
      20 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsConditionTypeOptionsValue20,
          options: {
            0: FoxyMsg.gameConditionValuesMen,
            1: FoxyMsg.gameConditionValuesFemale,
          },
        ),
      ),
      21 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsUnitStateMask,
          flags: ConditionValueConfig.conditionUnitStateFlags,
        ),
      ),
      22 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsMapId,
          reference: ConditionValueReference.map,
        ),
      ),
      23 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsSubsectionId,
          reference: ConditionValueReference.area,
        ),
      ),
      24 => _config(
        IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsConditionTypeOptionsValue24,
          options: {
            for (final entry in CreatureEnums.creatureTypeOptions.entries)
              if (entry.key != 0) entry.key: entry.value,
          },
        ),
      ),
      25 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsSpellId,
          reference: ConditionValueReference.spell,
        ),
      ),
      26 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsConditionTypeOptionsValue26,
        ),
      ),
      27 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsConditionTypeOptionsValue27,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsComparisonType,
          options: ConditionValueConfig.conditionComparisonOptions,
        ),
      ),
      29 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsCreatureId,
          reference: ConditionValueReference.creature,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsSearchDistance,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsSearchForDeadCreatures,
          options: ConditionValueConfig.conditionBooleanOptions,
        ),
      ),
      30 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsGameObjectId,
          reference: ConditionValueReference.gameObject,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsSearchDistance,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsObjectStatus,
          options: {
            0: FoxyMsg.gameConditionValuesDoNotCheck,
            1: FoxyMsg.gameConditionValuesReady,
            2: FoxyMsg.gameConditionValuesReady2,
          },
        ),
      ),
      32 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsObjectTypeMask,
          flags: ConditionValueConfig.conditionObjectTypeMaskFlags,
        ),
      ),
      33 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsAnotherConditionTarget,
          options: ConditionValueConfig.conditionTargetOptions,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsRelationshipType,
          options: {
            0: FoxyMsg.gameConditionValuesSelf,
            1: FoxyMsg.gameConditionValuesTogether,
            2: FoxyMsg.gameConditionValuesTeamOrTeam,
            3: FoxyMsg.gameConditionValuesItSOwned,
            4: FoxyMsg.gameConditionValuesPassengersWithTheirGears,
            5: FoxyMsg.gameConditionValuesCreatedBy,
          },
        ),
      ),
      34 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsAnotherConditionTarget,
          options: ConditionValueConfig.conditionTargetOptions,
        ),
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsResponseLevelMask,
          flags: ConditionValueConfig.conditionReputationRankFlags,
        ),
      ),
      35 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsAnotherConditionTarget,
          options: ConditionValueConfig.conditionTargetOptions,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsConditionTypeOptionsValue35,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsComparisonType,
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
          FoxyMsg.gameConditionFieldsConditionTypeOptionsValue37,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsComparisonType,
          options: ConditionValueConfig.conditionComparisonOptions,
        ),
      ),
      38 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsConditionTypeOptionsValue38,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsComparisonType,
          options: ConditionValueConfig.conditionComparisonOptions,
        ),
      ),
      45 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsPetTypeMask,
          flags: ConditionValueConfig.conditionPetTypeFlags,
        ),
      ),
      47 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsQuestId,
          reference: ConditionValueReference.quest,
        ),
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsTaskStateMask,
          flags: ConditionValueConfig.conditionQuestStatusFlags,
        ),
      ),
      48 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsQuestId,
          reference: ConditionValueReference.quest,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsTargetIndex,
          options: {
            0: FoxyMsg.gameConditionValuesConditionTargetOptionsValue0,
            1: FoxyMsg.gameConditionValuesConditionTargetOptionsValue1,
            2: FoxyMsg.gameConditionValuesConditionTargetOptionsValue2,
            3: FoxyMsg.gameConditionValuesObjective3,
          },
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsTargetCount,
        ),
      ),
      49 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsMapDifficulty,
          options: ConditionValueConfig.conditionDifficultyOptions,
        ),
      ),
      102 => _config(
        IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsHaloType,
          options: ConditionValueConfig.conditionAuraTypeOptions,
        ),
      ),
      103 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsWorldScriptId,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsStatus,
        ),
      ),
      104 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsAiDataId,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsExpectations,
        ),
      ),
      105 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsCheckCurrentDifficulty,
          options: ConditionValueConfig.conditionBooleanOptions,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsMapDifficulty,
          options: ConditionValueConfig.conditionDifficultyOptions,
        ),
      ),
      _ => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsParameters1,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsParameters2,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyMsg.gameConditionFieldsParameters3,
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
      FoxyMsg.gameConditionFieldsObjectType,
      options: {
        3: FoxyMsg.gameConditionValuesConditionObjectTypeMaskFlagsValue8,
        4: FoxyMsg.gameConditionValuesConditionObjectTypeMaskFlagsValue16,
        5: FoxyMsg.gameConditionValuesConditionObjectTypeMaskFlagsValue32,
        7: FoxyMsg.gameConditionValuesConditionObjectTypeMaskFlagsValue128,
      },
    ),
    switch (value1) {
      3 => const IntegerReferenceFieldSpec<ConditionValueReference>(
        FoxyMsg.gameConditionFieldsObjectEntry,
        reference: ConditionValueReference.creature,
      ),
      5 => const IntegerReferenceFieldSpec<ConditionValueReference>(
        FoxyMsg.gameConditionFieldsObjectEntry,
        reference: ConditionValueReference.gameObject,
      ),
      _ => const IntegerNumberFieldSpec<ConditionValueReference>(
        FoxyMsg.gameConditionFieldsObjectEntry,
      ),
    },
    const IntegerNumberFieldSpec<ConditionValueReference>(
      FoxyMsg.gameConditionFieldsGeneratingAggravable,
    ),
  );

  static ConditionValueConfig _standStateConfig(int value1) => _config(
    const IntegerEnumFieldSpec<ConditionValueReference>(
      FoxyMsg.gameConditionFieldsStatusMode,
      options: {
        0: FoxyMsg.gameConditionValuesPrecisionStatus,
        1: FoxyMsg.gameConditionValuesStandUpSitDown,
      },
    ),
    IntegerEnumFieldSpec<ConditionValueReference>(
      FoxyMsg.gameConditionFieldsConditionTypeOptionsValue42,
      options: value1 == 0
          ? const {
              0: FoxyMsg.gameConditionValuesStandUp,
              1: FoxyMsg.gameConditionValuesSitDown,
              2: FoxyMsg.gameConditionValuesTheChair,
              3: FoxyMsg.gameConditionValuesSleep,
              4: FoxyMsg.gameConditionValuesLowChair,
              5: FoxyMsg.gameConditionValuesTheChair2,
              6: FoxyMsg.gameConditionValuesHighChair,
              7: FoxyMsg
                  .gameConditionValuesAchievementCriteriaTypeOptionsValue17,
              8: FoxyMsg.gameConditionValuesOnYourKnees,
              9: FoxyMsg.gameConditionValuesIlluminati,
            }
          : const {
              0: FoxyMsg.gameConditionValuesAnyStandUp,
              1: FoxyMsg.gameConditionValuesSitDownSitDown,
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
