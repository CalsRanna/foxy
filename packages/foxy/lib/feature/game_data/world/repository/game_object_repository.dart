import 'package:foxy/feature/game_data/world/entity/game_object_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'game_object_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('guid')
@FoxyFilter.integer('id')
@FoxyFilter.text('templateName', column: 't.name')
class GameObjectRepository with RepositoryMixin, _GameObjectRepositoryMixin {
  @override
  Future<int> countGameObjects({GameObjectFilter? filter}) {
    var builder = laconic.table(_table);
    if (filter != null && filter.templateName.isNotEmpty) {
      builder = _joinTemplate(builder);
    }
    return _applyFilter(builder, filter).count();
  }

  @override
  Future<GameObjectEntity> createGameObject() async {
    final guid = await nextMaxPlusOne(_table, 'guid');
    if (guid > 0xffffffff) {
      throw const IdExhaustedException('gameobject guid exceeds unsigned int');
    }
    return GameObjectEntity(guid: guid, scriptName: '');
  }

  @override
  Future<List<BriefGameObjectEntity>> getBriefGameObjects({
    int page = 1,
    GameObjectFilter? filter,
  }) async {
    final builder = _joinTemplate(laconic.table(_table)).select([
      '$_table.guid',
      '$_table.id',
      '$_table.map',
      '$_table.zoneId',
      '$_table.areaId',
      '$_table.position_x',
      '$_table.position_y',
      '$_table.position_z',
      '$_table.spawntimesecs',
      localeEnabled
          ? "${LocalizedTextSql.preferredOrFallback('tl.name', 't.name')} as templateName"
          : 't.name as templateName',
    ]);
    final rows = await _applyFilter(builder, filter)
        .orderBy('$_table.guid')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefGameObjectEntity.fromJson(row.toMap()))
        .toList();
  }

  @override
  QueryBuilder _applyFilter(QueryBuilder builder, GameObjectFilter? filter) {
    if (filter == null) return builder;
    if (filter.guid != 0) builder = builder.where('$_table.guid', filter.guid);
    if (filter.id != 0) builder = builder.where('$_table.id', filter.id);
    if (filter.templateName.isEmpty) return builder;
    return builder.whereAny(
      ['t.name', if (localeEnabled) 'tl.name'],
      '%${ParseUtil.escapeLike(filter.templateName)}%',
      comparator: 'like',
    );
  }

  @override
  Future<void> _beforeStore(GameObjectEntity gameObject) async {
    if (gameObject.id <= 0 ||
        await laconic
                .table('gameobject_template')
                .where('entry', gameObject.id)
                .count() ==
            0) {
      throw const ValidationException('invalid gameobject template');
    }
    if (gameObject.spawnMask <= 0 || gameObject.phaseMask <= 0) {
      throw const ValidationException('spawn and phase masks must be positive');
    }
  }

  @override
  Future<void> _beforeUpdate(int originalKey, GameObjectEntity gameObject) =>
      _beforeStore(gameObject);

  QueryBuilder _joinTemplate(QueryBuilder builder) {
    builder = builder.leftJoin(
      'gameobject_template as t',
      (join) => join.on('$_table.id', 't.entry'),
    );
    if (localeEnabled) {
      builder = builder.leftJoin(
        'gameobject_template_locale as tl',
        (join) => join.on('t.entry', 'tl.entry').where('tl.locale', 'zhCN'),
      );
    }
    return builder;
  }
}
