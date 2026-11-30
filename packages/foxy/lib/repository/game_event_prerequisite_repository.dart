import 'package:foxy/entity/game_event_prerequisite_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'game_event_prerequisite_repository.g.dart';

@FoxyRepository(linkKey: ['eventEntry'])
class GameEventPrerequisiteRepository
    with RepositoryMixin, _GameEventPrerequisiteRepositoryMixin {
  @override
  Future<GameEventPrerequisiteKey> copyGameEventPrerequisite(
    GameEventPrerequisiteKey key,
  ) async {
    throw const CopyNotSupportedException(
      'prerequisite event pair is unique; add a new entry instead',
    );
  }

  @override
  Future<int> countGameEventPrerequisites(int eventEntry) {
    return laconic.table(_table).where('eventEntry', eventEntry).count();
  }

  @override
  Future<GameEventPrerequisiteEntity> createGameEventPrerequisite(
    int eventEntry,
  ) async {
    return GameEventPrerequisiteEntity(eventEntry: eventEntry);
  }

  @override
  Future<List<BriefGameEventPrerequisiteEntity>> getBriefGameEventPrerequisites(
    int eventEntry, {
    int page = 1,
  }) async {
    final rows = await laconic
        .table('$_table as gep')
        .select([
          'gep.eventEntry',
          'gep.prerequisite_event',
          'COALESCE(ge.description, "") as prerequisiteDescription',
        ])
        .leftJoin(
          'game_event as ge',
          (join) => join.on('gep.prerequisite_event', 'ge.eventEntry'),
        )
        .where('gep.eventEntry', eventEntry)
        .orderBy('gep.prerequisite_event')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefGameEventPrerequisiteEntity.fromJson(row.toMap()))
        .toList();
  }

  @override
  Future<void> _beforeStore(
    GameEventPrerequisiteEntity gameEventPrerequisite,
  ) async {
    _validate(gameEventPrerequisite);
  }

  @override
  Future<void> _beforeUpdate(
    GameEventPrerequisiteKey originalKey,
    GameEventPrerequisiteEntity gameEventPrerequisite,
  ) async {
    _validate(gameEventPrerequisite);
  }

  void _validate(GameEventPrerequisiteEntity prerequisite) {
    if (prerequisite.prerequisiteEvent <= 0) {
      throw const ValidationException('prerequisite_event must be positive');
    }
    if (prerequisite.prerequisiteEvent == prerequisite.eventEntry) {
      throw const ValidationException('game_event cannot depend on itself');
    }
  }
}
