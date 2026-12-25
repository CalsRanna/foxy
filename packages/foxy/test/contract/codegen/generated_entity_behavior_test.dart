import 'package:foxy/feature/game_data/item/entity/glyph_property_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/pickpocketing_loot_template_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/char_title_entity.dart';
import 'package:test/test.dart';
import 'package:warcrafty/warcrafty.dart';

void main() {
  test('Generated Glyph preserves the full physical row, copyWith, and value semantics', () {
    final row = <String, dynamic>{
      'ID': 7,
      'SpellID': 8,
      'GlyphSlotFlags': 9,
      'SpellIconID': 10,
    };
    final left = GlyphPropertyEntity.fromJson(row);
    final right = GlyphPropertyEntity.fromJson(row);

    expect(left.toJson(), row);
    expect(left.copyWith(spellId: 80).toJson(), {...row, 'SpellID': 80});
    expect(left, right);
    expect(left.hashCode, right.hashCode);
    expect(left.toString(), contains('spellIconId: 10'));
  });

  test('Generated scalar fixture converts doubles, booleans, and nonzero defaults and builds a composite key', () {
    final entity = PickpocketingLootTemplateEntity.fromJson({
      'Entry': 11,
      'Item': 22,
      'Chance': 25,
      'QuestRequired': 1,
    });

    expect(entity.chance, 25.0);
    expect(entity.questRequired, isTrue);
    expect(entity.lootMode, 1);
    expect(entity.minCount, 1);
    expect(entity.toJson()['QuestRequired'], 1);
    expect(
      PickpocketingLootTemplateKey.fromEntity(entity),
      const PickpocketingLootTemplateKey(entry: 11, item: 22),
    );
  });

  test(
    'Generated CharTitle preserves schema field order and value semantics',
    () {
      const left = CharTitleEntity(id: 1, nameLangZhCN: '勇士', maskId: 37);
      const right = CharTitleEntity(id: 1, nameLangZhCN: '勇士', maskId: 37);

      expect(
        left.toJson().keys,
        orderedEquals(Definitions.charTitles.fields.map((field) => field.name)),
      );
      expect(left, right);
      expect(left.hashCode, right.hashCode);
      expect(left.toString(), contains('nameLangZhCN: 勇士'));
    },
  );
}
