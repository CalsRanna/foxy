import 'package:foxy/entity/achievement_criteria_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/model/dbc/dbc_locale.dart';
import 'package:foxy/repository/dbc_locale_repository_mixin.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'achievement_criteria_repository.g.dart';

@FoxyRepository(linkKey: ['achievementId'])
class AchievementCriteriaRepository
    with
        RepositoryMixin,
        DbcLocaleRepositoryMixin,
        _AchievementCriteriaRepositoryMixin {
  @override
  String get dbcLocaleTableName => _table;

  @override
  Future<AchievementCriteriaKey> copyAchievementCriteria(
    AchievementCriteriaKey key,
  ) async {
    final source = await getAchievementCriteria(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final copied = source.copyWith(id: await _getNextId());
    await storeAchievementCriteria(copied);
    return AchievementCriteriaKey.fromEntity(copied);
  }

  Future<int> countAllAchievementCriteria() => laconic.table(_table).count();

  @override
  Future<AchievementCriteriaEntity> createAchievementCriteria(
    int achievementId,
  ) async {
    return AchievementCriteriaEntity(
      id: await _getNextId(),
      achievementId: achievementId,
    );
  }

  Future<List<AchievementCriteriaEntity>> getAllAchievementCriteria() async {
    final rows = await laconic.table(_table).orderBy('ID').get();
    return rows
        .map((row) => AchievementCriteriaEntity.fromJson(row.toMap()))
        .toList();
  }

  @override
  Future<List<BriefAchievementCriteriaEntity>> getBriefAchievementCriterias(
    int achievementId, {
    int page = 1,
  }) async {
    final rows = await laconic
        .table(_table)
        .select([
          'ID',
          'Achievement_ID',
          'Type',
          'Asset_ID',
          'Quantity',
          'Description_lang_zhCN',
          'Ui_order',
        ])
        .where('Achievement_ID', achievementId)
        .orderBy('Ui_order')
        .orderBy('ID')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefAchievementCriteriaEntity.fromJson(row.toMap()))
        .toList();
  }

  Future<int> _getNextId() async {
    final id = await nextMaxPlusOne(_table, 'ID');
    if (id > 0xffff) {
      throw IdExhaustedException(
        'no free smallint unsigned ID left in Achievement_Criteria.dbc',
      );
    }
    return id;
  }
}
