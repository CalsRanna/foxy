import 'package:foxy/feature/game_data/world/entity/pool_game_object_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'pool_game_object_repository.g.dart';

@FoxyRepository(linkKey: ['poolEntry'])
class PoolGameObjectRepository
    with RepositoryMixin, _PoolGameObjectRepositoryMixin {
  @override
  Future<PoolGameObjectKey> copyPoolGameObject(PoolGameObjectKey key) async {
    throw const CopyNotSupportedException(
      'gameobject guid is unique across pools; add a new member instead',
    );
  }

  @override
  Future<int> countPoolGameObjects(int poolEntry) {
    return laconic.table(_table).where('pool_entry', poolEntry).count();
  }

  @override
  Future<PoolGameObjectEntity> createPoolGameObject(int poolEntry) async {
    return PoolGameObjectEntity(poolEntry: poolEntry);
  }

  @override
  Future<List<BriefPoolGameObjectEntity>> getBriefPoolGameObjects(
    int poolEntry, {
    int page = 1,
  }) async {
    final rows = await laconic
        .table('$_table as pg')
        .select([
          'pg.guid',
          'pg.pool_entry',
          'pg.chance',
          'pg.description',
          'COALESCE(g.id, 0) as gameObjectId',
          localeEnabled
              ? "${LocalizedTextSql.preferredOrFallback('gtl.name', 'gt.name')} as gameObjectName"
              : 'gt.name as gameObjectName',
        ])
        .leftJoin('gameobject as g', (join) => join.on('pg.guid', 'g.guid'))
        .leftJoin(
          'gameobject_template as gt',
          (join) => join.on('g.id', 'gt.entry'),
        )
        .when(
          localeEnabled,
          (query) => query.leftJoin(
            'gameobject_template_locale as gtl',
            (join) =>
                join.on('gt.entry', 'gtl.entry').where('gtl.locale', 'zhCN'),
          ),
        )
        .where('pg.pool_entry', poolEntry)
        .orderBy('pg.guid')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefPoolGameObjectEntity.fromJson(row.toMap()))
        .toList();
  }

  @override
  Future<void> _beforeStore(PoolGameObjectEntity poolGameObject) async {
    if (poolGameObject.chance < 0) {
      throw const ValidationException('chance must be non-negative');
    }
  }

  @override
  Future<void> _beforeUpdate(
    PoolGameObjectKey originalKey,
    PoolGameObjectEntity poolGameObject,
  ) async {
    if (poolGameObject.chance < 0) {
      throw const ValidationException('chance must be non-negative');
    }
  }
}
