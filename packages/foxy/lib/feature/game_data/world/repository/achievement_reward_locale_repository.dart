import 'package:foxy/feature/game_data/world/entity/achievement_reward_locale_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'achievement_reward_locale_repository.g.dart';

@FoxyRepository(retryOnDuplicate: false)
class AchievementRewardLocaleRepository
    with RepositoryMixin, _AchievementRewardLocaleRepositoryMixin {
  Future<List<AchievementRewardLocaleEntity>> getAchievementRewardLocales(
    int id,
  ) async {
    final rows = await laconic
        .table(_table)
        .where('ID', id)
        .orderBy('Locale')
        .get();
    return rows
        .map((row) => AchievementRewardLocaleEntity.fromJson(row.toMap()))
        .toList();
  }
}
