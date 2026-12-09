import 'package:foxy/feature/game_data/world/entity/holiday_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'holiday_repository.g.dart';

@FoxyRepository()
@FoxyFilter.text('id')
@FoxyFilter.text('textureFileName', column: 'TextureFileName')
class HolidayRepository with RepositoryMixin, _HolidayRepositoryMixin {
  @override
  Future<List<HolidayEntity>> getHolidays() async {
    final rows = await laconic.table(_table).orderBy('ID').get();
    return rows.map((row) => HolidayEntity.fromJson(row.toMap())).toList();
  }

  /// The generated `_applyFilter` matches text filters with `=`, so a partial
  /// texture name (e.g. "festival") misses the real rows. The ID keeps exact
  /// matching; the name becomes a substring search.
  @override
  QueryBuilder _applyFilter(QueryBuilder builder, HolidayFilter? filter) {
    if (filter == null) return builder;
    if (filter.id.isNotEmpty) {
      builder = builder.where('ID', int.tryParse(filter.id) ?? 0);
    }
    if (filter.textureFileName.isNotEmpty) {
      builder = builder.where(
        'TextureFileName',
        '%${ParseUtil.escapeLike(filter.textureFileName)}%',
        comparator: 'like',
      );
    }
    return builder;
  }
}
