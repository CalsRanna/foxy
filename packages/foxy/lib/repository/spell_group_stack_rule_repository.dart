import 'package:foxy/entity/spell_group_stack_rule_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/infrastructure/database/parse_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:laconic/laconic.dart';

part 'spell_group_stack_rule_repository.g.dart';

@FoxyRepository()
@FoxyFilter.text('groupId')
@FoxyFilter.text('description')
class SpellGroupStackRuleRepository
    with RepositoryMixin, _SpellGroupStackRuleRepositoryMixin {
  static const _memberTable = 'spell_group';

  static const _groupUnionSql =
      'SELECT `id` AS group_id FROM `$_memberTable` '
      'UNION '
      'SELECT `group_id` FROM `spell_group_stack_rules`';

  @override
  Future<int> copySpellGroupStackRule(int key) async {
    final sourceRule = await getSpellGroupStackRule(key);
    final memberRows = await laconic
        .table(_memberTable)
        .select(['`spell_id`'])
        .where('`id`', key)
        .orderBy('`spell_id`')
        .get();
    if (sourceRule == null && memberRows.isEmpty) {
      throw RecordNotFoundException('spell_group record not found');
    }
    final nextId = await _nextGroupId();
    if (sourceRule != null) {
      await storeSpellGroupStackRule(sourceRule.copyWith(groupId: nextId));
    }
    for (final row in memberRows) {
      final spellId = _parseInt(row.toMap()['spell_id']);
      await trackActivityWrite(
        _memberTable,
        afterKey: {'id': nextId, 'spell_id': spellId},
        write: () => laconic.table(_memberTable).insert([
          prepareWriteJson({'id': nextId, 'spell_id': spellId}),
        ]),
      );
    }
    return nextId;
  }

  @override
  Future<int> countSpellGroupStackRules({
    SpellGroupStackRuleFilter? filter,
  }) async {
    final (whereClause, params) = _buildFilterClause(filter);
    final sql =
        'SELECT COUNT(*) AS aggregate '
        'FROM ($_groupUnionSql) AS g '
        'LEFT JOIN `$_table` AS sr ON sr.`group_id` = g.group_id'
        '$whereClause';
    final rows = await laconic.select(sql, params);
    if (rows.isEmpty) return 0;
    return _parseInt(rows.first.toMap()['aggregate']);
  }

  @override
  Future<SpellGroupStackRuleEntity> createSpellGroupStackRule() async {
    return SpellGroupStackRuleEntity(groupId: await _nextGroupId());
  }

  @override
  Future<void> destroySpellGroupStackRule(int key) async {
    await _beforeDestroy(key);
    final memberRows = await laconic
        .table(_memberTable)
        .select(['`spell_id`'])
        .where('`id`', key)
        .orderBy('`spell_id`')
        .get();
    final deletedRuleRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    var deletedMemberRows = 0;
    for (final row in memberRows) {
      final spellId = _parseInt(row.toMap()['spell_id']);
      deletedMemberRows += await trackActivityWrite(
        _memberTable,
        beforeKey: {'id': key, 'spell_id': spellId},
        write: () => laconic
            .table(_memberTable)
            .where('`id`', key)
            .where('`spell_id`', spellId)
            .delete(),
      );
    }
    if (deletedRuleRows == 0 && deletedMemberRows == 0) {
      throw RecordNotFoundException('spell_group record not found');
    }
  }

  @override
  Future<List<BriefSpellGroupStackRuleEntity>> getBriefSpellGroupStackRules({
    int page = 1,
    SpellGroupStackRuleFilter? filter,
  }) async {
    final offset = (page - 1) * kPageSize;
    final (whereClause, params) = _buildFilterClause(filter);
    final sql =
        'SELECT '
        'g.group_id AS group_id, '
        'COALESCE(sr.`stack_rule`, 0) AS stack_rule, '
        "COALESCE(sr.`description`, '') AS description, "
        'CASE WHEN sr.`group_id` IS NOT NULL THEN 1 ELSE 0 END AS hasStackRule, '
        'COALESCE(m.member_count, 0) AS memberCount '
        'FROM ($_groupUnionSql) AS g '
        'LEFT JOIN `$_table` AS sr ON sr.`group_id` = g.group_id '
        'LEFT JOIN ('
        'SELECT `id`, COUNT(*) AS member_count FROM `$_memberTable` GROUP BY `id`'
        ') AS m ON m.`id` = g.group_id'
        '$whereClause '
        'ORDER BY g.group_id '
        'LIMIT ? OFFSET ?';
    final rows = await laconic.select(sql, [...params, kPageSize, offset]);
    return rows
        .map((row) => BriefSpellGroupStackRuleEntity.fromJson(row.toMap()))
        .toList();
  }

  Future<bool> hasSpellGroupMembers(int key) async {
    return await laconic.table(_memberTable).where('`id`', key).count() > 0;
  }

  (String, List<Object?>) _buildFilterClause(
    SpellGroupStackRuleFilter? filter,
  ) {
    if (filter == null) return ('', const []);
    final conditions = <String>[];
    final params = <Object?>[];
    if (filter.groupId.isNotEmpty) {
      conditions.add('g.group_id = ?');
      params.add(int.tryParse(filter.groupId) ?? 0);
    }
    if (filter.description.isNotEmpty) {
      conditions.add('sr.`description` LIKE ?');
      params.add('%${ParseUtil.escapeLike(filter.description)}%');
    }
    if (conditions.isEmpty) return ('', const []);
    return (' WHERE ${conditions.join(' AND ')}', params);
  }

  Future<int> _nextGroupId() async {
    final nextFromRules = await nextMaxPlusOne(_table, 'group_id');
    final nextFromMembers = await nextMaxPlusOne(_memberTable, 'id');
    return nextFromRules > nextFromMembers ? nextFromRules : nextFromMembers;
  }

  int _parseInt(Object? raw) {
    if (raw is int) return raw;
    if (raw is num) return raw.toInt();
    return int.tryParse('$raw') ?? 0;
  }
}
