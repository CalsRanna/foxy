import 'package:foxy/feature/game_data/world/entity/game_event_creature_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'game_event_creature_repository.g.dart';

@FoxyRepository(linkKey: ['eventEntry'])
class GameEventCreatureRepository
    with RepositoryMixin, _GameEventCreatureRepositoryMixin {
  @override
  Future<GameEventCreatureKey> copyGameEventCreature(
    GameEventCreatureKey key,
  ) async {
    throw const CopyNotSupportedException(
      'creature guid is part of the primary key; add a new member instead',
    );
  }

  @override
  Future<int> countGameEventCreatures(int eventEntry) {
    return laconic.table(_table).whereIn('eventEntry', [
      eventEntry,
      -eventEntry,
    ]).count();
  }

  @override
  Future<GameEventCreatureEntity> createGameEventCreature(
    int eventEntry,
  ) async {
    return GameEventCreatureEntity(eventEntry: eventEntry);
  }

  @override
  Future<List<BriefGameEventCreatureEntity>> getBriefGameEventCreatures(
    int eventEntry, {
    int page = 1,
  }) async {
    final rows = await laconic
        .table('$_table as gec')
        .select([
          'gec.eventEntry',
          'gec.guid',
          'COALESCE(c.id, 0) as creatureId',
          localeEnabled
              ? "${LocalizedTextSql.preferredOrFallback('ctl.Name', 'ct.name')} as creatureName"
              : 'ct.name as creatureName',
        ])
        .leftJoin('creature as c', (join) => join.on('gec.guid', 'c.guid'))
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
        .whereIn('gec.eventEntry', [eventEntry, -eventEntry])
        .orderBy('gec.guid')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefGameEventCreatureEntity.fromJson(row.toMap()))
        .toList();
  }

  @override
  Future<void> _beforeStore(GameEventCreatureEntity gameEventCreature) async {
    if (gameEventCreature.eventEntry == 0) {
      throw const ValidationException('eventEntry must be non-zero');
    }
  }

  @override
  Future<void> _beforeUpdate(
    GameEventCreatureKey originalKey,
    GameEventCreatureEntity gameEventCreature,
  ) async {
    if (gameEventCreature.eventEntry == 0) {
      throw const ValidationException('eventEntry must be non-zero');
    }
  }
}
