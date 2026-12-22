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
  Future<int> countLeaders(int guid, int id) => _leaders(guid, id).count();

  Future<List<CreatureFormationEntity>> formationFor(int guid) async {
    // Fall back to the leader GUID for a formation missing its self-row.
    final rows = await laconic.select(
      'SELECT * FROM $_table WHERE leaderGUID = COALESCE('
      '(SELECT leaderGUID FROM $_table WHERE memberGUID = ?), ?) '
      'ORDER BY (memberGUID = leaderGUID) DESC, memberGUID',
      [guid, guid],
    );
    return rows
        .map((row) => CreatureFormationEntity.fromJson(row.toMap()))
        .toList();
  }

  Future<List<BriefCreatureEntity>> getLeaders(
    int guid,
    int id,
    int page,
  ) async {
    final rows = await _leaders(
      guid,
      id,
    ).orderBy('guid').limit(kPageSize).offset((page - 1) * kPageSize).get();
    return rows
        .map((row) => BriefCreatureEntity.fromJson(row.toMap()))
        .toList();
  }

  Future<List<int>> lockedMemberGuids(int leaderGuid) async {
    final rows = await laconic.select(
      'SELECT memberGUID FROM $_table WHERE leaderGUID = ? FOR UPDATE',
      [leaderGuid],
    );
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

  QueryBuilder _leaders(int guid, int id) {
    var query = laconic
        .table('creature')
        .whereRaw(
          'guid IN (SELECT memberGUID FROM $_table WHERE leaderGUID = memberGUID)',
          [],
        );
    if (guid != 0) query = query.where('guid', guid);
    if (id != 0) query = query.where('id', id);
    return query;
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
    final spawns = await laconic.select(
      'SELECT guid FROM creature WHERE guid IN (?, ?) FOR UPDATE',
      [member.leaderGuid, member.memberGuid],
    );
    if (spawns.length != (member.isLeader ? 1 : 2)) {
      throw const RecordNotFoundException('formation spawn not found');
    }

    final rows = await laconic.select(
      'SELECT leaderGUID, memberGUID FROM $_table '
      'WHERE memberGUID IN (?, ?, ?) FOR UPDATE',
      [member.leaderGuid, member.memberGuid, originalKey],
    );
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
