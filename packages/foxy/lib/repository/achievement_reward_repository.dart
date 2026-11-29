import 'package:foxy/entity/achievement_reward_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'achievement_reward_repository.g.dart';

@FoxyRepository()
class AchievementRewardRepository
    with RepositoryMixin, _AchievementRewardRepositoryMixin {
  Future<AchievementRewardEntity> createAchievementReward([int? id]) async {
    return AchievementRewardEntity(
      id: id ?? await nextMaxPlusOne(_table, 'ID'),
    );
  }
}
