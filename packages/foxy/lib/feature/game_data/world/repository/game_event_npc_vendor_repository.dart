import 'package:foxy/feature/game_data/world/entity/game_event_npc_vendor_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'game_event_npc_vendor_repository.g.dart';

@FoxyRepository(linkKey: ['eventEntry'])
class GameEventNpcVendorRepository
    with RepositoryMixin, _GameEventNpcVendorRepositoryMixin {
  @override
  Future<GameEventNpcVendorKey> copyGameEventNpcVendor(
    GameEventNpcVendorKey key,
  ) async {
    throw const CopyNotSupportedException(
      'vendor item key is composite; add a new entry instead',
    );
  }

  @override
  Future<int> countGameEventNpcVendors(int eventEntry) {
    return laconic.table(_table).where('eventEntry', eventEntry).count();
  }

  @override
  Future<GameEventNpcVendorEntity> createGameEventNpcVendor(
    int eventEntry,
  ) async {
    return GameEventNpcVendorEntity(eventEntry: eventEntry);
  }

  @override
  Future<List<BriefGameEventNpcVendorEntity>> getBriefGameEventNpcVendors(
    int eventEntry, {
    int page = 1,
  }) async {
    final rows = await laconic
        .table('$_table as genv')
        .select([
          'genv.eventEntry',
          'genv.guid',
          'genv.slot',
          'genv.item',
          'genv.maxcount',
          'genv.incrtime',
          'genv.ExtendedCost',
          'COALESCE(c.id, 0) as creatureId',
          localeEnabled
              ? "${LocalizedTextSql.preferredOrFallback('ctl.Name', 'ct.name')} as creatureName"
              : 'ct.name as creatureName',
          localeEnabled
              ? "${LocalizedTextSql.preferredOrFallback('itl.Name', 'it.name')} as itemName"
              : 'it.name as itemName',
        ])
        .leftJoin('creature as c', (join) => join.on('genv.guid', 'c.guid'))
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
        .leftJoin(
          'item_template as it',
          (join) => join.on('genv.item', 'it.entry'),
        )
        .when(
          localeEnabled,
          (query) => query.leftJoin(
            'item_template_locale as itl',
            (join) => join.on('it.entry', 'itl.ID').where('itl.locale', 'zhCN'),
          ),
        )
        .where('genv.eventEntry', eventEntry)
        .orderBy('genv.guid')
        .orderBy('genv.slot')
        .orderBy('genv.item')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefGameEventNpcVendorEntity.fromJson(row.toMap()))
        .toList();
  }
}
