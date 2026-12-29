import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

void main() {
  test('Access requirements use TeamId, not the tavern faction mask', () {
    expect(
      {
        for (final e in DungeonAccessConstants.factions.entries)
          e.key: FoxyTexts.chinese.resolve(e.value),
      },
      {0: '联盟', 1: '部落', 2: '双方'},
    );
    expect(
      {
        for (final e in AreaTableConstants.areaTeamOptions.entries)
          e.key: FoxyTexts.chinese.resolve(e.value),
      },
      {0: '无阵营', 2: '联盟', 4: '部落', 6: '双方'},
    );
  });
  test('The core dispatches requirement types by their stored values', () {
    expect(
      {
        for (final e in DungeonAccessConstants.requirementTypes.entries)
          e.key: FoxyTexts.chinese.resolve(e.value),
      },
      {0: '成就', 1: '任务', 2: '物品'},
    );
  });
}
