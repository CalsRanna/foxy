import 'package:foxy/entity/pool_pool_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'pool_pool_repository.g.dart';

@FoxyRepository(linkKey: ['motherPool'])
class PoolPoolRepository with RepositoryMixin, _PoolPoolRepositoryMixin {
  @override
  Future<PoolPoolKey> copyPoolPool(PoolPoolKey key) async {
    throw const CopyNotSupportedException(
      'child pool_id is unique across mother pools; add a new member instead',
    );
  }

  @override
  Future<int> countPoolPools(int motherPool) {
    return laconic.table(_table).where('mother_pool', motherPool).count();
  }

  @override
  Future<PoolPoolEntity> createPoolPool(int motherPool) async {
    return PoolPoolEntity(motherPool: motherPool);
  }

  @override
  Future<List<BriefPoolPoolEntity>> getBriefPoolPools(
    int motherPool, {
    int page = 1,
  }) async {
    final rows = await laconic
        .table('$_table as pp')
        .select([
          'pp.pool_id',
          'pp.mother_pool',
          'pp.chance',
          'pp.description',
          'COALESCE(pt.description, "") as childPoolDescription',
        ])
        .leftJoin(
          'pool_template as pt',
          (join) => join.on('pp.pool_id', 'pt.entry'),
        )
        .where('pp.mother_pool', motherPool)
        .orderBy('pp.pool_id')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefPoolPoolEntity.fromJson(row.toMap()))
        .toList();
  }

  @override
  Future<void> _beforeStore(PoolPoolEntity poolPool) async {
    _validate(poolPool);
  }

  @override
  Future<void> _beforeUpdate(
    PoolPoolKey originalKey,
    PoolPoolEntity poolPool,
  ) async {
    _validate(poolPool);
  }

  void _validate(PoolPoolEntity poolPool) {
    if (poolPool.chance < 0) {
      throw const ValidationException('chance must be non-negative');
    }
    if (poolPool.poolId == poolPool.motherPool) {
      throw const ValidationException('pool cannot reference itself');
    }
  }
}
