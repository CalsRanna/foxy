import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_game/src/definition/integer_field_spec.dart';
import 'package:foxy_i18n/message.dart';

abstract final class GameObjectConstants {
  static const unusedGameObjectDataField =
      IntegerNumberFieldSpec<GameObjectDataReference>(
        FoxyMsg.gameGameObjectFieldsUnused,
      );

  /// GameObjectData.h::GOState
  static const stateOptions = <int, FoxyMessage>{
    0: FoxyMsg.gameGameObjectOptionsStateOptionsValue0,
    1: FoxyMsg.gameGameObjectOptionsReady,
    2: FoxyMsg.gameGameObjectOptionsStateOptionsValue2,
  };

  static const invisibilityTypeOptions = <int, FoxyMessage>{
    0: FoxyMsg.gameGameObjectOptionsInvisibilityTypeOptionsValue0,
    1: FoxyMsg.gameGameObjectOptionsAreaFlagOptionsValue2,
    2: FoxyMsg.gameGameObjectOptionsAreaFlagOptionsValue4,
    3: FoxyMsg.gameGameObjectOptionsInvisibilityTypeOptionsValue3,
    4: FoxyMsg.gameGameObjectOptionsAreaFlagOptionsValue524288,
    5: FoxyMsg.gameGameObjectOptionsInvisibilityTypeOptionsValue5,
    6: FoxyMsg.gameGameObjectOptionsDrunk,
    7: FoxyMsg.gameGameObjectOptionsInvisibilityTypeOptionsValue7,
    8: FoxyMsg.gameGameObjectOptionsInvisibilityTypeOptionsValue8,
    9: FoxyMsg.gameGameObjectOptionsInvisibilityTypeOptionsValue9,
    10: FoxyMsg.gameGameObjectOptionsInvisibilityTypeOptionsValue10,
    11: FoxyMsg.gameGameObjectOptionsInvisibilityTypeOptionsValue11,
  };

  /// `SharedDefines.h::GameobjectTypes`, 0..35 in 3.3.5a.
  static const gameObjectTypeOptions = <int, FoxyMessage>{
    0: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue0,
    1: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue1,
    2: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue2,
    3: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue3,
    4: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue4,
    5: FoxyMsg.gameGameObjectOptionsInvisibilityTypeOptionsValue0,
    6: FoxyMsg.gameGameObjectOptionsInvisibilityTypeOptionsValue3,
    7: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue7,
    8: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue8,
    9: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue9,
    10: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue10,
    11: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue11,
    12: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue12,
    13: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue13,
    14: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue14,
    15: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue15,
    16: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue16,
    17: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue17,
    18: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue18,
    19: FoxyMsg.gameGameObjectOptionsNpcFlagOptionsValue67108864,
    20: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue20,
    21: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue21,
    22: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue22,
    23: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue23,
    24: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue24,
    25: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue25,
    26: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue26,
    27: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue27,
    28: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue28,
    29: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue29,
    30: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue30,
    31: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue31,
    32: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue32,
    33: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue33,
    34: FoxyMsg.gameGameObjectOptionsNpcFlagOptionsValue8388608,
    35: FoxyMsg.gameGameObjectOptionsGameObjectTypeOptionsValue35,
  };
  static const gameObjectTrapTypeOptions = <int, FoxyMessage>{
    0: FoxyMsg.gameGameObjectOptionsGameObjectTrapTypeOptionsValue0,
    1: FoxyMsg.gameGameObjectOptionsGameObjectTrapTypeOptionsValue1,
    2: FoxyMsg.gameGameObjectOptionsGameObjectTrapTypeOptionsValue2,
  };

