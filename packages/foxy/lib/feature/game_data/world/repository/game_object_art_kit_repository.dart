import 'package:foxy/feature/game_data/world/entity/game_object_art_kit_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'game_object_art_kit_repository.g.dart';

@FoxyRepository()
@FoxyFilter.integer('id')
@FoxyFilter.text('path')
class GameObjectArtKitRepository
    with RepositoryMixin, _GameObjectArtKitRepositoryMixin {
  Future<int> countGameObjectArtKits({GameObjectArtKitFilter? filter}) =>
      _applyFilter(laconic.table(_table), filter).count();

  Future<List<BriefGameObjectArtKitEntity>> getBriefGameObjectArtKits({
    int page = 1,
    GameObjectArtKitFilter? filter,
  }) async {
    var builder = _applyFilter(
      laconic.table(_table).select(['ID', 'TextureVariation0', 'AttachModel0']),
      filter,
    );
    final rows = await builder
        .orderBy('ID')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefGameObjectArtKitEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    GameObjectArtKitFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('ID', filter.id);
    }
    if (filter.path.isNotEmpty) {
      builder = builder.whereAny(
        ['TextureVariation0', 'AttachModel0'],
        '%${ParseUtil.escapeLike(filter.path)}%',
        comparator: 'like',
      );
    }
    return builder;
  }
}
