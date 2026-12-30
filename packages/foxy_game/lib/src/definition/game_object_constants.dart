import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_game/src/definition/integer_field_spec.dart';
import 'package:foxy_i18n/message.dart';

abstract final class GameObjectConstants {
  static const unusedGameObjectDataField =
      IntegerNumberFieldSpec<GameObjectDataReference>(
        FoxyConstMessages.gameGameObjectFieldsUnused,
      );

  /// GameObjectData.h::GOState
  static const stateOptions = <int, FoxyMessage>{
    0: FoxyConstMessages.gameGameObjectOptionsStateOptionsValue0,
    1: FoxyConstMessages.gameGameObjectOptionsReady,
    2: FoxyConstMessages.gameGameObjectOptionsStateOptionsValue2,
  };

  static const invisibilityTypeOptions = <int, FoxyMessage>{
    0: FoxyConstMessages.gameGameObjectOptionsInvisibilityTypeOptionsValue0,
    1: FoxyConstMessages.gameGameObjectOptionsAreaFlagOptionsValue2,
    2: FoxyConstMessages.gameGameObjectOptionsAreaFlagOptionsValue4,
    3: FoxyConstMessages.gameGameObjectOptionsInvisibilityTypeOptionsValue3,
    4: FoxyConstMessages.gameGameObjectOptionsAreaFlagOptionsValue524288,
    5: FoxyConstMessages.gameGameObjectOptionsInvisibilityTypeOptionsValue5,
    6: FoxyConstMessages.gameGameObjectOptionsDrunk,
    7: FoxyConstMessages.gameGameObjectOptionsInvisibilityTypeOptionsValue7,
    8: FoxyConstMessages.gameGameObjectOptionsInvisibilityTypeOptionsValue8,
    9: FoxyConstMessages.gameGameObjectOptionsInvisibilityTypeOptionsValue9,
    10: FoxyConstMessages.gameGameObjectOptionsInvisibilityTypeOptionsValue10,
    11: FoxyConstMessages.gameGameObjectOptionsInvisibilityTypeOptionsValue11,
  };

  /// `SharedDefines.h::GameobjectTypes`, 0..35 in 3.3.5a.
  static const gameObjectTypeOptions = <int, FoxyMessage>{
    0: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue0,
    1: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue1,
    2: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue2,
    3: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue3,
    4: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue4,
    5: FoxyConstMessages.gameGameObjectOptionsInvisibilityTypeOptionsValue0,
    6: FoxyConstMessages.gameGameObjectOptionsInvisibilityTypeOptionsValue3,
    7: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue7,
    8: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue8,
    9: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue9,
    10: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue10,
    11: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue11,
    12: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue12,
    13: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue13,
    14: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue14,
    15: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue15,
    16: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue16,
    17: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue17,
    18: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue18,
    19: FoxyConstMessages.gameGameObjectOptionsNpcFlagOptionsValue67108864,
    20: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue20,
    21: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue21,
    22: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue22,
    23: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue23,
    24: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue24,
    25: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue25,
    26: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue26,
    27: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue27,
    28: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue28,
    29: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue29,
    30: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue30,
    31: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue31,
    32: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue32,
    33: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue33,
    34: FoxyConstMessages.gameGameObjectOptionsNpcFlagOptionsValue8388608,
    35: FoxyConstMessages.gameGameObjectOptionsGameObjectTypeOptionsValue35,
  };
  static const gameObjectTrapTypeOptions = <int, FoxyMessage>{
    0: FoxyConstMessages.gameGameObjectOptionsGameObjectTrapTypeOptionsValue0,
    1: FoxyConstMessages.gameGameObjectOptionsGameObjectTrapTypeOptionsValue1,
    2: FoxyConstMessages.gameGameObjectOptionsGameObjectTrapTypeOptionsValue2,
  };

