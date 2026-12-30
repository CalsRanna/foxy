import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_game/src/definition/integer_field_spec.dart';
import 'package:foxy_i18n/message.dart';

abstract final class GameObjectConstants {
  static const unusedGameObjectDataField =
      IntegerNumberFieldSpec<GameObjectDataReference>(
        FoxyGameGameObjectMessages.fieldsUnused,
      );

  /// GameObjectData.h::GOState
  static const stateOptions = <int, FoxyMessage>{
    0: FoxyGameGameObjectMessages.optionsStateOptionsValue0,
    1: FoxyGameGameObjectMessages.optionsReady,
    2: FoxyGameGameObjectMessages.optionsStateOptionsValue2,
  };

  static const invisibilityTypeOptions = <int, FoxyMessage>{
    0: FoxyGameGameObjectMessages.optionsInvisibilityTypeOptionsValue0,
    1: FoxyGameGameObjectMessages.optionsAreaFlagOptionsValue2,
    2: FoxyGameGameObjectMessages.optionsAreaFlagOptionsValue4,
    3: FoxyGameGameObjectMessages.optionsInvisibilityTypeOptionsValue3,
    4: FoxyGameGameObjectMessages.optionsAreaFlagOptionsValue524288,
    5: FoxyGameGameObjectMessages.optionsInvisibilityTypeOptionsValue5,
    6: FoxyGameGameObjectMessages.optionsDrunk,
    7: FoxyGameGameObjectMessages.optionsInvisibilityTypeOptionsValue7,
    8: FoxyGameGameObjectMessages.optionsInvisibilityTypeOptionsValue8,
    9: FoxyGameGameObjectMessages.optionsInvisibilityTypeOptionsValue9,
    10: FoxyGameGameObjectMessages.optionsInvisibilityTypeOptionsValue10,
    11: FoxyGameGameObjectMessages.optionsInvisibilityTypeOptionsValue11,
  };

  /// `SharedDefines.h::GameobjectTypes`, 0..35 in 3.3.5a.
  static const gameObjectTypeOptions = <int, FoxyMessage>{
    0: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue0,
    1: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue1,
    2: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue2,
    3: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue3,
    4: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue4,
    5: FoxyGameGameObjectMessages.optionsInvisibilityTypeOptionsValue0,
    6: FoxyGameGameObjectMessages.optionsInvisibilityTypeOptionsValue3,
    7: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue7,
    8: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue8,
    9: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue9,
    10: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue10,
    11: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue11,
    12: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue12,
    13: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue13,
    14: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue14,
    15: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue15,
    16: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue16,
    17: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue17,
    18: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue18,
    19: FoxyGameGameObjectMessages.optionsNpcFlagOptionsValue67108864,
    20: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue20,
    21: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue21,
    22: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue22,
    23: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue23,
    24: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue24,
    25: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue25,
    26: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue26,
    27: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue27,
    28: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue28,
    29: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue29,
    30: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue30,
    31: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue31,
    32: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue32,
    33: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue33,
    34: FoxyGameGameObjectMessages.optionsNpcFlagOptionsValue8388608,
    35: FoxyGameGameObjectMessages.optionsGameObjectTypeOptionsValue35,
  };
  static const gameObjectTrapTypeOptions = <int, FoxyMessage>{
    0: FoxyGameGameObjectMessages.optionsGameObjectTrapTypeOptionsValue0,
    1: FoxyGameGameObjectMessages.optionsGameObjectTrapTypeOptionsValue1,
    2: FoxyGameGameObjectMessages.optionsGameObjectTrapTypeOptionsValue2,
  };

