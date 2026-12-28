import 'package:foxy_game/game_defaults.dart';
import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_game/src/definition/integer_field_spec.dart';

abstract final class GameObjectConstants {
  static const unusedGameObjectDataField =
      IntegerNumberFieldSpec<GameObjectDataReference>(
        GameDefaults.definitionsConditionValueConfigUnused,
      );

  /// GameObjectData.h::GOState
  static const stateOptions = <int, String>{
    0: GameDefaults.definitionsGameObjectConstantsStateOptionsValue0,
    1: GameDefaults.definitionsConditionValueConfigReady,
    2: GameDefaults.definitionsGameObjectConstantsStateOptionsValue2,
  };

  static const invisibilityTypeOptions = <int, String>{
    0: GameDefaults.definitionsGameObjectConstantsInvisibilityTypeOptionsValue0,
    1: GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue2,
    2: GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue4,
    3: GameDefaults.definitionsGameObjectConstantsInvisibilityTypeOptionsValue3,
    4: GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue524288,
    5: GameDefaults.definitionsGameObjectConstantsInvisibilityTypeOptionsValue5,
    6: GameDefaults.definitionsConditionValueConfigDrunk,
    7: GameDefaults.definitionsGameObjectConstantsInvisibilityTypeOptionsValue7,
    8: GameDefaults.definitionsGameObjectConstantsInvisibilityTypeOptionsValue8,
    9: GameDefaults.definitionsGameObjectConstantsInvisibilityTypeOptionsValue9,
    10: GameDefaults
        .definitionsGameObjectConstantsInvisibilityTypeOptionsValue10,
    11: GameDefaults
        .definitionsGameObjectConstantsInvisibilityTypeOptionsValue11,
  };

  /// `SharedDefines.h::GameobjectTypes`, 0..35 in 3.3.5a.
  static const gameObjectTypeOptions = <int, String>{
    0: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue0,
    1: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue1,
    2: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue2,
    3: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue3,
    4: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue4,
    5: GameDefaults.definitionsGameObjectConstantsInvisibilityTypeOptionsValue0,
    6: GameDefaults.definitionsGameObjectConstantsInvisibilityTypeOptionsValue3,
    7: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue7,
    8: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue8,
    9: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue9,
    10: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue10,
    11: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue11,
    12: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue12,
    13: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue13,
    14: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue14,
    15: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue15,
    16: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue16,
    17: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue17,
    18: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue18,
    19: GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue67108864,
    20: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue20,
    21: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue21,
    22: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue22,
    23: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue23,
    24: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue24,
    25: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue25,
    26: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue26,
    27: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue27,
    28: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue28,
    29: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue29,
    30: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue30,
    31: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue31,
    32: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue32,
    33: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue33,
    34: GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue8388608,
    35: GameDefaults.definitionsGameObjectConstantsGameObjectTypeOptionsValue35,
  };
  static const gameObjectTrapTypeOptions = <int, String>{
    0: GameDefaults
        .definitionsGameObjectConstantsGameObjectTrapTypeOptionsValue0,
    1: GameDefaults
        .definitionsGameObjectConstantsGameObjectTrapTypeOptionsValue1,
    2: GameDefaults
        .definitionsGameObjectConstantsGameObjectTrapTypeOptionsValue2,
  };

  /// Bits of `GameObjectFlags` actually used by AzerothCore.
  static const gameObjectFlagItems = <FlagItem>[
    FlagItem(
      0x00000001,
      GameDefaults.definitionsGameObjectConstantsGameObjectFlagItemsValue1,
    ),
    FlagItem(
      0x00000002,
      GameDefaults.definitionsGameObjectConstantsGameObjectFlagItemsValue2,
    ),
    FlagItem(
      0x00000004,
      GameDefaults.definitionsGameObjectConstantsGameObjectFlagItemsValue4,
    ),
    FlagItem(
      0x00000008,
      GameDefaults.definitionsGameObjectConstantsGameObjectFlagItemsValue8,
    ),
    FlagItem(
      0x00000010,
      GameDefaults.definitionsGameObjectConstantsGameObjectFlagItemsValue16,
    ),
    FlagItem(
      0x00000020,
      GameDefaults.definitionsGameObjectConstantsGameObjectFlagItemsValue32,
    ),
    FlagItem(
      0x00000040,
      GameDefaults.definitionsGameObjectConstantsGameObjectFlagItemsValue64,
    ),
    FlagItem(
      0x00000200,
      GameDefaults.definitionsGameObjectConstantsGameObjectFlagItemsValue512,
    ),
    FlagItem(
      0x00000400,
      GameDefaults.definitionsGameObjectConstantsGameObjectFlagItemsValue1024,
    ),
  ];