  /// Bits of `GameObjectFlags` actually used by AzerothCore.
  static const gameObjectFlagItems = <FlagItem>[
    FlagItem(
      0x00000001,
      FoxyConstMessages.gameGameObjectOptionsGameObjectFlagItemsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyConstMessages.gameGameObjectOptionsGameObjectFlagItemsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyConstMessages.gameGameObjectOptionsGameObjectFlagItemsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyConstMessages.gameGameObjectOptionsGameObjectFlagItemsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyConstMessages.gameGameObjectOptionsGameObjectFlagItemsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyConstMessages.gameGameObjectOptionsGameObjectFlagItemsValue32,
    ),
    FlagItem(
      0x00000040,
      FoxyConstMessages.gameGameObjectOptionsGameObjectFlagItemsValue64,
    ),
    FlagItem(
      0x00000200,
      FoxyConstMessages.gameGameObjectOptionsGameObjectFlagItemsValue512,
    ),
    FlagItem(
      0x00000400,
      FoxyConstMessages.gameGameObjectOptionsGameObjectFlagItemsValue1024,
    ),
  ];

  /// Schema registry of the `GameObjectData.h::GameObjectTemplate` union,
  /// grouped by GameObject type.
  static const gameObjectDataSchemas = <int, GameObjectDataSchema>{
    // GameObjectDoor
    0: GameObjectDataSchema({
      0: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue0,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      2: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue2,
      ),
      3: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue4,
      ),
      5: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue5,
      ),
      6: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue6,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectButton
    1: GameObjectDataSchema({
      0: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue0,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      2: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue2,
      ),
      3: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue32,
        reference: GameObjectDataReference.gameObjectTemplate,
      ),
      4: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      5: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      6: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue4,
      ),
      7: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue5,
      ),
      8: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue8,
        options: {
          0: FoxyConstMessages
              .gameGameObjectOptionsGameObjectDataSchemasValue02,
          1: FoxyConstMessages
              .gameGameObjectOptionsGameObjectDataSchemasValue12,
        },
      ),
    }),
    // GameObjectQuestGiver
    2: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue13,
      ),
      2: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue22,
      ),
      3: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsConditionSourceTypeOptionsValue14,
        reference: GameObjectDataReference.gossipMenu,
      ),
      4: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue42,
      ),
      5: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      6: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue4,
      ),
      7: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue8,
        options: {
          0: FoxyConstMessages
              .gameGameObjectOptionsGameObjectDataSchemasValue02,
          1: FoxyConstMessages
              .gameGameObjectOptionsGameObjectDataSchemasValue12,
        },
      ),
      8: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue82,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      9: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectChest
    3: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue14,
        reference: GameObjectDataReference.gameObjectLoot,
      ),
      2: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue23,
      ),
      3: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue33,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue43,
      ),
      5: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue53,
      ),
      6: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue62,
      ),
      7: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue32,
        reference: GameObjectDataReference.gameObjectTemplate,
      ),
      8: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsQuestId,
        reference: GameObjectDataReference.questTemplate,
      ),
      9: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsConditionTypeOptionsValue27,
      ),
      10: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue8,
        options: {
          0: FoxyConstMessages
              .gameGameObjectOptionsGameObjectDataSchemasValue02,
          1: FoxyConstMessages
              .gameGameObjectOptionsGameObjectDataSchemasValue12,
        },
      ),
      11: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue11,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      12: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue122,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      13: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue132,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      14: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue4,
      ),
      15: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue15,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      16: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue16,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectGeneric
    5: GameObjectDataSchema({
      0: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue16,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      1: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue17,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      2: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue24,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      3: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue44,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      5: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsQuestId,
        reference: GameObjectDataReference.questTemplate,
      ),
    }),
    // GameObjectTrap
    6: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsConditionTypeOptionsValue27,
      ),
      2: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue25,
      ),
      3: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsSpellId,
        reference: GameObjectDataReference.spell,
      ),
      4: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue45,
        options: GameObjectConstants.gameObjectTrapTypeOptions,
      ),
      5: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue54,
      ),
      6: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue2,
      ),
      7: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue7,
      ),
      8: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue24,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      9: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsDive,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      10: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      11: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue112,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      12: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue4,
      ),
      13: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue5,
      ),
      14: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue142,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectChair
    7: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue03,
      ),
      1: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue18,
        options: GameObjectConstants.gameObjectChairHeightOptions,
      ),
      2: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue26,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      3: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue34,
      ),
    }),
    // GameObjectSpellFocus
    8: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue04,
        reference: GameObjectDataReference.spellFocusObject,
      ),
      1: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue19,
      ),
      2: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue32,
        reference: GameObjectDataReference.gameObjectTemplate,
      ),
      3: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue24,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsQuestId,
        reference: GameObjectDataReference.questTemplate,
      ),
      5: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      6: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue16,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectText
    9: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue05,
        reference: GameObjectDataReference.pageText,
      ),
      1: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue110,
      ),
      2: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue22,
      ),
      3: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue82,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectGoober
    10: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsQuestId,
        reference: GameObjectDataReference.questTemplate,
      ),
      2: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue62,
      ),
      3: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue2,
      ),
      4: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue42,
      ),
      5: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue33,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      6: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue54,
      ),
      7: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue05,
        reference: GameObjectDataReference.pageText,
      ),
      8: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue110,
      ),
      9: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue22,
      ),
      10: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsSpellId,
        reference: GameObjectDataReference.spell,
      ),
      11: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      12: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue32,
        reference: GameObjectDataReference.gameObjectTemplate,
      ),
      13: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      14: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue4,
      ),
      15: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue5,
      ),
      16: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue8,
        options: {
          0: FoxyConstMessages
              .gameGameObjectOptionsGameObjectDataSchemasValue02,
          1: FoxyConstMessages
              .gameGameObjectOptionsGameObjectDataSchemasValue12,
        },
      ),
      17: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue82,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      18: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue16,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      19: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsConditionSourceTypeOptionsValue14,
        reference: GameObjectDataReference.gossipMenu,
      ),
      20: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue20,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectTransport
    11: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue06,
      ),
      1: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue0,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      2: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue2,
      ),
      3: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue35,
      ),
      4: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue46,
      ),
    }),
    // GameObjectAreaDamage
    12: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue111,
      ),
      2: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue27,
      ),
      3: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue36,
      ),
      4: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue47,
      ),
      5: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue2,
      ),
      6: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue4,
      ),
      7: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue5,
      ),
    }),
    // GameObjectCamera
    13: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue113,
        reference: GameObjectDataReference.cinematicSequence,
      ),
      2: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue62,
      ),
      3: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue4,
      ),
    }),
    // GameObjectMapObjTransport
    15: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue07,
        reference: GameObjectDataReference.taxiPath,
      ),
      1: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue114,
      ),
      2: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue28,
      ),
      3: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue37,
      ),
      4: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue48,
      ),
      5: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue55,
      ),
      6: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsMapId,
        reference: GameObjectDataReference.map,
      ),
      7: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsStateOfTheWorldId,
      ),
      8: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue83,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectRitual
    18: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue08,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsSpellId,
        reference: GameObjectDataReference.spell,
      ),
      2: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue29,
        reference: GameObjectDataReference.spell,
      ),
      3: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue38,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue49,
        reference: GameObjectDataReference.spell,
      ),
      5: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue56,
      ),
      6: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue63,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      7: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue72,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectGuardPost
    21: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue09,
        reference: GameObjectDataReference.creatureTemplate,
      ),
      1: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue115,
      ),
    }),
    // GameObjectSpellCaster
    22: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsSpellId,
        reference: GameObjectDataReference.spell,
      ),
      1: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue115,
      ),
      2: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue210,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      3: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue82,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectMeetingStone
    23: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue010,
      ),
      1: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue116,
      ),
      2: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsRegionalId,
        reference: GameObjectDataReference.area,
      ),
    }),
    // GameObjectFlagStand
    24: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue117,
        reference: GameObjectDataReference.spell,
      ),
      2: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue211,
      ),
      3: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue39,
        reference: GameObjectDataReference.spell,
      ),
      4: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue410,
        reference: GameObjectDataReference.spell,
      ),
      5: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      6: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue4,
      ),
      7: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue8,
        options: {
          0: FoxyConstMessages
              .gameGameObjectOptionsGameObjectDataSchemasValue02,
          1: FoxyConstMessages
              .gameGameObjectOptionsGameObjectDataSchemasValue12,
        },
      ),
    }),
    // GameObjectFishingHole
    25: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue111,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue14,
        reference: GameObjectDataReference.gameObjectLoot,
      ),
      2: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue212,
      ),
      3: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue310,
      ),
      4: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
    }),
    // GameObjectFlagDrop
    26: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue62,
      ),
      2: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue117,
        reference: GameObjectDataReference.spell,
      ),
      3: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue4,
      ),
    }),
    // GameObjectMiniGame
    27: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue011,
      ),
    }),
    // GameObjectCapturePoint
    29: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue111,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsSpellId,
        reference: GameObjectDataReference.spell,
      ),
      2: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue213,
      ),
      3: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue311,
      ),
      4: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue411,
      ),
      5: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue57,
      ),
      6: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue64,
      ),
      7: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue73,
      ),
      8: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue84,
      ),
      9: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue9,
      ),
      10: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue10,
      ),
      11: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue118,
      ),
      12: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue123,
      ),
      13: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue133,
      ),
      14: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue143,
      ),
      15: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue152,
      ),
      16: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue162,
      ),
      17: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue172,
      ),
      18: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      19: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue17,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      20: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue202,
      ),
      21: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue21,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectAuraGenerator
    30: GameObjectDataSchema({
      0: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue0,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      1: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue111,
      ),
      2: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue214,
        reference: GameObjectDataReference.spell,
      ),
      3: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue312,
      ),
      4: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue412,
        reference: GameObjectDataReference.spell,
      ),
      5: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue58,
      ),
      6: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue24,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectDungeonDifficulty
    31: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsMapId,
        reference: GameObjectDataReference.map,
      ),
      1: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue119,
      ),
    }),
    // GameObjectBarberChair
    32: GameObjectDataSchema({
      0: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue18,
        options: GameObjectConstants.gameObjectChairHeightOptions,
      ),
      1: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue120,
      ),
    }),
    // GameObjectDestructibleBuilding
    33: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue012,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue121,
        reference: GameObjectDataReference.creatureTemplate,
      ),
      2: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue215,
      ),
      3: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue313,
      ),
      4: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue413,
        reference: GameObjectDataReference.gameObjectDisplayInfo,
      ),
      5: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue59,
      ),
      9: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue92,
      ),
      10: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue102,
        reference: GameObjectDataReference.gameObjectDisplayInfo,
      ),
      14: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue144,
      ),
      16: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue163,
      ),
      18: IntegerReferenceFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue182,
        reference: GameObjectDataReference.destructibleModelData,
      ),
      19: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue192,
      ),
      22: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue222,
      ),
    }),
    // GameObjectTrapDoor
    35: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue013,
      ),
      1: IntegerEnumFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue0,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      2: IntegerNumberFieldSpec(
        FoxyConstMessages.gameGameObjectFieldsGameObjectDataSchemasValue2,
      ),
    }),
  };
  static const gameObjectChairHeightOptions = <int, FoxyMessage>{
    0: FoxyConstMessages
        .gameGameObjectOptionsGameObjectChairHeightOptionsValue0,
    1: FoxyConstMessages
        .gameGameObjectOptionsGameObjectChairHeightOptionsValue1,
    2: FoxyConstMessages
        .gameGameObjectOptionsGameObjectChairHeightOptionsValue2,
  };
  static const gameObjectBooleanOptions = <int, FoxyMessage>{
    0: FoxyConstMessages.gameGameObjectOptionsConditionBooleanOptionsValue0,
    1: FoxyConstMessages.gameGameObjectOptionsConditionBooleanOptionsValue1,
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
