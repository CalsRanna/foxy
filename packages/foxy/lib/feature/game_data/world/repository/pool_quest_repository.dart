import 'package:foxy/feature/game_data/world/entity/pool_quest_entity.dart';
import 'package:foxy/feature/game_data/world/repository/quest_title_query.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'pool_quest_repository.g.dart';

@FoxyRepository(linkKey: ['poolEntry'])
class PoolQuestRepository with RepositoryMixin, _PoolQuestRepositoryMixin {
  @override
  Future<PoolQuestKey> copyPoolQuest(PoolQuestKey key) async {
    throw const CopyNotSupportedException(
      'quest entry is unique across pools; add a new member instead',
    );
  }

  @override
  Future<int> countPoolQuests(int poolEntry) {
    return laconic.table(_table).where('pool_entry', poolEntry).count();
  }

  @override
  Future<PoolQuestEntity> createPoolQuest(int poolEntry) async {
    return PoolQuestEntity(poolEntry: poolEntry);
  }

  @override
  Future<List<BriefPoolQuestEntity>> getBriefPoolQuests(
    int poolEntry, {
    int page = 1,
  }) async {
    final rows = await laconic
        .table('$_table as pq')
        .select(['pq.entry', 'pq.pool_entry', 'pq.description'])
        .withQuestTitle('pq.entry', localeEnabled: localeEnabled)
        .where('pq.pool_entry', poolEntry)
        .orderBy('pq.entry')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefPoolQuestEntity.fromJson(row.toMap()))
        .toList();
  }
}
