import 'package:foxy/entity/game_event_pool_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'game_event_pool_repository.g.dart';

@FoxyRepository(linkKey: ['eventEntry'])
class GameEventPoolRepository
    with RepositoryMixin, _GameEventPoolRepositoryMixin {
  @override
  Future<GameEventPoolKey> copyGameEventPool(GameEventPoolKey key) async {
    throw const CopyNotSupportedException(
      'pool_entry is unique in game_event_pool; add a new entry instead',
    );
  }

  @override
  Future<int> countGameEventPools(int eventEntry) {
    return laconic.table(_table).whereIn('eventEntry', [
      eventEntry,
      -eventEntry,
    ]).count();
  }

  @override
  Future<GameEventPoolEntity> createGameEventPool(int eventEntry) async {
    return GameEventPoolEntity(eventEntry: eventEntry);
  }

  @override
  Future<List<BriefGameEventPoolEntity>> getBriefGameEventPools(
    int eventEntry, {
    int page = 1,
  }) async {
    final rows = await laconic
        .table('$_table as gep')
        .select([
          'gep.eventEntry',
          'gep.pool_entry',
          'COALESCE(pt.description, "") as poolDescription',
        ])
        .leftJoin(
          'pool_template as pt',
          (join) => join.on('gep.pool_entry', 'pt.entry'),
        )
        .whereIn('gep.eventEntry', [eventEntry, -eventEntry])
        .orderBy('gep.pool_entry')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefGameEventPoolEntity.fromJson(row.toMap()))
        .toList();
  }

  @override
  Future<void> _beforeStore(GameEventPoolEntity gameEventPool) async {
    if (gameEventPool.eventEntry == 0) {
      throw const ValidationException('eventEntry must be non-zero');
    }
  }

  @override
  Future<void> _beforeUpdate(
    GameEventPoolKey originalKey,
    GameEventPoolEntity gameEventPool,
  ) async {
    if (gameEventPool.eventEntry == 0) {
      throw const ValidationException('eventEntry must be non-zero');
    }
  }
}
