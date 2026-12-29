import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_template_entity.dart';
import 'package:foxy/feature/game_data/world/page/game_object_template/game_object_template_detail_page.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  test('Game object types map to labels and unknown values fall back', () {
    expect(
      FoxyTexts.chinese.resolve(
        const BriefGameObjectTemplateEntity(type: 2).typeLabel,
      ),
      '任务发放者',
    );
    expect(
      FoxyTexts.chinese.resolve(
        const BriefGameObjectTemplateEntity(type: 99).typeLabel,
      ),
      '99',
    );
  });

  test('Game object loot template ID resolves from Data1 only for Chest and FishingHole', () {
    expect(GameObjectTemplateDetailPage.lootTemplateId(null), 0);
    expect(
      GameObjectTemplateDetailPage.lootTemplateId(
        const GameObjectTemplateEntity(entry: 100, type: 3, data1: 200),
      ),
      200,
    );
    expect(
      GameObjectTemplateDetailPage.lootTemplateId(
        const GameObjectTemplateEntity(entry: 100, type: 25, data1: 300),
      ),
      300,
    );
    expect(
      GameObjectTemplateDetailPage.lootTemplateId(
        const GameObjectTemplateEntity(entry: 100, type: 3, data1: 0),
      ),
      0,
    );
    expect(
      GameObjectTemplateDetailPage.lootTemplateId(
        const GameObjectTemplateEntity(entry: 100, type: 0, data1: 200),
      ),
      0,
    );
  });

  test(
    'Game object loot tab is disabled when unpersisted or without loot Data1',
    () {
      expect(GameObjectTemplateDetailPage.disabledTabIndexes(null, 4), {
        1,
        2,
        3,
      });
      expect(GameObjectTemplateDetailPage.disabledTabIndexes(0, 4), {1, 2, 3});
      expect(
        GameObjectTemplateDetailPage.disabledTabIndexes(
          100,
          4,
          template: const GameObjectTemplateEntity(
            entry: 100,
            type: 0,
            data1: 200,
          ),
        ),
        {3},
      );
      expect(
        GameObjectTemplateDetailPage.disabledTabIndexes(
          100,
          4,
          template: const GameObjectTemplateEntity(
            entry: 100,
            type: 3,
            data1: 0,
          ),
        ),
        {3},
      );
      expect(
        GameObjectTemplateDetailPage.disabledTabIndexes(
          100,
          4,
          template: const GameObjectTemplateEntity(
            entry: 100,
            type: 3,
            data1: 200,
          ),
        ),
        isEmpty,
      );
      expect(
        GameObjectTemplateDetailPage.disabledTabIndexes(
          100,
          4,
          template: const GameObjectTemplateEntity(
            entry: 100,
            type: 25,
            data1: 300,
          ),
        ),
        isEmpty,
      );
    },
  );
}
