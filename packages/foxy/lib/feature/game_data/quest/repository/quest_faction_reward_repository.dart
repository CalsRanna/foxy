import 'package:foxy/feature/game_data/quest/entity/quest_faction_reward_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'quest_faction_reward_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('id')
class QuestFactionRewardRepository
    with RepositoryMixin, _QuestFactionRewardRepositoryMixin {
  @override
  Future<QuestFactionRewardEntity> createQuestFactionReward() async {
    return QuestFactionRewardEntity(id: await _getAvailableId());
  }

  Future<List<QuestFactionRewardEntity>> getQuestFactionRewards() async {
    final rows = await laconic.table(_table).orderBy('ID').get();
    return rows
        .map((row) => QuestFactionRewardEntity.fromJson(row.toMap()))
        .toList();
  }

  Future<int> _getAvailableId() async {
    if (await getQuestFactionReward(1) == null) {
      return 1;
    }
    if (await getQuestFactionReward(2) == null) {
      return 2;
    }
    throw DuplicateKeyException(
      'fixed quest faction reward records 1 and 2 already exist',
    );
  }
}