  /// Schema registry of the `GameObjectData.h::GameObjectTemplate` union,
  /// grouped by GameObject type.
  static const gameObjectDataSchemas = <int, GameObjectDataSchema>{
    // GameObjectDoor
    0: GameObjectDataSchema({
      0: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue0,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      1: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      2: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue2,
      ),
      3: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue4,
      ),
      5: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue5,
      ),
      6: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue6,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectButton
    1: GameObjectDataSchema({
      0: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue0,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      1: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      2: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue2,
      ),
      3: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue32,
        reference: GameObjectDataReference.gameObjectTemplate,
      ),
      4: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      5: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      6: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue4,
      ),
      7: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue5,
      ),
      8: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue8,
        options: {
          0: GameDefaults
              .definitionsGameObjectConstantsGameObjectDataSchemasValue02,
          1: GameDefaults
              .definitionsGameObjectConstantsGameObjectDataSchemasValue12,
        },
      ),
    }),
    // GameObjectQuestGiver
    2: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue13,
      ),
      2: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue22,
      ),
      3: IntegerReferenceFieldSpec(
        GameDefaults
            .definitionsConditionSourceTypesConditionSourceTypeOptionsValue14,
        reference: GameObjectDataReference.gossipMenu,
      ),
      4: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue42,
      ),
      5: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      6: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue4,
      ),
      7: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue8,
        options: {
          0: GameDefaults
              .definitionsGameObjectConstantsGameObjectDataSchemasValue02,
          1: GameDefaults
              .definitionsGameObjectConstantsGameObjectDataSchemasValue12,
        },
      ),
      8: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue82,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      9: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectChest
    3: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue14,
        reference: GameObjectDataReference.gameObjectLoot,
      ),
      2: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue23,
      ),
      3: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue33,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue43,
      ),
      5: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue53,
      ),
      6: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue62,
      ),
      7: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue32,
        reference: GameObjectDataReference.gameObjectTemplate,
      ),
      8: IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigQuestId,
        reference: GameObjectDataReference.questTemplate,
      ),
      9: IntegerNumberFieldSpec(
        GameDefaults.definitionsConditionTypesConditionTypeOptionsValue27,
      ),
      10: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue8,
        options: {
          0: GameDefaults
              .definitionsGameObjectConstantsGameObjectDataSchemasValue02,
          1: GameDefaults
              .definitionsGameObjectConstantsGameObjectDataSchemasValue12,
        },
      ),
      11: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue11,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      12: IntegerEnumFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue122,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      13: IntegerEnumFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue132,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      14: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue4,
      ),
      15: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue15,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      16: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue16,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectGeneric
    5: GameObjectDataSchema({
      0: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue16,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      1: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue17,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      2: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue24,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      3: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue44,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      5: IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigQuestId,
        reference: GameObjectDataReference.questTemplate,
      ),
    }),
    // GameObjectTrap
    6: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerNumberFieldSpec(
        GameDefaults.definitionsConditionTypesConditionTypeOptionsValue27,
      ),
      2: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue25,
      ),
      3: IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigSpellId,
        reference: GameObjectDataReference.spell,
      ),
      4: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue45,
        options: GameObjectConstants.gameObjectTrapTypeOptions,
      ),
      5: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue54,
      ),
      6: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue2,
      ),
      7: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue7,
      ),
      8: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue24,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      9: IntegerEnumFieldSpec(
        GameDefaults.definitionsCreatureFlagsDive,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      10: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      11: IntegerEnumFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue112,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      12: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue4,
      ),
      13: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue5,
      ),
      14: IntegerEnumFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue142,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectChair
    7: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue03,
      ),
      1: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue18,
        options: GameObjectConstants.gameObjectChairHeightOptions,
      ),
      2: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue26,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      3: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue34,
      ),
    }),
    // GameObjectSpellFocus
    8: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue04,
        reference: GameObjectDataReference.spellFocusObject,
      ),
      1: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue19,
      ),
      2: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue32,
        reference: GameObjectDataReference.gameObjectTemplate,
      ),
      3: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue24,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigQuestId,
        reference: GameObjectDataReference.questTemplate,
      ),
      5: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      6: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue16,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectText
    9: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue05,
        reference: GameObjectDataReference.pageText,
      ),
      1: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue110,
      ),
      2: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue22,
      ),
      3: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue82,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectGoober
    10: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigQuestId,
        reference: GameObjectDataReference.questTemplate,
      ),
      2: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue62,
      ),
      3: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue2,
      ),
      4: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue42,
      ),
      5: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue33,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      6: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue54,
      ),
      7: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue05,
        reference: GameObjectDataReference.pageText,
      ),
      8: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue110,
      ),
      9: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue22,
      ),
      10: IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigSpellId,
        reference: GameObjectDataReference.spell,
      ),
      11: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      12: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue32,
        reference: GameObjectDataReference.gameObjectTemplate,
      ),
      13: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      14: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue4,
      ),
      15: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue5,
      ),
      16: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue8,
        options: {
          0: GameDefaults
              .definitionsGameObjectConstantsGameObjectDataSchemasValue02,
          1: GameDefaults
              .definitionsGameObjectConstantsGameObjectDataSchemasValue12,
        },
      ),
      17: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue82,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      18: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue16,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      19: IntegerReferenceFieldSpec(
        GameDefaults
            .definitionsConditionSourceTypesConditionSourceTypeOptionsValue14,
        reference: GameObjectDataReference.gossipMenu,
      ),
      20: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue20,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectTransport
    11: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue06,
      ),
      1: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue0,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      2: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue2,
      ),
      3: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue35,
      ),
      4: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue46,
      ),
    }),
    // GameObjectAreaDamage
    12: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue111,
      ),
      2: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue27,
      ),
      3: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue36,
      ),
      4: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue47,
      ),
      5: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue2,
      ),
      6: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue4,
      ),
      7: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue5,
      ),
    }),
    // GameObjectCamera
    13: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerReferenceFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue113,
        reference: GameObjectDataReference.cinematicSequence,
      ),
      2: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue62,
      ),
      3: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue4,
      ),
    }),
    // GameObjectMapObjTransport
    15: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue07,
        reference: GameObjectDataReference.taxiPath,
      ),
      1: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue114,
      ),
      2: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue28,
      ),
      3: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue37,
      ),
      4: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue48,
      ),
      5: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue55,
      ),
      6: IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigMapId,
        reference: GameObjectDataReference.map,
      ),
      7: IntegerNumberFieldSpec(
        GameDefaults.definitionsConditionValueConfigStateOfTheWorldId,
      ),
      8: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue83,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectRitual
    18: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue08,
      ),
      1: IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigSpellId,
        reference: GameObjectDataReference.spell,
      ),
      2: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue29,
        reference: GameObjectDataReference.spell,
      ),
      3: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue38,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue49,
        reference: GameObjectDataReference.spell,
      ),
      5: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue56,
      ),
      6: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue63,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      7: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue72,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectGuardPost
    21: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue09,
        reference: GameObjectDataReference.creatureTemplate,
      ),
      1: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue115,
      ),
    }),
    // GameObjectSpellCaster
    22: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigSpellId,
        reference: GameObjectDataReference.spell,
      ),
      1: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue115,
      ),
      2: IntegerEnumFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue210,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      3: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue82,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectMeetingStone
    23: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue010,
      ),
      1: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue116,
      ),
      2: IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigRegionalId,
        reference: GameObjectDataReference.area,
      ),
    }),
    // GameObjectFlagStand
    24: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerReferenceFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue117,
        reference: GameObjectDataReference.spell,
      ),
      2: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue211,
      ),
      3: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue39,
        reference: GameObjectDataReference.spell,
      ),
      4: IntegerReferenceFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue410,
        reference: GameObjectDataReference.spell,
      ),
      5: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      6: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue4,
      ),
      7: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue8,
        options: {
          0: GameDefaults
              .definitionsGameObjectConstantsGameObjectDataSchemasValue02,
          1: GameDefaults
              .definitionsGameObjectConstantsGameObjectDataSchemasValue12,
        },
      ),
    }),
    // GameObjectFishingHole
    25: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue111,
      ),
      1: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue14,
        reference: GameObjectDataReference.gameObjectLoot,
      ),
      2: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue212,
      ),
      3: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue310,
      ),
      4: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
    }),
    // GameObjectFlagDrop
    26: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue62,
      ),
      2: IntegerReferenceFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue117,
        reference: GameObjectDataReference.spell,
      ),
      3: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue4,
      ),
    }),
    // GameObjectMiniGame
    27: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue011,
      ),
    }),
    // GameObjectCapturePoint
    29: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue111,
      ),
      1: IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigSpellId,
        reference: GameObjectDataReference.spell,
      ),
      2: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue213,
      ),
      3: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue311,
      ),
      4: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue411,
      ),
      5: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue57,
      ),
      6: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue64,
      ),
      7: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue73,
      ),
      8: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue84,
      ),
      9: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue9,
      ),
      10: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue10,
      ),
      11: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue118,
      ),
      12: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue123,
      ),
      13: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue133,
      ),
      14: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue143,
      ),
      15: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue152,
      ),
      16: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue162,
      ),
      17: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue172,
      ),
      18: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      19: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue17,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      20: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue202,
      ),
      21: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue21,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectAuraGenerator
    30: GameObjectDataSchema({
      0: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue0,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      1: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue111,
      ),
      2: IntegerReferenceFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue214,
        reference: GameObjectDataReference.spell,
      ),
      3: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue312,
      ),
      4: IntegerReferenceFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue412,
        reference: GameObjectDataReference.spell,
      ),
      5: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue58,
      ),
      6: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue24,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectDungeonDifficulty
    31: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        GameDefaults.definitionsConditionValueConfigMapId,
        reference: GameObjectDataReference.map,
      ),
      1: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue119,
      ),
    }),
    // GameObjectBarberChair
    32: GameObjectDataSchema({
      0: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue18,
        options: GameObjectConstants.gameObjectChairHeightOptions,
      ),
      1: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue120,
      ),
    }),
    // GameObjectDestructibleBuilding
    33: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue012,
      ),
      1: IntegerReferenceFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue121,
        reference: GameObjectDataReference.creatureTemplate,
      ),
      2: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue215,
      ),
      3: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue313,
      ),
      4: IntegerReferenceFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue413,
        reference: GameObjectDataReference.gameObjectDisplayInfo,
      ),
      5: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue59,
      ),
      9: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue92,
      ),
      10: IntegerReferenceFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue102,
        reference: GameObjectDataReference.gameObjectDisplayInfo,
      ),
      14: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue144,
      ),
      16: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue163,
      ),
      18: IntegerReferenceFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue182,
        reference: GameObjectDataReference.destructibleModelData,
      ),
      19: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue192,
      ),
      22: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue222,
      ),
    }),
    // GameObjectTrapDoor
    35: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        GameDefaults
            .definitionsGameObjectConstantsGameObjectDataSchemasValue013,
      ),
      1: IntegerEnumFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue0,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      2: IntegerNumberFieldSpec(
        GameDefaults.definitionsGameObjectConstantsGameObjectDataSchemasValue2,
      ),
    }),
  };
  static const gameObjectChairHeightOptions = <int, String>{
    0: GameDefaults
        .definitionsGameObjectConstantsGameObjectChairHeightOptionsValue0,
    1: GameDefaults
        .definitionsGameObjectConstantsGameObjectChairHeightOptionsValue1,
    2: GameDefaults
        .definitionsGameObjectConstantsGameObjectChairHeightOptionsValue2,
  };
  static const gameObjectBooleanOptions = <int, String>{
    0: GameDefaults
        .definitionsConditionValueConfigConditionBooleanOptionsValue0,
    1: GameDefaults
        .definitionsConditionValueConfigConditionBooleanOptionsValue1,
  };

  /// Looks up the edit spec for a Data slot of a GameObject type.
  ///
  /// Missing slots uniformly fall back to an "unused" spec; sparse types
  /// (e.g. 33) need no placeholders.
  static IntegerFieldSpec<GameObjectDataReference> dataFieldSpec(
    int type,
    int index,
  ) {
    RangeError.checkValueInInterval(index, 0, 23, 'index');
    return GameObjectConstants.gameObjectDataSchemas[type]?.field(index) ??
        GameObjectConstants.unusedGameObjectDataField;
  }
}

enum GameObjectDataReference {
  none,
  area,
  cinematicSequence,
  creatureTemplate,
  destructibleModelData,
  gameObjectLoot,
  gameObjectDisplayInfo,
  gameObjectTemplate,
  gossipMenu,
  lock,
  map,
  pageText,
  questTemplate,
  spell,
  spellFocusObject,
  taxiPath,
}

/// Edit specs for Data0..Data23 of one GameObject type.
///
/// Corresponds to one struct of the
/// `GameObjectData.h::GameObjectTemplate` union; the Map only writes actual
/// fields, missing slots fall back through [field] to an "unused" spec.
class GameObjectDataSchema {
  final Map<int, IntegerFieldSpec<GameObjectDataReference>> fields;

  const GameObjectDataSchema(this.fields);

  IntegerFieldSpec<GameObjectDataReference> field(int index) =>
      fields[index] ?? GameObjectConstants.unusedGameObjectDataField;
}