  /// Bits of `GameObjectFlags` actually used by AzerothCore.
  static const gameObjectFlagItems = <FlagItem>[
    FlagItem(
      0x00000001,
      FoxyMsg.gameGameObjectOptionsGameObjectFlagItemsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyMsg.gameGameObjectOptionsGameObjectFlagItemsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyMsg.gameGameObjectOptionsGameObjectFlagItemsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyMsg.gameGameObjectOptionsGameObjectFlagItemsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyMsg.gameGameObjectOptionsGameObjectFlagItemsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyMsg.gameGameObjectOptionsGameObjectFlagItemsValue32,
    ),
    FlagItem(
      0x00000040,
      FoxyMsg.gameGameObjectOptionsGameObjectFlagItemsValue64,
    ),
    FlagItem(
      0x00000200,
      FoxyMsg.gameGameObjectOptionsGameObjectFlagItemsValue512,
    ),
    FlagItem(
      0x00000400,
      FoxyMsg.gameGameObjectOptionsGameObjectFlagItemsValue1024,
    ),
  ];

  /// Schema registry of the `GameObjectData.h::GameObjectTemplate` union,
  /// grouped by GameObject type.
  static const gameObjectDataSchemas = <int, GameObjectDataSchema>{
    // GameObjectDoor
    0: GameObjectDataSchema({
      0: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue0,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      2: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue2,
      ),
      3: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue4,
      ),
      5: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue5,
      ),
      6: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue6,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectButton
    1: GameObjectDataSchema({
      0: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue0,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      2: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue2,
      ),
      3: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue32,
        reference: GameObjectDataReference.gameObjectTemplate,
      ),
      4: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      5: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      6: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue4,
      ),
      7: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue5,
      ),
      8: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue8,
        options: {
          0: FoxyMsg.gameGameObjectOptionsGameObjectDataSchemasValue02,
          1: FoxyMsg.gameGameObjectOptionsGameObjectDataSchemasValue12,
        },
      ),
    }),
    // GameObjectQuestGiver
    2: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue13,
      ),
      2: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue22,
      ),
      3: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsConditionSourceTypeOptionsValue14,
        reference: GameObjectDataReference.gossipMenu,
      ),
      4: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue42,
      ),
      5: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      6: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue4,
      ),
      7: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue8,
        options: {
          0: FoxyMsg.gameGameObjectOptionsGameObjectDataSchemasValue02,
          1: FoxyMsg.gameGameObjectOptionsGameObjectDataSchemasValue12,
        },
      ),
      8: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue82,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      9: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectChest
    3: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue14,
        reference: GameObjectDataReference.gameObjectLoot,
      ),
      2: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue23,
      ),
      3: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue33,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue43,
      ),
      5: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue53,
      ),
      6: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue62,
      ),
      7: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue32,
        reference: GameObjectDataReference.gameObjectTemplate,
      ),
      8: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsQuestId,
        reference: GameObjectDataReference.questTemplate,
      ),
      9: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsConditionTypeOptionsValue27,
      ),
      10: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue8,
        options: {
          0: FoxyMsg.gameGameObjectOptionsGameObjectDataSchemasValue02,
          1: FoxyMsg.gameGameObjectOptionsGameObjectDataSchemasValue12,
        },
      ),
      11: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue11,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      12: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue122,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      13: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue132,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      14: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue4,
      ),
      15: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue15,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      16: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue16,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectGeneric
    5: GameObjectDataSchema({
      0: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue16,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      1: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue17,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      2: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue24,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      3: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue44,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      5: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsQuestId,
        reference: GameObjectDataReference.questTemplate,
      ),
    }),
    // GameObjectTrap
    6: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsConditionTypeOptionsValue27,
      ),
      2: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue25,
      ),
      3: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsSpellId,
        reference: GameObjectDataReference.spell,
      ),
      4: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue45,
        options: GameObjectConstants.gameObjectTrapTypeOptions,
      ),
      5: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue54,
      ),
      6: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue2,
      ),
      7: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue7,
      ),
      8: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue24,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      9: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsDive,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      10: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      11: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue112,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      12: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue4,
      ),
      13: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue5,
      ),
      14: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue142,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectChair
    7: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue03,
      ),
      1: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue18,
        options: GameObjectConstants.gameObjectChairHeightOptions,
      ),
      2: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue26,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      3: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue34,
      ),
    }),
    // GameObjectSpellFocus
    8: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue04,
        reference: GameObjectDataReference.spellFocusObject,
      ),
      1: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue19,
      ),
      2: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue32,
        reference: GameObjectDataReference.gameObjectTemplate,
      ),
      3: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue24,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsQuestId,
        reference: GameObjectDataReference.questTemplate,
      ),
      5: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      6: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue16,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectText
    9: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue05,
        reference: GameObjectDataReference.pageText,
      ),
      1: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue110,
      ),
      2: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue22,
      ),
      3: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue82,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectGoober
    10: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsQuestId,
        reference: GameObjectDataReference.questTemplate,
      ),
      2: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue62,
      ),
      3: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue2,
      ),
      4: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue42,
      ),
      5: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue33,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      6: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue54,
      ),
      7: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue05,
        reference: GameObjectDataReference.pageText,
      ),
      8: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue110,
      ),
      9: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue22,
      ),
      10: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsSpellId,
        reference: GameObjectDataReference.spell,
      ),
      11: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      12: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue32,
        reference: GameObjectDataReference.gameObjectTemplate,
      ),
      13: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      14: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue4,
      ),
      15: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue5,
      ),
      16: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue8,
        options: {
          0: FoxyMsg.gameGameObjectOptionsGameObjectDataSchemasValue02,
          1: FoxyMsg.gameGameObjectOptionsGameObjectDataSchemasValue12,
        },
      ),
      17: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue82,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      18: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue16,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      19: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsConditionSourceTypeOptionsValue14,
        reference: GameObjectDataReference.gossipMenu,
      ),
      20: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue20,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectTransport
    11: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue06,
      ),
      1: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue0,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      2: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue2,
      ),
      3: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue35,
      ),
      4: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue46,
      ),
    }),
    // GameObjectAreaDamage
    12: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue111,
      ),
      2: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue27,
      ),
      3: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue36,
      ),
      4: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue47,
      ),
      5: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue2,
      ),
      6: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue4,
      ),
      7: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue5,
      ),
    }),
    // GameObjectCamera
    13: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue113,
        reference: GameObjectDataReference.cinematicSequence,
      ),
      2: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue62,
      ),
      3: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue4,
      ),
    }),
    // GameObjectMapObjTransport
    15: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue07,
        reference: GameObjectDataReference.taxiPath,
      ),
      1: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue114,
      ),
      2: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue28,
      ),
      3: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue37,
      ),
      4: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue48,
      ),
      5: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue55,
      ),
      6: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsMapId,
        reference: GameObjectDataReference.map,
      ),
      7: IntegerNumberFieldSpec(FoxyMsg.gameGameObjectFieldsStateOfTheWorldId),
      8: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue83,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectRitual
    18: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue08,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsSpellId,
        reference: GameObjectDataReference.spell,
      ),
      2: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue29,
        reference: GameObjectDataReference.spell,
      ),
      3: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue38,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue49,
        reference: GameObjectDataReference.spell,
      ),
      5: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue56,
      ),
      6: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue63,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      7: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue72,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectGuardPost
    21: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue09,
        reference: GameObjectDataReference.creatureTemplate,
      ),
      1: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue115,
      ),
    }),
    // GameObjectSpellCaster
    22: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsSpellId,
        reference: GameObjectDataReference.spell,
      ),
      1: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue115,
      ),
      2: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue210,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      3: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue82,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectMeetingStone
    23: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue010,
      ),
      1: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue116,
      ),
      2: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsRegionalId,
        reference: GameObjectDataReference.area,
      ),
    }),
    // GameObjectFlagStand
    24: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue117,
        reference: GameObjectDataReference.spell,
      ),
      2: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue211,
      ),
      3: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue39,
        reference: GameObjectDataReference.spell,
      ),
      4: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue410,
        reference: GameObjectDataReference.spell,
      ),
      5: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      6: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue4,
      ),
      7: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue8,
        options: {
          0: FoxyMsg.gameGameObjectOptionsGameObjectDataSchemasValue02,
          1: FoxyMsg.gameGameObjectOptionsGameObjectDataSchemasValue12,
        },
      ),
    }),
    // GameObjectFishingHole
    25: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue111,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue14,
        reference: GameObjectDataReference.gameObjectLoot,
      ),
      2: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue212,
      ),
      3: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue310,
      ),
      4: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
    }),
    // GameObjectFlagDrop
    26: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue62,
      ),
      2: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue117,
        reference: GameObjectDataReference.spell,
      ),
      3: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue4,
      ),
    }),
    // GameObjectMiniGame
    27: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue011,
      ),
    }),
    // GameObjectCapturePoint
    29: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue111,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsSpellId,
        reference: GameObjectDataReference.spell,
      ),
      2: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue213,
      ),
      3: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue311,
      ),
      4: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue411,
      ),
      5: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue57,
      ),
      6: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue64,
      ),
      7: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue73,
      ),
      8: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue84,
      ),
      9: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue9,
      ),
      10: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue10,
      ),
      11: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue118,
      ),
      12: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue123,
      ),
      13: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue133,
      ),
      14: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue143,
      ),
      15: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue152,
      ),
      16: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue162,
      ),
      17: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue172,
      ),
      18: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      19: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue17,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      20: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue202,
      ),
      21: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue21,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectAuraGenerator
    30: GameObjectDataSchema({
      0: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue0,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      1: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue111,
      ),
      2: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue214,
        reference: GameObjectDataReference.spell,
      ),
      3: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue312,
      ),
      4: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue412,
        reference: GameObjectDataReference.spell,
      ),
      5: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue58,
      ),
      6: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue24,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectDungeonDifficulty
    31: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsMapId,
        reference: GameObjectDataReference.map,
      ),
      1: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue119,
      ),
    }),
    // GameObjectBarberChair
    32: GameObjectDataSchema({
      0: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue18,
        options: GameObjectConstants.gameObjectChairHeightOptions,
      ),
      1: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue120,
      ),
    }),
    // GameObjectDestructibleBuilding
    33: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue012,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue121,
        reference: GameObjectDataReference.creatureTemplate,
      ),
      2: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue215,
      ),
      3: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue313,
      ),
      4: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue413,
        reference: GameObjectDataReference.gameObjectDisplayInfo,
      ),
      5: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue59,
      ),
      9: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue92,
      ),
      10: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue102,
        reference: GameObjectDataReference.gameObjectDisplayInfo,
      ),
      14: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue144,
      ),
      16: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue163,
      ),
      18: IntegerReferenceFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue182,
        reference: GameObjectDataReference.destructibleModelData,
      ),
      19: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue192,
      ),
      22: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue222,
      ),
    }),
    // GameObjectTrapDoor
    35: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue013,
      ),
      1: IntegerEnumFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue0,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      2: IntegerNumberFieldSpec(
        FoxyMsg.gameGameObjectFieldsGameObjectDataSchemasValue2,
      ),
    }),
  };
  static const gameObjectChairHeightOptions = <int, FoxyMessage>{
    0: FoxyMsg.gameGameObjectOptionsGameObjectChairHeightOptionsValue0,
    1: FoxyMsg.gameGameObjectOptionsGameObjectChairHeightOptionsValue1,
    2: FoxyMsg.gameGameObjectOptionsGameObjectChairHeightOptionsValue2,
  };
  static const gameObjectBooleanOptions = <int, FoxyMessage>{
    0: FoxyMsg.gameGameObjectOptionsConditionBooleanOptionsValue0,
    1: FoxyMsg.gameGameObjectOptionsConditionBooleanOptionsValue1,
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