  /// Bits of `GameObjectFlags` actually used by AzerothCore.
  static const gameObjectFlagItems = <FlagItem>[
    FlagItem(
      0x00000001,
      FoxyGameGameObjectMessages.optionsGameObjectFlagItemsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyGameGameObjectMessages.optionsGameObjectFlagItemsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyGameGameObjectMessages.optionsGameObjectFlagItemsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyGameGameObjectMessages.optionsGameObjectFlagItemsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyGameGameObjectMessages.optionsGameObjectFlagItemsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyGameGameObjectMessages.optionsGameObjectFlagItemsValue32,
    ),
    FlagItem(
      0x00000040,
      FoxyGameGameObjectMessages.optionsGameObjectFlagItemsValue64,
    ),
    FlagItem(
      0x00000200,
      FoxyGameGameObjectMessages.optionsGameObjectFlagItemsValue512,
    ),
    FlagItem(
      0x00000400,
      FoxyGameGameObjectMessages.optionsGameObjectFlagItemsValue1024,
    ),
  ];

  /// Schema registry of the `GameObjectData.h::GameObjectTemplate` union,
  /// grouped by GameObject type.
  static const gameObjectDataSchemas = <int, GameObjectDataSchema>{
    // GameObjectDoor
    0: GameObjectDataSchema({
      0: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue0,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      2: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue2,
      ),
      3: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue4,
      ),
      5: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue5,
      ),
      6: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue6,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectButton
    1: GameObjectDataSchema({
      0: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue0,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      2: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue2,
      ),
      3: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue32,
        reference: GameObjectDataReference.gameObjectTemplate,
      ),
      4: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      5: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      6: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue4,
      ),
      7: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue5,
      ),
      8: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue8,
        options: {
          0: FoxyGameGameObjectMessages.optionsGameObjectDataSchemasValue02,
          1: FoxyGameGameObjectMessages.optionsGameObjectDataSchemasValue12,
        },
      ),
    }),
    // GameObjectQuestGiver
    2: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue13,
      ),
      2: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue22,
      ),
      3: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsConditionSourceTypeOptionsValue14,
        reference: GameObjectDataReference.gossipMenu,
      ),
      4: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue42,
      ),
      5: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      6: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue4,
      ),
      7: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue8,
        options: {
          0: FoxyGameGameObjectMessages.optionsGameObjectDataSchemasValue02,
          1: FoxyGameGameObjectMessages.optionsGameObjectDataSchemasValue12,
        },
      ),
      8: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue82,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      9: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectChest
    3: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue14,
        reference: GameObjectDataReference.gameObjectLoot,
      ),
      2: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue23,
      ),
      3: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue33,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue43,
      ),
      5: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue53,
      ),
      6: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue62,
      ),
      7: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue32,
        reference: GameObjectDataReference.gameObjectTemplate,
      ),
      8: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsQuestId,
        reference: GameObjectDataReference.questTemplate,
      ),
      9: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsConditionTypeOptionsValue27,
      ),
      10: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue8,
        options: {
          0: FoxyGameGameObjectMessages.optionsGameObjectDataSchemasValue02,
          1: FoxyGameGameObjectMessages.optionsGameObjectDataSchemasValue12,
        },
      ),
      11: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue11,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      12: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue122,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      13: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue132,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      14: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue4,
      ),
      15: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue15,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      16: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue16,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectGeneric
    5: GameObjectDataSchema({
      0: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue16,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      1: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue17,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      2: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue24,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      3: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue44,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      5: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsQuestId,
        reference: GameObjectDataReference.questTemplate,
      ),
    }),
    // GameObjectTrap
    6: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsConditionTypeOptionsValue27,
      ),
      2: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue25,
      ),
      3: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsSpellId,
        reference: GameObjectDataReference.spell,
      ),
      4: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue45,
        options: GameObjectConstants.gameObjectTrapTypeOptions,
      ),
      5: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue54,
      ),
      6: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue2,
      ),
      7: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue7,
      ),
      8: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue24,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      9: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsDive,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      10: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      11: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue112,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      12: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue4,
      ),
      13: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue5,
      ),
      14: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue142,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectChair
    7: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue03,
      ),
      1: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue18,
        options: GameObjectConstants.gameObjectChairHeightOptions,
      ),
      2: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue26,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      3: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue34,
      ),
    }),
    // GameObjectSpellFocus
    8: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue04,
        reference: GameObjectDataReference.spellFocusObject,
      ),
      1: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue19,
      ),
      2: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue32,
        reference: GameObjectDataReference.gameObjectTemplate,
      ),
      3: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue24,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsQuestId,
        reference: GameObjectDataReference.questTemplate,
      ),
      5: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      6: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue16,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectText
    9: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue05,
        reference: GameObjectDataReference.pageText,
      ),
      1: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue110,
      ),
      2: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue22,
      ),
      3: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue82,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectGoober
    10: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsQuestId,
        reference: GameObjectDataReference.questTemplate,
      ),
      2: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue62,
      ),
      3: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue2,
      ),
      4: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue42,
      ),
      5: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue33,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      6: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue54,
      ),
      7: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue05,
        reference: GameObjectDataReference.pageText,
      ),
      8: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue110,
      ),
      9: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue22,
      ),
      10: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsSpellId,
        reference: GameObjectDataReference.spell,
      ),
      11: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      12: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue32,
        reference: GameObjectDataReference.gameObjectTemplate,
      ),
      13: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      14: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue4,
      ),
      15: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue5,
      ),
      16: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue8,
        options: {
          0: FoxyGameGameObjectMessages.optionsGameObjectDataSchemasValue02,
          1: FoxyGameGameObjectMessages.optionsGameObjectDataSchemasValue12,
        },
      ),
      17: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue82,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      18: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue16,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      19: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsConditionSourceTypeOptionsValue14,
        reference: GameObjectDataReference.gossipMenu,
      ),
      20: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue20,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectTransport
    11: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue06,
      ),
      1: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue0,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      2: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue2,
      ),
      3: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue35,
      ),
      4: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue46,
      ),
    }),
    // GameObjectAreaDamage
    12: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue111,
      ),
      2: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue27,
      ),
      3: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue36,
      ),
      4: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue47,
      ),
      5: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue2,
      ),
      6: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue4,
      ),
      7: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue5,
      ),
    }),
    // GameObjectCamera
    13: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue113,
        reference: GameObjectDataReference.cinematicSequence,
      ),
      2: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue62,
      ),
      3: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue4,
      ),
    }),
    // GameObjectMapObjTransport
    15: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue07,
        reference: GameObjectDataReference.taxiPath,
      ),
      1: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue114,
      ),
      2: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue28,
      ),
      3: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue37,
      ),
      4: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue48,
      ),
      5: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue55,
      ),
      6: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsMapId,
        reference: GameObjectDataReference.map,
      ),
      7: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsStateOfTheWorldId,
      ),
      8: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue83,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectRitual
    18: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue08,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsSpellId,
        reference: GameObjectDataReference.spell,
      ),
      2: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue29,
        reference: GameObjectDataReference.spell,
      ),
      3: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue38,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue49,
        reference: GameObjectDataReference.spell,
      ),
      5: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue56,
      ),
      6: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue63,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      7: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue72,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectGuardPost
    21: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue09,
        reference: GameObjectDataReference.creatureTemplate,
      ),
      1: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue115,
      ),
    }),
    // GameObjectSpellCaster
    22: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsSpellId,
        reference: GameObjectDataReference.spell,
      ),
      1: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue115,
      ),
      2: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue210,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      3: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue82,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectMeetingStone
    23: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue010,
      ),
      1: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue116,
      ),
      2: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsRegionalId,
        reference: GameObjectDataReference.area,
      ),
    }),
    // GameObjectFlagStand
    24: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue117,
        reference: GameObjectDataReference.spell,
      ),
      2: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue211,
      ),
      3: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue39,
        reference: GameObjectDataReference.spell,
      ),
      4: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue410,
        reference: GameObjectDataReference.spell,
      ),
      5: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      6: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue4,
      ),
      7: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue8,
        options: {
          0: FoxyGameGameObjectMessages.optionsGameObjectDataSchemasValue02,
          1: FoxyGameGameObjectMessages.optionsGameObjectDataSchemasValue12,
        },
      ),
    }),
    // GameObjectFishingHole
    25: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue111,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue14,
        reference: GameObjectDataReference.gameObjectLoot,
      ),
      2: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue212,
      ),
      3: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue310,
      ),
      4: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
    }),
    // GameObjectFlagDrop
    26: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue1,
        reference: GameObjectDataReference.lock,
      ),
      1: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue62,
      ),
      2: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue117,
        reference: GameObjectDataReference.spell,
      ),
      3: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue3,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      4: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue4,
      ),
    }),
    // GameObjectMiniGame
    27: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue011,
      ),
    }),
    // GameObjectCapturePoint
    29: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue111,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsSpellId,
        reference: GameObjectDataReference.spell,
      ),
      2: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue213,
      ),
      3: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue311,
      ),
      4: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue411,
      ),
      5: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue57,
      ),
      6: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue64,
      ),
      7: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue73,
      ),
      8: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue84,
      ),
      9: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue9,
      ),
      10: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue10,
      ),
      11: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue118,
      ),
      12: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue123,
      ),
      13: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue133,
      ),
      14: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue143,
      ),
      15: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue152,
      ),
      16: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue162,
      ),
      17: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue172,
      ),
      18: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue52,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      19: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue17,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      20: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue202,
      ),
      21: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue21,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectAuraGenerator
    30: GameObjectDataSchema({
      0: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue0,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      1: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue111,
      ),
      2: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue214,
        reference: GameObjectDataReference.spell,
      ),
      3: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue312,
      ),
      4: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue412,
        reference: GameObjectDataReference.spell,
      ),
      5: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue58,
      ),
      6: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue24,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
    }),
    // GameObjectDungeonDifficulty
    31: GameObjectDataSchema({
      0: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsMapId,
        reference: GameObjectDataReference.map,
      ),
      1: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue119,
      ),
    }),
    // GameObjectBarberChair
    32: GameObjectDataSchema({
      0: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue18,
        options: GameObjectConstants.gameObjectChairHeightOptions,
      ),
      1: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue120,
      ),
    }),
    // GameObjectDestructibleBuilding
    33: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue012,
      ),
      1: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue121,
        reference: GameObjectDataReference.creatureTemplate,
      ),
      2: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue215,
      ),
      3: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue313,
      ),
      4: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue413,
        reference: GameObjectDataReference.gameObjectDisplayInfo,
      ),
      5: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue59,
      ),
      9: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue92,
      ),
      10: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue102,
        reference: GameObjectDataReference.gameObjectDisplayInfo,
      ),
      14: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue144,
      ),
      16: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue163,
      ),
      18: IntegerReferenceFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue182,
        reference: GameObjectDataReference.destructibleModelData,
      ),
      19: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue192,
      ),
      22: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue222,
      ),
    }),
    // GameObjectTrapDoor
    35: GameObjectDataSchema({
      0: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue013,
      ),
      1: IntegerEnumFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue0,
        options: GameObjectConstants.gameObjectBooleanOptions,
      ),
      2: IntegerNumberFieldSpec(
        FoxyGameGameObjectMessages.fieldsGameObjectDataSchemasValue2,
      ),
    }),
  };
  static const gameObjectChairHeightOptions = <int, FoxyMessage>{
    0: FoxyGameGameObjectMessages.optionsGameObjectChairHeightOptionsValue0,
    1: FoxyGameGameObjectMessages.optionsGameObjectChairHeightOptionsValue1,
    2: FoxyGameGameObjectMessages.optionsGameObjectChairHeightOptionsValue2,
  };
  static const gameObjectBooleanOptions = <int, FoxyMessage>{
    0: FoxyGameGameObjectMessages.optionsConditionBooleanOptionsValue0,
    1: FoxyGameGameObjectMessages.optionsConditionBooleanOptionsValue1,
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
