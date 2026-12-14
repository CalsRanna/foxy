import 'package:foxy/feature/game_data/world/entity/achievement_reward_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'achievement_reward_repository.g.dart';

@FoxyRepository(linkKey: ['id'])
class AchievementRewardRepository
    with RepositoryMixin, _AchievementRewardRepositoryMixin {
  Future<AchievementRewardEntity> createAchievementReward([int? id]) async {
    return AchievementRewardEntity(
      id: id ?? await nextMaxPlusOne(_table, 'ID'),
    );
  }
}
