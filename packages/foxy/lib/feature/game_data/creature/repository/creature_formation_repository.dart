import 'package:foxy/feature/game_data/creature/entity/creature_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_formation_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'creature_formation_repository.g.dart';

// Each spawn owns exactly one membership. Never renumber a duplicate GUID.
@FoxyRepository(linkKey: ['memberGuid'])
class CreatureFormationRepository
    with RepositoryMixin, _CreatureFormationRepositoryMixin {
  String get _templateName => localeEnabled
      ? "${LocalizedTextSql.preferredOrFallback('tl.Name', 't.name')} as templateName"
      : 't.name as templateName';

  Future<int> countLeaders(int guid, String templateName) =>
      _leaders(guid, templateName).count();

  Future<List<CreatureFormationRow>> formationFor(int guid) async {
    // Fall back to the leader GUID for a formation missing its self-row.
    final query = laconic
        .table('$_table as f')
        .leftJoin('creature as c', (join) => join.on('f.memberGUID', 'c.guid'));
    final rows = await _joinTemplate(query)
        .select(['f.*', _templateName])
        .whereRaw(
          'f.leaderGUID = COALESCE('
          '(SELECT leaderGUID FROM $_table WHERE memberGUID = ?), ?)',
          [guid, guid],
        )
        .orderByRaw('(f.memberGUID = f.leaderGUID) DESC')
        .orderBy('f.memberGUID')
        .get();
    return rows.map((row) {
      final data = row.toMap();
      return (
        member: CreatureFormationEntity.fromJson(data),
        templateName: data['templateName']?.toString() ?? '',
      );
    }).toList();
  }

  Future<List<BriefCreatureEntity>> getLeaders(
    int guid,
    String templateName,
    int page,
  ) async {
    final rows = await _leaders(guid, templateName)
        .select(['c.*', _templateName])
        .orderBy('c.guid')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefCreatureEntity.fromJson(row.toMap()))
        .toList();
  }

  Future<List<int>> lockedMemberGuids(int leaderGuid) async {
    final rows = await laconic
        .table(_table)
        .select(['memberGUID'])
        .where('leaderGUID', leaderGuid)
        .lockForUpdate()
        .get();
    return rows.map((row) => row.toMap()['memberGUID'] as int).toList();
  }

  Future<void> removeMember(CreatureFormationEntity member) async {
    final removed = await trackActivityWrite(
      _table,
      beforeKey: activityKey(member.memberGuid),
      write: () => laconic
          .table(_table)
          .where('memberGUID', member.memberGuid)
          .where('leaderGUID', member.leaderGuid)
          .delete(),
    );
    if (removed == 0) {
      throw const RecordNotFoundException('formation membership changed');
    }
  }

  @override
  Future<void> _beforeStore(CreatureFormationEntity creatureFormation) =>
      _validate(creatureFormation);

  @override
  Future<void> _beforeUpdate(
    int originalKey,
    CreatureFormationEntity creatureFormation,
  ) => _validate(creatureFormation, originalKey);

  QueryBuilder _joinTemplate(QueryBuilder query) => query
      .leftJoin('creature_template as t', (join) => join.on('c.id', 't.entry'))
      .when(
        localeEnabled,
        (query) => query.leftJoin(
          'creature_template_locale as tl',
          (join) => join.on('t.entry', 'tl.entry').where('tl.locale', 'zhCN'),
        ),
      );

  QueryBuilder _leaders(int guid, String templateName) {
    final query = _joinTemplate(laconic.table('creature as c')).whereRaw(
      'c.guid IN (SELECT memberGUID FROM $_table WHERE leaderGUID = memberGUID)',
    );
    if (guid != 0) query.where('c.guid', guid);
    if (templateName.isEmpty) return query;
    return query.whereAny(
      ['t.name', if (localeEnabled) 'tl.Name'],
      '%${ParseUtil.escapeLike(templateName)}%',
      comparator: 'like',
    );
  }

  Future<void> _validate(
    CreatureFormationEntity member, [
    int? originalKey,
  ]) async {
    if (member.leaderGuid <= 0 ||
        member.memberGuid <= 0 ||
        !member.dist.isFinite ||
        member.dist < 0 ||
        !member.angle.isFinite ||
        member.angle < 0 ||
        member.point1 < 0 ||
        member.point1 > 65535 ||
        member.point2 < 0 ||
        member.point2 > 65535) {
      throw const ValidationException('invalid formation values');
    }
    final spawns = await laconic
        .table('creature')
        .select(['guid'])
        .whereIn('guid', [member.leaderGuid, member.memberGuid])
        .lockForUpdate()
        .get();
    if (spawns.length != (member.isLeader ? 1 : 2)) {
      throw const RecordNotFoundException('formation spawn not found');
    }

    final rows = await laconic
        .table(_table)
        .select(['leaderGUID', 'memberGUID'])
        .whereIn('memberGUID', [
          member.leaderGuid,
          member.memberGuid,
          originalKey,
        ])
        .lockForUpdate()
        .get();
    final owners = {
      for (final row in rows)
        row.toMap()['memberGUID'] as int: row.toMap()['leaderGUID'] as int,
    };
    final owner = owners[member.memberGuid];
    if (originalKey != member.memberGuid && owner != null) {
      throw FormationMemberConflictException(owner);
    }
    if ((!member.isLeader && owners[member.leaderGuid] != member.leaderGuid) ||
        (originalKey != null && owners[originalKey] != member.leaderGuid)) {
      throw const RecordNotFoundException(
        'formation leader or membership changed',
      );
    }
  }
}
