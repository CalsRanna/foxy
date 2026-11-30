import 'package:foxy/entity/creature_text_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/infrastructure/database/parse_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'creature_text_repository.g.dart';

@FoxyRepository(
  autoIncrementKey: 'id',
  autoIncrementScope: ['creatureId', 'groupId'],
)
@FoxyFilter.text('creatureId', column: 'ct.CreatureID')
@FoxyFilter.text('text', column: 'ct.Text')
@FoxyFilter.text('comment', column: 'ct.comment')
class CreatureTextRepository
    with RepositoryMixin, _CreatureTextRepositoryMixin {
  static const primaryKeyColumns = {'CreatureID', 'GroupID', 'ID'};
  static const maxTextId = 255;
  static const _localeTable = 'creature_text_locale';
  static const _creatureTable = 'creature_template';
  static const _creatureLocaleTable = 'creature_template_locale';

  @override
  Future<CreatureTextKey> copyCreatureText(CreatureTextKey key) async {
    final source = await getCreatureText(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final nextId = await getNextId(source.creatureId, source.groupId);
    final candidate = source.copyWith(id: nextId);
    await storeCreatureText(candidate);
    return CreatureTextKey.fromEntity(candidate);
  }

  @override
  Future<int> countCreatureTexts({CreatureTextFilter? filter}) async {
    final needsLocaleJoin =
        localeEnabled && filter != null && filter.text.isNotEmpty;
    var builder = laconic.table('$_table as ct');
    if (needsLocaleJoin) {
      builder = _joinTextLocale(builder);
    }
    builder = _applyFilter(builder, filter);
    return builder.count();
  }

  Future<int> countCreatureTextsForCreature(int creatureId) {
    return laconic.table(_table).where('CreatureID', creatureId).count();
  }

  @override
  Future<CreatureTextEntity> createCreatureText({
    int creatureId = 0,
    int groupId = 0,
  }) async {
    final nextId = creatureId > 0 ? await getNextId(creatureId, groupId) : 0;
    return CreatureTextEntity(
      creatureId: creatureId,
      groupId: groupId,
      id: nextId,
    );
  }

  @override
  Future<List<BriefCreatureTextEntity>> getBriefCreatureTexts({
    int page = 1,
    CreatureTextFilter? filter,
  }) async {
    final offset = (page - 1) * kPageSize;
    var builder = _buildBriefQuery(includeCreatureName: true);
    builder = _applyFilter(builder, filter);
    final results = await builder
        .orderBy('ct.CreatureID')
        .orderBy('ct.GroupID')
        .orderBy('ct.ID')
        .limit(kPageSize)
        .offset(offset)
        .get();
    return results
        .map((row) => BriefCreatureTextEntity.fromJson(row.toMap()))
        .toList();
  }

  Future<List<BriefCreatureTextEntity>> getBriefCreatureTextsForCreature(
    int creatureId, {
    int page = 1,
  }) async {
    final offset = (page - 1) * kPageSize;
    final builder = _buildBriefQuery(includeCreatureName: false)
        .where('ct.CreatureID', creatureId)
        .orderBy('ct.GroupID')
        .orderBy('ct.ID')
        .limit(kPageSize)
        .offset(offset);
    final results = await builder.get();
    return results
        .map((row) => BriefCreatureTextEntity.fromJson(row.toMap()))
        .toList();
  }

  Future<int> getNextId(int creatureId, int groupId) async {
    final results = await laconic
        .table(_table)
        .select(['ID'])
        .where('CreatureID', creatureId)
        .where('GroupID', groupId)
        .get();
    return nextAvailableId(
      results.map((result) => (result.toMap()['ID'] as num).toInt()),
    );
  }

  @override
  QueryBuilder _applyFilter(QueryBuilder builder, CreatureTextFilter? filter) {
    if (filter == null) return builder;
    if (filter.creatureId.isNotEmpty) {
      builder = builder.where(
        'ct.CreatureID',
        int.tryParse(filter.creatureId) ?? 0,
      );
    }
    if (filter.text.isNotEmpty) {
      final textColumns = localeEnabled ? ['ct.Text', 'ctl.Text'] : ['ct.Text'];
      builder = builder.whereAny(
        textColumns,
        '%${ParseUtil.escapeLike(filter.text)}%',
        comparator: 'like',
      );
    }
    if (filter.comment.isNotEmpty) {
      builder = builder.where(
        'ct.comment',
        '%${ParseUtil.escapeLike(filter.comment)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  QueryBuilder _buildBriefQuery({required bool includeCreatureName}) {
    var builder = laconic.table('$_table as ct');
    final fields = <String>[
      'ct.CreatureID',
      'ct.GroupID',
      'ct.ID',
      'ct.Text',
      'ct.Type',
      'ct.Language',
      'ct.Probability',
      'ct.BroadcastTextId',
      'ct.comment',
      if (localeEnabled) 'ctl.Text as localeText',
      if (includeCreatureName) 'c.name as creatureName',
      if (includeCreatureName && localeEnabled) 'cl.Name as creatureLocaleName',
    ];
    builder = builder.select(fields);
    if (localeEnabled) {
      builder = _joinTextLocale(builder);
    }
    if (includeCreatureName) {
      builder = builder.leftJoin(
        '$_creatureTable as c',
        (join) => join.on('ct.CreatureID', 'c.entry'),
      );
      if (localeEnabled) {
        builder = builder.leftJoin(
          '$_creatureLocaleTable as cl',
          (join) => join.on('c.entry', 'cl.entry').where('cl.locale', 'zhCN'),
        );
      }
    }
    return builder;
  }

  QueryBuilder _joinTextLocale(QueryBuilder builder) {
    return builder.leftJoin(
      '$_localeTable as ctl',
      (join) => join
          .on('ct.CreatureID', 'ctl.CreatureID')
          .on('ct.GroupID', 'ctl.GroupID')
          .on('ct.ID', 'ctl.ID')
          .where('ctl.Locale', 'zhCN'),
    );
  }

  static int nextAvailableId(Iterable<int> usedIds) {
    final used = usedIds.toSet();
    for (var id = 0; id <= maxTextId; id++) {
      if (!used.contains(id)) return id;
    }
    throw IdExhaustedException(
      'creature_text ID has reached the maximum range 0..$maxTextId',
    );
  }
}
