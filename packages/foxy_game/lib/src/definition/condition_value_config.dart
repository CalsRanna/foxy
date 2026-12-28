import 'package:foxy_game/game_defaults.dart';
import 'package:foxy_game/src/definition/condition_types.dart';
import 'package:foxy_game/src/definition/creature_enums.dart';
import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_game/src/definition/integer_field_spec.dart';
import 'package:foxy_game/src/definition/spell_enums.dart';

class ConditionValueConfig {
  static final conditionAuraTypeOptions = Map<int, String>.unmodifiable(
    Map<int, String>.from(SpellEnums.spellAuraTypeOptions)..remove(0),
  );
  static const _unused = IntegerNumberFieldSpec<ConditionValueReference>(
    GameDefaults.definitionsConditionValueConfigUnused,
  );
  static const _value2Variants = {
    31: _objectEntryConfig,
    42: _standStateConfig,
  };
  static const conditionUnitStateFlags = <FlagItem>[
    FlagItem(
      0x00000001,
      GameDefaults
          .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue17,
    ),
    FlagItem(
      0x00000002,
      GameDefaults.definitionsConditionValueConfigConditionUnitStateFlagsValue2,
    ),
    FlagItem(
      0x00000004,
      GameDefaults.definitionsConditionTypesConditionTypeOptionsValue44,
    ),
    FlagItem(
      0x00000008,
      GameDefaults.definitionsConditionValueConfigConditionUnitStateFlagsValue8,
    ),
    FlagItem(
      0x00000010,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue16,
    ),
    FlagItem(
      0x00000020,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue32,
    ),
    FlagItem(
      0x00000080,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue128,
    ),
    FlagItem(
      0x00000100,
      GameDefaults.definitionsConditionTypesConditionTypeOptionsValue46,
    ),
    FlagItem(
      0x00000200,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue512,
    ),
    FlagItem(
      0x00000400,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue1024,
    ),
    FlagItem(
      0x00000800,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue2048,
    ),
    FlagItem(
      0x00001000,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue4096,
    ),
    FlagItem(
      0x00002000,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue8192,
    ),
    FlagItem(
      0x00004000,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue16384,
    ),
    FlagItem(
      0x00008000,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue32768,
    ),
    FlagItem(
      0x00010000,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue65536,
    ),
    FlagItem(
      0x00020000,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue131072,
    ),
    FlagItem(
      0x00040000,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue262144,
    ),
    FlagItem(
      0x00100000,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue1048576,
    ),
    FlagItem(
      0x00200000,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue2097152,
    ),
    FlagItem(
      0x00400000,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue4194304,
    ),
    FlagItem(
      0x00800000,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue8388608,
    ),
    FlagItem(
      0x01000000,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue16777216,
    ),
    FlagItem(
      0x02000000,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue33554432,
    ),
    FlagItem(
      0x04000000,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue67108864,
    ),
    FlagItem(
      0x08000000,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue134217728,
    ),
    FlagItem(
      0x10000000,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue268435456,
    ),
    FlagItem(
      0x20000000,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue536870912,
    ),
  ];
  static const conditionTargetOptions = <int, String>{
    0: GameDefaults.definitionsConditionSourceTypesConditionTargetOptionsValue0,
    1: GameDefaults.definitionsConditionSourceTypesConditionTargetOptionsValue1,
    2: GameDefaults.definitionsConditionSourceTypesConditionTargetOptionsValue2,
  };
  static const conditionSpawnMaskFlags = <FlagItem>[
    FlagItem(
      0x01,
      GameDefaults.definitionsConditionValueConfigConditionSpawnMaskFlagsValue1,
    ),
    FlagItem(
      0x02,
      GameDefaults.definitionsConditionValueConfigConditionSpawnMaskFlagsValue2,
    ),
    FlagItem(
      0x04,
      GameDefaults.definitionsConditionValueConfigConditionSpawnMaskFlagsValue4,
    ),
    FlagItem(
      0x08,
      GameDefaults.definitionsConditionValueConfigConditionSpawnMaskFlagsValue8,
    ),
  ];
  static const conditionReputationRankFlags = <FlagItem>[
    FlagItem(
      0x01,
      GameDefaults
          .definitionsConditionValueConfigConditionReputationRankFlagsValue1,
    ),
    FlagItem(
      0x02,
      GameDefaults
          .definitionsConditionValueConfigConditionReputationRankFlagsValue2,
    ),
    FlagItem(
      0x04,
      GameDefaults
          .definitionsConditionValueConfigConditionReputationRankFlagsValue4,
    ),
    FlagItem(
      0x08,
      GameDefaults
          .definitionsConditionValueConfigConditionReputationRankFlagsValue8,
    ),
    FlagItem(
      0x10,
      GameDefaults
          .definitionsConditionValueConfigConditionReputationRankFlagsValue16,
    ),
    FlagItem(
      0x20,
      GameDefaults
          .definitionsConditionValueConfigConditionReputationRankFlagsValue32,
    ),
    FlagItem(
      0x40,
      GameDefaults
          .definitionsConditionValueConfigConditionReputationRankFlagsValue64,
    ),
    FlagItem(
      0x80,
      GameDefaults
          .definitionsConditionValueConfigConditionReputationRankFlagsValue128,
    ),
  ];
  static const conditionRaceFlags = <FlagItem>[
    FlagItem(
      0x001,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue1,
    ),
    FlagItem(
      0x002,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue2,
    ),
    FlagItem(
      0x004,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue4,
    ),
    FlagItem(
      0x008,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue8,
    ),
    FlagItem(
      0x010,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue16,
    ),
    FlagItem(
      0x020,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue32,
    ),
    FlagItem(
      0x040,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue64,
    ),
    FlagItem(
      0x080,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue128,
    ),
    FlagItem(
      0x200,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue512,
    ),
    FlagItem(
      0x400,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue1024,
    ),
  ];
  static const conditionQuestStatusFlags = <FlagItem>[
    FlagItem(
      0x01,
      GameDefaults.definitionsConditionTypesConditionTypeOptionsValue14,
    ),
    FlagItem(
      0x02,
      GameDefaults
          .definitionsConditionValueConfigConditionQuestStatusFlagsValue2,
    ),
    FlagItem(
      0x08,
      GameDefaults
          .definitionsConditionValueConfigConditionQuestStatusFlagsValue8,
    ),
    FlagItem(
      0x20,
      GameDefaults
          .definitionsConditionValueConfigConditionQuestStatusFlagsValue32,
    ),
    FlagItem(
      0x40,
      GameDefaults
          .definitionsConditionValueConfigConditionQuestStatusFlagsValue64,
    ),
  ];
  static const conditionPetTypeFlags = <FlagItem>[
    FlagItem(
      0x01,
      GameDefaults.definitionsConditionValueConfigConditionPetTypeFlagsValue1,
    ),
    FlagItem(
      0x02,
      GameDefaults.definitionsConditionValueConfigConditionPetTypeFlagsValue2,
    ),
  ];
  static const conditionObjectTypeMaskFlags = <FlagItem>[
    FlagItem(
      0x08,
      GameDefaults
          .definitionsConditionValueConfigConditionObjectTypeMaskFlagsValue8,
    ),
    FlagItem(
      0x10,
      GameDefaults
          .definitionsConditionValueConfigConditionObjectTypeMaskFlagsValue16,
    ),
    FlagItem(
      0x20,
      GameDefaults
          .definitionsConditionValueConfigConditionObjectTypeMaskFlagsValue32,
    ),
    FlagItem(
      0x80,
      GameDefaults
          .definitionsConditionValueConfigConditionObjectTypeMaskFlagsValue128,
    ),
  ];
  static const conditionDifficultyOptions = <int, String>{
    0: GameDefaults
        .definitionsConditionValueConfigConditionSpawnMaskFlagsValue1,
    1: GameDefaults
        .definitionsConditionValueConfigConditionSpawnMaskFlagsValue2,
    2: GameDefaults
        .definitionsConditionValueConfigConditionDifficultyOptionsValue2,
    3: GameDefaults
        .definitionsConditionValueConfigConditionSpawnMaskFlagsValue8,
  };
  static const conditionComparisonOptions = <int, String>{
    0: GameDefaults
        .definitionsConditionValueConfigConditionComparisonOptionsValue0,
    1: GameDefaults
        .definitionsConditionValueConfigConditionComparisonOptionsValue1,
    2: GameDefaults
        .definitionsConditionValueConfigConditionComparisonOptionsValue2,
    3: GameDefaults
        .definitionsConditionValueConfigConditionComparisonOptionsValue3,
    4: GameDefaults
        .definitionsConditionValueConfigConditionComparisonOptionsValue4,
  };
  static const conditionClassFlags = <FlagItem>[
    FlagItem(
      0x001,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue1,
    ),
    FlagItem(
      0x002,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue2,
    ),
    FlagItem(
      0x004,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue4,
    ),
    FlagItem(
      0x008,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue8,
    ),
    FlagItem(
      0x010,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue16,
    ),
    FlagItem(
      0x020,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue32,
    ),
    FlagItem(
      0x040,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue64,
    ),
    FlagItem(
      0x080,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue128,
    ),
    FlagItem(
      0x100,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue256,
    ),
    FlagItem(
      0x400,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue1024,
    ),
  ];
  static const conditionBooleanOptions = <int, String>{
    0: GameDefaults
        .definitionsConditionValueConfigConditionBooleanOptionsValue0,
    1: GameDefaults
        .definitionsConditionValueConfigConditionBooleanOptionsValue1,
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
          GameDefaults.definitionsConditionValueConfigSpellId,
          reference: ConditionValueReference.spell,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigEffectIndex,
          options: {
            0: GameDefaults.definitionsConditionValueConfigEffects0,
            1: GameDefaults.definitionsConditionValueConfigEffects1,
            2: GameDefaults.definitionsConditionValueConfigEffects2,
          },
        ),
      ),
      2 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigItemId,
          reference: ConditionValueReference.item,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigCount,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigIncludeBanks,
          options: ConditionValueConfig.conditionBooleanOptions,
        ),
      ),
      3 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigItemId,
          reference: ConditionValueReference.item,
        ),
      ),
      4 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigRegionalId,
          reference: ConditionValueReference.area,
        ),
      ),
      5 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigDD,
          reference: ConditionValueReference.faction,
        ),
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigHonourMask,
          flags: ConditionValueConfig.conditionReputationRankFlags,
        ),
      ),
      6 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionTypesConditionTypeOptionsValue6,
          options: {
            469: GameDefaults
                .definitionsAchievementConstantsAchievementFactionOptionsValue1,
            67: GameDefaults
                .definitionsAchievementConstantsAchievementFactionOptionsValue0,
          },
        ),
      ),
      7 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigSkillsLineId,
          reference: ConditionValueReference.skill,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigSkillValue,
        ),
      ),
      8 || 9 || 14 || 28 || 43 || 101 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigQuestId,
          reference: ConditionValueReference.quest,
        ),
      ),
      10 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigMinimumDrunkenState,
          options: {
            0: GameDefaults.definitionsConditionValueConfigWakeUp,
            1: GameDefaults.definitionsConditionValueConfigXiaojun,
            2: GameDefaults.definitionsConditionValueConfigDrunk,
            3: GameDefaults.definitionsConditionValueConfigBoom,
          },
        ),
      ),
      11 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigStateOfTheWorldId,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigValue,
        ),
      ),
      12 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigGameEventId,
        ),
      ),
      13 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigDataEntry,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigExpectations,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigTypeOfInstanceInformation,
          options: {
            0: GameDefaults.definitionsConditionValueConfigData,
            1: GameDefaults.definitionsConditionValueConfigGuidData,
            2: GameDefaults.definitionsConditionValueConfigChiefSStatus,
            3: GameDefaults.definitionsConditionValueConfigLabel64BitData,
          },
        ),
      ),
      15 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigClassMask,
          flags: ConditionValueConfig.conditionClassFlags,
        ),
      ),
      16 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigRaceMask,
          flags: ConditionValueConfig.conditionRaceFlags,
        ),
      ),
      17 || 39 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigAchievementsId,
          reference: ConditionValueReference.achievement,
        ),
      ),
      18 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigDesignationId,
          reference: ConditionValueReference.title,
        ),
      ),
      19 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigGenerateModeMask,
          flags: ConditionValueConfig.conditionSpawnMaskFlags,
        ),
      ),
      20 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionTypesConditionTypeOptionsValue20,
          options: {
            0: GameDefaults.definitionsConditionValueConfigMen,
            1: GameDefaults.definitionsConditionValueConfigFemale,
          },
        ),
      ),
      21 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigUnitStateMask,
          flags: ConditionValueConfig.conditionUnitStateFlags,
        ),
      ),
      22 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigMapId,
          reference: ConditionValueReference.map,
        ),
      ),
      23 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigSubsectionId,
          reference: ConditionValueReference.area,
        ),
      ),
      24 => _config(
        IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionTypesConditionTypeOptionsValue24,
          options: {
            for (final entry in CreatureEnums.creatureTypeOptions.entries)
              if (entry.key != 0) entry.key: entry.value,
          },
        ),
      ),
      25 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigSpellId,
          reference: ConditionValueReference.spell,
        ),
      ),
      26 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionTypesConditionTypeOptionsValue26,
        ),
      ),
      27 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionTypesConditionTypeOptionsValue27,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigComparisonType,
          options: ConditionValueConfig.conditionComparisonOptions,
        ),
      ),
      29 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigCreatureId,
          reference: ConditionValueReference.creature,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigSearchDistance,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigSearchForDeadCreatures,
          options: ConditionValueConfig.conditionBooleanOptions,
        ),
      ),
      30 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigGameObjectId,
          reference: ConditionValueReference.gameObject,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigSearchDistance,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigObjectStatus,
          options: {
            0: GameDefaults.definitionsConditionValueConfigDoNotCheck,
            1: GameDefaults.definitionsConditionValueConfigReady,
            2: GameDefaults.definitionsConditionValueConfigReady2,
          },
        ),
      ),
      32 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigObjectTypeMask,
          flags: ConditionValueConfig.conditionObjectTypeMaskFlags,
        ),
      ),
      33 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigAnotherConditionTarget,
          options: ConditionValueConfig.conditionTargetOptions,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigRelationshipType,
          options: {
            0: GameDefaults.definitionsConditionValueConfigSelf,
            1: GameDefaults.definitionsConditionValueConfigTogether,
            2: GameDefaults.definitionsConditionValueConfigTeamOrTeam,
            3: GameDefaults.definitionsConditionValueConfigItSOwned,
            4: GameDefaults
                .definitionsConditionValueConfigPassengersWithTheirGears,
            5: GameDefaults.definitionsConditionValueConfigCreatedBy,
          },
        ),
      ),
      34 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigAnotherConditionTarget,
          options: ConditionValueConfig.conditionTargetOptions,
        ),
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigResponseLevelMask,
          flags: ConditionValueConfig.conditionReputationRankFlags,
        ),
      ),
      35 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigAnotherConditionTarget,
          options: ConditionValueConfig.conditionTargetOptions,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionTypesConditionTypeOptionsValue35,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigComparisonType,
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
          GameDefaults.definitionsConditionTypesConditionTypeOptionsValue37,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigComparisonType,
          options: ConditionValueConfig.conditionComparisonOptions,
        ),
      ),
      38 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionTypesConditionTypeOptionsValue38,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigComparisonType,
          options: ConditionValueConfig.conditionComparisonOptions,
        ),
      ),
      45 => _config(
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigPetTypeMask,
          flags: ConditionValueConfig.conditionPetTypeFlags,
        ),
      ),
      47 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigQuestId,
          reference: ConditionValueReference.quest,
        ),
        const IntegerFlagsFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigTaskStateMask,
          flags: ConditionValueConfig.conditionQuestStatusFlags,
        ),
      ),
      48 => _config(
        IntegerReferenceFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigQuestId,
          reference: ConditionValueReference.quest,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigTargetIndex,
          options: {
            0: GameDefaults
                .definitionsConditionSourceTypesConditionTargetOptionsValue0,
            1: GameDefaults
                .definitionsConditionSourceTypesConditionTargetOptionsValue1,
            2: GameDefaults
                .definitionsConditionSourceTypesConditionTargetOptionsValue2,
            3: GameDefaults.definitionsConditionValueConfigObjective3,
          },
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigTargetCount,
        ),
      ),
      49 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigMapDifficulty,
          options: ConditionValueConfig.conditionDifficultyOptions,
        ),
      ),
      102 => _config(
        IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigHaloType,
          options: ConditionValueConfig.conditionAuraTypeOptions,
        ),
      ),
      103 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigWorldScriptId,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigStatus,
        ),
      ),
      104 => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigAiDataId,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigExpectations,
        ),
      ),
      105 => _config(
        const IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigCheckCurrentDifficulty,
          options: ConditionValueConfig.conditionBooleanOptions,
        ),
        const IntegerEnumFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigMapDifficulty,
          options: ConditionValueConfig.conditionDifficultyOptions,
        ),
      ),
      _ => _config(
        const IntegerNumberFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigParameters1,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigParameters2,
        ),
        const IntegerNumberFieldSpec<ConditionValueReference>(
          GameDefaults.definitionsConditionValueConfigParameters3,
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
      GameDefaults.definitionsConditionValueConfigObjectType,
      options: {
        3: GameDefaults
            .definitionsConditionValueConfigConditionObjectTypeMaskFlagsValue8,
        4: GameDefaults
            .definitionsConditionValueConfigConditionObjectTypeMaskFlagsValue16,
        5: GameDefaults
            .definitionsConditionValueConfigConditionObjectTypeMaskFlagsValue32,
        7: GameDefaults
            .definitionsConditionValueConfigConditionObjectTypeMaskFlagsValue128,
      },
    ),
    switch (value1) {
      3 => const IntegerReferenceFieldSpec<ConditionValueReference>(
        GameDefaults.definitionsConditionValueConfigObjectEntry,
        reference: ConditionValueReference.creature,
      ),
      5 => const IntegerReferenceFieldSpec<ConditionValueReference>(
        GameDefaults.definitionsConditionValueConfigObjectEntry,
        reference: ConditionValueReference.gameObject,
      ),
      _ => const IntegerNumberFieldSpec<ConditionValueReference>(
        GameDefaults.definitionsConditionValueConfigObjectEntry,
      ),
    },
    const IntegerNumberFieldSpec<ConditionValueReference>(
      GameDefaults.definitionsConditionValueConfigGeneratingAggravable,
    ),
  );

  static ConditionValueConfig _standStateConfig(int value1) => _config(
    const IntegerEnumFieldSpec<ConditionValueReference>(
      GameDefaults.definitionsConditionValueConfigStatusMode,
      options: {
        0: GameDefaults.definitionsConditionValueConfigPrecisionStatus,
        1: GameDefaults.definitionsConditionValueConfigStandUpSitDown,
      },
    ),
    IntegerEnumFieldSpec<ConditionValueReference>(
      GameDefaults.definitionsConditionTypesConditionTypeOptionsValue42,
      options: value1 == 0
          ? const {
              0: GameDefaults.definitionsConditionValueConfigStandUp,
              1: GameDefaults.definitionsConditionValueConfigSitDown,
              2: GameDefaults.definitionsConditionValueConfigTheChair,
              3: GameDefaults.definitionsConditionValueConfigSleep,
              4: GameDefaults.definitionsConditionValueConfigLowChair,
              5: GameDefaults.definitionsConditionValueConfigTheChair2,
              6: GameDefaults.definitionsConditionValueConfigHighChair,
              7: GameDefaults
                  .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue17,
              8: GameDefaults.definitionsConditionValueConfigOnYourKnees,
              9: GameDefaults.definitionsConditionValueConfigIlluminati,
            }
          : const {
              0: GameDefaults.definitionsConditionValueConfigAnyStandUp,
              1: GameDefaults.definitionsConditionValueConfigSitDownSitDown,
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
