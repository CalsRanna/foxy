import 'package:foxy/feature/game_data/world/entity/game_event_game_object_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'game_event_game_object_repository.g.dart';

@FoxyRepository(linkKey: ['eventEntry'])
class GameEventGameObjectRepository
    with RepositoryMixin, _GameEventGameObjectRepositoryMixin {
  @override
  Future<GameEventGameObjectKey> copyGameEventGameObject(
    GameEventGameObjectKey key,
  ) async {
    throw const CopyNotSupportedException(
      'gameobject guid is part of the primary key; add a new member instead',
    );
  }

  @override
  Future<int> countGameEventGameObjects(int eventEntry) {
    return laconic.table(_table).whereIn('eventEntry', [
      eventEntry,
      -eventEntry,
    ]).count();
  }

  @override
  Future<GameEventGameObjectEntity> createGameEventGameObject(
    int eventEntry,
  ) async {
    return GameEventGameObjectEntity(eventEntry: eventEntry);
  }

  @override
  Future<List<BriefGameEventGameObjectEntity>> getBriefGameEventGameObjects(
    int eventEntry, {
    int page = 1,
  }) async {
    final rows = await laconic
        .table('$_table as geg')
        .select([
          'geg.eventEntry',
          'geg.guid',
          'COALESCE(g.id, 0) as gameObjectId',
          localeEnabled
              ? "${LocalizedTextSql.preferredOrFallback('gtl.name', 'gt.name')} as gameObjectName"
              : 'gt.name as gameObjectName',
        ])
        .leftJoin('gameobject as g', (join) => join.on('geg.guid', 'g.guid'))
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
        .whereIn('geg.eventEntry', [eventEntry, -eventEntry])
        .orderBy('geg.guid')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefGameEventGameObjectEntity.fromJson(row.toMap()))
        .toList();
  }

  @override
  Future<void> _beforeStore(
    GameEventGameObjectEntity gameEventGameObject,
  ) async {
    if (gameEventGameObject.eventEntry == 0) {
      throw const ValidationException('eventEntry must be non-zero');
    }
  }

  @override
  Future<void> _beforeUpdate(
    GameEventGameObjectKey originalKey,
    GameEventGameObjectEntity gameEventGameObject,
  ) async {
    if (gameEventGameObject.eventEntry == 0) {
      throw const ValidationException('eventEntry must be non-zero');
    }
  }
}
