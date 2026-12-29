import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

void main() {
  test('Spawn states and invisibility types cover the server values', () {
    expect(GameObjectConstants.stateOptions.keys.toSet(), {0, 1, 2});
    expect(
      GameObjectConstants.invisibilityTypeOptions.keys.toSet(),
      _range(0, 11),
    );
  });

  test('GameobjectTypes covers the full AzerothCore range from 0 to 35', () {
    expect(GameObjectConstants.gameObjectTypeOptions.keys.toSet(), {
      for (var type = 0; type <= 35; type++) type,
    });
  });

  test('GameObjectFlags contains only the nine database bits defined by the server', () {
    expect(
      GameObjectConstants.gameObjectFlagItems.map((item) => item.value).toSet(),
      {
        0x00000001,
        0x00000002,
        0x00000004,
        0x00000008,
        0x00000010,
        0x00000020,
        0x00000040,
        0x00000200,
        0x00000400,
      },
    );
  });

  test(
    'Editable Data0 through Data23 slots match the GameObjectData.h union',
    () {
      final expected = <int, Set<int>>{
        0: _range(0, 6),
        1: _range(0, 8),
        2: _range(0, 9),
        3: _range(0, 16),
        4: {},
        5: _range(0, 5),
        6: _range(0, 14),
        7: _range(0, 3),
        8: _range(0, 6),
        9: _range(0, 3),
        10: _range(0, 20),
        11: _range(0, 4),
        12: _range(0, 7),
        13: _range(0, 3),
        14: {},
        15: _range(0, 8),
        16: {},
        17: {},
        18: _range(0, 7),
        19: {},
        20: {},
        21: _range(0, 1),
        22: _range(0, 4),
        23: _range(0, 2),
        24: _range(0, 7),
        25: _range(0, 4),
        26: _range(0, 4),
        27: {0},
        28: {},
        29: _range(0, 21),
        30: _range(0, 6),
        31: _range(0, 1),
        32: _range(0, 1),
        33: {0, 1, 2, 3, 4, 5, 9, 10, 14, 16, 18, 19, 22},
        34: {},
        35: _range(0, 2),
      };

      for (var type = 0; type <= 35; type++) {
        final actual = <int>{};
        for (var index = 0; index < 24; index++) {
          if (!identical(
            GameObjectConstants.dataFieldSpec(type, index),
            GameObjectConstants.unusedGameObjectDataField,
          )) {
            actual.add(index);
          }
        }
        expect(actual, expected[type], reason: 'GameObject type $type');
      }
    },
  );

  test('Key Data references point to the exact store or world table', () {
    GameObjectDataReference referenceOf(int type, int index) =>
        switch (GameObjectConstants.dataFieldSpec(type, index)) {
          IntegerReferenceFieldSpec(:final reference) => reference,
          _ => fail('Data$index of type $type 不是引用规格'),
        };

    expect(referenceOf(8, 0), GameObjectDataReference.spellFocusObject);
    expect(referenceOf(13, 1), GameObjectDataReference.cinematicSequence);
    expect(referenceOf(15, 0), GameObjectDataReference.taxiPath);
    expect(referenceOf(33, 18), GameObjectDataReference.destructibleModelData);
    expect(referenceOf(33, 4), GameObjectDataReference.gameObjectDisplayInfo);
    expect(referenceOf(3, 1), GameObjectDataReference.gameObjectLoot);
  });

  test('Trap type, boolean, and chair height use selects and unused slots use unused number fields', () {
    expect(
      GameObjectConstants.dataFieldSpec(6, 4),
      isA<IntegerEnumFieldSpec<GameObjectDataReference>>(),
    );
    expect(
      GameObjectConstants.dataFieldSpec(0, 0),
      isA<IntegerEnumFieldSpec<GameObjectDataReference>>(),
    );
    expect(
      GameObjectConstants.dataFieldSpec(7, 1),
      isA<IntegerEnumFieldSpec<GameObjectDataReference>>(),
    );
    expect(
      GameObjectConstants.dataFieldSpec(4, 0),
      isA<IntegerNumberFieldSpec<GameObjectDataReference>>(),
    );
    expect(
      identical(
        GameObjectConstants.dataFieldSpec(4, 0),
        GameObjectConstants.unusedGameObjectDataField,
      ),
      isTrue,
    );
    expect(
      GameObjectConstants.dataFieldSpec(6, 3),
      isA<IntegerReferenceFieldSpec<GameObjectDataReference>>(),
    );
    expect({
      for (final e in GameObjectConstants.gameObjectTrapTypeOptions.entries)
        e.key: FoxyTexts.chinese.resolve(e.value),
    }, equals({0: '触发后不消失', 1: '触发后消失', 2: '炸弹（生成即施法并消失）'}));
    expect(
      FoxyTexts.chinese.resolve(
        GameObjectConstants.gameObjectFlagItems
            .firstWhere((item) => item.value == 0x00000020)
            .label,
      ),
      '永不消失',
    );
    for (final (type, index) in [(1, 8), (2, 7), (3, 10), (10, 16), (24, 7)]) {
      expect(
        GameObjectConstants.dataFieldSpec(type, index),
        isA<IntegerEnumFieldSpec<GameObjectDataReference>>().having(
          (spec) => {
            for (final e in spec.options.entries)
              e.key: FoxyTexts.chinese.resolve(e.value),
          },
          'options',
          equals({0: '忽略视线', 1: '检查视线'}),
        ),
      );
    }
    expect(
      FoxyTexts.chinese.resolve(GameObjectConstants.dataFieldSpec(3, 12).label),
      '禁战中开启',
    );
  });
}

Set<int> _range(int start, int end) => {
  for (var value = start; value <= end; value++) value,
};
