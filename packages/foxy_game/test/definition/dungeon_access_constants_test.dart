import 'package:foxy_game/definition.dart';
import 'package:test/test.dart';

void main() {
  test('Access requirements use TeamId, not the tavern faction mask', () {
    expect(DungeonAccessConstants.factions, {0: '联盟', 1: '部落', 2: '双方'});
    expect(AreaTableConstants.areaTeamOptions, {
      0: '无阵营',
      2: '联盟',
      4: '部落',
      6: '双方',
    });
  });
  test('The core dispatches requirement types by their stored values', () {
    expect(DungeonAccessConstants.requirementTypes, {
      0: '成就',
      1: '任务',
      2: '物品',
    });
  });
}
