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
    FoxyGameConditionMessages.fieldsUnused,
  );
  static const _value2Variants = {
    31: _objectEntryConfig,
    42: _standStateConfig,
  };
  static const conditionUnitStateFlags = <FlagItem>[
    FlagItem(
      0x00000001,
      FoxyGameConditionMessages.valuesAchievementCriteriaTypeOptionsValue17,
    ),
    FlagItem(
      0x00000002,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyGameConditionMessages.valuesConditionTypeOptionsValue44,
    ),
    FlagItem(
      0x00000008,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue32,
    ),
    FlagItem(
      0x00000080,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyGameConditionMessages.valuesConditionTypeOptionsValue46,
    ),
    FlagItem(
      0x00000200,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue512,
    ),
    FlagItem(
      0x00000400,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue1024,
    ),
    FlagItem(
      0x00000800,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue2048,
    ),
    FlagItem(
      0x00001000,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue4096,
    ),
    FlagItem(
      0x00002000,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue8192,
    ),
    FlagItem(
      0x00004000,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue16384,
    ),
    FlagItem(
      0x00008000,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue32768,
    ),
    FlagItem(
      0x00010000,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue65536,
    ),
    FlagItem(
      0x00020000,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue262144,
    ),
    FlagItem(
      0x00100000,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue16777216,
    ),
    FlagItem(
      0x02000000,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue33554432,
    ),
    FlagItem(
      0x04000000,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue67108864,
    ),
    FlagItem(
      0x08000000,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue134217728,
    ),
    FlagItem(
      0x10000000,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue268435456,
    ),
    FlagItem(
      0x20000000,
      FoxyGameConditionMessages.valuesConditionUnitStateFlagsValue536870912,
    ),
  ];
  static const conditionTargetOptions = <int, FoxyMessage>{
    0: FoxyGameConditionMessages.valuesConditionTargetOptionsValue0,
    1: FoxyGameConditionMessages.valuesConditionTargetOptionsValue1,
    2: FoxyGameConditionMessages.valuesConditionTargetOptionsValue2,
  };
  static const conditionSpawnMaskFlags = <FlagItem>[
    FlagItem(
      0x01,
      FoxyGameConditionMessages.valuesConditionSpawnMaskFlagsValue1,
    ),
    FlagItem(
      0x02,
      FoxyGameConditionMessages.valuesConditionSpawnMaskFlagsValue2,
    ),
    FlagItem(
      0x04,
      FoxyGameConditionMessages.valuesConditionSpawnMaskFlagsValue4,
    ),
    FlagItem(
      0x08,
      FoxyGameConditionMessages.valuesConditionSpawnMaskFlagsValue8,
    ),
  ];
  static const conditionReputationRankFlags = <FlagItem>[
    FlagItem(
      0x01,
      FoxyGameConditionMessages.valuesConditionReputationRankFlagsValue1,
    ),
    FlagItem(
      0x02,
      FoxyGameConditionMessages.valuesConditionReputationRankFlagsValue2,
    ),
    FlagItem(
      0x04,
      FoxyGameConditionMessages.valuesConditionReputationRankFlagsValue4,
    ),
    FlagItem(
      0x08,
      FoxyGameConditionMessages.valuesConditionReputationRankFlagsValue8,
    ),
    FlagItem(
      0x10,
      FoxyGameConditionMessages.valuesConditionReputationRankFlagsValue16,
    ),
    FlagItem(
      0x20,
      FoxyGameConditionMessages.valuesConditionReputationRankFlagsValue32,
    ),
    FlagItem(
      0x40,
      FoxyGameConditionMessages.valuesConditionReputationRankFlagsValue64,
    ),
    FlagItem(
      0x80,
      FoxyGameConditionMessages.valuesConditionReputationRankFlagsValue128,
    ),
  ];
  static const conditionRaceFlags = <FlagItem>[
    FlagItem(0x001, FoxyGameConditionMessages.valuesConditionRaceFlagsValue1),
    FlagItem(0x002, FoxyGameConditionMessages.valuesConditionRaceFlagsValue2),
    FlagItem(0x004, FoxyGameConditionMessages.valuesConditionRaceFlagsValue4),
    FlagItem(0x008, FoxyGameConditionMessages.valuesConditionRaceFlagsValue8),
    FlagItem(0x010, FoxyGameConditionMessages.valuesConditionRaceFlagsValue16),
    FlagItem(0x020, FoxyGameConditionMessages.valuesConditionRaceFlagsValue32),
    FlagItem(0x040, FoxyGameConditionMessages.valuesConditionRaceFlagsValue64),
    FlagItem(0x080, FoxyGameConditionMessages.valuesConditionRaceFlagsValue128),
    FlagItem(0x200, FoxyGameConditionMessages.valuesConditionRaceFlagsValue512),
    FlagItem(
      0x400,
      FoxyGameConditionMessages.valuesConditionRaceFlagsValue1024,
    ),
  ];
  static const conditionQuestStatusFlags = <FlagItem>[
    FlagItem(0x01, FoxyGameConditionMessages.valuesConditionTypeOptionsValue14),
    FlagItem(
      0x02,
      FoxyGameConditionMessages.valuesConditionQuestStatusFlagsValue2,
    ),
    FlagItem(
      0x08,
      FoxyGameConditionMessages.valuesConditionQuestStatusFlagsValue8,
    ),
    FlagItem(
      0x20,
      FoxyGameConditionMessages.valuesConditionQuestStatusFlagsValue32,
    ),
    FlagItem(
      0x40,
      FoxyGameConditionMessages.valuesConditionQuestStatusFlagsValue64,
    ),
  ];
  static const conditionPetTypeFlags = <FlagItem>[
    FlagItem(0x01, FoxyGameConditionMessages.valuesConditionPetTypeFlagsValue1),
    FlagItem(0x02, FoxyGameConditionMessages.valuesConditionPetTypeFlagsValue2),
  ];
  static const conditionObjectTypeMaskFlags = <FlagItem>[
    FlagItem(
      0x08,
      FoxyGameConditionMessages.valuesConditionObjectTypeMaskFlagsValue8,
    ),
    FlagItem(
      0x10,
      FoxyGameConditionMessages.valuesConditionObjectTypeMaskFlagsValue16,
    ),
    FlagItem(
      0x20,
      FoxyGameConditionMessages.valuesConditionObjectTypeMaskFlagsValue32,
    ),
    FlagItem(
      0x80,
      FoxyGameConditionMessages.valuesConditionObjectTypeMaskFlagsValue128,
    ),
  ];
  static const conditionDifficultyOptions = <int, FoxyMessage>{
    0: FoxyGameConditionMessages.valuesConditionSpawnMaskFlagsValue1,
    1: FoxyGameConditionMessages.valuesConditionSpawnMaskFlagsValue2,
    2: FoxyGameConditionMessages.valuesConditionDifficultyOptionsValue2,
    3: FoxyGameConditionMessages.valuesConditionSpawnMaskFlagsValue8,
  };
  static const conditionComparisonOptions = <int, FoxyMessage>{
    0: FoxyGameConditionMessages.valuesConditionComparisonOptionsValue0,
    1: FoxyGameConditionMessages.valuesConditionComparisonOptionsValue1,
    2: FoxyGameConditionMessages.valuesConditionComparisonOptionsValue2,
    3: FoxyGameConditionMessages.valuesConditionComparisonOptionsValue3,
    4: FoxyGameConditionMessages.valuesConditionComparisonOptionsValue4,
  };
  static const conditionClassFlags = <FlagItem>[
    FlagItem(0x001, FoxyGameConditionMessages.valuesConditionClassFlagsValue1),
    FlagItem(0x002, FoxyGameConditionMessages.valuesConditionClassFlagsValue2),
    FlagItem(0x004, FoxyGameConditionMessages.valuesConditionClassFlagsValue4),
    FlagItem(0x008, FoxyGameConditionMessages.valuesConditionClassFlagsValue8),
    FlagItem(0x010, FoxyGameConditionMessages.valuesConditionClassFlagsValue16),
    FlagItem(0x020, FoxyGameConditionMessages.valuesConditionClassFlagsValue32),
    FlagItem(0x040, FoxyGameConditionMessages.valuesConditionClassFlagsValue64),
    FlagItem(
      0x080,
      FoxyGameConditionMessages.valuesConditionClassFlagsValue128,
    ),
    FlagItem(
      0x100,
      FoxyGameConditionMessages.valuesConditionClassFlagsValue256,
    ),
    FlagItem(
      0x400,
      FoxyGameConditionMessages.valuesConditionClassFlagsValue1024,
    ),
  ];
  static const conditionBooleanOptions = <int, FoxyMessage>{
    0: FoxyGameConditionMessages.valuesConditionBooleanOptionsValue0,
    1: FoxyGameConditionMessages.valuesConditionBooleanOptionsValue1,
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
          FoxyGameConditionMessages.fieldsSpellId,
          reference: ConditionValueReference.spell,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsEffectIndex,
          options: {
            0: FoxyGameConditionMessages.valuesEffects0,
            1: FoxyGameConditionMessages.valuesEffects1,
            2: FoxyGameConditionMessages.valuesEffects2,
          },
        ),
      ),
      2 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsItemId,
          reference: ConditionValueReference.item,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsCount,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsIncludeBanks,
          options: ConditionValueConfig.conditionBooleanOptions,
        ),
      ),
      3 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsItemId,
          reference: ConditionValueReference.item,
        ),
      ),
      4 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsRegionalId,
          reference: ConditionValueReference.area,
        ),
      ),
      5 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsDD,
          reference: ConditionValueReference.faction,
        ),
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsHonourMask,
          flags: ConditionValueConfig.conditionReputationRankFlags,
        ),
      ),
      6 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsConditionTypeOptionsValue6,
          options: {
            469:
                FoxyGameConditionMessages.valuesAchievementFactionOptionsValue1,
            67: FoxyGameConditionMessages.valuesAchievementFactionOptionsValue0,
          },
        ),
      ),
      7 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsSkillsLineId,
          reference: ConditionValueReference.skill,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsSkillValue,
        ),
      ),
      8 || 9 || 14 || 28 || 43 || 101 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsQuestId,
          reference: ConditionValueReference.quest,
        ),
      ),
      10 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsMinimumDrunkenState,
          options: {
            0: FoxyGameConditionMessages.valuesWakeUp,
            1: FoxyGameConditionMessages.valuesXiaojun,
            2: FoxyGameConditionMessages.valuesDrunk,
            3: FoxyGameConditionMessages.valuesBoom,
          },
        ),
      ),
      11 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsStateOfTheWorldId,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsValue,
        ),
      ),
      12 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsGameEventId,
        ),
      ),
      13 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsDataEntry,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsExpectations,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsTypeOfInstanceInformation,
          options: {
            0: FoxyGameConditionMessages.valuesData,
            1: FoxyGameConditionMessages.valuesGuidData,
            2: FoxyGameConditionMessages.valuesChiefSStatus,
            3: FoxyGameConditionMessages.valuesLabel64BitData,
          },
        ),
      ),
      15 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsClassMask,
          flags: ConditionValueConfig.conditionClassFlags,
        ),
      ),
      16 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsRaceMask,
          flags: ConditionValueConfig.conditionRaceFlags,
        ),
      ),
      17 || 39 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsAchievementsId,
          reference: ConditionValueReference.achievement,
        ),
      ),
      18 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsDesignationId,
          reference: ConditionValueReference.title,
        ),
      ),
      19 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsGenerateModeMask,
          flags: ConditionValueConfig.conditionSpawnMaskFlags,
        ),
      ),
      20 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsConditionTypeOptionsValue20,
          options: {
            0: FoxyGameConditionMessages.valuesMen,
            1: FoxyGameConditionMessages.valuesFemale,
          },
        ),
      ),
      21 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsUnitStateMask,
          flags: ConditionValueConfig.conditionUnitStateFlags,
        ),
      ),
      22 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsMapId,
          reference: ConditionValueReference.map,
        ),
      ),
      23 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsSubsectionId,
          reference: ConditionValueReference.area,
        ),
      ),
      24 => _config(
        IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsConditionTypeOptionsValue24,
          options: {
            for (final entry in CreatureEnums.creatureTypeOptions.entries)
              if (entry.key != 0) entry.key: entry.value,
          },
        ),
      ),
      25 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsSpellId,
          reference: ConditionValueReference.spell,
        ),
      ),
      26 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsConditionTypeOptionsValue26,
        ),
      ),
      27 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsConditionTypeOptionsValue27,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsComparisonType,
          options: ConditionValueConfig.conditionComparisonOptions,
        ),
      ),
      29 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsCreatureId,
          reference: ConditionValueReference.creature,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsSearchDistance,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsSearchForDeadCreatures,
          options: ConditionValueConfig.conditionBooleanOptions,
        ),
      ),
      30 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsGameObjectId,
          reference: ConditionValueReference.gameObject,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsSearchDistance,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsObjectStatus,
          options: {
            0: FoxyGameConditionMessages.valuesDoNotCheck,
            1: FoxyGameConditionMessages.valuesReady,
            2: FoxyGameConditionMessages.valuesReady2,
          },
        ),
      ),
      32 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsObjectTypeMask,
          flags: ConditionValueConfig.conditionObjectTypeMaskFlags,
        ),
      ),
      33 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsAnotherConditionTarget,
          options: ConditionValueConfig.conditionTargetOptions,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsRelationshipType,
          options: {
            0: FoxyGameConditionMessages.valuesSelf,
            1: FoxyGameConditionMessages.valuesTogether,
            2: FoxyGameConditionMessages.valuesTeamOrTeam,
            3: FoxyGameConditionMessages.valuesItSOwned,
            4: FoxyGameConditionMessages.valuesPassengersWithTheirGears,
            5: FoxyGameConditionMessages.valuesCreatedBy,
          },
        ),
      ),
      34 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsAnotherConditionTarget,
          options: ConditionValueConfig.conditionTargetOptions,
        ),
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsResponseLevelMask,
          flags: ConditionValueConfig.conditionReputationRankFlags,
        ),
      ),
      35 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsAnotherConditionTarget,
          options: ConditionValueConfig.conditionTargetOptions,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsConditionTypeOptionsValue35,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsComparisonType,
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
          FoxyGameConditionMessages.fieldsConditionTypeOptionsValue37,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsComparisonType,
          options: ConditionValueConfig.conditionComparisonOptions,
        ),
      ),
      38 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsConditionTypeOptionsValue38,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsComparisonType,
          options: ConditionValueConfig.conditionComparisonOptions,
        ),
      ),
      45 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsPetTypeMask,
          flags: ConditionValueConfig.conditionPetTypeFlags,
        ),
      ),
      47 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsQuestId,
          reference: ConditionValueReference.quest,
        ),
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsTaskStateMask,
          flags: ConditionValueConfig.conditionQuestStatusFlags,
        ),
      ),
      48 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsQuestId,
          reference: ConditionValueReference.quest,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsTargetIndex,
          options: {
            0: FoxyGameConditionMessages.valuesConditionTargetOptionsValue0,
            1: FoxyGameConditionMessages.valuesConditionTargetOptionsValue1,
            2: FoxyGameConditionMessages.valuesConditionTargetOptionsValue2,
            3: FoxyGameConditionMessages.valuesObjective3,
          },
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsTargetCount,
        ),
      ),
      49 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsMapDifficulty,
          options: ConditionValueConfig.conditionDifficultyOptions,
        ),
      ),
      102 => _config(
        IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsHaloType,
          options: ConditionValueConfig.conditionAuraTypeOptions,
        ),
      ),
      103 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsWorldScriptId,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsStatus,
        ),
      ),
      104 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsAiDataId,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsExpectations,
        ),
      ),
      105 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsCheckCurrentDifficulty,
          options: ConditionValueConfig.conditionBooleanOptions,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsMapDifficulty,
          options: ConditionValueConfig.conditionDifficultyOptions,
        ),
      ),
      _ => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsParameters1,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsParameters2,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          FoxyGameConditionMessages.fieldsParameters3,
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
      FoxyGameConditionMessages.fieldsObjectType,
      options: {
        3: FoxyGameConditionMessages.valuesConditionObjectTypeMaskFlagsValue8,
        4: FoxyGameConditionMessages.valuesConditionObjectTypeMaskFlagsValue16,
        5: FoxyGameConditionMessages.valuesConditionObjectTypeMaskFlagsValue32,
        7: FoxyGameConditionMessages.valuesConditionObjectTypeMaskFlagsValue128,
      },
    ),
    switch (value1) {
      3 => const IntegerReferenceFieldSpec<ConditionValueReference>(
        FoxyGameConditionMessages.fieldsObjectEntry,
        reference: ConditionValueReference.creature,
      ),
      5 => const IntegerReferenceFieldSpec<ConditionValueReference>(
        FoxyGameConditionMessages.fieldsObjectEntry,
        reference: ConditionValueReference.gameObject,
      ),
      _ => const IntegerNumberFieldSpec<ConditionValueReference>(
        FoxyGameConditionMessages.fieldsObjectEntry,
      ),
    },
    const IntegerNumberFieldSpec<ConditionValueReference>(
      FoxyGameConditionMessages.fieldsGeneratingAggravable,
    ),
  );

  static ConditionValueConfig _standStateConfig(int value1) => _config(
    const IntegerEnumFieldSpec<ConditionValueReference>(
      FoxyGameConditionMessages.fieldsStatusMode,
      options: {
        0: FoxyGameConditionMessages.valuesPrecisionStatus,
        1: FoxyGameConditionMessages.valuesStandUpSitDown,
      },
    ),
    IntegerEnumFieldSpec<ConditionValueReference>(
      FoxyGameConditionMessages.fieldsConditionTypeOptionsValue42,
      options: value1 == 0
          ? const {
              0: FoxyGameConditionMessages.valuesStandUp,
              1: FoxyGameConditionMessages.valuesSitDown,
              2: FoxyGameConditionMessages.valuesTheChair,
              3: FoxyGameConditionMessages.valuesSleep,
              4: FoxyGameConditionMessages.valuesLowChair,
              5: FoxyGameConditionMessages.valuesTheChair2,
              6: FoxyGameConditionMessages.valuesHighChair,
              7: FoxyGameConditionMessages
                  .valuesAchievementCriteriaTypeOptionsValue17,
              8: FoxyGameConditionMessages.valuesOnYourKnees,
              9: FoxyGameConditionMessages.valuesIlluminati,
            }
          : const {
              0: FoxyGameConditionMessages.valuesAnyStandUp,
              1: FoxyGameConditionMessages.valuesSitDownSitDown,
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
