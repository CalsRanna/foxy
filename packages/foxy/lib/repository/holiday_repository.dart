import 'package:foxy/entity/holiday_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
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
}
