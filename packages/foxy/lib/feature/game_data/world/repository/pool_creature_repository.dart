import 'package:foxy/feature/game_data/world/entity/pool_creature_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'pool_creature_repository.g.dart';

@FoxyRepository(linkKey: ['poolEntry'])
class PoolCreatureRepository
    with RepositoryMixin, _PoolCreatureRepositoryMixin {
  @override
  Future<PoolCreatureKey> copyPoolCreature(PoolCreatureKey key) async {
    throw const CopyNotSupportedException(
      'creature guid is unique across pools; add a new member instead',
    );
  }

  @override
  Future<int> countPoolCreatures(int poolEntry) {
    return laconic.table(_table).where('pool_entry', poolEntry).count();
  }

  @override
  Future<PoolCreatureEntity> createPoolCreature(int poolEntry) async {
    return PoolCreatureEntity(poolEntry: poolEntry);
  }

  @override
  Future<List<BriefPoolCreatureEntity>> getBriefPoolCreatures(
    int poolEntry, {
    int page = 1,
  }) async {
    final rows = await laconic
        .table('$_table as pc')
        .select([
          'pc.guid',
          'pc.pool_entry',
          'pc.chance',
          'pc.description',
          'COALESCE(c.id, 0) as creatureId',
          localeEnabled
              ? "${LocalizedTextSql.preferredOrFallback('ctl.Name', 'ct.name')} as creatureName"
              : 'ct.name as creatureName',
        ])
        .leftJoin('creature as c', (join) => join.on('pc.guid', 'c.guid'))
        .leftJoin(
          'creature_template as ct',
          (join) => join.on('c.id', 'ct.entry'),
        )
        .when(
          localeEnabled,
          (query) => query.leftJoin(
            'creature_template_locale as ctl',
            (join) =>
                join.on('ct.entry', 'ctl.entry').where('ctl.locale', 'zhCN'),
          ),
        )
        .where('pc.pool_entry', poolEntry)
        .orderBy('pc.guid')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefPoolCreatureEntity.fromJson(row.toMap()))
        .toList();
  }

  @override
  Future<void> _beforeStore(PoolCreatureEntity poolCreature) async {
    if (poolCreature.chance < 0) {
      throw const ValidationException('chance must be non-negative');
    }
  }

  @override
  Future<void> _beforeUpdate(
    PoolCreatureKey originalKey,
    PoolCreatureEntity poolCreature,
  ) async {
    if (poolCreature.chance < 0) {
      throw const ValidationException('chance must be non-negative');
    }
  }
}
