import 'package:foxy/entity/achievement_reward_locale_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'achievement_reward_locale_repository.g.dart';

@FoxyRepository()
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
