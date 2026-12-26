import 'package:foxy/feature/game_data/creature/entity/creature_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'creature_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('guid')
@FoxyFilter.integer('id')
@FoxyFilter.text('templateName', column: 't.name')
class CreatureRepository with RepositoryMixin, _CreatureRepositoryMixin {
  @override
  Future<int> countCreatures({CreatureFilter? filter}) {
    var builder = laconic.table(_table);
    if (filter != null && filter.templateName.isNotEmpty) {
      builder = _joinTemplate(builder);
    }
    return _applyFilter(builder, filter).count();
  }

  @override
  Future<CreatureEntity> createCreature() async {
    final guid = await nextMaxPlusOne(_table, 'guid');
    if (guid > 0xffffffff) {
      throw const IdExhaustedException('creature guid exceeds unsigned int');
    }
    return CreatureEntity(guid: guid, scriptName: '');
  }

  @override
  Future<List<BriefCreatureEntity>> getBriefCreatures({
    int page = 1,
    CreatureFilter? filter,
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
          ? "${LocalizedTextSql.preferredOrFallback('tl.Name', 't.name')} as templateName"
          : 't.name as templateName',
    ]);
    final rows = await _applyFilter(builder, filter)
        .orderBy('$_table.guid')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefCreatureEntity.fromJson(row.toMap()))
        .toList();
  }

  @override
  QueryBuilder _applyFilter(QueryBuilder builder, CreatureFilter? filter) {
    if (filter == null) return builder;
    if (filter.guid != 0) builder = builder.where('$_table.guid', filter.guid);
    if (filter.id != 0) builder = builder.where('$_table.id', filter.id);
    if (filter.templateName.isEmpty) return builder;
    return builder.whereAny(
      ['t.name', if (localeEnabled) 'tl.Name'],
      '%${ParseUtil.escapeLike(filter.templateName)}%',
      comparator: 'like',
    );
  }

  @override
  Future<void> _beforeStore(CreatureEntity creature) async {
    if (creature.id <= 0 ||
        await laconic
                .table('creature_template')
                .where('entry', creature.id)
                .count() ==
            0) {
      throw const ValidationException('invalid creature template');
    }
    if (creature.spawnMask <= 0 || creature.phaseMask <= 0) {
      throw const ValidationException('spawn and phase masks must be positive');
    }
  }

  @override
  Future<void> _beforeUpdate(int originalKey, CreatureEntity creature) =>
      _beforeStore(creature);

  QueryBuilder _joinTemplate(QueryBuilder builder) {
    builder = builder.leftJoin(
      'creature_template as t',
      (join) => join.on('$_table.id', 't.entry'),
    );
    if (localeEnabled) {
      builder = builder.leftJoin(
        'creature_template_locale as tl',
        (join) => join.on('t.entry', 'tl.entry').where('tl.locale', 'zhCN'),
      );
    }
    return builder;
  }
}
