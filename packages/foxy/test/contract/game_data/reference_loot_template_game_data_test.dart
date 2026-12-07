import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/loot/entity/reference_loot_template_entity.dart';

void main() {
  test('Entity defaults match AzerothCore SQL', () {
    final entity = const ReferenceLootTemplateEntity();
    expect(entity.entry, 0);
    expect(entity.item, 0);
    expect(entity.reference, 0);
    expect(entity.chance, 100);
    expect(entity.questRequired, isFalse);
    expect(entity.lootMode, 1);
    expect(entity.groupId, 0);
    expect(entity.minCount, 1);
    expect(entity.maxCount, 1);
    expect(entity.comment, '');
  });

  test(
    'fromJson accepts MySQL numeric types and round trips all ten columns',
    () {
      final entity = ReferenceLootTemplateEntity.fromJson({
        'Entry': 1001,
        'Item': 36917,
        'Reference': 0,
        'Chance': 16,
        'QuestRequired': 1,
        'LootMode': 0x8001,
        'GroupId': 1,
        'MinCount': 1,
        'MaxCount': 2,
        'Comment': 'Bloodstone',
      });
      expect(entity.chance, 16.0);
      expect(entity.questRequired, isTrue);
      expect(entity.toJson(), {
        'Entry': 1001,
        'Item': 36917,
        'Reference': 0,
        'Chance': 16.0,
        'QuestRequired': 1,
        'LootMode': 0x8001,
        'GroupId': 1,
        'MinCount': 1,
        'MaxCount': 2,
        'Comment': 'Bloodstone',
      });
    },
  );
}
